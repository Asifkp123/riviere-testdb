// ignore_for_file: avoid_types_as_parameter_names, avoid_print, unused_local_variable, use_build_context_synchronously

import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:math' hide log;

import 'package:algolia_client_search/algolia_client_search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart' hide Transaction, Query;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/navigator_key.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/AgreementOtpVerification_Salesman.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/NewAgreementOtpScreenForSales_screen.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Models/couponModel.dart';
import '../../../Models/productModel.dart';
import '../../../Services/PrefsHelper.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../../utils/api_urls.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales Executive/models/EnquiryModel.dart';
import 'package:riviere/Modules/Sales Executive/models/customerDetailsModel.dart';
import 'package:riviere/Modules/SalesManager/modalClass/coupenModel.dart';
import 'package:riviere/Modules/Store Operator/modals/class.dart';
import '../models/CouponListModel.dart';
import '../models/InformationModel.dart';
import '../models/SalesManPhoneOrderModel.dart';
import '../models/advanceSearchModel.dart';
import '../models/algolia_model.dart';
import '../models/buildingDataModel.dart';
import '../models/salesDetailsModel.dart';
import '../models/selectedCoupon_model.dart';
import '../models/ticketPendingModel.dart';
import '../views/homeScreen/views/InvoiceScreen.dart';
import '../views/homeScreen/views/cancelAndLostInvoice_Screen.dart';
import '../views/homeScreen/widgets/saleCancelPage.dart';
import '../views/serviceAgreementScreen/views/otpPageStandBySecond.dart';
import '../widgets/completedSalesDetails.dart';

enum AgreementType { extra, returnAgreement, lost }

class SalesManProvider extends ChangeNotifier {
  bool isLoadingCompletedTasks = false;
  String? searchCountryCode = '+971';

  void setSearchCountryCode(String code) {
    searchCountryCode = code;
    notifyListeners();
  }

  static Set<String> coolerCouponIds = {};
  TextEditingController depositTextController = TextEditingController();

  TextEditingController facilityTextController = TextEditingController();
  TextEditingController lostTextController = TextEditingController();
  TextEditingController otherCancelReasonController = TextEditingController();
  TextEditingController otherUnavailableReasonController =
      TextEditingController();
  List<String> generateSearchKeywords(
    String name,
    String phone,
    String employeId,
  ) {
    List<String> keywords = [];

    String lowerCaseName = name.toLowerCase();
    for (int i = 1; i <= lowerCaseName.length; i++) {
      keywords.add(lowerCaseName.substring(0, i));
    }

    String lowerCasePlace = employeId.toLowerCase();
    for (int i = 1; i <= lowerCasePlace.length; i++) {
      keywords.add(lowerCasePlace.substring(0, i));
    }

    for (int i = 1; i <= phone.length; i++) {
      keywords.add(phone.substring(0, i));
    }
    return keywords;
  }

  Future<void> updateCustomersByRegion() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateCustomersByRegion',
    );
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    DocumentSnapshot? lastDocument;
    bool hasMore = true;

    while (hasMore) {
      var query = firestore
          .collection("CUSTOMERS")
          .where("REGION_ID", isEqualTo: "1756891204994000")
          .limit(100);

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }

      QuerySnapshot snapshot = await query.get();
      session.trackRead('CUSTOMERS', 'query', snapshot.docs.length);

      if (snapshot.docs.isEmpty) {
        hasMore = false;
        break;
      }

      WriteBatch batch = firestore.batch();

      for (var doc in snapshot.docs) {
        batch.update(
          doc.reference,
          {
            "FIVE_GALLON_BOTTLE.DEPOSIT_PRICE": 20,
          },
        );
        session.trackUpdate('CUSTOMERS', 'doc');
      }

      await batch.commit();

      lastDocument = snapshot.docs.last;

      print("Updated batch: ${snapshot.docs.length}");
    }

    print("All customers updated successfully");
    session.end();
  }

  late SalesExecutiveProvider salesExecutiveProvider;
  SalesManProvider(this.salesExecutiveProvider);

  void update(SalesExecutiveProvider newProvider) {
    salesExecutiveProvider = newProvider;
    notifyListeners();
  }

  FocusNode fiveGallonFocusNode = FocusNode();
  final FocusNode couponAmountFocusNode = FocusNode();
  int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      final parsed = int.tryParse(value);
      return parsed ?? 0;
    }
    return 0;
  }

  notifyOnPress() {
    notifyListeners();
  }

  // Bill details for invoice
  final Map<String, Map<String, dynamic>?> _billDataMap = {};
  final Map<String, bool> _billDataLoadingMap = {};

  Map<String, Map<String, dynamic>?> get billDataMap => _billDataMap;
  Map<String, bool> get billDataLoadingMap => _billDataLoadingMap;

  // Fetch bill details by billId
  Future<void> fetchBillDetails(String billId, {bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBillDetails',
    );
    if (billId.isEmpty) {
      print('Bill ID is empty, cannot fetch bill details');
      return;
    }

    // Skip Firestore fetch if already cached in memory and not forcing refresh
    if (!forceRefresh && _billDataMap.containsKey(billId) && _billDataMap[billId] != null) {
      print('Bill details already cached for billId: $billId');
      return;
    }

    print('Fetching bill details for billId: $billId');
    _billDataLoadingMap[billId] = true;
    notifyListeners();

    try {
      DocumentSnapshot billDoc = await FirebaseFirestore.instance
          .collection('BILLS')
          .doc(billId)
          .get();
      session.trackRead('BILLS', 'query', 1);

      if (billDoc.exists) {
        _billDataMap[billId] = billDoc.data() as Map<String, dynamic>?;
        print(
            'Bill document exists for $billId, data: ${_billDataMap[billId]}');
        if (_billDataMap[billId] != null &&
            _billDataMap[billId]!.containsKey('CREDIT_CUSTOMER_STATUS')) {
          print(
              'CREDIT_CUSTOMER_STATUS found: ${_billDataMap[billId]!['CREDIT_CUSTOMER_STATUS']}');
        } else {
          print('CREDIT_CUSTOMER_STATUS field not found in bill document');
        }
      } else {
        print('Bill document does not exist for billId: $billId');
        _billDataMap[billId] = null;
      }
    } catch (e) {
      print('Error fetching bill details for billId $billId: $e');
      _billDataMap[billId] = null;
    } finally {
      session.end();
    }

    _billDataLoadingMap[billId] = false;
    print(billId);
    print("111111111111");
    notifyListeners();
  }

  Future<void> fetchBillDetailsForEx(String billIdd, String route, {bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBillDetailsForEx',
    );
    String billId = "${route}_$billIdd";
    if (billId.isEmpty) {
      print('Bill ID is empty, cannot fetch bill details');
      return;
    }

    // Skip Firestore fetch if already cached in memory and not forcing refresh
    if (!forceRefresh && _billDataMap.containsKey(billId) && _billDataMap[billId] != null) {
      print('Bill details already cached for billId: $billId');
      return;
    }

    print('Fetching bill details for billId: $billId');
    _billDataLoadingMap[billId] = true;
    notifyListeners();

    try {
      DocumentSnapshot billDoc = await FirebaseFirestore.instance
          .collection('BILLS')
          .doc(billId)
          .get();
      session.trackRead('BILLS', 'query', 1);

      if (billDoc.exists) {
        _billDataMap[billId] = billDoc.data() as Map<String, dynamic>?;
        print(
            'Bill document exists for $billId, data: ${_billDataMap[billId]}');
        if (_billDataMap[billId] != null &&
            _billDataMap[billId]!.containsKey('CREDIT_CUSTOMER_STATUS')) {
          print(
              'CREDIT_CUSTOMER_STATUS found: ${_billDataMap[billId]!['CREDIT_CUSTOMER_STATUS']}');
        } else {
          print('CREDIT_CUSTOMER_STATUS field not found in bill document');
        }
      } else {
        print('Bill document does not exist for billId: $billId');
        _billDataMap[billId] = null;
      }
    } catch (e) {
      print('Error fetching bill details for billId $billId: $e');
      _billDataMap[billId] = null;
    } finally {
      session.end();
    }

    _billDataLoadingMap[billId] = false;
    print(billId);
    print("111111111111");
    notifyListeners();
  }

  // Get credit customer status from bill data for specific billId
  String? getBillCreditCustomerStatus(String billId) {
    // print(_billDataMap[billId]);
    // print("_billData for $billId");
    // If bill data exists and has APPROVED_CREDIT_CUSTOMER field, return it
    if (_billDataMap[billId] != null &&
        _billDataMap[billId]!.containsKey('APPROVED_CREDIT_CUSTOMER')) {
      String? status = _billDataMap[billId]!['APPROVED_CREDIT_CUSTOMER'];
      // print('APPROVED_CREDIT_CUSTOMER found: $status for billId: $billId');
      return status?.isNotEmpty == true ? status : "NO";
    }
    // If bill document doesn't have APPROVED_CREDIT_CUSTOMER field, default to NO
    print(
        'APPROVED_CREDIT_CUSTOMER field not found in bill document for billId: $billId');
    return "NO";
  }

  // Check if bill data is loading for specific billId
  bool isBillDataLoadingFor(String billId) {
    return _billDataLoadingMap[billId] ?? false;
  }

  // Fetch products from the SERVICE_AGREEMENTS collection
  Future<Map<String, dynamic>> fetchAgreementProducts(
      String agreementId) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('SERVICE_AGREEMENTS')
          .doc(agreementId)
          .get();
      if (doc.exists) {
        return doc.data()?['PRODUCTS'] ?? {};
      }
    } catch (e) {
      print('Error fetching agreement products: $e');
    }
    return {};
  }

  // fetch products .....
  List<ProductClass> accessoriesList = [];
  List<ProductClass> petBottlesList = [];
  List<ProductClass> fiveGallonList = [];
  List<ProductClass> emptyFiveGallonList = [];
  List<LoadedClass> loadingList = [];
  List<UnloadedClass> unloadedList = [];
  static double _extractDouble(Map<dynamic, dynamic> data, String key) {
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

  Future<void> getAllProducts({bool forceRefresh = false}) async {
    if (!forceRefresh &&
        (accessoriesList.isNotEmpty ||
            petBottlesList.isNotEmpty ||
            fiveGallonList.isNotEmpty)) {
      debugPrint("⚡ [CACHE HIT] Returning cached products in salesManProvider");
      notifyListeners();
      return;
    }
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
          );

          UnloadedClass unloadedProduct = UnloadedClass(
            productId: productMap['PRODUCT_ID'] ?? '',
            productName: productMap['PRODUCT_NAME'] ?? '',
            productCategory: productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            subCategoryName: productMap['SUB_CATEGORY_NAME'] ?? '',
            productImage: productMap['PRODUCT_IMAGE'] ?? '',
            quantity: 0,
            regionalPrices: regionalPrices,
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
        notifyListeners();
      }
    } catch (error) {
      print("Error fetching products: $error");
    } finally {
      session.end();
    }
  }

  String? fiveGallonProductId;

  /// Fetch Five Gallon Product ID...........
  Future<String?> getFiveGallonProductId() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getFiveGallonProductId',
    );
    if (fiveGallonProductId != null && fiveGallonProductId!.isNotEmpty) {
      print('Using existing Product ID: $fiveGallonProductId');
      return fiveGallonProductId;
    }

    try {
      print(' Fetching Five Gallon Product ID from database...');

      var productData = await db
          .collection("PRODUCTS")
          .where('PRODUCT_NAME', isEqualTo: 'Filled Five Gallon Bottle')
          .limit(1)
          .get();
      session.trackRead('PRODUCTS', 'query', 1);

      if (productData.docs.isNotEmpty) {
        final productId = productData.docs.first.data()['PRODUCT_ID'] ?? '';

        if (productId.isEmpty) {
          print(' Product ID is empty');
          return null;
        }
        fiveGallonProductId = productId;
        notifyListeners();

        print(' Product ID fetched: $productId');
        return productId;
      }

      print('⚠ Product not found in database');
      return null;
    } catch (e) {
      print('Error: $e');
      return null;
    } finally {
      log("fiveGallonProductId $fiveGallonProductId");
      session.end();
    }
  }

  Future<Map<String, String?>> getUserData() async {
    final prefs = await SharedPreferences.getInstance();

    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? phoneNumber = prefs.getString('phoneNumber');
    String? route = prefs.getString('route');
    List<String>? routeId = prefs.getStringList('routeId') ?? [];
    String? region = prefs.getString('region');
    String? regionId = prefs.getString('regionId');
    String? jobRole = prefs.getString('job_role');
    String? section = prefs.getString('section');

    return {
      'userId': userId,
      'userName': userName,
      'phoneNumber': phoneNumber,
      'route': route,
      'routeId': routeId.isNotEmpty ? routeId.first : '',
      'region': region,
      'regionId': regionId,
      'job_role': jobRole,
      'section': section,
    };
  }

  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  final FirebaseFirestore db = FirebaseFirestore.instance;

  BuildingsData? salesBuildingsData;
  BuildingsData? filterSalesBuildingsData;
  String selectedCategory = "Customers";
  bool isAddEnquiryLoading = false;
  setAddEnquiryLoading(bool value) {
    isAddEnquiryLoading = value;
    notifyListeners();
  }

  categorySelection(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  TextEditingController buildingNameSearchCt = TextEditingController();
  buildingSearchClear() {
    buildingNameSearchCt.clear();
    notifyListeners();
  }

  final TextEditingController _searchController = TextEditingController();
  TextEditingController get searchController => _searchController;
  Timer? _debounce;
  String? searchQuery;

  TextEditingController searchPhoneOrderCt = TextEditingController();
  bool isLocationSearch = false;
  void searchCustomerOrBuildings(String searchQuery) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 200), () {
      print(' RFJRIF ');
      final newQuery = searchQuery.toLowerCase().trim();
      if (this.searchQuery == newQuery) return; // Skip redundant updates
      this.searchQuery = newQuery;

      // filterSalesBuildingsData = salesBuildingsData?.searchEnquiries(newQuery);
      filterSalesBuildingsData =
          salesBuildingsData?.searchEnquiries(newQuery, isLocationSearch);
      if (filterSalesBuildingsData == null ||
          filterSalesBuildingsData!.buildings.isEmpty) {
        filterSalesBuildingsData = salesBuildingsData?.copyWith(buildings: {});
        notifyListeners();
        return;
      }

      // Only update expanded states if query is non-empty
      final updatedBuildings =
          filterSalesBuildingsData!.buildings.map((key, building) {
        final updatedFloors = building.floors.map((floorKey, floor) {
          return MapEntry(
              floorKey, floor.copyWith(floorExpanded: newQuery.isNotEmpty));
        });
        return MapEntry(
            key,
            building.copyWith(
              isExpanded: newQuery.isNotEmpty,
              floors: updatedFloors,
            ));
      });
      filterSalesBuildingsData =
          filterSalesBuildingsData!.copyWith(buildings: updatedBuildings);

      notifyListeners();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    otherCancelReasonController.dispose();
    otherUnavailableReasonController.dispose();
    super.dispose();
  }

  bool isBuildingExpanded(String buildingName) {
    return filterSalesBuildingsData?.buildings[buildingName]?.isExpanded ??
        false;
  }

  void toggleBuilding(String buildingName) {
    if (filterSalesBuildingsData == null) return;

    final building = filterSalesBuildingsData!.buildings[buildingName];
    if (building == null) return;

    // Use immutable update pattern with copy constructor for efficiency
    final updatedBuilding = building.copyWith(isExpanded: !building.isExpanded);

    // Create a new map only for the changed building
    final newBuildings =
        Map<String, Building>.from(filterSalesBuildingsData!.buildings);
    newBuildings[buildingName] = updatedBuilding;

    // Update state with a single assignment
    filterSalesBuildingsData =
        filterSalesBuildingsData!.copyWith(buildings: newBuildings);

    // Only notify listeners once
    notifyListeners();
  }

  bool isFloorExpanded(String buildingName, String floorName) {
    return filterSalesBuildingsData
            ?.buildings[buildingName]?.floors[floorName]?.floorExpanded ??
        false;
  }

  void toggleFloor(String buildingName, String floorName) {
    if (filterSalesBuildingsData == null) return;

    final building = filterSalesBuildingsData!.buildings[buildingName];
    if (building == null) return;

    final floor = building.floors[floorName];
    if (floor == null) return;
    final updatedFloor = floor.copyWith(floorExpanded: !floor.floorExpanded);
    final updatedFloors = Map<String, Floor>.from(building.floors);
    updatedFloors[floorName] = updatedFloor;
    final updatedBuilding = building.copyWith(floors: updatedFloors);
    final updatedBuildings =
        Map<String, Building>.from(filterSalesBuildingsData!.buildings);
    updatedBuildings[buildingName] = updatedBuilding;
    filterSalesBuildingsData =
        filterSalesBuildingsData!.copyWith(buildings: updatedBuildings);
    notifyListeners();
  }

  bool isExpanding = false;
  notifyIsExpandingList(bool value) {
    isExpanding = value;
    notifyListeners();
  }

  void expandAllBuildings() {
    notifyIsExpandingList(true);
    if (filterSalesBuildingsData == null ||
        filterSalesBuildingsData!.buildings.isEmpty) return;
    final updatedBuildings =
        filterSalesBuildingsData!.buildings.map((key, building) {
      final updatedFloors = building.floors.map((floorKey, floor) {
        return MapEntry(floorKey, floor.copyWith(floorExpanded: true));
      });

      return MapEntry(
          key, building.copyWith(isExpanded: true, floors: updatedFloors));
    });

    filterSalesBuildingsData =
        filterSalesBuildingsData!.copyWith(buildings: updatedBuildings);
    notifyIsExpandingList(false);
    notifyListeners();
  }

  void collapseAllBuildings() {
    notifyIsExpandingList(true);
    if (filterSalesBuildingsData == null ||
        filterSalesBuildingsData!.buildings.isEmpty) return;
    final updatedBuildings =
        filterSalesBuildingsData!.buildings.map((key, building) {
      final updatedFloors = building.floors.map((floorKey, floor) {
        return MapEntry(floorKey, floor.copyWith(floorExpanded: false));
      });

      return MapEntry(
          key, building.copyWith(isExpanded: false, floors: updatedFloors));
    });

    filterSalesBuildingsData =
        filterSalesBuildingsData!.copyWith(buildings: updatedBuildings);
    notifyIsExpandingList(false);
    notifyListeners();
  }

  String cancellationTye = "";
  void selectedCancellationTye(String value) {
    cancellationTye = value;
    notifyListeners();
  }

  String _selectedCancelReason = "";
  String get selectedCancelReason => _selectedCancelReason;
  set selectedCancelReason(String value) {
    _selectedCancelReason = value;
    if (value != 'Other Reason') {
      otherCancelReasonController.clear();
    }
  }

  String _unAvailableReason = "";
  String get unAvailableReason => _unAvailableReason;
  set unAvailableReason(String value) {
    _unAvailableReason = value;
    if (value != 'Other Reason') {
      otherUnavailableReasonController.clear();
    }
  }

  void selectedUnavailableReason(String value) {
    unAvailableReason = value;
    notifyListeners();
  }

  void setSelectedReason(String reason) {
    selectedCancelReason = reason;
    notifyListeners();
  }

  cancelCustomerOrder(CustomerDetailsModel customerData, String fromWhere,
      String phoneOrderId) async {
    print(fromWhere);
    print("fromWhere111111");
    final prefs = await SharedPreferences.getInstance();
    String? route = prefs.getString('route');
    String? section = prefs.getString('section');
    String? regionId = prefs.getString('regionId');
    String routeId = prefs.getStringList('routeId')?.first ?? '';
    final userData = await getUserData();
    HashMap<String, Object> cancelMap = HashMap();
    HashMap<String, Object> phoneOrderMap = HashMap();
    String key = DateTime.now().microsecondsSinceEpoch.toString();
    String finalReason = "";
    if (cancellationTye == "Cancelled") {
      finalReason = (selectedCancelReason == 'Other Reason' &&
              otherCancelReasonController.text.trim().isNotEmpty)
          ? otherCancelReasonController.text.trim()
          : selectedCancelReason;
    } else {
      finalReason = (unAvailableReason == 'Other Reason' &&
              otherUnavailableReasonController.text.trim().isNotEmpty)
          ? otherUnavailableReasonController.text.trim()
          : unAvailableReason;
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

    final cancelMapForCustomerCare = {
      'BILL_ID': "${customerData.route}_$key",
      'CUSTOMER_ID': customerData.customerId,
      'BUILDING_NAME': customerData.buildingName,
      'SECTION': customerData.section ?? "",
      'CUSTOMER_CATEGORY': customerData.classification,
      'CUSTOMER_STATUS': customerData.customerStatus.isNotEmpty
          ? customerData.customerStatus
          : (customerData.dbStatus.isNotEmpty ? customerData.dbStatus : ""),
      'DELIVERY_DAY': customerData.serviceDay,
      'SERVICE_DAY': customerData.serviceDay,
      'WHATSAPP_NUMBER': customerData.whatsappNumber,
      'EMAIL_ID': customerData.email,
      'STREET_NAME': customerData.streetName,
      'MAIN_ROAD': customerData.mainRoad,
      'LAND_MARK': customerData.landMark,
      'LATITUDE': customerData.latitude,
      'LONGITUDE': customerData.longitude,
      'FLOOR': customerData.floor,
      'NAME': customerData.customerName,
      'PHONE': customerData.customerPhone,
      'REGION': customerData.region,
      'ROOM_NUMBER': customerData.roomNumber,
      'ROUTE': customerData.route,
      'CANCELLATION_TYPE': cancellationTye,
      'RESPONSE_STATUS': "PENDING",
      'REASON': finalReason,
      'CANCELLATION_REASON': finalReason,
      'ADDED_BY_NAME': userData["userName"] ?? "",
      'ADDED_BY_ID': userData["userId"] ?? "",
      'ADDED_BY_PHONE': userData["phoneNumber"] ?? "",
      'ADDED_BY_DESIGNATION': (userData["job_role"] ?? "").toUpperCase(),
      'CANCELLED_BY_DESIGNATION': (userData["job_role"] ?? "").toUpperCase(),
      'CANCELLED_BY_NAME': (userData["userName"] ?? "").toUpperCase(),
      'CANCELLED_BY_ID': userData["userId"] ?? "",
      'PHONE_ORDER_STATUS': "CANCELLED",
      'CANCELLED_ORDER_STATUS': cancellationTye,
      'CANCELLED_DATE': addedDate,
      'SEARCHABLE_FIELD': [
        customerData.customerName.toLowerCase(),
        customerData.customerPhone,
        customerData.customerId.toLowerCase(),
      ],
      'DATE': DateTime.now().toLocal().toString().split(' ')[0],
      'TIME': DateTime.now().toLocal().toString().split(' ')[1],
      'CREATED_AT': FieldValue.serverTimestamp(),
      if (fromWhere != "PHONE_ORDER" && fromWhere != "NEW_CONNECTION")
        'CALL_TYPE': "CANCELLED_ORDER",
    };

    final smData = await fetchSMSharedPrefs();
    if (smData['SM_userId'] != null) {
      cancelMap.addAll({
        "SM_ADDED_BY_ID": smData["SM_userId"] ?? "",
        "SM_ADDED_BY_NAME": smData["SM_userName"] ?? "",
        "SM_ADDED_BY_PHONE": smData["SM_phoneNumber"] ?? "",
        "SM_ADDED_BY_DESIGNATION": (smData["SM_job_role"] ?? "").toUpperCase(),
        "SM_SECTION": smData["SM_section"] ?? "",
      });
      phoneOrderMap.addAll({
        "SM_ADDED_BY_ID": smData["SM_userId"] ?? "",
        "SM_ADDED_BY_NAME": smData["SM_userName"] ?? "",
        "SM_ADDED_BY_PHONE": smData["SM_phoneNumber"] ?? "",
        "SM_ADDED_BY_DESIGNATION": (smData["SM_job_role"] ?? "").toUpperCase(),
        "SM_SECTION": smData["SM_section"] ?? "",
      });
    }
    cancelMap["BILL_ID"] = "${customerData.route}_$key";
    cancelMap["ADDED_BY_ID"] = userData["userId"] ?? "";
    cancelMap["ADDED_BY_NAME"] = userData["userName"] ?? "";
    cancelMap["ADDED_BY_PHONE"] = userData["phoneNumber"] ?? "";
    cancelMap["ADDED_BY_DESIGNATION"] =
        (userData["job_role"] ?? "").toUpperCase();
    cancelMap["STATUS"] = "CANCELLED";
    cancelMap["PHONE_ORDER_STATUS"] = "CANCELLED";
    cancelMap["CANCELLATION_TYPE"] = cancellationTye;
    cancelMap["RESPONSE_STATUS"] = "PENDING";
    cancelMap["CANCELLED_DATE"] = addedDate;
    cancelMap["CANCELLED_BY_NAME"] = userData["userName"] ?? "";
    cancelMap["CANCELLED_BY_ID"] = userData["userId"] ?? "";

    ///
    phoneOrderMap["CANCELLED_BY_ID"] = userData["userId"] ?? "";
    phoneOrderMap["CANCELLED_BY_NAME"] = userData["userName"] ?? "";
    phoneOrderMap["CANCELLED_BY_PHONE"] = userData["phoneNumber"] ?? "";
    phoneOrderMap["CANCELLED_BY_DESIGNATION"] =
        (userData["job_role"] ?? "").toUpperCase();
    phoneOrderMap["STATUS"] = "CANCELLED";
    phoneOrderMap["PHONE_ORDER_STATUS"] = "CANCELLED";
    phoneOrderMap["CANCELLED_ORDER_STATUS"] = cancellationTye;
    phoneOrderMap["CALL_TYPE_STATUS"] = "CANCELLED";
    phoneOrderMap["CANCELLATION_TYPE"] = cancellationTye;
    phoneOrderMap["CANCELLED_DATE"] = addedDate;
    phoneOrderMap["CANCELLED_DATE_MILLIS"] =
        DateTime.now().microsecondsSinceEpoch;
    phoneOrderMap["CALLED_STATUS"] = "Pending";
    phoneOrderMap["CUSTOMER_STATUS"] = customerData.customerStatus.isNotEmpty
        ? customerData.customerStatus
        : (customerData.dbStatus.isNotEmpty ? customerData.dbStatus : "");
    phoneOrderMap["DELIVERY_DAY"] = customerData.serviceDay;
    phoneOrderMap["SERVICE_DAY"] = customerData.serviceDay;
    phoneOrderMap["WHATSAPP_NUMBER"] = customerData.whatsappNumber;
    phoneOrderMap["EMAIL_ID"] = customerData.email;
    phoneOrderMap["STREET_NAME"] = customerData.streetName;
    phoneOrderMap["MAIN_ROAD"] = customerData.mainRoad;
    phoneOrderMap["LAND_MARK"] = customerData.landMark;
    phoneOrderMap["LATITUDE"] = customerData.latitude;
    phoneOrderMap["LONGITUDE"] = customerData.longitude;
    cancelMap["REASON"] = finalReason;
    cancelMap["CANCELLATION_REASON"] = finalReason;
    phoneOrderMap["REASON"] = finalReason;
    phoneOrderMap["CANCELLATION_REASON"] = finalReason;
    cancelMap["DELIVERY_STATUS"] = "PENDING";

    cancelMap["DSR_BOTTLES"] = customerData.dsrBottles;
    cancelMap["REQUIRED_BOTTLES"] = customerData.dsrBottles;
    cancelMap["CUSTOMER_PRICE"] = customerData.customerPrice;
    cancelMap["LAST_SERVICE_QUANTITY"] = 0;
    cancelMap["RETURN_BOTTLES"] = 0;
    cancelMap["TOTAL_FIVE_GALLON_BOTTLE_PRICE"] =
        customerData.customerPrice * dsrSaleCount;
    cancelMap["CUSTOMER_CATEGORY"] = customerData.classification;
    cancelMap["CUSTOMER_ID"] = customerData.customerId;
    cancelMap["CUSTOMER_PHONE"] = customerData.customerPhone;
    cancelMap["CUSTOMER_NAME"] = customerData.customerName;
    cancelMap["CUSTOMER_NAME"] = customerData.customerName;
    cancelMap["PET_BOTTLE_CUSTOMER"] = customerData.isPetBottleCustomer;
    cancelMap["ROUTE_NUMBER"] = customerData.route;
    cancelMap["BUILDING_NAME"] = customerData.buildingName;
    cancelMap["BUILDING_NUMBER"] = customerData.buildingNumber;
    cancelMap["LOCATION"] = customerData.location;
    cancelMap["SECTION"] = customerData.section ?? "";
    cancelMap["BUILDING_ID"] = customerData.buildingId;
    cancelMap["BUILDING_LOCATION"] = customerData.buildingLocation;
    cancelMap["REGION"] = customerData.region;
    cancelMap["REGION_ID"] = customerData.regionId;
    cancelMap["FLOOR"] = customerData.floor;
    cancelMap["ROOM_NUMBER"] = customerData.roomNumber;
    cancelMap["CUSTOMER_CODE"] = customerData.customerCode;
    cancelMap["CUSTOMER_STATUS"] = customerData.customerStatus.isNotEmpty
        ? customerData.customerStatus
        : (customerData.dbStatus.isNotEmpty ? customerData.dbStatus : "");
    cancelMap["DELIVERY_DAY"] = customerData.serviceDay;
    cancelMap["SERVICE_DAY"] = customerData.serviceDay;
    cancelMap["WHATSAPP_NUMBER"] = customerData.whatsappNumber;
    cancelMap["EMAIL_ID"] = customerData.email;
    cancelMap["STREET_NAME"] = customerData.streetName;
    cancelMap["MAIN_ROAD"] = customerData.mainRoad;
    cancelMap["LAND_MARK"] = customerData.landMark;
    cancelMap["LATITUDE"] = customerData.latitude;
    cancelMap["LONGITUDE"] = customerData.longitude;
    if (customerData.createdAt != null) {
      cancelMap["CUSTOMER_CREATED_DATE"] =
          Timestamp.fromDate(customerData.createdAt!);
    }
    cancelMap["ADDED_BY_DATE"] = addedDate;
    cancelMap["ADDED_BY_DATE_MILLIS"] = DateTime.now().microsecondsSinceEpoch;

    if (fromWhere == "PHONE_ORDER" || fromWhere == "NEW_CONNECTION") {
      print("herere");
      addToCustomerOrders(phoneOrderId, "cancelled", '');
      cancelMap["ORDER_TYPE"] = fromWhere;
      if (fromWhere == "PHONE_ORDER") {
        saleManPhoneOrdersList
            .removeWhere((e) => e.phoneOrderId == phoneOrderId);

        // Fetch existing phone order to preserve ORDER_NUMBER, ACTIVE_LOG_ID, and full details
        final orderDoc = await db.collection("PHONE_ORDERS").doc(phoneOrderId).get();
        final Map<String, dynamic> existingOrderData =
            (orderDoc.data() as Map<String, dynamic>?) ?? {};
        final String activeLogId = (existingOrderData['ACTIVE_LOG_ID'] != null &&
                existingOrderData['ACTIVE_LOG_ID'].toString().isNotEmpty)
            ? existingOrderData['ACTIVE_LOG_ID'].toString()
            : phoneOrderId;
        final String orderNumber = (existingOrderData['ORDER_NUMBER'] ?? '').toString();

        phoneOrderMap["PHONE_ORDER_STATUS"] = "REASSIGN";
        phoneOrderMap["STATUS"] = "REASSIGN";
        phoneOrderMap["DELIVERY_STATUS"] = "REASSIGN";
        phoneOrderMap["CALL_TYPE_STATUS"] = "REASSIGN";
        phoneOrderMap["ACKNOWLEDGMENT_STATUS"] = "REJECTED";
        phoneOrderMap["CALLED_STATUS"] = "Pending";
        phoneOrderMap["CALL_TYPE"] = "PHONEORDER";
        phoneOrderMap["ACTIVE_LOG_ID"] = activeLogId;
        phoneOrderMap["PHONE_ORDER_ID"] = phoneOrderId;
        if (orderNumber.isNotEmpty) {
          phoneOrderMap["ORDER_NUMBER"] = orderNumber;
        }

        cancelMapForCustomerCare["PHONE_ORDER_STATUS"] = "REASSIGN";
        cancelMapForCustomerCare["STATUS"] = "REASSIGN";
        cancelMapForCustomerCare["DELIVERY_STATUS"] = "REASSIGN";
        cancelMapForCustomerCare["CALL_TYPE_STATUS"] = "REASSIGN";
        cancelMapForCustomerCare["ACKNOWLEDGMENT_STATUS"] = "REJECTED";
        cancelMapForCustomerCare["CALLED_STATUS"] = "Pending";
        cancelMapForCustomerCare["CALL_TYPE"] = "PHONEORDER";
        cancelMapForCustomerCare["ACTIVE_LOG_ID"] = activeLogId;
        cancelMapForCustomerCare["PHONE_ORDER_ID"] = phoneOrderId;
        String smId = (existingOrderData['REQUESTED_TYPE_ID'] ??
                existingOrderData['SALES_MANAGER_ID'] ??
                '')
            .toString();
        if (smId.isEmpty) {
          if (existingOrderData['ASSIGNED_TO'] == 'Sales Manager') {
            final staffList = existingOrderData['ASSIGNED_STAFF_ID'];
            if (staffList is List && staffList.isNotEmpty) {
              smId = staffList.first.toString();
            }
          }
        }
        if (smId.isNotEmpty) {
          phoneOrderMap["ASSIGNED_TO"] = "Sales Manager";
          phoneOrderMap["ASSIGNED_STAFF_ID"] = [smId];
          phoneOrderMap["SALES_MANAGER_ID"] = smId;
          cancelMapForCustomerCare["ASSIGNED_TO"] = "Sales Manager";
          cancelMapForCustomerCare["ASSIGNED_STAFF_ID"] = [smId];
          cancelMapForCustomerCare["SALES_MANAGER_ID"] = smId;
        }
        if (orderNumber.isNotEmpty) {
          cancelMapForCustomerCare["ORDER_NUMBER"] = orderNumber;
        }

        await db
            .collection("PHONE_ORDERS")
            .doc(phoneOrderId)
            .set(phoneOrderMap, SetOptions(merge: true));

        // Update the active doc in CUSTOMER_LOGS to REASSIGN (Audit Log - Option 1)
        await db
            .collection("CUSTOMER_LOGS")
            .doc(activeLogId)
            .set(cancelMapForCustomerCare, SetOptions(merge: true));

        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(activeLogId)
            .set(phoneOrderMap, SetOptions(merge: true));

        // Merge full existing order data into CUSTOMER_CARE_PENDING_TASKS so Pending Tasks screen can display it with all products/customer info
        final pendingTaskMap = {
          ...existingOrderData,
          ...phoneOrderMap,
          "DOC_ID": phoneOrderId,
          "ID": phoneOrderId,
          "PHONE_ORDER_ID": phoneOrderId,
          "ACTIVE_LOG_ID": activeLogId,
          "CALL_TYPE": "CANCELLED_ORDER",
          "CALLED_STATUS": "Pending",
        };
        await db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(phoneOrderId)
            .set(pendingTaskMap, SetOptions(merge: true));
        updateLocalTaskStatus(phoneOrderId, 'REJECTED', remarks: finalReason);
        notifyListeners();
      } else if (fromWhere == "NEW_CONNECTION") {
        ticketPendingTasks.removeWhere((e) => e.docId == phoneOrderId);

        // Fetch existing customer document to preserve ORDER_NUMBER, ACTIVE_LOG_ID, and full details
        final customerDoc =
            await db.collection("CUSTOMERS").doc(phoneOrderId).get();
        final Map<String, dynamic> existingCustomerData =
            (customerDoc.data() as Map<String, dynamic>?) ?? {};
        final String activeLogId = (existingCustomerData['ACTIVE_LOG_ID'] != null &&
                existingCustomerData['ACTIVE_LOG_ID'].toString().isNotEmpty)
            ? existingCustomerData['ACTIVE_LOG_ID'].toString()
            : phoneOrderId;
        final String orderNumber =
            (existingCustomerData['ORDER_NUMBER'] ?? '').toString();

        final Map<String, dynamic> newConnectionMap = {
          ...phoneOrderMap,
          "STATUS": "REASSIGN",
          "CUSTOMER_STATUS": "REASSIGN",
          "CALL_TYPE_STATUS": "REASSIGN",
          "ACKNOWLEDGMENT_STATUS": "REJECTED",
          "CALLED_STATUS": "Pending",
          "CALL_TYPE": "NEW_CONNECTION",
          "ACTIVE_LOG_ID": activeLogId,
          "DOC_ID": phoneOrderId,
          "ID": phoneOrderId,
          "CUSTOMER_ID": phoneOrderId,
          "REJECTION_REMARK": finalReason,
          "REASON": finalReason,
          "CANCELLATION_REASON": finalReason,
        };
        if (orderNumber.isNotEmpty) {
          newConnectionMap["ORDER_NUMBER"] = orderNumber;
        }

        final Map<String, dynamic> customerLogsMap = {
          ...cancelMapForCustomerCare,
          "STATUS": "REASSIGN",
          "CUSTOMER_STATUS": "REASSIGN",
          "CALL_TYPE_STATUS": "REASSIGN",
          "ACKNOWLEDGMENT_STATUS": "REJECTED",
          "CALLED_STATUS": "Pending",
          "CALL_TYPE": "NEW_CONNECTION",
          "ACTIVE_LOG_ID": activeLogId,
          "DOC_ID": activeLogId,
          "ID": activeLogId,
          "CUSTOMER_ID": phoneOrderId,
          "REJECTION_REMARK": finalReason,
          "REASON": finalReason,
          "CANCELLATION_REASON": finalReason,
        };
        if (orderNumber.isNotEmpty) {
          customerLogsMap["ORDER_NUMBER"] = orderNumber;
        }

        String smId = (existingCustomerData['REQUESTED_TYPE_ID'] ??
                existingCustomerData['SALES_MANAGER_ID'] ??
                '')
            .toString();
        if (smId.isEmpty) {
          if (existingCustomerData['ASSIGNED_TO'] == 'Sales Manager') {
            final staffList = existingCustomerData['ASSIGNED_STAFF_ID'];
            if (staffList is List && staffList.isNotEmpty) {
              smId = staffList.first.toString();
            }
          }
        }
        if (smId.isNotEmpty) {
          newConnectionMap["ASSIGNED_TO"] = "Sales Manager";
          newConnectionMap["ASSIGNED_STAFF_ID"] = [smId];
          newConnectionMap["SALES_MANAGER_ID"] = smId;
          customerLogsMap["ASSIGNED_TO"] = "Sales Manager";
          customerLogsMap["ASSIGNED_STAFF_ID"] = [smId];
          customerLogsMap["SALES_MANAGER_ID"] = smId;
        }

        await db
            .collection("CUSTOMERS")
            .doc(phoneOrderId)
            .set(newConnectionMap, SetOptions(merge: true));

        // Update the active doc in CUSTOMER_LOGS to REASSIGN (Audit Log)
        await db
            .collection("CUSTOMER_LOGS")
            .doc(activeLogId)
            .set(customerLogsMap, SetOptions(merge: true));

        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(activeLogId)
            .set(newConnectionMap, SetOptions(merge: true));

        // Merge full existing customer data into CUSTOMER_CARE_PENDING_TASKS so Pending Tasks screen can display it with all products/customer info
        final pendingTaskMap = {
          ...existingCustomerData,
          ...newConnectionMap,
          "DOC_ID": phoneOrderId,
          "ID": phoneOrderId,
          "ACTIVE_LOG_ID": activeLogId,
          "CALL_TYPE": "NEW_CONNECTION",
          "CALLED_STATUS": "Pending",
        };
        await db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(phoneOrderId)
            .set(pendingTaskMap, SetOptions(merge: true));

        updateLocalTaskStatus(phoneOrderId, 'REJECTED', remarks: finalReason);
        notifyListeners();
      } else {
        ticketPendingTasks.removeWhere((e) => e.docId == phoneOrderId);
        await db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(phoneOrderId)
            .set(phoneOrderMap, SetOptions(merge: true));
        await db
            .collection("CUSTOMER_LOGS")
            .doc(phoneOrderId)
            .set(cancelMapForCustomerCare, SetOptions(merge: true));
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(phoneOrderId)
            .set(phoneOrderMap, SetOptions(merge: true));
      }
    } else {
      print("herere11111");
      cancelMap["ORDER_TYPE"] = 'DSR';
      await db
          .collection("STOCKS")
          .doc(routeId)
          .collection("STOCK_TRANSFER")
          .doc("${customerData.route}_$key")
          .set(cancelMap);
      db.collection("BILLS").doc("${customerData.route}_$key").set(cancelMap);
      // db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(DateTime.now().microsecondsSinceEpoch.toString()).set(cancelMapForCustomerCare,SetOptions(merge: true));
      db
          .collection("CUSTOMER_LOGS")
          .doc(DateTime.now().microsecondsSinceEpoch.toString())
          .set(cancelMapForCustomerCare, SetOptions(merge: true));
      if (customerData.lastServiceDate != null) {
        bool inactive = isCustomerInactive(customerData.lastServiceDate!);
        if (inactive) {
          print("hereeeeee123400");
          await db.collection("CUSTOMERS").doc(customerData.customerId).set(
              {"CUSTOMER_STATUS": "INACTIVE", "INACTIVE_DATE": DateTime.now()},
              SetOptions(merge: true));
        }
      }
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      // fetchSaleBuildings('pending',firstDate,endDate,routeId,route!,regionId!,section!);
      removeCustomerFromFilter(customerData.customerId);
    }

    final cancelledDsrMap = {
      'CANCELLED_DATE': addedDate,
      'REGION': customerData.region,
      'ROUTE': customerData.route,
      'CUSTOMER_CODE': customerData.customerCode,
      'CUSTOMER_ID': customerData.customerId,
      'CUSTOMER_NAME': customerData.customerName,
      'CUSTOMER_PHONE': customerData.customerPhone,
      'LOCATION': customerData.location,
      'BUILDING_NAME': customerData.buildingName,
      'BUILDING_NUMBER': customerData.buildingNumber,
      'ROOM': customerData.roomNumber,
      'SERVICE_DAY': customerData.serviceDay,
      'CANCELLED_REASON': finalReason,
      'CANCELLED_TYPE': (cancellationTye == "Unavailable" ||
              cancellationTye == "Customer Unavailable")
          ? "Customer Unavailable"
          : "Customer Cancelled",
      'CANCELLED_STAFF':
          (userData["userName"] != null && userData["userName"]!.isNotEmpty)
              ? userData["userName"]!
              : "Staff",
      'CANCELLED_STAFF_ID': userData["userId"] ?? '',
      'CANCELLED_STAFF_TYPE':
          (userData["job_role"] != null && userData["job_role"]!.isNotEmpty)
              ? userData["job_role"]!
              : "Staff",
      'CUSTOMER_CATEGORY': customerData.classification,
    };

    String docIdForCancelledDsr =
        (phoneOrderId != null && phoneOrderId.isNotEmpty)
            ? phoneOrderId
            : "${customerData.route}_$key";

    await db
        .collection("CANCELLED_DSR")
        .doc(docIdForCancelledDsr)
        .set(cancelledDsrMap);

    notifyListeners();
    db
        .collection("CUSTOMERS")
        .doc(customerData.customerId)
        .collection("DSR_REMARKS")
        .doc(DateTime.now().microsecondsSinceEpoch.toString())
        .set({
      "REMARKS": finalReason,
      "CANCELLED_USER_TYPE": "Salesman",
      "CANCELLED_USER": userData["userName"],
      "CANCELLED_USER_PHONE": userData["phoneNumber"],
      "CANCELLED_USER_DESIGNATION": userData["job_role"],
      "CANCELLED_DATE": addedDate,
      "CANCELLED_DATE_MILLIS": DateTime.now().microsecondsSinceEpoch,
    }, SetOptions(merge: true));
    log("Customer remarks added successfully ${customerData.customerId}");
  }

  Future<void> updatePhoneOrderAcknowledgmentStatus(
      String phoneOrderId, String status, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updatePhoneOrderAcknowledgmentStatus',
    );
    final messenger = ScaffoldMessenger.of(context);
    try {
      final userData = await getUserData();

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

      await db.collection("PHONE_ORDERS").doc(phoneOrderId).update({
        "ACKNOWLEDGMENT_STATUS": status,
        "ACKNOWLEDGED_AT": ts,
        "ACKNOWLEDGED_BY": userData["userName"] ?? "",
        "ACKNOWLEDGED_BY_ID": userData["userId"] ?? "",
      });
      session.trackUpdate('PHONE_ORDERS', 'doc');

      // Also update in CUSTOMER_CARE_LOGS if it exists there
      await db.collection("CUSTOMER_CARE_LOGS").doc(phoneOrderId).update({
        "ACKNOWLEDGMENT_STATUS": status,
        "ACKNOWLEDGED_AT": ts,
        "ACKNOWLEDGED_BY": userData["userName"] ?? "",
        "ACKNOWLEDGED_BY_ID": userData["userId"] ?? "",
      }).catchError((e) {
        print("Not in CUSTOMER_CARE_LOGS");
        session.trackUpdate('CUSTOMER_CARE_LOGS', 'doc');
        // ignore: invalid_return_type_for_catch_error
        return Future.value();
      });

      // Also update in CUSTOMER_LOGS if it exists there
      await db.collection("CUSTOMER_LOGS").doc(phoneOrderId).update({
        "ACKNOWLEDGMENT_STATUS": status,
        "ACKNOWLEDGED_AT": ts,
        "ACKNOWLEDGED_BY": userData["userName"] ?? "",
        "ACKNOWLEDGED_BY_ID": userData["userId"] ?? "",
      }).catchError((e) {
        print("Not in CUSTOMER_LOGS");
        session.trackUpdate('CUSTOMER_LOGS', 'doc');
        // ignore: invalid_return_type_for_catch_error
        return Future.value();
      });

      // Also update in CUSTOMER_CARE_PENDING_TASKS if it exists there
      await db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(phoneOrderId)
          .update({
        "ACKNOWLEDGMENT_STATUS": status,
        "ACKNOWLEDGED_AT": ts,
        "ACKNOWLEDGED_BY": userData["userName"] ?? "",
        "ACKNOWLEDGED_BY_ID": userData["userId"] ?? "",
      }).catchError((e) {
        print("Not in CUSTOMER_CARE_PENDING_TASKS");
        // ignore: invalid_return_type_for_catch_error
        return Future.value();
      });
      session.trackUpdate('PHONE_ORDERS', 'doc');

      // Also update in CUSTOMER_LOGS if it exists there
      await db.collection("CUSTOMER_LOGS").doc(phoneOrderId).update({
        "ACKNOWLEDGMENT_STATUS": status,
        "ACKNOWLEDGED_AT": ts,
        "ACKNOWLEDGED_BY": userData["userName"] ?? "",
        "ACKNOWLEDGED_BY_ID": userData["userId"] ?? "",
      }).catchError((e) {
        print("Not in CUSTOMER_LOGS");
        session.trackUpdate('PHONE_ORDERS', 'doc');
        // ignore: invalid_return_type_for_catch_error
        return Future.value();
      });

      // Also update in CUSTOMER_CARE_PENDING_TASKS if it exists there
      await db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(phoneOrderId)
          .update({
        "ACKNOWLEDGMENT_STATUS": status,
        "ACKNOWLEDGED_AT": ts,
        "ACKNOWLEDGED_BY": userData["userName"] ?? "",
        "ACKNOWLEDGED_BY_ID": userData["userId"] ?? "",
      }).catchError((e) {
        print("Not in CUSTOMER_CARE_PENDING_TASKS");
        session.trackUpdate('CUSTOMER_CARE_PENDING_TASKS', 'doc');
        // ignore: invalid_return_type_for_catch_error
        return Future.value();
      });

      // Update local lists
      int index = saleManPhoneOrdersList
          .indexWhere((order) => order.phoneOrderId == phoneOrderId);
      if (index != -1) {
        saleManPhoneOrdersList[index].acknowledgmentStatus = status;
      }

      int filterIndex = filterSaleManPhoneOrdersList
          .indexWhere((order) => order.phoneOrderId == phoneOrderId);
      if (filterIndex != -1) {
        filterSaleManPhoneOrdersList[filterIndex].acknowledgmentStatus = status;
      }

      notifyListeners();

      messenger.showSnackBar(SnackBar(
        content: Text("Task ${status.toLowerCase()} successfully"),
        backgroundColor: status == 'ACCEPTED' ? Colors.green : Colors.red,
      ));
    } catch (e) {
      print('Error updating acknowledgment status: $e');
      messenger.showSnackBar(const SnackBar(
        content: Text("Failed to update status"),
        backgroundColor: Colors.red,
      ));
    } finally {
      session.end();
    }
  }

  Future<void> updateTicketAcknowledgmentStatus(
      String docId, String status, BuildContext context,
      {String? remarks}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateTicketAcknowledgmentStatus',
    );
    try {
      final tDoc = await db.collection("TICKETS").doc(docId).get();
      final Map<String, dynamic> existingTicketData =
          (tDoc.data() as Map<String, dynamic>?) ?? {};
      final String activeLogId = (existingTicketData['ACTIVE_LOG_ID'] != null &&
              existingTicketData['ACTIVE_LOG_ID'].toString().isNotEmpty)
          ? existingTicketData['ACTIVE_LOG_ID'].toString()
          : docId;

      final careDoc = await db.collection("CUSTOMER_CARE_LOGS").doc(docId).get();
      Map<String, dynamic> existingCareData =
          (careDoc.data() as Map<String, dynamic>?) ?? {};

      if (existingCareData.isEmpty && activeLogId != docId) {
        final activeCareDoc =
            await db.collection("CUSTOMER_CARE_LOGS").doc(activeLogId).get();
        if (activeCareDoc.exists) {
          existingCareData =
              (activeCareDoc.data() as Map<String, dynamic>?) ?? {};
        }
      }

      String smId = (existingCareData['REQUESTED_TYPE_ID'] ??
              existingTicketData['REQUESTED_TYPE_ID'] ??
              existingCareData['SALES_MANAGER_ID'] ??
              existingTicketData['SALES_MANAGER_ID'] ??
              existingCareData['ACKNOWLEDGED_BY_ID'] ??
              '')
          .toString();

      if (smId.isEmpty) {
        if (existingCareData['ASSIGNED_TO'] == 'Sales Manager' ||
            existingTicketData['ASSIGNED_TO'] == 'Sales Manager' ||
            existingCareData['SALESMANAGER_ASSIGNED_TO'] != null) {
          final staffList = existingCareData['ASSIGNED_STAFF_ID'] ??
              existingTicketData['ASSIGNED_STAFF_ID'];
          if (staffList is List && staffList.isNotEmpty) {
            smId = staffList.first.toString();
          }
        }
      }

      final Map<String, dynamic> updateData = {
        "ACKNOWLEDGMENT_STATUS": status,
        "ACKNOWLEDGED_AT": FieldValue.serverTimestamp(),
        if (remarks != null) "REJECTION_REMARK": remarks,
      };

      if (status == "REJECTED") {
        updateData["CALL_TYPE_STATUS"] = "REASSIGN";
        updateData["STATUS"] = "REASSIGN";
        updateData["CALLED_STATUS"] = "Pending";
        if (smId.isNotEmpty) {
          updateData["ASSIGNED_TO"] = "Sales Manager";
          updateData["ASSIGNED_STAFF_ID"] = [smId];
          updateData["SALES_MANAGER_ID"] = smId;
        }
      }

      await db.collection("CUSTOMER_CARE_LOGS").doc(docId).set(updateData, SetOptions(merge: true));
      session.trackUpdate('CUSTOMER_CARE_LOGS', 'doc');

      if (activeLogId != docId) {
        await db.collection("CUSTOMER_CARE_LOGS").doc(activeLogId).set(updateData, SetOptions(merge: true));
      }

      await db.collection("TICKETS").doc(docId).set(updateData, SetOptions(merge: true));

      await db.collection("CUSTOMER_LOGS").doc(activeLogId).set(updateData, SetOptions(merge: true));

      try {
        await db.collection("SERVICE_REQUEST").doc(docId).set(updateData, SetOptions(merge: true));
      } catch (_) {}

      if (status == "REJECTED") {
        if (smId.isNotEmpty) {
          // Task from Sales Manager: Route exclusively to Sales Manager pending list.
          // Delete from CUSTOMER_CARE_PENDING_TASKS so Customer Care never sees it.
          await db
              .collection("CUSTOMER_CARE_PENDING_TASKS")
              .doc(docId)
              .delete();
          if (activeLogId != docId) {
            await db
                .collection("CUSTOMER_CARE_PENDING_TASKS")
                .doc(activeLogId)
                .delete();
          }
        } else {
          // Task directly from Customer Care: Route to Customer Care pending tasks
          final Map<String, dynamic> pendingTaskData = {
            ...existingTicketData,
            ...existingCareData,
            ...updateData,
            "DOC_ID": docId,
            "TICKET_ID": docId,
            "ID": docId,
            "ACTIVE_LOG_ID": activeLogId,
            "CALL_TYPE": (existingCareData['CALL_TYPE'] ?? existingTicketData['CALL_TYPE'] ?? "TICKET").toString(),
            "CALLED_STATUS": "Pending",
            "CALL_TYPE_STATUS": "REASSIGN",
            "STATUS": "REASSIGN",
          };
          await db
              .collection("CUSTOMER_CARE_PENDING_TASKS")
              .doc(docId)
              .set(pendingTaskData, SetOptions(merge: true));
        }
      }

      updateLocalTaskStatus(docId, status, remarks: remarks);
      notifyListeners();
    } catch (e) {
      print("Error updating status: $e");
    } finally {
      session.end();
    }
  }

  Future<void> rescheduleTicketTask(
      String docId, DateTime rescheduledDate, String remark) async {
    print("Rescheduling task $docId to $rescheduledDate");
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetDateOnly = DateTime(rescheduledDate.year, rescheduledDate.month, rescheduledDate.day);
    if (!targetDateOnly.isAfter(today)) {
      throw Exception("Same day or past date reschedule is not allowed. Please select a future date.");
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'rescheduleTicketTask',
    );
    try {
      WriteBatch batch = db.batch();

      Map<String, dynamic> updateData = {
        "CALLED_STATUS": "Rescheduled",
        "CALL_TYPE_STATUS": "RESCHEDULED",
        "ORDER_STATUS": "Rescheduled",
        "PHONE_ORDER_STATUS": "Rescheduled",
        "STATUS": "Rescheduled",
        "RESCHEDULED_DATE": Timestamp.fromDate(rescheduledDate),
        "RESCHEDULED_DATE_STR":
            DateFormat('dd-MM-yyyy').format(rescheduledDate),
        "PHONE_ORDER_RESCHEDULED_DATE":
            DateFormat('dd-MM-yyyy').format(rescheduledDate),
        "DELIVERY_DATE": DateFormat('dd-MM-yyyy').format(rescheduledDate),
        "EFFECTIVE_DATE": Timestamp.fromDate(rescheduledDate),
        "DATE": DateFormat('yyyy-MM-dd')
            .format(rescheduledDate), // Update main date field
        "RESCHEDULED_ACTION_DATE": Timestamp.fromDate(now),
        "RESCHEDULED_ACTION_DATE_STR": DateFormat('yyyy-MM-dd').format(now),
        "RESCHEDULED_BY_DATE": Timestamp.fromDate(now),
        "REMARKS": remark,
        "RESCHEDULED_REMARK": remark,
        "RESCHEDULED_MESSAGE": remark,
        "RESCHEDULED_REASON": remark,
        "UPDATED_AT": FieldValue.serverTimestamp(),
      };

      print("Update Data for Reschedule: $updateData");

      // Update multiple collections where this task might be stored
      batch.set(db.collection('CUSTOMER_CARE_LOGS').doc(docId), updateData,
          SetOptions(merge: true));
      session.trackWrite('CUSTOMER_CARE_LOGS', 'doc');
      batch.set(db.collection('CUSTOMER_LOGS').doc(docId), updateData,
          SetOptions(merge: true));
      session.trackWrite('CUSTOMER_LOGS', 'doc');
      batch.set(db.collection('PHONE_ORDERS').doc(docId), updateData,
          SetOptions(merge: true));
      session.trackWrite('PHONE_ORDERS', 'doc');
      batch.set(db.collection('CUSTOMER_COMPLAINTS').doc(docId), updateData,
          SetOptions(merge: true));
      session.trackWrite('CUSTOMER_COMPLAINTS', 'doc');

      // Also update SERVICE_REQUEST if it exists
      batch.set(
          db.collection('SERVICE_REQUEST').doc(docId),
          {
            'REQUEST_STATUS': 'RESCHEDULED',
            'POSTPONED_TIME': Timestamp.fromDate(rescheduledDate),
            'DATE': DateFormat('yyyy-MM-dd').format(rescheduledDate),
            ...updateData,
          },
          SetOptions(merge: true));
      session.trackWrite('SERVICE_REQUEST', 'doc');

      await batch.commit();
      print("Reschedule successful for docId: $docId");

      // Update local state: remove from current list as it's no longer for 'today'
      ticketPendingTasks.removeWhere((task) => task.docId == docId);

      // If you have a way to access ServiceRequestControllers, you should also remove it there.
      // For now, notifying listeners will at least update the main task list.
      notifyListeners();
    } catch (e) {
      print("Error in rescheduleTicketTask: $e");
      rethrow;
    } finally {
      session.end();
    }
  }

  void updateLocalTaskStatus(String docId, String status, {String? remarks}) {
    int index = ticketPendingTasks.indexWhere((task) => task.docId == docId);
    if (index != -1) {
      final existing = ticketPendingTasks[index];
      ticketPendingTasks[index] = TicketModelSm(
        docId: existing.docId,
        assignedRoute: existing.assignedRoute,
        buildingName: existing.buildingName,
        calledStatus: existing.calledStatus,
        callType: existing.callType,
        callTypeStatus: existing.callTypeStatus,
        createdAt: existing.createdAt,
        customerCategory: existing.customerCategory,
        customerId: existing.customerId,
        customerName: existing.customerName,
        customerPhone: existing.customerPhone,
        customerCode: existing.customerCode,
        mainIssue: existing.mainIssue,
        region: existing.region,
        regionId: existing.regionId,
        roomNumber: existing.roomNumber,
        floor: existing.floor,
        routeNumber: existing.routeNumber,
        subIssue: existing.subIssue,
        subDetailsIssue: existing.subDetailsIssue,
        dsrBottles: existing.dsrBottles,
        customerPrice: existing.customerPrice,
        buildingNumber: existing.buildingNumber,
        complaintBrief: existing.complaintBrief,
        enquiryId: existing.enquiryId,
        customerMessage: existing.customerMessage,
        addedBy: existing.addedBy,
        addedById: existing.addedById,
        bottleCount: existing.bottleCount,
        bottleType: existing.bottleType,
        complaintDetails: existing.complaintDetails,
        complaintId: existing.complaintId,
        filledFiveGallonBottleId: existing.filledFiveGallonBottleId,
        latitude: existing.latitude,
        longitude: existing.longitude,
        customerStatus: existing.customerStatus,
        customerWhatsapp: existing.customerWhatsapp,
        emailId: existing.emailId,
        buildingLocation: existing.buildingLocation,
        location: existing.location,
        mainRoad: existing.mainRoad,
        streetName: existing.streetName,
        remarks: existing.remarks,
        addedDate: existing.addedDate,
        agreementId: existing.agreementId,
        focCancelled: existing.focCancelled,
        selectedChannel: existing.selectedChannel,
        shiftedBuildingName: existing.shiftedBuildingName,
        shiftedFloor: existing.shiftedFloor,
        shiftedRegion: existing.shiftedRegion,
        shiftedRegionId: existing.shiftedRegionId,
        shiftedRoomNumber: existing.shiftedRoomNumber,
        shiftedRoute: existing.shiftedRoute,
        shiftedRouteId: existing.shiftedRouteId,
        shiftedBuildingNumber: existing.shiftedBuildingNumber,
        shiftedLandMark: existing.shiftedLandMark,
        shiftedStreetName: existing.shiftedStreetName,
        shiftedStreetLat: existing.shiftedStreetLat,
        shiftedStreetLong: existing.shiftedStreetLong,
        shiftedLocation: existing.shiftedLocation,
        shiftedMainRoad: existing.shiftedMainRoad,
        shiftedBuildingId: existing.shiftedBuildingId,
        assignedRegion: existing.assignedRegion,
        assignedRegionId: existing.assignedRegionId,
        orderedProducts: existing.orderedProducts,
        fromCustomer: existing.fromCustomer,
        acknowledgmentStatus: status,
        rejectionRemark: remarks ?? existing.rejectionRemark,
      );
    }
  }

  bool isCustomerInactive(DateTime lastServiceDate) {
    final currentDate = DateTime.now();
    final difference = currentDate.difference(lastServiceDate).inDays;
    return difference > 42; // More than 4 weeks
  }

  String? _cachedSection;

  String? get section => _cachedSection;

  Future<String?> salesmanSection() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? section = prefs.getString('section');
    String? result = section?.replaceFirst('Section ', '');
    _cachedSection = result; // Cache the result
    notifyListeners();
    return result;
  }

  Future<void> setSalesmanSection(String value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('section', value);
    _cachedSection = value.replaceFirst('Section ', ''); // Update cache
    notifyListeners();
  }

  // Optional: Method to initialize or refresh the section
  Future<void> initializeSection() async {
    print("fkmmmmmmmmmmmmmmmmmm $_cachedSection ");
    if (_cachedSection == null) {
      await salesmanSection();
    }
  }

  // Clear cache if needed
  void clearCachedSection() {
    _cachedSection = null;
    notifyListeners();
  }

  bool isBuildingLoad = false;
  int pendingBuildingCustomersCount = 0;
  int completedBuildingCustomersCount = 0;
  int cancelledBuildingCustomersCount = 0;

  // Future<void> fetchSaleBuildings(
  //   String type, // "cancelled", "completed", "pending"
  //   var startDate,
  //   var endDate,
  //   String routeId,
  //   String routeNumber,
  //   String regionId,
  //   String section,
  // )
  // async {
  //   print('🔴 fetchSaleBuildings called from SALESMAN PROVIDER');
  //   // print('Stack trace: ${StackTrace.current}');  // ADD THIS LINE
  //
  //   isBuildingLoad = true;
  //   clearHomeCts();
  //
  //   if (type == "cancelled") {
  //     salesBuildingsData = await fetchCancelledSaleCustomers(
  //         startDate, endDate, routeId, routeNumber, regionId, section);
  //   } else if (type == "completed") {
  //     salesBuildingsData = await fetchCompletedSaleCustomers(
  //         startDate, endDate, routeId, routeNumber, regionId, section);
  //   } else if (type == "pending") {
  //     salesBuildingsData = await fetchPendingSaleCustomers(
  //         startDate, endDate, routeId, routeNumber, regionId, section);
  //  // print(salesBuildingsData.printBuildingNames());
  //   }
  //
  //   // If another request started after this one, ignore the result
  //   // if (requestId != _currentRequestId) return;
  //
  //   filterSalesBuildingsData = salesBuildingsData;
  //
  //   print(filterSalesBuildingsData?.buildings.toString());
  //   int count = filterSalesBuildingsData?.buildings.values.fold<int>(0,
  //           (total, building) {
  //         return total +
  //             building.floors.values.fold<int>(0, (floorTotal, floor) {
  //               return floorTotal + floor.enquiries.length;
  //             });
  //       }) ??
  //       0;
  //
  //   if (type == "cancelled") {
  //     cancelledBuildingCustomersCount = count;
  //   } else if (type == "completed") {
  //     completedBuildingCustomersCount = count;
  //   } else if (type == "pending") {
  //     pendingBuildingCustomersCount = count;
  //   }
  //
  //   isBuildingLoad = false;
  //   notifyListeners();
  // }

  // In-memory cache for building document data: Map<BuildingID, Map<String, dynamic>>
  final Map<String, Map<String, dynamic>> _routeBuildingDataCache = {};

  Future<void> fetchSaleBuildings(
    String type,
    DateTime? startDate,
    DateTime? endDate,
    String routeId,
    String routeNumber,
    String regionId,
    String section,
  ) async {
    debugPrint("🏢 [FETCH_SALE_BUILDINGS START] type: $type, route: $routeNumber, region: $regionId, section: $section");
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSaleBuildings',
    );
    isBuildingLoad = true;
    clearHomeCts();
    notifyListeners();

    try {
      final DateTime effectiveDate = startDate ?? DateTime.now();
      final String deliveryDay = DateFormat('EEEE').format(effectiveDate);

      if (type == "cancelled") {
        debugPrint("🏢 [FETCH_SALE_BUILDINGS] Fetching cancelled sale customers...");
        salesBuildingsData = await fetchCancelledSaleCustomers(
          startDate!,
          endDate!,
          routeId,
          routeNumber,
          regionId,
          section,
        );
      }
      else if (type == "completed") {
        debugPrint("🏢 [FETCH_SALE_BUILDINGS] Fetching completed sale customers...");
        salesBuildingsData = await fetchCompletedSaleCustomers(
          startDate,
          endDate,
          routeId,
          routeNumber,
          regionId,
          section,
        );
      } else {
        debugPrint("🏢 [FETCH_SALE_BUILDINGS] Fetching pending sale customers...");
        salesBuildingsData = await fetchPendingSaleCustomers(
          startDate!,
          endDate!,
          routeId,
          routeNumber,
          regionId,
          section,
        );
      }

      debugPrint("🏢 [FETCH_SALE_BUILDINGS] Customer fetch complete. Buildings found: ${salesBuildingsData?.buildings.length ?? 0}");

      if (salesBuildingsData == null || salesBuildingsData!.buildings.isEmpty) {
        filterSalesBuildingsData = salesBuildingsData;
        debugPrint("🏢 [FETCH_SALE_BUILDINGS END] No buildings found, returning early.");
        return;
      }

      final String orderField = getOrderFieldFromDay(deliveryDay);

      // Collect target building IDs needed for sorting
      final targetBuildingIds = salesBuildingsData!.buildings.values
          .map((b) => b.buildingId.trim())
          .where((id) => id.isNotEmpty)
          .toSet()
          .toList();

      // Find building IDs that are not present in the in-memory cache yet
      final missingBuildingIds = targetBuildingIds
          .where((id) => !_routeBuildingDataCache.containsKey(id))
          .toList();

      // Fetch missing buildings from Firestore in chunks of 30 (Firestore limit for whereIn)
      if (missingBuildingIds.isNotEmpty) {
        const int chunkSize = 30;
        for (var i = 0; i < missingBuildingIds.length; i += chunkSize) {
          final chunk = missingBuildingIds.sublist(
            i,
            i + chunkSize > missingBuildingIds.length
                ? missingBuildingIds.length
                : i + chunkSize,
          );

          final buildingsSnap = await FirebaseFirestore.instance
              .collection("BUILDINGS")
              .where('BUILDING_ID', whereIn: chunk)
              .get();

          session.trackRead('BUILDINGS', 'query', buildingsSnap.docs.length);

          for (final doc in buildingsSnap.docs) {
            final data = doc.data();
            final String buildingId =
                (data["BUILDING_ID"] ?? doc.id).toString().trim();
            if (buildingId.isNotEmpty) {
              _routeBuildingDataCache[buildingId] = data;
            }
          }
        }
      }

      final Map<String, int> buildingOrderMap = {};

      for (final buildingId in targetBuildingIds) {
        final data = _routeBuildingDataCache[buildingId];
        if (data == null) continue;

        final dynamic rawValue = data[orderField];

        int orderNo = 0;
        if (rawValue != null) {
          if (rawValue is int) {
            orderNo = rawValue;
          } else if (rawValue is String) {
            orderNo = int.tryParse(rawValue) ?? 0;
          }
        }

        buildingOrderMap[buildingId] = orderNo;
      }

      final sortedEntries = salesBuildingsData!.buildings.entries.toList()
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

      filterSalesBuildingsData = salesBuildingsData!.copyWith(
        buildings: LinkedHashMap.fromEntries(sortedEntries),
      );

      log("filterSalesBuildingsData?.buildings.toString() ${filterSalesBuildingsData?.buildings.values.toString()}");

      final int count = filterSalesBuildingsData!.buildings.values.fold<int>(
        0,
        (total, building) =>
            total +
            building.floors.values.fold<int>(
              0,
              (floorTotal, floor) => floorTotal + floor.enquiries.length,
            ),
      );

      if (type == "cancelled") {
        cancelledBuildingCustomersCount = count;
      } else if (type == "completed") {
        completedBuildingCustomersCount = count;
      } else {
        pendingBuildingCustomersCount = count;
      }
    } catch (e, st) {
      debugPrint('fetchSaleBuildings error: $e\n$st');
    } finally {
      isBuildingLoad = false;
      notifyListeners();
      session.end();
    }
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

  bool isDeliveryToday(String selectedDate) {
    try {
      // Input format: "Thu,07 Aug"
      // We'll parse only the "07 Aug" part
      String datePart = selectedDate.split(',')[1].trim();

      // Add current year to make a full date string
      int currentYear = DateTime.now().year;
      String fullDateStr = "$datePart $currentYear"; // "07 Aug 2025"

      // Parse the selected date
      DateTime selected = DateFormat("dd MMM yyyy").parse(fullDateStr);

      // Get today's date without time
      DateTime today = DateTime.now();
      DateTime todayOnlyDate = DateTime(today.year, today.month, today.day);

      // Compare only the date (ignore time)
      return selected == todayOnlyDate;
    } catch (e) {
      print("Invalid selectedDate format: $e");
      return false;
    }
  }

  String getCount(String from) {
    if (from.toLowerCase() == 'pending') {
      return pendingBuildingCustomersCount.toString();
    } else if (from.toLowerCase() == 'completed') {
      return completedBuildingCustomersCount.toString();
    } else {
      return cancelledBuildingCustomersCount.toString();
    }
  }

  // Future<BuildingsData> fetchPendingSaleCustomers(
  //     var startDate,
  //     var endDate,
  //     String routeId,
  //     String routeNumber,
  //     String regionId,
  //     String section
  //     )
  // async {
  //   isBuildingLoad = true;
  //   filterSalesBuildingsData = null;
  //   salesBuildingsData = null;
  //   notifyListeners();
  //
  //   String today = DateFormat('EEEE').format(startDate);
  //
  //   try {
  //     // Execute all three queries in parallel instead of sequentially
  //     final results = await Future.wait([
  //       // Query 1: Get customers
  //         db.collection('CUSTOMERS')
  //               .where("DELIVERY_DAY", isEqualTo: today)
  //             .where("SECTION", isEqualTo: section)
  //             .where("REGION_ID", isEqualTo: regionId)
  //             .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //           .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
  //             .get(),
  //
  //       // Query 2: Get bills
  //       db.collection("STOCKS").doc(routeId).collection("STOCK_TRANSFER")
  //           .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //           .get(),
  //
  //       // Query 3: Get driver sales
  //       db.collection("DRIVER_SALES")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //           .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
  //           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //           .get(),
  //     ]);
  //
  //     final customersSnapshot = results[0];
  //     final billQuerySnapshot = results[1];
  //     final driverSalesSnapshot = results[2];
  //
  //     // Process customers data efficiently
  //     List<Map<String, dynamic>> rawData = customersSnapshot.docs.map((doc) {
  //       Map<String, dynamic> data = doc.data();
  //       data['id'] = doc.id;
  //       return data;
  //     }).toList();
  //
  //     // Create a Set for O(1) lookup instead of List for O(n) lookup
  //     Set<String> billCustomerIds = billQuerySnapshot.docs
  //         .map((doc) => (doc.data()["CUSTOMER_ID"] ?? "").toString())
  //         .where((id) => id.isNotEmpty)
  //         .toSet(); // Convert to Set for faster lookup
  //
  //     // Filter customers using Set.contains (O(1)) instead of List.contains (O(n))
  //     List<Map<String, dynamic>> filteredCustomers = rawData
  //         .where((customerData) =>
  //     !billCustomerIds.contains((customerData["CUSTOMER_ID"] ?? "").toString()))
  //         .toList();
  //
  //     // Process building IDs efficiently
  //     List<String> buildingIds = driverSalesSnapshot.docs
  //         .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
  //         .where((id) => id.isNotEmpty)
  //         .toList();
  //
  //     return BuildingsData.fromEnquiries(filteredCustomers, buildingIds);
  //
  //   } catch (e) {
  //     // Handle errors appropriately
  //     print('Error fetching pending sale customers: $e');
  //     rethrow;
  //   } finally {
  //     isBuildingLoad = false;
  //     notifyListeners();
  //   }
  // }

  // OPTIMIZED VERSION FOR COMPLETED SALES

  /// vacation status added
  Future<BuildingsData> fetchPendingSaleCustomers(
    DateTime startDate,
    DateTime endDate,
    String routeId,
    String routeNumber,
    String regionId,
    String section,
  )
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPendingSaleCustomers',
    );
    print(routeNumber);
    print(regionId);
    print(section);
    DateTime todayStart = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    String today = DateFormat('EEEE').format(startDate);
    print(today);
    print("aaaaaaaaaaaaaaaaaaa111111111");
    DateTime currentDate = DateTime.now();
    DateTime todayDate =
        DateTime(currentDate.year, currentDate.month, currentDate.day);
    String startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    String endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    try {
      debugPrint("👥 [FETCH_PENDING_CUSTOMERS START] route: $routeNumber, region: $regionId, section: $section");
      await _updateRouteVacationStatus(
          regionId, routeNumber, today, section, todayDate);
      debugPrint("👥 [FETCH_PENDING_CUSTOMERS] Vacation status updated. Starting sequential queries...");

      // Sequential execution reduces peak memory allocation compared to Future.wait parallel deserialization
      final customersSnapshot = await db
          .collection('CUSTOMERS')
          .where("DELIVERY_DAY", arrayContains: today)
          .where("SECTION", isEqualTo: section)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .where("ADDED_DATE", isLessThan: Timestamp.fromDate(todayStart))
          .get();
      debugPrint("👥 [FETCH_PENDING_CUSTOMERS] CUSTOMERS query returned ${customersSnapshot.docs.length} docs.");

      final billQuerySnapshot = await db
          .collection("STOCKS")
          .doc(routeId)
          .collection("STOCK_TRANSFER")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();
      debugPrint("👥 [FETCH_PENDING_CUSTOMERS] STOCKS query returned ${billQuerySnapshot.docs.length} docs.");

      final driverSalesSnapshot = await db
          .collection("DRIVER_SALES")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      debugPrint("👥 [FETCH_PENDING_CUSTOMERS] DRIVER_SALES query returned ${driverSalesSnapshot.docs.length} docs.");

      session.trackRead('CUSTOMERS', 'query', customersSnapshot.docs.length);
      session.trackRead('STOCKS', 'query', billQuerySnapshot.docs.length);
      session.trackRead(
          'DRIVER_SALES', 'query', driverSalesSnapshot.docs.length);

      debugPrint("👥 [FETCH_PENDING_CUSTOMERS] Future.wait completed. CUSTOMERS docs: ${customersSnapshot.docs.length}, STOCKS docs: ${billQuerySnapshot.docs.length}, DRIVER_SALES docs: ${driverSalesSnapshot.docs.length}");
      print("today: $today");
      print("section: $section");
      print("regionId: $regionId");
      print("routeNumber: $routeNumber");
      List<Map<String, dynamic>> rawData = customersSnapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();

      // Get billed customer IDs
      Set<String> billCustomerIds = billQuerySnapshot.docs
          .map((doc) => (doc.data()["CUSTOMER_ID"] ?? "").toString())
          .where((id) => id.isNotEmpty)
          .toSet();
      print(billCustomerIds);
      print("billCustomerIds");

      // Process DRIVER_SALES
      Map<String, String> shareTypeByBuilding = {};
      Map<String, List<String>> selectedIdsByBuilding = {};
      List<String> buildingIdsWithYesStatus = [];

      for (var dsDoc in driverSalesSnapshot.docs) {
        final data = dsDoc.data();
        final dsId = dsDoc.id;
        final shareType = data["SHARE_TYPE"]?.toString() ?? "FULL";
        final buildingId = (data["BUILDING_ID"] ?? "").toString();

        if (buildingId.isEmpty) continue;

        if (!buildingIdsWithYesStatus.contains(buildingId)) {
          buildingIdsWithYesStatus.add(buildingId);
        }

        shareTypeByBuilding[buildingId] = shareType;

        if (shareType == "PARTIAL") {
          final selectedSnap = await db
              .collection("DRIVER_SALES")
              .doc(dsId)
              .collection("SELECTED_CUSTOMERS")
              .get();
          session.trackRead('DRIVER_SALES', 'query', selectedSnap.docs.length);

          final ids = selectedSnap.docs.map((d) => d.id).toList();
          selectedIdsByBuilding[buildingId] = ids;
        } else {
          selectedIdsByBuilding[buildingId] = [];
        }
      }

      // ✅ Just remove billed customers - DON'T FILTER BY PARTIAL
      List<Map<String, dynamic>> filteredCustomers = rawData.where((cust) {
        final customerId = (cust["CUSTOMER_ID"] ?? "").toString();
        return customerId.isNotEmpty && !billCustomerIds.contains(customerId);
      }).toList();

      print(
          '✅ Total pending customers (after removing billed): ${filteredCustomers.length}');
      print(
          '📋 Buildings with DRIVER_SALES: ${buildingIdsWithYesStatus.length}');
      print('📋 Share types: $shareTypeByBuilding');
      print('📋 Selected IDs: $selectedIdsByBuilding');

      return BuildingsData.fromEnquiries(
        filteredCustomers,
        buildingIdsWithYesStatus,
        selectedIdsByBuilding,
        shareTypeByBuilding,
      );
    } catch (e) {
      print('❌ Error: $e');
      rethrow;
    } finally {
      session.end();
    }
  } // ✅ Updated version - removes problematic Firestore filter

  final Map<String, String> _vacationCheckedTodayMap = {};

  Future<void> _updateRouteVacationStatus(String regionId, String routeNumber,
      String today, String section, DateTime currentDate,
      {bool forceRefresh = false}) async {
    final String dateKey =
        "${currentDate.year}-${currentDate.month}-${currentDate.day}";
    final String cacheKey = "$regionId:$routeNumber:$section:$dateKey";

    if (!forceRefresh && _vacationCheckedTodayMap[cacheKey] == dateKey) {
      debugPrint(
          "⚡ [CACHE HIT] Skipping _updateRouteVacationStatus: Already updated today for $cacheKey");
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: '_updateRouteVacationStatus',
    );
    try {
      // Get ALL customers in this route (no vacation filter to avoid index issues)
      final snapshot = await db
          .collection('CUSTOMERS')
          .where("DELIVERY_DAY", arrayContains: today)
          .where("SECTION", isEqualTo: section)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();
      session.trackRead('CUSTOMERS', 'query', snapshot.docs.length);

      if (snapshot.docs.isEmpty) {
        print('⚠️ No customers found in this route');
        _vacationCheckedTodayMap[cacheKey] = dateKey;
        return;
      }

      WriteBatch batch = db.batch();
      int batchCount = 0;
      int customersWithVacation = 0;
      int statusUpdated = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data();

        // ✅ Filter in memory - check if has vacation dates
        bool hasVacationDates =
            data['VACATION_FROM'] != null && data['VACATION_TO'] != null;

        if (!hasVacationDates) {
          continue; // Skip customers without vacation dates
        }

        customersWithVacation++;
        String currentStatus = data['CUSTOMER_STATUS'] ?? '';
        String customerName = data['NAME'] ?? data['CUSTOMER_ID'] ?? 'Unknown';

        bool isOnVacation = _isCustomerOnVacation(data, currentDate);
        String newStatus = isOnVacation ? 'VACATION' : 'ACTIVE';

        // Only update if status changed
        if (currentStatus != newStatus) {
          batch.update(doc.reference, {
            'CUSTOMER_STATUS': newStatus,
            'LAST_STATUS_UPDATE': FieldValue.serverTimestamp(),
          });
          session.trackUpdate('CUSTOMERS', 'doc');
          batchCount++;
          statusUpdated++;
          if (batchCount >= 500) {
            await batch.commit();
            batch = db.batch();
            batchCount = 0;
          }
        }
      }

      if (batchCount > 0) {
        await batch.commit();
      }
      _vacationCheckedTodayMap[cacheKey] = dateKey;
    } catch (e) {
      print('Error updating route vacation status: $e');
    } finally {
      session.end();
    }
  }

  void clearAllSalesmanCaches() {
    _vacationCheckedTodayMap.clear();
    accessoriesList.clear();
    petBottlesList.clear();
    fiveGallonList.clear();
    debugPrint("🧹 Cleared all Salesman Provider memory caches");
  }

  bool _isCustomerOnVacation(
      Map<String, dynamic> customerData, DateTime currentDate) {
    // Check if required fields exist
    if (!customerData.containsKey("VACATION_FROM") ||
        !customerData.containsKey("VACATION_TO")) {
      return false;
    }

    // Check for null values
    if (customerData["VACATION_FROM"] == null ||
        customerData["VACATION_TO"] == null) {
      return false;
    }

    try {
      DateTime vacationFrom;
      DateTime vacationTo;

      // Parse VACATION_FROM
      var fromValue = customerData["VACATION_FROM"];
      if (fromValue is Timestamp) {
        vacationFrom = fromValue.toDate();
      } else if (fromValue is String) {
        vacationFrom = DateTime.parse(fromValue);
      } else {
        print('⚠️ Unexpected VACATION_FROM type: ${fromValue.runtimeType}');
        return false;
      }

      // Parse VACATION_TO
      var toValue = customerData["VACATION_TO"];
      if (toValue is Timestamp) {
        vacationTo = toValue.toDate();
      } else if (toValue is String) {
        vacationTo = DateTime.parse(toValue);
      } else {
        print('⚠️ Unexpected VACATION_TO type: ${toValue.runtimeType}');
        return false;
      }

      // Normalize dates to remove time portion (midnight)
      currentDate =
          DateTime(currentDate.year, currentDate.month, currentDate.day);
      vacationFrom =
          DateTime(vacationFrom.year, vacationFrom.month, vacationFrom.day);
      vacationTo = DateTime(vacationTo.year, vacationTo.month, vacationTo.day);

      // ✅ Explicit check:
      // If today == vacationFrom, immediately return true
      if (currentDate.isAtSameMomentAs(vacationFrom)) {
        return true;
      }

      // ✅ Check if today is within the vacation range (inclusive)
      bool isInVacation = (currentDate.isAfter(vacationFrom) ||
              currentDate.isAtSameMomentAs(vacationFrom)) &&
          (currentDate.isBefore(vacationTo) ||
              currentDate.isAtSameMomentAs(vacationTo));

      return isInVacation;
    } catch (e) {
      return false;
    }
  }

  Future<BuildingsData> fetchCompletedSaleCustomers(
      var startDate,
      var endDate,
      String routeId,
      String routeNumber,
      String regionId,
      String section) async {
    String today = DateFormat('EEEE').format(startDate);
    print(routeId);
    print("routeId");
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCompletedSaleCustomers',
    );

    // ✅ String format
    String startDateStr = startDate is DateTime
        ? "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00"
        : startDate.toString();
    String endDateStr = endDate is DateTime
        ? "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59"
        : endDate.toString();

    try {
      // Execute all three queries in parallel for maximum speed
      final results = await Future.wait([
        // Query 1: Get customers - only fetch required fields
        db
            .collection('CUSTOMERS')
            .where("DELIVERY_DAY", arrayContains: today)
            .where("SECTION", isEqualTo: section)
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .get(),

        // Query 2: Get completed bills with sorting at database level
        db
            .collection("STOCKS")
            .doc(routeId)
            .collection("STOCK_TRANSFER")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("ADDED_TYPE", isEqualTo: "DSR")
            .where("STATUS", isEqualTo: "COMPLETED")
            .orderBy('ADDED_BY_DATE', descending: true)
            .get(),

        // Query 3: Get driver sales
        db
            .collection("DRIVER_SALES")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDateStr)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDateStr)
            .get(),
      ]);

      final customersSnapshot = results[0];
      final billQuerySnapshot = results[1];
      final driverSalesSnapshot = results[2];

      session.trackRead('CUSTOMERS', 'query', customersSnapshot.docs.length);
      session.trackRead('STOCKS', 'query', billQuerySnapshot.docs.length);
      session.trackRead(
          'DRIVER_SALES', 'query', driverSalesSnapshot.docs.length);
      // Build customer map for O(1) lookups
      Map<String, Map<String, dynamic>> customerMap = {};
      for (var doc in customersSnapshot.docs) {
        Map<String, dynamic> data = doc.data();
        data['id'] = doc.id;
        String customerId = (data["CUSTOMER_ID"] ?? "").toString();
        if (customerId.isNotEmpty) {
          customerMap[customerId] = data;
        }
      }

      // Build optimized customer-bill mapping with dates and DSR snapshot
      Map<String, String> customerBillDates = {};
      Map<String, int> customerBillDsr = {};
      for (var doc in billQuerySnapshot.docs) {
        final bData = doc.data();
        String customerId = (bData["CUSTOMER_ID"] ?? "").toString();
        if (customerId.isNotEmpty && customerMap.containsKey(customerId)) {
          // Only store if we haven't seen this customer yet (since bills are already sorted)
          customerBillDates.putIfAbsent(
              customerId, () => bData["ADDED_BY_DATE"].toString());
          if (!customerBillDsr.containsKey(customerId)) {
            int dsr = 0;
            final initDsr = bData["INITIAL_DSR_BOTTLES"];
            if (initDsr is int) {
              dsr = initDsr;
            } else if (initDsr is double) {
              dsr = initDsr.toInt();
            } else if (initDsr is String) {
              dsr = int.tryParse(initDsr) ?? 0;
            }

            if (dsr <= 0) {
              int baseDsr = 0;
              final rawDsr =
                  bData["DSR_BOTTLES"] ?? bData["FILLED_FIVE_GALLON_BOTTLE"];
              if (rawDsr is int) {
                baseDsr = rawDsr;
              } else if (rawDsr is double) {
                baseDsr = rawDsr.toInt();
              } else if (rawDsr is String) {
                baseDsr = int.tryParse(rawDsr) ?? 0;
              }

              int returnBottles = 0;
              final rawReturn = bData["RETURN_BOTTLES"];
              if (rawReturn is int) {
                returnBottles = rawReturn;
              } else if (rawReturn is double) {
                returnBottles = rawReturn.toInt();
              } else if (rawReturn is String) {
                returnBottles = int.tryParse(rawReturn) ?? 0;
              }

              int lostBottles = 0;
              final rawLost = bData["LOST_BOTTLES"];
              if (rawLost is int) {
                lostBottles = rawLost;
              } else if (rawLost is double) {
                lostBottles = rawLost.toInt();
              } else if (rawLost is String) {
                lostBottles = int.tryParse(rawLost) ?? 0;
              }

              dsr = baseDsr + returnBottles + lostBottles;
            }

            if (dsr > 0) {
              customerBillDsr[customerId] = dsr;
            }
          }
        }
      }

      // Create filtered and sorted customers list
      List<Map<String, dynamic>> filteredCustomers =
          customerBillDates.keys.map((customerId) {
        Map<String, dynamic> customerData = Map.from(customerMap[customerId]!);
        customerData['BILL_DATE'] = customerBillDates[customerId];
        if (customerBillDsr.containsKey(customerId)) {
          customerData['DSR_BOTTLES'] = customerBillDsr[customerId];
        }
        return customerData;
      }).toList();

      // Sort by bill date (already sorted from database, but ensuring consistency)
      filteredCustomers.sort((a, b) {
        // final dateA = a['BILL_DATE'] as Timestamp? ?? Timestamp(0, 0);
        // final dateB = b['BILL_DATE'] as Timestamp? ?? Timestamp(0, 0);
        // return dateB.compareTo(dateA);
        final dateA = a['BILL_DATE']?.toString() ?? '';
        final dateB = b['BILL_DATE']?.toString() ?? '';
        return dateB.compareTo(dateA);
      });

      // Process building IDs efficiently
      Set<String> buildingIdsSet = driverSalesSnapshot.docs
          .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
          .where((id) => id.isNotEmpty)
          .toSet();

      List<String> buildingIds = buildingIdsSet.toList();

      return BuildingsData.fromEnquiries(
          filteredCustomers, buildingIds, {}, {});
    } catch (e) {
      print('Error fetching completed sale customers: $e');
      rethrow;
    } finally {
      session.end();
    }
  }

  clearHomeCts() {
    cancelledBuildingCustomersCount = 0;
    filterSalesBuildingsData = null;
    salesBuildingsData = null;
    completedBuildingCustomersCount = 0;
    pendingBuildingCustomersCount = 0;
    notifyListeners();
  }

  // Future<BuildingsData> fetchCancelledSaleCustomers(
  //     DateTime startDate,
  //     DateTime endDate,
  //     String routeNumber,
  //     String section,
  //     ) async {
  //   isBuildingLoad = true;
  //   notifyListeners();
  //
  //   // Step 1: Fetch CANCELLED bills
  //   final querySnapshot = await db
  //       .collection('BILLS')
  //       .where("ROUTE_NUMBER", isEqualTo: routeNumber)
  //       .where("SECTION", isEqualTo: section)
  //       .where("STATUS", isEqualTo: "CANCELLED")
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //       .get();
  //
  //   List<Map<String, dynamic>> filteredData = [];
  //
  //   // Step 2: Filter out CANCELLED bills that have a COMPLETED counterpart
  //   for (var doc in querySnapshot.docs) {
  //     final data = doc.data();
  //     final customerId = data["CUSTOMER_ID"];
  //
  //     // Check if COMPLETED bill exists
  //     final completedQuery = await db
  //         .collection('BILLS')
  //         .where("CUSTOMER_ID", isEqualTo: customerId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("SECTION", isEqualTo: section)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //         .limit(1)
  //         .get();
  //
  //     // If no COMPLETED bill found, add the CANCELLED one
  //     if (completedQuery.docs.isEmpty) {
  //       data['id'] = doc.id;
  //       filteredData.add(data);
  //     }
  //   }
  //
  //   isBuildingLoad = false;
  //   notifyListeners();
  //
  //   return BuildingsData.fromEnquiries(filteredData, []);
  // }

// OPTIMIZED VERSION FOR CANCELLED SALES
  Future<BuildingsData> fetchCancelledSaleCustomers(
    DateTime startDate,
    DateTime endDate,
    String routeId,
    String routeNumber,
    String regionId,
    String section,
  ) async {
    String startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    String endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    print("asdddddddddddddddd");

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCancelledSaleCustomers',
    );
    try {
      // Execute both queries in parallel instead of sequentially
      final results = await Future.wait([
        // Query 1: Get cancelled bills with sorting at database level
        db
            .collection('BILLS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("SECTION", isEqualTo: section)
            .where("STATUS", isEqualTo: "CANCELLED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .orderBy("ADDED_BY_DATE", descending: true)
            .get(),

        // Query 2: Get ALL completed bills in one query (no batching needed)
        db
            .collection("STOCKS")
            .doc(routeId)
            .collection("STOCK_TRANSFER")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("SECTION", isEqualTo: section)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .get(),
      ]);

      final cancelledSnapshot = results[0];
      final completedSnapshot = results[1];

      session.trackRead('BILLS', 'query', cancelledSnapshot.docs.length);
      session.trackRead('STOCKS', 'query', completedSnapshot.docs.length);

      // Build cancelled bills data with efficient processing
      List<Map<String, dynamic>> cancelledData = [];
      Set<String> cancelledCustomerIds = {};

      for (var doc in cancelledSnapshot.docs) {
        print("Processing cancelled bill: ${doc.id}");
        final data = doc.data();
        data['id'] = doc.id;
        cancelledData.add(data);

        String customerId = (data["CUSTOMER_ID"] ?? "").toString();
        if (customerId.isNotEmpty) {
          cancelledCustomerIds.add(customerId);
        }
      }

      // Build Set of completed customer IDs for O(1) lookup
      Set<String> completedCustomerIds = completedSnapshot.docs
          .map((doc) => (doc.data()["CUSTOMER_ID"] ?? "").toString())
          .where((id) => id.isNotEmpty)
          .toSet();

      // Filter cancelled bills that don't have completed counterparts
      // Since cancelledData is already sorted from database, maintain that order
      final filteredData = cancelledData
          .where((data) => !completedCustomerIds.contains(data["CUSTOMER_ID"]))
          .toList();

      return BuildingsData.fromEnquiries(filteredData, [], {}, {});
    } catch (e) {
      print('Error fetching cancelled sale customers: $e');
      rethrow;
    } finally {
      session.end();
    }
  }

  Future<String> shareToDriverSalesBuildings(
      String buildingId, String buildingName, String section) async {
    final userData = await getUserData();

    final session = FirestoreLogger.I.startSession(
      functionName: 'shareToDriverSalesBuildings',
    );

    // 🔥 CHECK IF EXISTING DRIVER_SALES ENTRY EXISTS FOR TODAY
    final startDate =
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    final endDate =
        startDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    print('$buildingId $startDate $endDate FMRFRMFRFKRFM ');
    final existing = await db
        .collection("DRIVER_SALES")
        .where("BUILDING_ID", isEqualTo: buildingId)
        .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
        .get();
    session.trackRead('DRIVER_SALES', 'query', existing.docs.length);

    String docId;

    // If exists → reuse original ID and UPDATE to FULL
    if (existing.docs.isNotEmpty) {
      docId = existing.docs.first.id;
      print('🔄 Reusing existing DRIVER_SALES doc: $docId');

      // Update existing doc to FULL (this will override PARTIAL if it was partial)
      await db.collection("DRIVER_SALES").doc(docId).update({
        "SHARE_TYPE": "FULL",
        "UPDATED_DATE": DateTime.now(),
        "UPDATED_BY_ID": userData["userId"] ?? "",
        "UPDATED_BY_NAME": userData["userName"] ?? "",
      });
      session.trackUpdate('DRIVER_SALES', 'doc');

      // 🔥 IMPORTANT: Delete SELECTED_CUSTOMERS subcollection since it's now FULL
      final selectedCustomersSnap = await db
          .collection("DRIVER_SALES")
          .doc(docId)
          .collection("SELECTED_CUSTOMERS")
          .get();
      session.trackRead(
          'DRIVER_SALES', 'query', selectedCustomersSnap.docs.length);

      for (var doc in selectedCustomersSnap.docs) {
        await doc.reference.delete();
        session.trackDelete('DRIVER_SALES', 'doc');
      }
      print(
          '🗑️ Deleted ${selectedCustomersSnap.docs.length} selected customers (now FULL)');
    } else {
      // Else create new doc
      docId = "DS${DateTime.now().millisecondsSinceEpoch}";
      print('✨ Creating new DRIVER_SALES doc: $docId');

      HashMap<String, Object> shareMap = HashMap();
      shareMap["ADDED_DATE"] = DateTime.now();
      shareMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
      shareMap["ADDED_BY_ID"] = userData["userId"] ?? "";
      shareMap["ADDED_BY_NAME"] = userData["userName"] ?? "";
      shareMap["ADDED_BY_PHONE"] = userData["phoneNumber"] ?? "";
      shareMap["ADDED_BY_DESIGNATION"] =
          (userData["job_role"] ?? "").toUpperCase();
      shareMap["ROUTE_NUMBER"] = userData["route"] ?? "";
      shareMap["REGION"] = userData["region"] ?? "";
      shareMap["REGION_ID"] = userData["regionId"] ?? "";
      shareMap["BUILDING_ID"] = buildingId;
      shareMap["BUILDING_NAME"] = buildingName;
      shareMap["SECTION"] = section;
      shareMap["SHARE_TYPE"] = "FULL";

      await db.collection("DRIVER_SALES").doc(docId).set(shareMap);
      session.trackWrite('DRIVER_SALES', 'doc');
    }
    session.end();

    return docId;
  }

  TextEditingController dateController = TextEditingController(
    text: DateFormat('E,dd MMM').format(DateTime.now()),
  );

  Future<void> selectDateDialogue({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
    Color? iconColor,
    Function(DateTime)? onDateSelected,
  }) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      lastDate: lastDate,
      firstDate: firstDate,
      initialDate: initialDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: iconColor != null
                ? ColorScheme.light(primary: iconColor)
                : Theme.of(context).colorScheme,
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('E,dd MMM').format(pickedDate);
      updateHomeDate(formattedDate, pickedDate);
      if (onDateSelected != null) {
        onDateSelected(pickedDate);
      }
    }
    return;
  }

  Future<String> getOrCreateDriverSalesDoc({
    required String buildingId,
    required String buildingName,
    required String section,
  }) async {
    final userData = await getUserData();

    // Check if existing DRIVER_SALES entry already exists for today
    final startDate =
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    final endDate =
        startDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    final existing = await db
        .collection("DRIVER_SALES")
        .where("BUILDING_ID", isEqualTo: buildingId)
        .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
        .get();

    // If exists → reuse original ID
    if (existing.docs.isNotEmpty) {
      return existing.docs.first.id;
    }
    // Else create new
    final String key = "DS${DateTime.now().millisecondsSinceEpoch}";
    print('UUUUDIIDIIDDDDDD  $key');

    await db.collection("DRIVER_SALES").doc(key).set({
      "ADDED_DATE": DateTime.now(),
      "ADDED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
      "ADDED_BY_ID": userData["userId"] ?? "",
      "ADDED_BY_NAME": userData["userName"] ?? "",
      "ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
      "ADDED_BY_DESIGNATION": (userData["job_role"] ?? "").toUpperCase(),
      "ROUTE_NUMBER": userData["route"] ?? "",
      "REGION": userData["region"] ?? "",
      "REGION_ID": userData["regionId"] ?? "",
      "BUILDING_ID": buildingId,
      "BUILDING_NAME": buildingName,
      "SECTION": section,
      "SHARE_TYPE": "PARTIAL",
    });

    return key;
  }

  Future<void> shareSingleCustomerToDriver({
    required String buildingId,
    required String buildingName,
    required String section,
    required String customerId,
  }) async {
    // Get or create DRIVER_SALES document
    String dsId = await getOrCreateDriverSalesDoc(
      buildingId: buildingId,
      buildingName: buildingName,
      section: section,
    );

    print('$dsId Driver Slaes IDDD ');
    // Update SHARE_TYPE to partial (in case it was full)
    await db.collection("DRIVER_SALES").doc(dsId).update({
      "SHARE_TYPE": "PARTIAL",
    });

    // Add customer inside subcollection
    await db
        .collection("DRIVER_SALES")
        .doc(dsId)
        .collection("SELECTED_CUSTOMERS")
        .doc(customerId)
        .set({
      "customerId": customerId,
      "addedAt": DateTime.now(),
    });
  }

  DateTime salesManHomeDateTime = DateTime.now();
  updateHomeDate(String formattedDate, DateTime dateTime) {
    salesManHomeDateTime = dateTime;
    dateController.text = formattedDate;
    notifyListeners();
  }

  // Future<CustomerDetailsModel?> searchPhoneOrCustomerIdForDetails(String route,String regionId,String query) async {
  //   print("jnfjffnfnjfnfjfnfjn : "+route);
  //   print("regionId : "+regionId);
  //   print("queryquery : "+query);
  //   try {
  //     final phoneSnapshot = await db
  //         .collection('CUSTOMERS')
  //         // .where("REGION_ID", isEqualTo: regionId)
  //         .where("ROUTE_NUMBER", isEqualTo: route)
  //         .where('CUSTOMER_PHONE', isEqualTo: query.trim())
  //         // .where('PHONE', isGreaterThanOrEqualTo: query.trim())
  //         // .where('PHONE', isLessThanOrEqualTo: '$query\uf8ff'.trim())
  //         .get();
  //     if (phoneSnapshot.docs.first.exists) {
  //       debugPrint('Customer with phone  exist');
  //       try{
  //         return CustomerDetailsModel.fromMap(phoneSnapshot.docs.first.data(), phoneSnapshot.docs.first.id);
  //       }
  //       catch(e){
  //
  //       }
  //     } else {
  //       debugPrint('Customer with phone does not exist');
  //       return null;
  //     }
  //
  //   } catch (e) {
  //     debugPrint('Error getting customer profile111111: $e');
  //     return null;
  //   }
  //   return null;
  // }
  List<CustomerDetailsModel> phoneOrderSearchResultList = [];

  void setPhoneOrderSearchResultList(List<CustomerDetailsModel> list) {
    phoneOrderSearchResultList = list;
    notifyListeners();
  }

  void clearPhoneOrderSearchResultList() {
    phoneOrderSearchResultList = [];
    notifyListeners();
  }

  bool isPhoneOrderSearchLoading = false;

  void setPhoneOrderSearchLoading(bool value) {
    isPhoneOrderSearchLoading = value;
    notifyListeners();
  }

  Future<List<CustomerDetailsModel>> searchPhoneOrCustomerIdForDetails(
      String fromWhere, String route, String regionId, String query) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> routes = prefs.getStringList('routeString') ?? [];

    print("jnfjffnfnjfnfjfnfjn : $route");
    print("regionId : $regionId");
    print("queryquery : $query");
    List<CustomerDetailsModel> customerList = [];

    try {
      var phoneSnapshot;
      if (fromWhere != 'SALES_EXECUTIVE') {
        phoneSnapshot = await db
            .collection('CUSTOMERS')
            .where("ROUTE_NUMBER", isEqualTo: route)
            .where('CUSTOMER_PHONE', isEqualTo: query.trim())
            .get();
      } else {
        phoneSnapshot = await db
            .collection('CUSTOMERS')
            .where("ROUTE_NUMBER", whereIn: routes)
            .where('CUSTOMER_PHONE', isEqualTo: query.trim())
            .get();
      }

      for (var doc in phoneSnapshot.docs) {
        try {
          final data = doc.data();
          final id = doc.id;
          CustomerDetailsModel customerModel =
              CustomerDetailsModel.fromMap(data, id);

          final customerId = customerModel.customerId;
          if (customerId.isNotEmpty) {
            final couponSnapshot = await db
                .collection('CUSTOMERS')
                .doc(customerId)
                .collection('COUPONS')
                .get();

            if (couponSnapshot.docs.isNotEmpty) {
              Map<String, dynamic> couponsMap = {};
              for (var c in couponSnapshot.docs) {
                couponsMap[c.id] = CouponModel.fromJson(c.data());
              }
              customerModel = customerModel.copyWith(coupons: couponsMap);
            }
          }

          customerList.add(customerModel);
        } catch (e, st) {
          debugPrint('Error parsing customer datasssss: $e, StackTrace: $st');
        }
      }
      return customerList;
    } catch (e, st) {
      debugPrint('Error getting customer list: $e, StackTrace: $st');
      return customerList;
    }
  }

  List<EnquiryModel> advancedSearchList = [];

  advancedSearchForCustomer(String route, String regionId, String floor,
      String roomNumber, String buildingName) async {
    try {
      advancedSearchList.clear();
      final QuerySnapshot<Map<String, dynamic>> querySnapshot;
      if (roomNumber.isEmpty) {
        querySnapshot = await db
            .collection('CUSTOMERS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: route)
            .where("BUILDING_NAME", isEqualTo: buildingName)
            .where("FLOOR", isEqualTo: floor)
            .get();
      } else {
        querySnapshot = await db
            .collection('CUSTOMERS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: route)
            .where("BUILDING_NAME", isEqualTo: buildingName)
            .where("FLOOR", isEqualTo: floor)
            .where("ROOM_NUMBER", isEqualTo: roomNumber)
            .get();
      }

      if (querySnapshot.docs.isNotEmpty) {
        advancedSearchList.clear();
        for (var element in querySnapshot.docs) {
          Map<String, dynamic> map = element.data();
          DateTime enquiryDate = DateTime.now();
          DateTime followUpDate = DateTime.now();
          DateTime followedUpDate = DateTime.now();
          if (map['ENQUIRY_DATE'] != null) {
            Timestamp timestamp = map['ENQUIRY_DATE'];
            enquiryDate = timestamp.toDate();
          }
          if (map['FOLLOW_UP_DATE'] != null) {
            Timestamp timestamp = map['FOLLOW_UP_DATE'];
            followUpDate = timestamp.toDate();
          }
          if (map['FOLLOWUP_STATUS_DATE'] != null) {
            Timestamp timestamp = map['FOLLOWUP_STATUS_DATE'];
            followedUpDate = timestamp.toDate();
          }
          advancedSearchList.add(EnquiryModel(
            map["ENQUIRY_ID"] ?? "",
            map["CUSTOMER_CATEGORY"] ?? "",
            map["BUILDING_NAME"] ?? "",
            map["BUILDING_ID"] ?? "",
            map["SORT_NUMBER"] ?? 0,
            map["CUSTOMER_NAME"] ?? "",
            map["CUSTOMER_PHONE"] ?? "",
            element.id,
            map["ROUTE_NUMBER"] ?? "",
            map["BUILDING_NUMBER"] ?? "",
            map["BUILDING_LOCATION"] ?? "",
            map["DND_STATUS"] ?? "",
            map["RECENTLY_ADDED"] ?? "",
            map["VACATION_STATUS"] ?? "",
            map["ENQUIRY_STATUS"] ?? '',
            map["FOLLOWUP_STATUS"] ?? '',
            map["ROOM_NUMBER"] ?? '',
            map["FLOOR"] ?? '',
            _parseToInt(map["REQUIRED_BOTTLES"]),
            _parseToInt(map["DSR_BOTTLES"]),
            map["CUSTOMER_PRICE"] ?? 0,
            enquiryDate,
            followUpDate,
            followedUpDate,
            map["WHATSAPP_NUMBER"] ?? "",
            map["DELIVERY_DAY"] ?? "",
            map["EMAIL_ID"] ?? "",
            map["LOCATION"] ?? "",
            map["STREET_NAME"] ?? "",
            map["MAIN_ROAD"] ?? "",
            map["ADDED_BY_NAME"] ?? "",
            "",
            double.tryParse(map["LATITUDE"]?.toString() ?? "") ?? 0.0,
            double.tryParse(map["LONGITUDE"]?.toString() ?? "") ?? 0.0,
            map["ADDED_ADMIN_TYPE"] ?? "",
            map["REGION"] ?? "",
            map["LAND_MARK"] ?? "",
            map["ADDED_BY_NAME"] ?? "",
            map["REMARKS"] ?? "",
            map["CUSTOMER_COMMON_REMARK"] ?? "",
            map["SECTION"] ?? "",
            map["CREDIT_LIMIT"] ?? "",
            map["PAYMENT_MODE"] ?? "",
            map["PAYMENT_TERM"] ?? "",
            map["CURRENT_SUPPLIER"] ?? "",
            map["ORDER_STATUS"] ?? "",
            map["PET_BOTTLE_CUSTOMER"] ?? "",
            map["IS_NEW_CUSTOMER_ENQUIRY"] ?? "",
          ));
        }
        print("nfjnfienin : ${advancedSearchList.length}");
        notifyListeners();
      } else {
        advancedSearchList.clear();
      }
    } catch (e) {
      debugPrint('Error getting customer profile: $e');
    }
  }

  /// create phone order functions

  int showDSRSaleCount = 0;
  int dsrSaleCount = 0;
  int dsrReturnCount = 0;

  //  void incrementSale(int activeDsr) {
  //    numberOfCoupons=0;
  //    int netReturnQty = 0;
  //    if (fiveGallonReturnQuantity == 0 && lostDepositQuantity > 0) {
  //      netReturnQty = lostDepositQuantity;
  //    }
  //    else {
  //      netReturnQty = fiveGallonReturnQuantity - lostDepositQuantity;
  //    }
  //
  //    int salesDsr = (activeDsr+extraFiveGallonDepositQty+extraFiveGallonFacilityQty)-netReturnQty;
  //    int returnDsr = activeDsr-netReturnQty;
  //    if(dsrSaleCount<salesDsr){
  //      dsrSaleCount++;
  //
  //    }
  //    if(dsrReturnCount<returnDsr){
  //
  //      int currentValue = int.tryParse(returnDsrCt.text) ?? 0;
  //      currentValue++;
  //      returnDsrCt.text = currentValue.toString();
  //      dsrReturnCount++;
  //    }
  //
  //
  //    // returnDsrCt.text=dsrReturnCount.toString();
  //
  //    if(fiveGallonReturnQuantity<0){
  //      int returnDsrBottle=(int.tryParse(returnDsrCt.text)??0)+fiveGallonReturnQuantity;
  //      if(returnDsrBottle<activeDsr){
  //        returnDsrCt.text=activeDsr.toString();
  //      }else{
  //        returnDsrCt.text=returnDsrBottle.toString();
  //      }
  //
  //    }
  //    else{
  //
  //      // int currentValue = int.tryParse(returnDsrCt.text) ?? 0;
  //      // if(currentValue<activeDsr){
  //      //   print("entered to currentValue : $currentValue");
  //      //   currentValue++;
  //      //   returnDsrCt.text = currentValue.toString();
  //      // }
  //
  //    }
  //
  //    selectedPaymentTypes.clear();
  //    notifyListeners();
  //  }
  //

  // void decrementSale(int activeDsr) {
  //   numberOfCoupons=0;
  //   int currentValue = int.tryParse(returnDsrCt.text) ?? 0;
  //
  //   if(fiveGallonReturnQuantity>0){
  //     int returnDsrBottle=int.tryParse(returnDsrCt.text)??0+fiveGallonReturnQuantity;
  //     if (returnDsrBottle > fiveGallonReturnQuantity) {
  //       dsrSaleCount--;
  //       dsrReturnCount--;
  //       currentValue--;
  //       returnDsrCt.text = currentValue.toString();
  //       selectedPaymentTypes.clear();
  //     }
  //   }
  //   else{
  //     if (currentValue > 0) {
  //       dsrSaleCount--;
  //       dsrReturnCount--;
  //       currentValue--;
  //       returnDsrCt.text = currentValue.toString();
  //       selectedPaymentTypes.clear();
  //     }
  //
  //   }
  //   notifyListeners();
  //
  // }
  //
  //  void setSalesAndReturnCount(int activeDsr) {
  //    int netReturnQty = 0;
  //
  //    if (fiveGallonReturnQuantity == 0 && lostDepositQuantity > 0) {
  //      netReturnQty = lostDepositQuantity;
  //    }
  //    else {
  //      netReturnQty = fiveGallonReturnQuantity - lostDepositQuantity;
  //    }
  //
  //    // int salesDsr = activeDsr + extraFiveGallonDepositQty + extraFiveGallonFacilityQty - netReturnQty;
  //
  //    /// yasar commented
  //    // int salesDsr =   extraFiveGallonDepositQty + extraFiveGallonFacilityQty - netReturnQty;
  //    int salesDsr = (dsrSaleCount+extraFiveGallonDepositQty + extraFiveGallonFacilityQty) - netReturnQty;
  //
  //    dsrSaleCount = salesDsr.clamp(0, double.infinity).toInt();
  //
  //    if(fiveGallonReturnQuantity>0){
  //      int returnDsrBottle=(int.tryParse(returnDsrCt.text)??0)+fiveGallonReturnQuantity;
  //      if(returnDsrBottle>activeDsr){
  //        returnDsrCt.text=activeDsr.toString();
  //      }else{
  //        returnDsrCt.text=returnDsrBottle.toString();
  //      }
  //    }
  //  if(lostDepositQuantity>0){
  //    returnDsrCt.text=dsrSaleCount.toString();
  //    }
  //
  //    notifyListeners();
  //  }

  /// multi agreement new code

  /// new dsr sales count
  List<AgreementType> selectedSaleAgreements = [];

  void setReturnCount2(int activeDsr) {
    numberOfCoupons = 0;

    final int count = int.tryParse(returnDsrCt.text) ?? 0;

    int netReturnQty =
        (fiveGallonReturnQuantity == 0 && lostDepositQuantity > 0)
            ? lostDepositQuantity
            : fiveGallonReturnQuantity - lostDepositQuantity;

    // int maxReturnable = activeDsr - netReturnQty;
    int maxCount =
        (extraFiveGallonDepositQty + extraFiveGallonFacilityQty) - netReturnQty;

    // Clamp count to valid return range
    // dsrReturnCount = count.clamp(0, maxReturnable);
    dsrReturnCount = count;

    dsrSaleCount = maxCount + count;

    selectedPaymentTypes.clear();
    notifyListeners();
  }

  //
  // Future<void> incrementSale(
  //     int activeDsr,
  //     int focBottles,
  //     String routeID,
  //     String productID,
  //     dynamic agreementInput,
  //     CustomerDetailsModel customerData,
  //     BuildContext context
  //     ) async {
  //   numberOfCoupons = 0;
  //
  //   // 🔹 Get current stock count
  //   final int stockCount = await getStockCount(routeID, productID);
  //
  //   if (stockCount <= 0) {
  //     showWarningSnackBar(context,'❌ Stock not available');
  //     print('❌ Stock not available');
  //     return;
  //   }
  //
  //   // 🔹 Normalize agreement input into list
  //   final List<AgreementType> agreements =
  //   agreementInput is AgreementType
  //       ? [agreementInput]
  //       : List<AgreementType>.from(agreementInput);
  //
  //   int extraQty = extraFiveGallonDepositQty + extraFiveGallonFacilityQty;
  //   int lostQty = lostDepositQuantity;
  //   int returnQty = fiveGallonReturnQuantity;
  //   int enteredDsrQty = int.tryParse(returnDsrCt.text) ?? 0;
  //
  //   int maxSale = (activeDsr + focBottles + extraQty) - (lostQty + returnQty);
  //   if (maxSale < 0) maxSale = 0;
  //
  //   // 🔹 Check if we can still sell (based on stock)
  //   int totalSold = dsrSaleCount + soldFocBottles;
  //   if (totalSold >= stockCount) {
  //     showWarningSnackBar(context,'⚠️ Cannot increment — only $stockCount in stock');
  //     print('⚠️ Cannot increment — only $stockCount in stock');
  //     return;
  //   }
  //   // 🔹 Proceed with logic
  //   if (agreements.contains(AgreementType.extra)) {
  //     if (enteredDsrQty < maxSale - extraQty) {
  //       if (enteredDsrQty >= activeDsr) {
  //         setSoldFocCount();
  //         // soldFocBottles++;
  //       } else {
  //         dsrSaleCount++;
  //       }
  //       if (enteredDsrQty < activeDsr + focBottles) {
  //         dsrReturnCount++;
  //       }
  //     }
  //
  //   } else if (agreements.contains(AgreementType.lost)) {
  //     if (dsrSaleCount < maxSale) dsrSaleCount++;
  //     if (enteredDsrQty < activeDsr - lostQty) dsrReturnCount++;
  //
  //   } else if (agreements.contains(AgreementType.returnAgreement)) {
  //     if (dsrSaleCount < maxSale) dsrSaleCount++;
  //     if (enteredDsrQty < activeDsr) dsrReturnCount++;
  //
  //   } else if (agreements.isEmpty) {
  //     if (totalSold < maxSale && totalSold < stockCount) {
  //       print('$dsrSaleCount $activeDsr JFNRJFRNJFRF ');
  //       if (dsrSaleCount == activeDsr) {
  //         setSoldFocCount();
  //         // soldFocBottles++;
  //         dsrReturnCount++;
  //       } else {
  //         dsrSaleCount++;
  //         dsrReturnCount++;
  //       }
  //     }
  //   }
  //   print('$soldFocBottles UUUIIDIDIDIB ');
  //   // 🔹 Update return field and UI
  //   returnDsrCt.text = dsrReturnCount.toString();
  //   selectedPaymentTypes.clear();
  //   notifyListeners();
  //   salesDetailsGrandTotalSum(customerData);
  // }
  bool isIncrementSaleLoading = false;
  bool isUpdatingProduct = false;

  Future<void> incrementSale(
    int activeDsr,
    int focBottles,
    String routeID,
    String productID,
    dynamic agreementInput,
    CustomerDetailsModel customerData,
    BuildContext context,
  )
  async {
    if (isIncrementSaleLoading) return;
    isIncrementSaleLoading = true;

    try {
      numberOfCoupons = 0;

      final int stockCount = await getStockCount(routeID, productID);
      if (stockCount <= 0) {
        showWarningSnackBar(context, '❌ Stock not available');
        return;
      }

      final List<AgreementType> agreements = agreementInput is AgreementType
          ? [agreementInput]
          : List<AgreementType>.from(agreementInput);

      int extraQty = extraFiveGallonDepositQty + extraFiveGallonFacilityQty;
      int lostQty = lostDepositQuantity;
      // int returnQty = fiveGallonReturnQuantity;
      int returnQty = fiveGallonReturnQuantity - fiveGallonReturnFoc;
      if (returnQty < 0) returnQty = 0;
      int enteredDsrQty = int.tryParse(returnDsrCt.text) ?? 0;

      int maxSale = (activeDsr + focBottles + extraQty) - (lostQty + returnQty);
      if (maxSale < 0) maxSale = 0;

      int totalSold = dsrSaleCount + soldFocBottles;
      if (totalSold >= stockCount) {
        showWarningSnackBar(
            context, '⚠️ Cannot increment — only $stockCount in stock');
        return;
      }

      bool incremented = false;
      print(
          "⚡ INCREMENT SALE CALLED - dsrSaleCount=$dsrSaleCount, soldFocBottles=$soldFocBottles, fiveGallonReturnQuantity=$fiveGallonReturnQuantity, fiveGallonReturnFoc=$fiveGallonReturnFoc, dsrReturnCount=$dsrReturnCount");
      print(
          "⚡ INCREMENT SALE - maxSale will be: activeDsr=$activeDsr + focBottles=$focBottles - returnQty=${fiveGallonReturnQuantity}");
      print(
          "🔴 LOST CHECK - lostFocQuantity=$lostFocQuantity, fiveGallonLostFacility=$fiveGallonLostFacility, lostDepositQuantity=$lostDepositQuantity, activeDsr=$activeDsr, focBottles=$focBottles, effectiveMax=${activeDsr + focBottles - lostFocQuantity}, agreements=$agreements");
      print(
          "🟢 INCREMENT VARS - extraQty=$extraQty, maxSale=$maxSale, totalSold=$totalSold, stockCount=$stockCount, enteredDsrQty=$enteredDsrQty");
      // -------------------------------
      // 🚀 MAIN LOGIC
      // -------------------------------
      if (agreements.contains(AgreementType.extra)) {
        if (enteredDsrQty < maxSale - extraQty) {
          if (enteredDsrQty >= activeDsr) {
            setSoldFocCount(customerData);
          } else {
            dsrSaleCount++;
          }
          if (enteredDsrQty < activeDsr + focBottles) {
            dsrReturnCount++;
          }
          incremented = true;
        }
      } else if (agreements.contains(AgreementType.lost)) {
        final int totalLost = fiveGallonLostFacility + lostFocQuantity;
        final int effectiveMaxLost = activeDsr + focBottles - totalLost;
        if (effectiveMaxLost <= 0) {
          showWarningSnackBar(
              context, '⚠️ All bottles marked as lost. Cannot sale.');
          return;
        }
        final int totalSoldNow = dsrSaleCount + soldFocBottles;
        if (totalSoldNow >= effectiveMaxLost) {
          showWarningSnackBar(
              context, '⚠️ Cannot increment — bottles marked as lost.');
          return;
        }
        // if (dsrSaleCount < maxSale) dsrSaleCount++;
        final int effectiveDsr = activeDsr - fiveGallonLostFacility;
        if (dsrReturnCount < effectiveDsr) {
          dsrSaleCount++;
          dsrReturnCount++;
        } else if (soldFocBottles < focBottles - lostFocQuantity) {
          soldFocBottles++;
          focSelectedCountCT.text = soldFocBottles.toString();
        }
        incremented = true;
      }

      /// second............
      // } else if (agreements.contains(AgreementType.lost)) {
      //   if (dsrSaleCount < maxSale) dsrSaleCount++;
      //   if (enteredDsrQty < activeDsr - lostQty) dsrReturnCount++;
      //   incremented = true;
      // }

      /// first.......
      // else if (agreements.contains(AgreementType.returnAgreement)) {
      //   if (dsrSaleCount < maxSale) dsrSaleCount++;
      //   if (enteredDsrQty < activeDsr) dsrReturnCount++;
      //   incremented = true;
      // }
      else if (agreements.contains(AgreementType.returnAgreement)) {
        final int currentTotal = dsrReturnCount + soldFocBottles;
        final int totalReturnMax = activeDsr + focBottles;

        if (currentTotal < totalReturnMax) {
          if (dsrReturnCount < activeDsr + fiveGallonReturnFoc) {
            dsrReturnCount++;
            // ✅ DSR sale = DSR return (1 bottle returned = 1 sold)
            if (dsrSaleCount < activeDsr) dsrSaleCount++;
          } else if (soldFocBottles < focBottles - fiveGallonReturnFoc) {
            soldFocBottles++;
            focSelectedCountCT.text = soldFocBottles.toString();
          }
        }

        incremented = true;
      } else if (agreements.isEmpty) {
        // Try DSR first
        if (dsrSaleCount < activeDsr + extraQty && totalSold < stockCount) {
          dsrSaleCount++;
          dsrReturnCount++;
          incremented = true;
        }
        // Try FOC next
        else if (dsrSaleCount >= activeDsr &&
            soldFocBottles < focBottles &&
            totalSold < stockCount) {
          soldFocBottles++;
          focSelectedCountCT.text = soldFocBottles.toString();
          incremented = true;
        }
        // Error cases
        else if (dsrSaleCount >= activeDsr && soldFocBottles >= focBottles) {
          showWarningSnackBar(context,
              '⚠️ Maximum DSR ($activeDsr) and FOC ($focBottles) bottles reached');
          return;
        } else if (totalSold >= stockCount) {
          showWarningSnackBar(
              context, '⚠️ Cannot increment — only $stockCount in stock');
          return;
        }
      }

      // -------------------------------
      // ❌ Nothing incremented
      // -------------------------------
      if (!incremented) {
        showWarningSnackBar(context, '⚠️ Cannot increment — check limits');
        return;
      }

      // -------------------------------
      // 🔥 COUPON RESET (correct place)
      // -------------------------------
      if (selectedCoupons.isNotEmpty) {
        selectedCoupons.clear();
        paymentControllers["Coupon"]?.clear();
        errorText3 = null;
        notifyListeners();

        showWarningSnackBar(
          context,
          "Coupons cleared because bottle count increased",
        );
      }

      // -------------------------------
      // UI Update
      // -------------------------------
      returnDsrCt.text = dsrReturnCount.toString();
      updateReturnDsrAndFocController(customerData);
      selectedPaymentTypes.clear();
      salesDetailsGrandTotalSum(customerData);
    } finally {
      isIncrementSaleLoading = false;
      notifyListeners();
    }
  }

  // Future<void> bulkIncrementSale(
  //   int count,
  //   int activeDsr,
  //   int focBottles,
  //   String routeID,
  //   String productID,
  //   dynamic agreementInput,
  //   CustomerDetailsModel customerData,
  //   BuildContext context,
  // )
  // async {
  //   if (isIncrementSaleLoading) return;
  //   isIncrementSaleLoading = true;
  //
  //   try {
  //     final int stockCount = await getStockCount(routeID, productID);
  //     if (stockCount <= 0) {
  //       showWarningSnackBar(context, '❌ Stock not available');
  //       return;
  //     }
  //
  //     final List<AgreementType> agreements = agreementInput is AgreementType
  //         ? [agreementInput]
  //         : List<AgreementType>.from(agreementInput);
  //
  //     for (int i = 0; i < count; i++) {
  //       // ── same logic as incrementSale but NO notifyListeners / NO loading flag ──
  //
  //       numberOfCoupons = 0;
  //
  //       int extraQty = extraFiveGallonDepositQty + extraFiveGallonFacilityQty;
  //       int lostQty = lostDepositQuantity;
  //       int returnQty = fiveGallonReturnQuantity - fiveGallonReturnFoc;
  //       if (returnQty < 0) returnQty = 0;
  //       // int enteredDsrQty = int.tryParse(returnDsrCt.text) ?? 0;
  //       int enteredDsrQty = dsrReturnCount;
  //       int maxSale =
  //           (activeDsr + focBottles + extraQty) - (lostQty + returnQty);
  //       if (maxSale < 0) maxSale = 0;
  //       int totalSold = dsrSaleCount + soldFocBottles;
  //
  //       if (totalSold >= stockCount) {
  //         showWarningSnackBar(context, '⚠️ Only $stockCount items in stock');
  //         break;
  //       }
  //
  //       bool incremented = false;
  //
  //       if (agreements.contains(AgreementType.extra)) {
  //         if (enteredDsrQty < maxSale - extraQty) {
  //           if (enteredDsrQty >= activeDsr) {
  //             setSoldFocCount(customerData);
  //           } else {
  //             dsrSaleCount++;
  //           }
  //           if (enteredDsrQty < activeDsr + focBottles) dsrReturnCount++;
  //           incremented = true;
  //         }
  //       } else if (agreements.contains(AgreementType.lost)) {
  //         final int totalLost = fiveGallonLostFacility + lostFocQuantity;
  //         final int effectiveMaxLost = activeDsr + focBottles - totalLost;
  //         if (effectiveMaxLost <= 0) {
  //           showWarningSnackBar(context, '⚠️ All bottles marked as lost.');
  //           break;
  //         }
  //         if (totalSold >= effectiveMaxLost) {
  //           showWarningSnackBar(
  //               context, '⚠️ Cannot increment — bottles marked as lost.');
  //           break;
  //         }
  //         final int effectiveDsr = activeDsr - fiveGallonLostFacility;
  //         if (dsrReturnCount < effectiveDsr) {
  //           dsrSaleCount++;
  //           dsrReturnCount++;
  //         } else if (soldFocBottles < focBottles - lostFocQuantity) {
  //           soldFocBottles++;
  //           focSelectedCountCT.text = soldFocBottles.toString();
  //         }
  //         incremented = true;
  //       } else if (agreements.contains(AgreementType.returnAgreement)) {
  //         final int currentTotal = dsrReturnCount + soldFocBottles;
  //         final int totalReturnMax = activeDsr + focBottles;
  //         if (currentTotal < totalReturnMax) {
  //           if (dsrReturnCount < activeDsr + fiveGallonReturnFoc) {
  //             dsrReturnCount++;
  //             if (dsrSaleCount < activeDsr) dsrSaleCount++;
  //           } else if (soldFocBottles < focBottles - fiveGallonReturnFoc) {
  //             soldFocBottles++;
  //             focSelectedCountCT.text = soldFocBottles.toString();
  //           }
  //         }
  //         incremented = true;
  //       } else if (agreements.isEmpty) {
  //         if (dsrSaleCount < activeDsr && totalSold < stockCount) {
  //           dsrSaleCount++;
  //           dsrReturnCount++;
  //           incremented = true;
  //         } else if (dsrSaleCount >= activeDsr &&
  //             soldFocBottles < focBottles &&
  //             totalSold < stockCount) {
  //           soldFocBottles++;
  //           focSelectedCountCT.text = soldFocBottles.toString();
  //           incremented = true;
  //         } else {
  //           showWarningSnackBar(context, '⚠️ Cannot increment — check limits');
  //           break;
  //         }
  //       }
  //
  //       if (!incremented) break;
  //     }
  //
  //     // ✅ Coupon reset once after all increments
  //     if (selectedCoupons.isNotEmpty) {
  //       selectedCoupons.clear();
  //       paymentControllers["Coupon"]?.clear();
  //       errorText3 = null;
  //       showWarningSnackBar(
  //           context, "Coupons cleared because bottle count increased");
  //     }
  //
  //     // ✅ Single UI update after all iterations complete
  //     returnDsrCt.text = dsrReturnCount.toString();
  //     updateReturnDsrAndFocController(customerData);
  //     selectedPaymentTypes.clear();
  //     salesDetailsGrandTotalSum(customerData);
  //   } finally {
  //     isIncrementSaleLoading = false;
  //     notifyListeners(); // ✅ Called ONCE at the very end
  //   }
  // }
  Future<void> bulkIncrementSale(
      int count,
      int activeDsr,
      int focBottles,
      String routeID,
      String productID,
      dynamic agreementInput,
      CustomerDetailsModel customerData,
      BuildContext context,
      )
  async {
    print("🟣🟣🟣 bulkIncrementSale STARTED — count=$count activeDsr=$activeDsr focBottles=$focBottles");
    print("🟣 BEFORE LOOP — dsrSaleCount=$dsrSaleCount dsrReturnCount=$dsrReturnCount soldFocBottles=$soldFocBottles");
    print("🟣 extraFiveGallonDepositQty=$extraFiveGallonDepositQty extraFiveGallonFacilityQty=$extraFiveGallonFacilityQty");

    if (isIncrementSaleLoading) {
      print("🔴 bulkIncrementSale BLOCKED — isIncrementSaleLoading is already true");
      return;
    }
    isIncrementSaleLoading = true;

    try {
      final int stockCount = await getStockCount(routeID, productID);
      print("🟣 stockCount fetched = $stockCount");

      if (stockCount <= 0) {
        print("🔴 STOCK <= 0 — showing snackbar and returning");
        showWarningSnackBar(context, '❌ Stock not available');
        return;
      }

      final List<AgreementType> agreements = agreementInput is AgreementType
          ? [agreementInput]
          : List<AgreementType>.from(agreementInput);

      print("🟣 agreements resolved = $agreements");

      for (int i = 0; i < count; i++) {
        print("──────────────────────────────────────");
        print("🟢 LOOP i=$i / count=$count START");

        numberOfCoupons = 0;

        int extraQty = extraFiveGallonDepositQty + extraFiveGallonFacilityQty;
        int lostQty = lostDepositQuantity;
        int returnQty = fiveGallonReturnQuantity - fiveGallonReturnFoc;
        if (returnQty < 0) returnQty = 0;
        // int enteredDsrQty = int.tryParse(returnDsrCt.text) ?? 0;
        int enteredDsrQty = dsrReturnCount;
        int maxSale =
            (activeDsr + focBottles + extraQty) - (lostQty + returnQty);
        if (maxSale < 0) maxSale = 0;
        int totalSold = dsrSaleCount + soldFocBottles;

        print("🟢 i=$i — extraQty=$extraQty lostQty=$lostQty returnQty=$returnQty enteredDsrQty=$enteredDsrQty");
        print("🟢 i=$i — maxSale=$maxSale totalSold=$totalSold stockCount=$stockCount");
        print("🟢 i=$i — CURRENT dsrSaleCount=$dsrSaleCount dsrReturnCount=$dsrReturnCount soldFocBottles=$soldFocBottles");

        if (totalSold >= stockCount) {
          print("🔴 i=$i — totalSold >= stockCount → BREAK (stock limit)");
          showWarningSnackBar(context, '⚠️ Only $stockCount items in stock');
          break;
        }

        bool incremented = false;

        if (agreements.contains(AgreementType.extra)) {
          print("🔵 i=$i — branch: EXTRA. condition: enteredDsrQty($enteredDsrQty) < maxSale-extraQty(${maxSale - extraQty}) ?");
          if (enteredDsrQty < maxSale - extraQty) {
            if (enteredDsrQty >= activeDsr) {
              print("🔵 i=$i — enteredDsrQty >= activeDsr → setSoldFocCount()");
              setSoldFocCount(customerData);
            } else {
              print("🔵 i=$i — dsrSaleCount++ (was $dsrSaleCount)");
              dsrSaleCount++;
            }
            if (enteredDsrQty < activeDsr + focBottles) {
              print("🔵 i=$i — dsrReturnCount++ (was $dsrReturnCount)");
              dsrReturnCount++;
            }
            incremented = true;
            print("🔵 i=$i — EXTRA branch SUCCESS. new dsrSaleCount=$dsrSaleCount dsrReturnCount=$dsrReturnCount soldFocBottles=$soldFocBottles");
          } else {
            print("🔴 i=$i — EXTRA branch condition FAILED — enteredDsrQty NOT < maxSale-extraQty");
          }
        } else if (agreements.contains(AgreementType.lost)) {
          print("🔵 i=$i — branch: LOST");
          final int totalLost = fiveGallonLostFacility + lostFocQuantity;
          final int effectiveMaxLost = activeDsr + focBottles - totalLost;
          print("🔵 i=$i — totalLost=$totalLost effectiveMaxLost=$effectiveMaxLost");
          if (effectiveMaxLost <= 0) {
            print("🔴 i=$i — effectiveMaxLost <= 0 → BREAK");
            showWarningSnackBar(context, '⚠️ All bottles marked as lost.');
            break;
          }
          if (totalSold >= effectiveMaxLost) {
            print("🔴 i=$i — totalSold >= effectiveMaxLost → BREAK");
            showWarningSnackBar(
                context, '⚠️ Cannot increment — bottles marked as lost.');
            break;
          }
          final int effectiveDsr = activeDsr - fiveGallonLostFacility;
          if (dsrReturnCount < effectiveDsr) {
            print("🔵 i=$i — dsrSaleCount++ & dsrReturnCount++ (LOST branch, under effectiveDsr=$effectiveDsr)");
            dsrSaleCount++;
            dsrReturnCount++;
          } else if (soldFocBottles < focBottles - lostFocQuantity) {
            print("🔵 i=$i — soldFocBottles++ (LOST branch FOC path)");
            soldFocBottles++;
            focSelectedCountCT.text = soldFocBottles.toString();
          }
          incremented = true;
          print("🔵 i=$i — LOST branch SUCCESS. new dsrSaleCount=$dsrSaleCount dsrReturnCount=$dsrReturnCount soldFocBottles=$soldFocBottles");
        } else if (agreements.contains(AgreementType.returnAgreement)) {
          print("🔵 i=$i — branch: RETURN AGREEMENT");
          final int currentTotal = dsrReturnCount + soldFocBottles;
          final int totalReturnMax = activeDsr + focBottles;
          print("🔵 i=$i — currentTotal=$currentTotal totalReturnMax=$totalReturnMax");
          if (currentTotal < totalReturnMax) {
            if (dsrReturnCount < activeDsr + fiveGallonReturnFoc) {
              print("🔵 i=$i — dsrReturnCount++ (RETURN branch)");
              dsrReturnCount++;
              if (dsrSaleCount < activeDsr) {
                print("🔵 i=$i — dsrSaleCount++ too");
                dsrSaleCount++;
              }
            } else if (soldFocBottles < focBottles - fiveGallonReturnFoc) {
              print("🔵 i=$i — soldFocBottles++ (RETURN branch FOC path)");
              soldFocBottles++;
              focSelectedCountCT.text = soldFocBottles.toString();
            }
          } else {
            print("🔴 i=$i — RETURN branch currentTotal NOT < totalReturnMax — no change made but incremented still set true below");
          }
          incremented = true;
          print("🔵 i=$i — RETURN branch marked incremented=true. new dsrSaleCount=$dsrSaleCount dsrReturnCount=$dsrReturnCount soldFocBottles=$soldFocBottles");
        } else if (agreements.isEmpty) {
          print("🔵 i=$i — branch: EMPTY agreements");
          if (dsrSaleCount < activeDsr && totalSold < stockCount) {
            print("🔵 i=$i — dsrSaleCount++ & dsrReturnCount++ (EMPTY branch, DSR path)");
            dsrSaleCount++;
            dsrReturnCount++;
            incremented = true;
          } else if (dsrSaleCount >= activeDsr &&
              soldFocBottles < focBottles &&
              totalSold < stockCount) {
            print("🔵 i=$i — soldFocBottles++ (EMPTY branch, FOC path)");
            soldFocBottles++;
            focSelectedCountCT.text = soldFocBottles.toString();
            incremented = true;
          } else {
            print("🔴 i=$i — EMPTY branch — ALL conditions failed. dsrSaleCount=$dsrSaleCount activeDsr=$activeDsr soldFocBottles=$soldFocBottles focBottles=$focBottles totalSold=$totalSold stockCount=$stockCount");
            showWarningSnackBar(context, '⚠️ Cannot increment — check limits');
            break;
          }
          print("🔵 i=$i — EMPTY branch result. new dsrSaleCount=$dsrSaleCount dsrReturnCount=$dsrReturnCount soldFocBottles=$soldFocBottles");
        } else {
          print("🔴 i=$i — NO BRANCH MATCHED! agreements=$agreements does not match extra/lost/returnAgreement/isEmpty");
        }

        print("🟢 i=$i — incremented=$incremented");

        if (!incremented) {
          print("🔴 i=$i — incremented=false → BREAK LOOP");
          break;
        }
        print("🟢 LOOP i=$i END — dsrSaleCount=$dsrSaleCount dsrReturnCount=$dsrReturnCount soldFocBottles=$soldFocBottles");
      }

      print("🟣 LOOP FINISHED — FINAL dsrSaleCount=$dsrSaleCount dsrReturnCount=$dsrReturnCount soldFocBottles=$soldFocBottles");

      // ✅ Coupon reset once after all increments
      if (selectedCoupons.isNotEmpty) {
        print("🟣 Clearing coupons — was ${selectedCoupons.length}");
        selectedCoupons.clear();
        paymentControllers["Coupon"]?.clear();
        errorText3 = null;
        showWarningSnackBar(
            context, "Coupons cleared because bottle count increased");
      }

      // ✅ Single UI update after all iterations complete
      returnDsrCt.text = dsrReturnCount.toString();
      updateReturnDsrAndFocController(customerData);
      selectedPaymentTypes.clear();
      salesDetailsGrandTotalSum(customerData);

      print("🟣🟣🟣 bulkIncrementSale FINISHED — returnDsrCt.text=${returnDsrCt.text}");
    } finally {
      isIncrementSaleLoading = false;
      notifyListeners(); // ✅ Called ONCE at the very end
    }
  }
  Future<void> bulkDecrementSale(
    int count,
    int activeDsr,
    int focBottles,
    dynamic agreementInput,
    String routeID,
    String productID,
    CustomerDetailsModel customerData,
    BuildContext context,
  ) async {
    if (isDecrementSaleLoading) return;
    isDecrementSaleLoading = true;

    try {
      numberOfCoupons = 0;

      for (int i = 0; i < count; i++) {
        if (dsrSaleCount == 0 && soldFocBottles == 0) break;

        if (dsrSaleCount > 0) {
          dsrSaleCount--;
          if (dsrReturnCount > 0) dsrReturnCount--;
        } else if (dsrReturnCount > 0) {
          dsrReturnCount--;
        } else {
          break;
        }
      }

      // ✅ Coupon reset once.....
      if (selectedCoupons.isNotEmpty) {
        selectedCoupons.clear();
        paymentControllers["Coupon"]?.clear();
        numberOfCoupons = 0;
        showWarningSnackBar(
            context, "🚫 Coupons cleared because bottle count changed");
      }

      // ✅ Single UI update
      returnDsrCt.text = dsrReturnCount.toString();
      updateReturnDsrAndFocController(customerData);
      selectedPaymentTypes.clear();
      salesDetailsGrandTotalSum(customerData);
    } finally {
      isDecrementSaleLoading = false;
      notifyListeners(); // ✅ Called ONCE
    }
  }

  void setSoldFocCount(CustomerDetailsModel customerData) {
    final foc = int.tryParse(focSelectedCountCT.text) ?? 0;
    soldFocBottles = foc;
    updateReturnDsrAndFocController(
        customerData); // Sync the combined controller
    notifyListeners();
  }

  /// Updates the returnDsrAndFocCt controller based on actual dsrReturnCount and soldFocBottles values
  /// This ensures the combined Return field shows: dsrReturnCount + soldFocBottles

  // void updateReturnDsrAndFocController(CustomerDetailsModel customerData) {
  //   final extra = customerData.extraRequestedCount ?? 0;
  //   final mFocCount = customerData.extraRequestedMFOCCount ?? 0;
  //
  //   final result = (dsrReturnCount + soldFocBottles + soldMFocBottles) - extra - mFocCount;
  //
  //   // If result < 0, use 0
  //   returnDsrAndFocCt.text = (result < 0 ? 0 : result).toString();
  // }
  void updateReturnDsrAndFocController(CustomerDetailsModel? customerData) {
    final extra = customerData?.extraRequestedCount ?? 0;
    final mFocCount = customerData?.extraRequestedMFOCCount ?? 0;
    final result =
        (dsrReturnCount + soldFocBottles + soldMFocBottles) - extra - mFocCount;
    // final result = (dsrReturnCount + soldFocBottles + soldMFocBottles + fiveGallonReturnFoc) - extra - mFocCount;
    final int newValue = result < 0 ? 0 : result;

    // ✅ Only update if value actually changed — prevents onChanged trigger
    if (returnDsrAndFocCt.text != newValue.toString()) {
      returnDsrAndFocCt.text = newValue.toString();
    }
  }

  int _approvedFocCount = 0;

  void setFocSelectedCount(
    int count,
    int approvedFocBottles,
    int approvedFocCount,
    BuildContext context, {
    int? activeDsr,
  }) {
    print(
        "🟡 SET_FOC_SELECTED - called: count=$count, approvedFocBottles=$approvedFocBottles, approvedFocCount=$approvedFocCount, fiveGallonReturnFoc=$fiveGallonReturnFoc");
    _approvedFocCount = approvedFocCount;

    final int minAllowed = approvedFocCount > 0 ? approvedFocCount : 0;
    final int maxAllowed = approvedFocCount > 0
        ? approvedFocCount + approvedFocBottles
        : approvedFocBottles - lostFocQuantity;

    print(
        "🟡 SET_FOC_SELECTED - minAllowed=$minAllowed, maxAllowed=$maxAllowed");

    if (count < minAllowed) {
      focSelectedCountCT.text = minAllowed.toString();
      soldFocBottles = minAllowed;
      if (approvedFocCount > 0) {
        showWarningSnackBar(
            context, '⚠️ Minimum allowed FOC is $approvedFocCount.');
      }
      print("🟡 SET_FOC_SELECTED - below minimum, set to $minAllowed");
      returnCountUpdate();
      notifyListeners();
      return;
    }

    if (count <= maxAllowed) {
      focSelectedCountCT.text = count.toString();
      soldFocBottles = count;
      print(
          "🟡 SET_FOC_SELECTED - within range, soldFocBottles=$soldFocBottles");
    } else {
      focSelectedCountCT.text = maxAllowed.toString();
      soldFocBottles = maxAllowed;
      print("🟡 SET_FOC_SELECTED - above max, soldFocBottles=$soldFocBottles");
      showWarningSnackBar(context, '⚠️ Maximum allowed FOC is $maxAllowed.');
    }

    if (fiveGallonReturnFoc > 0 && count > maxAllowed - fiveGallonReturnFoc) {
      final int effectiveMax = maxAllowed - fiveGallonReturnFoc;
      focSelectedCountCT.text = effectiveMax.toString();
      soldFocBottles = effectiveMax;
      print(
          "🟡 SET_FOC_SELECTED - FOC return check triggered, effectiveMax=$effectiveMax");
      showWarningSnackBar(context,
          '⚠️ $fiveGallonReturnFoc FOC already returned. Only $effectiveMax available.');
    }

    print(
        "🟡 SET_FOC_SELECTED - before returnCountUpdate: soldFocBottles=$soldFocBottles, dsrReturnCount=$dsrReturnCount");
    returnCountUpdate();
    print(
        "🟡 SET_FOC_SELECTED - after returnCountUpdate: returnDsrAndFocCt=${returnDsrAndFocCt.text}");
    notifyListeners();
  }

  // -------------------- SET M-FOC SELECTED COUNT --------------------
  int _approvedMFocCount = 0;
  int soldMFocBottles = 0;
  void setMFocSelectedCount(
    int count,
    int approvedMarketingFocBottles,
    int extraRequestedMFOCCount,
    BuildContext context,
  ) {
    _approvedMFocCount =
        extraRequestedMFOCCount; // ✅ save for use in return calc

    final int minAllowed =
        extraRequestedMFOCCount > 0 ? extraRequestedMFOCCount : 0;
    final int maxAllowed = extraRequestedMFOCCount > 0
        ? extraRequestedMFOCCount + approvedMarketingFocBottles
        : approvedMarketingFocBottles;

    // Below minimum
    if (count < minAllowed) {
      mFocSelectedCountCT.text = minAllowed.toString();
      soldMFocBottles = minAllowed;

      if (extraRequestedMFOCCount > 0) {
        showWarningSnackBar(
          context,
          '⚠️ Minimum allowed M-FOC is $extraRequestedMFOCCount.',
        );
      }

      notifyListeners();
      return;
    }

    // Within allowed range
    if (count <= maxAllowed) {
      mFocSelectedCountCT.text = count.toString();
      soldMFocBottles = count;
    }
    // Above maximum
    else {
      mFocSelectedCountCT.text = maxAllowed.toString();
      soldMFocBottles = maxAllowed;

      showWarningSnackBar(
        context,
        '⚠️ Maximum allowed M-FOC is $maxAllowed.',
      );
    }

    notifyListeners();
  }

// -------------------- SET SOLD M-FOC COUNT --------------------
  void setSoldMFocCount(CustomerDetailsModel customerData) {
    final mFoc = int.tryParse(mFocSelectedCountCT.text) ?? 0;
    soldMFocBottles = mFoc;
    returnCountUpdate();
    notifyListeners();
  }

  void returnCountUpdate() {
    final int focForReturn = soldFocBottles.clamp(0, _approvedFocCount);
    final int mFocForReturn =
        (soldMFocBottles - _approvedMFocCount).clamp(0, soldMFocBottles);
    // ✅ Never update returnDsrAndFocCt from here — it triggers onChanged → incrementSale
    // returnDsrAndFocCt is updated only by updateReturnDsrAndFocController
    notifyListeners();
  }

  void setMfocSelectedCount(
      int count, int approvedMfocBottles, BuildContext context) {
    // If count is <= 0 → set 0
    if (count <= 0) {
      mFocSelectedCountCT.text = '0';
      soldMfocBottles = 0;
    }
    // If count is within limit → allow
    else if (count <= approvedMfocBottles) {
      mFocSelectedCountCT.text = count.toString();
      soldMfocBottles = count;
    }
    // If count reaches or exceeds limit → cap to approved max & show warning
    else {
      mFocSelectedCountCT.text = approvedMfocBottles.toString();
      soldMfocBottles = approvedMfocBottles;
      showWarningSnackBar(
          context, '⚠️ You can add up to $approvedMfocBottles M-FOC bottles.');
    }
    notifyListeners();
  }

  void incrementMfocBottles(BuildContext context, int approvedMfocBottles) {
    if (soldMfocBottles < approvedMfocBottles) {
      soldMfocBottles++;
      mFocSelectedCountCT.text = soldMfocBottles.toString();
      notifyListeners();
    } else {
      showWarningSnackBar(
          context, '⚠️ Maximum M-FOC ($approvedMfocBottles) bottles reached');
    }
  }

  void decrementMfocBottles(BuildContext context, int approvedMfocBottles) {
    if (soldMfocBottles > 0) {
      soldMfocBottles--;
      mFocSelectedCountCT.text = soldMfocBottles.toString();
      notifyListeners();
    }
  }

  Future<int> getStockCount(String stockId, String productId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getStockCount',
    );
    print('Getting stock count for Stock ID: $stockId, Product ID: $productId');
    print('$stockId $productId Product ID');
    try {
      final docRef = FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(stockId)
          .collection('PRODUCTS')
          .doc(productId);

      final docSnapshot = await docRef.get();
      session.trackRead('STOCKS', 'query', 1);

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        if (data != null && data.containsKey('STOCK')) {
          final stockValue = (data['STOCK'] ?? 0);
          if (stockValue is num) {
            return stockValue.toInt();
          }
        }
      }
      return 0;
    } catch (e) {
      print('Error getting stock count: $e');
      return 0;
    } finally {
      session.end();
    }
  }

  Future<bool> checkCouponStock(
      BuildContext context, CouponDetailsModel item, int requiredQty) async {
    print(item.couponProducts);
    // ✅ Step 1: Check if THIS specific coupon contains 'cooler'
    print(item.couponName.toLowerCase());
    print("item.couponName.toLowerCase()");

    if (item.couponProducts.isNotEmpty) {
      final String generalStockId = await PrefsHelper.getSelectedId();
      for (var entry in item.couponProducts.entries) {
        final productData = entry.value;
        if (productData is Map) {
          final String prodId = (productData['PRODUCT_ID'] ?? '').toString();
          final String prodName = (productData['NAME'] ?? 'product').toString();
          final int prodQtyInCoupon =
              (productData['QUANTITY'] as num?)?.toInt() ?? 1;

          if (prodId.isNotEmpty) {
            final int stockCount = await getStockCount(generalStockId, prodId);
            final int totalRequiredProdQty = requiredQty * prodQtyInCoupon;
            if (totalRequiredProdQty > stockCount) {
              showWarningSnackBar(context,
                  '⚠️ Only $stockCount $prodName items available in stock');
              return false;
            }
          }
        }
      }
    }

    // ✅ Step 3: Check coupon product stock from DB (both cooler & normal coupons)
    final String couponStockId = await PrefsHelper.getSelectedIdForCoupon();
    final int couponStockCount =
        await getStockCount(couponStockId, item.couponId);

    if (requiredQty > couponStockCount) {
      showWarningSnackBar(context,
          '⚠️ Only $couponStockCount items available for ${item.couponName}');
      return false;
    }

    return true; // ✅ All checks passed
  }

  bool hasCoolerProductInCoupon(Map? couponProductsMap) {
    return couponProductsMap != null && couponProductsMap.isNotEmpty;
  }

  final Map<String, int> resetTriggers = {};

  void updateValidatedCount(ProductModel item, int availableStock) {
    item.salesCount = availableStock;
    resetTriggers[item.productId] = (resetTriggers[item.productId] ?? 0) + 1;
    notifyListeners();
  }

  clearAgreements(CustomerDetailsModel customerData) {
    if (selectedSaleAgreements.isNotEmpty) {
      dsrReturnCount = 0;
      dsrSaleCount = 0;
      soldFocBottles = 0;
      soldMfocBottles = 0;
      returnDsrCt.text = '0';
      focSelectedCountCT.text = '0';
      updateReturnDsrAndFocController(customerData);
      selectedSaleAgreements.clear();
    }
    notifyListeners();
  }

  clearAgreementsCancel(CustomerDetailsModel customerData) {
    dsrReturnCount = 0;
    dsrSaleCount = 0;
    soldFocBottles = 0;
    soldMfocBottles = 0;
    returnDsrCt.text = '0';
    focSelectedCountCT.text = '0';
    mFocSelectedCountCT.text = '0';
    updateReturnDsrAndFocController(customerData);
    notifyListeners();
  }

  /// 🔄 Resets all sale/return values when invalid input (like exceeding stock/max) occurs.
  void resetSaleAndReturnCounts(
    CustomerDetailsModel customerData, {
    bool resetTextField = true,
    String? resetValue,
  }) {
    // Reset all key counters
    dsrReturnCount = 0;
    positiveOnlyGrandTotal = 0;
    dsrSaleCount = 0;
    // soldFocBottles = 0;
    soldMfocBottles = 0;
    fiveGallonReturnQuantity = 0;
    extraFiveGallonFacilityQty = 0;
    extraFiveGallonDepositQty = 0;
    lostDepositQuantity = 0;
    numberOfCoupons = 0;
    salesDetailsGrandTotal = 0;
    fiveGallonReturnDeposit = 0;
    fiveGallonReturnFacility = 0;
    fiveGallonLostDeposit = 0;
    fiveGallonLostFacility = 0;

    // Reset TextField if needed
    if (resetTextField) {
      returnDsrCt.text = resetValue ?? '0';
      focSelectedCountCT.text = '0';
      mFocSelectedCountCT.text = '0';
      updateReturnDsrAndFocController(customerData);
    }

    if ((customerData.extraRequestedCount ?? 0) > 0) {
      soldFocBottles = (customerData.extraRequestedCount ?? 0);
      focSelectedCountCT.text =
          (customerData.extraRequestedCount ?? 0).toString();
    } else {
      soldFocBottles = 0;
    }

    // Optional: clear any temporary selections or flags
    selectedPaymentTypes.clear();

    notifyListeners();

    print('🔁 All sale/return-related values reset');
  }

  int soldFocBottles = 0;
  int soldMfocBottles = 0;
  bool isDecrementSaleLoading = false;

  Future<void> decrementSale(
    int activeDsr,
    int focBottles,
    dynamic agreementInput,
    String routeID,
    String productID,
    CustomerDetailsModel customerData,
    BuildContext context,
  ) async {
    // 🔒 Prevent multiple calls while loading
    if (isDecrementSaleLoading) return;

    // 🔒 Set flag to prevent concurrent calls
    isDecrementSaleLoading = true;

    try {
      numberOfCoupons = 0;

      int extraQty = extraFiveGallonDepositQty + extraFiveGallonFacilityQty;
      int lostQty = lostDepositQuantity;
      int returnQty = fiveGallonReturnQuantity;
      int maxSale = extraQty - (lostQty + returnQty);

      // 🔹 Normalize agreement input into a list
      final List<AgreementType> agreements = agreementInput is AgreementType
          ? [agreementInput]
          : List<AgreementType>.from(agreementInput);

      if (dsrSaleCount <= extraQty) {
        showWarningSnackBar(
            context, '⚠️ Extra bottle cannot be returned from here!');
        print(
            '⚠️ Only Extra remains — decrement blocked. dsrSaleCount=$dsrSaleCount, extraQty=$extraQty');
        isDecrementSaleLoading = false;
        return;
      }
      // 🆕 NEW LOGIC: Block decrement if only Extra count remains
      if (dsrSaleCount == 0 && extraQty > 0) {
        showWarningSnackBar(
            context, '⚠️ Extra bottle cannot be returned from here!');
        print('⚠️ Only Extra remains — decrement blocked. extraQty=$extraQty');
        isDecrementSaleLoading = false;
        return;
      }
      // 🔹 Decrement logic: Return decrement button ONLY affects DSR, never FOC
      // When clicking Return decrement, only decrement dsrSaleCount and dsrReturnCount
      // NEVER decrement soldFocBottles from Return decrement button
      bool decrementedDsr = false;
      bool shouldUpdateStock = false;

      // Return decrement: Only affect DSR counts, NEVER soldFocBottles
      if (dsrSaleCount > 0) {
        // Decrement DSR sale count
        dsrSaleCount--;
        decrementedDsr = true;
        shouldUpdateStock = true;

        // Decrement return count if it exists
        if (dsrReturnCount > 0) {
          dsrReturnCount--;
        }
        print(
            "🔴 DECREMENT DONE - dsrSaleCount=$dsrSaleCount, dsrReturnCount=$dsrReturnCount, soldFocBottles=$soldFocBottles, extraQty=$extraQty, agreements=$agreements");
        // 🔥 Clear coupons whenever bottle count changes
        if (selectedCoupons.isNotEmpty) {
          selectedCoupons.clear(); // Remove all selected coupons
          paymentControllers["Coupon"]?.clear(); // Clear coupon field
          numberOfCoupons = 0; // reset internal count if used
          notifyListeners();

          showWarningSnackBar(
            context,
            "🚫 Coupons cleared because bottle count changed",
          );
        }
      } else if (dsrReturnCount > 0) {
        // If dsrSaleCount is 0 but return count exists, decrement return count
        dsrReturnCount--;
      } else {
        showWarningSnackBar(context, '⚠️ No DSR sale to remove from return!');
        isDecrementSaleLoading = false;
        return;
      }

      // 🔹 Update return field and UI
      returnDsrCt.text = dsrReturnCount.toString();
      updateReturnDsrAndFocController(
          customerData); // Sync the combined controller
      selectedPaymentTypes.clear();
      salesDetailsGrandTotalSum(customerData);

      // 🔹 Add back to Firestore stock (reverse the previous sale)
      // Only update stock if we actually decremented a sale (dsrSaleCount)
      // if (shouldUpdateStock) {
      //   try {
      //     await FirebaseFirestore.instance
      //         .collection('STOCKS')
      //         .doc(routeID)
      //         .collection('PRODUCTS')
      //         .doc(productID)
      //         .update({'STOCK': FieldValue.increment(1)});
      //     print('✅ Stock incremented by 1 for product $productID');
      //   } catch (e) {
      //     print('⚠️ Failed to update stock: $e');
      //     showWarningSnackBar(context, '⚠️ Failed to update stock');
      //   }
      // }
    } finally {
      // 🔓 Release lock and notify listeners
      isDecrementSaleLoading = false;
      notifyListeners();
    }
  }

  void setAgreements(CustomerDetailsModel customerData, int activeDsr,
      dynamic agreementInput) {
    print("dsdfdsfsdfsdf");
    numberOfCoupons = 0;
    activeDsr = customerData.fiveGallonBottle.deposit +
        customerData.fiveGallonBottle.facility;
    final List<AgreementType> agreements = agreementInput is AgreementType
        ? [agreementInput]
        : (agreementInput as List<AgreementType>);

    final int userInputCount = int.tryParse(returnDsrCt.text) ?? 0;

    int extraQty = extraFiveGallonDepositQty + extraFiveGallonFacilityQty;
    int lostQty = lostDepositQuantity;
    int returnQty = fiveGallonReturnQuantity;

    if (agreements.contains(AgreementType.extra)) {
      dsrSaleCount += extraQty;
    } else if (agreements.contains(AgreementType.returnAgreement)) {
      if (userInputCount == activeDsr) {
        dsrSaleCount -= returnQty;
      } else if (userInputCount > 0 &&
          activeDsr >= userInputCount + returnQty) {
        dsrReturnCount += returnQty;
      } else if (userInputCount > 0 &&
          activeDsr <= userInputCount + returnQty) {
        if (activeDsr - userInputCount + returnQty > 0) {
          dsrReturnCount = activeDsr - userInputCount + returnQty;
          dsrSaleCount = activeDsr - returnQty;
        } else {
          dsrReturnCount = activeDsr - returnQty;
        }
      } else {
        dsrReturnCount = returnQty;
      }
    } else if (agreements.contains(AgreementType.lost)) {
      if (userInputCount > 0) {
        // if(activeDsr-(userInputCount+lostQty)<=0){
        if (userInputCount == activeDsr) {
          dsrReturnCount -= lostQty;
          dsrSaleCount -= lostQty;
        } else if (userInputCount > 0 &&
            activeDsr >= userInputCount + lostQty) {
          print("eeeeeeeerrtttttt");
          if (userInputCount - lostQty > 0) {
            print("wwwwwwwwwwwww");
            dsrReturnCount -= lostQty;
            dsrSaleCount -= lostQty;
          } else {
            print("yyyyyyyyyyyyyyy");
            dsrReturnCount = 0;
            dsrSaleCount = 0;
          }
        } else if (userInputCount > 0 &&
            activeDsr <= userInputCount + lostQty) {
          if (userInputCount - lostQty > 0) {
            dsrReturnCount -= lostQty;
            dsrSaleCount -= lostQty;
          } else {
            dsrReturnCount = 0;
            dsrSaleCount = 0;
          }
        } else {
          dsrReturnCount -= lostQty;
          dsrSaleCount -= lostQty;
        }
      }
    }

    returnDsrCt.text = dsrReturnCount.toString();
    selectedPaymentTypes.clear();
    notifyListeners();
  }

  Future<void> setReturnCount(
    int activeDsr,
    int focBottles,
    dynamic agreementInput,
    String routeID,
    String productID,
    CustomerDetailsModel customerData,
    BuildContext context,
  ) async {
    numberOfCoupons = 0;
    print('ffffffffffffff');
    final List<AgreementType> agreements = agreementInput is AgreementType
        ? [agreementInput]
        : List<AgreementType>.from(agreementInput);

    final int enteredReturnCount = int.tryParse(returnDsrCt.text) ?? 0;

    if (enteredReturnCount == 0) {
      selectedPaymentTypes.clear();
      selectedCoupons.clear();
    }

    int extraQty = extraFiveGallonDepositQty + extraFiveGallonFacilityQty;
    int lostQty = lostDepositQuantity;
    int returnQty = fiveGallonReturnQuantity;
    int maxSale = activeDsr + focBottles + extraQty - (lostQty + returnQty);

    // 🔹 Fetch current stock
    final int stockCount = await getStockCount(routeID, productID);
    if (stockCount <= 0) {
      showWarningSnackBar(context, '❌ Stock not available for update');
      print('❌ Stock not available for update');
      return;
    }

    // 🧮 Local adjustment before Firestore update
    int prevSaleCount = dsrSaleCount;
    int prevReturnCount = dsrReturnCount;

    // 🔹 Agreement-based logic
    if (agreements.contains(AgreementType.lost)) {
      dsrReturnCount = enteredReturnCount.clamp(0, activeDsr - lostQty);
      dsrSaleCount = dsrReturnCount;
      soldFocBottles = 0;
      focSelectedCountCT.text = '0';
    } else if (agreements.contains(AgreementType.extra)) {
      if (enteredReturnCount <= activeDsr + extraQty + focBottles) {
        dsrReturnCount = enteredReturnCount.clamp(0, activeDsr + focBottles);
        if (enteredReturnCount > activeDsr) {
          soldFocBottles =
              (enteredReturnCount - activeDsr).clamp(0, focBottles);
          focSelectedCountCT.text = soldFocBottles.toString();
          dsrSaleCount = ((enteredReturnCount - soldFocBottles) + extraQty)
              .clamp(0, maxSale);
        } else {
          soldFocBottles = 0;
          focSelectedCountCT.text = '0';
          dsrSaleCount = (enteredReturnCount + extraQty).clamp(0, maxSale);
        }
      }
    } else if (agreements.contains(AgreementType.returnAgreement)) {
      dsrReturnCount = enteredReturnCount.clamp(0, activeDsr);
      dsrSaleCount = (dsrReturnCount + extraQty).clamp(0, maxSale);
      soldFocBottles = 0;
      focSelectedCountCT.text = '0';
    } else if (agreements.isEmpty) {
      int combinedReturn = enteredReturnCount.clamp(0, activeDsr + focBottles);

      if (combinedReturn <= activeDsr) {
        // All return is DSR, no FOC
        dsrReturnCount = combinedReturn;
        soldFocBottles = 0;
        focSelectedCountCT.text = '0';
        dsrSaleCount = dsrReturnCount + extraQty;
      } else {
        // Some return is FOC
        dsrReturnCount = activeDsr;
        soldFocBottles = (combinedReturn - activeDsr).clamp(0, focBottles);
        focSelectedCountCT.text = soldFocBottles.toString();
        // dsrSaleCount should be the DSR portion only
        dsrSaleCount = dsrReturnCount + extraQty;
      }
    }
    salesDetailsGrandTotalSum(customerData);
    // 🔹 Firestore stock adjustment logic
    // try {
    //   if (dsrSaleCount > prevSaleCount) {
    //     // Increased sale count → reduce Firestore stock
    //     int diff = dsrSaleCount - prevSaleCount;
    //     if (stockCount >= diff) {
    //       await FirebaseFirestore.instance
    //           .collection('STOCKS')
    //           .doc(routeID)
    //           .collection('PRODUCTS')
    //           .doc(productID)
    //           .update({'STOCK': FieldValue.increment(-diff)});
    //       print('🟠 Reduced stock by $diff (sale increment)');
    //     } else {
    //       showWarningSnackBar(context, '⚠️ Only $stockCount in stock');
    //     }
    //   } else if (dsrSaleCount < prevSaleCount) {
    //     // Decreased sale count → add back to Firestore stock
    //     int diff = prevSaleCount - dsrSaleCount;
    //     await FirebaseFirestore.instance
    //         .collection('STOCKS')
    //         .doc(routeID)
    //         .collection('PRODUCTS')
    //         .doc(productID)
    //         .update({'STOCK': FieldValue.increment(diff)});
    //     print('🟢 Increased stock by $diff (sale reduced)');
    //   }
    // } catch (e) {
    //   print('⚠️ Stock update failed: $e');
    //   showWarningSnackBar(context, '⚠️ Stock update failed');
    // }

    // 🔹 Update UI and notify listeners
    returnDsrCt.text = dsrReturnCount.toString();
    updateReturnDsrAndFocController(
        customerData); // Sync the combined controller
    selectedPaymentTypes.clear();
    notifyListeners();

    // Debug logs
    print("Final dsrReturnCount: $dsrReturnCount");
    print("Final dsrSaleCount: $dsrSaleCount");
    print("Final soldFocBottles: $soldFocBottles");
  }

  /// Returns the persistent returnDsrAndFocCt controller (updated version of sumOfDsrAndFOC)
  TextEditingController sumOfDsrAndFOC(CustomerDetailsModel customerData) {
    // Update the persistent controller before returning it
    updateReturnDsrAndFocController(customerData);
    return returnDsrAndFocCt;
  }

  ///

  int phoneOrderDsrSaleCount = 0;
  void incrementPhoneOrderSale([int? activeDsr]) {
    phoneOrderDsrSaleCount++;
    notifyListeners();
  }

  void decrementPhoneOrderSale() {
    if (phoneOrderDsrSaleCount > 0) {
      phoneOrderDsrSaleCount--;
      notifyListeners();
    }
  }

  void setPhoneOrderSaleCount(int count) {
    phoneOrderDsrSaleCount = count < 0 ? 0 : count;
    notifyListeners();
  }

  deliveryTimeSelection(String time) {
    selectedDeliveryTime = time;
    notifyListeners();
  }

  String selectedDeliveryTime = '';
  final List<String> timeOptions = [
    '9:00 AM - 11:00 AM',
    '11:00 AM - 1:00 PM',
    '2:00 PM - 4:00 PM',
    '4:00 PM - 6:00 PM',
  ];
  List<String> getAvailableSlots() {
    print("object");
    final now = DateTime.now();

    final slotTimes = <Map<String, dynamic>>[
      {
        'label': '9:00 AM - 11:00 AM',
        'start': DateTime(now.year, now.month, now.day, 9, 0),
        'end': DateTime(now.year, now.month, now.day, 11, 0),
      },
      {
        'label': '11:00 AM - 1:00 PM',
        'start': DateTime(now.year, now.month, now.day, 11, 0),
        'end': DateTime(now.year, now.month, now.day, 13, 0),
      },
      {
        'label': '2:00 PM - 6:00 PM',
        'start': DateTime(now.year, now.month, now.day, 14, 0),
        'end': DateTime(now.year, now.month, now.day, 18, 0),
      },
      {
        'label': '6:00 PM - 10:00 PM',
        'start': DateTime(now.year, now.month, now.day, 18, 0),
        'end': DateTime(now.year, now.month, now.day, 22, 0),
      },
      {
        'label': '10:00 PM - 12:00 am',
        'start': DateTime(now.year, now.month, now.day, 22, 0),
        'end': DateTime(now.year, now.month, now.day, 24, 0),
      },
    ];

    // Cast slot['end'] to DateTime before calling isAfter
    return slotTimes
        .where((slot) => (slot['end'] as DateTime).isAfter(now))
        .map((slot) => slot['label'] as String)
        .toList();
  }

  List<String> setAvailableSlots() {
    final now = DateTime.now();
    final currentMinutes = now.hour * 60 + now.minute;

    // Slot start times in minutes from midnight
    final Map<String, int> slotStartTimes = {
      '9:00 AM - 11:00 AM': 9 * 60, // 540
      '11:00 AM - 1:00 PM': 11 * 60, // 660
      '2:00 PM - 4:00 PM': 14 * 60, // 840
      '4:00 PM - 6:00 PM': 16 * 60, // 960
    };

    return timeOptions.where((slot) {
      final startTime = slotStartTimes[slot] ?? 0;
      return startTime > currentMinutes;
    }).toList();
  }

  void selectNearestTimeSlot() {
    final availableSlots = getAvailableSlots();

    if (availableSlots.isEmpty) {
      selectedDeliveryTime = '';
      notifyListeners();
      return;
    }

    final now = DateTime.now();

    final slotTimes = <Map<String, dynamic>>[
      {
        'label': '9:00 AM - 11:00 AM',
        'start': DateTime(now.year, now.month, now.day, 9, 0),
        'end': DateTime(now.year, now.month, now.day, 11, 0),
      },
      {
        'label': '11:00 AM - 1:00 PM',
        'start': DateTime(now.year, now.month, now.day, 11, 0),
        'end': DateTime(now.year, now.month, now.day, 13, 0),
      },
      {
        'label': '2:00 PM - 6:00 PM',
        'start': DateTime(now.year, now.month, now.day, 14, 0),
        'end': DateTime(now.year, now.month, now.day, 18, 0),
      },
      {
        'label': '6:00 PM - 10:00 PM',
        'start': DateTime(now.year, now.month, now.day, 18, 0),
        'end': DateTime(now.year, now.month, now.day, 22, 0),
      },
      {
        'label': '10:00 PM - 12:00 AM',
        'start': DateTime(now.year, now.month, now.day, 22, 0),
        'end': DateTime(now.year, now.month, now.day, 24, 0),
      },
    ];

    // Find the slot where now falls within (current active slot)
    final currentSlot = slotTimes.firstWhere(
      (slot) =>
          now.isAfter(slot['start'] as DateTime) &&
          now.isBefore(slot['end'] as DateTime),
      orElse: () => {},
    );

    if (currentSlot.isNotEmpty &&
        availableSlots.contains(currentSlot['label'])) {
      // We're currently inside a slot — select it
      selectedDeliveryTime = currentSlot['label'] as String;
    } else {
      // No active slot — pick the next upcoming one
      final nextSlot = slotTimes.firstWhere(
        (slot) =>
            (slot['start'] as DateTime).isAfter(now) &&
            availableSlots.contains(slot['label']),
        orElse: () => {},
      );

      selectedDeliveryTime = nextSlot.isNotEmpty
          ? nextSlot['label'] as String
          : availableSlots.first; // fallback to first available
    }

    notifyListeners();
  }

  String phoneOrderSelectDate = "";
  DateTime? phoneOrderSelectDatetime;

  void setTodayDate() {
    final today = DateTime.now();
    phoneOrderSelectDatetime = today;
    phoneOrderSelectDate = DateFormat('dd-MM-yyyy').format(today);
    notifyListeners();
  }

  TextEditingController phoneOrderRemarkCt = TextEditingController();
  bool isExpandedCustomerDetails = false;
  void toggle() {
    isExpandedCustomerDetails = true;
    notifyListeners();
  }

  void toggleDismiss() {
    isExpandedCustomerDetails = false;
    notifyListeners();
  }

  void clearOnlySelectedProducts() {
    print("clikkkkkkkkkkkkkk");
    for (var item in petBottlesWithTissueList) {
      if (item.isSelected) {
        item.isSelected = false;
        item.salesCount = 0;
        item.plans = "";
      }
    }
    notifyListeners();
  }

  void clearCouponSelection() {
    for (var coupon in couponsDataList) {
      coupon.isSelected = false;
    }
    notifyListeners();
  }

  void resetAllProductPrices() {
    print("Resetting all prices to original...");
    for (var item in petBottlesWithTissueList) {
      item.price = item.editedPrice;
      item.priceController.text = item.editedPrice.toString();
    }
    for (var entry in couponControllers.entries) {
      entry.value.text = '0';
    }
    notifyListeners();
  }

  String selectedRouteForPhoneOrder = "";
  List<String> availableExecutiveRoutes = [];

  setSelectedRouteForPhoneOrder(String route) {
    selectedRouteForPhoneOrder = route;
    notifyListeners();
  }

  clearSelectedRouteForPhoneOrder() {
    selectedRouteForPhoneOrder = "";
    notifyListeners();
  }

  Future<void> fetchExecutiveRoutesForPhoneOrder() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String>? routes = prefs.getStringList('routeString');
      if (routes != null && routes.isNotEmpty) {
        availableExecutiveRoutes = routes.where((r) => r.trim().isNotEmpty).toList();
      } else {
        availableExecutiveRoutes = [];
      }
    } catch (e) {
      print("Error fetching executive routes: $e");
      availableExecutiveRoutes = [];
    }
    notifyListeners();
  }

  clearPhoneOrderControllers() {
    phoneOrderSelectDate = "";
    selectedDeliveryTime = "";
    phoneOrderSelectDatetime = null;
    phoneOrderRemarkCt.clear();
    searchPhoneOrderCt.clear();
    searchController.clear();
    isExpandedCustomerDetails = false;
    phoneOrderDsrSaleCount = 0;
    selectedRouteForPhoneOrder = "";
    notifyListeners();
  }

  phoneDateSelected(String pickedDate) {
    phoneOrderSelectDate = pickedDate;
    notifyListeners();
  }

  bool customerDetailsLoading = false;
  customerDetailsLoader(bool value) {
    customerDetailsLoading = value;
    notifyListeners();
  }

  List<PhoneOrderProducts> _phoneOrderProductsList = [];
  List<PhoneOrderProducts> get phoneOrderProductsList =>
      _phoneOrderProductsList;
  bool _phoneOrderProductsLoading = false;
  bool get phoneOrderProductsLoading => _phoneOrderProductsLoading;
  int orderedFiveGallonBottles = 0;
  String phoneOrderPaymentStatus = '';
  double bankTransferAmount = 0;
  String transactionType = '';
  dynamic phoneOrderTransactionImage;
  Future<void> fetchPhoneOrderProducts(String phoneOrderId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPhoneOrderProducts',
    );
    try {
      phoneOrderPaymentStatus = '';
      phoneOrderTransactionImage = null;
      _phoneOrderProductsList.clear();
      orderedFiveGallonBottles = 0;
      bankTransferAmount = 0;
      transactionType = '';
      _phoneOrderProductsLoading = true;
      notifyListeners();

      print("phoneOrderId: $phoneOrderId");

      final docSnapshot =
          await db.collection('PHONE_ORDERS').doc(phoneOrderId).get();
      session.trackRead('STOCKS', 'query', 1);

      if (docSnapshot.exists) {
        final data = docSnapshot.data() ?? {};

        bankTransferAmount = (data["PAYMENT_LINK_AMOUNT"] ?? data["BANK_TRANSFER_AMOUNT"] ?? 0).toDouble();
        transactionType = data["PAYMENT_TYPE"] ?? "";
        phoneOrderPaymentStatus = data["PHONE_ORDER_PAYMENT_STATUS"] ?? "";
        orderedFiveGallonBottles = data["FIVE_GALLON_BOTTLE"] ?? 0;
        phoneOrderTransactionImage = data["TRANSACTION_IMAGE"];

        final productsMap = (data['PRODUCTS'] as Map<String, dynamic>?) ?? {};

        print("orderedFiveGallonBottles: $orderedFiveGallonBottles");

        _phoneOrderProductsList = productsMap.values
            .map((productData) =>
                PhoneOrderProducts.fromMap(productData as Map<String, dynamic>))
            .toList();

        // If phone order is COMPLETED, fetch actual products and 5-gallon bottles from BILLS collection
        final String orderStatus = (data["PHONE_ORDER_STATUS"] ?? "").toString().toUpperCase();
        if (phoneOrderPaymentStatus.toUpperCase() == "COMPLETED" || orderStatus == "COMPLETED") {
          try {
            final billQuery = await db
                .collection("BILLS")
                .where('PHONE_ORDER_ID', isEqualTo: phoneOrderId)
                .get();
            session.trackRead('BILLS', 'query', billQuery.docs.length);

            if (billQuery.docs.isNotEmpty) {
              final billData = billQuery.docs.first.data();
              if (billData.containsKey("FILLED_FIVE_GALLON_BOTTLE") ||
                  billData.containsKey("DSR_BOTTLES") ||
                  billData.containsKey("FIVE_GALLON_BOTTLE")) {
                orderedFiveGallonBottles = billData["FILLED_FIVE_GALLON_BOTTLE"] ??
                    billData["DSR_BOTTLES"] ??
                    billData["FIVE_GALLON_BOTTLE"] ??
                    orderedFiveGallonBottles;
              }

              if (billData.containsKey("PRODUCTS")) {
                final billProductsMap = (billData['PRODUCTS'] as Map<String, dynamic>?) ?? {};
                if (billProductsMap.isNotEmpty) {
                  _phoneOrderProductsList = billProductsMap.values
                      .map((productData) =>
                          PhoneOrderProducts.fromMap(productData as Map<String, dynamic>))
                      .toList();
                }
              }
            }
          } catch (e) {
            print("Error fetching bill for completed phone order: $e");
          }
        }

        // Sort: Five Gallon Bottle first
        _phoneOrderProductsList.sort((a, b) {
          if (a.category == "Five Gallon Bottle" &&
              b.category != "Five Gallon Bottle") {
            return -1; // a comes first
          } else if (a.category != "Five Gallon Bottle" &&
              b.category == "Five Gallon Bottle") {
            return 1; // b comes first
          } else {
            return 0; // keep relative order
          }
        });
        notifyListeners();
      } else {
        _phoneOrderProductsList = [];
      }
    } catch (e, stackTrace) {
      print("Error fetching phone order products: $e");
      print(stackTrace);
      _phoneOrderProductsList = [];
    } finally {
      _phoneOrderProductsLoading = false;
      notifyListeners();
      session.end();
    }
  }

  Future<CustomerDetailsModel?> getCustomerDetails(
    String customerId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerDetails',
    );
    try {
      debugPrint('Customer id $customerId');
      // fetchPhoneOrderProducts(phoneOrderId!);
      final docSnapshot =
          await db.collection('CUSTOMERS').doc(customerId).get();
      session.trackRead('CUSTOMERS', 'query', 1);
      if (docSnapshot.exists) {
        debugPrint('Customer with phone $customerId exist');
        try {
          CustomerDetailsModel customerModel =
              CustomerDetailsModel.fromMap(docSnapshot.data()!, docSnapshot.id);

          // Fetch coupons from COUPONS subcollection
          try {
            final couponSnapshot = await db
                .collection('CUSTOMERS')
                .doc(customerId)
                .collection('COUPONS')
                .get();
            session.trackRead('CUSTOMERS', 'query', couponSnapshot.docs.length);

            if (couponSnapshot.docs.isNotEmpty) {
              Map<String, dynamic> couponsMap = {};
              for (var doc in couponSnapshot.docs) {
                couponsMap[doc.id] = CouponModel.fromJson(doc.data());
              }
              customerModel = customerModel.copyWith(coupons: couponsMap);
              log('${customerModel.approvedFocBottles} Fetched ${couponSnapshot.docs.length} coupons from subcollection ${customerModel.approvedFocBottles}');
            }
          } catch (e) {
            debugPrint('Error fetching coupons subcollection: $e');
          }

          return customerModel;
        } catch (e) {
          print("Error parsing customer data11111: ${e.toString()}");
          return null;
        }
      } else {
        debugPrint('Customer with phone $customerId does not existsss');
        return null;
      }
    } catch (e) {
      debugPrint('Error getting customer profile: $e');
      return null;
    } finally {
      session.end();
    }
  }

  Future<List<SummaryDetailsModel>> fetchBillsForCustomerOld({
    required String customerId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBillsForCustomerOld',
    );
    try {
      final snapshot = await db
          .collection("BILLS")
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .where('STATUS', isEqualTo: "COMPLETED")
          .where('ADDED_BY_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
          .where('ADDED_BY_DATE',
              isLessThanOrEqualTo: Timestamp.fromDate(endDate))
          .get();
      session.trackRead('BILLS', 'query', snapshot.docs.length);

      print(
          "snapshot.docs ${snapshot.docs.length}  startDate $startDate $endDate");

      if (snapshot.docs.isEmpty) {
        print(
            "No bills found for customer $customerId between $startDate and $endDate");
        return [];
      }

      List<SummaryDetailsModel> bills = [];

      for (var doc in snapshot.docs) {
        final billData = doc.data();
        final billId = doc.id;
        final agreementType = billData["AGREEMENT_TYPE"] ?? "";

        // Fetch SERVICE_AGREEMENTS for this bill
        final serviceAgreementsSnapshot = await db
            .collection("SERVICE_AGREEMENTS")
            .where("BILL_ID", isEqualTo: billId)
            .where("AGREEMENT_TYPE", isEqualTo: agreementType)
            .get();
        session.trackRead('SERVICE_AGREEMENTS', 'query',
            serviceAgreementsSnapshot.docs.length);

        if (serviceAgreementsSnapshot.docs.isNotEmpty) {
          final serviceAgreementData =
              serviceAgreementsSnapshot.docs.first.data();

          // Replace PRODUCTS in billData with the one from SERVICE_AGREEMENTS
          if (serviceAgreementData.containsKey('PRODUCTS')) {
            billData['PRODUCTS'] = serviceAgreementData['PRODUCTS'];
          }

          print("Fetched PRODUCTS from SERVICE_AGREEMENTS for bill $billId");
        } else {
          print("No service agreement found for bill $billId");
        }

        bills.add(SummaryDetailsModel.fromMap(billData, billId));
      }

      bills.sort((b, a) => a.addedDate.compareTo(b.addedDate));
      return bills;
    } catch (e) {
      print("Error: $e");
      return [];
    } finally {
      session.end();
    }
  }

  Future<List<SummaryDetailsModel>> fetchBillsForCustomer({
    required String customerId,
    required String startDate,
    required String endDate,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBillsForCustomer',
    );
    try {
      print("customerIdadsdasdas $customerId");
      print("startDate $startDate"); // ✅ Add
      print("endDate $endDate"); // ✅ Add

      print("customerId $customerId");
      final snapshot = await db
          .collection("BILLS")
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .where('STATUS', isEqualTo: "COMPLETED")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead('BILLS', 'query', snapshot.docs.length);
      print("snapshot count: ${snapshot.docs.length}"); // ✅ Add
      print("here reached");
      print("here reached");
      if (snapshot.docs.isEmpty) {
        print("here reached1111111111");

        return [];
      }

      List<SummaryDetailsModel> bills = [];

      for (var doc in snapshot.docs) {
        final billData = doc.data();
        print("kssssssssssssssssss $billData");
        print("here reached22222222");

        final billId = doc.id;
        print("tttttttttttttttttttt $billId");
        // Ensure agreements is a List<String>
        final agreements = List<String>.from(billData["AGREEMENTS"] ?? []);
        if (agreements.contains("CANCELLED")) {
          // if (agreements.contains("CANCELLED") || agreements.contains("LOST")) {
          // Fetch from SERVICE_AGREEMENTS instead
          final agreementsSnap = await db
              .collection("SERVICE_AGREEMENTS")
              .where('CUSTOMER_ID', isEqualTo: customerId)
              .where('BILL_ID', isEqualTo: billId)
              .get();
          session.trackRead(
              'SERVICE_AGREEMENTS', 'query', agreementsSnap.docs.length);

          if (agreementsSnap.docs.isNotEmpty) {
            for (var agrDoc in agreementsSnap.docs) {
              final agreementData = agrDoc.data();
              final agreementId = agrDoc.id;
              bills
                  .add(SummaryDetailsModel.fromMap(agreementData, agreementId));
            }
          }
        } else {
          print("dkkkkkkkkkkkkk : ${billData['FILLED_FIVE_GALLON_BOTTLE']}");
          print("kmdvdmvdm ");
          bills.add(SummaryDetailsModel.fromMap(billData, billId));
        }
      }

      bills.sort((b, a) => a.addedDate.compareTo(b.addedDate));
      notifyListeners();
      return bills;
    } catch (e) {
      print("Error: $e");
      return [];
    } finally {
      session.end();
    }
  }

  Future<List<SummaryDetailsModel>> fetchBillsForCorporateCustomer({
    required String customerId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBillsForCorporateCustomer',
    );
    try {
      String startDateStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      print("customerId $customerId");
      final snapshot = await db
          .collection("BILLS")
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .where('STATUS', isEqualTo: "COMPLETED")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();
      session.trackRead('BILLS', 'query', snapshot.docs.length);

      if (snapshot.docs.isEmpty) {
        return [];
      }

      List<SummaryDetailsModel> bills = [];

      for (var doc in snapshot.docs) {
        final billData = doc.data();
        print("kssssssssssssssssss $billData");

        final billId = doc.id;
        print("tttttttttttttttttttt $billId");
        // Ensure agreements is a List<String>
        final agreements = List<String>.from(billData["AGREEMENTS"] ?? []);
        if (agreements.contains("CANCELLED")) {
          // if (agreements.contains("CANCELLED") || agreements.contains("LOST")) {
          // Fetch from SERVICE_AGREEMENTS instead
          final agreementsSnap = await db
              .collection("SERVICE_AGREEMENTS")
              .where('CUSTOMER_ID', isEqualTo: customerId)
              .where('BILL_ID', isEqualTo: billId)
              .get();
          session.trackRead(
              'SERVICE_AGREEMENTS', 'query', agreementsSnap.docs.length);

          if (agreementsSnap.docs.isNotEmpty) {
            for (var agrDoc in agreementsSnap.docs) {
              final agreementData = agrDoc.data();
              final agreementId = agrDoc.id;
              bills
                  .add(SummaryDetailsModel.fromMap(agreementData, agreementId));
            }
          }
        } else {
          print("dkkkkkkkkkkkkk : ${billData['FILLED_FIVE_GALLON_BOTTLE']}");
          print("kmdvdmvdm ");
          bills.add(SummaryDetailsModel.fromMap(billData, billId));
        }
      }

      bills.sort((b, a) => a.addedDate.compareTo(b.addedDate));
      notifyListeners();
      return bills;
    } catch (e) {
      print("Error: $e");
      return [];
    } finally {
      session.end();
    }
  }

  Future<void> fetchSalesCompletedDetails(
    BuildContext context,
    String customerId,
    String addedByPhone,
    String addedById,
    String addedByName,
    String fromWhere,
    String viewFrom, {
    VoidCallback? onBeforeNavigate,
  }) async {
    clearAgreementLoadingStates();
    try {
      print("jhguyuf $customerId salesManHomeDateTime=$salesManHomeDateTime");
      invoiceLoader(false);
      agreementLoader(false);
      DateTime firstDate = DateTime(salesManHomeDateTime.year,
          salesManHomeDateTime.month, salesManHomeDateTime.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      String startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
      final customerDetailsModel = await getCustomerDetails(customerId);
      print("startDateStr: $startDateStr");
      print("endDateStr: $endDateStr");
      print("customerId: $customerId");
      if (customerDetailsModel == null) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Customer details not found')));
        return;
      }
      // final completedDetails = await fetchBillsForCustomer(
      //     customerId: customerId, startDate: firstDate, endDate: endDate);
      final completedDetails = await fetchBillsForCustomer(
          customerId: customerId, startDate: startDateStr, endDate: endDateStr);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? jobRole = prefs.getString('job_role');

      if (completedDetails.isNotEmpty) {
        print("completedDeasasasastails: ${completedDetails.length}");
        clearLoadingStates();
        toggleDismiss();
        onBeforeNavigate?.call();
        callNext(
          CompletedSalesDetailsScreen(
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName,
            customerData: customerDetailsModel,
            summaryData: completedDetails,
            from: jobRole!,
            fromWhere: fromWhere,
            viewFrom: viewFrom,
          ),
          context,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Completed details not found')));
      }
    } catch (error) {
      customerDetailsLoader(false); // Ensure loading state is updated
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: ${error.toString()}')));
    }
  }

  Future<CancelledModel?> getCancelledDetails(
      String customerId, var startDate, var endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCancelledDetails',
    );
    try {
      debugPrint('Fetching details for Customer ID: $customerId');
      final querySnapshot = await db
          .collection("BILLS")
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .where('STATUS', isEqualTo: "CANCELLED")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead('STOCKS', 'query', 1);
      if (querySnapshot.docs.isNotEmpty) {
        debugPrint('Customer with ID $customerId exists');
        // Get the first document (or loop through all if needed)
        final doc = querySnapshot.docs.first;
        return CancelledModel.fromMap(doc.data(), doc.id);
      } else {
        debugPrint('Customer with ID $customerId does not exist');
        return null;
      }
    } catch (e) {
      debugPrint('Error fetching customer details: $e');
      return null;
    } finally {
      session.end();
    }
  }

  Future<void> fetchCustomerAndCancelledDetails(
    BuildContext context,
    String customerId,
    String addedByPhone,
    String addedById,
    String addedByName,
    String loginJobRole,
    String viewFrom, {
    VoidCallback? onBeforeNavigate,
  }) async {
    try {
      DateTime firstDate = DateTime(salesManHomeDateTime.year,
          salesManHomeDateTime.month, salesManHomeDateTime.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      String startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
      final customerDetailsModel = await getCustomerDetails(customerId);
      if (customerDetailsModel == null) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Customer details not found')));
        return;
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? jobRole = prefs.getString('job_role');
      // final cancelledDetails =
      //     await getCancelledDetails(customerId, firstDate, endDate);
      final cancelledDetails =
          await getCancelledDetails(customerId, startDateStr, endDateStr);
      if (cancelledDetails != null) {
        onBeforeNavigate?.call();
        callNext(
          CancelSalesDetailsScreenForBuilding(
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName,
            customerData: customerDetailsModel,
            cancelledData: cancelledDetails,
            loginJobRole: jobRole!,
            viewFrom: viewFrom,
          ),
          context,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cancelled details not found')));
      }
    } catch (error) {
      customerDetailsLoader(false); // Ensure loading state is updated
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: ${error.toString()}')));
    }
  }

  // createPhoneOrderBySalesManOrDriver(
  //   CustomerDetailsModel customerData,
  //   String addedById,
  //   String addedByName,
  //   String addedByPhone,
  //   String fromWhere,
  // ) async {
  //   print(fromWhere);
  //   print("fromWhere");
  //   HashMap<String, Object> phoneMap = HashMap();
  //   String key = "PHORD${DateTime.now().millisecondsSinceEpoch}";
  //
  //   // 🔹 Fetch Product (Five Gallon Bottle -> Filled Five Gallon Bottle)
  //   final querySnapshot = await db
  //       .collection("PRODUCTS")
  //       .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
  //       .where("PRODUCT_NAME", isEqualTo: "Filled Five Gallon Bottle")
  //       .get();
  //
  //   if (querySnapshot.docs.isNotEmpty) {
  //     Map<String, dynamic> map = querySnapshot.docs.first.data();
  //
  //     Map<String, dynamic> fiveGallonMap = {};
  //     fiveGallonMap["PRODUCT_ID"] = map["PRODUCT_ID"] ?? "";
  //     fiveGallonMap["NAME"] = "Five Gallon Bottle";
  //     fiveGallonMap["CATEGORY_ID"] = map["PRODUCT_CATEGORY_ID"] ?? "";
  //     fiveGallonMap["CATEGORY"] = map["PRODUCT_CATEGORY_NAME"] ?? "";
  //     fiveGallonMap["QUANTITY"] = phoneOrderDsrSaleCount;
  //     fiveGallonMap["PRICE"] = customerData.customerPrice;
  //     fiveGallonMap["TOTAL_PRICE"] =
  //         customerData.customerPrice * phoneOrderDsrSaleCount;
  //     Map<String, dynamic> productsMap = {};
  //     productsMap[map["PRODUCT_ID"] ?? ""] = fiveGallonMap;
  //     phoneMap["PRODUCTS"] = productsMap;
  //   }
  //
  //   HashMap<String, Object> orderMap = HashMap();
  //   if(fromWhere == "CUSTOMER"){
  //     Map<String, dynamic> map = querySnapshot.docs.first.data();
  //
  //     Map<String, Map<String, dynamic>> convertProductsToMap = {};
  //
  //     convertProductsToMap[map["PRODUCT_ID"]] = {
  //       'NAME': "Five Gallon Bottle",
  //       'PRICE': customerData.customerPrice,
  //       'TOTAL_PRICE': customerData.customerPrice * phoneOrderDsrSaleCount,
  //       'CATEGORY': map["PRODUCT_CATEGORY_NAME"] ?? "",
  //       'QUANTITY': phoneOrderDsrSaleCount,
  //       'IMAGE': '',
  //     };
  //     orderMap["CUSTOMER_NAME"] = customerData.customerName;
  //     orderMap["NAME_SEARCH"] = customerData.customerName.toLowerCase();
  //     orderMap["CUSTOMER_PHONE"] = customerData.customerPhone;
  //     orderMap['ORDERED_PRODUCTS'] = convertProductsToMap;
  //     orderMap["ADDED_BY_ID"] = customerData.customerId;
  //     orderMap["ADDED_BY_NAME"] = customerData.customerName;
  //     orderMap["ADDED_BY_PHONE"] = customerData.customerPhone;
  //     orderMap["ADDED_ADMIN_TYPE"] = 'CUSTOMER'.toLowerCase();
  //     orderMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
  //     orderMap["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
  //     orderMap["DOC_ID"] = key;
  //     orderMap["CUSTOMER_ID"] = customerData.customerId;
  //     orderMap["ORDER_TYPE"] = 'PHONE_ORDER';
  //     orderMap["ORDER_STATUS"] = 'PENDING';
  //   }
  //   // -- Prefixes for search
  //   Set<String> prefixes = {};
  //   void addPrefixes(String str) {
  //     for (int i = 1; i <= str.length; i++) {
  //       prefixes.add(str.substring(0, i));
  //     }
  //   }
  //
  //   addPrefixes(
  //       (customerData.customerPhone.toLowerCase()));
  //   addPrefixes(customerData.customerName.toString());
  //   addPrefixes(customerData.customerId.toLowerCase());
  //   // 🔹 Order Basic Info
  //   phoneMap["PHONE_ORDER_ID"] = key;
  //   phoneMap["ADDED_BY_NAME"] = addedByName;
  //   phoneMap["DATE"] = DateTime.now();
  //   phoneMap["TIME"] =
  //   "${DateTime.now().hour.toString().padLeft(2, '0')}:"
  //       "${DateTime.now().minute.toString().padLeft(2, '0')}:"
  //       "${DateTime.now().second.toString().padLeft(2, '0')}.${DateTime.now().microsecond}";
  //   phoneMap["ADDED_DATE"] = DateTime.now();
  //   phoneMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
  //
  //   // 🔹 Customer Details
  //   phoneMap["CUSTOMER_NAME"] = customerData.customerName;
  //   phoneMap["CUSTOMER_PHONE"] = customerData.customerPhone;
  //   phoneMap["CUSTOMER_ID"] = customerData.customerId;
  //   phoneMap["CUSTOMER_PRICE"] = customerData.customerPrice;
  //   phoneMap["CUSTOMER_CATEGORY"] = customerData.classification;
  //   phoneMap["DSR_BOTTLES"] = customerData.dsrBottles;
  //   phoneMap["BUILDING_NAME"] = customerData.buildingName;
  //   phoneMap["BUILDING_NUMBER"] = customerData.buildingNumber;
  //   phoneMap["FLOOR"] = customerData.floor;
  //   phoneMap["ROOM_NUMBER"] = customerData.roomNumber;
  //   phoneMap["REGION"] = customerData.region;
  //   phoneMap["REGION_ID"] = customerData.regionId;
  //   phoneMap["ROUTE_NUMBER"] = customerData.route;
  //   phoneMap["ROUTE"] = customerData.route;
  //   phoneMap["ASSIGNED_ROUTE"] = customerData.route;
  //   phoneMap["SEARCHABLE_FIELD"] =  prefixes.toList();
  //
  //   // 🔹 Delivery / Order Info
  //   phoneMap["remark"] = phoneOrderRemarkCt.text;
  //   phoneMap["DELIVERED_TIME_CREATED"] = "YES";
  //   phoneMap["DELIVERY_TIME"] = selectedDeliveryTime;
  //   phoneMap["DELIVERY_DATE"] = phoneOrderSelectDate;
  //   phoneMap["ORDER_BY_DATE"] = phoneOrderSelectDatetime!;
  //   phoneMap["ORDER_BY_DATE_MILLI"] =
  //       phoneOrderSelectDatetime!.millisecondsSinceEpoch;
  //   phoneMap["ORDER_BY_NAME"] = addedByName;
  //   phoneMap["ORDER_BY_ID"] = addedById;
  //   phoneMap["ORDER_BY_PHONE"] = addedByPhone;
  //   phoneMap["ORDER_BY_DESIGNATION"] = fromWhere;
  //   phoneMap["FIVE_GALLON_BOTTLE"] = phoneOrderDsrSaleCount;
  //
  //   // 🔹 Geo Location
  //   phoneMap["CUSTOMER_LATITUDE"] = customerData.latitude;
  //   phoneMap["CUSTOMER_LONGITUDE"] = customerData.longitude;
  //
  //   // 🔹 Status Fields
  //   phoneMap["PHONE_ORDER_STATUS"] = "PENDING";
  //   phoneMap["DND_STATUS"] = customerData.dndStatus;
  //   phoneMap["CUSTOMER_STATUS"] = customerData.customerStatus;
  //   phoneMap["CALLED_STATUS"] = "Pending";
  //   phoneMap["CALL_TYPE"] = "PHONEORDER";
  //
  //   // 🔹 Server Timestamp
  //   phoneMap["CREATED_AT"] = FieldValue.serverTimestamp();
  //
  //   // 🔹 Delivery Date
  //   phoneMap["PHONE_ORDER_DELIVERY_DATE"] = phoneOrderSelectDatetime!;
  //
  //   // 🔹 Sales Manager Data
  //   final smData = await fetchSMSharedPrefs();
  //   if (smData["SM_userId"] != null) {
  //     phoneMap.addAll({
  //       "SM_ADDED_BY_ID": smData["SM_userId"] ?? "",
  //       "SM_ADDED_BY_NAME": smData["SM_userName"] ?? "",
  //       "SM_ADDED_BY_PHONE": smData["SM_phoneNumber"] ?? "",
  //       "SM_ADDED_BY_DESIGNATION": (smData["SM_job_role"] ?? "").toUpperCase(),
  //       "SM_SECTION": smData["SM_section"] ?? "",
  //     });
  //   }
  //
  //   if (fromWhere == "Sales Executive"||fromWhere == "SALES_EXECUTIVE") {
  //     phoneMap["ASSIGNED_STAFF_ID"] = [addedById];
  //   }
  //
  //   // 🔹 Save into Collections
  //   await db
  //       .collection("PHONE_ORDERS")
  //       .doc(key)
  //       .set({...phoneMap, "VIEWED_BY": null});
  //
  //   await db
  //       .collection("CUSTOMER_LOGS")
  //       .doc(key)
  //       .set(phoneMap, SetOptions(merge: true));
  //   if(fromWhere == "CUSTOMER") {
  //     await db
  //         .collection("ORDERS")
  //         .doc(key)
  //         .set(orderMap, SetOptions(merge: true));
  //   }
  //   // Uncomment if needed
  //   // await db.collection("CUSTOMER_CARE_LOGS").doc(key).set(phoneMap, SetOptions(merge: true));
  //   // await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(key).set(phoneMap, SetOptions(merge: true));
  //   // await db.collection("CUSTOMER_ACTIVITY_LOGS").doc(key).set(phoneMap, SetOptions(merge: true));
  //
  //   notifyListeners();
  // }

  List<SimpleCouponModel> selectedCouponsNew = [];
  createPhoneOrderBySalesManOrDriver(
    CustomerDetailsModel customerData,
    String addedById,
    String addedByName,
    String addedByPhone,
    String fromWhere,
  ) async {
    print(fromWhere);
    print("fromWhere");
    HashMap<String, Object> phoneMap = HashMap();
    String key = "PHORD${DateTime.now().millisecondsSinceEpoch}";

    // 🔹 Initialize products map and totals
    Map<String, dynamic> productsMap = {};
    List<String> productIds = [];
    double grandTotal = 0.0;
    int fiveGallonBottles = 0;

    // 🔹 KEEP EXISTING: Fetch Product (Five Gallon Bottle -> Filled Five Gallon Bottle)
    final querySnapshot = await db
        .collection("PRODUCTS")
        .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
        .where("PRODUCT_NAME", isEqualTo: "Filled Five Gallon Bottle")
        .get();

    if (querySnapshot.docs.isNotEmpty && phoneOrderDsrSaleCount > 0) {
      Map<String, dynamic> map = querySnapshot.docs.first.data();

      double fiveGallonTotalPrice =
          customerData.customerPrice * phoneOrderDsrSaleCount;

      productsMap[map["PRODUCT_ID"] ?? ""] = {
        'NAME': "Five Gallon Bottle",
        'PRICE': customerData.customerPrice,
        'TOTAL_PRICE': fiveGallonTotalPrice,
        'CATEGORY': map["PRODUCT_CATEGORY_NAME"] ?? "",
        'QUANTITY': phoneOrderDsrSaleCount,
        'IMAGE': map["PRODUCT_IMAGE"] ?? '',
      };

      productIds.add(map["PRODUCT_ID"] ?? "");
      grandTotal += fiveGallonTotalPrice;
      fiveGallonBottles += phoneOrderDsrSaleCount;
    }

    // 🔹 NEW: Add products from selectedProducts list
    for (var product in selectedProducts) {
      if (product.quantity > 0) {
        double totalPrice = product.price * product.quantity;
        grandTotal += totalPrice;

        productsMap[product.productId] = {
          'NAME': product.productName,
          'PRICE': product.price,
          'TOTAL_PRICE': totalPrice,
          'CATEGORY': product.productCategory,
          'QUANTITY': product.quantity,
          'IMAGE': product.productImage ?? '',
        };

        productIds.add(product.productId);

        // Count additional five gallon bottles if any in selected products
        if (product.productName.toLowerCase().trim() ==
            'filled five gallon bottle') {
          fiveGallonBottles += product.quantity;
        }
      }
    }

    // 🔹 NEW: Add coupons to the same PRODUCTS map
    for (var coupon in selectedCouponsNew) {
      if (coupon.quantity > 0) {
        double totalPrice = coupon.couponPrice * coupon.quantity;
        grandTotal += totalPrice;

        productsMap[coupon.couponId] = {
          'NAME': coupon.name,
          'PRICE': coupon.couponPrice,
          'TOTAL_PRICE': totalPrice,
          'CATEGORY': 'COUPON',
          'QUANTITY': coupon.quantity,
          'IMAGE': coupon.couponImage ?? '',
        };

        productIds.add(coupon.couponId);
      }
    }

    // Set products map to phoneMap
    phoneMap["PRODUCTS"] = productsMap;
    phoneMap["PRODUCTS_IDS"] = productIds;
    phoneMap["GRAND_TOTAL"] = grandTotal;
    phoneMap["FIVE_GALLON_BOTTLE"] = fiveGallonBottles;

    // 🔹 HashMap for ORDERS collection (if fromWhere == "CUSTOMER")
    HashMap<String, Object> orderMap = HashMap();
    if (fromWhere == "CUSTOMER") {
      orderMap["CUSTOMER_NAME"] = customerData.customerName;
      orderMap["NAME_SEARCH"] = customerData.customerName.toLowerCase();
      orderMap["CUSTOMER_PHONE"] = customerData.customerPhone;
      orderMap['ORDERED_PRODUCTS'] =
          productsMap; // Use the combined products map

      orderMap["ADDED_BY_ID"] = customerData.customerId;
      orderMap["ADDED_BY_NAME"] = customerData.customerName;
      orderMap["ADDED_BY_PHONE"] = customerData.customerPhone;
      orderMap["ADDED_ADMIN_TYPE"] = 'CUSTOMER'.toLowerCase();
      orderMap["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
      orderMap["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
      orderMap["DOC_ID"] = key;
      orderMap["CUSTOMER_ID"] = customerData.customerId;
      orderMap["ORDER_TYPE"] = 'PHONE_ORDER';
      orderMap["ORDER_STATUS"] = 'PENDING';
    }

    // -- Prefixes for search
    Set<String> prefixes = {};
    void addPrefixes(String str) {
      for (int i = 1; i <= str.length; i++) {
        prefixes.add(str.substring(0, i));
      }
    }

    addPrefixes(customerData.customerPhone.toLowerCase());
    addPrefixes(customerData.customerName.toString());
    addPrefixes(customerData.customerId.toLowerCase());

    // 🔹 Order Basic Info
    phoneMap['ORDER_NUMBER'] = generateShortOrderNumber('PH');
    phoneMap["PHONE_ORDER_ID"] = key;
    phoneMap["ID"] = key;
    phoneMap["DOC_ID"] = key;
    phoneMap["ADDED_BY_NAME"] = addedByName;
    phoneMap["DATE"] = DateTime.now().toLocal().toString().split(' ')[0];
    phoneMap["TIME"] = DateTime.now().toLocal().toString().split(' ')[1];
    phoneMap["ADDED_DATE"] = DateTime.now();
    phoneMap["ADDED_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;

    // 🔹 Customer Details
    phoneMap["CUSTOMER_NAME"] = customerData.customerName;
    phoneMap["CUSTOMER_PHONE"] = customerData.customerPhone;
    phoneMap["CUSTOMER_PHONE_NUMBERS"] = customerData.customerPhone;
    phoneMap["CUSTOMER_ID"] = customerData.customerId;
    phoneMap["CUSTOMER_CODE"] = customerData.customerCode;
    phoneMap["CUSTOMER_PRICE"] = customerData.customerPrice;
    phoneMap["CUSTOMER_CATEGORY"] = customerData.classification;
    phoneMap["PET_BOTTLE_CUSTOMER"] = customerData.isPetBottleCustomer;
    phoneMap["IS_NEW_CUSTOMER_ENQUIRY"] = customerData.isNewCustomerEnquiry;
    phoneMap["DSR_BOTTLES"] = customerData.dsrBottles;
    phoneMap["BUILDING_NAME"] = customerData.buildingName;
    phoneMap["BUILDING_NUMBER"] = customerData.buildingNumber;
    phoneMap["FLOOR"] = customerData.floor;
    phoneMap["ROOM_NUMBER"] = customerData.roomNumber;
    phoneMap["REGION"] = customerData.region;
    phoneMap["REGION_ID"] = customerData.regionId;
    phoneMap["ROUTE_NUMBER"] = customerData.route;
    phoneMap["ROUTE"] = customerData.route;
    phoneMap["ASSIGNED_ROUTE"] = customerData.route;
    phoneMap["LOCATION"] = customerData.location ?? '';
    phoneMap["MAIN_ROAD"] = customerData.mainRoad ?? '';
    phoneMap["STREET_NAME"] = customerData.streetName ?? '';
    phoneMap["LAND_MARK"] = customerData.landMark ?? '';
    phoneMap["SEARCHABLE_FIELD"] = prefixes.toList();

    // 🔹 Delivery / Order Info
    phoneMap["remark"] = phoneOrderRemarkCt.text;
    phoneMap["DELIVERED_TIME_CREATED"] = "YES";
    phoneMap["DELIVERY_TIME"] = selectedDeliveryTime;
    phoneMap["DELIVERY_DATE"] = phoneOrderSelectDate;
    phoneMap["DELIVERY_DATE_MILLIES"] = phoneOrderSelectDatetime!;
    phoneMap["DELIVERY_DAY"] = customerData.serviceDay;
    phoneMap["ORDER_BY_DATE"] = phoneOrderSelectDatetime!;
    phoneMap["ORDER_BY_DATE_MILLI"] =
        phoneOrderSelectDatetime!.millisecondsSinceEpoch;
    phoneMap["ORDER_BY_NAME"] = addedByName;
    phoneMap["ORDER_BY_ID"] = addedById;
    phoneMap["ORDER_BY_PHONE"] = addedByPhone;
    phoneMap["ORDER_BY_DESIGNATION"] = fromWhere;

    // 🔹 Geo Location
    phoneMap["CUSTOMER_LATITUDE"] = customerData.latitude;
    phoneMap["CUSTOMER_LONGITUDE"] = customerData.longitude;

    // 🔹 Status Fields
    phoneMap["PHONE_ORDER_STATUS"] = "PENDING";
    phoneMap["PHONE_ORDER_PAYMENT_STATUS"] = "PENDING";
    phoneMap["DND_STATUS"] = customerData.dndStatus;
    phoneMap["CUSTOMER_STATUS"] = "PENDING";
    phoneMap["CALLED_STATUS"] = "Pending";
    phoneMap["CALL_TYPE"] = "PHONEORDER";
    phoneMap["CALL_TYPE_STATUS"] = "PENDING";
    phoneMap["FROM_WHERE"] = fromWhere;

    // 🔹 Server Timestamp
    phoneMap["CREATED_AT"] = FieldValue.serverTimestamp();

    // 🔹 Delivery Date
    phoneMap["PHONE_ORDER_DELIVERY_DATE"] = phoneOrderSelectDatetime!;

    // 🔹 Sales Manager Data
    final smData = await fetchSMSharedPrefs();
    if (smData["SM_userId"] != null) {
      phoneMap.addAll({
        "SM_ADDED_BY_ID": smData["SM_userId"] ?? "",
        "SM_ADDED_BY_NAME": smData["SM_userName"] ?? "",
        "SM_ADDED_BY_PHONE": smData["SM_phoneNumber"] ?? "",
        "SM_ADDED_BY_DESIGNATION": (smData["SM_job_role"] ?? "").toUpperCase(),
        "SM_SECTION": smData["SM_section"] ?? "",
      });
    }

    if (fromWhere == "Sales Executive" || fromWhere == "SALES_EXECUTIVE") {
      phoneMap["ASSIGNED_STAFF_ID"] = [addedById];
      phoneMap["ASSIGNED_STAFF_NAME"] = [addedByName];
      if (selectedRouteForPhoneOrder.isNotEmpty &&
          selectedRouteForPhoneOrder != 'None' &&
          selectedRouteForPhoneOrder != 'None (Unassigned)') {
        phoneMap["ROUTE_NUMBER"] = selectedRouteForPhoneOrder;
        phoneMap["ROUTE"] = selectedRouteForPhoneOrder;
        phoneMap["ASSIGNED_ROUTE"] = selectedRouteForPhoneOrder;
      } else {
        phoneMap["ROUTE_NUMBER"] = "";
        phoneMap["ROUTE"] = "";
        phoneMap["ASSIGNED_ROUTE"] = "";
      }
    }

    // 🔹 Save into Collections
    await db
        .collection("PHONE_ORDERS")
        .doc(key)
        .set({...phoneMap, "VIEWED_BY": null});

    await db
        .collection("CUSTOMER_LOGS")
        .doc(key)
        .set(phoneMap, SetOptions(merge: true));

    if (fromWhere == "CUSTOMER") {
      await db
          .collection("ORDERS")
          .doc(key)
          .set(orderMap, SetOptions(merge: true));
    }

    // 🔔 Send push notification to target staff on the customer's route
    try {
      String notificationEndpoint =
          "$backendUrl/api/notifications/send-phone-order";

      bool isSalesExecutive = (fromWhere == "Sales Executive" ||
          fromWhere == "SALES_EXECUTIVE" ||
          fromWhere == "SALESEXECUTIVE");

      await http.post(
        Uri.parse(notificationEndpoint),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "customerId": customerData.customerId,
          "customerName": customerData.customerName,
          "routeId": customerData.routeId ?? customerData.route,
          "routeNo": customerData.route,
          "selectedStaffIds": [],
          "targetRole":
              isSalesExecutive ? "Sales Executive" : "Driver/Salesman",
          "addedById": addedById,
          "assignedByName": addedByName,
          "bottleCount": fiveGallonBottles,
          "deliveryDate": phoneOrderSelectDate ?? "",
          "deliveryTime": selectedDeliveryTime ?? "",
          "grandTotal": grandTotal,
        }),
      );
      print(
          "✅ Notification trigger sent for phone order creation: ${customerData.customerName}, Route: ${customerData.route}, targetRole: ${isSalesExecutive ? 'Sales Executive' : 'Driver/Salesman'}");
    } catch (e) {
      print("⚠️ Error triggering notification on phone order creation: $e");
    }

    // Uncomment if needed
    // await db.collection("CUSTOMER_CARE_LOGS").doc(key).set(phoneMap, SetOptions(merge: true));
    // await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(key).set(phoneMap, SetOptions(merge: true));
    // await db.collection("CUSTOMER_ACTIVITY_LOGS").doc(key).set(phoneMap, SetOptions(merge: true));

    // Update customer status to ACTIVE and empty the STATUS field
    try {
      final Map<String, dynamic> customerStatusUpdate = {
        "CUSTOMER_STATUS": "ACTIVE",
        "STATUS": "",
      };
      bool isInactive =
          customerData.customerStatus.trim().toUpperCase() == "INACTIVE" ||
              customerData.dbStatus.trim().toUpperCase() == "INACTIVE";
      if (isInactive) {
        customerStatusUpdate["REACTIVE_DATE"] = DateTime.now();
      }
      await db.collection("CUSTOMERS").doc(customerData.customerId).set(
        customerStatusUpdate,
        SetOptions(merge: true),
      );
    } catch (e) {
      print("Error updating customer status: $e");
    }

    notifyListeners();
  }

  String generateShortOrderNumber([String prefix = '']) {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    final suffix =
        List.generate(5, (index) => chars[random.nextInt(chars.length)]).join();
    return "$prefix$suffix";
  }

  Future<SummaryDetailsModel?> getCompletedPhoneOrderSummaryDetails(
      String phoneOrderId, var startDate, var endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCompletedPhoneOrderSummaryDetails',
    );
    try {
      debugPrint('Fetching details for Customer ID: $phoneOrderId');
      final querySnapshot = await db
          .collection("BILLS")
          .where('PHONE_ORDER_ID', isEqualTo: phoneOrderId)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead('BILLS', 'query', querySnapshot.docs.length);
      if (querySnapshot.docs.isNotEmpty) {
        final doc = querySnapshot.docs.first;
        debugPrint('Customer with ID ${doc.id} exists');
        return SummaryDetailsModel.fromMap(doc.data(), doc.id);
      } else {
        debugPrint('Customer with ID $phoneOrderId does not exist');
        return null;
      }
    } catch (e) {
      debugPrint('Error fetching customer details: $e');
      return null;
    } finally {
      session.end();
    }
  }

  bool isLoadingInvoice = false;
  invoiceLoader(bool value) {
    isLoadingInvoice = value;
    notifyListeners();
  }

  void clearLoadingStates() {
    agreementLoadingStates.clear();
    invoiceLoadingStates.clear();
    notifyListeners();
  }

  bool isLoadingAgreement = false;
  agreementLoader(bool value) {
    isLoadingAgreement = value;
    notifyListeners();
  }

  Map<int, bool> agreementLoadingStates = {};
  Map<int, bool> view_AgreementLoadingStates = {};
  Map<int, bool> invoiceLoadingStates = {};
  Map<int, bool> view_InvoiceLoadingStates = {};

  clearAgreementLoadingStates() {
    agreementLoadingStates.clear();
    view_InvoiceLoadingStates.clear();
    view_AgreementLoadingStates.clear();
    invoiceLoadingStates.clear();
    notifyListeners();
  }

  void agreementLoaderAt(int index, bool loading) {
    agreementLoadingStates[index] = loading;
    notifyListeners();
  }

  void viewAgreementLoaderAt(int index, bool loading) {
    view_AgreementLoadingStates[index] = loading;
    notifyListeners();
  }

  void invoiceLoaderAt(int index, bool loading) {
    invoiceLoadingStates[index] = loading;
    notifyListeners();
  }

  void viewInvoiceLoaderAt(int index, bool loading) {
    view_InvoiceLoadingStates[index] = loading;
    notifyListeners();
  }

  Future<void> fetchPhoneOrderCompletedDetails(
      BuildContext context,
      String customerId,
      String phoneOrderId,
      String addedByPhone,
      String addedById,
      String addedByName) async {
    try {
      ServiceAgreementProviderForSalesMan serviceProvider =
          Provider.of<ServiceAgreementProviderForSalesMan>(context,
              listen: false);
      serviceProvider.isLoadingPdf(false);
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      String startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
      final customerDetailsModel = await getCustomerDetails(
        customerId,
      );
      if (customerDetailsModel == null) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Customer details not found')));
        return;
      }
      final completedDetails = await fetchBillsForCustomer(
          customerId: customerId, startDate: startDateStr, endDate: endDateStr);
      if (completedDetails.isNotEmpty) {
        print("ffffffffffffffffffffffffffffffff: ${completedDetails.length}");
        toggleDismiss();
        clearLoadingStates();

        callNext(
          CompletedSalesDetailsScreen(
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName,
            customerData: customerDetailsModel,
            summaryData: completedDetails,
            from: '',
            fromWhere: '',
            viewFrom: '',
            newFromPhoneOrder: "PHONEORDER",
          ),
          context,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Completed details not found')));
      }
    } catch (error) {
      customerDetailsLoader(false); // Ensure loading state is updated
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: ${error.toString()}')));
    }
  }

  clearUpdateDeliveryControllers() {
    rescheduleDate = DateTime.now();
    selectedScheduleIndex = 0;
    rescheduledDeliveryTime = '9:00 AM - 11:00 AM';
    scheduleDeliveryDateCt.text =
        DateFormat('dd-MM-yyyy').format(DateTime.now());
    notifyListeners();
  }

  updateDeliveryDate(DateTime dateTime) {
    scheduleDeliveryDateCt.text = DateFormat('dd-MM-yyyy').format(dateTime);
    rescheduleDate = dateTime;
    notifyListeners();
  }

  updateDeliveryTime(int index, String item) {
    selectedScheduleIndex = index;
    rescheduledDeliveryTime = item;
    notifyListeners();
  }

  DateTime rescheduleDate = DateTime.now();
  int selectedScheduleIndex = 0;
  String rescheduledDeliveryTime = "";
  TextEditingController scheduleDeliveryDateCt = TextEditingController();
  editDeliveryTime(
      String customerId, String phoneOrderId, BuildContext context) {
    // Update local lists
    int index = saleManPhoneOrdersList.indexWhere((element) =>
        element.phoneOrderId == phoneOrderId &&
        element.customerId == customerId);
    if (index != -1) {
      saleManPhoneOrdersList[index].deliveryTime = rescheduledDeliveryTime;
    }

    int filterIndex = filterSaleManPhoneOrdersList.indexWhere((element) =>
        element.phoneOrderId == phoneOrderId &&
        element.customerId == customerId);
    if (filterIndex != -1) {
      filterSaleManPhoneOrdersList[filterIndex].deliveryTime =
          rescheduledDeliveryTime;
    }

    // Update Firestore collections
    db.collection("PHONE_ORDERS").doc(phoneOrderId).update({
      "DELIVERY_TIME": rescheduledDeliveryTime,
    });

    db.collection("CUSTOMER_CARE_LOGS").doc(phoneOrderId).update({
      "DELIVERY_TIME": rescheduledDeliveryTime,
    }).catchError((e) {
      print("Order not in CUSTOMER_CARE_LOGS");
      return Future.value();
    });

    finish(context);
    notifyListeners();
  }

  editDeliveryVariableSet(String deliveryTime) {
    rescheduledDeliveryTime = deliveryTime;
    int index = getAvailableSlots().indexWhere((e) => e == deliveryTime);
    selectedScheduleIndex = index;
    notifyListeners();
  }

  clearScheduledControllers() {
    rescheduleDate = DateTime.now();
    selectedScheduleIndex = -1;
    rescheduledDeliveryTime = '';
    scheduleDeliveryDateCt.text =
        DateFormat('dd-MM-yyyy').format(DateTime.now());
    notifyListeners();
  }

  updateRescheduleDate(DateTime dateTime) {
    scheduleDeliveryDateCt.text = DateFormat('dd-MM-yyyy').format(dateTime);
    rescheduleDate = dateTime;
    notifyListeners();
  }

  updateRescheduleTime(int index, String item) {
    selectedScheduleIndex = index;
    rescheduledDeliveryTime = item;
    notifyListeners();
  }

  reschedulePhoneOrderDelivery(
    String phoneOrderId,
  ) async {
    final userData = await getUserData();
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

    db.collection("PHONE_ORDERS").doc(phoneOrderId).set({
      "DELIVERY_TIME": rescheduledDeliveryTime,
      "RESCHEDULE_ADDED_BY": userData["userId"] ?? "",
      "RESCHEDULE_ADDED_BY_NAME": userData["userName"] ?? "",
      "RESCHEDULE_ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
      "PHONE_ORDER_STATUS": "PENDING",
      "VIEWED_BY": null,
      "STATUS": "PENDING",
      "ADDED_DATE": rescheduleDate,
      "ADDED_DATE_MILLI": rescheduleDate.microsecondsSinceEpoch,
      "RESCHEDULED_BY_DATE": addedDate,
    }, SetOptions(merge: true));
    print("reschedulePhoneOrderDelivery : ");
    saleManPhoneOrdersList.removeWhere((e) => e.phoneOrderId == phoneOrderId);
    notifyListeners();
  }

  List<SalesManPhoneOrderModel> saleManPhoneOrdersList = [];
  List<SalesManPhoneOrderModel> filterSaleManPhoneOrdersList = [];
  bool phoneOrderLoader = false;
  notifyPhoneOrderLoader(bool value) {
    phoneOrderLoader = value;
    notifyListeners();
  }

  String phoneOrderDate = "";
  void updatePhoneOrderDate(DateTime date) {
    phoneOrderDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  fetchPhoneOrdersForSalesMan(
    String regionId,
    String jobRole,
    String routeNumber,
    String orderStatus,
    DateTime firstDate,
    DateTime endDate,
  ) async {
    try {
      notifyPhoneOrderLoader(true);
      saleManPhoneOrdersList.clear();
      filterSaleManPhoneOrdersList.clear();

      final prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      print(userId);
      print("userId");
      // Keep everything as a List<QueryDocumentSnapshot>
      List<QueryDocumentSnapshot<Map<String, dynamic>>> queryDocs = [];

      print("Fetching Phone Orders...");
      print("Region ID: $regionId $orderStatus");
      print("User ID: $userId");
      print("Job Role: $jobRole");
      print("Date Range: $firstDate to $endDate");
      final cancelledStart =
          "${firstDate.year.toString().padLeft(4, '0')}-"
          "${firstDate.month.toString().padLeft(2, '0')}-"
          "${firstDate.day.toString().padLeft(2, '0')} "
          "00:00:00";

      final cancelledEnd =
          "${endDate.year.toString().padLeft(4, '0')}-"
          "${endDate.month.toString().padLeft(2, '0')}-"
          "${endDate.day.toString().padLeft(2, '0')} "
          "23:59:59";
      switch (orderStatus) {
        case "PENDING":
          if (jobRole == "Sales Executive" || jobRole == "SALES_EXECUTIVE") {
            print("here reacheddd");
            // Run Pending and Rescheduled queries concurrently
            final results = await Future.wait([
              db
                  .collection("PHONE_ORDERS")
                  .where("REGION_ID", isEqualTo: regionId)
                  .where("FROM_WHERE", whereIn: [
                    'SALES_EXECUTIVE',
                    'Sales Executive',
                    'CUSTOMER_CARE'
                  ])
                  .where("ASSIGNED_STAFF_ID", arrayContains: userId)
                  .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
                  .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
                  .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
                  .orderBy("ADDED_DATE", descending: true)
                  .get(),
              db
                  .collection("PHONE_ORDERS")
                  .where("REGION_ID", isEqualTo: regionId)
                  .where("ASSIGNED_STAFF_ID", arrayContains: userId)
                  .where("PHONE_ORDER_STATUS", isEqualTo: "Rescheduled")
                  .where('PHONE_ORDER_DELIVERY_DATE',
                      isGreaterThanOrEqualTo: firstDate)
                  .where('PHONE_ORDER_DELIVERY_DATE',
                      isLessThanOrEqualTo: endDate)
                  .orderBy("PHONE_ORDER_DELIVERY_DATE", descending: true)
                  .get(),
            ]);

            queryDocs = [
              ...results[0].docs,
              ...results[1].docs,
            ];
          } else {
            print(
                "Fetching PENDING and Rescheduled orders for non-Sales Executive");
            // Run PENDING and Rescheduled queries concurrently
            final results = await Future.wait([
              db
                  .collection("PHONE_ORDERS")
                  .where("REGION_ID", isEqualTo: regionId)
                  .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
                  .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
                  .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
                  .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
                  .orderBy("ADDED_DATE", descending: true)
                  .get(),
              db
                  .collection("PHONE_ORDERS")
                  .where("REGION_ID", isEqualTo: regionId)
                  .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
                  .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
                  .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                      isGreaterThanOrEqualTo: firstDate)
                  .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                      isLessThanOrEqualTo: endDate)
                  .orderBy("PHONE_ORDER_RESCHEDULED_DATE_TIME", descending: true)
                  .get(),
            ]);

            queryDocs = [...results[1].docs, ...results[0].docs];
          }
          break;
        case "COMPLETED":
          if (jobRole == "Sales Executive") {
            final snapshot = await db
                .collection("PHONE_ORDERS")
                .where("REGION_ID", isEqualTo: regionId)
                .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
                // .where("ASSIGNED_STAFF_ID", arrayContains: userId)
                .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
                .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
                .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate)
                .orderBy("COMPLETED_BY_DATE", descending: true)
                .get();
            queryDocs = snapshot.docs;
          } else {
            final snapshot = await db
                .collection("PHONE_ORDERS")
                .where("REGION_ID", isEqualTo: regionId)
                // .where("ORDER_BY_ID", isEqualTo: userId)
                .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
                .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
                .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
                .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate)
                .orderBy("COMPLETED_BY_DATE", descending: true)
                .get();
            queryDocs = snapshot.docs;
          }
          break;
        case "RESCHEDULED":
          if (jobRole == "Sales Executive") {
            final snapshot = await db
                .collection("PHONE_ORDERS")
                .where("REGION_ID", isEqualTo: regionId)
                .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
                // .where("ASSIGNED_STAFF_ID", arrayContains: userId)
                .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
                .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
                .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
                .orderBy("ADDED_DATE", descending: true)
                .get();
            queryDocs = snapshot.docs;
          } else {
            final snapshot = await db
                .collection("PHONE_ORDERS")
                .where("REGION_ID", isEqualTo: regionId)
                .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
                // .where("ORDER_BY_ID", isEqualTo: userId)
                .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
                .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
                .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
                .orderBy("ADDED_DATE", descending: true)
                .get();
            queryDocs = snapshot.docs;
          }
          break;
        default:
          if (jobRole == "Sales Executive") {
            final snapshot = await db
                .collection("PHONE_ORDERS")
                .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
                // .where("ASSIGNED_STAFF_ID", arrayContains: userId)
                .where("REGION_ID", isEqualTo: regionId)
                .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
                .where('CANCELLED_DATE', isGreaterThanOrEqualTo: cancelledStart)
                .where('CANCELLED_DATE', isLessThanOrEqualTo: cancelledEnd)
                .orderBy("CANCELLED_DATE", descending: true)
                .get();
            queryDocs = snapshot.docs;
          } else {
            final snapshot = await db
                .collection("PHONE_ORDERS")
                .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
                .where("REGION_ID", isEqualTo: regionId)
                // .where("ORDER_BY_ID", isEqualTo: userId)
                .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
                .where('CANCELLED_DATE', isGreaterThanOrEqualTo: cancelledStart)
                .where('CANCELLED_DATE', isLessThanOrEqualTo: cancelledEnd)
                .orderBy("CANCELLED_DATE", descending: true)
                .get();
            queryDocs = snapshot.docs;
          }
          break;
      }
      if (queryDocs.isNotEmpty) {
        saleManPhoneOrdersList.clear();
        filterSaleManPhoneOrdersList.clear();

        for (var element in queryDocs) {
          Map<String, dynamic> map = element.data();
          if (jobRole == "Sales Executive" || jobRole == "SALES_EXECUTIVE") {
            String assignedRoute = (map["ASSIGNED_ROUTE"] ?? map["ROUTE_NUMBER"] ?? map["ROUTE"] ?? "").toString().trim();
            if (routeNumber.isNotEmpty && routeNumber != 'None' && routeNumber != 'ALL') {
              if (assignedRoute.isNotEmpty && assignedRoute != routeNumber) {
                continue;
              }
            }
          }
          saleManPhoneOrdersList
              .add(SalesManPhoneOrderModel.fromMap(map, orderStatus));
        }

        filterSaleManPhoneOrdersList = saleManPhoneOrdersList;
        notifyListeners();
        notifyPhoneOrderLoader(false);
      } else {
        notifyPhoneOrderLoader(false);
      }
    } catch (e) {
      print("dvhgdfvdhfv :$e");
    }
  }

  fetchPhoneOrdersForSalesManGM(
    String regionId,
    String userId,
    String jobRole,
    String routeNumber,
    String orderStatus,
    DateTime firstDate,
    DateTime endDate,
  ) async {
    notifyPhoneOrderLoader(true);
    saleManPhoneOrdersList.clear();
    filterSaleManPhoneOrdersList.clear();

    print(
        '$regionId $jobRole  $routeNumber KFRLKFRF $orderStatus FRNRJKFR $firstDate');

    // Keep everything as a List<QueryDocumentSnapshot>
    List<QueryDocumentSnapshot<Map<String, dynamic>>> queryDocs = [];

    switch (orderStatus) {
      case "PENDING":
        if (jobRole == "Sales Executive") {
          // If you actually need BOTH Pending + Rescheduled
          final pendingQuery = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();

          final rescheduledQuery = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: "Rescheduled")
              .where('PHONE_ORDER_DELIVERY_DATE',
                  isGreaterThanOrEqualTo: firstDate)
              .where('PHONE_ORDER_DELIVERY_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("PHONE_ORDER_DELIVERY_DATE", descending: true)
              .get();

          queryDocs = [
            ...pendingQuery.docs,
            ...rescheduledQuery.docs,
          ];
        } else {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();
          final rescheduleSnapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
              .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                  isGreaterThanOrEqualTo: firstDate)
              .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                  isLessThanOrEqualTo: endDate)
              .orderBy("PHONE_ORDER_RESCHEDULED_DATE_TIME", descending: true)
              .get();

          queryDocs = [...rescheduleSnapshot.docs, ...snapshot.docs];
        }
        break;
      case "COMPLETED":
        if (jobRole == "Sales Executive") {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("COMPLETED_BY_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        } else {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("COMPLETED_BY_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        }
        break;
      case "RESCHEDULED":
        if (jobRole == "Sales Executive") {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        } else {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        }
        break;
      default:
        if (jobRole == "Sales Executive") {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("REGION_ID", isEqualTo: regionId)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('CANCELLED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('CANCELLED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("CANCELLED_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        } else {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
              .where("REGION_ID", isEqualTo: regionId)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('CANCELLED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('CANCELLED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("CANCELLED_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        }
        break;
    }
    if (queryDocs.isNotEmpty) {
      saleManPhoneOrdersList.clear();
      filterSaleManPhoneOrdersList.clear();

      for (var element in queryDocs) {
        Map<String, dynamic> map = element.data();
        if (jobRole == "Sales Executive" || jobRole == "SALES_EXECUTIVE") {
          String assignedRoute = (map["ASSIGNED_ROUTE"] ?? map["ROUTE_NUMBER"] ?? map["ROUTE"] ?? "").toString().trim();
          if (routeNumber.isNotEmpty && routeNumber != 'None' && routeNumber != 'ALL') {
            if (assignedRoute.isNotEmpty && assignedRoute != routeNumber) {
              continue;
            }
          }
        }
        saleManPhoneOrdersList
            .add(SalesManPhoneOrderModel.fromMap(map, orderStatus));
      }

      filterSaleManPhoneOrdersList = saleManPhoneOrdersList;
      notifyListeners();
      notifyPhoneOrderLoader(false);
    } else {
      notifyPhoneOrderLoader(false);
    }
  }

  // ── Stream Memoization Cache for Phone Order Real-Time Listeners ──────────────
  // FIX: This cache exists specifically to prevent StreamBuilder inside build() methods from re-triggering .snapshots()
  // on every UI rebuild / notifyListeners() call, which caused duplicate live listeners and Android OutOfMemoryError.
  Stream<int>? _cachedPendingOrdersStreamSalesMan;
  String? _cachedRouteSalesMan;
  String? _cachedRegionSalesMan;
  String? _cachedUserIdSalesMan;

  Stream<int>? _cachedPendingOrdersStreamSalesExec;
  String? _cachedRouteSalesExec;
  String? _cachedRegionSalesExec;
  String? _cachedUserIdSalesExec;

  Stream<int>? _cachedPendingOrdersStreamDefault;
  String? _cachedRouteDefault;
  String? _cachedRegionDefault;

  int _debugSalesManCallCount = 0;
  int _debugSalesExecCallCount = 0;

  /// Resets all cached pending phone order streams and argument keys.
  /// Call this explicitly when route, region, or active user context changes (or on logout).
  void clearPendingOrdersStreamCache() {
    _cachedPendingOrdersStreamSalesMan = null;
    _cachedRouteSalesMan = null;
    _cachedRegionSalesMan = null;
    _cachedUserIdSalesMan = null;

    _cachedPendingOrdersStreamSalesExec = null;
    _cachedRouteSalesExec = null;
    _cachedRegionSalesExec = null;
    _cachedUserIdSalesExec = null;

    _cachedPendingOrdersStreamDefault = null;
    _cachedRouteDefault = null;
    _cachedRegionDefault = null;
  }

  Stream<int> getNotViewedPendingOrdersStream(
      String routeNumber, String regionId) {
    if (_cachedPendingOrdersStreamDefault != null &&
        _cachedRouteDefault == routeNumber &&
        _cachedRegionDefault == regionId) {
      return _cachedPendingOrdersStreamDefault!;
    }

    _cachedRouteDefault = routeNumber;
    _cachedRegionDefault = regionId;

    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    _cachedPendingOrdersStreamDefault = db
        .collection("PHONE_ORDERS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NUMBER", isEqualTo: routeNumber)
        .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .where("VIEWED_BY", isNull: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.size;
    });

    return _cachedPendingOrdersStreamDefault!;
  }

  Stream<int> getNotViewedPendingOrdersStreamSalesExecutive(
      String routeNumber, String regionId, String currentUserId) {
    debugPrint("⚡ [PHONE_ORDERS STREAM CALL EXEC #${++_debugSalesExecCallCount}] getNotViewedPendingOrdersStreamSalesExecutive called with route: $routeNumber, regionId: $regionId, userId: $currentUserId");

    if (_cachedPendingOrdersStreamSalesExec != null &&
        _cachedRouteSalesExec == routeNumber &&
        _cachedRegionSalesExec == regionId &&
        _cachedUserIdSalesExec == currentUserId) {
      debugPrint("⚡ [PHONE_ORDERS STREAM CACHE HIT EXEC] Returning existing stream for route: $routeNumber");
      return _cachedPendingOrdersStreamSalesExec!;
    }

    _cachedRouteSalesExec = routeNumber;
    _cachedRegionSalesExec = regionId;
    _cachedUserIdSalesExec = currentUserId;

    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    
    _cachedPendingOrdersStreamSalesExec = db
        .collection("PHONE_ORDERS")
        .where("REGION_ID", isEqualTo: regionId)
        .where("FROM_WHERE",
            whereIn: ['SALES_EXECUTIVE', 'Sales Executive', 'CUSTOMER_CARE'])
        .where("ASSIGNED_STAFF_ID", arrayContains: currentUserId)
        .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .snapshots()
        .map((snapshot) {
          int notViewedCount = 0;

          for (int i = 0; i < snapshot.docs.length; i++) {
            var doc = snapshot.docs[i];
            Map<String, dynamic> data = doc.data();
            List<dynamic> viewedBy = data['VIEWED_BY'] ?? [];

            bool foundCurrentUser = false;

            for (int j = 0; j < viewedBy.length; j++) {
              if (viewedBy[j].toString() == currentUserId) {
                foundCurrentUser = true;
                break;
              }
            }

            if (!foundCurrentUser) {
              notViewedCount++;
            }
          }

          return notViewedCount;
        });

    return _cachedPendingOrdersStreamSalesExec!;
  }
  Stream<int> getNotViewedPendingOrdersStreamSalesMan(
      String routeNumber, String regionId, String currentUserId) {
    // debugPrint(

    if (_cachedPendingOrdersStreamSalesMan != null &&
        _cachedRouteSalesMan == routeNumber &&
        _cachedRegionSalesMan == regionId &&
        _cachedUserIdSalesMan == currentUserId) {


      return _cachedPendingOrdersStreamSalesMan!;
    }

    _cachedRouteSalesMan = routeNumber;
    _cachedRegionSalesMan = regionId;
    _cachedUserIdSalesMan = currentUserId;

    final now = DateTime.now();

    final firstDate = DateTime(
      now.year,
      now.month,
      now.day,
    );

    final endDate = DateTime(
      now.year,
      now.month,
      now.day,
      23,
      59,
      59,
    );

    _cachedPendingOrdersStreamSalesMan = db
        .collection("PHONE_ORDERS")
        // .where("FROM_WHERE", whereNotIn: ['SALES_EXECUTIVE', 'Sales Executive'])
        .where("REGION_ID", isEqualTo: regionId)
        .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
        .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .snapshots()
        .map((snapshot) {
      // Start a new Firestore logging session
      final session = FirestoreLogger.I.startSession(
        functionName: 'getNotViewedPendingOrdersStreamSalesMan',
      );

      // Track Firestore read
      session.trackRead(
        'PHONE_ORDERS',
        'query',
        snapshot.docs.length,
      );

      debugPrint(
        "📖 [PHONE_ORDERS READ SALESMAN] "
            "Documents read: ${snapshot.docs.length}",
      );

      int notViewedCount = 0;

      for (int i = 0; i < snapshot.docs.length; i++) {
        final doc = snapshot.docs[i];

        final Map<String, dynamic> data = doc.data();

        final List<dynamic> viewedBy =
            data['VIEWED_BY'] ?? [];

        bool foundCurrentUser = false;

        for (int j = 0; j < viewedBy.length; j++) {
          if (viewedBy[j].toString() == currentUserId) {
            foundCurrentUser = true;
            break;
          }
        }

        if (!foundCurrentUser) {
          notViewedCount++;
        }
      }

      debugPrint(
        "📊 [PHONE_ORDERS SALESMAN] "
            "Total: ${snapshot.docs.length}, "
            "Not viewed: $notViewedCount",
      );

      session.end();

      return notViewedCount;
    });

    return _cachedPendingOrdersStreamSalesMan!;
  }

  Stream<int>? _cachedAssignedTasksCountStream;
  String? _cachedAssignedTasksRoute;
  String? _cachedAssignedTasksRegion;
  String? _cachedAssignedTasksUser;
  String? _cachedAssignedTasksFromWhere;

  Stream<int> getAssignedPendingTasksCountStream(
    String regionId,
    String routeNumber, {
    String? userId,
    String? fromWhere,
  }) {
    if (_cachedAssignedTasksCountStream != null &&
        _cachedAssignedTasksRoute == routeNumber &&
        _cachedAssignedTasksRegion == regionId &&
        _cachedAssignedTasksUser == userId &&
        _cachedAssignedTasksFromWhere == fromWhere) {
      return _cachedAssignedTasksCountStream!;
    }

    _cachedAssignedTasksRoute = routeNumber;
    _cachedAssignedTasksRegion = regionId;
    _cachedAssignedTasksUser = userId;
    _cachedAssignedTasksFromWhere = fromWhere;

    StreamController<int>? controller;
    StreamSubscription? sub1;
    StreamSubscription? sub2;
    int countCareLogs = 0;
    int countServiceReq = 0;

    void update() {
      if (controller != null && !controller.isClosed) {
        controller.add(countCareLogs + countServiceReq);
      }
    }

    final Set<String> allowedCallTypes = {
      "TICKET",
      "SHIFT_LOCATION",
      "OTHERCALL",
      "PRODUCT RETURN",
      "Replacement",
      "LostAdjustment",
      "CancelAgreement",
      "LostAgreement",
      "NEW CUSTOMER",
      "NEW_CONNECTION",
      "ENQUIRY",
      "Quality",
      "Other",
      "EXISTING CUSTOMER",
      "EXISTING_CUSTOMER"
    };

    DateTime? parseDateStr(String? input) {
      if (input == null || input.isEmpty || input == 'null') return null;
      try {
        if (input.contains('-')) {
          List<String> parts = input.split('-');
          if (parts.length == 3) {
            if (parts[0].length == 4) {
              return DateTime(int.parse(parts[0]), int.parse(parts[1]),
                  int.parse(parts[2]));
            } else if (parts[2].length == 4) {
              return DateTime(int.parse(parts[2]), int.parse(parts[1]),
                  int.parse(parts[0]));
            }
          }
        } else if (input.contains('/')) {
          List<String> parts = input.split('/');
          if (parts.length == 3) {
            if (parts[0].length == 4) {
              return DateTime(int.parse(parts[0]), int.parse(parts[1]),
                  int.parse(parts[2]));
            } else if (parts[2].length == 4) {
              return DateTime(int.parse(parts[2]), int.parse(parts[1]),
                  int.parse(parts[0]));
            }
          }
        }
        return DateTime.tryParse(input);
      } catch (_) {
        return null;
      }
    }

    controller = StreamController<int>.broadcast(
      onListen: () {
        final now = DateTime.now();
        final todayStr = DateFormat('yyyy-MM-dd').format(now);
        final parsedToday = DateTime(now.year, now.month, now.day);

        // 1. Stream CUSTOMER_CARE_LOGS
        Query<Map<String, dynamic>> careQuery = db.collection("CUSTOMER_CARE_LOGS");

        if (fromWhere == "SE" || (routeNumber.isEmpty && userId != null && userId.isNotEmpty)) {
          careQuery = careQuery.where("ASSIGNED_EXECUTIVE_STAFF_ID", arrayContains: userId);
        } else {
          careQuery = careQuery.where('ASSIGNED_ROUTE', isEqualTo: routeNumber);
          if (regionId.isNotEmpty) {
            careQuery = careQuery.where("REGION_ID", isEqualTo: regionId);
          }
        }

        sub1 = careQuery.snapshots().listen((snapshot) {
          final Map<String, dynamic> uniqueMap = {};
          for (var doc in snapshot.docs) {
            final data = doc.data();
            final callType = data['CALL_TYPE']?.toString() ?? '';
            if (!allowedCallTypes.contains(callType)) continue;

            final calledStatus = data['CALLED_STATUS']?.toString() ?? '';
            final callTypeStatus = data['CALL_TYPE_STATUS']?.toString() ?? '';
            final bool isPending = calledStatus == "Pending";
            final bool isRescheduled =
                calledStatus == "Rescheduled" || callTypeStatus == "RESCHEDULED";

            if (!isPending && !isRescheduled) continue;

            String? dateStr;
            if (data['DATE'] != null &&
                data['DATE'].toString() != 'null' &&
                data['DATE'].toString().trim().isNotEmpty) {
              dateStr = data['DATE'].toString().trim();
            } else if (data['ADDED_DATE'] != null &&
                data['ADDED_DATE'].toString() != 'null') {
              var addedDate = data['ADDED_DATE'];
              if (addedDate is Timestamp) {
                dateStr = DateFormat('yyyy-MM-dd').format(addedDate.toDate());
              } else if (addedDate is String) {
                dateStr = addedDate.trim();
              }
            } else if (data['CREATED_AT'] != null &&
                data['CREATED_AT'].toString() != 'null') {
              var createdAt = data['CREATED_AT'];
              if (createdAt is Timestamp) {
                dateStr = DateFormat('yyyy-MM-dd').format(createdAt.toDate());
              } else if (createdAt is String) {
                dateStr = createdAt.trim();
              }
            }

            String? addedByDateStr;
            if (data['ADDED_BY_DATE'] != null) {
              var abdRaw = data['ADDED_BY_DATE'];
              if (abdRaw is Timestamp) {
                addedByDateStr =
                    DateFormat('yyyy-MM-dd').format(abdRaw.toDate());
              } else if (abdRaw is String && abdRaw.trim().isNotEmpty) {
                addedByDateStr = abdRaw.trim();
              }
            }
            String? creationDateStr = addedByDateStr ?? dateStr;

            String? rescheduledTargetDateStr;
            if (isRescheduled) {
              if (data['RESCHEDULED_DATE'] != null) {
                var resRaw = data['RESCHEDULED_DATE'];
                if (resRaw is Timestamp) {
                  rescheduledTargetDateStr =
                      DateFormat('yyyy-MM-dd').format(resRaw.toDate());
                } else if (resRaw is String && resRaw.trim().isNotEmpty) {
                  rescheduledTargetDateStr = resRaw.trim();
                }
              } else if (data['RESCHEDULED_DATE_STR'] != null &&
                  data['RESCHEDULED_DATE_STR'].toString() != 'null') {
                rescheduledTargetDateStr =
                    data['RESCHEDULED_DATE_STR'].toString().trim();
              }
            }

            DateTime? parsedCreation = parseDateStr(creationDateStr);
            DateTime? parsedTarget = parseDateStr(rescheduledTargetDateStr);

            DateTime? parsedEffectiveDate;
            if (data['EFFECTIVE_DATE'] != null) {
              var effRaw = data['EFFECTIVE_DATE'];
              if (effRaw is Timestamp) {
                parsedEffectiveDate = effRaw.toDate();
              } else if (effRaw is String) {
                parsedEffectiveDate = parseDateStr(effRaw.trim());
              }
            }

            bool shouldAdd = false;
            if (parsedEffectiveDate != null) {
              shouldAdd = parsedEffectiveDate.year == parsedToday.year &&
                  parsedEffectiveDate.month == parsedToday.month &&
                  parsedEffectiveDate.day == parsedToday.day;
            } else if (isPending) {
              if (isRescheduled) {
                if (parsedTarget != null) {
                  shouldAdd = parsedTarget.year == parsedToday.year &&
                      parsedTarget.month == parsedToday.month &&
                      parsedTarget.day == parsedToday.day;
                }
              } else {
                if (parsedCreation != null) {
                  shouldAdd = parsedCreation.year == parsedToday.year &&
                      parsedCreation.month == parsedToday.month &&
                      parsedCreation.day == parsedToday.day;
                }
              }
            } else if (isRescheduled) {
              if (parsedTarget != null) {
                shouldAdd = parsedTarget.year == parsedToday.year &&
                    parsedTarget.month == parsedToday.month &&
                    parsedTarget.day == parsedToday.day;
              }
            }

            if (shouldAdd) {
              if (callType == "LostAdjustment" ||
                  callType == "LostAgreement") {
                final customerId = data['CUSTOMER_ID']?.toString() ?? '';
                uniqueMap["${customerId}_$callType"] = true;
              } else {
                uniqueMap[doc.id] = true;
              }
            }
          }
          countCareLogs = uniqueMap.length;
          update();
        }, onError: (e) {
          debugPrint("Error in CARE_LOGS tasks count stream: $e");
        });

        // 2. Stream SERVICE_REQUEST
        Query<Map<String, dynamic>> serviceQuery = db
            .collection('SERVICE_REQUEST')
            .where('REQUEST_STATUS',
                whereIn: ['PENDING', 'SERVICED', 'RESCHEDULED'])
            .where('DATE', isEqualTo: todayStr);

        if (routeNumber.isNotEmpty) {
          serviceQuery = serviceQuery.where('ROUTE_NUMBER', isEqualTo: routeNumber);
        }
        if (regionId.isNotEmpty) {
          serviceQuery = serviceQuery.where('REGION_ID', isEqualTo: regionId);
        }

        sub2 = serviceQuery.snapshots().listen((snapshot) {
          countServiceReq = snapshot.docs.length;
          update();
        }, onError: (e) {
          debugPrint("Error in SERVICE_REQUEST count stream: $e");
        });
      },
      onCancel: () {
        sub1?.cancel();
        sub2?.cancel();
      },
    );

    _cachedAssignedTasksCountStream = controller.stream;
    return _cachedAssignedTasksCountStream!;
  }


  Future<void> markOrdersAsViewed(String userId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'markOrdersAsViewed',
    );
    WriteBatch batch = FirebaseFirestore.instance.batch();
    for (var order in filterSaleManPhoneOrdersList) {
      DocumentReference orderRef =
          db.collection("PHONE_ORDERS").doc(order.phoneOrderId);
      batch.update(orderRef, {
        "VIEWED_BY":
            FieldValue.arrayUnion([userId]) // Add user ID to viewed list
      });
      session.trackUpdate('STOCKS', 'doc');
    }
    await batch.commit();
  }

  searchPhoneOrdersList(String item) {
    filterSaleManPhoneOrdersList = saleManPhoneOrdersList
        .where((element) =>
            element.buildingName.toLowerCase().contains(item.toLowerCase()) ||
            element.buildingNumber.toLowerCase().contains(item.toLowerCase()) ||
            element.customerName.toLowerCase().contains(item.toLowerCase()) ||
            element.customerPhone.toString().contains(item.toString()) ||
            element.roomNumber.toString().contains(item) ||
            element.floor.toString().contains(item) ||
            element.route.toLowerCase().contains(item.toLowerCase()))
        .toList();
    notifyListeners();
  }

  String selectedSalePaymentType = '';
  void setSelectedValue(String? value) {
    selectedSalePaymentType = value ?? '';
    notifyListeners();
  }

  // selectPetBottlesAndTissue(String productId) {
  //   int index = petBottlesWithTissueList
  //       .indexWhere((element) => element.productId == productId);
  //   petBottlesWithTissueList[index].isSelected = true;
  //   petBottlesWithTissueList[index].salesCount = 0;
  //   petBottlesWithTissueList[index].productSaleQuantity.text = '0';
  //   petBottlesWithTissueList[index].plans = 'One Time';
  //   notifyListeners();
  // }
  selectPetBottlesAndTissue(String productId, {String? customerTaxCategory}) {
    int index = petBottlesWithTissueList
        .indexWhere((element) => element.productId == productId);
    petBottlesWithTissueList[index].isSelected = true;
    petBottlesWithTissueList[index].salesCount = 0;
    petBottlesWithTissueList[index].productSaleQuantity.text = '0';
    petBottlesWithTissueList[index].plans = 'One Time';
    if (index != -1) {
      petBottlesWithTissueList[index].taxType =
      (customerTaxCategory == "INCLUDING") ? "INCLUDING" : "EXCLUDING";
    }
    notifyListeners();
  }

  unselectPetBottlesAndTissue(String productId) {
    int index = petBottlesWithTissueList
        .indexWhere((element) => element.productId == productId);
    petBottlesWithTissueList[index].isSelected = false;
    petBottlesWithTissueList[index].plans = '';
    petBottlesWithTissueList[index].salesCount = 0;
    notifyListeners();
  }

  List<ProductModel> petBottlesWithTissueList = [];
  fetchPetBottlesAndTissue() {
    print("ca;;ed");
    petBottlesWithTissueList.clear();
    petBottlesWithTissueList = salesExecutiveProvider.productsList
        .where((item) =>
            item.productCategory == "Pet Bottles" ||
            item.productName == "Tissue (5pcs)")
        .toList();

    for (var eee in petBottlesWithTissueList) {
      eee.priceController.text = eee.price.toString();
      eee.productSaleQuantity.text = eee.salesCount.toString();
    }
    petBottlesWithTissueList.sort((a, b) => extractVolumeInML(b.productName)
        .compareTo(extractVolumeInML(a.productName)));
    notifyListeners();
  }

  void initializeSelectedProductsFromCustomer(
      Map<String, dynamic> customerProducts,
      {bool clearFirst = true}) {
    ///wwwwwwwwwwwwwwwwwww
    // First clear existing selections if requested
    if (clearFirst) {
      for (var p in petBottlesWithTissueList) {
        p.isSelected = false;
        p.salesCount = 0;
        p.focCount = 0;
        p.focController.text = '0';
        p.plans = "";
      }
    }

    // Now populate from customerProducts
    customerProducts.forEach((key, value) {
      if (value is ProductsModel) {
        final cp = value;
        print(
            "🔴 productName: ${cp.productName}, price: ${cp.price}, originalPrice: ${cp.originalPrice}");
        for (var p in petBottlesWithTissueList) {
          if (p.productId == cp.productId) {
            print("🟢 petBottleList price: ${p.price}");
            log("value: is ProductsModel and productId matched: ${cp.productName}");
            log("value: is ProductsModel and productId matched: ${cp.price}");
            log("value: is ProductsModel and productId matched: ${cp.originalPrice}");
            p.isSelected = true;
            p.salesCount = 0;
            p.focCount = 0;
            p.focController.text =
                '0'; // Start at 0, display allocated separately
            // Robust price fetching:
            // 1. Try customer-specific price (from agreement).
            // 2. Fallback to originalPrice from agreement.
            // 3. Final fallback to master regional price (p.price).
            final double effectivePrice = (cp.price > 0)
                ? cp.price
                : (cp.originalPrice > 0 ? cp.originalPrice : p.price);
            p.price = effectivePrice;
            p.editedPrice =
                effectivePrice; // Synchronize editedPrice (reset baseline)
            p.priceController.text = effectivePrice.toString();
            p.productSaleQuantity.text = p.salesCount.toString();
            p.plans = cp.plans;
          }
        }
      }
    });

    notifyListeners();
  }

  // void setEditedPrice(String productId, double newPrice,
  //     {bool updateController = true}) {
  //   if (newPrice < 8 || newPrice > 10) {
  //     return; // Ignore out-of-range values
  //   }
  //   final index =
  //       petBottlesWithTissueList.indexWhere((p) => p.productId == productId);
  //   if (index == -1) return;
  //
  //   final oldProduct = petBottlesWithTissueList[index];
  //   final updatedProduct = oldProduct.copyWith(
  //     price: newPrice,
  //     editedPrice: newPrice,
  //   );
  //
  //   if (updateController) {
  //     updatedProduct.priceController.text = newPrice.toString();
  //   }
  //
  //   petBottlesWithTissueList[index] = updatedProduct;
  //   notifyListeners();
  // }

  void setEditedPriceWithoutValidation(String productId, double newPrice) {
    // print('setEditedPriceWithoutValidation called');
    // print('   ProductId: $productId');
    // print('   NewPrice: $newPrice');

    final index =
        petBottlesWithTissueList.indexWhere((p) => p.productId == productId);
    if (index == -1) {
      print('Product not found!');
      return;
    }

    // print('Original price (editedPrice): ${petBottlesWithTissueList[index].editedPrice}');
    // print('Old current price: ${petBottlesWithTissueList[index].price}');

    petBottlesWithTissueList[index].price = newPrice;

    // print('Updated current price to: ${petBottlesWithTissueList[index].price}');
    // print('Original price unchanged: ${petBottlesWithTissueList[index].editedPrice}');
    notifyListeners();
  }

  bool validateEditedPrice(String productId) {
    // print('\n validateEditedPrice called');
    // print('   ProductId: $productId');

    final product = petBottlesWithTissueList.firstWhere(
      (p) => p.productId == productId,
      orElse: () => throw Exception('Product not found'),
    );

    final originalPrice = product.editedPrice;
    final minAllowed = originalPrice * 0.8;
    final currentPrice = product.price;

    // print('Original Price (editedPrice): $originalPrice');
    // print('Current Typed Price (price): $currentPrice');
    // print('Min Allowed: $minAllowed');

    final isValid = currentPrice >= minAllowed;
    // print(isValid ? ' VALIDATION PASSED' : ' VALIDATION FAILED');

    return isValid;
  }

  void resetInvalidPrices() {
    print('Resetting invalid prices for ALL products...');

    for (var product in petBottlesWithTissueList) {
      final originalPrice = product.editedPrice;
      final minAllowed = originalPrice * 0.8;

      if (product.price < minAllowed) {
        print(
            'Resetting ${product.productName}: ${product.price} → $originalPrice');

        product.price = originalPrice;
        product.priceController.text = originalPrice.toString();
      }
    }

    notifyListeners();
    print('Reset complete\n');
  }

  void resetSingleProductPrice(String productId) {
    print('Resetting single product price...');

    final index =
        petBottlesWithTissueList.indexWhere((p) => p.productId == productId);
    if (index == -1) {
      print('Product not found!');
      return;
    }

    final product = petBottlesWithTissueList[index];
    final originalPrice = product.editedPrice;
    // print('   Product: ${product.productName}');
    // print('   Current Price: ${product.price}');
    // print('   Resetting to: $originalPrice');

    product.price = originalPrice;
    product.priceController.text = originalPrice.toString();

    notifyListeners();
    print('Price reset complete\n');
    product.price = originalPrice;
  }

  void saveEditedPrices() {
    for (var item in petBottlesWithTissueList) {
      item.price = item.editedPrice;
      // item.editedPrice = null;
    }
    notifyListeners();
  }

  int extractVolumeInML(String name) {
    final regex = RegExp(r'([\d.]+)\s*(ml|Ltr)', caseSensitive: false);
    final match = regex.firstMatch(name);
    if (match != null) {
      double value = double.parse(match.group(1)!);
      String unit = match.group(2)!.toLowerCase();
      return unit == 'ltr' ? (value * 1000).round() : value.round();
    }
    return 0; // If no match, put it at the beginning
  }

  List<ProductModel> getSelectedProductsItems() {
    return petBottlesWithTissueList
        .where((e) =>
            e.isSelected ||
            e.salesCount != 0 ||
            e.focCount != 0 ||
            e.removalDebounce?.isActive == true)
        .toList();
  }

  void initialFilterProductItem() {
    final filteredList = petBottlesWithTissueList
        .where((e) =>
            e.isSelected ||
            e.salesCount != 0 ||
            e.focCount != 0 ||
            e.removalDebounce?.isActive == true)
        .toList();

    for (var i in filteredList) {
      i.salesCount = 0;
      i.productSaleQuantity.text = "0";
    }
    salesDetailsGrandTotal = 0;
    petBottlesWithTissueList = filteredList;
    notifyListeners();
  }

  List<CouponDetailsModel> getSelectedCouponItems() {
    return couponsDataList.where((e) => e.isSelected).toList();
  }

  Future<bool> checkStockAvailability(BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkStockAvailability',
    );
    try {
      final selectedId = await PrefsHelper.getSelectedId();

      // Collect all required product IDs from cart and current selections
      final Set<String> requiredProductIds = {};

      final int dsrTotalSaleCount =
          (int.tryParse(focSelectedCountCT.text) ?? 0) +
              (int.tryParse(mFocSelectedCountCT.text) ?? 0) +
              dsrSaleCount;
      if (dsrTotalSaleCount > 0 &&
          fiveGallonProductId != null &&
          fiveGallonProductId!.isNotEmpty) {
        requiredProductIds.add(fiveGallonProductId!);
      }

      final selectedProducts = getSelectedProductsItems();
      for (var item in selectedProducts) {
        if ((item.salesCount + item.focCount) > 0 && item.productId.isNotEmpty) {
          requiredProductIds.add(item.productId);
        }
      }

      final extraAgreementItems = getSelectedExtraAgreementItems();
      for (var item in extraAgreementItems) {
        if (item.salesCount > 0 && item.productId.isNotEmpty) {
          requiredProductIds.add(item.productId);
        }
      }

      // If nothing is selected to sell, stock availability check is trivially satisfied
      if (requiredProductIds.isEmpty) {
        return true;
      }

      if (selectedId == null || selectedId.isEmpty) {
        log("No selectedId found");
        return true;
      }

      final stocksQuery = await FirebaseFirestore.instance
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: selectedId)
          .limit(1)
          .get();
      session.trackRead('STOCKS', 'query', stocksQuery.docs.length);

      if (stocksQuery.docs.isEmpty) {
        log("No stock document found for selectedId: $selectedId");
        return true;
      }

      final stockDoc = stocksQuery.docs.first;
      final productsCollectionRef = stockDoc.reference.collection('PRODUCTS');

      // Step 2: Fetch only the required product documents in parallel
      final productDocSnapshots = await Future.wait(
        requiredProductIds.map((pId) => productsCollectionRef.doc(pId).get()),
      );
      session.trackRead('PRODUCTS', 'query', productDocSnapshots.length);

      // Build stockMap for the checked products
      final Map<String, Map<String, dynamic>> stockMap = {};
      for (var doc in productDocSnapshots) {
        if (doc.exists && doc.data() != null) {
          final data = doc.data()!;
          final productId = data['PRODUCT_ID']?.toString() ?? doc.id;
          stockMap[productId] = {
            'STOCK': (data['STOCK'] ?? 0) is int
                ? (data['STOCK'] ?? 0)
                : int.tryParse(data['STOCK'].toString()) ?? 0,
            'productName': data['PRODUCT_NAME'] ?? productId,
          };
        }
      }

      // List to collect insufficient stock products
      final List<Map<String, dynamic>> insufficientProducts = [];

      // ── Check 1: dsrSaleCount vs fiveGallonProductId ──────────────────────
      if (dsrTotalSaleCount > 0 &&
          fiveGallonProductId != null &&
          fiveGallonProductId!.isNotEmpty) {
        final fiveGallonStock = stockMap[fiveGallonProductId!];
        if (fiveGallonStock != null) {
          final int availableStock = fiveGallonStock['STOCK'];
          if (dsrTotalSaleCount > availableStock) {
            insufficientProducts.add({
              'productName': fiveGallonStock['productName'],
              'stock': availableStock,
            });
          }
        } else {
          log("fiveGallonProductId $fiveGallonProductId not found in stock map");
        }
      }

      // ── Check 2: getSelectedProductsItems → item.salesCount vs STOCK ──────
      for (var item in selectedProducts) {
        final int selectedProductCount = item.salesCount + item.focCount;
        if (selectedProductCount > 0) {
          final productStock = stockMap[item.productId];
          if (productStock != null) {
            final int availableStock = productStock['STOCK'];
            if (selectedProductCount > availableStock) {
              insufficientProducts.add({
                'productName': item.productName,
                'stock': availableStock,
              });
            }
          } else {
            log("Product ${item.productId} not found in stock map");
          }
        }
      }

      // ── Check 3: extraAgreementAccessoriesList → item.salesCount vs STOCK ─
      for (var item in extraAgreementItems) {
        if (item.salesCount > 0) {
          final productStock = stockMap[item.productId];
          if (productStock != null) {
            final int availableStock = productStock['STOCK'];
            if (item.salesCount > availableStock) {
              insufficientProducts.add({
                'productName': item.productName,
                'stock': availableStock,
              });
            }
          } else {
            log("Extra agreement product ${item.productId} not found in stock map");
          }
        }
      }

      // ── Show popup if any insufficient ────────────────────────────────────
      if (insufficientProducts.isNotEmpty) {
        await _showInsufficientStockDialog(context, insufficientProducts);
        return false;
      }

      return true;
    } catch (e, stack) {
      log("Error checking stock availability: $e\n$stack");
      return true;
    } finally {
      session.end();
    }
  }

  Future<void> _showInsufficientStockDialog(
    BuildContext context,
    List<Map<String, dynamic>> insufficientProducts,
  ) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 26),
            SizedBox(width: 8),
            Text(
              'Insufficient Stock',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'The following products do not have enough stock:',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const SizedBox(height: 12),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: insufficientProducts.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, index) {
                  final product = insufficientProducts[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product['productName'] ?? 'Unknown Product',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red.shade200),
                          ),
                          child: Text(
                            'Stock: ${product['stock']}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.red.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              'OK',
              style: TextStyle(fontWeight: FontWeight.bold, color: cl000000),
            ),
          ),
        ],
      ),
    );
  }

  bool isLoadingSale = false;
  loadingSales(bool value) {
    isLoadingSale = value;
    notifyListeners();
  }

  double salesDetailsGrandTotal = 0;
  String? errorText1;
  String? errorText2;
  String? errorText3;
  bool checkGrandAmountEqual = false;
  int numberOfCoupons = 0;
  double couponAmountTotal = 0;

  // void checkGrandTotalAmount(BuildContext context, String field,
  //     CustomerDetailsModel customerData, String fromWhere,double leafAmount) {
  //
  //   int couponSelectedCount = 0;
  //   int returnCountt = 0;
  //
  //   final double cashAmount =
  //       double.tryParse(paymentControllers["Cash"]?.text ?? '') ?? 0.0;
  //   final double cardAmount =
  //       double.tryParse(paymentControllers["Card"]?.text ?? '') ?? 0.0;
  //   final int couponCount =
  //       int.tryParse(paymentControllers["Coupon"]?.text ?? '') ?? 0;
  //
  //   if(couponCount>0){
  //      couponSelectedCount = int.tryParse(paymentControllers['Coupon']?.text ?? '') ?? 0;
  //      returnCountt = int.tryParse(returnDsrCt.text) ?? 0;
  //   }
  //
  //   numberOfCoupons = couponCount;
  //   // final double couponAmount = couponCount * customerData.customerPrice;
  //   final double couponAmount = couponCount * leafAmount;
  //   couponAmountTotal=couponAmount;
  //   final double totalEntered = cashAmount + cardAmount + couponAmount;
  //
  //   print("Coupon Amount $couponAmount ");
  //   // Call method to update salesDetailsGrandTotal
  //   salesDetailsGrandTotalSum(customerData);
  //
  //
  //   // Reset all errors
  //   errorText1 = null;
  //   errorText2 = null;
  //   errorText3 = null;
  //   checkGrandAmountEqual = false;
  //   if (fromWhere == "PHONE_ORDER") {
  //     double grandTotal = salesDetailsGrandTotal -
  //         (returnAgreementGrandTotal + bankTransferAmount);
  //     if (couponCount > dsrSaleCount) {
  //       errorText3 = "Coupon count cannot exceed $dsrSaleCount";
  //       paymentControllers["Coupon"]?.clear();
  //       checkGrandAmountEqual = true;
  //     } else if (totalEntered != grandTotal) {
  //       if (field == "Cash") {
  //         errorText1 = "Amount must equal Total";
  //       } else if (field == "Card") {
  //         errorText2 = "Amount must equal Total";
  //       } else if (field == "Coupon") {
  //         errorText3 = "Amount must equal Total";
  //       }
  //       checkGrandAmountEqual = true;
  //     }
  //     if (totalEntered.toStringAsFixed(2) == grandTotal.toStringAsFixed(2)) {
  //       errorText1 = null;
  //       errorText2 = null;
  //       errorText3 = null;
  //       checkGrandAmountEqual = false;
  //     } else {
  //       checkGrandAmountEqual = true;
  //     }
  //   } else {
  //     // double grandTotal = salesDetailsGrandTotal-returnAgreementGrandTotal;
  //     double grandTotal = salesDetailsGrandTotal;
  //     if (couponCount > dsrSaleCount) {
  //       errorText3 = "Coupon count cannot exceed $dsrSaleCount";
  //       paymentControllers["Coupon"]?.clear();
  //       checkGrandAmountEqual = true;
  //       salesDetailsGrandTotal=0;
  //     } else if ((totalEntered != grandTotal )&& (couponSelectedCount!=returnCountt)) {
  //       if (field == "Cash") {
  //         errorText1 = "Amount must equal Total";
  //       } else if (field == "Card") {
  //         errorText2 = "Amount must equal Total";
  //       } else if (field == "Coupon") {
  //         print("couponAmount $couponAmount");
  //         if (couponAmount != grandTotal) {
  //           errorText3 = "Amount must equal Total";
  //         }
  //       }
  //       checkGrandAmountEqual = true;
  //     }
  //     if (totalEntered.toStringAsFixed(2) == grandTotal.toStringAsFixed(2)) {
  //       print(" jcnsjncisniusvvnij ");
  //       errorText1 = null;
  //       errorText2 = null;
  //       errorText3 = null;
  //       checkGrandAmountEqual = false;
  //     } else {
  //       checkGrandAmountEqual = true;
  //     }
  //   }
  //
  //   notifyListeners();
  // }

  void checkGrandTotalAmount(
    BuildContext context,
    String field,
    CustomerDetailsModel customerData,
    String fromWhere,
  ) {
    log("6.1.1: checkGrandTotalAmount called with field='$field', fromWhere='$fromWhere'");
    // ------------- PAYMENT VALUES ----------------
    log("6.1.2: Starting PAYMENT VALUES extraction");
    double cashAmount = selectedPaymentTypes.length == 1 &&
            selectedPaymentTypes.contains("Cash")
        ? salesDetailsGrandTotal
        : double.tryParse(paymentControllers["Cash"]?.text ?? "0") ?? 0.0;
    log("6.1.3: cashAmount = $cashAmount");
    double cardAmount = selectedPaymentTypes.length == 1 &&
            selectedPaymentTypes.contains("Card")
        ? salesDetailsGrandTotal
        : double.tryParse(paymentControllers["Card"]?.text ?? "0") ?? 0.0;
    log("6.1.4: cardAmount = $cardAmount");
    double bankAmountNew = selectedPaymentTypes.length == 1 &&
            selectedPaymentTypes.contains("Online")
        ? salesDetailsGrandTotal
        : double.tryParse(paymentControllers["Online"]?.text ?? "0") ?? 0.0;
    bankTransferAmountNew = bankAmountNew;
    // ------------- MULTI-COUPON COUNT ------------
    log("6.1.5: Starting MULTI-COUPON COUNT calculation");
    int totalCouponUnits = selectedCoupons.fold(
      0,
      (sum, c) => sum + c.redeemedCount,
    );
    log("6.1.6: totalCouponUnits = $totalCouponUnits");

    double couponDiscount = totalCouponUnits * customerData.customerPrice;
    log("6.1.7: couponDiscount = $couponDiscount (units × price)");

    // ------------- TOTAL ENTERED ------------------
    log("6.1.8: Starting TOTAL ENTERED calculation");
    // double totalEntered = cashAmount + cardAmount + couponDiscount;
    double totalEntered =
        cashAmount + cardAmount + couponDiscount + bankAmountNew;
    log("6.1.9: totalEntered = $totalEntered (cash + card + coupon)");

    // ------------- CALCULATE GRAND TOTAL ----------
    log("6.1.10: Calling salesDetailsGrandTotalSum()");
    salesDetailsGrandTotalSum(customerData);
    log("6.1.11: salesDetailsGrandTotalSum completed, salesDetailsGrandTotal = $salesDetailsGrandTotal");

    double grandTotal = salesDetailsGrandTotal + couponDiscount;
    log("6.1.12: grandTotal = $grandTotal (salesDetailsGrandTotal + couponDiscount)");

    // ------------- RESET ERRORS -------------------
    log("6.1.13: Starting ERROR RESET");
    errorText1 = null;
    log("6.1.14: errorText1 reset to null");
    errorText2 = null;
    log("6.1.15: errorText2 reset to null");
    errorText3 = null;
    log("6.1.16: errorText3 reset to null");
    checkGrandAmountEqual = false;
    log("6.1.17: checkGrandAmountEqual set to false");

    // ------------- VALIDATIONS --------------------
    log("6.1.18: Starting VALIDATIONS");

    // ❗ RULE 1: COUPON UNITS SHOULD NOT EXCEED DSR SALE
    log("6.1.19: RULE 1 - Checking if totalCouponUnits ($totalCouponUnits) > dsrSaleCount ($dsrSaleCount)");
    if (totalCouponUnits > dsrSaleCount) {
      log("6.1.20: RULE 1 FAILED - Coupon units exceed DSR sale count");
      errorText3 = "Coupon count cannot exceed $dsrSaleCount";
      log("6.1.21: errorText3 set to: $errorText3");
      checkGrandAmountEqual = true;
      log("6.1.22: checkGrandAmountEqual set to true");
      notifyListeners();
      log("6.1.23: notifyListeners called, returning early");
      return;
    }
    log("6.1.24: RULE 1 PASSED - Coupon units within limit");

    // ❗ RULE 2: ENTERED amounts MUST match calculated total
    log("6.1.25: RULE 2 - Checking if totalEntered (${totalEntered.toStringAsFixed(2)}) == grandTotal (${grandTotal.toStringAsFixed(2)})");
    if (totalEntered.toStringAsFixed(2) != grandTotal.toStringAsFixed(2)) {
      log("6.1.26: RULE 2 FAILED - Amounts do not match");
      if (field == "Cash") {
        errorText1 = "Amount must equal Total";
        log("6.1.27: field is Cash, errorText1 set");
      } else if (field == "Card") {
        errorText2 = "Amount must equal Total";
        log("6.1.28: field is Card, errorText2 set");
      } else {
        errorText3 = "Amount must equal Total";
        log("6.1.29: field is Coupon, errorText3 set");
      }

      checkGrandAmountEqual = true;
      log("6.1.30: checkGrandAmountEqual set to true");
    }
    log("6.1.31: RULE 2 check completed");

    log("6.1.32: Calling notifyListeners()");
    notifyListeners();
    log("6.1.33: checkGrandTotalAmount completed");
  }

  // Helper method to re-validate payments after total changes (without recalculating total)
  void revalidatePaymentAmounts(BuildContext context,
      CustomerDetailsModel customerData, String fromWhere) {
    // Only re-validate if payment types are already selected
    if (selectedPaymentTypes.isEmpty &&
        customerData.approvedCreditCustomer != "YES") {
      checkGrandAmountEqual = false;
      notifyListeners();
      return;
    }

    // Get leafAmount from couponLeafPriceController or calculate from selected coupon
    double leafAmount = 0.0;
    if (selectedPaymentTypes.contains("Coupon") &&
        couponIDController.text.isNotEmpty) {
      int index =
          couponPurchaseList.indexWhere((e) => e.id == couponIDController.text);
      if (index != -1) {
        final coupon = couponPurchaseList[index];
        if (coupon.leafCount > 0) {
          leafAmount = coupon.price / coupon.leafCount;
        } else if (couponLeafPriceController.text.isNotEmpty) {
          leafAmount = double.tryParse(couponLeafPriceController.text) ?? 0.0;
        }
      } else if (couponLeafPriceController.text.isNotEmpty) {
        leafAmount = double.tryParse(couponLeafPriceController.text) ?? 0.0;
      }
    }

    // Determine which field was last used for validation, default to first selected payment type
    String field =
        selectedPaymentTypes.isNotEmpty ? selectedPaymentTypes.first : "Cash";
    checkGrandTotalAmount(context, field, customerData, fromWhere);
  }

  // Clear payment selections (checkboxes and amounts) when products/coupon books change
  void clearPaymentSelections() {
    selectedCoupons.clear();
    selectedPaymentTypes.clear();
    paymentControllers['Cash']?.clear();
    paymentControllers['Card']?.clear();
    paymentControllers['Coupon']?.clear();
    couponNameController.clear();
    couponIDController.clear();
    selectedCoupons.clear();
    couponLeafPriceController.clear();
    bankTransferTypeNew = null;
    bankTransferAmountNew = 0.0;
    cardTypeNew = null;
    errorText1 = null;
    errorText2 = null;
    errorText3 = null;
    checkGrandAmountEqual = false;
    notifyListeners();
  }

  clearSaleDetailsControllers(CustomerDetailsModel? customerData) {
    log("Reach Line No 5.1.1: clearSaleDetailsControllers called");
    selectedCoupons.clear();
    log("Reach Line No 5.1.2: selectedCoupons cleared");
    _isProcessing = false;
    log("Reach Line No 5.1.3: _isProcessing set to false");
    phoneOrderPaymentStatus = '';
    log("Reach Line No 5.1.4: phoneOrderPaymentStatus cleared");
    bankTransferAmount = 0;
    transactionType = '';
    log("Reach Line No 5.1.5: bankTransferAmount set to 0");
    returnDsrCt.text = "0";
    log("Reach Line No 5.1.6: returnDsrCt cleared");
    focSelectedCountCT.text = "0";
    log("Reach Line No 5.1.7: focSelectedCountCT cleared $customerData");
    updateReturnDsrAndFocController(customerData);
    log("Reach Line No 5.1.8: updateReturnDsrAndFocController called");
    selectedPaymentTypes = [];
    log("Reach Line No 5.1.9: selectedPaymentTypes cleared");
    selectedSaleAgreements = [];
    log("Reach Line No 5.1.10: selectedSaleAgreements cleared");
    selectedSalePaymentType = '';
    log("Reach Line No 5.1.11: selectedSalePaymentType cleared");
    isCancelAgreement = "";
    log("Reach Line No 5.1.12: isCancelAgreement cleared");
    errorText1 = null;
    log("Reach Line No 5.1.13: errorText1 set to null");
    errorText2 = null;
    log("Reach Line No 5.1.14: errorText2 set to null");
    errorText3 = null;
    log("Reach Line No 5.1.15: errorText3 set to null");
    salesDetailsGrandTotal = 0;
    log("Reach Line No 5.1.16: salesDetailsGrandTotal reset");
    extraAgreementGrandTotal = 0;
    log("Reach Line No 5.1.17: extraAgreementGrandTotal reset");
    returnAgreementGrandTotal = 0;
    log("Reach Line No 5.1.18: returnAgreementGrandTotal reset");
    lostAgreementGrandTotal = 0;
    log("Reach Line No 5.1.19: lostAgreementGrandTotal reset");
    cancelAgreementGrandTotal = 0;
    log("Reach Line No 5.1.20: cancelAgreementGrandTotal reset");
    cancelAgreementTotalAmount = 0;
    log("Reach Line No 5.1.21: cancelAgreementTotalAmount reset");
    cancelAgreementLostGrandTotal = 0;
    log("Reach Line No 5.1.22: cancelAgreementLostGrandTotal reset");
    cancelAgreementDepositReturnAmount = 0;
    log("Reach Line No 5.1.23: cancelAgreementDepositReturnAmount reset");
    extraFiveGallonDepositQty = 0;
    log("Reach Line No 5.1.24: extraFiveGallonDepositQty reset");
    extraFiveGallonFacilityQty = 0;
    log("Reach Line No 5.1.25: extraFiveGallonFacilityQty reset");
    fiveGallonReturnQuantity = 0;
    log("Reach Line No 5.1.26: fiveGallonReturnQuantity reset");
    lostDepositQuantity = 0;
    log("Reach Line No 5.1.27: lostDepositQuantity reset");
    dsrSaleCount = 0;
    log("Reach Line No 5.1.28: dsrSaleCount reset");
    soldFocBottles = 0;
    log("Reach Line No 5.1.29: soldFocBottles reset");
    soldMfocBottles = 0;
    log("Reach Line No 5.1.30: soldMfocBottles reset");
    numberOfCoupons = 0;
    log("Reach Line No 5.1.31: numberOfCoupons reset");
    focSelectedCountCT.text = "0";
    log("Reach Line No 5.1.32: focSelectedCountCT reset");
    mFocSelectedCountCT.text = "0";
    log("Reach Line No 5.1.33: mFocSelectedCountCT reset");
    dsrReturnCount = 0;
    log("Reach Line No 5.1.34: dsrReturnCount reset");
    couponViewMore = false;
    log("Reach Line No 5.1.35: couponViewMore set to false");
    isAgreementGenerated = false;
    log("Reach Line No 5.1.36: isAgreementGenerated set to false");
    checkGrandAmountEqual = false;
    log("Reach Line No 5.1.37: checkGrandAmountEqual set to false");
    for (var element in petBottlesWithTissueList) {
      log("Reach Line No 5.1.38: Clearing petBottlesWithTissueList item");
      element.isSelected = false;
      element.salesCount = 0;
    }
    log("Reach Line No 5.1.39: petBottlesWithTissueList loop completed");
    for (var element in couponsDataList) {
      log("Reach Line No 5.1.40: Clearing couponsDataList item");
      element.isSelected = false;
    }
    log("Reach Line No 5.1.41: couponsDataList loop completed");
    notifyListeners();
    log("Reach Line No 5.1.42: notifyListeners called");
  }

  clearProducts() {
    for (var element in petBottlesWithTissueList) {
      element.isSelected = false;
      element.salesCount = 0;
    }
    notifyListeners();
  }

  notifySalesShowCount(CustomerDetailsModel customerData) {
    showDSRSaleCount = customerData.dsrBottles;
    notifyListeners();
  }

  TextEditingController returnDsrCt = TextEditingController();
  TextEditingController focSelectedCountCT = TextEditingController();
  TextEditingController mFocSelectedCountCT = TextEditingController();
  TextEditingController returnDsrAndFocCt =
      TextEditingController(); // Persistent controller for return field

  double salesGrandTotal = 0.0;
  double totalSalesAmount = 0.0;
  double totalSalesOnly = 0.0;
  double vatValue = 0.0;
  double depositTotal = 0.0;
  double taxableTotal = 0.0;
  double positiveOnlyGrandTotal = 0.0;
  double petBottleTotalAmount = 0.0;
//   void salesDetailsGrandTotalSum(CustomerDetailsModel customerData) {
//     log("5.1.1: salesDetailsGrandTotalSum called");
//     // RESET ALL VALUES
//     salesDetailsGrandTotal = 0;
//     log("5.1.2: salesDetailsGrandTotal reset to 0");
//     salesGrandTotal = 0.0;
//     log("5.1.3: salesGrandTotal reset to 0.0");
//     totalSalesAmount = 0.0;
//     log("5.1.4: totalSalesAmount reset to 0.0");
//     totalSalesOnly = 0.0;
//     log("5.1.5: totalSalesOnly reset to 0.0");
//     vatValue = 0.0;
//     log("5.1.6: vatValue reset to 0.0");
//     depositTotal = 0.0;
//     log("5.1.7: depositTotal reset to 0.0");
//     taxableTotal = 0.0;
//     log("5.1.8: taxableTotal reset to 0.0");
//     positiveOnlyGrandTotal = 0.0;
//     petBottleTotalAmount = 0.0;
//     log("5.1.9: positiveOnlyGrandTotal reset to 0.0");
//
//     bool isExcludingTax = (customerData.customerTaxCategory == "EXCLUDING" ||
//         (customerData.customerTaxCategory?.isEmpty ?? true));
//     log("5.1.10: isExcludingTax = $isExcludingTax");
//
//     // ---------------------------------------------
//     // 🧮 MULTI-COUPON SYSTEM
//     // ---------------------------------------------
//     log("5.1.11: Starting MULTI-COUPON SYSTEM");
//     int totalCouponUnits = selectedCoupons.fold(
//       0,
//       (sum, item) => sum + item.redeemedCount,
//     );
//     log("5.1.12: totalCouponUnits = $totalCouponUnits");
//
//     double couponDiscount = totalCouponUnits * customerData.customerPrice;
//     log("5.1.13: couponDiscount = $couponDiscount");
//
//     // 💡 couponAmount used only for UI summaries (not discount)
//     double couponAmountForSummary = selectedCoupons.fold(
//       0.0,
//       (sum, c) => sum + (c.leafPrice * c.redeemedCount),
//     );
//     log("5.1.14: couponAmountForSummary = $couponAmountForSummary");
//
//     // ---------------------------------------------
//     // 🧮 STEP 1 — NORMAL PRODUCT TOTALS
//     // ---------------------------------------------
//     log("5.1.15: Starting STEP 1 - NORMAL PRODUCT TOTALS");
//     double productTotal = petBottlesWithTissueList
//         .where((e) => e.isSelected)
//         .fold(0.0,
//             (total, product) => total + (product.price * product.salesCount));
//     petBottleTotalAmount = isExcludingTax ? productTotal * 1.05 : productTotal;
//     log("5.1.16: productTotal = $productTotal");
//
//     double couponProductsTotal = 0.0;
//     for (var coupon in couponsDataList.where((e) => e.isSelected)) {
//       print(
//           "DEBUG GRAND TOTAL: Selected Coupon: ${coupon.couponName}, Price: ${coupon.couponPrice}, Quantity: ${coupon.selectedQuantity}");
//       couponProductsTotal += (coupon.couponPrice * coupon.selectedQuantity);
//     }
//     log("5.1.17: couponProductsTotal = $couponProductsTotal");
//
//     // ---------------------------------------------
//     // 🧾 STEP 2 — BASE TOTAL (NO VAT)
//     // ---------------------------------------------
//     log("5.1.18: Starting STEP 2 - BASE TOTAL (NO VAT)");
//     double baseTotal = (customerData.customerPrice * dsrSaleCount) +
//         productTotal +
//         couponProductsTotal +
//         extraAgreementGrandTotal -
//         returnAgreementGrandTotal -
//         couponDiscount;
//     log("5.1.19: baseTotal = $baseTotal");
//
//     // ---------------------------------------------
//     // 🧱 STEP 3 — DEPOSITS (EXTRA, RETURN, LOST)
//     // ---------------------------------------------
//     log("5.1.20: Starting STEP 3 - DEPOSITS");
//
//     // EXTRA AGREEMENT DEPOSITS
//     log("5.1.21: Calculating EXTRA AGREEMENT DEPOSITS");
//     double extraDeposit = extraFiveGallonTotalPrice;
//     log("5.1.22: extraDeposit = $extraDeposit");
//
//     double extraItemsDeposit = getSelectedExtraAgreementItems()
//         .where((item) => item.plans == "Deposit")
//         .fold(0.0, (sum, item) => sum + (item.price * item.salesCount));
//     log("5.1.23: extraItemsDeposit = $extraItemsDeposit");
//
//     // RETURN AGREEMENT DEPOSITS (NEGATIVE)
//     log("5.1.24: Calculating RETURN AGREEMENT DEPOSITS (NEGATIVE)");
//     double returnDeposit = -returnFiveGallonTotalPrice;
//     log("5.1.25: returnDeposit = $returnDeposit");
//
//     double returnItemsDeposit = getSelectedReturnAgreementItems()
//         .where((item) => item.plans == "Deposit")
//         .fold(0.0, (sum, item) => sum - (item.price * item.salesCount));
//     log("5.1.26: returnItemsDeposit = $returnItemsDeposit");
//
//     // LOST AGREEMENT — DEPOSIT
//     log("5.1.27: Calculating LOST AGREEMENT - DEPOSIT");
//     // double lostDeposit =
//     //     fiveGallonLostDeposit * customerData.fiveGallonBottle.depositPrice;
//     //
//     // double lostItemsDeposit = getSelectedLostAgreementItems()
//     //     .where((item) => item.plans == "Deposit")
//     //     .fold(0.0, (sum, item) => sum + (item.price * item.salesCount));
//     double lostDeposit = 0;
//     log("5.1.28: lostDeposit = $lostDeposit");
//
//     double lostItemsDeposit = 0;
//     log("5.1.29: lostItemsDeposit = $lostItemsDeposit");
//
//     // LOST AGREEMENT — FACILITY (Taxable)
//     log("5.1.30: Calculating LOST AGREEMENT - FACILITY (Taxable)");
//     double lostFacility = (fiveGallonLostFacility + lostFocQuantity) *
//         customerData.fiveGallonBottle.depositPrice;
//     log("5.1.31: lostFacility = $lostFacility");
//
//     double lostItemsFacility = getSelectedLostAgreementItems()
//         .where((item) => item.plans == "Facility")
//         .fold(0.0, (sum, item) => sum + (item.price * item.salesCount));
//     log("5.1.32: lostItemsFacility = $lostItemsFacility");
//
//     double lostAgreementTotalFacility = lostFacility + lostItemsFacility;
//     log("5.1.33: lostAgreementTotalFacility = $lostAgreementTotalFacility");
//
//     // SUM OF ALL DEPOSITS
//     log("5.1.34: Calculating SUM OF ALL DEPOSITS");
//     double totalDepositAmount = extraDeposit +
//         extraItemsDeposit +
//         returnDeposit +
//         returnItemsDeposit +
//         lostDeposit +
//         lostItemsDeposit;
//     log("5.1.35: totalDepositAmount = $totalDepositAmount");
//
//     // FOR CALCULATING VAT
//     log("5.1.36: Calculating VAT components");
//     double extraDepositAmount = extraDeposit + extraItemsDeposit;
//     log("5.1.37: extraDepositAmount = $extraDepositAmount");
//     double returnDepositAmount = returnDeposit + returnItemsDeposit;
//     log("5.1.38: returnDepositAmount = $returnDepositAmount");
//
//     // ----------------------------------------
//     // 🧮 STEP 4 — TAXABLE AMOUNT
//     // ----------------------------------------
//     log("5.1.39: Starting STEP 4 - TAXABLE AMOUNT");
//
//     double taxableAmount = baseTotal - extraDepositAmount - returnDepositAmount;
//     log("5.1.40: taxableAmount = $taxableAmount");
//
//     if (taxableAmount < 0) {
//       log("5.1.41: taxableAmount was negative, clamping to 0");
//       taxableAmount = 0;
//     }
//     log("5.1.42: Final taxableAmount = $taxableAmount");
//
//     // ----------------------------------------
//     // ⚖️ STEP 5 — VAT CALCULATION
//     // ----------------------------------------
//     log("5.1.43: Starting STEP 5 - VAT CALCULATION");
//
//     double vatAmount = 0.0;
//     double totalAfterVat = 0.0;
//
//     if (isExcludingTax && taxableAmount > 0) {
//       log("5.1.44: Applying EXCLUDING tax calculation");
//       vatAmount = taxableAmount * 0.05;
//       log("5.1.45: vatAmount = $vatAmount");
//       totalAfterVat = baseTotal +
//           vatAmount +
//           lostAgreementTotalFacility +
//           lostDeposit +
//           lostItemsDeposit;
//       log("5.1.46: totalAfterVat (EXCLUDING) = $totalAfterVat");
//     } else {
//       log("5.1.47: Applying INCLUDING tax calculation");
//       // INCLUDING tax or zero taxable
//       totalAfterVat = baseTotal +
//           lostAgreementTotalFacility +
//           lostDeposit +
//           lostItemsDeposit;
//       log("5.1.48: totalAfterVat (INCLUDING) = $totalAfterVat");
//     }
//
//     // ----------------------------------------
//     // 🧾 STEP 6 — MAIN OUTPUT VALUES
//     // ----------------------------------------
//
//     salesDetailsGrandTotal = totalAfterVat;
//
//     salesGrandTotal = (customerData.customerPrice * dsrSaleCount) +
//         productTotal +
//         couponProductsTotal +
//         extraAgreementGrandTotal +
//         lostAgreementGrandTotal;
//
//     totalSalesAmount = (customerData.customerPrice * dsrSaleCount) +
//         productTotal +
//         couponProductsTotal +
//         extraAgreementGrandTotal;
//
//     // ----------------------------------------
// // ✅ STEP 6b — POSITIVE-ONLY GRAND TOTAL
// // ----------------------------------------
//
//     // ---------------------------------------------
// // FIX — Correct Water + Coupon Amounts
// // ---------------------------------------------
//
//     int couponBottleCount = selectedCoupons.fold(
//       0,
//       (sum, c) => sum + c.redeemedCount,
//     );
//
//     int normalBottleCount = dsrSaleCount - couponBottleCount;
//     if (normalBottleCount < 0) normalBottleCount = 0;
//
//     double waterPositiveTotal =
//         (normalBottleCount * customerData.customerPrice) +
//             selectedCoupons.fold(
//               0.0,
//               (sum, c) => sum + (c.leafPrice * c.redeemedCount),
//             );
//
//     List<double> allComponents = [
//       waterPositiveTotal, // ★ FIXED HERE
//       productTotal,
//       couponProductsTotal,
//       extraAgreementGrandTotal,
//       -returnAgreementGrandTotal,
//       -couponDiscount,
//       if (isExcludingTax) vatAmount,
//       // lostAgreementTotalFacility,
//       lostDeposit,
//       lostItemsDeposit,
//     ];
//
//     print("----- ALL COMPONENTS START -----");
//
//     print(
//         "Customer Price × DSR Sale Count: ${customerData.customerPrice} × $dsrSaleCount = ${customerData.customerPrice * dsrSaleCount}");
//     print("Product Total: $productTotal");
//     print("Coupon Products Total: $couponProductsTotal");
//     print("Extra Agreement Grand Total: $extraAgreementGrandTotal");
//     print(
//         "Return Agreement Grand Total (Negative): -$returnAgreementGrandTotal");
//     print("Coupon Discount (Negative): -$couponDiscount");
//
//     if (isExcludingTax) {
//       print("VAT Amount: $vatAmount");
//     }
//
//     print("Lost Agreement Facility Total: $lostAgreementTotalFacility");
//     print("Lost Deposit: $lostDeposit");
//     print("Lost Items Deposit: $lostItemsDeposit");
//
//     print("----- ALL COMPONENTS END -----");
//
//     positiveOnlyGrandTotal = allComponents
//         .where((value) => value > 0)
//         .fold(0.0, (sum, value) => sum + value);
//
//     print('$positiveOnlyGrandTotal Positive Grand Totall...$baseTotal');
//
//     // ----------------------------------------
//     // 🔄 STEP 7 — totalSalesOnly (For summary)
//     // ----------------------------------------
//
//     double baseSalesOnly = (customerData.customerPrice * dsrSaleCount) +
//         productTotal +
//         couponProductsTotal +
//         extraAgreementGrandTotal;
//
//     double taxableSalesOnly = baseSalesOnly - extraDepositAmount;
//
//     double taxableAfterCoupon = taxableSalesOnly - couponDiscount;
//
//     double salesOnlyVat = 0.0;
//
//     if (isExcludingTax && taxableAfterCoupon > 0) {
//       salesOnlyVat = taxableAfterCoupon * 0.05;
//     }
//
//     totalSalesOnly = baseSalesOnly + salesOnlyVat;
//
//     // ----------------------------------------
//     // SAVE FOR UI
//     // ----------------------------------------
//
//     vatValue = vatAmount;
//     depositTotal = totalDepositAmount;
//     taxableTotal = taxableAmount;
//
//
//     notifyListeners();
//   }
  double extraVatForExcludingOverride = 0.0;
  void salesDetailsGrandTotalSum(CustomerDetailsModel customerData) {
    log("5.1.1: salesDetailsGrandTotalSum called");
    // RESET ALL VALUES
    salesDetailsGrandTotal = 0;
    log("5.1.2: salesDetailsGrandTotal reset to 0");
    salesGrandTotal = 0.0;
    log("5.1.3: salesGrandTotal reset to 0.0");
    totalSalesAmount = 0.0;
    log("5.1.4: totalSalesAmount reset to 0.0");
    totalSalesOnly = 0.0;
    log("5.1.5: totalSalesOnly reset to 0.0");
    vatValue = 0.0;
    log("5.1.6: vatValue reset to 0.0");
    depositTotal = 0.0;
    log("5.1.7: depositTotal reset to 0.0");
    taxableTotal = 0.0;
    log("5.1.8: taxableTotal reset to 0.0");
    positiveOnlyGrandTotal = 0.0;
    petBottleTotalAmount = 0.0;
    log("5.1.9: positiveOnlyGrandTotal reset to 0.0");

    bool isExcludingTax = (customerData.customerTaxCategory == "EXCLUDING" ||
        (customerData.customerTaxCategory?.isEmpty ?? true));
    log("5.1.10: isExcludingTax = $isExcludingTax");

    // ---------------------------------------------
    // 🧮 MULTI-COUPON SYSTEM
    // ---------------------------------------------
    log("5.1.11: Starting MULTI-COUPON SYSTEM");
    int totalCouponUnits = selectedCoupons.fold(
      0,
          (sum, item) => sum + item.redeemedCount,
    );
    log("5.1.12: totalCouponUnits = $totalCouponUnits");

    double couponDiscount = totalCouponUnits * customerData.customerPrice;
    log("5.1.13: couponDiscount = $couponDiscount");

    double couponAmountForSummary = selectedCoupons.fold(
      0.0,
          (sum, c) => sum + (c.leafPrice * c.redeemedCount),
    );
    log("5.1.14: couponAmountForSummary = $couponAmountForSummary");

    // ---------------------------------------------
    // 🧮 STEP 1 — NORMAL PRODUCT TOTALS
    // ---------------------------------------------
    log("5.1.15: Starting STEP 1 - NORMAL PRODUCT TOTALS");
    double productTotal = petBottlesWithTissueList
        .where((e) => e.isSelected)
        .fold(0.0,
            (total, product) => total + (product.price * product.salesCount));
    // petBottleTotalAmount = isExcludingTax ? productTotal * 1.05 : productTotal;
    log("5.1.16: productTotal = $productTotal");
    double productIncludingAmount = petBottlesWithTissueList
        .where((e) => e.isSelected && e.taxType == "INCLUDING")
        .fold(0.0, (t, p) => t + (p.price * p.salesCount));
    double productExcludingAmount = petBottlesWithTissueList
        .where((e) => e.isSelected && e.taxType == "EXCLUDING")
        .fold(0.0, (t, p) => t + (p.price * p.salesCount));
    petBottleTotalAmount = isExcludingTax
        ? productTotal * 1.05
        : productTotal + (productExcludingAmount * 0.05);
    double couponProductsTotal = 0.0;
    for (var coupon in couponsDataList.where((e) => e.isSelected)) {
      print(
          "DEBUG GRAND TOTAL: Selected Coupon: ${coupon.couponName}, Price: ${coupon.couponPrice}, Quantity: ${coupon.selectedQuantity}");
      couponProductsTotal += (coupon.couponPrice * coupon.selectedQuantity);
    }
    log("5.1.17: couponProductsTotal = $couponProductsTotal");

    // ---------------------------------------------
    // 🧾 STEP 2 — BASE TOTAL (NO VAT)
    // ---------------------------------------------
    log("5.1.18: Starting STEP 2 - BASE TOTAL (NO VAT)");
    double baseTotal = (customerData.customerPrice * dsrSaleCount) +
        productTotal +
        couponProductsTotal +
        extraAgreementGrandTotal -
        returnAgreementGrandTotal -
        couponDiscount;
    log("5.1.19: baseTotal = $baseTotal");

    // ---------------------------------------------
    // 🧱 STEP 3 — DEPOSITS (EXTRA, RETURN, LOST)
    // ---------------------------------------------
    log("5.1.20: Starting STEP 3 - DEPOSITS");

    log("5.1.21: Calculating EXTRA AGREEMENT DEPOSITS");
    double extraDeposit = extraFiveGallonTotalPrice;
    log("5.1.22: extraDeposit = $extraDeposit");

    double extraItemsDeposit = getSelectedExtraAgreementItems()
        .where((item) => item.plans == "Deposit")
        .fold(0.0, (sum, item) => sum + (item.price * item.salesCount));
    log("5.1.23: extraItemsDeposit = $extraItemsDeposit");

    log("5.1.24: Calculating RETURN AGREEMENT DEPOSITS (NEGATIVE)");
    double returnDeposit = -returnFiveGallonTotalPrice;
    log("5.1.25: returnDeposit = $returnDeposit");

    double returnItemsDeposit = getSelectedReturnAgreementItems()
        .where((item) => item.plans == "Deposit")
        .fold(0.0, (sum, item) => sum - (item.price * item.salesCount));
    log("5.1.26: returnItemsDeposit = $returnItemsDeposit");

    log("5.1.27: Calculating LOST AGREEMENT - DEPOSIT");
    double lostDeposit = 0;
    log("5.1.28: lostDeposit = $lostDeposit");

    double lostItemsDeposit = 0;
    log("5.1.29: lostItemsDeposit = $lostItemsDeposit");

    log("5.1.30: Calculating LOST AGREEMENT - FACILITY (Taxable)");
    double lostFacility = (fiveGallonLostFacility + lostFocQuantity) *
        customerData.fiveGallonBottle.depositPrice;
    log("5.1.31: lostFacility = $lostFacility");

    double lostItemsFacility = getSelectedLostAgreementItems()
        .where((item) => item.plans == "Facility")
        .fold(0.0, (sum, item) => sum + (item.price * item.salesCount));
    log("5.1.32: lostItemsFacility = $lostItemsFacility");

    double lostAgreementTotalFacility = lostFacility + lostItemsFacility;
    log("5.1.33: lostAgreementTotalFacility = $lostAgreementTotalFacility");

    log("5.1.34: Calculating SUM OF ALL DEPOSITS");
    double totalDepositAmount = extraDeposit +
        extraItemsDeposit +
        returnDeposit +
        returnItemsDeposit +
        lostDeposit +
        lostItemsDeposit;
    log("5.1.35: totalDepositAmount = $totalDepositAmount");

    log("5.1.36: Calculating VAT components");
    double extraDepositAmount = extraDeposit + extraItemsDeposit;
    log("5.1.37: extraDepositAmount = $extraDepositAmount");
    double returnDepositAmount = returnDeposit + returnItemsDeposit;
    log("5.1.38: returnDepositAmount = $returnDepositAmount");

    // ----------------------------------------
    // 🧮 STEP 4 — TAXABLE AMOUNT
    // ----------------------------------------
    log("5.1.39: Starting STEP 4 - TAXABLE AMOUNT");

    double taxableAmount = baseTotal -
        extraDepositAmount -
        returnDepositAmount -
        extraAgreementIncludingAmount -
        productIncludingAmount;
    log("5.1.40: taxableAmount = $taxableAmount");

    if (taxableAmount < 0) {
      log("5.1.41: taxableAmount was negative, clamping to 0");
      taxableAmount = 0;
    }
    log("5.1.42: Final taxableAmount = $taxableAmount");

    // ----------------------------------------
    // ⚖️ STEP 5 — VAT CALCULATION
    // ----------------------------------------
    log("5.1.43: Starting STEP 5 - VAT CALCULATION");

    double vatAmount = 0.0;
    double totalAfterVat = 0.0;
    extraVatForExcludingOverride = 0.0;
    if (isExcludingTax && taxableAmount > 0) {
      log("5.1.44: Applying EXCLUDING tax calculation");
      vatAmount = taxableAmount * 0.05;
      log("5.1.45: vatAmount = $vatAmount");
      totalAfterVat = baseTotal +
          vatAmount +
          lostAgreementTotalFacility +
          lostDeposit +
          lostItemsDeposit;
      log("5.1.46: totalAfterVat (EXCLUDING) = $totalAfterVat");
    } else {
      log("5.1.47: Applying INCLUDING tax calculation");
      extraVatForExcludingOverride = (extraAgreementExcludingAmount + productExcludingAmount) * 0.05;
      totalAfterVat = baseTotal +
          extraVatForExcludingOverride +
          lostAgreementTotalFacility +
          lostDeposit +
          lostItemsDeposit;
      log("5.1.48: totalAfterVat (INCLUDING) = $totalAfterVat");
    }

    // ----------------------------------------
    // 🧾 STEP 6 — MAIN OUTPUT VALUES
    // ----------------------------------------

    salesDetailsGrandTotal = totalAfterVat;

    salesGrandTotal = (customerData.customerPrice * dsrSaleCount) +
        productTotal +
        couponProductsTotal +
        extraAgreementGrandTotal +
        lostAgreementGrandTotal;

    totalSalesAmount = (customerData.customerPrice * dsrSaleCount) +
        productTotal +
        couponProductsTotal +
        extraAgreementGrandTotal;

    // ----------------------------------------
    // ✅ STEP 6b — POSITIVE-ONLY GRAND TOTAL
    // ----------------------------------------

    int couponBottleCount = selectedCoupons.fold(
      0,
          (sum, c) => sum + c.redeemedCount,
    );

    int normalBottleCount = dsrSaleCount - couponBottleCount;
    if (normalBottleCount < 0) normalBottleCount = 0;

    double waterPositiveTotal =
        (normalBottleCount * customerData.customerPrice) +
            selectedCoupons.fold(
              0.0,
                  (sum, c) => sum + (c.leafPrice * c.redeemedCount),
            );

    List<double> allComponents = [
      waterPositiveTotal,
      productTotal,
      couponProductsTotal,
      extraAgreementGrandTotal,
      -returnAgreementGrandTotal,
      -couponDiscount,
      if (isExcludingTax) vatAmount,
      if (!isExcludingTax) extraVatForExcludingOverride,
      lostDeposit,
      lostItemsDeposit,
    ];

    print("----- ALL COMPONENTS START -----");
    print(
        "Customer Price × DSR Sale Count: ${customerData.customerPrice} × $dsrSaleCount = ${customerData.customerPrice * dsrSaleCount}");
    print("Product Total: $productTotal");
    print("Coupon Products Total: $couponProductsTotal");
    print("Extra Agreement Grand Total: $extraAgreementGrandTotal");
    print(
        "Return Agreement Grand Total (Negative): -$returnAgreementGrandTotal");
    print("Coupon Discount (Negative): -$couponDiscount");
    if (isExcludingTax) {
      print("VAT Amount: $vatAmount");
    }
    print("Lost Agreement Facility Total: $lostAgreementTotalFacility");
    print("Lost Deposit: $lostDeposit");
    print("Lost Items Deposit: $lostItemsDeposit");
    print("----- ALL COMPONENTS END -----");

    positiveOnlyGrandTotal = allComponents
        .where((value) => value > 0)
        .fold(0.0, (sum, value) => sum + value);

    print('$positiveOnlyGrandTotal Positive Grand Totall...$baseTotal');

    // ----------------------------------------
    // 🔄 STEP 7 — totalSalesOnly (For summary)
    // ----------------------------------------

    double baseSalesOnly = (customerData.customerPrice * dsrSaleCount) +
        productTotal +
        couponProductsTotal +
        extraAgreementGrandTotal;

    double taxableSalesOnly = baseSalesOnly -
        extraDepositAmount -
        extraAgreementIncludingAmount; // ← PUTHIYATHU: STEP4-inte same fix, summary consistency-inu

    double taxableAfterCoupon = taxableSalesOnly - couponDiscount;

    double salesOnlyVat = 0.0;

    if (isExcludingTax && taxableAfterCoupon > 0) {
      salesOnlyVat = taxableAfterCoupon * 0.05;
    }

    totalSalesOnly = baseSalesOnly + salesOnlyVat;

    // ----------------------------------------
    // SAVE FOR UI
    // ----------------------------------------

    // vatValue = vatAmount;
    vatValue = vatAmount + extraVatForExcludingOverride;
    depositTotal = totalDepositAmount;
    taxableTotal = taxableAmount;

    notifyListeners();
  }
  Future<void> fetchAndApplyApprovedPetBottlePrices(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAndApplyApprovedPetBottlePrices',
    );
    try {
      print("🔍 Fetching approved prices for: $customerId"); // ← ADD

      final snapshot = await db
          .collection("PETBOTTLE_PRICE_DISCOUNT_APPROVALS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .orderBy("ADDED_BY_DATE_MILLIS", descending: true)
          .limit(1)
          .get();
      session.trackRead(
          'PETBOTTLE_PRICE_DISCOUNT_APPROVALS', 'query', snapshot.docs.length);

      print("📊 Docs found: ${snapshot.docs.length}");

      if (snapshot.docs.isEmpty) return;

      final data = snapshot.docs.first.data();
      final products = data["PRODUCTS"] as Map<String, dynamic>?;

      print("📦 Products: $products");

      if (products == null) return;

      for (var entry in products.entries) {
        final product = entry.value as Map<String, dynamic>;
        final String productId = product["PRODUCT_ID"] ?? "";
        final String approvalStatus = product["APPROVAL_STATUS"] ?? "";
        final double approvedPrice = (product["PRODUCT_PRICE"] ?? 0).toDouble();

        print(
            "Product: $productId | Status: $approvalStatus | Price: $approvedPrice"); // ← ADD

        if (approvalStatus == "APPROVED" && approvedPrice > 0) {
          int idx = petBottlesWithTissueList
              .indexWhere((e) => e.productId == productId);

          print("Index found: $idx"); // ← ADD

          if (idx != -1) {
            print(
                "✅ Setting price: ${petBottlesWithTissueList[idx].productName} → $approvedPrice");
            petBottlesWithTissueList[idx].price = approvedPrice;
            petBottlesWithTissueList[idx].editedPrice = approvedPrice;
            petBottlesWithTissueList[idx].priceController.text =
                approvedPrice.toString();
          }
        }
      }

      notifyListeners();
    } catch (e) {
      debugPrint("fetchAndApplyApprovedPetBottlePrices error: $e");
    } finally {
      session.end();
    }
  }

  showOtherProducts(CustomerDetailsModel customerData) {
    var productsList = customerData.products.values.toList();
    DateTime now = DateTime.now();
    for (var product in productsList) {
      int index = petBottlesWithTissueList
          .indexWhere((e) => e.productId == product.productId);
      if (index != -1) {
        switch (product.plans) {
          case "One Time":
            petBottlesWithTissueList[index].isSelected = false;
            break;
          case "Weekly":
            if (customerData.lastServiceDate != null) {
              Duration timeSinceLastService =
                  now.difference(customerData.lastServiceDate!);
              double daysSinceLastService = timeSinceLastService.inHours / 24.0;
              debugPrint(
                  "Days since last service: ${daysSinceLastService.toStringAsFixed(2)}");
              debugPrint(
                  "Hours since last service: ${timeSinceLastService.inHours}");
              if (daysSinceLastService >= 6.0) {
                petBottlesWithTissueList[index].isSelected = true;
                petBottlesWithTissueList[index].plans = product.plans;
                petBottlesWithTissueList[index].salesCount = product.quantity;
                // Robust price fetching:
                // 1. Try customer-specific price (from agreement).
                // 2. Fallback to originalPrice from agreement.
                // 3. Final fallback to master regional price (currently in list).
                final double effectivePrice = (product.price > 0)
                    ? product.price
                    : (product.originalPrice > 0
                        ? product.originalPrice
                        : petBottlesWithTissueList[index].price);
                petBottlesWithTissueList[index].price = effectivePrice;
                petBottlesWithTissueList[index].editedPrice =
                    effectivePrice; // Synchronize editedPrice (reset baseline)
                petBottlesWithTissueList[index].priceController.text =
                    effectivePrice.toString();
                debugPrint(
                    "Weekly service is due - ${daysSinceLastService.toStringAsFixed(2)} days passed");
              }
            }

            break;
          case "Monthly":
            Duration timeSinceLastService =
                now.difference(customerData.lastServiceDate!);
            double daysSinceLastService = timeSinceLastService.inHours / 24.0;
            debugPrint(
                "Days since last service: ${daysSinceLastService.toStringAsFixed(2)}");

            if (daysSinceLastService >= 27) {
              petBottlesWithTissueList[index].isSelected = true;
              petBottlesWithTissueList[index].plans = product.plans;
              petBottlesWithTissueList[index].salesCount = product.quantity;
              // Robust price fetching:
              // 1. Try customer-specific price (from agreement).
              // 2. Fallback to originalPrice from agreement.
              // 3. Final fallback to master regional price (currently in list).
              final double effectivePrice = (product.price > 0)
                  ? product.price
                  : (product.originalPrice > 0
                      ? product.originalPrice
                      : petBottlesWithTissueList[index].price);
              petBottlesWithTissueList[index].price = effectivePrice;
              petBottlesWithTissueList[index].editedPrice =
                  effectivePrice; // Synchronize editedPrice (reset baseline)
              petBottlesWithTissueList[index].priceController.text =
                  effectivePrice.toString();
            }
            break;
          default:
            break;
        }
      }
    }

    notifyListeners();
  }

  Future<void> incrementProduct(
      BuildContext context, ProductModel item, List<String> stockId)
  async {
    // 🔒 Prevent multiple simultaneous calls
    if (isUpdatingProduct) return;

    isUpdatingProduct = true;
    notifyListeners();

    print('${stockId[0]} kFMLERKFJEROIF ');
    try {
      final availableStock = await getStockCount(stockId[0], item.productId);
      if (item.salesCount < availableStock) {
        item.salesCount++;
        selectedPaymentTypes.clear();
        item.isSelected = true;
        item.productSaleQuantity.text = item.salesCount.toString();
        notifyListeners();
      } else {
        // ⚠️ Reached max available stock
        showWarningSnackBar(
          context,
          '⚠️ Only $availableStock items available in stock',
        );
      }
    } catch (e) {
      print('Error incrementing product: $e');
    } finally {
      // 🔓 Always clear flag
      isUpdatingProduct = false;
      notifyListeners();
    }
  }

  ///asif newwww
  Future<void> decrementProduct(
      BuildContext context, ProductModel item, List<String> stockId) async {
    // 🔒 Prevent multiple simultaneous calls
    if (isUpdatingProduct) return;

    isUpdatingProduct = true;
    notifyListeners();

    try {
      final availableStock = await getStockCount(stockId[0], item.productId);

      if (availableStock == 0) {
        // ⚠️ Stock completely out
        showWarningSnackBar(
          context,
          '⚠️ No stock available for this product',
        );
        return;
      }

      if (item.salesCount > 0) {
        item.salesCount--;
        item.productSaleQuantity.text = item.salesCount.toString();
      } else {
        showWarningSnackBar(
          context,
          '⚠️ Quantity cannot be less than zero',
        );
        return;
      }

      if (item.salesCount > availableStock) {
        // ⚠️ Local count higher than available stock
        item.salesCount = availableStock;
        item.productSaleQuantity.text = item.salesCount.toString();
        showWarningSnackBar(
          context,
          '⚠️ Adjusted to available stock: $availableStock',
        );
      }

      if (item.salesCount == 0) {
        item.isSelected = false;
      }

      selectedPaymentTypes.clear();
      notifyListeners();
    } catch (e) {
      print('Error decrementing product: $e');
    } finally {
      // 🔓 Always clear flag
      isUpdatingProduct = false;
      notifyListeners();
    }
  }

  selectedPlanType(String value, ProductModel item) {
    item.plans = value;
    notifyListeners();
  }

  removeProductFromList(ProductModel item) {
    item.isSelected = false;
    item.salesCount = 0;
    item.focCount = 0;
    notifyListeners();
  }

  // ── Pet Bottle FOC controls ──────────────────────────────────────────────
  setProductTaxType(String productId, String value, CustomerDetailsModel customerData) {
    int index = petBottlesWithTissueList.indexWhere((e) => e.productId == productId);
    if (index != -1) {
      petBottlesWithTissueList[index].taxType = value;
    }
    salesDetailsGrandTotalSum(customerData);
    notifyListeners();
  }
  Future<void> incrementProductFoc(
    BuildContext context,
    String productName,
    String productId,
    int maxApproved,
  ) async {
    final index = petBottlesWithTissueList
        .indexWhere((e) => e.productName == productName);
    if (index == -1) {
      showWarningSnackBar(context, '⚠️ Product not found');
      return;
    }

    final selectedId = await getUnifiedRouteId(context);
    if (selectedId == null) {
      showWarningSnackBar(context, '⚠️ Route ID not found');
      return;
    }
    final int stockCount = await getStockCount(selectedId, productId);

    if (petBottlesWithTissueList[index].focCount + 1 > maxApproved) {
      showWarningSnackBar(
        context,
        '⚠️ Cannot exceed approved FOC count ($maxApproved)',
      );
      return;
    }
    if (petBottlesWithTissueList[index].focCount + 1 > stockCount) {
      showWarningSnackBar(
        context,
        '⚠️ Only $stockCount items available in stock',
      );
      return;
    }

    petBottlesWithTissueList[index].focCount++;
    petBottlesWithTissueList[index].focController.text =
        petBottlesWithTissueList[index].focCount.toString();
    notifyListeners();
  }

  ///sreeee
  Future<void> decrementProductFoc(
    BuildContext context,
    String productName,
    String productId,
  ) async {
    final index = petBottlesWithTissueList
        .indexWhere((e) => e.productName == productName);
    if (index == -1) {
      showWarningSnackBar(context, '⚠️ Product not found');
      return;
    }
    if (petBottlesWithTissueList[index].focCount <= 0) return;

    petBottlesWithTissueList[index].focCount--;
    petBottlesWithTissueList[index].focController.text =
        petBottlesWithTissueList[index].focCount.toString();
    notifyListeners();
  }

  Future<void> setProductFocQuantity(
    BuildContext context,
    int quantity,
    String productId,
    int maxApproved,
  ) async {
    final index =
        petBottlesWithTissueList.indexWhere((e) => e.productId == productId);
    if (index == -1) return;

    final selectedId = await getUnifiedRouteId(context);
    if (selectedId == null) {
      showWarningSnackBar(context, '⚠️ Route ID not found');
      return;
    }
    final int stockCount = await getStockCount(selectedId, productId);

    if (quantity > maxApproved) {
      showWarningSnackBar(
          context, '⚠️ Cannot exceed approved FOC count ($maxApproved)');
      petBottlesWithTissueList[index].focCount = maxApproved;
      petBottlesWithTissueList[index].focController.text =
          maxApproved.toString();
    } else if (quantity > stockCount) {
      showWarningSnackBar(
          context, '⚠️ Only $stockCount items available in stock');
      petBottlesWithTissueList[index].focCount = stockCount;
      petBottlesWithTissueList[index].focController.text =
          stockCount.toString();
    } else {
      petBottlesWithTissueList[index].focCount = quantity;
      petBottlesWithTissueList[index].focController.text = quantity.toString();
    }
    notifyListeners();
  }

  // ────────────────────────────────────────────────────────────────────────

  bool isAgreementGenerated = false;
  bool isCoolerAdded = false;
  notifyAgreementPdf(bool value) {
    isAgreementGenerated = value;
    if (value == false) {
      isCoolerAdded = false;
    }
    notifyListeners();
  }

  List<String> selectedPaymentTypes = [];
  String? bankTransferType;
  Map<String, TextEditingController> paymentControllers = {};

  // void togglePaymentSelection(String value) {
  //   if (selectedPaymentTypes.contains(value)) {
  //     selectedPaymentTypes.remove(value);
  //     paymentControllers.remove(value);
  //   } else {
  //     paymentControllers[value] = TextEditingController();
  //     selectedPaymentTypes.add(value);
  //   }
  //   if(selectedPaymentTypes.length>1){
  //     checkGrandAmountEqual=true;
  //
  //   }else{
  //
  //     checkGrandAmountEqual=false;
  //     if(selectedPaymentTypes.isEmpty){
  //       selectedPaymentTypes.clear();
  //     }
  //   }
  //
  //   notifyListeners();
  // }

  void togglePaymentSelection(String value) {
    if (selectedPaymentTypes.contains(value)) {
      selectedPaymentTypes.remove(value);

      if (paymentControllers.containsKey(value)) {
        paymentControllers[value]?.clear();
        paymentControllers[value]?.dispose();
        paymentControllers.remove(value);
      }
    } else {
      paymentControllers[value] = TextEditingController();
      selectedPaymentTypes.add(value);
    }

    if (selectedPaymentTypes.length > 1) {
      print("nhdvbudbvubuv ");
      checkGrandAmountEqual = true;
    } else {
      checkGrandAmountEqual = false;
      if (selectedPaymentTypes.isEmpty) {
        selectedPaymentTypes.clear();
      }
    }

    notifyListeners();
  }

  bool itemSelectedOrNot() {
    final int focCount = int.tryParse(focSelectedCountCT.text) ?? 0;
    final int mFocCount = int.tryParse(mFocSelectedCountCT.text) ?? 0;

    final bool hasPetBottle = petBottlesWithTissueList
        .any((e) => e.isSelected && (e.salesCount > 0 || e.focCount > 0));
    final bool hasCoupon = couponsDataList.any((e) => e.isSelected);
    final bool hasExtraAgreement =
        getSelectedExtraAgreementItems().any((e) => e.salesCount > 0);
    final bool hasFiveGallon =
        extraFiveGallonFacilityQty > 0 || extraFiveGallonDepositQty > 0;

    return dsrSaleCount > 0 ||
        focCount > 0 ||
        mFocCount > 0 ||
        hasPetBottle ||
        hasCoupon ||
        hasExtraAgreement ||
        hasFiveGallon ||
        selectedSaleAgreements.isNotEmpty;
  }

  // bool itemSelectedOrNot() {
  //    print("dddddddddddddddd $dsrSaleCount");
  //   if (dsrSaleCount == 0 &&
  //       !petBottlesWithTissueList.any((element) => element.isSelected) &&
  //       !couponsDataList.any((element) => element.isSelected) &&
  //       !getSelectedExtraAgreementItems().any((element) => element.isSelected) &&
  //       extraFiveGallonFacilityQty == 0 &&
  //       extraFiveGallonDepositQty == 0) {
  //     print("fkkkkkkkkkkkk");
  //     return false; // Nothing selected
  //   } else {
  //     print("rrrrrrrrrrrrrr");
  //     return true; // Something selected
  //   }
  // }

  /// sale again

  Future<int> todayBalanceDsrBottles(String routeId, String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'todayBalanceDsrBottles',
    );
    final now = DateTime.now();
    final String firstDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
    final String endDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
    print('$routeId Route IDDsedfdfdfdfD ');
    // --- STOCK_TRANSFER ---
    final stockSnapshot = await db
        .collection("STOCKS")
        .doc(routeId)
        .collection("STOCK_TRANSFER")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();
    session.trackRead('STOCKS', 'query', stockSnapshot.docs.length);

    int dsrBottlesTotal = stockSnapshot.docs.fold(0, (sum, doc) {
      final map = doc.data();
      // Handle both int and String values safely
      final value = map["FILLED_FIVE_GALLON_BOTTLE"];
      int bottles =
          (value is int) ? value : int.tryParse(value.toString()) ?? 0;
      return sum + bottles;
    });

    // Note: Return and Lost agreements ALREADY permanently decrement CUSTOMERS.DSR_BOTTLES
    // in Firestore. Counting them here caused double deduction when calculating balanceDsr.
    session.end();

    return dsrBottlesTotal;
  }

  Future<Map<String, int>> todayBalanceDepositAndFacilityBottles(
      String routeId, String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'todayBalanceDepositAndFacilityBottles',
    );
    final now = DateTime.now();
    final String firstDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
    final String endDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

    print('🔍 DEBUG START — routeId: $routeId, customerId: $customerId');

    // --- SERVICE_AGREEMENTS mathram (RETURN, LOST, CANCEL) ---
    final agreementSnapshot = await db
        .collection("SERVICE_AGREEMENTS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        // .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
        // .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .where("AGREEMENT_TYPE", whereIn: ["RETURN", "LOST", "CANCEL"]).get();
    session.trackRead('STOCKS', 'query', agreementSnapshot.docs.length);

    print(
        '🔍 DEBUG — SERVICE_AGREEMENTS docs found: ${agreementSnapshot.docs.length}');

    int depositTotal = 0;
    int facilityTotal = 0;

    for (var doc in agreementSnapshot.docs) {
      final map = doc.data();

      if (map["FIVE_GALLON_BOTTLE"] is Map) {
        final fiveGallonMap = map["FIVE_GALLON_BOTTLE"] as Map;

        final depositValue = fiveGallonMap["DEPOSIT"] ?? 0;
        final facilityValue = fiveGallonMap["FACILITY"] ?? 0;

        int deposit = (depositValue is int)
            ? depositValue
            : int.tryParse(depositValue.toString()) ?? 0;
        int facility = (facilityValue is int)
            ? facilityValue
            : int.tryParse(facilityValue.toString()) ?? 0;

        print(
            '🔍 DEBUG DOC [${doc.id}] — TYPE: ${map["AGREEMENT_TYPE"]}, DEPOSIT: $deposit, FACILITY: $facility');

        depositTotal += deposit;
        facilityTotal += facility;
      }
    }

    print(
        '✅ FINAL — depositTotal: $depositTotal, facilityTotal: $facilityTotal');

    session.end();

    return {'deposit': depositTotal, 'facility': facilityTotal};
  }

  Future<int> todayBalanceFocBottles(String routeId, String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'todayBalanceFocBottles',
    );
    final now = DateTime.now();

    final String firstDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
    final String endDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
    // STOCK_TRANSFER → same path as DSR bottles
    final stockSnapshot = await db
        .collection("STOCKS")
        .doc(routeId)
        .collection("STOCK_TRANSFER")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();
    session.trackRead('STOCKS', 'query', stockSnapshot.docs.length);

    int focBottlesTotal = stockSnapshot.docs.fold(0, (sum, doc) {
      final map = doc.data();

      final value = map["FOC_BOTTLES"]; // read FOC_BOTTLES field safely

      int bottles =
          (value is int) ? value : int.tryParse(value.toString()) ?? 0;

      return sum + bottles;
    });

    session.end();

    return focBottlesTotal;
  }

  Future<int> todayBalanceMarketingFocBottles(
      String routeId, String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'todayBalanceMarketingFocBottles',
    );
    final now = DateTime.now();
    final firstDate = DateTime(now.year, now.month, now.day);
    final endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    // STOCK_TRANSFER → same path as DSR bottles
    final stockSnapshot = await db
        .collection("STOCKS")
        .doc(routeId)
        .collection("STOCK_TRANSFER")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();
    session.trackRead('STOCKS', 'query', stockSnapshot.docs.length);

    int focBottlesTotal = stockSnapshot.docs.fold(0, (sum, doc) {
      final map = doc.data();

      final value = map["M_FOC_BOTTLES"]; // read FOC_BOTTLES field safely

      int bottles =
          (value is int) ? value : int.tryParse(value.toString()) ?? 0;

      return sum + bottles;
    });

    session.end();
    return focBottlesTotal;
  }

  Map<String, dynamic> productsMapToBills = {};

  Future<bool> updateCustomerFromShiftedFields({
    required String customerId,
    String? taskDocId,
    String? shiftedBuildingName,
    String? shiftedBuildingNumber,
    String? shiftedFloor,
    String? shiftedRoomNumber,
    String? shiftedRegion,
    String? shiftedRegionId,
    String? shiftedRoute,
    String? shiftedRouteId,
    String? shiftedLandMark,
    String? shiftedStreetName,
    double? shiftedStreetLat,
    double? shiftedStreetLong,
    String? shiftedLocation,
    String? shiftingLocation,
    String? shiftedMainRoad,
    String? shiftedBuildingId,
    List<dynamic>? shiftedDeliveryDay,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateCustomerFromShiftedFields',
    );
    print("shiftedLocation");
    print(shiftedLocation);
    try {
      final db = FirebaseFirestore.instance;
      final prefs = await SharedPreferences.getInstance();

      // Get current timestamp
      final now = DateTime.now();
      final nowMillis = now.millisecondsSinceEpoch;

      // Prepare update data map
      final updateData = <String, dynamic>{};

      // Map shifted fields to real fields (update even if empty)
      // Only skip if the parameter was not provided at all (null check only)

      if (shiftedBuildingName != null) {
        updateData['BUILDING_NAME'] = shiftedBuildingName;
        updateData['BUILDING_NAME_LOWERCASE'] = shiftedBuildingName.isEmpty
            ? ''
            : shiftedBuildingName.toLowerCase();
      }

      if (shiftedBuildingNumber != null) {
        updateData['BUILDING_NUMBER'] = shiftedBuildingNumber;
      }

      if (shiftedFloor != null) {
        updateData['FLOOR'] = shiftedFloor;
      }

      if (shiftedRoomNumber != null) {
        updateData['ROOM_NUMBER'] = shiftedRoomNumber;
      }

      if (shiftedRegion != null) {
        updateData['REGION'] = shiftedRegion;
        updateData['REGION_LOWERCASE'] =
            shiftedRegion.isEmpty ? '' : shiftedRegion.toLowerCase();
      }

      if (shiftedRegionId != null) {
        updateData['REGION_ID'] = shiftedRegionId;
      }

      if (shiftedRoute != null) {
        updateData['ROUTE_NUMBER'] = shiftedRoute;
        updateData['ROUTE'] = shiftedRoute; // Also update ROUTE field
      }

      if (shiftedRouteId != null) {
        updateData['ROUTE_ID'] = shiftedRouteId;
      }

      if (shiftedLandMark != null) {
        updateData['LAND_MARK'] = shiftedLandMark;
        updateData['LAND_MARK_LOWERCASE'] =
            shiftedLandMark.isEmpty ? '' : shiftedLandMark.toLowerCase();
      }

      if (shiftedStreetName != null) {
        updateData['STREET_NAME'] = shiftedStreetName;
        updateData['STREET_NAME_LOWERCASE'] =
            shiftedStreetName.isEmpty ? '' : shiftedStreetName.toLowerCase();
        updateData['STREET'] = shiftedStreetName;
      }

      if (shiftedStreetLat != null) {
        updateData['LATITUDE'] = shiftedStreetLat;
      }

      if (shiftedStreetLong != null) {
        updateData['LONGITUDE'] = shiftedStreetLong;
      }

      if (shiftedLocation != null &&
          shiftedLocation.trim().isNotEmpty &&
          shiftedLocation.trim().toLowerCase() != 'unknown address' &&
          shiftedLocation.trim().toLowerCase() != 'error retrieving address') {
        updateData['LOCATION'] = shiftedLocation;
        updateData['LOCATION_LOWERCASE'] = shiftedLocation.toLowerCase();
      }

      // Update BUILDING_LOCATION with map address (shiftingLocation or shiftedLocation fallback)
      String? buildingMapLoc = (shiftingLocation != null &&
              shiftingLocation.trim().isNotEmpty &&
              shiftingLocation.trim() != '-')
          ? shiftingLocation
          : shiftedLocation;
      if (buildingMapLoc != null &&
          buildingMapLoc.trim().isNotEmpty &&
          buildingMapLoc.trim() != '-' &&
          buildingMapLoc.trim().toLowerCase() != 'unknown address' &&
          !buildingMapLoc.contains('37.4219983') &&
          !buildingMapLoc.contains('-122.084')) {
        updateData['BUILDING_LOCATION'] = buildingMapLoc.trim();
        updateData['BUILDING_LOCATION_LOWERCASE'] =
            buildingMapLoc.trim().toLowerCase();
      }

      if (shiftedMainRoad != null) {
        updateData['MAIN_ROAD'] = shiftedMainRoad;
        updateData['MAIN_ROAD_LOWERCASE'] =
            shiftedMainRoad.isEmpty ? '' : shiftedMainRoad.toLowerCase();
      }

      if (shiftedBuildingId != null) {
        updateData['BUILDING_ID'] = shiftedBuildingId;
      }

      print(
          "DEBUG: updateCustomerFromShiftedFields called for customerId: $customerId");

      // Fallback: If shiftingLocation or shiftedDeliveryDay is null, try to fetch them directly from the task document
      if ((shiftingLocation == null ||
              shiftingLocation.trim().isEmpty ||
              shiftingLocation.trim() == '-') &&
          taskDocId != null &&
          taskDocId.isNotEmpty) {
        print(
            "DEBUG: shiftingLocation is missing, fetching directly from log source: $taskDocId");
        try {
          DocumentSnapshot taskDoc =
              await db.collection('CUSTOMER_CARE_LOGS').doc(taskDocId).get();
          session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);
          if (!taskDoc.exists) {
            taskDoc = await db
                .collection('CUSTOMER_CARE_PENDING_TASKS')
                .doc(taskDocId)
                .get();
            session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'query', 1);
          }
          if (taskDoc.exists) {
            var taskData = taskDoc.data() as Map<String, dynamic>;
            String? logShiftingLoc = taskData['SHIFTING_LOCATION']?.toString();
            if (logShiftingLoc != null &&
                logShiftingLoc.trim().isNotEmpty &&
                logShiftingLoc.trim() != '-' &&
                logShiftingLoc.trim().toLowerCase() != 'unknown address' &&
                !logShiftingLoc.contains('37.4219983') &&
                !logShiftingLoc.contains('-122.084')) {
              shiftingLocation = logShiftingLoc.trim();
              updateData['BUILDING_LOCATION'] = shiftingLocation;
              updateData['BUILDING_LOCATION_LOWERCASE'] =
                  shiftingLocation!.toLowerCase();
              print(
                  "DEBUG: Successfully recovered SHIFTING_LOCATION from source: $shiftingLocation");
            }
          }
        } catch (e) {
          print("DEBUG: Error recovering SHIFTING_LOCATION: $e");
        }
      }

      if (shiftedDeliveryDay == null && taskDocId != null) {
        print(
            "DEBUG: shiftedDeliveryDay is null, fetching from log source: $taskDocId");
        try {
          DocumentSnapshot taskDoc =
              await db.collection('CUSTOMER_CARE_LOGS').doc(taskDocId).get();
          session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);
          if (!taskDoc.exists) {
            taskDoc = await db
                .collection('CUSTOMER_CARE_PENDING_TASKS')
                .doc(taskDocId)
                .get();
          }
          if (taskDoc.exists) {
            var taskData = taskDoc.data() as Map<String, dynamic>;
            if (taskData['DELIVERY_DAY'] != null &&
                taskData['DELIVERY_DAY'] is List) {
              shiftedDeliveryDay = List<String>.from(taskData['DELIVERY_DAY']);
              print(
                  "DEBUG: Successfully recovered delivery days from source: $shiftedDeliveryDay");
            }
          }
        } catch (e) {
          print("DEBUG: Error recovering delivery days: $e");
        }
      }

      print("DEBUG: final shiftedDeliveryDay value: $shiftedDeliveryDay");
      if (shiftedDeliveryDay != null && shiftedDeliveryDay.isNotEmpty) {
        updateData['DELIVERY_DAY'] = shiftedDeliveryDay;
      }

      // Update edited by fields
      updateData['EDITED_BY_NAME'] = prefs.getString('userName') ?? 'Unknown';
      updateData['EDITED_BY_ID'] = prefs.getString('userId') ?? 'Unknown';
      updateData['EDITED_BY_PHONE'] = prefs.getString('phoneNumber') ?? '';
      updateData['EDITED_BY_ADMIN_TYPE'] =
          prefs.getString('job_role') ?? 'Unknown';
      updateData['EDITED_BY_DATE_MILLIS'] = nowMillis;
      updateData['EDITED_DATE'] = Timestamp.fromDate(now);
      updateData['LAST_UPDATED'] = Timestamp.fromDate(now);

      print(updateData);
      print("updateData maap");
      // Update the customer document
      await db
          .collection('CUSTOMERS')
          .doc(customerId)
          .set(updateData, SetOptions(merge: true));
      session.trackWrite('STOCKS', 'doc');

      print('✅ Customer updated successfully with shifted data: $customerId');
      return true;
    } catch (e) {
      print('❌ Error updating customer with shifted data: $e');
      return false;
    } finally {
      session.end();
    }
  }

  bool isSaleInProgress = false;

  void setSaleInProgress(bool value) {
    isSaleInProgress = value;
    notifyListeners();
  }

  void resetSaleState() {
    isSaleInProgress = false;
    notifyListeners();
  }

  double bankTransferAmountNew = 0.0;
  String? bankTransferTypeNew;
  String? cardTypeNew;

  List<String> firestoreCardTypes = ['NETWORK PAYMENT', 'ADCB MERCHANT'];
  List<String> firestoreOnlineTypes = ['PAYMENT LINK', 'INSTA SHOP', 'BANK TRANSFER'];
  bool _hasFetchedPaymentTypes = false;

  Future<void> fetchPaymentTypesFromFirestore({bool forceRefresh = false}) async {
    if (_hasFetchedPaymentTypes && !forceRefresh) return;
    _hasFetchedPaymentTypes = true;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('PAYMENT_TYPES')
          .doc('PAYMENT_TYPES')
          .get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        if (data['CARD'] != null && data['CARD'] is List) {
          firestoreCardTypes = List<String>.from(data['CARD']);
        }
        if (data['ONLINE'] != null && data['ONLINE'] is List) {
          firestoreOnlineTypes = List<String>.from(data['ONLINE']);
        }
        notifyListeners();
      }
    } catch (e) {
      print("Error fetching PAYMENT_TYPES in SalesManProvider: $e");
    }
  }
  Future<void> addDailySales(
    BuildContext context,
    CustomerDetailsModel customerData,
    String key,
    String fromWhere,
    String phoneOrderId,
    String fromShiftLocation, {
    String? callType,
    TicketModelSm? ticketData,
  })
  async {
    try {
      print(ticketData);
      print("DEBUG: context is $context");
      // Always initialize soldMfocBottles from approvedMarketingFocBottles (no user input, like FOC)
      soldMfocBottles = customerData.approvedMarketingFocBottles ?? 0;
      // Update customer collection with shifted data if fromShiftLocation is YES
      if (fromShiftLocation == 'YES' && ticketData != null) {
        print("DEBUG: addDailySales fromShiftLocation: YES");
        print(
            "DEBUG: ticketData.shiftedDeliveryDay: ${ticketData.shiftedDeliveryDay}");
        await updateCustomerFromShiftedFields(
          customerId: customerData.customerId,
          taskDocId: phoneOrderId,
          shiftedBuildingName: ticketData.shiftedBuildingName,
          shiftedBuildingNumber: ticketData.shiftedBuildingNumber,
          shiftedFloor: ticketData.shiftedFloor,
          shiftedRoomNumber: ticketData.shiftedRoomNumber,
          shiftedRegion: ticketData.shiftedRegion,
          shiftedRegionId: ticketData.shiftedRegionId,
          shiftedRoute: ticketData.shiftedRoute,
          shiftedRouteId: ticketData.shiftedRouteId,
          shiftedLandMark: ticketData.shiftedLandMark,
          shiftedStreetName: ticketData.shiftedStreetName,
          shiftedStreetLat: ticketData.shiftedStreetLat,
          shiftedStreetLong: ticketData.shiftedStreetLong,
          shiftedLocation: ticketData.shiftedLocation,
          shiftingLocation: ticketData.shiftingLocation,
          shiftedMainRoad: ticketData.shiftedMainRoad,
          shiftedBuildingId: ticketData.shiftedBuildingId,
          shiftedDeliveryDay: ticketData.shiftedDeliveryDay,
        );
      }

      print("callType..................${callType ?? 'No Value'}");
      print(customerData.creditCustomerStatus);
      print("customerData.creditCustomerStatus");
      int totalCouponUnits =
          selectedCoupons.fold(0, (sum, c) => sum + c.redeemedCount);

      double couponDiscount = totalCouponUnits * customerData.customerPrice;

      print("TOTAL MULTI COUPON UNITS = $totalCouponUnits");
      print("COUPON DISCOUNT Applied = $couponDiscount");

      productsMapToBills = {};
      final userData = await getUserData();
      String billRoute = customerData.route.trim();
      if (fromWhere == "PHONE_ORDER") {
        final loggedRoute = (userData["route"] ?? "").trim();
        print("PHONE_ORDER login route: $loggedRoute | customer route: $billRoute");
        if (loggedRoute.isNotEmpty && loggedRoute != billRoute) {
          print("ROUTE OVERRIDE: $billRoute -> $loggedRoute");
          billRoute = loggedRoute;
        } else {
          print("ROUTE SAME or login route empty - no change");
        }
      }
      Map<String, dynamic> salesMap = {};
      Map<String, dynamic> extraAgreementMap = {};
      Map<String, dynamic> returnAgreementMap = {};
      Map<String, dynamic> lostAgreementMap = {};
      Map<String, dynamic> cancelAgreementMap = {};

      List<String> paymentTypeList = [];
      if (fromWhere == "PHONE_ORDER") {
        salesMap["PHONE_ORDER_ID"] = phoneOrderId;
        extraAgreementMap["PHONE_ORDER_ID"] = phoneOrderId;
        returnAgreementMap["PHONE_ORDER_ID"] = phoneOrderId;
        lostAgreementMap["PHONE_ORDER_ID"] = phoneOrderId;
        cancelAgreementMap["PHONE_ORDER_ID"] = phoneOrderId;
        // double grandTotalAmount = salesDetailsGrandTotal - (lostAgreementGrandTotal + returnAgreementGrandTotal+ cancelAgreementGrandTotal);
        double grandTotalAmount = salesDetailsGrandTotal;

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

        salesMap["DELIVERY_DATE"] = ts;
        salesMap["DELIVERY_TIME"] = addedDate;

        await db.collection("PHONE_ORDERS").doc(phoneOrderId).set({
          "IS_NEW_CUSTOMER_ENQUIRY": "NO",
          "PHONE_ORDER_STATUS": "COMPLETED",
          "PHONE_ORDER_PAYMENT_STATUS": "COMPLETED",
          "COMPLETED_BY_DATE": DateTime.now(),
          "COMPLETED_BY_DATE_MILLI": DateTime.now().microsecondsSinceEpoch,
          "COMPLETED_BY_ID": userData["userId"] ?? "",
          "COMPLETED_BY_NAME": userData["userName"] ?? "",
          "COMPLETED_BY_PHONE": userData["phoneNumber"] ?? "",
          "DELIVERY_DATE": ts,
          "DELIVERY_TIME": addedDate,
          "GRAND_TOTAL": grandTotalAmount,
          "TOTAL_BILL_AMOUNT": salesDetailsGrandTotal,
          "PETBOTTLE_TOTAL_AMOUNT": petBottleTotalAmount,
          "PAYMENT_TYPE": selectedPaymentTypes.isEmpty
              ? "CASH"
              : selectedPaymentTypes.join(', '),
        }, SetOptions(merge: true));

        final phoneOrderDoc = await db.collection("PHONE_ORDERS").doc(phoneOrderId).get();
        final Map<String, dynamic> existingPhoneData = (phoneOrderDoc.data() as Map<String, dynamic>?) ?? {};
        final String activeLogId = (existingPhoneData['ACTIVE_LOG_ID'] != null &&
                existingPhoneData['ACTIVE_LOG_ID'].toString().isNotEmpty)
            ? existingPhoneData['ACTIVE_LOG_ID'].toString()
            : phoneOrderId;

        await db.collection("CUSTOMER_LOGS").doc(activeLogId).set({
          "PHONE_ORDER_STATUS": "COMPLETED",
          "STATUS": "COMPLETED",
          "DELIVERY_STATUS": "COMPLETED",
          "CALL_TYPE_STATUS": "COMPLETED",
          "PHONE_ORDER_PAYMENT_STATUS": "COMPLETED",
          "COMPLETED_BY_DATE": DateTime.now(),
          "COMPLETED_BY_DATE_MILLI": DateTime.now().microsecondsSinceEpoch,
          "COMPLETED_BY_ID": userData["userId"] ?? "",
          "COMPLETED_BY_NAME": userData["userName"] ?? "",
          "COMPLETED_BY_PHONE": userData["phoneNumber"] ?? "",
          "DELIVERY_DATE": ts,
          "DELIVERY_TIME": addedDate,
          "GRAND_TOTAL": grandTotalAmount,
          "TOTAL_BILL_AMOUNT": salesDetailsGrandTotal,
          "PETBOTTLE_TOTAL_AMOUNT": petBottleTotalAmount,
          "PAYMENT_TYPE": selectedPaymentTypes.isEmpty
              ? "CASH"
              : selectedPaymentTypes.join(', '),
        }, SetOptions(merge: true));

        await db.collection("CUSTOMER_CARE_LOGS").doc(activeLogId).set({
          "CALL_TYPE_STATUS": "COMPLETED",
          "PHONE_ORDER_STATUS": "COMPLETED",
          "STATUS": "COMPLETED",
          "DELIVERY_STATUS": "COMPLETED",
          "PHONE_ORDER_PAYMENT_STATUS": "COMPLETED",
          "COMPLETED_BY_DATE": DateTime.now(),
          "COMPLETED_BY_DATE_MILLI": DateTime.now().microsecondsSinceEpoch,
          "COMPLETED_BY_ID": userData["userId"] ?? "",
          "COMPLETED_BY_NAME": userData["userName"] ?? "",
          "COMPLETED_BY_PHONE": userData["phoneNumber"] ?? "",
          "DELIVERY_DATE": ts,
          "DELIVERY_TIME": addedDate,
          "GRAND_TOTAL": grandTotalAmount,
          "TOTAL_BILL_AMOUNT": salesDetailsGrandTotal,
          "PETBOTTLE_TOTAL_AMOUNT": petBottleTotalAmount,
          "PAYMENT_TYPE": selectedPaymentTypes.isEmpty
              ? "CASH"
              : selectedPaymentTypes.join(', '),
        }, SetOptions(merge: true));

        await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(phoneOrderId).delete();
        //   "PHONE_ORDER_STATUS":"COMPLETED",
        //   "COMPLETED_BY_DATE":DateTime.now(),
        //   "COMPLETED_BY_DATE_MILLI":DateTime.now().microsecondsSinceEpoch,
        //   "COMPLETED_BY_ID":userData["userId"] ?? "",
        //   "COMPLETED_BY_NAME":userData["userName"] ?? "",
        //   "COMPLETED_BY_PHONE":userData["phoneNumber"] ?? "",},SetOptions(merge: true));

        // addToCustomerOrders(phoneOrderId, "sold", "${customerData.route}_$key");
        addToCustomerOrders(phoneOrderId, "sold", "${billRoute}_$key");
      }
      if (fromShiftLocation == "YES" ||
          callType == "SHIFT_LOCATION" ||
          callType == "Shift Location" ||
          (ticketData != null &&
              (ticketData.callType == "SHIFT_LOCATION" ||
                  ticketData.callType == "Shift Location"))) {
        salesMap["CALL_TYPE"] = "Shift Location";
        if (fromShiftLocation == "YES") {
          addOtherCallCompletedStatus(phoneOrderId);
        }
      } else if (callType != null && callType.isNotEmpty) {
        salesMap["CALL_TYPE"] = callType;
      } else if (ticketData != null && ticketData.callType.isNotEmpty) {
        salesMap["CALL_TYPE"] = ticketData.callType;
      }

      print(vatValue);
      print("vatValue");
      salesMap["CASH"] = 0.0;
      salesMap["CREDIT"] = 0.0;
      salesMap["CARD"] = 0.0;
      salesMap["COUPON"] = 0.0;

      if ((customerData.extraRequestedCount ?? 0) > 0) {
        salesMap["EXTRA_APPROVED_FOC_COUNT"] = customerData.extraRequestedCount;
        salesMap["IS_EXTRA_APPROVED_FOC_BILL"] = 'YES';
      }

      if ((customerData.extraRequestedMFOCCount ?? 0) > 0) {
        salesMap["EXTRA_APPROVED_MFOC_COUNT"] =
            customerData.extraRequestedMFOCCount;
        salesMap["IS_EXTRA_APPROVED_MFOC_BILL"] = 'YES';
      }

      String couponText = paymentControllers['Coupon']?.text ?? '';
      double parsedCoupon = double.tryParse(couponText.trim()) ?? 0.0;

      // salesMap["SALES_AMOUNT_TOTAL_ONLY"] = totalSalesOnly - (parsedCoupon * customerData.customerPrice);
      salesMap["CREDIT_CUSTOMER_STATUS"] = customerData.creditCustomerStatus;

      ///asif

      salesMap["TOTAL_BILL_AMOUNT"] = salesDetailsGrandTotal;
      salesMap["GRAND_TOTAL"] = salesDetailsGrandTotal;
      salesMap["TOTAL_SALES_AMOUNT"] = salesDetailsGrandTotal;
      salesMap["LOST_AMOUNT"] = lostAgreementGrandTotal;

      // 🧾 Tax-related fields
      salesMap["TAX_CATEGORY"] =
          customerData.customerTaxCategory ?? "EXCLUDING";
      salesMap["VAT_AMOUNT"] = vatValue;
      salesMap["DEPOSIT_TOTAL"] = depositTotal;
      salesMap["TAXABLE_TOTAL"] = taxableTotal;
      salesMap["FOC_BOTTLES"] = int.tryParse(focSelectedCountCT.text) ?? 0;
      // Always set M_FOC_BOTTLES from approvedMarketingFocBottles (like FOC, no user input)
      soldMfocBottles = int.tryParse(mFocSelectedCountCT.text) ?? 0;
      // soldMfocBottles = customerData.approvedMarketingFocBottles ?? 0;
      print("🔍 MFOC DEBUG: controller='${mFocSelectedCountCT.text}', approved=${customerData.approvedMarketingFocBottles}, extra=${customerData.extraRequestedMFOCCount}");
      salesMap["M_FOC_BOTTLES"] = soldMfocBottles;

      print(
          "✅ Setting M_FOC_BOTTLES in salesMap: $soldMfocBottles (from approvedMarketingFocBottles: ${customerData.approvedMarketingFocBottles})");

      int totalReturnBottles =
          fiveGallonReturnDeposit + fiveGallonReturnFacility;
      int totalLostBottles = fiveGallonLostDeposit + fiveGallonLostFacility;
      int totalDsrBottles = customerData.dsrBottles +
          extraFiveGallonFacilityQty +
          extraFiveGallonDepositQty -
          (totalReturnBottles + totalLostBottles);
      salesMap['DSR_BOTTLES'] = totalDsrBottles;
      salesMap["PETBOTTLE_TOTAL_AMOUNT"] = petBottleTotalAmount;

      int returnBottleCount = 0;

      // if((customerData.extraRequestedMFOCCount??0)==0){
      //   salesMap["RETURN_BOTTLES"] = dsrReturnCount+soldMFocBottles;
      // }else{
      //   salesMap["RETURN_BOTTLES"] = dsrReturnCount;
      // }
      //
      // if((customerData.extraRequestedCount ?? 0) == 0) {
      //   salesMap["RETURN_BOTTLES"] = (salesMap["RETURN_BOTTLES"] ?? 0) + soldFocBottles;
      // } else {
      //   salesMap["RETURN_BOTTLES"] = (salesMap["RETURN_BOTTLES"] ?? 0) + soldFocBottles - (customerData.extraRequestedCount ?? 0);
      // }

      if ((customerData.extraRequestedMFOCCount ?? 0) == 0) {
        returnBottleCount = dsrReturnCount + soldMFocBottles;
        print(
            'MFOC condition 0: dsrReturnCount=$dsrReturnCount soldMFocBottles=$soldMFocBottles returnBottleCount=$returnBottleCount');
      } else {
        returnBottleCount = dsrReturnCount +
            soldMFocBottles -
            (customerData.extraRequestedMFOCCount ?? 0);
        print(
            'MFOC condition else: dsrReturnCount=$dsrReturnCount soldMFocBottles=$soldMFocBottles extraMFOC=${customerData.extraRequestedMFOCCount} returnBottleCount=$returnBottleCount');
      }

      if ((customerData.extraRequestedCount ?? 0) == 0) {
        returnBottleCount = returnBottleCount + soldFocBottles;
        print(
            'FOC condition 0: returnBottleCount=$returnBottleCount soldFocBottles=$soldFocBottles finalCount=$returnBottleCount');
      } else {
        returnBottleCount = returnBottleCount +
            soldFocBottles -
            (customerData.extraRequestedCount ?? 0);
        print(
            'FOC condition else: returnBottleCount=$returnBottleCount soldFocBottles=$soldFocBottles extraFOC=${customerData.extraRequestedCount} finalCount=$returnBottleCount');
      }

      salesMap["RETURN_BOTTLES"] = returnBottleCount;
      print('FINAL RETURN_BOTTLES=$returnBottleCount');

      print('dasdasdasdddddddddasdd');
      print(customerData.extraRequestedCount);
      print(customerData.approvedFocBottles);
      print(soldFocBottles);
      print(dsrReturnCount);
      print('dasdasdasdqwdeqwdasdasdddddddddasdd');
      print(returnDsrCt.text);
      print(focSelectedCountCT.text);
      // if((customerData.extraRequestedFOCCount??0)==0){
      //   salesMap["RETURN_BOTTLES"] = dsrReturnCount+soldFocBottles;
      // }else{
      //   salesMap["RETURN_BOTTLES"] = dsrReturnCount;
      // }

      int totalCouponsCount = selectedCoupons.fold(
        0,
        (sum, c) => sum + c.redeemedCount,
      );

      double totalCouponDiscount = selectedCoupons.fold(0.0, (sum, c) {
        return sum + (c.redeemedCount * c.leafPrice);
      });

      // salesMap["SALES_AMOUNT_TOTAL_ONLY"] =
      //     ((dsrSaleCount - totalCouponsCount) * customerData.customerPrice) +
      //         totalCouponDiscount;
      print('$positiveOnlyGrandTotal KFRMLFERKFRF ');
      if (callType == 'LostAdjustment') {
        salesMap["SALES_AMOUNT_TOTAL_ONLY"] = 0;
      } else {
        salesMap["SALES_AMOUNT_TOTAL_ONLY"] = positiveOnlyGrandTotal;
      }
      print(
          'Total DSR $dsrSaleCount Totoal Coupons Count $totalCouponsCount And Customer Price ${customerData.customerPrice} - Coupon Price total $totalCouponDiscount');
      List<String> paymentTypeListNew = [];
      // if(customerData.classification=="Corporate Customer"){
      if (isCancelAgreement != "YES") {
        if (customerData.approvedCreditCustomer == "YES") {
          salesMap["CREDIT"] = salesDetailsGrandTotal;
          paymentTypeListNew.add("CREDIT");
        } else {
          if (salesDetailsGrandTotal > 0) {
            if (selectedPaymentTypes.length > 1) {
              for (var paymentType in selectedPaymentTypes) {
                String textValue = paymentControllers[paymentType]?.text ?? '0';
                double parsedValue =
                    textValue.trim().isEmpty ? 0.0 : double.parse(textValue);
                //   if (paymentType.toUpperCase() == "COUPON") {
                //     salesMap["COUPON"] = couponDiscount;
                //   } else {
                //     salesMap[paymentType.toUpperCase()] = parsedValue;
                //   }
                //   if (parsedValue > 0 &&
                //       !paymentTypeList.contains(paymentType.toUpperCase())) {
                //     // paymentTypeList.add(paymentType.toUpperCase());
                //     if (paymentType == "Cash") {
                //       salesMap["RECEIVABLE_AMOUNT"] = parsedValue;
                //     }
                //     paymentTypeListNew.add(paymentType.toUpperCase());
                //   }
                // }
                if (paymentType.toUpperCase() == "COUPON") {
                  salesMap["COUPON"] = couponDiscount;
                } else if (paymentType == "Online") {
                } else {
                  salesMap[paymentType.toUpperCase()] = parsedValue;
                }
                if (parsedValue > 0 &&
                    !paymentTypeList.contains(paymentType.toUpperCase())) {
                  if (paymentType == "Cash") {
                    salesMap["RECEIVABLE_AMOUNT"] = parsedValue;
                  }
                  if (paymentType != "Online") {
                    paymentTypeListNew.add(paymentType.toUpperCase());
                  }
                }
              }
            } else {
              String selectedType = selectedPaymentTypes.first.toUpperCase();

              for (var type in ["CASH", "CREDIT", "CARD", "COUPON"]) {
                // salesMap[type] = (type == selectedType) ? salesDetailsGrandTotal-(lostAgreementGrandTotal + returnAgreementGrandTotal) : 0;
                if (fromWhere == "PHONE_ORDER" &&
                    salesDetailsGrandTotal - bankTransferAmount > 0) {
                  salesMap[type] = (type == selectedType)
                      ? salesDetailsGrandTotal - bankTransferAmount
                      : 0;
                  if (type == "CASH") {
                    // salesMap["RECEIVABLE_AMOUNT"]=salesDetailsGrandTotal-(lostAgreementGrandTotal + returnAgreementGrandTotal);
                    salesMap["RECEIVABLE_AMOUNT"] = salesDetailsGrandTotal;
                  }
                } else {
                  salesMap[type] =
                      (type == selectedType) ? salesDetailsGrandTotal : 0;
                  if (type == "CASH") {
                    // salesMap["RECEIVABLE_AMOUNT"]=salesDetailsGrandTotal-(lostAgreementGrandTotal + returnAgreementGrandTotal);
                    salesMap["RECEIVABLE_AMOUNT"] = salesDetailsGrandTotal;
                  }
                }
              }
              // paymentTypeList.add(selectedType);
              paymentTypeListNew.add(selectedType);
            }
          } else {
            for (var paymentType in selectedPaymentTypes) {
              String textValue = paymentControllers[paymentType]?.text ?? '0';
              double parsedValue =
                  textValue.trim().isEmpty ? 0.0 : double.parse(textValue);
              if (paymentType.toUpperCase() == "COUPON") {
                paymentTypeListNew.add("COUPON");
                salesMap[paymentType.toUpperCase()] =
                    parsedValue * customerData.customerPrice;
                // salesMap['COUPON_ID'] = couponIDController.text;
                // salesMap['COUPON_NAME'] = couponNameController.text;
                // salesMap['COUPON_COUNT'] = parsedValue;
                // salesMap['COUPON_LEAF_PRICE'] = double.parse(couponLeafPriceController.text);
                // salesMap['COUPON_LEAF_ALL_SOLD_TOTAL'] = (parsedValue * double.parse(couponLeafPriceController.text));
              }
            }
          }
        }
      } else {
        // if(cancelAgreementGrandTotal<0){
        //   salesMap["CASH"] = cancelAgreementGrandTotal.abs();
        //   paymentTypeListNew.add("CASH");
        // }
      }
      // Add COUPON to payment type if coupons are used
      if (totalCouponsCount > 0 && !paymentTypeListNew.contains("COUPON")) {
        paymentTypeListNew.add("COUPON");
      }

      // salesMap["PAYMENT_TYPE"] = paymentTypeListNew;
      if (selectedPaymentTypes.contains("Online")) {
        double bankAmt = selectedPaymentTypes.length == 1
            ? salesDetailsGrandTotal
            : (double.tryParse(paymentControllers["Online"]?.text ?? "0") ??
                0.0);
        salesMap["BANK_AMOUNT"] = bankAmt;
        salesMap["BANK_TYPE"] = {"TYPE": bankTransferTypeNew ?? ""};
        if (!paymentTypeListNew.contains("ONLINE")) {
          paymentTypeListNew.add("ONLINE");
        }
      }
      if (selectedPaymentTypes.contains("Card")) {
        salesMap["CARD_TYPE"] = {"TYPE": cardTypeNew ?? ""};
      }
      salesMap["PAYMENT_TYPE"] = paymentTypeListNew;

      if (fromWhere == "SALES" || fromWhere == "DRIVER") {
        salesMap["ADDED_TYPE"] = 'DSR';
      } else {
        salesMap["ADDED_TYPE"] = 'NIL';
      }

      extraAgreementMap["PAYMENT_TYPE"] = paymentTypeList;
      returnAgreementMap["PAYMENT_TYPE"] = paymentTypeList;
      lostAgreementMap["PAYMENT_TYPE"] = paymentTypeList;
      cancelAgreementMap["PAYMENT_TYPE"] = paymentTypeList;
      // Base sales data

      await populateBaseSalesData(salesMap, userData, customerData, key);

      await processPetBottles(
          salesMap, customerData, key, fromWhere, phoneOrderId);
      await processExtraAgreement(context, salesMap, extraAgreementMap,
          customerData, key, userData, fromWhere, phoneOrderId);
      await processReturnAgreement(
        salesMap,
        returnAgreementMap,
        customerData,
        key,
        userData,
        fromWhere,
        phoneOrderId,
        callType,
        ticketData,
      );

      Map<String, dynamic> couponMap = {};
      for (var coupon in couponsDataList.where((item) => item.isSelected)) {
        couponMap[coupon.couponName] = createCouponMap(
          coupon,
          // customerData.route,
          billRoute,
          key,
          customerData.customerTaxCategory!,
        );
      }

      salesMap["COUPON_DATA"] = couponMap;
      if (couponMap.isNotEmpty) {
        salesMap["COUPON_BOOK"] = "YES";
      } else {
        salesMap["COUPON_BOOK"] = "NO";
      }
      salesMap["COUPON_AMOUNT"] = couponsDataList
          .where((item) => item.isSelected)
          .fold(
              0.0,
              (total, product) =>
                  total + (product.couponPrice * product.selectedQuantity));

      // Check if couponsDataList has any selected coupon with a cooler product
      bool hasCoolerCoupon = couponsDataList.any(
        (coupon) =>
            coupon.isSelected &&
            hasCoolerProductInCoupon(coupon.couponProducts),
      );

      if (hasCoolerCoupon) {
        print("Has Cooler Coupon: $hasCoolerCoupon");

        // await fetchCoolerCouponDetails(couponsDataList);
      }

      // NEW MULTI–COUPON DATA SAVING
      // salesMap["COUPON_AMOUNT"] = couponDiscount;
      salesMap["COUPON_DETAILS"] = selectedCoupons.map((c) {
        return {
          "coupon_id": c.couponId,
          "coupon_name": c.couponName,
          "leaf_count": c.leafCount,
          "leaf_price": c.leafPrice,
          "redeemed_count": c.redeemedCount,
          "total_amount": c.redeemedCount * c.leafPrice,
          'isCustomerCoupon': c.isCustomerCoupon
        };
      }).toList();

      int totalRedeemedQty = selectedCoupons.fold(
        0,
        (sum, c) => sum + c.redeemedCount,
      );

      salesMap["NUMBER_OF_COUPONS"] = totalRedeemedQty;
      if (isCancelAgreement == "YES") {
        // print("👉 lostDepositQuantity        : $lostDepositQuantity");
        // print("👉 fiveGallonLostDeposit      : $fiveGallonLostDeposit");
        // print("👉 fiveGallonLostFacility     : $fiveGallonLostFacility");
        // print("👉 getSelectedLostAgreementItems():");
        // for (var item in getSelectedLostAgreementItems()) {
        //   print("   - ${item.productName} | salesCount = ${item.salesCount}");
        // }

        // bool hasLostItems = getSelectedLostAgreementItems()
        //         .any((item) => item.salesCount > 0) ||
        //     lostDepositQuantity != 0;
        bool hasLostItems = getSelectedLostAgreementItems()
                .any((item) => item.salesCount > 0) ||
            fiveGallonLostDeposit != 0 ||
            fiveGallonLostFacility != 0;

        if (hasLostItems) {
          print("entered totttttttttttt $cancelAgreementGrandTotal");
          double finalAmountForDB = cancelAgreementGrandTotal;
          double lostAmount = cancelAgreementLostGrandTotal;
          if (callType == "LostAdjustment" &&
              cancelAgreementDepositReturnAmount < 0) {
            double normalAmount = cancelAgreementDepositReturnAmount;
            double adjustedAmount = -(cancelledDepositFiveGallon *
                customerData.fiveGallonBottle.depositPrice);
            finalAmountForDB = adjustedAmount;

            print(" LostAdjustment detected:");
            print("   Normal amount (before): $normalAmount");
            print("   Adjusted amount (after): $finalAmountForDB");

            cancelAgreementMap['GRAND_TOTAL'] = finalAmountForDB;
            cancelAgreementMap['RETURN_AMOUNT'] = finalAmountForDB;
            cancelAgreementMap['TOTAL_BILL_AMOUNT'] = finalAmountForDB;
            cancelAgreementMap['CANCELLED_AMOUNT'] = finalAmountForDB;
            cancelAgreementMap['TOTAL_PRICE'] = finalAmountForDB;

            salesMap['GRAND_TOTAL'] = finalAmountForDB;
            salesMap['RETURN_AMOUNT'] = finalAmountForDB;
            salesMap['TOTAL_BILL_AMOUNT'] = finalAmountForDB;
            salesMap['TOTAL_PRICE'] = finalAmountForDB;
          } else {
            print("Normal lost adjustment - Amount: $finalAmountForDB");
            print("new liost : $lostAmount");

            salesMap['GRAND_TOTAL'] = finalAmountForDB;
            salesMap['TOTAL_BILL_AMOUNT'] = finalAmountForDB;
            salesMap['TOTAL_SALES_AMOUNT'] = finalAmountForDB;
            if (finalAmountForDB < 0) {
              salesMap['RETURN_AMOUNT'] = finalAmountForDB;
            } else {
              salesMap['RETURN_AMOUNT'] = 0;
            }
          }

          salesMap['LOST_AMOUNT'] = lostAmount;
          if (finalAmountForDB > 0) {
            salesMap['CASH'] = finalAmountForDB;
          }

          // if (cancelAgreementGrandTotal > 0) {
          //   salesMap['CASH'] = cancelAgreementGrandTotal;
          // }

          await processCancelWithLostAgreement(db, salesMap, cancelAgreementMap,
              customerData, key, userData, fromWhere, phoneOrderId);
          // await processCancelWithoutLostAgreement( salesMap, cancelAgreementMap, customerData, key, userData,fromWhere,phoneOrderId);

          if (callType != null) {
            await processLostAgreementAdjustment(
              salesMap,
              lostAgreementMap,
              customerData,
              key,
              userData,
              fromWhere,
              phoneOrderId,
              "LOST_AND_CANCEL",
              "LOST_WITH_CANCEL",
            );
          }
        } else {
          print(" LOST SECTION SKIPPED — Reason: hasLostItems = FALSE");
          salesMap["AGREEMENTS"] = [
            "CANCELLED",
          ];
          salesMap["AGREEMENTS_ID"] = [
            "Cl$key",
          ];
          cancelAgreementMap['RETURN_AMOUNT'] =
              cancelAgreementDepositReturnAmount;
          salesMap['RETURN_AMOUNT'] = cancelAgreementDepositReturnAmount;
          salesMap['TOTAL_BILL_AMOUNT'] = cancelAgreementGrandTotal;
          cancelAgreementMap['GRAND_TOTAL'] = 0;
          salesMap['GRAND_TOTAL'] = 0;
          await processCancelWithoutLostAgreement(salesMap, cancelAgreementMap,
              customerData, key, userData, fromWhere, phoneOrderId);
          salesMap["PRODUCTS"] = productsMapToBills;
        }
      } else {
        await processLostAgreement(
          salesMap,
          lostAgreementMap,
          customerData,
          key,
          userData,
          fromWhere,
          phoneOrderId,
          "LOST",
          "LOST_ONLY",
        );
      }

      ///

      List<String> productCategories = [];
      int petBottleFocCount = 0;
      if (salesMap["PRODUCTS"] != null && salesMap["PRODUCTS"] is Map) {
        final products = Map<String, dynamic>.from(salesMap["PRODUCTS"]);

        for (var entry in products.entries) {
          final productName = entry.key;
          final productData = Map<String, dynamic>.from(entry.value);

          if (productName.trim().isNotEmpty) {
            productCategories.add(productName.trim());
          }

          /// ✅ PET BOTTLE FOC COUNT LOGIC
          if ((productData["CATEGORY"] == "Pet Bottles") &&
              ((productData["FOC"] ?? 0) > 0)) {
            petBottleFocCount += (productData["FOC"] ?? 0) as int;
          }
        }
      }
      if (salesMap["COUPON_DATA"] != null && salesMap["COUPON_DATA"] is Map) {
        final coupons = Map<String, dynamic>.from(salesMap["COUPON_DATA"]);

        for (var entry in coupons.entries) {
          final couponName = entry.key;

          if (couponName.trim().isNotEmpty) {
            productCategories.add(couponName.trim());
          }
        }
      }
      if ((salesMap["FILLED_FIVE_GALLON_BOTTLE"] ?? 0) > 0) {
        productCategories.add("FILLED_FIVE_GALLON_BOTTLE");
      }
      productCategories = productCategories.toSet().toList();
      salesMap["PRODUCT_CATEGORIES"] = productCategories;
      salesMap["PRODUCT_COUNT"] = productCategories.length;
      salesMap["PET_BOTTLE_FOC_COUNT"] = petBottleFocCount;

      print("FINAL PRODUCT_CATEGORIES: $productCategories");

      ///
      print("${customerData.route}_$key" '  KFKRFRFRJFRF ');

      // String routeNumberForBill = customerData.route;
      String routeNumberForBill = billRoute;
      String regionIdForBill = customerData.regionId;
      String regionNameForBill = customerData.region;

      // ─── DEBUG: initial values from customerData ───
      print("=== SHIFT_LOCATION BILL DEBUG START ===");
      print("fromShiftLocation: $fromShiftLocation");
      print("ticketData: $ticketData");
      print("ticketData?.callType: ${ticketData?.callType}");
      print("customerData.route (initial): ${customerData.route}");
      print("customerData.regionId (initial): ${customerData.regionId}");
      print("customerData.region (initial): ${customerData.region}");
      print("ticketData?.shiftedRoute: ${ticketData?.shiftedRoute}");
      print("ticketData?.shiftedRouteId: ${ticketData?.shiftedRouteId}");
      print("ticketData?.shiftedRegion: ${ticketData?.shiftedRegion}");
      print("ticketData?.shiftedRegionId: ${ticketData?.shiftedRegionId}");
      print(
          "ticketData?.shiftedBuildingName: ${ticketData?.shiftedBuildingName}");
      print("ticketData?.shiftedLocation: ${ticketData?.shiftedLocation}");
      print(
          "ticketData?.shiftedDeliveryDay: ${ticketData?.shiftedDeliveryDay}");
      // ──────────────────────────────────────────────

      if (callType == "PRODUCT RETURN" && ticketData != null) {
        routeNumberForBill = ticketData.assignedRoute;
        print(
            "Using PRODUCT RETURN assigned route for bill: $routeNumberForBill");
        if (ticketData.assignedRegionId != null) {
          regionIdForBill = ticketData.assignedRegionId!;
          print("Using PRODUCT RETURN assigned region ID: $regionIdForBill");
        }
        if (ticketData.assignedRegion != null) {
          regionNameForBill = ticketData.assignedRegion!;
          print(
              "Using PRODUCT RETURN assigned region name: $regionNameForBill");
        }
      } else if (ticketData != null) {
        if (ticketData.callType == "SHIFT_LOCATION") {
          print("--- Entering SHIFT_LOCATION route override block ---");
          if (ticketData.shiftedRoute != null) {
            routeNumberForBill = ticketData.shiftedRoute!;
            print(
                "Using SHIFT_LOCATION shifted route for bill: $routeNumberForBill");
          } else {
            print(
                "⚠️ shiftedRoute is NULL — using customerData.route: $routeNumberForBill");
          }
          if (ticketData.shiftedRegionId != null) {
            regionIdForBill = ticketData.shiftedRegionId!;
            print("Using SHIFT_LOCATION shifted region ID: $regionIdForBill");
          } else {
            print(
                "⚠️ shiftedRegionId is NULL — using customerData.regionId: $regionIdForBill");
          }
          if (ticketData.shiftedRegion != null) {
            regionNameForBill = ticketData.shiftedRegion!;
            print(
                "Using SHIFT_LOCATION shifted region name: $regionNameForBill");
          } else {
            print(
                "⚠️ shiftedRegion is NULL — using customerData.region: $regionNameForBill");
          }
        } else if (ticketData.callType == "NEW_CONNECTION") {
          routeNumberForBill = ticketData.routeNumber;
          print("Using NEW_CONNECTION route for bill: $routeNumberForBill");
          regionIdForBill = ticketData.regionId;
          print("Using NEW_CONNECTION region ID: $regionIdForBill");
          regionNameForBill = ticketData.region;
          print("Using NEW_CONNECTION region name: $regionNameForBill");
        }
      } else {
        print(
            "⚠️ ticketData is NULL — all bill fields taken from customerData");
      }

      // ─── DEBUG: final values going into BILLS ───
      print("--- Final values before BILLS write ---");
      print("routeNumberForBill: $routeNumberForBill");
      print("regionIdForBill: $regionIdForBill");
      print("regionNameForBill: $regionNameForBill");
      print("BILL docId will be: ${customerData.route}_$key");
      print("=== SHIFT_LOCATION BILL DEBUG END ===");
      // ────────────────────────────────────────────

      salesMap["ROUTE_NUMBER"] = routeNumberForBill;
      salesMap["REGION_ID"] = regionIdForBill;
      salesMap["REGION"] = regionNameForBill;

      // salesMap["ROUTE_NUMBER"] = routeNumberForBill;
      salesMap["BILL_ID"] = "${billRoute}_$key";
      ///
      // String newCustomerStatus = customerData.customerStatus ?? "INACTIVE";
      // if (newCustomerStatus != "ACTIVE") {
      //   newCustomerStatus = "ACTIVE";
      //   print(
      //       "✅ Customer status changed to ACTIVE for customer: ${customerData.customerId}");
      // }
      print("📌 cancelAgreementMap: $cancelAgreementMap");

      String newCustomerStatus = customerData.customerStatus ?? "INACTIVE";

      if (isCancelAgreement != "YES") {
        // Map is empty of actual cancellation
        if (newCustomerStatus != "ACTIVE") {
          newCustomerStatus = "ACTIVE";

          print(
            "✅ Customer status changed to ACTIVE: ${customerData.customerId}",
          );
        }
      } else {
        // Map has actual cancellation
        if (customerData.customerStatus == "ACTIVE") {
          newCustomerStatus = "INACTIVE";

          print(
            "✅ Customer was ACTIVE, changed to INACTIVE: ${customerData.customerId}",
          );
        }
      }
      salesMap["CUSTOMER_STATUS"] = newCustomerStatus;
      print("efjnhjfbvhf" + newCustomerStatus);

      // Ensure M_FOC_BOTTLES is set before saving (final check)
      // if ((customerData.approvedMarketingFocBottles ?? 0) > 0) {
      //   soldMfocBottles = customerData.approvedMarketingFocBottles ?? 0;
      //   salesMap["M_FOC_BOTTLES"] = soldMfocBottles;
      //   print(
      //       "✅ Final check - Setting M_FOC_BOTTLES before DB save: $soldMfocBottles");
      // }
      // Ensure the 'Coupon cooler' product is removed from the Tax Invoice products map
      print(productsMapToBills as Map<String, dynamic>);
      productsMapToBills.removeWhere((key, value) {
        String pId = value['PRODUCT_ID']?.toString() ?? "";
        String pName = value['NAME']?.toString().toLowerCase().trim() ?? "";
        return pId == "1774249286458" ||
            (pName.contains("cooler") && pName.contains("coupon"));
      });
      salesMap["PRODUCTS"] = productsMapToBills;

      if (!salesMap.containsKey("JOINED_DATE") || salesMap["JOINED_DATE"] == null) {
        if (customerData.joinedDate != null) {
          salesMap["JOINED_DATE"] = Timestamp.fromDate(customerData.joinedDate!);
        } else if (customerData.customerJoinedDate != null) {
          salesMap["JOINED_DATE"] = Timestamp.fromDate(customerData.customerJoinedDate!);
        } else {
          salesMap["JOINED_DATE"] = Timestamp.fromDate(DateTime.now());
        }
      }

      await db
          .collection("BILLS")
          .doc("${billRoute}_$key")
          .set(salesMap);
      await db
          .collection("STOCK_TRANSFER")
          .doc("${billRoute}_$key")
          .set(salesMap);
      await db
          .collection("TRANSACTIONS")
          .doc("${billRoute}_$key")
          .set(salesMap, SetOptions(merge: true));
      //sins
      // update coupon book new added to customer
      // Check existing customer coupons to decide full store vs partial update
      final existingCouponIds =
          customerCouponList.map((c) => c.couponId).toSet();

      // Track updated totalLeaf values so the redemption block uses correct values
      Map<String, int> updatedTotalLeafMap = {};

      Map<String, dynamic> couponBookDate = {};

      for (var coupon in getSelectedCouponItems()) {
        if (existingCouponIds.contains(coupon.couponId)) {
          log("Existing coupon — add new leafCount to existing totals ${coupon.couponName}");
          // Existing coupon — add new leafCount to existing totals
          final existing = customerCouponList
              .firstWhere((c) => c.couponId == coupon.couponId);
          final int newTotalLeaf = (existing.totalLeaf +
                  (coupon.leafCount * coupon.selectedQuantity))
              .toInt();
          final int newCurrentStock = (existing.currentStock +
                  (coupon.leafCount * coupon.selectedQuantity))
              .toInt();
          updatedTotalLeafMap[coupon.couponId] = newTotalLeaf;
          couponBookDate[coupon.couponId] = {
            'TOTAL_LEAF': newTotalLeaf,
            'CURRENT_STOCK': newCurrentStock,
          };
        } else {
          print(
              "NEW COUPON STCOK ${coupon.leafCount} ${coupon.selectedQuantity}");
          // New coupon — store the full map
          int totalLeaf = (coupon.leafCount * coupon.selectedQuantity).toInt();
          updatedTotalLeafMap[coupon.couponId] = totalLeaf;
          couponBookDate[coupon.couponId] = {
            'BOTTLE_COUNT': coupon.numberOfBottles,
            'COUPON_ID': coupon.couponId,
            'COUPON_IMAGE': coupon.couponImage,
            'COUPON_LEAF_CALCULATION_PRICE': coupon.couponOfferPrice,
            'COUPON_PRICE': coupon.couponPrice,
            'DESCRIPTION': coupon.description,
            'LEAF_COUNT': coupon.leafCount,
            'TOTAL_LEAF': totalLeaf,
            'CURRENT_STOCK': totalLeaf,
            'NAME': coupon.couponName,
            'REGION': coupon.region,
            'REGION_ID': coupon.regionId,
            'SERIAL_NUMBER': coupon.serialNumber,
            'SYMBOL': coupon.symbol,
            'NUMBER_OF_BOTTLES': coupon.numberOfBottles,
            'OFFER': coupon.couponOfferPrice,
            'PRICE': coupon.couponPrice,
            'OFFER_PRICE': coupon.couponOfferPrice,
            'IMAGE_URL': coupon.couponImage,
            'USED_LEAF_COUNT': 0,
          };
        }
      }
      // Add coupons to COUPONS subcollection
      for (var entry in couponBookDate.entries) {
        await db
            .collection("CUSTOMERS")
            .doc(customerData.customerId)
            .collection("COUPONS")
            .doc(entry.key)
            .set(entry.value, SetOptions(merge: true));
      }

      //if payment type contains coupon and only for customer coupon selected
      if (selectedPaymentTypes.contains("Coupon") &&
          selectedCoupons.any((c) => c.isCustomerCoupon)) {
        //bills fetch - aggregate redeemed_count per coupon from all past bills
        final billsSnapshot = await db
            .collection("BILLS")
            .where("CUSTOMER_ID", isEqualTo: customerData.customerId)
            .get();
        log("leaf count increasing and total bils getted ${billsSnapshot.docs.length}");
        // Aggregate redeemed_count per coupon_id from COUPON_DETAILS in all bills
        Map<String, int> couponRedeemedSumMap = {};
        for (final billDoc in billsSnapshot.docs) {
          final billData = billDoc.data();
          final couponDetails = billData["COUPON_DETAILS"] as List<dynamic>?;
          if (couponDetails != null) {
            for (final detail in couponDetails) {
              if (detail is Map<String, dynamic>) {
                final isCustomerCoupon =
                    detail["isCustomerCoupon"] as bool? ?? false;
                if (!isCustomerCoupon) continue;
                final couponId = detail["coupon_id"] as String?;
                final redeemedCount =
                    (detail["redeemed_count"] as num?)?.toInt() ?? 0;
                if (couponId != null) {
                  couponRedeemedSumMap[couponId] =
                      (couponRedeemedSumMap[couponId] ?? 0) + redeemedCount;
                }
              }
            }
          }
        }

        log("Total selectedCoupons: ${selectedCoupons.length}, customerCoupons: ${selectedCoupons.where((c) => c.isCustomerCoupon).length}");
        for (final c in selectedCoupons) {
          log("  -> ${c.couponName} (id: ${c.couponId}, isCustomerCoupon: ${c.isCustomerCoupon})");
        }

        for (final c in selectedCoupons.where((c) => c.isCustomerCoupon)) {
          // Total redeemed from all bills (includes the current bill already saved)
          int totalRedeemed = couponRedeemedSumMap[c.couponId] ?? 0;
          // Use updated totalLeaf if this coupon was also added in this sale, otherwise use original
          int effectiveTotalLeaf =
              updatedTotalLeafMap[c.couponId] ?? c.totalLeaf;
          // CURRENT_STOCK = effectiveTotalLeaf - totalRedeemed
          int newCurrentStock = effectiveTotalLeaf - totalRedeemed;
          if (newCurrentStock < 0) newCurrentStock = 0;

          log("Coupon ${c.couponName}: effectiveTotalLeaf=$effectiveTotalLeaf (original=${c.totalLeaf}), totalRedeemed=$totalRedeemed, newCurrentStock=$newCurrentStock");

          await db
              .collection("CUSTOMERS")
              .doc(customerData.customerId)
              .collection("COUPONS")
              .doc(c.couponId)
              .set({
            'CURRENT_STOCK': newCurrentStock,
          }, SetOptions(merge: true));
        }
      }

      for (var coupon in couponsDataList.where((item) => item.isSelected)) {
        final couponData = createCouponMap(
          coupon,
          // customerData.route,
          billRoute,
          key,
          customerData.customerTaxCategory!,
        );

        // Add extra customer fields
        couponData.addAll({
          "CUSTOMER_ID": customerData.customerId,
          "CUSTOMER_PHONE": customerData.customerPhone,
          "CUSTOMER_NAME": customerData.customerName,
          "CUSTOMER_CATEGORY": customerData.classification,
          "CUSTOMER_STATUS": customerData.customerStatus,
          // "ROUTE_NUMBER": customerData.route,
          "ROUTE_NUMBER": billRoute,
          "BUILDING_NAME": customerData.buildingName,
          "BUILDING_NUMBER": customerData.buildingNumber,
          "BUILDING_ID": customerData.buildingId,
          "BUILDING_LOCATION": customerData.buildingLocation,
          "CUSTOMER_PRICE": customerData.customerPrice,
          "DELIVERY_DAY": customerData.serviceDay,
          "REGION": customerData.region,
          "REGION_ID": customerData.regionId,
          "ROOM_NUMBER": customerData.roomNumber,
          "SECTION": customerData.section,
          "FLOOR": customerData.floor,
          "CREDIT_CUSTOMER": customerData.isCreditCustomer,
          "APPROVED_CREDIT_CUSTOMER": customerData.approvedCreditCustomer,
          "ADDED_TIME": DateTime.now(),
          "ADDED_BY_ID": userData["userId"] ?? "",
          "ADDED_BY_NAME": userData["userName"] ?? "",
          "ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
          "ADDED_BY_DESIGNATION": (userData["job_role"] ?? "").toUpperCase(),
          "BILL_ID": "${billRoute}_$key",
        });

        // Unique document ID for each coupon
        String id = DateTime.now().millisecondsSinceEpoch.toString();
        final docId = "${id}_${coupon.couponId}";

        await db
            .collection("COUPON_PURCHASE_DETAILS")
            .doc(docId)
            .set(couponData, SetOptions(merge: true));
      }

      print(
          "dsr bottles count ${customerData.dsrBottles}  $extraFiveGallonDepositQty $extraFiveGallonFacilityQty $totalReturnBottles $totalLostBottles");
      print("totalDsrBottles $totalDsrBottles");

      Map<String, dynamic> customerUpdateMap = {
        'LAST_SERVICE_DATE': DateTime.now(),
        "LAST_SERVICE_QUANTITY": totalDsrBottles,
        "CUSTOMER_STATUS": newCustomerStatus,
      };

      if (isCancelAgreement == "YES" || newCustomerStatus == "INACTIVE") {
        customerUpdateMap["INACTIVE_DATE"] = DateTime.now();
      }

      final int extraFoc = customerData.extraRequestedCount ?? 0;
      final int extraMfoc = customerData.extraRequestedMFOCCount ?? 0;

      if (extraFoc != 0 || extraMfoc != 0) {
        final DocumentSnapshot customerDoc =
            await db.collection("CUSTOMERS").doc(customerData.customerId).get();

        if (customerDoc.exists) {
          final Map<String, dynamic> latestData =
              customerDoc.data() as Map<String, dynamic>;

          if (extraFoc != 0) {
            final int currentApproved =
                (latestData['APPROVED_FOC_BOTTLES'] ?? 0) as int;

            customerUpdateMap.addAll({
              'EXTRA_FOC_REQUESTED': 0,
              'EXTRA_FOC_REQUEST_STATUS': 'NO',
              'APPROVED_FOC_BOTTLES': currentApproved + extraFoc,
            });
          }

          if (extraMfoc != 0) {
            final int currentApproved =
                (latestData['APPROVED_MARKETING_FOC_BOTTLES'] ?? 0) as int;

            customerUpdateMap.addAll({
              'EXTRA_MFOC_REQUESTED': 0,
              'EXTRA_MFOC_REQUEST_STATUS': 'NO',
              'APPROVED_MARKETING_FOC_BOTTLES': currentApproved + extraMfoc,
            });
          }
        }
      }

      String customerDocId = customerData.customerId;
      DocumentSnapshot customerDocCheck =
          await db.collection("CUSTOMERS").doc(customerDocId).get();
      if (!customerDocCheck.exists && customerData.enquiryId.isNotEmpty) {
        final enquiryDocCheck =
            await db.collection("CUSTOMERS").doc(customerData.enquiryId).get();
        if (enquiryDocCheck.exists) {
          customerDocId = customerData.enquiryId;
          customerDocCheck = enquiryDocCheck;
        }
      }

      String enquiryStatus = "FALSE";
      if (customerDocCheck.exists) {
        final customerDocData =
            customerDocCheck.data() as Map<String, dynamic>?;
        if (customerDocData != null) {
          final currentStatus = customerDocData["IS_NEW_CUSTOMER_ENQUIRY"];
          if (currentStatus == "FALSE" || currentStatus == "NO") {
            enquiryStatus = "NO";
          }
        }
      }
      customerUpdateMap["IS_NEW_CUSTOMER_ENQUIRY"] = enquiryStatus;

      // Only record REACTIVE_DATE if the customer was INACTIVE prior to making this sale
      if (newCustomerStatus == "ACTIVE") {
        final Map<String, dynamic>? customerDocData = customerDocCheck.exists
            ? customerDocCheck.data() as Map<String, dynamic>?
            : null;
        final currentDocStatus = customerDocData != null
            ? (customerDocData["CUSTOMER_STATUS"] ?? "").toString().trim().toUpperCase()
            : "";
        bool wasInactive = customerData.customerStatus.trim().toUpperCase() == "INACTIVE" ||
            customerData.dbStatus.trim().toUpperCase() == "INACTIVE" ||
            currentDocStatus == "INACTIVE";

        if (wasInactive) {
          customerUpdateMap["REACTIVE_DATE"] = DateTime.now();
        }
      }

      await db
          .collection("CUSTOMERS")
          .doc(customerDocId)
          .update(customerUpdateMap);

      if (customerData.enquiryId.isNotEmpty) {
        await db
            .collection("ENQUIRIES")
            .doc(customerData.enquiryId)
            .set({"IS_NEW_CUSTOMER_ENQUIRY": "FALSE"}, SetOptions(merge: true));
      }

      updateCustomerProducts(
        customerData,
        key,
      );
      buildingSearchClear();

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      updateHomeDate(DateFormat('E,dd MMM').format(day), day);
      String routeIdString = userData["routeId"] ?? "";
      String loginUserId = userData["userId"] ?? "";
      print("route id   : $routeIdString");
      removeCustomerFromFilter(customerData.customerId);

      // String routeForStockCalculation = customerData.route;
      String routeForStockCalculation = billRoute;
      print(routeForStockCalculation);
      print("routeForStockCalculation");
      if (callType == "PRODUCT RETURN" && ticketData != null) {
        routeForStockCalculation = ticketData.assignedRoute;
      }
      if (ticketData != null) {
        if (ticketData.callType == "SHIFT_LOCATION") {
          if (ticketData.shiftedRoute != null) {
            print("11111");
            print(ticketData.shiftedRoute);
            print(ticketData.callType);
            routeForStockCalculation = ticketData.shiftedRoute!;
          }
        } else if (ticketData.callType == "NEW_CONNECTION") {
          print("2222222222");
          print(ticketData.routeNumber);
          print(ticketData.callType);
          routeForStockCalculation = ticketData.routeNumber;
        }
      }

      print("routeForStockCalculation : $routeForStockCalculation");
      // await processStockOperations("${customerData.route}_$key", routeIdString, userData["regionId"] ?? "", customerData.route);
      // fetchSaleBuildings("pending",firstDate,endDate,routeIdString,userData["route"] ?? "",userData["regionId"] ?? "",userData["section"] ?? "",);
      if (userData["job_role"] == "Sales Executive") {
        await db
            .collection("STOCKS")
            .doc(loginUserId)
            .collection("STOCK_TRANSFER")
            .doc("${billRoute}_$key")
            .set(salesMap);
        salesExecutiveProvider.updateFiveGallonStock(
          loginUserId: loginUserId,
          billId: "${customerData.route}_$key",
        );
      } else {
        await db
            .collection("STOCKS")
            .doc(routeIdString)
            .collection("STOCK_TRANSFER")
            .doc("${billRoute}_$key")
            .set(salesMap);
        print(
            '$routeIdString --- ${userData["regionId"]} ---gggggggllllll-- $routeForStockCalculation ${customerData.route}_$key');
        print(
          userData["userId"] ?? "",
        );

        await decrementInStocks(
          routeIdString,
          userData["regionId"] ?? "",
          routeForStockCalculation,
          "${billRoute}_$key",
          userData["userId"] ?? "",
          customerData,
          DateTime.now().toIso8601String(),
        );
      }

      // fetchCancelledForBuilding(firstDate,endDate,userData["route"] ?? "",userData["section"] ?? "",);
      // fetchRequiredBottlesForCompleteBuilding(firstDate,endDate,userData["route"] ?? "",userData["section"] ?? "");
      debugPrint(
          "Sales added successfully for customer: ${customerData.customerId}");
      loadingSales(false);
      isSaleInProgress = false;
      notifyListeners();
    } catch (e, stackTrace) {
      debugPrint("Error adding daily sales: $e");
      debugPrint("StackTrace: $stackTrace");
      loadingSales(false);
      isSaleInProgress = false;
      notifyListeners();
      if (context.mounted) {
        Navigator.of(context, rootNavigator: true).pop();
      }
        // rethrow;
    }
  }

  void removeCustomerFromFilter(String customerId) {
    print("🗑️ removeCustomerFromFilter called for: $customerId");
    if (filterSalesBuildingsData == null) {
      print("❌ filterSalesBuildingsData is NULL, cannot remove customer.");
      return;
    }

    final currentData = filterSalesBuildingsData!;
    bool found = false;

    final updatedBuildings = Map<String, Building>.from(currentData.buildings);

    for (final entry in currentData.buildings.entries) {
      final building = entry.value;
      final updatedFloors = Map<String, Floor>.from(building.floors);

      for (final floorEntry in building.floors.entries) {
        final floor = floorEntry.value;

        // Debug: Check if customer exists in this floor
        // bool exists = floor.enquiries.any((e) => e.customerId == customerId);
        // if (exists) print("  ✅ Found customer in Building: ${building.name}, Floor: ${floor.name}");

        final newEnquiries =
            floor.enquiries.where((e) => e.customerId != customerId).toList();

        if (newEnquiries.length != floor.enquiries.length) {
          print("  ✅ Removed customer from ${floor.name} in ${building.name}");
          found = true;
          if (newEnquiries.isEmpty) {
            updatedFloors.remove(floorEntry.key);
          } else {
            updatedFloors[floorEntry.key] =
                floor.copyWith(enquiries: newEnquiries);
          }
        }
      }

      if (updatedFloors.isEmpty) {
        updatedBuildings.remove(entry.key);
      } else {
        updatedBuildings[entry.key] = building.copyWith(floors: updatedFloors);
      }

      if (found) break; // Stop after finding one match
    }

    if (found) {
      filterSalesBuildingsData =
          currentData.copyWith(buildings: updatedBuildings);

      // Also update the source of truth salesBuildingsData to prevent reappearance
      if (salesBuildingsData != null) {
        // If no search is active, we can simply sync the main data with the filtered data
        if (searchQuery == null || searchQuery!.isEmpty) {
          salesBuildingsData = filterSalesBuildingsData;
        }
        // TODO: If search is active, we should also remove from salesBuildingsData
        // For now, we rely on the next fetch to sync them if search is cleared.
      }

      notifyListeners();
    }
  }

  Future<void> populateBaseSalesData(
      Map<String, dynamic> salesMap,
      Map<String, dynamic> userData,
      CustomerDetailsModel customerData,
      String key)
  async {
    // Helper: Add value only if the key does NOT already exist
    void safeAdd(String k, dynamic v) {
      if (!salesMap.containsKey(k)) {
        salesMap[k] = v;
      } else if (k == "M_FOC_BOTTLES") {
        // Always update M_FOC_BOTTLES if value > 0, even if key exists (to fix cases where it was set to 0)
        if (v > 0) {
          salesMap[k] = v;
        }
      }
    }

    double grandTotalAmount = salesDetailsGrandTotal;
    safeAdd("INITIAL_DSR_BOTTLES", customerData.dsrBottles);

    // Always initialize M-FOC from approvedMarketingFocBottles (no user input, like FOC)
    // soldMfocBottles = customerData.approvedMarketingFocBottles ?? 0;

    if (dsrSaleCount + soldFocBottles + soldMfocBottles > 0) {
      safeAdd("FILLED_FIVE_GALLON_BOTTLE", dsrSaleCount);
      String couponText = paymentControllers['Coupon']?.text ?? '';
      double parsedCoupon = double.tryParse(couponText.trim()) ?? 0.0;
      int totalCouponUnits = selectedCoupons.fold(
        0,
        (sum, item) => sum + item.redeemedCount,
      );

      safeAdd(
        'FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL',
        customerData.customerTaxCategory == "INCLUDING"
            ? (customerData.customerPrice) * (dsrSaleCount - totalCouponUnits)
            : ((customerData.customerPrice) *
                    (dsrSaleCount - totalCouponUnits)) *
                1.05,
      );

      safeAdd("FOC_BOTTLES", soldFocBottles);
      safeAdd("M_FOC_BOTTLES", soldMfocBottles);
      // Add Marketing FOC bottles if available
      if ((customerData.approvedMarketingFocBottles ?? 0) > 0) {
        safeAdd("APPROVED_MARKETING_FOC_BOTTLES",
            customerData.approvedMarketingFocBottles);
      }
    } else {
      safeAdd("DSR_BOTTLES", 0);

      safeAdd(
        "CONSUMPTION_STATUS",
        updateConsumptionStatus(
          customerData.fiveGallonBottle.deposit +
              customerData.fiveGallonBottle.facility,
          dsrSaleCount,
        ),
      );

      safeAdd("FILLED_FIVE_GALLON_BOTTLE", 0);
      safeAdd("FOC_BOTTLES", 0);
      // Always set M-FOC from approvedMarketingFocBottles (no user input, like FOC)
      safeAdd("M_FOC_BOTTLES", 0);
      // Add Marketing FOC bottles if available even in else block
      if ((customerData.approvedMarketingFocBottles ?? 0) > 0) {
        safeAdd("APPROVED_MARKETING_FOC_BOTTLES",
            customerData.approvedMarketingFocBottles);
      }
    }

    // Always ensure M_FOC_BOTTLES is added if approvedMarketingFocBottles > 0
    // if ((customerData.approvedMarketingFocBottles ?? 0) > 0) {
    //   soldMfocBottles = customerData.approvedMarketingFocBottles ?? 0;
    //   safeAdd("M_FOC_BOTTLES", soldMfocBottles);
    // }

    // Base user + bill details
    safeAdd("ADDED_BY_ID", userData["userId"] ?? "");
    safeAdd("ADDED_BY_NAME", userData["userName"] ?? "");
    safeAdd("ADDED_BY_PHONE", userData["phoneNumber"] ?? "");
    safeAdd("ADDED_BY_DESIGNATION", (userData["job_role"] ?? "").toUpperCase());
    safeAdd("STATUS", "COMPLETED");
    safeAdd("BILL_ID", "${customerData.route}_$key");
    safeAdd("LAST_SERVICE_QUANTITY", dsrSaleCount);
    safeAdd(
        "RETURN_BOTTLES",
        (int.tryParse(returnDsrCt.text) ?? 0) +
            (int.tryParse(focSelectedCountCT.text) ?? 0));

    print(
        '${(int.tryParse(returnDsrCt.text) ?? 0) + (int.tryParse(focSelectedCountCT.text) ?? 0)} kMKRFMRKFR ');

    int totalRedeemedQty = selectedCoupons.fold(
      0,
      (sum, c) => sum + c.redeemedCount,
    );

    salesMap["NUMBER_OF_COUPONS"] = totalRedeemedQty;
    salesMap["COUPON_COUNT"] = totalRedeemedQty;

// Store coupon discount = qty × customer water price
    double couponDiscount = totalRedeemedQty * customerData.customerPrice;
    salesMap["COUPON"] = couponDiscount;

    safeAdd("TOTAL_FIVE_GALLON_BOTTLE_PRICE",
        customerData.customerPrice * dsrSaleCount);
    safeAdd("CUSTOMER_ID", customerData.customerId);
    safeAdd("CUSTOMER_PHONE", customerData.customerPhone);
    safeAdd("CUSTOMER_NAME", customerData.customerName);
    safeAdd("CUSTOMER_CATEGORY", customerData.classification);
    safeAdd("CUSTOMER_STATUS", customerData.customerStatus);
    safeAdd("ROUTE_NUMBER", customerData.route);
    safeAdd("BUILDING_NAME", customerData.buildingName);
    safeAdd("BUILDING_NUMBER", customerData.buildingNumber);
    safeAdd("BUILDING_ID", customerData.buildingId);
    safeAdd("BUILDING_LOCATION", customerData.buildingLocation);
    safeAdd("CUSTOMER_PRICE", customerData.customerPrice);
    safeAdd("DELIVERY_DAY", customerData.serviceDay);
    safeAdd("REGION", customerData.region);
    safeAdd("REGION_ID", customerData.regionId);
    safeAdd("ROOM_NUMBER", customerData.roomNumber);
    safeAdd("SECTION", customerData.section);
    safeAdd("FLOOR", customerData.floor);
    safeAdd("CUSTOMER_CODE", customerData.customerCode);

    // Fetch customer JOINED_DATE and referral data from CUSTOMERS collection
    dynamic custJoinedDate;
    String customerDocId = customerData.customerId.trim();
    if (customerDocId.isEmpty && customerData.enquiryId.trim().isNotEmpty) {
      customerDocId = customerData.enquiryId.trim();
    }
    if (customerDocId.isNotEmpty) {
      try {
        DocumentSnapshot custDoc =
            await db.collection("CUSTOMERS").doc(customerDocId).get();
        if (!custDoc.exists && customerData.enquiryId.trim().isNotEmpty) {
          final enqCustDoc = await db
              .collection("CUSTOMERS")
              .doc(customerData.enquiryId.trim())
              .get();
          if (enqCustDoc.exists) {
            custDoc = enqCustDoc;
          }
        }
        if (custDoc.exists && custDoc.data() != null) {
          final cData = custDoc.data() as Map<String, dynamic>;
          if (cData["JOINED_DATE"] != null) {
            custJoinedDate = cData["JOINED_DATE"];
          } else if (cData["CUSTOMER_JOINED_DATE"] != null) {
            custJoinedDate = cData["CUSTOMER_JOINED_DATE"];
          }

          // Referral fields: take ADDED_BY_NAME as REFERAL_BY_NAME and ADDED_ADMIN_TYPE as REFERAL_BY_STAFF_TYPE
          String refName = (cData["REFERAL_BY_NAME"] ?? "").toString().trim();
          if (refName.isEmpty) {
            refName = (cData["ADDED_BY_NAME"] ?? "").toString().trim();
          }

          String refStaffType = (cData["REFERAL_BY_STAFF_TYPE"] ?? "").toString().trim();
          if (refStaffType.isEmpty) {
            refStaffType = (cData["ADDED_ADMIN_TYPE"] ?? "").toString().trim();
          }

          if (refName.isNotEmpty) {
            salesMap["REFERAL_BY_NAME"] = refName;
          }
          if (refStaffType.isNotEmpty) {
            salesMap["REFERAL_BY_STAFF_TYPE"] = refStaffType;
          }

          String refCode = (cData["REFERRAL_CODE"] ?? "").toString().trim();
          if (refCode.isNotEmpty && refCode.toLowerCase() != "company") {
            salesMap["REFERRAL_CODE"] = refCode;
          }

          print("DEBUG: Normal sale bill referral from CUSTOMERS: NAME=${salesMap["REFERAL_BY_NAME"]}, TYPE=${salesMap["REFERAL_BY_STAFF_TYPE"]}");
        }
      } catch (e) {
        print("Error fetching customer data in populateBaseSalesData: $e");
      }
    }

    // Fallbacks from in-memory customerData if not already set from Firestore
    if (!salesMap.containsKey("REFERAL_BY_NAME") || (salesMap["REFERAL_BY_NAME"] ?? "").toString().trim().isEmpty) {
      String refName = customerData.referralByName.trim();
      if (refName.isEmpty) {
        refName = customerData.addedByName.trim();
      }
      if (refName.isNotEmpty) {
        salesMap["REFERAL_BY_NAME"] = refName;
      }
    }

    if (!salesMap.containsKey("REFERAL_BY_STAFF_TYPE") || (salesMap["REFERAL_BY_STAFF_TYPE"] ?? "").toString().trim().isEmpty) {
      String refStaffType = customerData.referralByStaffType.trim();
      if (refStaffType.isEmpty) {
        refStaffType = (customerData.addedByType ?? "").trim();
      }
      if (refStaffType.isNotEmpty) {
        salesMap["REFERAL_BY_STAFF_TYPE"] = refStaffType;
      }
    }

    if (!salesMap.containsKey("REFERRAL_CODE") &&
        customerData.referralCode.trim().isNotEmpty &&
        customerData.referralCode.trim().toLowerCase() != "company") {
      salesMap["REFERRAL_CODE"] = customerData.referralCode.trim();
    }

    if (custJoinedDate == null && customerData.joinedDate != null) {
      custJoinedDate = Timestamp.fromDate(customerData.joinedDate!);
    }
    if (custJoinedDate == null && customerData.customerJoinedDate != null) {
      custJoinedDate = Timestamp.fromDate(customerData.customerJoinedDate!);
    }
    if (custJoinedDate == null) {
      custJoinedDate = Timestamp.fromDate(DateTime.now());
    }

    if (custJoinedDate is DateTime) {
      custJoinedDate = Timestamp.fromDate(custJoinedDate);
    } else if (custJoinedDate is int) {
      custJoinedDate = Timestamp.fromMillisecondsSinceEpoch(custJoinedDate);
    } else if (custJoinedDate is String) {
      final parsed = DateTime.tryParse(custJoinedDate);
      if (parsed != null) {
        custJoinedDate = Timestamp.fromDate(parsed);
      }
    }

    salesMap["JOINED_DATE"] = custJoinedDate;
    salesMap["CUSTOMER_JOINED_DATE"] = custJoinedDate;
    safeAdd("CUSTOMER_CREATED_DATE", custJoinedDate);
    safeAdd("CREDIT_CUSTOMER", customerData.isCreditCustomer);
    safeAdd("APPROVED_CREDIT_CUSTOMER", customerData.approvedCreditCustomer);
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
    safeAdd("ADDED_BY_DATE", addedDate);
    safeAdd("ADDED_BY_DATE_MILLIS", DateTime.now().millisecondsSinceEpoch);
    safeAdd("GRAND_TOTAL", grandTotalAmount);
    safeAdd("TOTAL_BILL_AMOUNT", salesDetailsGrandTotal);
    safeAdd("BILL_TYPE", "SALE");

    // SM data (if available)
    final smData = await fetchSMSharedPrefs();
    if (smData['SM_userId'] != null) {
      safeAdd("SM_ADDED_BY_ID", smData["SM_userId"] ?? "");
      safeAdd("SM_ADDED_BY_NAME", smData["SM_userName"] ?? "");
      safeAdd("SM_ADDED_BY_PHONE", smData["SM_phoneNumber"] ?? "");
      safeAdd("SM_ADDED_BY_DESIGNATION",
          (smData["SM_job_role"] ?? "").toUpperCase());
      safeAdd("SM_SECTION", smData["SM_section"] ?? "");
    }
  }

  Future<void> processExtraAgreement(
      BuildContext context,
      Map<String, dynamic> salesMap,
      Map<String, dynamic> extraAgreementMap,
      CustomerDetailsModel customerData,
      String key,
      Map<String, dynamic> userData,
      String fromWhere,
      String phoneOrderId)
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'processExtraAgreement',
    );
    String billRoute = customerData.route.trim();
    if (fromWhere == "PHONE_ORDER") {
      final loggedRoute = (userData["route"] ?? "").toString().trim();
      if (loggedRoute.isNotEmpty && loggedRoute != billRoute) {
        billRoute = loggedRoute;
      }
    }
    print("DEBUG: processExtraAgreement called for Bill $key");
    print("DEBUG: processExtraAgreement called for Bill $key");
    Map<String, dynamic> updateExtraFiveGallonBottleMap = {};
    Map<String, dynamic> extraProductsMap = {};
    int cpIndex = 0;
    int baseTime = DateTime.now().millisecondsSinceEpoch;

    bool hasCoolerCoupon = couponsDataList
        .where((coupon) => coupon.isSelected)
        .any((coupon) => coupon.couponProducts.isNotEmpty);
    print("DEBUG: hasCoolerCoupon identified = $hasCoolerCoupon");

    if (hasCoolerCoupon) {
      final selectedCouponsWithProducts = couponsDataList
          .where((c) => c.isSelected && c.couponProducts.isNotEmpty)
          .toList();

      for (var coupon in selectedCouponsWithProducts) {
        final couponProducts = coupon.couponProducts;

        couponProducts.forEach((productId, productData) {
          final pd = productData as Map<String, dynamic>;
          final productKey = "${baseTime}_cp_$cpIndex";
          final double itemPrice = coupon.couponPrice > 0
              ? coupon.couponPrice.toDouble()
              : ((pd['PRICE'] as num?)?.toDouble() ?? 0.0);

          extraProductsMap[productKey] = {
            "AGREEMENT_TYPE": "EXTRA",
            "BILL_ID": "${billRoute}_$key",
            "CATEGORY": pd['CATEGORY'] ?? '',
            "IMAGE_URL": '',
            "NAME": pd['NAME'] ?? '',
            "PLAN": "Sale",
            "PRICE": itemPrice,
            "PRODUCT_ID": pd['PRODUCT_ID'] ?? '',
            "PRODUCT_VAT_AMOUNT_TOTAL": itemPrice,
            "QUANTITY": pd['QUANTITY'] ?? 1,
            "RETURN_PRODUCT_ID": pd['RETURN_PRODUCT_ID'] ?? '',
            "PRODUCT_STATUS": "COUPON_PRODUCT",
            "COUPON_ID": coupon.couponId,
            "COUPON_PRICE": coupon.couponPrice.toDouble(),
          };
          cpIndex++;
        });
      }

      this.isCoolerAdded = true;
      extraGrandTotal();
    }

    if (selectedSaleAgreements.contains(AgreementType.extra) ||
        (customerData.extraRequestedCount ?? 0) > 0 ||
        (customerData.extraRequestedMFOCCount ?? 0) > 0 ||
        hasCoolerCoupon) {
      salesMap["AGREEMENTS"] = ["EXTRA"];
      salesMap["AGREEMENTS_ID"] = ["Ex$key"];

      // if ((customerData.extraRequestedCount ?? 0) > 0 ||
      //     (customerData.extraRequestedMFOCCount ?? 0) > 0) {
      //   salesMap['RETURN_BOTTLES'] =
      //       int.parse(salesMap['RETURN_BOTTLES'].toString()) +
      //           (soldMFocBottles -
      //               (customerData.extraRequestedMFOCCount ?? 0)) +
      //           (soldFocBottles - (customerData.extraRequestedCount ?? 0));
      // }
    }
    //
    int index = 0;
    // int baseTime = DateTime.now().millisecondsSinceEpoch;
    // This loop now picks up the Cooler because we set it to isSelected above!
    for (var accessory
        in getSelectedExtraAgreementItems().where((item) => item.isSelected)) {
      String productKey = "${baseTime}_$index";
      extraProductsMap[productKey] = createProductMap(
        "EXTRA",
        accessory,
        billRoute,
        key,
        customerData.customerTaxCategory!,
      );
      index++;
    }

    // 4. TRIGGER RECORDING IF COOLER OR EXTRAS EXIST
    if (selectedSaleAgreements.contains(AgreementType.extra) ||
        extraProductsMap.isNotEmpty ||
        (customerData.extraRequestedCount ?? 0) > 0 ||
        (customerData.extraRequestedMFOCCount ?? 0) > 0 ||
        hasCoolerCoupon) {
      salesMap["AGREEMENTS"] = ["EXTRA"];
      salesMap["AGREEMENTS_ID"] = ["Ex$key"];

      print("DEBUG: Calling createAgreement for Extra record.");
      double actualDepositPrice = (extraFiveGallonDepositQty > 0 && extraFiveGallonTotalPrice > 0)
          ? (extraFiveGallonTotalPrice / extraFiveGallonDepositQty)
          : (customerData.fiveGallonBottle.depositPrice > 0
              ? customerData.fiveGallonBottle.depositPrice
              : 20.0);

      updateFiveGallonBottle(
        updateExtraFiveGallonBottleMap,
        extraFiveGallonDepositQty,
        extraFiveGallonFacilityQty,
        extraAgreementGrandTotal,
        true,
        depositPrice: actualDepositPrice,
      );
      await createAgreement(
          salesMap,
          extraAgreementMap,
          updateExtraFiveGallonBottleMap,
          extraProductsMap,
          customerData,
          key,
          userData,
          "EXTRA",
          "Ex$key",
          "Ex",
          fromWhere,
          phoneOrderId,
          extraAgreementGrandTotal,
          depositPrice: actualDepositPrice);

      // Signal that an agreement has been generated so the UI shows the document.
      isCoolerAdded = true;
      notifyAgreementPdf(true);
      _verifyAgreementSaved(
        "Ex$key",
        context,
        routeNumber: billRoute,
        customerId: customerData.customerId,
        customerName: customerData.customerName,
        billId: "${customerData.route}_$key",
        fromWhere: fromWhere,
      );
    }

    if (fromWhere == "PHONE_ORDER" && extraProductsMap.isNotEmpty) {
      await db
          .collection("PHONE_ORDERS")
          .doc(phoneOrderId)
          .update({"PRODUCTS": extraProductsMap});
      session.trackUpdate('PHONE_ORDERS', 'doc');
    }

    // ADD TO GLOBAL BILL MAP (Filter out the 'Coupon cooler' product to avoid listing it on the Tax Invoice)
    extraProductsMap.forEach((key, value) {
      final pName = value['NAME'].toString().toLowerCase().trim();
      if (value['PRODUCT_ID'] != "1774249286458" &&
          !(pName.contains("cooler") && pName.contains("coupon"))) {
        productsMapToBills[key] = value;
      }
    });
    print(
        "DEBUG: processExtraAgreement finished. Products: ${extraProductsMap.keys}");
    print(
        "DEBUG: processExtraAgreement finished. updateExtraFiveGallonBottleMap: $updateExtraFiveGallonBottleMap");
    session.end();
  }

  Future<void> processReturnAgreement(
    Map<String, dynamic> salesMap,
    Map<String, dynamic> returnAgreementMap,
    CustomerDetailsModel customerData,
    String key,
    Map<String, dynamic> userData,
    String fromWhere,
    String phoneOrderId,
    String? callType,
    TicketModelSm? ticketData,
  )
  async {
    String billRoute = customerData.route.trim();
    if (fromWhere == "PHONE_ORDER") {
      final loggedRoute = (userData["route"] ?? "").toString().trim();
      if (loggedRoute.isNotEmpty && loggedRoute != billRoute) {
        billRoute = loggedRoute;
      }
    }
    Map<String, dynamic> updateReturnFiveGallonBottleMap = {};
    Map<String, dynamic> returnProductsMap = {};
    if (selectedSaleAgreements.contains(AgreementType.returnAgreement)) {
      print("return agreement called");
      print("return agreement called FROM$fromWhere");
      salesMap["SERVICE_PICK_UP"] = "NO";
      returnAgreementMap["SERVICE_PICK_UP"] = "NO";
      salesMap["AGREEMENTS"] = ["RETURN"];
      salesMap["AGREEMENTS_ID"] = ["Rt$key"];
      int index = 0;
      int baseTime = DateTime.now().millisecondsSinceEpoch;
      for (var accessory in getSelectedReturnAgreementItems()
          .where((item) => item.salesCount > 0)) {
        String productKey = "${baseTime}_$index";
        returnProductsMap[productKey] = createProductMap("RETURN", accessory,
            billRoute, key, customerData.customerTaxCategory!,
            isReturn: true);
        index++;
      }

      updateFiveGallonBottle(
        updateReturnFiveGallonBottleMap,
        fiveGallonReturnDeposit,
        fiveGallonReturnFacility,
        returnFiveGallonTotalPrice,
        false,
        focReturn: fiveGallonReturnFoc,
      );

      // salesMap["PRODUCTS"]=returnProductsMap;
      await createAgreement(
        salesMap,
        returnAgreementMap,
        updateReturnFiveGallonBottleMap,
        returnProductsMap,
        customerData,
        key,
        userData,
        "RETURN",
        "Rt$key",
        "Rt",
        fromWhere,
        phoneOrderId,
        returnAgreementGrandTotal,
        callType: callType,
        ticketData: ticketData,
      );
      // if ((updateReturnFiveGallonBottleMap.isNotEmpty || returnProductsMap.isNotEmpty) && customerData.customerId.isNotEmpty) {
      //
      // }

      productsMapToBills.addAll(returnProductsMap);
    }
  }

  Future<void> processPetBottles(
      Map<String, dynamic> salesMap,
      CustomerDetailsModel customerData,
      String key,
      String fromWhere,
      String phoneOrderId)
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'processPetBottles',
    );
    print(salesMap as Map<String, dynamic>);
    print("salesMap as  Map<String, dynamic>");
    Map<String, dynamic> productsMap = {};
    var selectedPetBottles = petBottlesWithTissueList
        .where((e) => e.salesCount > 0)
        .toSet()
        .toList();
    int index = 0;
    int baseTime = DateTime.now().millisecondsSinceEpoch;
    for (var product in selectedPetBottles) {
      // String productKey = "${baseTime}_$index";
      productsMap[product.productName] = createProductMap(
        "NIL",
        product,
        customerData.route,
        key,
        customerData.customerTaxCategory!,
      );
      index++;
    }

    // ── Add approved FOC items (price = 0) to the bill ─────────────────────
    final focPetBottles =
        petBottlesWithTissueList.where((e) => e.focCount > 0).toList();
    for (var product in focPetBottles) {
      print("jjjigyuhghjgjhbjhbjh");
      print(product.price);
      print(" product.price");
      // String productKey = "${baseTime}_foc_$index";
      String productKey = product.productName;
      productsMap[productKey] = {
        'AGREEMENT_TYPE': 'FOC',
        'BILL_ID': "${customerData.route}_$key",
        'PRODUCT_ID': product.productId,
        'NAME': product.productName,
        'IMAGE_URL': product.productImage,
        'PRICE': product.price,
        'FOC': product.focCount,
        'FOC_QUANTITY': product.focCount,
        'QUANTITY': product.salesCount,
        'PLAN': product.plans,
        'CATEGORY': product.productCategory,
        'PRODUCT_VAT_AMOUNT_TOTAL': 0,
        'RETURN_PRODUCT_ID': product.returnProductId,
        if (product.piecesCount != null) 'PIECES_COUNT': product.piecesCount,
      };
      index++;
    }
    // ───────────────────────────────────────────────────────────────────────

    // for (var accessory in getSelectedExtraAgreementItems().where((item) => item.isSelected)) {
    //   productsMap[accessory.productName] = createProductMap(accessory, customerData.route, key);
    // }

    if (productsMap.isNotEmpty) {
      // salesMap["PRODUCTS"] = productsMap;
      if (fromWhere == "PHONE_ORDER") {
        await db
            .collection("PHONE_ORDERS")
            .doc(phoneOrderId)
            .update({"PRODUCTS": productsMap});
        session.trackUpdate('PHONE_ORDERS', 'doc');
      }
      await db
          .collection("CUSTOMERS")
          .doc(customerData.customerId)
          .set({"PRODUCTS": productsMap}, SetOptions(merge: true));
      session.trackWrite('CUSTOMERS', 'doc');
    }
    salesMap["PRODUCTS"] = productsMap;
    productsMapToBills.addAll(productsMap);
  }

  Future<void> processCancelWithLostAgreement(
      FirebaseFirestore db,
      Map<String, dynamic> salesMap,
      Map<String, dynamic> cancelAgreementMap,
      CustomerDetailsModel customerData,
      String key,
      Map<String, dynamic> userData,
      String fromWhere,
      String phoneOrderId)
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'processCancelWithLostAgreement',
    );
    String billRoute = customerData.route.trim();
    if (fromWhere == "PHONE_ORDER") {
      final loggedRoute = (userData["route"] ?? "").toString().trim();
      if (loggedRoute.isNotEmpty && loggedRoute != billRoute) {
        billRoute = loggedRoute;
      }
    }
    print("processcancel with lost agreement called");
    salesMap["STATUS"] = "COMPLETED";

    // salesMap["RETURN_BOTTLES"] = customerData.dsrBottles-lostDepositQuantity;
    salesMap["RETURN_BOTTLES"] =
        (customerData.dsrBottles - lostDepositQuantity) + cancelledFocBottles;
    if (cancelledFocBottles > 0) {
      salesMap["CANCEL_FOC_BOTTLES"] = cancelledFocBottles;
      cancelAgreementMap["CANCEL_FOC_BOTTLES"] = cancelledFocBottles;
    }
    print(
        "return bottles in cancel with lost agreement  ${salesMap["RETURN_BOTTLES"]} ");

    Map<String, dynamic> cancelProductsMap = {};

    int index = 0;
    int baseTime = DateTime.now().millisecondsSinceEpoch;
    for (var accessory in cancelledAccessoriesList) {
      print("dfjfnifudnuivndiun ${accessory.productName}");
      String productKey = "${baseTime}_$index";
      cancelProductsMap[productKey] = createProductMap("CANCEL", accessory,
          billRoute, key, customerData.customerTaxCategory!,
          isCancel: true);
      index++;
    }
    productsMapToBills.addAll(cancelProductsMap);
    salesMap["PRODUCTS"] = productsMapToBills;
    final fiveGallonData = {
      "DEPOSIT_PRICE": customerData.fiveGallonBottle.depositPrice,
      "FACILITY_PRICE": customerData.fiveGallonBottle.facilityPrice,
      "DEPOSIT": cancelledDepositFiveGallon,
      "FACILITY": cancelledFacilityFiveGallon + cancelledFocBottles,
      "TOTAL_PRICE": cancelledFacilityFiveGallon *
          customerData.fiveGallonBottle.depositPrice,
      "TOTAL_COUNT": cancelledDepositFiveGallon + cancelledFacilityFiveGallon,
    };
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
    double finalReturnAmount =
        (salesMap['RETURN_AMOUNT'] ?? cancelAgreementDepositReturnAmount)
            .toDouble();
    double finalTotalBillAmount =
        (salesMap['TOTAL_BILL_AMOUNT'] ?? cancelAgreementGrandTotal).toDouble();
    cancelAgreementMap.addAll({
      "EMAIL_ID": customerData.email,
      "SALES_AMOUNT_TOTAL_ONLY": positiveOnlyGrandTotal,
      "PRODUCTS": cancelProductsMap,
      "PRODUCT_IDS": cancelProductsMap['PRODUCT_ID'],
      "FIVE_GALLON_BOTTLE": fiveGallonData,
      "BILL_ID": "${billRoute}_$key",
      "AGREEMENT_TYPE": "CANCEL",
      "DSR_BOTTLES": customerData.dsrBottles,
      "REQUIRED_BOTTLES": customerData.dsrBottles,
      "CUSTOMER_CATEGORY": customerData.classification,
      "CUSTOMER_ID": customerData.customerId,
      "CUSTOMER_NAME": customerData.customerName,
      "CUSTOMER_PHONE": customerData.customerPhone,
      "CUSTOMER_CODE": customerData.customerCode,
      if (customerData.createdAt != null) ...{
        "CUSTOMER_CREATED_DATE": Timestamp.fromDate(customerData.createdAt!),
      },
      "STREET": customerData.streetName,
      "BUILDING_NAME": customerData.buildingName,
      "BUILDING_NUMBER": customerData.buildingNumber,
      "BUILDING_ID": customerData.buildingId,
      "LANDMARK": customerData.landMark,
      "REGION_ID": customerData.regionId,
      "REGION": customerData.region,
      "FLOOR": customerData.floor,
      "ROOM_NUMBER": customerData.roomNumber,
      "ROUTE_NUMBER": billRoute,
      // "RETURN_AMOUNT": cancelAgreementDepositReturnAmount,
      "RETURN_AMOUNT": finalReturnAmount,
      "AGREEMENT_ID": "Cl$key",
      "ADDED_BY_ID": userData["userId"] ?? "",
      "ADDED_BY_NAME": userData["userName"] ?? "",
      "ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
      "ADDED_BY_DATE": addedDate,
      "ADDED_ADMIN_TYPE": (userData["job_role"] ?? "").toUpperCase(),
      "ADDED_BY_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
      "TOTAL_PRICE": cancelAgreementTotalAmount,
      // "TOTAL_BILL_AMOUNT": cancelAgreementGrandTotal,
      "TOTAL_BILL_AMOUNT": finalTotalBillAmount,
      "CANCELLED_REMARKS": cancelRemarkController.text,
      'SEARCHABLE_FIELD': generateSearchKeywords(
        customerData.customerName.toLowerCase() ?? '',
        customerData.customerPhone,
        customerData.customerId.toLowerCase(),
      ),
    });
    print("cancel total amount $cancelAgreementGrandTotal");
    await db.collection("CUSTOMERS").doc(customerData.customerId).update({
      "STATUS": "CANCEL",
      "CUSTOMER_STATUS": "CANCEL",
      "INACTIVE_DATE": DateTime.now(),
      "CANCELLED_REMARKS": cancelRemarkController.text,
      "ACTIVE_ACCESSORIES": cancelProductsMap,
    });
    session.trackUpdate('CUSTOMERS', 'doc');
    await db
        .collection("SERVICE_AGREEMENTS")
        .doc("Cl$key")
        .set(cancelAgreementMap);
    session.trackWrite('SERVICE_AGREEMENTS', 'doc');
    if (cancelledFocBottles > 0) {
      await updateCancelledFocBottlesInCollections(
        customerData.customerId,
        cancelledFocBottles,
      );
    }
    session.end();
  }

  Future<void> processCancelWithoutLostAgreement(
    Map<String, dynamic> salesMap,
    Map<String, dynamic> cancelAgreementMap,
    CustomerDetailsModel customerData,
    String key,
    Map<String, dynamic> userData,
    String fromWhere,
    String phoneOrderId,
  )
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'processCancelWithoutLostAgreement',
    );
    String billRoute = customerData.route.trim();
    if (fromWhere == "PHONE_ORDER") {
      final loggedRoute = (userData["route"] ?? "").toString().trim();
      if (loggedRoute.isNotEmpty && loggedRoute != billRoute) {
        billRoute = loggedRoute;
      }
    }
    try {
      salesMap["STATUS"] = "COMPLETED";
      if (cancelledFocBottles > 0) {
        salesMap["CANCEL_FOC_BOTTLES"] = cancelledFocBottles;
        cancelAgreementMap["CANCEL_FOC_BOTTLES"] = cancelledFocBottles;
      }
      Map<String, dynamic> activeProductsMap = {};
      // for (var accessory in getSelectedCancelAgreementItems(customerData)) {
      int index = 0;
      int baseTime = DateTime.now().millisecondsSinceEpoch;
      for (var accessory in cancelledAccessoriesList) {
        print("dfjfnifudnuivndiun ${accessory.productName}");
        String productKey = "${baseTime}_$index";
        activeProductsMap[productKey] = createProductMap("CANCEL", accessory,
            billRoute, key, customerData.customerTaxCategory!,
            isCancel: true);
        index++;
      }
      productsMapToBills.addAll(activeProductsMap);
      print("dfjfnifudnuivndiun $productsMapToBills");
      print("cancelfocccccccccccc $cancelledFocBottles");
      print(
          "return bottles minus part = ${(customerData.dsrBottles - lostDepositQuantity) + cancelledFocBottles}");

      Map<String, dynamic> fiveGallonData = {
        "DEPOSIT_PRICE": customerData.fiveGallonBottle.depositPrice,
        "FACILITY_PRICE": customerData.fiveGallonBottle.facilityPrice,
        "DEPOSIT": cancelledDepositFiveGallon,
        "FACILITY": cancelledFacilityFiveGallon + cancelledFocBottles,
        "TOTAL_PRICE": cancelledFacilityFiveGallon *
            customerData.fiveGallonBottle.depositPrice,
        "TOTAL_COUNT": cancelledDepositFiveGallon + cancelledFacilityFiveGallon,
        // "DEPOSIT_PRICE": customerData.fiveGallonBottle.depositPrice,
        // "FACILITY_PRICE": customerData.fiveGallonBottle.facilityPrice,
        // "DEPOSIT": customerData.fiveGallonBottle.deposit,
        // "FACILITY": customerData.fiveGallonBottle.facility,
        // "TOTAL_PRICE": customerData.fiveGallonBottle.totalPrice,
        // "TOTAL_COUNT": customerData.fiveGallonBottle.totalCount,
      };

      salesMap.addAll({
        // "PRODUCTS": activeProductsMap,
        "FIVE_GALLON_BOTTLE": fiveGallonData,
        "BILL_ID": "${billRoute}_$key",
        "CANCELLED_AMOUNT": cancelAgreementGrandTotal,
        "TOTAL_PRICE": cancelAgreementGrandTotal,
        "TOTAL_BILL_AMOUNT": cancelAgreementGrandTotal,
        "AGREEMENT_TYPE": "CANCEL",
        // "DSR_BOTTLES": customerData.dsrBottles,
        "DSR_BOTTLES": 0,
        // "RETURN_BOTTLES": customerData.dsrBottles-lostDepositQuantity,
        "RETURN_BOTTLES": (customerData.dsrBottles - lostDepositQuantity) +
            cancelledFocBottles,
        "FILLED_FIVE_GALLON_BOTTLE": 0,
        "FOC_BOTTLES": soldFocBottles,
        "M_FOC_BOTTLES": soldMfocBottles,
        "CANCELLED_REMARKS": cancelRemarkController.text,
      });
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
      cancelAgreementMap.addAll({
        "EMAIL_ID": customerData.email,
        "PRODUCTS": activeProductsMap,
        "PRODUCT_IDS": activeProductsMap['PRODUCT_ID'],
        "FIVE_GALLON_BOTTLE": fiveGallonData,
        "BILL_ID": "${billRoute}_$key",
        "AGREEMENT_TYPE": "CANCEL",
        "DSR_BOTTLES": customerData.dsrBottles,
        "REQUIRED_BOTTLES": customerData.dsrBottles,
        "CUSTOMER_CATEGORY": customerData.classification,
        "CUSTOMER_ID": customerData.customerId,
        "CUSTOMER_NAME": customerData.customerName,
        "CUSTOMER_PHONE": customerData.customerPhone,
        "CUSTOMER_CODE": customerData.customerCode,
        "STREET": customerData.streetName,
        "BUILDING_NAME": customerData.buildingName,
        "BUILDING_NUMBER": customerData.buildingNumber,
        "BUILDING_ID": customerData.buildingId,
        "LANDMARK": customerData.landMark,
        "REGION_ID": customerData.regionId,
        "REGION": customerData.region,
        "FLOOR": customerData.floor,
        "ROUTE_NUMBER": billRoute,
        "ROOM_NUMBER": customerData.roomNumber,
        "ROUTE_NUMBER": billRoute,
        "RETURN_AMOUNT": cancelAgreementGrandTotal,
        "AGREEMENT_ID": "Cl$key",
        "ADDED_BY_ID": userData["userId"] ?? "",
        "ADDED_BY_NAME": userData["userName"] ?? "",
        "ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
        "ADDED_BY_DATE": addedDate,
        "ADDED_ADMIN_TYPE": (userData["job_role"] ?? "").toUpperCase(),
        "ADDED_BY_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
        "TOTAL_PRICE": cancelAgreementTotalAmount,
        "TOTAL_BILL_AMOUNT": cancelAgreementGrandTotal,
        "CANCELLED_AMOUNT": cancelAgreementGrandTotal,
        "CANCELLED_REMARKS": cancelRemarkController.text,
        'SEARCHABLE_FIELD': generateSearchKeywords(
          customerData.customerName.toLowerCase() ?? '',
          customerData.customerPhone,
          customerData.customerId.toLowerCase(),
        ),
      });
      print("DFNBVJWRBV " + customerData.customerId);
      final customerRef =
          db.collection("CUSTOMERS").doc(customerData.customerId);

      await customerRef.set(
        {
          "STATUS": "CANCEL",
          "CUSTOMER_STATUS": "INACTIVE",
          "INACTIVE_DATE": DateTime.now(),
          "CANCELLED_REMARKS": cancelRemarkController.text,
          "ACTIVE_ACCESSORIES": activeProductsMap,
        },
        SetOptions(merge: true),
      );
      session.trackWrite('CUSTOMERS', 'doc');

      print("Customer updated: ${customerData.customerId}");

      final updatedDoc = await customerRef.get();
      session.trackRead('CUSTOMERS', 'query', 1);

      await db
          .collection("SERVICE_AGREEMENTS")
          .doc("Cl$key")
          .set(cancelAgreementMap);
      session.trackWrite('SERVICE_AGREEMENTS', 'doc');
      if (cancelledFocBottles > 0) {
        await updateCancelledFocBottlesInCollections(
          customerData.customerId,
          cancelledFocBottles,
        );
      }
    } catch (e) {
      debugPrint("Error processing simple cancellation: $e");
      rethrow;
    }
  }

  Future<void> processLostAgreement(
    Map<String, dynamic> salesMap,
    Map<String, dynamic> lostAgreementMap,
    CustomerDetailsModel customerData,
    String key,
    Map<String, dynamic> userData,
    String fromWhere,
    String phoneOrderId,
    String agreementType,
    String agreements,
  )
  async {
    print("LOST ONLY  called with agreementType: $agreementType");
    String billRoute = customerData.route.trim();
    if (fromWhere == "PHONE_ORDER") {
      final loggedRoute = (userData["route"] ?? "").toString().trim();
      if (loggedRoute.isNotEmpty && loggedRoute != billRoute) {
        billRoute = loggedRoute;
      }
    }
    Map<String, dynamic> updateLostFiveGallonBottleMap = {};
    Map<String, dynamic> lostProductsMap = {};

    if (selectedSaleAgreements.contains(AgreementType.lost)) {
      int index = 0;
      int baseTime = DateTime.now().millisecondsSinceEpoch;
      if (agreements == "LOST_ONLY") {
        salesMap["AGREEMENTS"] = ["LOST"];
        salesMap["AGREEMENTS_ID"] = ["Lt$key"];
      } else {
        salesMap["AGREEMENTS"] = ["CANCELLED", "LOST"];
        lostAgreementMap["AGREEMENTS"] = ["CANCELLED", "LOST"];
        salesMap["AGREEMENTS_ID"] = ["Cl$key", "Lt$key"];
        lostAgreementMap["AGREEMENTS_ID"] = ["Cl$key", "Lt$key"];
      }

      for (var accessory in getSelectedLostAgreementItems()
          .where((item) => item.salesCount > 0)) {
        String productKey = "${baseTime}_$index";

        /// changed......
        // var productMap = createProductMap("LOST", accessory, customerData.route, key);
        // if (callType == "LostAdjustment") {
        //   productMap["PRICE"] = 0;
        // }
        // lostProductsMap[productKey] = productMap;
        // index++;

        // lostProductsMap[accessory.productName] = createProductMap("LOST",accessory, customerData.route, key);// old yaser code
        lostProductsMap[productKey] = createProductMap(
          "LOST",
          accessory,
          billRoute,
          key,
          customerData.customerTaxCategory!,
        );

        /// sreerag commented
        index++;
      }

      updateFiveGallonBottle(
        updateLostFiveGallonBottleMap,
        fiveGallonLostDeposit,
        fiveGallonLostFacility,
        lostFiveGallonTotalPrice,
        false,
      );

      productsMapToBills.addAll(lostProductsMap);
      await createAgreement(
          salesMap,
          lostAgreementMap,
          updateLostFiveGallonBottleMap,
          lostProductsMap,
          customerData,
          key,
          userData,
          agreementType,
          "Lt$key",
          "Lt",
          fromWhere,
          phoneOrderId,
          lostAgreementGrandTotal);
      // if ((updateLostFiveGallonBottleMap.isNotEmpty || lostProductsMap.isNotEmpty) && customerData.customerId.isNotEmpty) {
      //
      // }
    }
  }

  Future<void> processLostAgreementAdjustment(
    Map<String, dynamic> salesMap,
    Map<String, dynamic> lostAgreementMap,
    CustomerDetailsModel customerData,
    String key,
    Map<String, dynamic> userData,
    String fromWhere,
    String phoneOrderId,
    String agreementType,
    String agreements,
  )
  async {
    print("processLostAgreement called with agreementType: $agreementType");
    String billRoute = customerData.route.trim();
    if (fromWhere == "PHONE_ORDER") {
      final loggedRoute = (userData["route"] ?? "").toString().trim();
      if (loggedRoute.isNotEmpty && loggedRoute != billRoute) {
        billRoute = loggedRoute;
      }
    }
    Map<String, dynamic> updateLostFiveGallonBottleMap = {};
    Map<String, dynamic> lostProductsMap = {};
    Map<String, dynamic> lostProductsNotGiven = {};
    if (selectedSaleAgreements.contains(AgreementType.lost)) {
      int index = 0;
      int baseTime = DateTime.now().millisecondsSinceEpoch;

      if (agreements == "LOST_ONLY") {
        salesMap["AGREEMENTS"] = ["LOST"];
        salesMap["AGREEMENTS_ID"] = ["Lt$key"];
      } else {
        salesMap["AGREEMENTS"] = ["CANCELLED", "LOST"];
        lostAgreementMap["AGREEMENTS"] = ["CANCELLED", "LOST"];
        salesMap["AGREEMENTS_ID"] = ["Cl$key", "Lt$key"];
        lostAgreementMap["AGREEMENTS_ID"] = ["Cl$key", "Lt$key"];
      }

      for (var accessory in getSelectedLostAgreementItems()
          .where((item) => item.salesCount > 0)) {
        String productKey = "${baseTime}_$index";

        var productMap = createProductMap(
          "LOST",
          accessory,
          billRoute,
          key,
          customerData.customerTaxCategory!,
        );
        final int typedQty = accessory.salesCount;
        productMap["LOST_QUANTITY"] = typedQty;
        productMap["PRICE"] = accessory.price;
        productMap["PRODUCT_VAT_AMOUNT_TOTAL"] = 0;

        lostProductsMap[productKey] = productMap;
        index++;
      }

      if (inHandFiveGallonQty > 0) {
        String fiveGallonId = fiveGallonList.isNotEmpty
            ? fiveGallonList.first.productId
            : 'FIVE_GALLON';

        lostProductsNotGiven["FIVE_GALLON"] = {
          "PRODUCT_ID": fiveGallonId,
          "PRODUCT_NAME": "Five Gallon Bottle",
          "QUANTITY": inHandFiveGallonQty,
          "FACILITY_QUANTITY": fiveGallonLostFacility,
          "NOT_GIVEN_QUANTITY":
              (fiveGallonLostFacility - inHandFiveGallonQty) < 0
                  ? 0
                  : (fiveGallonLostFacility - inHandFiveGallonQty),
          "PRICE": customerData.fiveGallonBottle.depositPrice,
        };
      }

      inHandProductQty.forEach((productId, qty) {
        if (qty > 0) {
          final product = cancelledAccessoriesList.firstWhere(
            (item) => item.productId == productId,
            orElse: () => ProductsModel(
                productId: productId,
                productName: "",
                price: 0,
                originalPrice: 0),
          );
          int facilityQty = product.salesCount ?? 0;

          lostProductsNotGiven[productId] = {
            "PRODUCT_ID": productId,
            "PRODUCT_NAME": product.productName,
            "FACILITY_QUANTITY": facilityQty,
            "NOT_GIVEN_QUANTITY":
                (facilityQty - qty) < 0 ? 0 : (facilityQty - qty),
            "QUANTITY": qty,
            "PRICE": product.price,
          };
        }
      });

      updateFiveGallonBottleForAdjustment(
        updateLostFiveGallonBottleMap,
        fiveGallonLostDeposit,
        fiveGallonLostFacility,
        false,
      );

      productsMapToBills.addAll(lostProductsMap);
      double lostAmount = cancelAgreementLostGrandTotal;
      lostAgreementMap['GRAND_TOTAL'] = lostAmount;
      lostAgreementMap['TOTAL_BILL_AMOUNT'] = lostAmount;
      lostAgreementMap['TOTAL_PRICE'] = lostAmount;
      lostAgreementMap["LOST_PRODUCTS_NOT_GIVEN"] = lostProductsNotGiven;
      print(" Lost amount set: $lostAmount");
      await createAgreementForLostAdjustment(
        salesMap,
        lostAgreementMap,
        updateLostFiveGallonBottleMap,
        lostProductsMap,
        customerData,
        key,
        userData,
        fromWhere,
        phoneOrderId,
      );
    }
  }

  Future<void> updateCancelledFocBottlesInCollections(
    String customerId,
    int cancelledFocCount,
  ) async {
    if (cancelledFocCount <= 0) return;

    final session = FirestoreLogger.I.startSession(
      functionName: 'updateCancelledFocBottlesInCollections',
    );

    try {
      await db.collection("CUSTOMERS").doc(customerId).set({
        'APPROVED_FOC_BOTTLES': cancelledFocCount,
      }, SetOptions(merge: true));
      session.trackWrite('CUSTOMERS', 'doc');

      // await db.collection("ENQUIRIES").doc(customerId).set({
      //   'APPROVED_FOC_BOTTLES': cancelledFocCount,
      // }, SetOptions(merge: true));

      final focRequestsQuery = await db
          .collection("FOC_REQUESTS")
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .get();
      session.trackRead('FOC_REQUESTS', 'query', focRequestsQuery.docs.length);

      for (var doc in focRequestsQuery.docs) {
        await db.collection("FOC_REQUESTS").doc(doc.id).set({
          'APPROVED_FOC_BOTTLES': cancelledFocCount,
        }, SetOptions(merge: true));
      }
      session.trackWrite('FOC_REQUESTS', 'doc', focRequestsQuery.docs.length);
    } catch (e) {
      print("Error updating FOC bottles: $e");
    } finally {
      session.end();
    }
  }

  Map<String, dynamic> createProductMap(String agreementType, dynamic item,
      String route, String key, String taxCategory,
      {bool isReturn = false, bool isCancel = false}) {
    print("isCancel : $isCancel");
    print("item.productId,,,,,,,,,,,,,,,, : ${item.returnProductId}");
    String effectiveTaxCategory = taxCategory;
    if (item is ProductModel && item.taxType.isNotEmpty) {
      effectiveTaxCategory = item.taxType;
    }
    return {
      'AGREEMENT_TYPE': agreementType,
      'BILL_ID': "${route}_$key",
      'PRODUCT_ID': item.productId,
      'NAME': item.productName,
      'IMAGE_URL': item.productImage,
      // 'PRICE': isReturn ? 0 : item.price,
      'PRICE': isReturn
          ? 0
          : (effectiveTaxCategory != "INCLUDING" && item.salesCount > 0)
          ? item.price * item.salesCount * 1.05
          : item.price,
      // 'PRODUCT_VAT_AMOUNT_TOTAL': taxCategory == "INCLUDING"
      'PRODUCT_VAT_AMOUNT_TOTAL': effectiveTaxCategory == "INCLUDING"
          ? (isReturn ? 0 : item.price) * item.salesCount
          : ((isReturn ? 0 : item.price) * item.salesCount) * 1.05,
      'PRODUCT_VAT_CATEGORY': effectiveTaxCategory,
      if (isReturn) 'ORIGINAL_PRICE': item.price,
      // 'QUANTITY': isCancel? item.quantity:item.salesCount,
      'QUANTITY': item.salesCount,
      'PLAN': item.plans,
      'CATEGORY': item.productCategory ?? item.productCategory,
      'RETURN_PRODUCT_ID': item.returnProductId,
      if (item is ProductModel && item.piecesCount != null)
        'PIECES_COUNT': item.piecesCount,
      if (item is ProductsModel && item.piecesCount != null)
        'PIECES_COUNT': item.piecesCount,
    };
  }

  Map<String, dynamic> createCouponMap(
    dynamic item,
    String route,
    String key,
    String taxCategory,
  ) {
    int quantity = 1;
    if (item is CouponDetailsModel) {
      quantity = item.selectedQuantity;
    }
    return {
      'BILL_ID': "${route}_$key",
      'COUPON_ID': item.couponId,
      'PRODUCT_ID': item.couponId,
      'NAME': item.couponName,
      'PRICE': item.couponPrice,
      'OFFER_PRICE': item.couponOfferPrice,
      'IMAGE_URL': item.couponImage,
      'REGION': item.region,
      'REGION_ID': item.regionId,
      'SYMBOL': item.symbol,
      'NUMBER_OF_BOTTLES': item.numberOfBottles,
      'OFFER': item.couponOfferPrice,
      'COUPON_VAT_AMOUNT_TOTAL': taxCategory == "INCLUDING"
          ? (item.couponPrice * quantity)
          : (item.couponPrice * quantity) * 1.05,
      'QUANTITY': quantity,
      "LEAF_COUNT": item.leafCount,
    };
  }

  // void updateFiveGallonBottle(Map<String, dynamic> updateMap, int deposit,
  //     int facility, double totalPrice, bool isIncrement) {
  //   final incrementValue = isIncrement ? 1 : -1;
  //
  //   if (deposit != 0) {
  //     updateMap['FIVE_GALLON_BOTTLE.DEPOSIT'] =
  //         FieldValue.increment(deposit * incrementValue);
  //   }
  //   if (facility != 0) {
  //     updateMap['FIVE_GALLON_BOTTLE.FACILITY'] =
  //         FieldValue.increment(facility * incrementValue);
  //   }
  //   if (totalPrice != 0) {
  //     updateMap['FIVE_GALLON_BOTTLE.TOTAL_PRICE'] =
  //         FieldValue.increment(totalPrice * incrementValue);
  //   }
  //   if (deposit != 0 || facility != 0) {
  //     updateMap['FIVE_GALLON_BOTTLE.TOTAL_COUNT'] =
  //         FieldValue.increment((deposit + facility) * incrementValue);
  //   }
  // }

  Map<String, dynamic> expandDottedMap(Map<String, dynamic> source) {
    Map<String, dynamic> result = {};
    source.forEach((key, value) {
      if (key.contains('.')) {
        final parts = key.split('.');
        Map<String, dynamic> current = result;
        for (int i = 0; i < parts.length - 1; i++) {
          current = current.putIfAbsent(parts[i], () => <String, dynamic>{})
              as Map<String, dynamic>;
        }
        current[parts.last] = value;
      } else {
        result[key] = value;
      }
    });
    return result;
  }

  void updateFiveGallonBottle(
    Map<String, dynamic> updateMap,
    int deposit,
    int facility,
    double totalPrice,
    bool isIncrement, {
    int focReturn = 0,
    double? depositPrice,
  }) {
    final incrementValue = isIncrement ? 1 : -1;
    // if (callType == "LostAdjustment") {
    //   deposit = 0;
    //   facility = 0;
    //   totalPrice = 0;
    // }
    if (deposit != 0) {
      updateMap['FIVE_GALLON_BOTTLE.DEPOSIT'] =
          FieldValue.increment(deposit * incrementValue);
      if (depositPrice != null && depositPrice > 0) {
        String priceKey = depositPrice
            .toStringAsFixed(depositPrice.truncateToDouble() == depositPrice ? 0 : 2);
        updateMap['DEPOSIT_HOLDINGS.$priceKey.unitPrice'] = depositPrice;
        updateMap['DEPOSIT_HOLDINGS.$priceKey.quantity'] =
            FieldValue.increment(deposit * incrementValue);
        updateMap['DEPOSIT_HOLDINGS.$priceKey.totalAmount'] =
            FieldValue.increment((deposit * depositPrice) * incrementValue);
      }
    }
    if (facility != 0) {
      updateMap['FIVE_GALLON_BOTTLE.FACILITY'] =
          FieldValue.increment(facility * incrementValue);
    }
    if (focReturn != 0) {
      updateMap['FIVE_GALLON_BOTTLE.RETURN_FOC'] =
          FieldValue.increment(focReturn * incrementValue);
    }
    if (totalPrice != 0) {
      updateMap['FIVE_GALLON_BOTTLE.TOTAL_PRICE'] =
          FieldValue.increment(totalPrice * incrementValue);
    }
    if (deposit != 0 || facility != 0) {
      updateMap['FIVE_GALLON_BOTTLE.TOTAL_COUNT'] =
          FieldValue.increment((deposit + facility) * incrementValue);
    }
  }

  void updateFiveGallonBottleForAdjustment(
    Map<String, dynamic> updateMap,
    int deposit,
    int facility,
    bool isIncrement,
  ) {
    final incrementValue = isIncrement ? 1 : -1;

    if (deposit != 0) {
      updateMap['FIVE_GALLON_BOTTLE.DEPOSIT'] =
          FieldValue.increment(deposit * incrementValue);
    }
    if (facility != 0) {
      updateMap['FIVE_GALLON_BOTTLE.FACILITY'] =
          FieldValue.increment(facility * incrementValue);
    }

    updateMap['FIVE_GALLON_BOTTLE.DEPOSIT_PRICE'] = 0;
    updateMap['FIVE_GALLON_BOTTLE.FACILITY_PRICE'] = 0;
    updateMap['FIVE_GALLON_BOTTLE.TOTAL_PRICE'] = 0;

    if (deposit != 0 || facility != 0) {
      updateMap['FIVE_GALLON_BOTTLE.TOTAL_COUNT'] =
          FieldValue.increment((deposit + facility) * incrementValue);
    }
  }

  Future<void> updateCustomerProducts(
    CustomerDetailsModel customerData,
    String key,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateCustomerProducts',
    );
    try {
      // Use Firestore transaction for atomicity
      await db.runTransaction((transaction) async {
        DocumentReference customerRef =
            db.collection("CUSTOMERS").doc(customerData.customerId);
        DocumentSnapshot snapshot = await transaction.get(customerRef);

        if (!snapshot.exists) {
          throw Exception("Customer not found");
        }

        Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
        Map<String, dynamic> productMap =
            Map<String, dynamic>.from(data['PRODUCTS'] ?? {});
        int totalReturnBottles =
            fiveGallonReturnDeposit + fiveGallonReturnFacility;
        int totalLostBottles = fiveGallonLostDeposit + fiveGallonLostFacility;
        int totalDsrBottles = 0;
        int totalFiveGallonBottle = customerData.fiveGallonBottle.facility +
            customerData.fiveGallonBottle.deposit;
        Map<String, dynamic> updateData = {};
        if (selectedSaleAgreements.contains(AgreementType.extra)) {
          totalDsrBottles = totalFiveGallonBottle +
              extraFiveGallonFacilityQty +
              extraFiveGallonDepositQty;
          updateData["DSR_BOTTLES"] = totalDsrBottles;
        } else if (selectedSaleAgreements
            .contains(AgreementType.returnAgreement)) {
          totalDsrBottles = totalFiveGallonBottle - totalReturnBottles;
          updateData["DSR_BOTTLES"] = totalDsrBottles;
        } else if (selectedSaleAgreements.contains(AgreementType.lost)) {
          totalDsrBottles = totalFiveGallonBottle - totalLostBottles;
          updateData["DSR_BOTTLES"] = totalDsrBottles;
        } else {
          if (isCancelAgreement == "YES") {
            totalDsrBottles = totalFiveGallonBottle -
                cancelledFacilityFiveGallon +
                cancelledDepositFiveGallon +
                cancelledFocBottles;
            updateData["DSR_BOTTLES"] = totalDsrBottles;
          }
        }

        // Validate and process extra items
        List<String> errors = [];
        int index = 0;
        int baseTime = DateTime.now().millisecondsSinceEpoch;

        // Add Extra Products
        for (var accessory in getSelectedExtraAgreementItems()
            .where((item) => item.isSelected)) {
          try {
            _addOrUpdateProduct(
                productMap, accessory, customerData, key, baseTime, index++);
          } catch (e) {
            errors.add("Failed to add product ${accessory.productId}: $e");
          }
        }
        // Process Returns
        for (var returnItem in getSelectedReturnAgreementItems()
            .where((item) => item.salesCount > 0)) {
          try {
            bool success = _reduceOrRemoveProduct(productMap,
                returnItem.productId, returnItem.salesCount, "RETURN");
            if (!success) {
              errors.add(
                  "Return failed: Product ${returnItem.productId} not found or insufficient quantity");
            }
          } catch (e) {
            errors.add("Failed to process return ${returnItem.productId}: $e");
          }
        }

        // Process Lost Items
        for (var lostItem in getSelectedLostAgreementItems()
            .where((item) => item.salesCount > 0)) {
          try {
            bool success = _reduceOrRemoveProduct(
                productMap, lostItem.productId, lostItem.salesCount, "LOST");
            if (!success) {
              errors.add(
                  "Lost item failed: Product ${lostItem.productId} not found or insufficient quantity");
            }
          } catch (e) {
            errors.add("Failed to process lost item ${lostItem.productId}: $e");
          }
        }

        // If there are critical errors, log them
        if (errors.isNotEmpty) {
          debugPrint("Errors during processing: ${errors.join(', ')}");
        }

        if (isCancelAgreement == "YES") {
          updateData["INACTIVE_DATE"] = DateTime.now();
        }
        updateData["CONSUMPTION_STATUS"] =
            updateConsumptionStatus(totalFiveGallonBottle, dsrSaleCount);
        updateData["PRODUCTS"] = productMap;
        updateData["LAST_UPDATED"] = FieldValue.serverTimestamp();
        updateData["UPDATED_BY"] = key;

        transaction.update(customerRef, updateData);
        session.trackUpdate('CUSTOMERS', 'doc');

        // Log the agreement history
        await _logAgreementHistory(
            transaction, customerData.customerId, key, errors);
      });

      debugPrint("Customer products updated successfully");
    } catch (e) {
      debugPrint("Critical error updating customer products: $e");
      // rethrow;
    } finally {
      session.end();
    }
  }

  String updateConsumptionStatus(int dsrBottles, int dsrSale) {
    return (dsrSale < dsrBottles / 2) ? "LOW" : "NORMAL";
  }

  void _addOrUpdateProduct(
    Map<String, dynamic> productMap,
    dynamic accessory,
    CustomerDetailsModel customerData,
    String key,
    int baseTime,
    int index,
  ) {
    // Find existing product by PRODUCT_ID using try-catch
    MapEntry<String, dynamic>? existingEntry;
    try {
      existingEntry = productMap.entries.firstWhere(
        (e) =>
            e.value['PRODUCT_ID'] == accessory.productId &&
            e.value['PLAN'] == accessory.plans,
      );
    } catch (e) {
      existingEntry = null;
    }

    if (existingEntry != null) {
      // Update existing
      int currentQty = existingEntry.value['QUANTITY'] ?? 0;
      productMap[existingEntry.key]['QUANTITY'] =
          currentQty + accessory.salesCount;
      productMap[existingEntry.key]['LAST_MODIFIED'] =
          FieldValue.serverTimestamp();
    } else {
      // Add new
      // String productKey = "${baseTime}_$index";
      String productKey =
          "${accessory.productId}_${accessory.plans == "Facility" ? 0 : 1}";
      productMap[productKey] = createProductMap(
        "EXTRA",
        accessory,
        customerData.route,
        key,
        customerData.customerTaxCategory!,
      );
    }
  }

// Helper method to reduce or remove product
  bool _reduceOrRemoveProduct(
    Map<String, dynamic> productMap,
    String productId,
    int reduceCount,
    String reason,
  ) {
    // Find product using try-catch
    MapEntry<String, dynamic>? entry;
    try {
      entry = productMap.entries.firstWhere(
        (e) => e.value['PRODUCT_ID'] == productId,
      );
    } catch (e) {
      entry = null;
    }

    if (entry == null) {
      debugPrint("Warning: Product $productId not found for $reason");
      return false;
    }

    int currentQty = entry.value['QUANTITY'] ?? 0;

    // Validate sufficient quantity
    if (currentQty < reduceCount) {
      debugPrint(
          "Warning: Insufficient quantity for $productId. Has: $currentQty, Requested: $reduceCount");
      // Reduce to zero
      productMap.remove(entry.key);
      return false;
    }

    int newQty = currentQty - reduceCount;

    if (newQty > 0) {
      productMap[entry.key]['QUANTITY'] = newQty;
      productMap[entry.key]['LAST_MODIFIED'] = FieldValue.serverTimestamp();
    } else {
      productMap.remove(entry.key);
    }

    return true;
  }

// Log agreement history
  Future<void> _logAgreementHistory(
    Transaction transaction,
    String customerId,
    String agreementKey,
    List<String> errors,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_logAgreementHistory',
    );
    DocumentReference historyRef = db
        .collection("CUSTOMERS")
        .doc(customerId)
        .collection("AGREEMENT_HISTORY")
        .doc();

    transaction.set(historyRef, {
      "AGREEMENT_KEY": agreementKey,
      "TIMESTAMP": FieldValue.serverTimestamp(),
      "EXTRAS_COUNT": getSelectedExtraAgreementItems()
          .where((item) => item.isSelected)
          .length,
      "RETURNS_COUNT": getSelectedReturnAgreementItems()
          .where((item) => item.salesCount > 0)
          .length,
      "LOST_COUNT": getSelectedLostAgreementItems()
          .where((item) => item.salesCount > 0)
          .length,
      "ERRORS": errors,
      "STATUS": errors.isEmpty ? "SUCCESS" : "PARTIAL_SUCCESS",
    });
    session.trackWrite('CUSTOMERS', 'doc');
    session.end();
  }

  Future<void> createAgreement(
      Map<String, dynamic> salesMap,
      Map<String, dynamic> agreementMap,
      Map<String, dynamic> updateFiveGallonMap,
      Map<String, dynamic> productsMap,
      CustomerDetailsModel customerData,
      String key,
      Map<String, dynamic> userData,
      String agreementType,
      String agreementId,
      String prefix,
      String fromWhere,
      String phoneOrderId,
      double totalPrice,
      {Map<String, dynamic>? extraFields,
      String? callType,
      TicketModelSm? ticketData,
      double? depositPrice})
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'createAgreement',
    );
    for (var paymentType in selectedPaymentTypes) {
      agreementMap[paymentType] = paymentControllers[paymentType]?.text ?? '0';
    }
    int deposit = 0;
    int facility = 0;
    double totalPrice = 0;
    double totalBillAmount = 0;
    int totalCount;
    String billRoute = customerData.route.trim();
    if (fromWhere == "PHONE_ORDER") {
      final loggedRoute = (userData["route"] ?? "").toString().trim();
      if (loggedRoute.isNotEmpty && loggedRoute != billRoute) {
        billRoute = loggedRoute;
      }
    }
    String routeNumber = billRoute;
    String region = customerData.region;
    String regionId = customerData.regionId;

    if (callType == "PRODUCT RETURN" && ticketData != null) {
      routeNumber = ticketData.assignedRoute;
      if (ticketData.assignedRegion != null) {
        region = ticketData.assignedRegion!;
      }
      if (ticketData.assignedRegionId != null) {
        regionId = ticketData.assignedRegionId!;
      }
    }
// print("asignedroute"+ticketData!.assignedRoute);
// print("callT"+ticketData!.assignedRoute);
    // double grandTotalAmount = salesDetailsGrandTotal - (lostAgreementGrandTotal + returnAgreementGrandTotal+ cancelAgreementGrandTotal);
    switch (agreementType) {
      case "EXTRA":
        deposit = extraFiveGallonDepositQty;
        facility = extraFiveGallonFacilityQty;
        totalPrice = extraAgreementGrandTotal;
        totalBillAmount = salesDetailsGrandTotal;
        agreementMap['RETURN_AMOUNT'] = 0;
        salesMap['RETURN_AMOUNT'] = 0;
        agreementMap['GRAND_TOTAL'] = salesDetailsGrandTotal;
        salesMap['GRAND_TOTAL'] = salesDetailsGrandTotal;
        if ((customerData.extraRequestedCount ?? 0) > 0) {
          salesMap['EXTRA_APPROVED_FOC_COUNT'] =
              customerData.extraRequestedCount;
          salesMap["IS_EXTRA_APPROVED_FOC_BILL"] = 'YES';

          agreementMap['EXTRA_APPROVED_FOC_COUNT'] =
              customerData.extraRequestedCount;
          agreementMap["IS_EXTRA_APPROVED_FOC_BILL"] = 'YES';
        }

        if ((customerData.extraRequestedMFOCCount ?? 0) > 0) {
          salesMap['EXTRA_APPROVED_MFOC_COUNT'] =
              customerData.extraRequestedMFOCCount ?? 0;
          salesMap["IS_EXTRA_APPROVED_MFOC_BILL"] = 'YES';

          agreementMap['EXTRA_APPROVED_MFOC_COUNT'] =
              customerData.extraRequestedMFOCCount ?? 0;
          agreementMap["IS_EXTRA_APPROVED_MFOC_BILL"] = 'YES';
        }
        break;

      case "RETURN":
        deposit = fiveGallonReturnDeposit;
        facility = fiveGallonReturnFacility;
        totalPrice = returnAgreementGrandTotal;
        totalBillAmount = salesDetailsGrandTotal;
        if (fromWhere == "PRODUCT_RETURN") {
          print("entered to PRODUCT_RETURN  $salesDetailsGrandTotal");
          agreementMap['GRAND_TOTAL'] = salesDetailsGrandTotal;
          salesMap['GRAND_TOTAL'] = salesDetailsGrandTotal;
          agreementMap['RETURN_AMOUNT'] = salesDetailsGrandTotal;
          salesMap['RETURN_AMOUNT'] = salesDetailsGrandTotal;
          salesMap['RETURN_BOTTLES'] = fiveGallonReturnQuantity;
        } else {
          if (salesDetailsGrandTotal > 0) {
            agreementMap['GRAND_TOTAL'] = salesDetailsGrandTotal;
            salesMap['GRAND_TOTAL'] = salesDetailsGrandTotal;
            agreementMap['RETURN_AMOUNT'] = 0;
            salesMap['RETURN_AMOUNT'] = 0;
          } else {
            agreementMap['GRAND_TOTAL'] = 0;
            salesMap['GRAND_TOTAL'] = 0;
            agreementMap['RETURN_AMOUNT'] =
                salesGrandTotal - returnAgreementGrandTotal;
            salesMap['RETURN_AMOUNT'] =
                salesGrandTotal - returnAgreementGrandTotal;
          }
        }
        break;

      case "LOST":
        deposit = fiveGallonLostDeposit;
        facility = fiveGallonLostFacility;
        totalPrice = lostAgreementGrandTotal;
        totalBillAmount = salesDetailsGrandTotal;
        agreementMap['RETURN_AMOUNT'] = 0;
        salesMap['RETURN_AMOUNT'] = 0;
        agreementMap['GRAND_TOTAL'] = salesGrandTotal - lostAgreementGrandTotal;
        salesMap['GRAND_TOTAL'] = salesGrandTotal - lostAgreementGrandTotal;
        break;

      case "LOST_AND_CANCEL":
        // deposit = cancelledDepositFiveGallon;
        // facility = cancelledFacilityFiveGallon;
        // totalPrice = cancelledFacilityFiveGallon * customerData.fiveGallonBottle.depositPrice;
        print("entered to lost and cancel $cancelAgreementGrandTotal");
        print(
            "cancelAgreementGrandTotal lost and cancel $cancelAgreementGrandTotal");
        print(
            "entered to cancelAgreementGrandTotal $cancelAgreementLostGrandTotal");
        deposit = fiveGallonLostDeposit;
        facility = fiveGallonLostFacility;
        totalPrice = cancelAgreementLostGrandTotal;
        totalBillAmount = cancelAgreementGrandTotal;
        // agreementMap['RETURN_AMOUNT']=cancelAgreementLostGrandTotal;
        // salesMap['RETURN_AMOUNT']=cancelAgreementLostGrandTotal;
        agreementMap['RETURN_AMOUNT'] = cancelAgreementDepositReturnAmount;
        salesMap['RETURN_AMOUNT'] = cancelAgreementDepositReturnAmount;
        agreementMap['GRAND_TOTAL'] = 0;
        salesMap['GRAND_TOTAL'] = 0;
        break;

      default:
        deposit = cancelledDepositFiveGallon;
        facility = cancelledFacilityFiveGallon;
        totalPrice = cancelAgreementGrandTotal;
        totalBillAmount = cancelAgreementGrandTotal;
        agreementMap['RETURN_AMOUNT'] = cancelAgreementGrandTotal;
        salesMap['RETURN_AMOUNT'] = cancelAgreementGrandTotal;
        agreementMap['GRAND_TOTAL'] = 0;
        salesMap['GRAND_TOTAL'] = 0;
    }

    totalCount = deposit + facility;
    final int returnFoc = agreementType == "RETURN" ? fiveGallonReturnFoc : 0;
    final double resolvedDepositPrice = (depositPrice != null && depositPrice > 0)
        ? depositPrice
        : (customerData.fiveGallonBottle.depositPrice > 0
            ? customerData.fiveGallonBottle.depositPrice
            : 20.0);
    final fiveGallonData = {
      "DEPOSIT_PRICE": resolvedDepositPrice,
      "FACILITY_PRICE": customerData.fiveGallonBottle.facilityPrice,
      "DEPOSIT": deposit,
      "FACILITY": facility + returnFoc,
      "TOTAL_PRICE": deposit * resolvedDepositPrice,
      "TOTAL_COUNT": totalCount + returnFoc,
      'EXTRA_APPROVED_FOC_COUNT': (customerData.extraRequestedCount ?? 0),
      'EXTRA_APPROVED_MFOC_COUNT': (customerData.extraRequestedMFOCCount ?? 0),
      "RETURN_FOC": returnFoc,
    };
    String couponText = paymentControllers['Coupon']?.text ?? '';
    double parsedCoupon = double.tryParse(couponText.trim()) ?? 0.0;

    double fiveGallonVatForSalesMap = customerData.customerTaxCategory ==
            "INCLUDING"
        ? (customerData.customerPrice) * (dsrSaleCount - parsedCoupon)
        : (customerData.customerPrice) * (dsrSaleCount - parsedCoupon) * 1.05;

    print("🐞 [createAgreement -> salesMap] agreementType: $agreementType");
    print(
        "🐞 [createAgreement -> salesMap] customerData.customerTaxCategory: ${customerData.customerTaxCategory}");
    print(
        "🐞 [createAgreement -> salesMap] customerData.customerPrice: ${customerData.customerPrice}");
    print("🐞 [createAgreement -> salesMap] dsrSaleCount: $dsrSaleCount");
    print("🐞 [createAgreement -> salesMap] parsedCoupon: $parsedCoupon");
    print(
        "🐞 [createAgreement -> salesMap] FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL (NEW FIXED VALUE): $fiveGallonVatForSalesMap");

    salesMap.addAll({
      // "PRODUCTS": productsMap,
      "PRODUCTS": productsMapToBills,

      /// this need for sales report
      if (agreementType == "EXTRA" ||
          agreementType == "NEW" ||
          agreementType == "RETURN" ||
          agreementType == "LOST")
        "FIVE_GALLON_BOTTLE": fiveGallonData,
      'FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL': fiveGallonVatForSalesMap,
      // 'FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL':
      //     customerData.customerTaxCategory == "INCLUDING"
      //         ? (customerData.customerPrice) * (dsrSaleCount - parsedCoupon)
      //         : (customerData.customerPrice) * 1.05,

      "BILL_ID": "${billRoute}_$key",
      "TOTAL_PRICE": totalPrice,
      "TOTAL_BILL_AMOUNT": totalBillAmount,
      "AGREEMENT_TYPE":
          agreementType == "LOST_AND_CANCEL" ? "CANCEL" : agreementType,
      "AGREEMENT_ID": agreementId,
      "ROUTE_NUMBER": routeNumber,
      "REGION": region,
      "REGION_ID": regionId,
      if (extraFields != null) ...extraFields,
    });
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
    agreementMap.addAll({
    "BILL_ID": "${billRoute}_$key",
      "PRODUCTS": productsMap,
      "PRODUCT_IDS": productsMap['PRODUCT_ID'],
      "FIVE_GALLON_BOTTLE": fiveGallonData,
      'FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL':
          customerData.customerTaxCategory == "INCLUDING"
              ? (customerData.customerPrice) * (dsrSaleCount - parsedCoupon)
              : (customerData.customerPrice) * 1.05,
      "AGREEMENT_TYPE":
          agreementType == "LOST_AND_CANCEL" ? "LOST" : agreementType,
      "DSR_BOTTLES": showDSRSaleCount +
          extraFiveGallonFacilityQty +
          extraFiveGallonDepositQty,
      "REQUIRED_BOTTLES": customerData.dsrBottles,
      "CUSTOMER_CATEGORY": customerData.classification,
      "CUSTOMER_ID": customerData.customerId,
      "CUSTOMER_NAME": customerData.customerName,
      "CUSTOMER_PHONE": customerData.customerPhone,
      "CUSTOMER_CODE": customerData.customerCode,
      'CREDIT_CUSTOMER': customerData.isCreditCustomer,
      'APPROVED_CREDIT_CUSTOMER': customerData.approvedCreditCustomer,
      "STREET": customerData.streetName,
      "BUILDING_NAME": customerData.buildingName,
      "BUILDING_NUMBER": customerData.buildingNumber,
      "BUILDING_ID": customerData.buildingId,
      "LANDMARK": customerData.landMark,
      "REGION": region,
      "REGION_ID": regionId,
      "ROUTE_NUMBER": routeNumber,
      "FLOOR": customerData.floor,
      "ROOM_NUMBER": customerData.roomNumber,
      "DELIVERY_DAY": customerData.serviceDay,
      "EMAIL_ID": customerData.email,
      "AGREEMENT_ID": "$prefix$key",
      "ADDED_BY_ID": userData["userId"] ?? "",
      "ADDED_BY_NAME": userData["userName"] ?? "",
      "ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
      "ADDED_BY_DATE": addedDate,
      "ADDED_ADMIN_TYPE": (userData["job_role"] ?? "").toUpperCase(),
      "ADDED_BY_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
      'SEARCHABLE_FIELD': generateSearchKeywords(
        customerData.customerName.toLowerCase() ?? '',
        customerData.customerPhone,
        customerData.customerId.toLowerCase(),
      ),
      "TOTAL_PRICE": totalPrice,
      "TOTAL_BILL_AMOUNT": totalBillAmount,
      if (extraFields != null) ...extraFields,
    });

    print(updateFiveGallonMap as Map<String, dynamic>);
    print('sahdbahbfdhfbdfh');

    // await db
    //     .collection("CUSTOMERS")
    //     .doc(customerData.customerId)
    //     .update({...updateFiveGallonMap, "ACTIVE_ACCESSORIES": productsMap});
    final expandedFiveGallonMap = expandDottedMap(updateFiveGallonMap);
    await db.collection("CUSTOMERS").doc(customerData.customerId).set(
        {...expandedFiveGallonMap, "ACTIVE_ACCESSORIES": productsMap},
        SetOptions(merge: true));
    session.trackWrite('CUSTOMERS', 'doc', 1);
    await db
        .collection("SERVICE_AGREEMENTS")
        .doc("$prefix$key")
        .set(agreementMap);
    session.trackWrite('SERVICE_AGREEMENTS', 'doc', 1);
  }

  /// for adjustment ........
  Future<void> createAgreementForLostAdjustment(
    Map<String, dynamic> salesMap,
    Map<String, dynamic> lostAgreementMap,
    Map<String, dynamic> updateFiveGallonMap,
    Map<String, dynamic> lostProductsMap,
    CustomerDetailsModel customerData,
    String key,
    Map<String, dynamic> userData,
    String fromWhere,
    String phoneOrderId,
  )
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'createAgreementForLostAdjustment',
    );
    String billRoute = customerData.route.trim();
    if (fromWhere == "PHONE_ORDER") {
      final loggedRoute = (userData["route"] ?? "").toString().trim();
      if (loggedRoute.isNotEmpty && loggedRoute != billRoute) {
        billRoute = loggedRoute;
      }
    }
    double lostAmount =
        lostAgreementMap['GRAND_TOTAL'] ?? cancelAgreementLostGrandTotal;
    for (var paymentType in selectedPaymentTypes) {
      lostAgreementMap[paymentType] =
          paymentControllers[paymentType]?.text ?? '0';
    }
    final int newInHandQty = inHandFiveGallonQty;

    // final int finalFacility =
    // (fiveGallonLostFacility - newInHandQty) < 0
    //     ? 0
    //     : (fiveGallonLostFacility - newInHandQty);

    final fiveGallonData = {
      "DEPOSIT_PRICE": 20,
      "FACILITY_PRICE": 0,
      "LOST_FIVE_GALLON": newInHandQty,
      "DEPOSIT": fiveGallonLostDeposit,
      "FACILITY": fiveGallonLostFacility,
      "TOTAL_PRICE": 0,
      "TOTAL_COUNT": fiveGallonLostDeposit + fiveGallonLostFacility,
    };

    lostAgreementMap["AGREEMENTS"] = ["CANCELLED", "LOST"];
    lostAgreementMap["AGREEMENTS_ID"] = ["Cl$key", "Lt$key"];

    salesMap["AGREEMENTS"] = ["CANCELLED", "LOST"];
    salesMap["AGREEMENTS_ID"] = ["Cl$key", "Lt$key"];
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
    lostAgreementMap.addAll({
      "BILL_ID": "${billRoute}_$key",
      "PRODUCTS": lostProductsMap,
      "PRODUCT_IDS": lostProductsMap['PRODUCT_ID'],
      "FIVE_GALLON_BOTTLE": fiveGallonData,
      'FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL': 0,
      "AGREEMENT_TYPE": "LOST",
      "DSR_BOTTLES": showDSRSaleCount +
          extraFiveGallonFacilityQty +
          extraFiveGallonDepositQty,
      "REQUIRED_BOTTLES": customerData.dsrBottles,
      "CUSTOMER_CATEGORY": customerData.classification,
      "CUSTOMER_ID": customerData.customerId,
      "CUSTOMER_NAME": customerData.customerName,
      'CREDIT_CUSTOMER': customerData.isCreditCustomer,
      'APPROVED_CREDIT_CUSTOMER': customerData.approvedCreditCustomer,
      "CUSTOMER_PHONE": customerData.customerPhone,
      "CUSTOMER_CODE": customerData.customerCode,
      "STREET": customerData.streetName,
      "BUILDING_NAME": customerData.buildingName,
      "BUILDING_NUMBER": customerData.buildingNumber,
      "BUILDING_ID": customerData.buildingId,
      "LANDMARK": customerData.landMark,
      "REGION": customerData.region,
      "REGION_ID": customerData.regionId,
      "ROUTE_NUMBER": billRoute,
      "FLOOR": customerData.floor,
      "ROOM_NUMBER": customerData.roomNumber,
      "DELIVERY_DAY": customerData.serviceDay,
      "EMAIL_ID": customerData.email,
      "AGREEMENT_ID": "Lt$key",
      "ADDED_BY_ID": userData["userId"] ?? "",
      "ADDED_BY_NAME": userData["userName"] ?? "",
      "ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
      "ADDED_BY_DATE": addedDate,
      "ADDED_ADMIN_TYPE": (userData["job_role"] ?? "").toUpperCase(),
      "ADDED_BY_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
      'SEARCHABLE_FIELD': generateSearchKeywords(
        customerData.customerName.toLowerCase() ?? '',
        customerData.customerPhone,
        customerData.customerId.toLowerCase(),
      ),
      // "TOTAL_PRICE": 0,
      // "TOTAL_BILL_AMOUNT": 0,
      // "GRAND_TOTAL": 0,
      // "RETURN_AMOUNT": 0,
      "TOTAL_PRICE": lostAmount,
      "TOTAL_BILL_AMOUNT": lostAmount,
      "GRAND_TOTAL": lostAmount,
      "RETURN_AMOUNT": 0,
    });

    final expandedFiveGallonMap = expandDottedMap(updateFiveGallonMap);
    await db.collection("CUSTOMERS").doc(customerData.customerId).set(
        {...expandedFiveGallonMap, "ACTIVE_ACCESSORIES": lostProductsMap},
        SetOptions(merge: true));
    session.trackWrite('CUSTOMERS', 'doc');

    await db
        .collection("SERVICE_AGREEMENTS")
        .doc("Lt$key")
        .set(lostAgreementMap);
    session.trackWrite('SERVICE_AGREEMENTS', 'doc');
    session.end();
  }

  /// lost service agreements
  int lostDepositQuantity = 0;
  int fiveGallonLostFacility = 0;
  int fiveGallonLostDeposit = 0;
  double lostAgreementGrandTotal = 0;
  double lostFiveGallonTotalPrice = 0;
  List<ProductsModel> lostAccessoriesList = [];

  void decrementLostAgreement(CustomerDetailsModel customerData) {
    double depositPrice = customerData.fiveGallonBottle.depositPrice;
    if (lostDepositQuantity > 0) {
      lostDepositQuantity--;
      showDSRSaleCount++;
      if (fiveGallonLostDeposit > 0) {
        fiveGallonLostDeposit--;
      } else if (fiveGallonLostFacility > 0) {
        fiveGallonLostFacility--;
        lostFiveGallonTotalPrice = fiveGallonLostFacility * depositPrice;
        lostGrandTotal();
      }
      if (lostDepositQuantity > customerData.fiveGallonBottle.facility) {
        print("decrement deposit $lostDepositQuantity ");
        lostDepositFiveGallon--;
      } else {
        print("decrement facility $lostDepositQuantity ");

        lostFacilityFiveGallon--;
      }
    }
    notifyListeners();
  }

  void incrementLostAgreement(int deposit, int facility, int focBottles,
      CustomerDetailsModel customerData) {
    double depositPrice = customerData.fiveGallonBottle.depositPrice;
    int totalQuantity = (facility + focBottles + deposit);
    if (lostDepositQuantity < totalQuantity) {
      lostDepositQuantity++;
      showDSRSaleCount--;
      if (facility + focBottles > fiveGallonLostFacility) {
        fiveGallonLostFacility++;
        lostFiveGallonTotalPrice = fiveGallonLostFacility * depositPrice;
        lostGrandTotal();
      } else {
        fiveGallonLostDeposit++;
      }
      if (lostDepositQuantity > customerData.fiveGallonBottle.facility) {
        print("depost doubleee  $lostDepositQuantity");
        lostDepositFiveGallon++;
      } else {
        print("elseeeeeeee doubleee $lostDepositQuantity ");
        lostFacilityFiveGallon++;
      }
    }
    notifyListeners();
  }

  void incrementAccessoriesForLostAgreement(
    String productId,
    CustomerDetailsModel customerData,
    String agreementType,
  ) {
    if (lostAccessoriesList.isEmpty) return;

    final index =
        lostAccessoriesList.indexWhere((item) => item.productId == productId);

    if (index != -1) {
      final lostItem = lostAccessoriesList[index];

      if (lostItem.quantity > lostItem.salesCount) {
        lostAccessoriesList[index].salesCount++;
      }
    }

    notifyListeners();
  }

  void lostIncrementAccessoriesSale(
    String productId,
    CustomerDetailsModel customerData,
    String agreementType,
  ) {
    if (lostAccessoriesList.isEmpty) return;

    final index =
        lostAccessoriesList.indexWhere((item) => item.productId == productId);
    final index2 = cancelledAccessoriesList
        .indexWhere((item) => item.productId == productId);

    if (index != -1) {
      final lostItem = lostAccessoriesList[index];
      final cancelledCount =
          (index2 != -1) ? cancelledAccessoriesList[index2].salesCount : 0;

      if (lostItem.quantity > lostItem.salesCount + cancelledCount) {
        lostAccessoriesList[index].salesCount++;
      }
    }

    notifyListeners();
  }

  void lostDecrementAccessoriesSale(String productId,
      CustomerDetailsModel customerData, String agreementType) {
    int index =
        lostAccessoriesList.indexWhere((item) => item.productId == productId);
    if (index != -1 && lostAccessoriesList[index].salesCount > 0) {
      lostAccessoriesList[index] = lostAccessoriesList[index].copyWith(
        saleCount: lostAccessoriesList[index].salesCount - 1,
      );
    }

    notifyListeners();
  }

  List<ProductsModel> getFacilityAccessories(
      CustomerDetailsModel customerData) {
    return customerData.products.values
        .cast<ProductsModel>()
        .where((e) =>
            e.productCategory == "Accessories" &&
            e.plans == "Facility" &&
            !lostAccessoriesList.any(
                (item) => item.productId == e.productId && e.salesCount != 0))
        .toList();
  }

  clearLostControllers() {
    lostDepositFiveGallon = 0;
    lostFacilityFiveGallon = 0;
    lostDepositQuantity = 0;
    fiveGallonLostFacility = 0;
    fiveGallonLostDeposit = 0;
    lostAgreementGrandTotal = 0;
    lostFiveGallonTotalPrice = 0;
    lostFocQuantity = 0;
    for (var element in lostAccessoriesList) {
      element.salesCount = 0;
    }
    lostAccessoriesControllers.forEach((productId, controller) {
      controller.text = '0';
    });

    notifyListeners();
  }

  void setLostAccessoriesList(CustomerDetailsModel customerData) {
    lostAccessoriesList.clear();

    // lostAccessoriesList.addAll(
    //   customerData.products.values
    //       .where((e) => e.productCategory == "Accessories" && e.plans == "Facility")
    //       .cast<ProductsModel>(), // Safe type casting
    // );

    lostAccessoriesList.addAll(customerData.products.values
        .where(
            (e) => e.productCategory == "Accessories" && e.plans == "Facility")
        .map((e) => e.copyWith()));

    // Reset saleCount for each item
    for (var element in lostAccessoriesList) {
      element.salesCount = 0;
    }

    notifyListeners();
  }

  List<ProductsModel> getSelectedLostAgreementItems() {
    return lostAccessoriesList
        .where((e) => e.productName != "Tissue (5pcs)" && e.salesCount != 0)
        .toList();
  }

  void lostGrandTotal() {
    lostAgreementGrandTotal = 0.0;
    double totalAccessoriesAmount = lostAccessoriesList
        .where((product) => product.salesCount != 0)
        .fold(0.0,
            (total, product) => total + (product.price * product.salesCount));
    lostAgreementGrandTotal = totalAccessoriesAmount + lostFiveGallonTotalPrice;
    print("ddhfbuvdbuyvbd $lostAgreementGrandTotal");
    notifyListeners();
  }

  /// return service agreements
  List<ProductsModel> returnAccessoriesList = [];
  int fiveGallonReturnQuantity = 0;
  int fiveGallonReturnDeposit = 0;
  int fiveGallonReturnFacility = 0;
  double returnAgreementGrandTotal = 0;
  double returnFiveGallonTotalPrice = 0;

  void incrementReturnQuantity(
      int deposit, int facility, int focBottle, double depositPrice) {
    int totalQuantity = deposit + facility + focBottle;
    if (fiveGallonReturnQuantity < totalQuantity) {
      fiveGallonReturnQuantity++;
      showDSRSaleCount--;
      if (facility + focBottle > fiveGallonReturnFacility) {
        fiveGallonReturnFacility++;
      } else {
        fiveGallonReturnDeposit++;
        returnFiveGallonTotalPrice = fiveGallonReturnDeposit * depositPrice;
        returnGrandTotal();
      }
    }
    notifyListeners();
  }

  void decrementReturnQuantity(double depositPrice) {
    if (fiveGallonReturnQuantity > 0) {
      fiveGallonReturnQuantity--;
      showDSRSaleCount++;
      if (fiveGallonReturnDeposit > 0) {
        fiveGallonReturnDeposit--;
        returnFiveGallonTotalPrice = fiveGallonReturnDeposit * depositPrice;
        returnGrandTotal();
      } else if (fiveGallonReturnFacility > 0) {
        fiveGallonReturnFacility--;
      }
    }
    notifyListeners();
  }

  /// return agreement latest

  void incrementDepositReturnQuantity(double depositPrice) {
    fiveGallonReturnDeposit++;
    fiveGallonReturnQuantity++;
    returnFiveGallonTotalPrice = fiveGallonReturnDeposit * depositPrice;
    returnDepositController.text = fiveGallonReturnDeposit.toString();
    returnGrandTotal();
    notifyListeners();
  }

  void decrementDepositReturnQuantity(double depositPrice) {
    if (fiveGallonReturnDeposit > 0) {
      fiveGallonReturnDeposit--;
      fiveGallonReturnQuantity--;
      returnFiveGallonTotalPrice = fiveGallonReturnDeposit * depositPrice;
      returnDepositController.text = fiveGallonReturnDeposit.toString();
      returnGrandTotal();
      notifyListeners();
    }
  }

  void updateDepositReturnQuantity({
    required int newQuantity,
    required double depositPrice,
    required int deposit,
    required String isShiftLocation,
  }) {
    if (newQuantity < 0) return;

    fiveGallonReturnDeposit = newQuantity;
    fiveGallonReturnQuantity = newQuantity + fiveGallonReturnFacility;
    returnFiveGallonTotalPrice = fiveGallonReturnDeposit * depositPrice;
    returnDepositController.text = newQuantity.toString();

    // Update totals
    returnGrandTotal();
    notifyListeners();
  }

  void incrementFacilityReturnQuantity(
    int facility,
  ) {
    int total = facility;
    if (fiveGallonReturnFacility < total) {
      fiveGallonReturnFacility++;
      fiveGallonReturnQuantity++;
      returnFacilityController.text = fiveGallonReturnFacility.toString();
    }
    notifyListeners();
  }

  void decrementFacilityReturnQuantity(
    int facility,
  ) {
    if (fiveGallonReturnFacility > 0) {
      fiveGallonReturnFacility--;
      fiveGallonReturnQuantity--;
      returnFacilityController.text = fiveGallonReturnFacility.toString();
      notifyListeners();
    }
  }

  final returnDepositController = TextEditingController(text: '0');
  final returnFacilityController = TextEditingController(text: '0');

  void resetDeposit() {
    returnDepositController.text = '0';
    fiveGallonReturnDeposit = 0;
    fiveGallonReturnQuantity =
        fiveGallonReturnFacility + fiveGallonReturnDeposit;
    notifyListeners(); // ✅ This is valid now
  }

  void resetFacility() {
    returnFacilityController.text = '0';
    fiveGallonReturnFacility = 0;
    fiveGallonReturnQuantity =
        fiveGallonReturnFacility + fiveGallonReturnDeposit;
    notifyListeners(); // ✅ This is valid now
  }

  void updateFacilityReturnQuantity(
    int newQuantity,
    int facility,
    String isShiftLocation,
  ) {
    if (newQuantity < 0) return;

    fiveGallonReturnFacility = newQuantity;
    fiveGallonReturnQuantity = fiveGallonReturnDeposit + newQuantity;

    // Optional but recommended if you track total value for return
    returnFacilityController.text = newQuantity.toString();

    // ✅ Call total recalculation (same as deposit)
    returnGrandTotal();

    notifyListeners();
  }

  /// cancel agreement

  int fiveGallonCancelQuantity = 0;
  double cancelFiveGallonTotalPrice = 0;

  /// cancel with lost agreement
  void incrementLostQuantity(
      int deposit, int facility, CustomerDetailsModel customerData) {
    double depositPrice = customerData.fiveGallonBottle.depositPrice;
    int totalCancelCount = fiveGallonCancelQuantity;
    int totalQuantity = (facility + deposit) - totalCancelCount;

    if (lostDepositQuantity < totalQuantity) {
      print("entered to 1");
      lostDepositQuantity++;
      showDSRSaleCount--;

      // Check available bottles for lost - FACILITY FIRST LOGIC
      int totalFacilityUsed =
          lostFacilityFiveGallon + cancelledFacilityFiveGallon;
      int totalDepositUsed = lostDepositFiveGallon + cancelledDepositFiveGallon;
      int availableFacility = (facility) - totalFacilityUsed;
      int availableDeposit = deposit - totalDepositUsed;

      if (availableFacility > 0) {
        print(
            "entered to facility lost - available facility: $availableFacility");
        lostFacilityFiveGallon++;
        fiveGallonLostFacility++;
        // Facility lost = 20 per bottle
        lostFiveGallonTotalPrice = fiveGallonLostFacility * depositPrice;
      } else if (availableDeposit > 0) {
        print("entered to deposit lost - available deposit: $availableDeposit");
        lostDepositFiveGallon++;
        fiveGallonLostDeposit++;
        // Deposit lost = 0 (no charge)
        // Total price remains same as only facility bottles are charged
      } else {
        // Rollback if no bottles available
        lostDepositQuantity--;
        showDSRSaleCount++;
        print("No bottles available for lost");
        return;
      }
    }
    lostGrandTotal();
    notifyListeners();
  }

  void decrementLostQuantity(CustomerDetailsModel customerData) {
    double depositPrice = customerData.fiveGallonBottle.depositPrice;

    if (lostDepositQuantity <= 0) {
      print("No lost bottles to decrement");
      return;
    }

    lostDepositQuantity--;
    showDSRSaleCount++;

    print("Decremented lostDepositQuantity to: $lostDepositQuantity");

    // DECREMENT LOGIC: Last incremented first (LIFO)
    // Since we increment facility first, we decrement deposit first
    if (lostDepositFiveGallon > 0) {
      print("Decrementing deposit bottle (last added)");
      lostDepositFiveGallon--;
      if (fiveGallonLostDeposit > 0) {
        fiveGallonLostDeposit--;
      }
    } else if (lostFacilityFiveGallon > 0) {
      print("Decrementing facility bottle");
      lostFacilityFiveGallon--;
      if (fiveGallonLostFacility > 0) {
        fiveGallonLostFacility--;
      }
    }

    // Recalculate: Only facility bottles are charged (20 each)
    lostFiveGallonTotalPrice = fiveGallonLostFacility * depositPrice;

    lostGrandTotal();
    notifyListeners();
  }

  // void cancelGrandTotal(CustomerDetailsModel customerData) {
  //   cancelAgreementLostGrandTotal = 0;
  //   cancelAgreementDepositReturnAmount = 0;
  //
  //   // Calculate total lost accessories amount
  //   double totalLostAccessoriesAmount = lostAccessoriesList
  //       .where((product) => product.salesCount != 0)
  //       .fold(0.0,
  //           (total, product) => total + (product.price * product.salesCount));
  //
  //   double totalDepositAmount = customerData.fiveGallonBottle.deposit *
  //       customerData.fiveGallonBottle.depositPrice;
  //   double depositPrice = customerData.fiveGallonBottle.depositPrice ?? 0.0;
  //
  //   // Calculate charges and refunds
  //   // Lost charges: Only facility bottles charged at 20 each, deposit bottles = 0 charge
  //   double lostFacilityCharges =
  //       lostFacilityFiveGallon * depositPrice; // 20 per facility bottle
  //   double lostDepositCharges = 0; // Deposit lost bottles = 0 charge
  //
  //   // Cancel refunds: Only deposit bottles refunded at 20 each, facility bottles = 0 refund
  //   double cancelDepositRefund =
  //       cancelledDepositFiveGallon * depositPrice; // 20 per deposit bottle
  //   double cancelFacilityRefund = 0; // Facility cancel bottles = 0 refund
  //
  //   double totalCharges = lostFacilityCharges + totalLostAccessoriesAmount;
  //   double totalRefunds = cancelDepositRefund;
  //
  //   // Net calculation: charges - refunds
  //   double netAmount = totalCharges - totalRefunds;
  //
  //   // Set values based on requirement
  //   cancelAgreementGrandTotal =
  //       netAmount; // Positive = customer pays, Negative = customer receives
  //   cancelAgreementTotalAmount = totalRefunds;
  //   cancelAgreementLostGrandTotal = totalCharges;
  //
  //   // Deposit return amount calculation
  //   if (totalRefunds > totalCharges) {
  //     cancelAgreementDepositReturnAmount =
  //         totalCharges - totalRefunds; // Customer receives
  //   } else {
  //     cancelAgreementDepositReturnAmount = 0;
  //   }
  //
  //   print("Net amount (+ customer pays, - customer receives): $netAmount");
  //   print(
  //       "cancelAgreementDepositReturnAmount: $cancelAgreementDepositReturnAmount");
  //   print("Final charges: $cancelAgreementLostGrandTotal");
  //   print("Final refunds: $cancelAgreementTotalAmount");
  //
  //   notifyListeners();
  // }
  void cancelGrandTotal(CustomerDetailsModel customerData) {
    cancelAgreementLostGrandTotal = 0;
    cancelAgreementDepositReturnAmount = 0;

    // Calculate total lost accessories amount
    double totalLostAccessoriesAmount = lostAccessoriesList
        .where((product) => product.salesCount != 0)
        .fold(0.0, (total, product) {
      // Adjustment: Subtract "in hand" quantity from lost quantity
      int adjustedQuantity =
          product.salesCount - (inHandProductQty[product.productId] ?? 0);
      if (adjustedQuantity < 0) adjustedQuantity = 0;

      return total + (product.price * adjustedQuantity);
    });

    double totalDepositAmount = customerData.fiveGallonBottle.deposit *
        customerData.fiveGallonBottle.depositPrice;
    double depositPrice = customerData.fiveGallonBottle.depositPrice ?? 0.0;

    /// NEW LOGIC: Adjust lost facility charges by subtracting "in hand" quantity**........
    int adjustedLostFacility = lostFacilityFiveGallon - inHandFiveGallonQty;
    if (adjustedLostFacility < 0) adjustedLostFacility = 0;

    /// Lost charges: Only ADJUSTED facility bottles charged..........
    double lostFacilityCharges = adjustedLostFacility * depositPrice;
    double lostDepositCharges = 0;

    /// Cancel refunds: Only deposit bottles refunded
    double cancelDepositRefund = cancelledDepositFiveGallon * depositPrice;
    double cancelFacilityRefund = 0;

    double totalCharges = lostFacilityCharges + totalLostAccessoriesAmount;
    double totalRefunds = cancelDepositRefund;

    // Net calculation
    double netAmount = totalCharges - totalRefunds;

    cancelAgreementGrandTotal = netAmount;
    cancelAgreementTotalAmount = totalRefunds;
    cancelAgreementLostGrandTotal = totalCharges;

    if (totalRefunds > totalCharges) {
      cancelAgreementDepositReturnAmount = totalCharges - totalRefunds;
    } else {
      cancelAgreementDepositReturnAmount = 0;
    }

    print("Adjusted Lost Facility: $adjustedLostFacility");
    print("Net amount: $netAmount");
    print("Lost charges: $totalCharges");
    print("Refunds: $totalRefunds");

    notifyListeners();
  }

  void incrementCancelQuantity(int deposit, int facility, double depositPrice) {
    int totalLostCount = lostDepositQuantity;
    int totalQuantity = (deposit + facility) - totalLostCount;

    if (fiveGallonCancelQuantity < totalQuantity) {
      // Check available bottles for cancel - FACILITY FIRST LOGIC
      int totalFacilityUsed =
          lostFacilityFiveGallon + cancelledFacilityFiveGallon;
      int totalDepositUsed = lostDepositFiveGallon + cancelledDepositFiveGallon;
      int availableFacility = (facility) - totalFacilityUsed;
      int availableDeposit = deposit - totalDepositUsed;

      if (availableFacility > 0) {
        print(
            "Cancelling facility bottle (0 refund) - available facility: $availableFacility");
        fiveGallonCancelQuantity++;
        cancelledFacilityFiveGallon++;
        // Facility cancel = 0 refund
      } else if (availableDeposit > 0) {
        print(
            "Cancelling deposit bottle (20 refund) - available deposit: $availableDeposit");
        fiveGallonCancelQuantity++;
        cancelledDepositFiveGallon++;
        // Deposit cancel = 20 refund per bottle
        cancelFiveGallonTotalPrice = cancelledDepositFiveGallon * depositPrice;
      } else {
        print("No bottles available for cancel");
        return;
      }
      returnGrandTotal();
    }
    notifyListeners();
  }

  void decrementCancelQuantity(double depositPrice) {
    if (fiveGallonCancelQuantity > 0) {
      fiveGallonCancelQuantity--;

      // DECREMENT LOGIC: Last incremented first (LIFO)
      // Since we increment facility first, we decrement deposit first
      if (cancelledDepositFiveGallon > 0) {
        print("Decrementing cancelled deposit bottle");
        cancelledDepositFiveGallon--;
        cancelFiveGallonTotalPrice = cancelledDepositFiveGallon * depositPrice;
        returnGrandTotal();
      } else if (cancelledFacilityFiveGallon > 0) {
        print("Decrementing cancelled facility bottle");
        cancelledFacilityFiveGallon--;
      }
    }
    notifyListeners();
  }

  int cancelledFocBottles = 0;
  int availableFocForCancel = 0;

  void incrementCancelFocQuantity(int totalApprovedFoc) {
    if (cancelledFocBottles < totalApprovedFoc) {
      cancelledFocBottles++;
      notifyListeners();
    }
  }

  void decrementCancelFocQuantity() {
    if (cancelledFocBottles > 0) {
      cancelledFocBottles--;
      notifyListeners();
    }
  }

  void incrementCancelledAccessory(
    ProductsModel product,
  ) {
    final index = cancelledAccessoriesList
        .indexWhere((e) => e.productId == product.productId);
    final index2 = lostAccessoriesList
        .indexWhere((item) => item.productId == product.productId);
    if (index != -1) {
      final cancelItem = cancelledAccessoriesList[index];
      final lostCount =
          (index2 != -1) ? lostAccessoriesList[index2].salesCount : 0;

      if (cancelItem.quantity > cancelItem.salesCount + lostCount) {
        cancelledAccessoriesList[index] = cancelledAccessoriesList[index]
            .copyWith(
                saleCount: cancelledAccessoriesList[index].salesCount + 1);
      }

      notifyListeners();
    }
  }

  void decrementCancelledAccessory(ProductsModel product) {
    final index = cancelledAccessoriesList
        .indexWhere((e) => e.productId == product.productId);
    if (index != -1 && cancelledAccessoriesList[index].salesCount > 0) {
      cancelledAccessoriesList[index] = cancelledAccessoriesList[index]
          .copyWith(saleCount: cancelledAccessoriesList[index].salesCount - 1);
      notifyListeners();
    }
  }

  void setReturnAccessoriesList(CustomerDetailsModel customerData) {
    print("Setting return accessories list");
    returnAccessoriesList.clear();
    var clonedCustomerData = customerData.copyWith();
    returnAccessoriesList.addAll(
      clonedCustomerData.products.values
          .where((e) =>
              e is ProductsModel &&
              e.productCategory == "Accessories" &&
              e.plans == "Facility" &&
              e.quantity != 0)
          .cast<ProductsModel>(), // Safe type casting
    );
    for (var element in returnAccessoriesList) {
      element.salesCount = 0;
    }
    notifyListeners();
  }

  void returnIncrementAccessoriesSale(String productId) {
    int index =
        returnAccessoriesList.indexWhere((item) => item.productId == productId);
    if (index != -1 &&
        returnAccessoriesList[index].quantity >
            returnAccessoriesList[index].salesCount) {
      returnAccessoriesList[index] = returnAccessoriesList[index].copyWith(
        saleCount: returnAccessoriesList[index].salesCount + 1,
      );
      notifyListeners();
    }
  }

  void returnDecrementAccessoriesSale(String productId) {
    int index =
        returnAccessoriesList.indexWhere((item) => item.productId == productId);
    if (index != -1 && returnAccessoriesList[index].salesCount > 0) {
      returnAccessoriesList[index] = returnAccessoriesList[index].copyWith(
        saleCount: returnAccessoriesList[index].salesCount - 1,
      );
      notifyListeners();
    }
  }

  bool checkCompleteProductCancelled(CustomerDetailsModel customerData) {
    int customerTotalFiveGallon = customerData.fiveGallonBottle.facility +
        customerData.fiveGallonBottle.deposit;

    int totalCancelledFiveGallon =
        cancelledDepositFiveGallon + cancelledFacilityFiveGallon;

    int totalLostFiveGallon = lostFacilityFiveGallon + lostDepositFiveGallon;
    int totalCancelledOrLostFiveGallon =
        totalCancelledFiveGallon + totalLostFiveGallon;

    final List<ProductsModel> customerAccessories = customerData.products.values
        .cast<ProductsModel>()
        .where(
            (e) => e.productCategory == "Accessories" && e.plans == "Facility")
        .map((e) => e.copyWith(saleCount: e.quantity))
        .toList();

    int customerTotalAccessories =
        customerAccessories.fold(0, (sum, e) => sum + (e.quantity ?? 0));

    List<ProductsModel> cancelledLostAccessories =
        lostAccessoriesList.where((e) => e.salesCount != 0).toList();

    List<ProductsModel> cancelledAccessories = cancelledAccessoriesList;

    int totalCancelledOrLostAccessories = cancelledLostAccessories.fold(
            0, (sum, e) => sum + (e.salesCount ?? 0)) +
        cancelledAccessories.fold(0, (sum, e) => sum + (e.salesCount ?? 0));

    bool fiveGallonMatches =
        totalCancelledOrLostFiveGallon == customerTotalFiveGallon;
    bool accessoriesMatches =
        totalCancelledOrLostAccessories == customerTotalAccessories;

    return fiveGallonMatches && accessoriesMatches;
  }

  returnGrandTotal() {
    returnAgreementGrandTotal = 0;
    // double totalAccessoriesAmount = lostAccessoriesList.where((product) => product.saleCount != 0).fold(0.0, (total, product) => total + product.price*product.saleCount);
    // returnAgreementGrandTotal = totalAccessoriesAmount +returnFiveGallonTotalPrice;
    returnAgreementGrandTotal = returnFiveGallonTotalPrice;
    notifyListeners();
  }

  clearReturnControllers() {
    fiveGallonReturnQuantity = 0;
    fiveGallonReturnDeposit = 0;
    fiveGallonReturnFacility = 0;
    returnAgreementGrandTotal = 0;
    returnFiveGallonTotalPrice = 0;
    returnFacilityController.text = '0';
    returnDepositController.text = '0';
    fiveGallonReturnFoc = 0;
    returnFocController.text = '0';
    for (var element in returnAccessoriesList) {
      element.salesCount = 0;
    }
    returnAccessoriesControllers.forEach((productId, controller) {
      controller.text = '0';
    });
    notifyListeners();
  }

  List<ProductsModel> getSelectedReturnAgreementItems() {
    return returnAccessoriesList.where((e) => e.salesCount != 0).toList();
  }

  /// Extra service agreements
  int extraFiveGallonDepositQty = 0;
  int extraFiveGallonFacilityQty = 0;
  double extraFiveGallonTotalPrice = 0;
  double extraAgreementGrandTotal = 0;
  List<ProductModel> getSelectedExtraAgreementItems(
      {bool isForInvoice = false}) {
    return salesExecutiveProvider.extraAgreementAccessoriesList
        .where((e) =>
            (e.isSelected || e.salesCount != 0) &&
            (!isForInvoice || e.productStatus != "COUPON_PRODUCT"))
        .toList();
  }

  List<ProductModel> getSelectedExtraAgreementItemsForInvoice() =>
      getSelectedExtraAgreementItems(isForInvoice: true);

  Future<void> incrementFiveGallonDeposit(
      BuildContext context, CustomerDetailsModel customerData) async {
    final prefs = await SharedPreferences.getInstance();
    final staffRouteId = prefs.getStringList('routeId');

    final jobRole = prefs.getString('job_role');
    String? userId = prefs.getString('userId');
    print("🔍 setFacilityQtyDirectly - staffId: $userId, jobRole: $jobRole");

    String stockId;
    if (jobRole == "Sales Executive") {
      if (userId == null || userId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No staff ID found');
        return;
      }
      stockId = userId;
    } else {
      if (staffRouteId == null || staffRouteId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No route ID found');
        return;
      }
      stockId = staffRouteId.first;
    }

    if (fiveGallonProductId == '') {
      showWarningSnackBar(context, '⚠️ No five gallon product found');
      return;
    }
    print(
        "🔍 setFacilityQtyDirectly - stockId: $stockId, fiveGallonProductId: $fiveGallonProductId");
    final int stockCount = await getStockCount(
      stockId,
      fiveGallonProductId!,
    );

    // ✅ Check combined total usage
    final int totalUsed =
        extraFiveGallonDepositQty + extraFiveGallonFacilityQty;
    if (totalUsed + 1 > stockCount) {
      showWarningSnackBar(
          context, '⚠️ Only $stockCount items available in stock');
      return;
    }

    extraFiveGallonDepositQty++;
    calculateFiveGallonTotalPrice(customerData);
    extraGrandTotal(); // ✅ Recalculate extraAgreementGrandTotal
    notifyListeners();
  }

  Future<void> decrementFiveGallonDeposit(
      BuildContext context, CustomerDetailsModel customerData) async {
    if (extraFiveGallonDepositQty > 0) {
      extraFiveGallonDepositQty--;
      calculateFiveGallonTotalPrice(customerData);
      extraGrandTotal(); // ✅ Recalculate extraAgreementGrandTotal
      notifyListeners();
    } else {
      showWarningSnackBar(context, '⚠️ Quantity cannot be less than zero');
    }
  }

  Future<void> decrementFiveGallonFacility(BuildContext context) async {
    if (extraFiveGallonFacilityQty > 0) {
      extraFiveGallonFacilityQty--;
      notifyListeners();
    } else {
      showWarningSnackBar(context, '⚠️ Quantity cannot be less than zero');
    }
  }

  bool isProcessingF = false;
  Future<void> incrementFiveGallonFacility(BuildContext context) async {
    print("Incrementing facility qty...");
    // if (isProcessingF) return;
    isProcessingF = true;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    final staffRouteId = prefs.getStringList('routeId');
    final jobRole = prefs.getString('job_role');
    String? userId = prefs.getString('userId');
    print("🔍 setFacilityQtyDirectly - staffId: $userId, jobRole: $jobRole");

    String stockId;
    if (jobRole == "Sales Executive") {
      if (userId == null || userId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No staff ID found');
        return;
      }
      stockId = userId;
    } else {
      if (staffRouteId == null || staffRouteId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No route ID found');
        return;
      }
      stockId = staffRouteId.first;
    }

    if (fiveGallonProductId == '') {
      showWarningSnackBar(context, '⚠️ No five gallon product found');
      return;
    }
    print(
        "🔍 setFacilityQtyDirectly - stockId: $stockId, fiveGallonProductId: $fiveGallonProductId");
    final int stockCount = await getStockCount(
      stockId,
      fiveGallonProductId!,
    );
    // ✅ Check combined total usage
    final int totalUsed =
        extraFiveGallonDepositQty + extraFiveGallonFacilityQty;
    if (totalUsed + 1 > stockCount) {
      showWarningSnackBar(
          context, '⚠️ Only $stockCount items available in stock');
      return;
    }

    extraFiveGallonFacilityQty++;
    isProcessingF = false;
    notifyListeners();
  }

  void calculateFiveGallonTotalPrice(CustomerDetailsModel customerData) {
    print(customerData.customerId);
    print("customerData.customerId");
    double depositRate = (salesExecutiveProvider.fiveGallonBottlePrice > 0)
        ? salesExecutiveProvider.fiveGallonBottlePrice
        : customerData.fiveGallonBottle.depositPrice;
    extraFiveGallonTotalPrice = extraFiveGallonDepositQty * depositRate;
    extraGrandTotal(); // ✅ Recalculate extraAgreementGrandTotal when price changes
    notifyListeners();
  }

  clearExtraAgreementControllers() {
    for (var element in salesExecutiveProvider.extraAgreementAccessoriesList) {
      element.isSelected = false;
      element.plans = 'Sale';
      element.salesCount = 0;
    }
    extraAccessoriesControllers.forEach((productId, controller) {
      controller.text = '0';
    });
    paymentControllers = {};
    couponAmountTotal = 0;
    extraFiveGallonDepositQty = 0;
    couponLeafPriceController.text = '0';
    extraFiveGallonFacilityQty = 0;
    extraFiveGallonTotalPrice = 0;
    extraAgreementGrandTotal = 0;
    depositTextController.text = '0';
    facilityTextController.text = '0';
    lostTextController.text = '0';
    notifyListeners();
  }
  void resetSalesSummaryValues() {
    taxableTotal = 0.0;
    vatValue = 0.0;
    depositTotal = 0.0;
    salesDetailsGrandTotal = 0.0;
    salesGrandTotal = 0.0;
    totalSalesAmount = 0.0;
    totalSalesOnly = 0.0;
    positiveOnlyGrandTotal = 0.0;
    petBottleTotalAmount = 0.0;
    extraAgreementIncludingAmount = 0.0;
    extraAgreementExcludingAmount = 0.0;
    extraVatForExcludingOverride = 0.0;
    extraAgreementGrandTotal = 0.0;
    notifyListeners();
  }
  bool _isIncrementing = false;
  bool get isIncrementing => _isIncrementing;

  Future<void> incrementExtraAccessoriesSale(
    BuildContext context,
    ProductModel item,
    SalesExecutiveProvider salesExPro,
      CustomerDetailsModel customerData
  )
  async {
    if (_isIncrementing) return;
    _isIncrementing = true;
    notifyListeners();
    // ✅ Step 1: Get route ID (works for Salesman & Driver)
    // final stockId = await getUnifiedRouteId(context);
    // if (stockId == null) {
    //   _isIncrementing = false;
    //   notifyListeners();
    //   return;
    // }
    //
    // // ✅ Step 2: Fetch available stock count
    // final int stockCount = await getStockCount(stockId, item.productId);
    final prefs = await SharedPreferences.getInstance();
    final staffRouteId = prefs.getStringList('routeId');
    final jobRole = prefs.getString('job_role');
    String? userId = prefs.getString('userId');
    print(
        "🔍 setExtraAccessoriesQtyDirectly - staffId: $userId, jobRole: $jobRole");

    String stockId;
    if (jobRole == "Sales Executive") {
      if (userId == null || userId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No staff ID found');
        return;
      }
      stockId = userId;
    } else {
      if (staffRouteId == null || staffRouteId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No route ID found');
        return;
      }
      stockId = staffRouteId.first;
    }

    final int stockCount = await getStockCount(stockId, item.productId);

    // ✅ Step 3: Check if adding one exceeds stock
    if (item.salesCount + 1 > stockCount) {
      showWarningSnackBar(
        context,
        '⚠️ Only $stockCount items available in stock',
      );
      _isIncrementing = false;
      notifyListeners();
      return;
    }

    // ✅ Step 4: Safe to increment
    item.salesCount++;
    extraGrandTotal();
    salesDetailsGrandTotalSum(customerData);
    notifyListeners();

    // ✅ Start QR AFTER increment
    final selectedProducts = getSelectedExtraAgreementItems();
    salesExPro.startQRScanningProcess(selectedProducts);

    if (salesExPro.isShowingQRDialog) {
      await salesExPro.showQRDialog(context, selectedProducts);
    }

    _isIncrementing = false; // ✅ unlock
    notifyListeners();
  }
  double getExtraAgreementDisplayTotal(bool isExcludingTax) { // ← PUTHIYATHU: display-only function
    double vat = 0.0;

    if (isExcludingTax) {
      // customer global EXCLUDING — "Including" mark cheytha items matram ozhivakku
      double taxableExtra = extraAgreementGrandTotal - extraFiveGallonTotalPrice - extraAgreementIncludingAmount;
      if (taxableExtra < 0) taxableExtra = 0;
      vat = taxableExtra * 0.05;
    } else {
      // customer global INCLUDING — "Excluding" mark cheytha items matram add
      vat = extraAgreementExcludingAmount * 0.05;
    }

    return extraAgreementGrandTotal + vat; // ← raw amount + applicable vat, display-inu maathram
  }
  Future<void> decrementExtraAccessoriesSale(
    BuildContext context,
    ProductModel item,
  )
  async {
    // ✅ Step 1: Get route ID safely (works for Salesman & Driver)
    final stockId = await getUnifiedRouteId(context);
    if (stockId == null) return;
    print("11111");

    // ✅ Step 2: Fetch stock count
    final int stockCount = await getStockCount(stockId, item.productId);

    // ✅ Step 3: Check stock availability
    if (stockCount <= 0) {
      showWarningSnackBar(context, '⚠️ No stock available for this item');
      return;
    }

    // ✅ Step 4: Safe to decrement
    if (item.salesCount > 0) {
      item.salesCount--;

      // If item count hits zero, unselect it
      if (item.salesCount == 0) {
        item.isSelected = false;
      }
    }

    // ✅ Step 5: Recalculate totals and update UI
    extraGrandTotal();
    notifyListeners();
  }

  // extraGrandTotal() {
  //   extraAgreementGrandTotal = 0;
  //   double totalAccessoriesAmount = salesExecutiveProvider
  //       .extraAgreementAccessoriesList
  //       .where((product) => product.isSelected && product.plans == "Sale")
  //       .map((item) => item.price * item.salesCount)
  //       .fold(0.0, (total, price) => total + price);
  //   extraAgreementGrandTotal =
  //       totalAccessoriesAmount + extraFiveGallonTotalPrice;
  //   notifyListeners();
  // }
  double extraAgreementIncludingAmount = 0.0;
  double extraAgreementExcludingAmount = 0.0;

  extraGrandTotal() {
    extraAgreementGrandTotal = 0;
    extraAgreementIncludingAmount = 0;
    extraAgreementExcludingAmount = 0;

    final selectedSaleItems = salesExecutiveProvider.extraAgreementAccessoriesList
        .where((product) => product.isSelected && product.plans == "Sale");

    double totalAccessoriesAmount = selectedSaleItems
        .map((item) => item.price * item.salesCount)
        .fold(0.0, (total, price) => total + price);

    extraAgreementIncludingAmount = selectedSaleItems
        .where((item) => item.taxType == "INCLUDING")
        .map((item) => item.price * item.salesCount)
        .fold(0.0, (total, price) => total + price);

    extraAgreementExcludingAmount = selectedSaleItems
        .where((item) => item.taxType == "EXCLUDING")
        .map((item) => item.price * item.salesCount)
        .fold(0.0, (total, price) => total + price);

    extraAgreementGrandTotal = totalAccessoriesAmount + extraFiveGallonTotalPrice;
    notifyListeners();
  }
  // setExtraAccessoriesPaymentPlans(String productName, String value) {
  //   int index = salesExecutiveProvider.extraAgreementAccessoriesList
  //       .indexWhere((element) => element.productName == productName);
  //   salesExecutiveProvider.extraAgreementAccessoriesList[index].plans = value;
  //   double totalAccessoriesAmount = salesExecutiveProvider
  //       .extraAgreementAccessoriesList
  //       .where((product) => product.isSelected && product.plans == "Sale")
  //       .map((item) => item.price * item.salesCount)
  //       .fold(0.0, (total, price) => total + price);
  //   extraAgreementGrandTotal =
  //       totalAccessoriesAmount + extraFiveGallonTotalPrice;
  //   notifyListeners();
  // }
  setExtraAccessoriesPaymentPlans(String productName, String value) {
    int index = salesExecutiveProvider.extraAgreementAccessoriesList
        .indexWhere((element) => element.productName == productName);
    salesExecutiveProvider.extraAgreementAccessoriesList[index].plans = value;
    double totalAccessoriesAmount = salesExecutiveProvider
        .extraAgreementAccessoriesList
        .where((product) => product.isSelected && product.plans == "Sale")
        .map((item) => item.price * item.salesCount)
        .fold(0.0, (total, price) => total + price);
    extraAgreementGrandTotal =
        totalAccessoriesAmount + extraFiveGallonTotalPrice;
    extraAgreementExcludingAmount = salesExecutiveProvider
        .extraAgreementAccessoriesList
        .where((product) => product.isSelected && product.plans == "Sale" && product.taxType == "EXCLUDING")
        .map((item) => item.price * item.salesCount)
        .fold(0.0, (total, price) => total + price);
    extraAgreementIncludingAmount = salesExecutiveProvider
        .extraAgreementAccessoriesList
        .where((product) => product.isSelected && product.plans == "Sale" && product.taxType == "INCLUDING")
        .map((item) => item.price * item.salesCount)
        .fold(0.0, (total, price) => total + price);
    notifyListeners();
  }
  // setExtraAccessoriesTaxType(String productName, String value) {
  //   int index = salesExecutiveProvider.extraAgreementAccessoriesList
  //       .indexWhere((element) => element.productName == productName);
  //   salesExecutiveProvider.extraAgreementAccessoriesList[index].taxType = value;
  //   extraGrandTotal(); // recalc
  //   notifyListeners();
  // }
  setExtraAccessoriesTaxType(String productName, String value) {
    int index = salesExecutiveProvider.extraAgreementAccessoriesList
        .indexWhere((element) => element.productName == productName);
    salesExecutiveProvider.extraAgreementAccessoriesList[index].taxType = value;
    extraGrandTotal(); // recalc split
    notifyListeners();
  }
  /// cancel agreement
  double cancelAgreementTotalAmount = 0;
  double cancelAgreementGrandTotal = 0;
  double cancelAgreementLostGrandTotal = 0;
  double cancelAgreementDepositReturnAmount = 0;
  TextEditingController cancelRemarkController = TextEditingController();

  List<String> cancelRemarkOptions = [];
  bool isRemarksLoading = false;

  List<String> rescheduleRemarkOptions = [];
  bool isRescheduleRemarksLoading = false;

  void clearRescheduleRemarksCache() {
    rescheduleRemarkOptions = [];
  }

  Future<void> fetchRescheduleRemarks({bool forceRefresh = false}) async {
    if (!forceRefresh && rescheduleRemarkOptions.isNotEmpty) return;

    try {
      isRescheduleRemarksLoading = true;
      notifyListeners();

      final snapshot = await db.collection('REMARKS').get();
      final List<Map<String, dynamic>> items = [];

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final data = doc.data();
          final status = (data['STATUS'] ?? data['status'] ?? 'ACTIVE').toString().toUpperCase();
          final type = (data['TYPE'] ?? data['type'] ?? '').toString().toLowerCase().trim();

          if (status == 'ACTIVE' && type == 'reschedule task') {
            final text = (data['REMARK'] ?? data['remark'] ?? data['NAME'] ?? data['name'] ?? data['TITLE'] ?? data['title'] ?? '').toString().trim();
            final order = data['ORDER'] ?? data['order'] ?? 999;
            if (text.isNotEmpty) {
              items.add({
                'text': text,
                'order': order is int ? order : int.tryParse(order.toString()) ?? 999,
              });
            }
          }
        }
      }

      items.sort((a, b) => (a['order'] as int).compareTo(b['order'] as int));
      List<String> options = items.map((e) => e['text'] as String).toList();

      // Ensure 'other' / 'Other' is at the bottom
      final hasOther = options.any((item) => item.toLowerCase() == 'other');
      options.removeWhere((item) => item.toLowerCase() == 'other');
      if (hasOther) {
        options.add('Other');
      }

      rescheduleRemarkOptions = options;
    } catch (e) {
      print("Error fetching Reschedule REMARKS: $e");
    } finally {
      isRescheduleRemarksLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchRemarks() async {
    try {
      isRemarksLoading = true;
      final snapshot = await db.collection('REMARKS').get();
      if (snapshot.docs.isNotEmpty) {
        final List<Map<String, dynamic>> items = [];
        for (var doc in snapshot.docs) {
          final data = doc.data();
          final status = (data['STATUS'] ?? data['status'] ?? 'ACTIVE').toString().toUpperCase();
          final type = (data['TYPE'] ?? data['type'] ?? '').toString().toLowerCase().trim();
          if (type == 'reschedule task') continue;
          if (status == 'ACTIVE') {
            final text = (data['REMARK'] ?? data['remark'] ?? data['NAME'] ?? data['name'] ?? data['TITLE'] ?? data['title'] ?? doc.id).toString().trim();
            final order = data['ORDER'] ?? data['order'] ?? 999;
            if (text.isNotEmpty) {
              items.add({
                'text': text,
                'order': order is int ? order : int.tryParse(order.toString()) ?? 999,
              });
            }
          }
        }
        items.sort((a, b) => (a['order'] as int).compareTo(b['order'] as int));
        List<String> options = items.map((e) => e['text'] as String).toList();

        // Ensure 'other' is at the bottom
        options.removeWhere((item) => item.toLowerCase() == 'other');
        options.add('other');

        cancelRemarkOptions = options;
      }
    } catch (e) {
      print("Error fetching REMARKS: $e");
    } finally {
      isRemarksLoading = false;
      notifyListeners();
    }
  }

  clearCancelAgreement() {
    lostFiveGallonTotalPrice = 0;
    lostDepositQuantity = 0;
    availableFocForCancel = 0;
    cancelRemarkController.clear();
    cancelAgreementGrandTotal = 0;
    cancelAgreementTotalAmount = 0;
    cancelAgreementLostGrandTotal = 0;
    cancelAgreementDepositReturnAmount = 0;
    for (var element in lostAccessoriesList) {
      element.salesCount = 0;
    }
    notifyListeners();
  }

  focClearing() {
    cancelledFocBottles = 0;
    notifyListeners();
  }

  setCancelledFiveGallon(CustomerDetailsModel customerData) {
    lostDepositFiveGallon = 0;
    lostFacilityFiveGallon = 0;
    cancelFiveGallonTotalPrice = 0;
    final fiveGallon = customerData.fiveGallonBottle;
    // int totalQuantity = fiveGallon.deposit + fiveGallon.facility + customerData.approvedFocBottles;
    int totalQuantity = fiveGallon.deposit + fiveGallon.facility;
    fiveGallonCancelQuantity = totalQuantity;
    cancelledDepositFiveGallon = fiveGallon.deposit;
    cancelledFacilityFiveGallon = fiveGallon.facility;
    cancelFiveGallonTotalPrice =
        cancelledDepositFiveGallon * fiveGallon.depositPrice;
    availableFocForCancel = customerData.approvedFocBottles;
    notifyListeners();
  }

//   void cancelGrandTotal(CustomerDetailsModel customerData) {
//     double totalLostAccessoriesAmount = lostAccessoriesList
//         .where((product) => product.salesCount != 0)
//         .fold(0.0, (total, product) => total + (product.price * product.salesCount));
//     int balanceBottle=0;
// if(lostDepositFiveGallon==0&&lostFacilityFiveGallon==0){
//   print("ddddddddddddddddddd");
//   balanceBottle=customerData.fiveGallonBottle.deposit;
//     }else{
//   print("yyyyyyyyyyyyyyyyyy $lostDepositFiveGallon");
//
//   balanceBottle =customerData.fiveGallonBottle.deposit-lostDepositFiveGallon;
//
// }
//     print("qqqqqqqqqqqqq $lostFiveGallonTotalPrice");
//     print("balanceBottle  $balanceBottle");
//     double depositPrice = customerData.fiveGallonBottle.depositPrice ?? 0.0;
// double depositTotal=balanceBottle*depositPrice;
//     print("depositTotal $depositTotal");
//     double cancelGrandTotal = depositTotal - (lostFiveGallonTotalPrice + totalLostAccessoriesAmount);
//
//     cancelAgreementGrandTotal = cancelGrandTotal;
//     cancelAgreementGrandTotal = cancelGrandTotal > 0 ? cancelGrandTotal : 0.0;
//     // cancelAgreementLostGrandTotal = cancelGrandTotal < 0 ? cancelGrandTotal.abs() : 0.0;
//     cancelAgreementLostGrandTotal = lostFiveGallonTotalPrice + totalLostAccessoriesAmount;
//     notifyListeners();
//   }

  void cancelGrandTotal2(CustomerDetailsModel customerData) {
    // Calculate total amount for lost accessories
    cancelAgreementLostGrandTotal = 0;
    cancelAgreementDepositReturnAmount = 0;
    double totalLostAccessoriesAmount = lostAccessoriesList
        .where((product) => product.salesCount != 0)
        .fold(0.0,
            (total, product) => total + (product.price * product.salesCount));

    // Get bottle data
    // int initialDepositBottles = customerData.fiveGallonBottle.deposit;
    int initialDepositBottles = cancelledDepositFiveGallon;
    double depositPrice = customerData.fiveGallonBottle.depositPrice ?? 0.0;

    // Calculate remaining deposit bottles (subtract any lost deposit bottles)
    int remainingDepositBottles = 0;
    print("dlmcksmcmsociom $initialDepositBottles");
    print("lostDepositFiveGallon $lostDepositFiveGallon");
    print("lostFacilityFiveGallon $lostFacilityFiveGallon");

    if (lostDepositFiveGallon == 0 && lostFacilityFiveGallon == 0) {
      // No bottles lost
      remainingDepositBottles = initialDepositBottles;
    } else {
      // Some bottles lost - subtract lost deposit bottles from initial deposit bottles
      // remainingDepositBottles = (initialDepositBottles - lostDepositFiveGallon).clamp(0, initialDepositBottles);

      if (initialDepositBottles > 0) {
        // remainingDepositBottles = (initialDepositBottles - lostDepositFiveGallon).clamp(0, initialDepositBottles);
        print("uuuuuuuuuuuuuuuuuu $lostDepositFiveGallon");
        print("sdddddddddddddddd $initialDepositBottles");
        // remainingDepositBottles = initialDepositBottles - lostDepositFiveGallon;
        remainingDepositBottles = lostDepositFiveGallon;
        print("remainingDepositBottles $remainingDepositBottles");
        print("lostDepositFiveGallon $lostDepositFiveGallon");
      } else {
        print("kmxxxxxxxxxxxxxxxx ");
        remainingDepositBottles = 0;
      }
    }
    print("remainingDepositBottles $remainingDepositBottles");

    // Calculate deposit refund for remaining bottles
    double depositRefund = remainingDepositBottles * depositPrice;
    // Use your existing lost bottle charges (this already includes all lost bottles * 20)
    // double totalCharges = lostFiveGallonTotalPrice + totalLostAccessoriesAmount;
    double totalCharges =
        (lostFacilityFiveGallon * depositPrice) + totalLostAccessoriesAmount;

    print("Initial deposit bottles: $initialDepositBottles");
    print("Lost deposit bottles: $lostDepositFiveGallon");
    print("Lost facility bottles: $lostFacilityFiveGallon");
    print("Remaining deposit bottles for refund: $remainingDepositBottles");
    print("Deposit price per bottle: $depositPrice");
    print("Deposit refund amount: $depositRefund");
    print("Lost bottles total charge: $lostFiveGallonTotalPrice");
    print("Lost accessories charges: $totalLostAccessoriesAmount");
    print("Total charges: $totalCharges");

    // Calculate net amount (refund - charges)
    double netAmount = totalCharges - depositRefund;

    // Set final values
    // cancelAgreementGrandTotal = netAmount > 0 ? netAmount :netAmount.abs();
    cancelAgreementGrandTotal = netAmount;
    // cancelAgreementTotalAmount = netAmount > 0 ? netAmount : 0.0;
    cancelAgreementTotalAmount = depositRefund;
    // cancelAgreementLostGrandTotal = netAmount < 0 ? netAmount.abs() : 0.0;
    cancelAgreementLostGrandTotal = totalCharges;
    if (depositRefund > totalCharges) {
      cancelAgreementDepositReturnAmount = totalCharges - depositRefund;
    } else {
      cancelAgreementDepositReturnAmount = 0;
    }

    print("Net amount: $netAmount");
    print(
        "cancelAgreementDepositReturnAmount: $cancelAgreementDepositReturnAmount");
    print("Final refund amount: $cancelAgreementGrandTotal");
    print("Final amount owed: $cancelAgreementLostGrandTotal");

    notifyListeners();
  }

  int cancelledDepositFiveGallon = 0;
  int cancelledFacilityFiveGallon = 0;

  int lostDepositFiveGallon = 0;
  int lostFacilityFiveGallon = 0;

  List<ProductsModel> cancelledAccessoriesList = [];

  void setCancelAgreementItems(CustomerDetailsModel customerData) {
    // final List<ProductsModel> facilityAccessories =
    // customerData.products.values.cast<ProductsModel>().where((e) =>
    // e.productCategory == "Accessories" &&
    //     e.plans == "Facility"
    //     && !lostAccessoriesList.any((item) =>
    //     item.productId == e.productId && e.salesCount!=0)).toList();

    final List<ProductsModel> facilityAccessories = customerData.products.values
        .cast<ProductsModel>()
        .where(
            (e) => e.productCategory == "Accessories" && e.plans == "Facility")
        .map((e) => e.copyWith(
                saleCount: e.quantity) // create a copy with updated salesCount
            )
        .toList();

    for (var product in facilityAccessories) {
      product.salesCount = product.quantity;
    }
    cancelledAccessoriesList = facilityAccessories.toSet().toList();
    notifyListeners();
  }

  void getSelectedCancelAgreementItems(
      CustomerDetailsModel customerData, String productId) {
    final List<ProductsModel> facilityAccessories = customerData.products.values
        .cast<ProductsModel>()
        .where((e) =>
            e.productCategory == "Accessories" &&
            e.plans == "Facility" &&
            !lostAccessoriesList.any(
                (item) => item.productId == e.productId && e.salesCount != 0))
        .toList();

    for (var accessory in facilityAccessories) {
      final matchingLostItems = lostAccessoriesList
          .where((item) => item.productId == accessory.productId);

      if (matchingLostItems.isNotEmpty) {
        final lostItem = matchingLostItems.first;
        print("product id  ${lostItem.productName}");
        print("product id  ${lostItem.salesCount}");
        accessory.quantity = (accessory.quantity - lostItem.salesCount);
        print("accessory.salesCount   ${accessory.salesCount}");
      }
    }

    cancelledAccessoriesList = facilityAccessories.toSet().toList();
    notifyListeners();
  }

  List<ProductModel> cancelAgreementsProducts(
      CustomerDetailsModel customerData) {
    final facilityAccessories = customerData.products.values
        .where(
            (e) => e.productCategory == "Accessories" && e.plans == "Facility")
        .cast<ProductModel>() // 👈 Force cast to List<ProductModel>
        .toList();

    facilityAccessories.removeWhere((lostItem) => lostAccessoriesList
        .any((item) => item.productId == lostItem.productId));

    return facilityAccessories;
  }

  String isCancelAgreement = "";
  notifyCancelAgreement() {
    isCancelAgreement = "YES";
    print("entered to notifyCancelAgreement");
    notifyListeners();
  }

  String generateOTP() {
    final Random random = Random();
    return (100000 + random.nextInt(900000)).toString();
  }

  String otpNumber = '';
  bool isOtpLoading = false;
  bool canResendOtp = false;
  otpLoader(bool value) {
    isOtpLoading = value;
    notifyListeners();
  }

  isResendOtpLoader(bool value) {
    canResendOtp = value;
    notifyListeners();
  }

  int otpValidity = 60;
  Timer? timer;
  void startTimer() {
    print("Starting timer..."); // Debug print
    otpValidity = 60;
    isResendOtpLoader(true);
    timer?.cancel(); // Cancel any existing timer
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (otpValidity > 0) {
        otpValidity--;
        notifyListeners();
      } else {
        isResendOtpLoader(false);
        timer.cancel();
        notifyListeners();
      }
    });
  }

  Future<void> sendOTPForAgreement(
      BuildContext context,
      String phoneNumber,
      String fromResendOtp,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation) async {
    otpLoader(true);
    if (canResendOtp) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              "Please wait $otpValidity seconds before requesting new OTP"),
          backgroundColor: Colors.orange,
        ),
      );
      otpLoader(false);
      return;
    }
    try {
      String generatedOTP = generateOTP();
      otpNumber = generatedOTP;
      String template =
          "OTP+for+your+mobile+number+verification+is+$otpNumber.Spinecodes";
      final uri = Uri.parse('https://m1.sarv.com/api/v2.0/sms_campaign.php'
          '?token=140634824266559c35cb5aa4.81948085'
          '&user_id=76595417'
          '&route=TR'
          '&template_id=13908'
          '&sender_id=SPINEO'
          '&language=EN'
          '&template=$template'
          '&contact_numbers=$phoneNumber');

      // Send the OTP via API
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        startTimer();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("OTP sent successfully!"),
            backgroundColor: Colors.green,
          ),
        );
        if (fromResendOtp != "ResendOtp") {
          callNext(
              AgreementOtpVerificationSalesManScreen(
                category: selectedCategory,
                phoneNumber: phoneNumber,
                customerDetailsModel: customerData,
                fromWhere: fromWhere,
                phoneOrderId: phoneOrderId,
                fromShiftLocation: fromShiftLocation,
              ),
              context);
        } else {
          print("navigating to otp screen");
          callNextReplacement(
              AgreementOtpVerificationSalesManScreen(
                category: selectedCategory,
                phoneNumber: phoneNumber,
                customerDetailsModel: customerData,
                fromWhere: fromWhere,
                phoneOrderId: phoneOrderId,
                fromShiftLocation: fromShiftLocation,
              ),
              context);
        }
      } else {
        throw Exception('HTTP Error: ${response.statusCode}');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error sending OTP: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      otpLoader(false);
    }
  }

  int agreementSelectionIndex = 0;

  void updateAgreementSelection(int index) {
    agreementSelectionIndex = index;
    notifyListeners();
  }

  skipButtonFunction(
    BuildContext context,
    String agreementType,
    String phone,
    CustomerDetailsModel customerData,
    String fromWhere,
    String phoneOrderId,
    String fromShiftLocation,
    String callType,
  ) {
    print("calltypepased$callType");
    String key = DateTime.now().microsecondsSinceEpoch.toString();
    notifyAgreementPdf(true);
    print("entered to verifyAgreementFixedOtp");
    switch (agreementType) {
      case "Cancel":
        notifyCancelAgreement();
        String key = DateTime.now().microsecondsSinceEpoch.toString();
        if (fiveGallonLostDeposit != 0 ||
            fiveGallonLostFacility != 0 ||
            getSelectedLostAgreementItems().any((e) => e.salesCount > 0)) {
          selectedSaleAgreements.add(
            AgreementType.lost,
          );
        }
        try {
          addDailySales(
            context,
            customerData,
            key,
            fromWhere,
            phoneOrderId,
            fromShiftLocation,
            callType: callType,
          );
        } catch (e) {
          print("DEBUG: addDailySales failed in verifyAgreementOtp: $e");
          return;
        }

        // cancelGrandTotal(customerData);
        break;
      case "Extra":
        selectedSaleAgreements.add(
          AgreementType.extra,
        );
        extraGrandTotal();
        break;
      case "Return":
        // dsrSaleCount=returnFiveGallonDepositQty+extraFiveGallonFacilityQty;
        selectedSaleAgreements.add(
          AgreementType.returnAgreement,
        );
        returnGrandTotal();
        break;
      case "Lost":
        selectedSaleAgreements.add(
          AgreementType.lost,
        );
        lostGrandTotal();
        break;
      default:
        break;
    }

    Future.delayed(const Duration(seconds: 2), () {
      setAgreements(
          customerData, customerData.dsrBottles, selectedSaleAgreements);
      salesDetailsGrandTotalSum(customerData);
      back(context);
      back(context);
      if (agreementType == "Cancel") {
        // back(context);
        updateAgreementSelection(1);
        callNextReplacement(
            CancelAndLostInvoiceScreen(
              customerData: customerData,
              billId: key,
              userPhone: phone,
              totalAmount: salesDetailsGrandTotal,
              fromWhere: fromWhere,
              userDesignation: '',
              callType: callType,
            ),
            context);
      }
    });
    // focClearing();
    notifyListeners();
  }

  verifyAgreementOtp(
    BuildContext context,
    String enteredOtp,
    String agreementType,
    String phone,
    CustomerDetailsModel customerData,
    String fromWhere,
    String phoneOrderId,
    String fromShiftLocation,
    String callType,
  ) {
    if (otpNumber == enteredOtp) {
      String key = DateTime.now().microsecondsSinceEpoch.toString();
      notifyAgreementPdf(true);
      print("entered to verifyAgreementFixedOtp");
      try {
        Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false)
            .onCategorySelected(agreementType);
      } catch (e) {
        print("Error updating agreement category provider: $e");
      }
      switch (agreementType) {
        case "Cancel":
          notifyCancelAgreement();
          String key = DateTime.now().microsecondsSinceEpoch.toString();
          if (fiveGallonLostDeposit != 0 ||
              fiveGallonLostFacility != 0 ||
              getSelectedLostAgreementItems().any((e) => e.salesCount > 0)) {
            selectedSaleAgreements.add(
              AgreementType.lost,
            );
          }
          print("ffffffffffffffffffffffffff");
          try {
            addDailySales(
              context,
              customerData,
              key,
              fromWhere,
              phoneOrderId,
              fromShiftLocation,
              callType: callType,
            );
          } catch (e) {
            print("DEBUG: Sale failed: $e");
            return;
          }

          // cancelGrandTotal(customerData);
          break;
        case "Extra":
          selectedSaleAgreements.add(
            AgreementType.extra,
          );
          extraGrandTotal();
          break;
        case "Return":
          // dsrSaleCount=returnFiveGallonDepositQty+extraFiveGallonFacilityQty;
          selectedSaleAgreements.add(
            AgreementType.returnAgreement,
          );
          returnGrandTotal();
          break;
        case "Lost":
          selectedSaleAgreements.add(
            AgreementType.lost,
          );
          lostGrandTotal();
          break;
        default:
          break;
      }

      Future.delayed(const Duration(seconds: 2), () {
        setAgreements(
            customerData, customerData.dsrBottles, selectedSaleAgreements);
        salesDetailsGrandTotalSum(customerData);
        back(context);
        back(context);
        if (agreementType == "Cancel") {
          // back(context);
          updateAgreementSelection(1);
          callNextReplacement(
              CancelAndLostInvoiceScreen(
                customerData: customerData,
                billId: key,
                userPhone: phone,
                totalAmount: salesDetailsGrandTotal,
                fromWhere: fromWhere,
                userDesignation: '',
                callType: callType,
              ),
              context);
        }
      });
    }
    notifyListeners();
  }

  verifyAgreementFixedOtp(
    BuildContext context,
    String agreementType,
    CustomerDetailsModel customerData,
    String fromWhere,
    String phoneOrderId,
    String userPhone,
    String fromShiftLocation,
    String callType,
  ) {
    print("calltypepased$callType");
    notifyAgreementPdf(true);
    print("entered to verifyAgreementFixedOtp");
    try {
      Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false)
          .onCategorySelected(agreementType);
    } catch (e) {
      print("Error updating agreement category provider: $e");
    }
    String key = DateTime.now().microsecondsSinceEpoch.toString();
    switch (agreementType) {
      case "Cancel":
        if (fiveGallonLostDeposit != 0 ||
            fiveGallonLostFacility != 0 ||
            getSelectedLostAgreementItems().any((e) => e.salesCount > 0)) {
          selectedSaleAgreements.add(
            AgreementType.lost,
          );
        }
        try {
          addDailySales(
            context,
            customerData,
            key,
            fromWhere,
            phoneOrderId,
            fromShiftLocation,
            callType: callType,
          );
        } catch (e) {
          print("DEBUG: addDailySales failed in skipButtonFunction: $e");
          return;
        }
        notifyCancelAgreement();
        // cancelGrandTotal(customerData);
        break;
      case "Extra":
        selectedSaleAgreements.add(
          AgreementType.extra,
        );
        extraGrandTotal();
        break;
      case "Return":
        print("entered to Return Agreement");
        selectedSaleAgreements.add(
          AgreementType.returnAgreement,
        );
        // dsrSaleCount=returnFiveGallonDepositQty+extraFiveGallonFacilityQty;
        returnGrandTotal();
        break;
      case "Lost":
        selectedSaleAgreements.add(
          AgreementType.lost,
        );
        lostGrandTotal();
        break;
      default:
        break;
    }

    Future.delayed(const Duration(seconds: 2), () {
      setAgreements(
          customerData, customerData.dsrBottles, selectedSaleAgreements);
      salesDetailsGrandTotalSum(customerData);
      back(context);
      back(context);
      if (agreementType == "Cancel") {
        print("navigating to cancel invoice");
        // back(context);
        updateAgreementSelection(1);
        callNextReplacement(
            CancelAndLostInvoiceScreen(
              customerData: customerData,
              billId: key,
              userPhone: userPhone,
              totalAmount: salesDetailsGrandTotal,
              fromWhere: fromWhere,
              userDesignation: '',
              callType: callType,
            ),
            context);
      }
    });

    notifyListeners();
  }

  bool showSubmitButton = false;
  notifySubmitButton(bool value) {
    showSubmitButton = value;
    notifyListeners();
  }

  Future<void> sendOTPForNewAgreement(
      BuildContext context,
      String phoneNumber,
      String fromResendOtp,
      String docId,
      String customerId,
      String fromWhere,
      String userId,
      String userName,
      String userPhone,
      String region,
      String regionId,
      String route,
      String taskId,
      bool isFromTask,
      CustomerDetailsModel? customerData) async {
    otpLoader(true);
    if (canResendOtp) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              "Please wait $otpValidity seconds before requesting new OTP"),
          backgroundColor: Colors.orange,
        ),
      );
      otpLoader(false);
      return;
    }
    try {
      String generatedOTP = generateOTP();
      otpNumber = generatedOTP;
      String template =
          "OTP+for+your+mobile+number+verification+is+$otpNumber.Spinecodes";
      final uri = Uri.parse('https://m1.sarv.com/api/v2.0/sms_campaign.php'
          '?token=140634824266559c35cb5aa4.81948085'
          '&user_id=76595417'
          '&route=TR'
          '&template_id=13908'
          '&sender_id=SPINEO'
          '&language=EN'
          '&template=$template'
          '&contact_numbers=$phoneNumber');

      // Send the OTP via API
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        startTimer();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("OTP sent successfully!"),
            backgroundColor: Colors.green,
          ),
        );
        if (fromResendOtp != "ResendOtp") {
          callNext(
              NewAgreementOtpScreenForSalesScreen(
                phoneNumber: phoneNumber,
                customerPhone: customerData?.customerPhone ?? '',
                docId: docId,
                customerId: customerId,
                fromWhere: fromWhere,
                userId: userId,
                userName: userName,
                userPhone: userPhone,
                region: region,
                regionId: regionId,
                route: route,
                taskId: taskId,
                enquiryId: '',
                isFromTask: isFromTask,
                callType: '',
              ),
              context);
        } else {
          callNext(
              NewAgreementOtpScreenForSalesScreen(
                phoneNumber: phoneNumber,
                customerPhone: customerData?.customerPhone ?? '',
                docId: docId,
                customerId: customerId,
                fromWhere: fromWhere,
                userId: userId,
                userName: userName,
                userPhone: userPhone,
                region: region,
                regionId: regionId,
                route: route,
                taskId: taskId,
                enquiryId: '',
                isFromTask: isFromTask,
                callType: '',
              ),
              context);
        }
      } else {
        throw Exception('HTTP Error: ${response.statusCode}');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error sending OTP: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      otpLoader(false);
    }
  }

  verifyNewAgreement(BuildContext context) {
    print("entered to verifyAgreementFixedOtp");

    Future.delayed(const Duration(seconds: 2), () {
      print("entered to Future.delayed(const Duration(seconds: 2)");
      back(context);
      back(context);
    });

    notifyListeners();
  }

  DateTime? vacationFromDate;
  DateTime? vacationToDate;
  TextEditingController vacationRemarkController = TextEditingController();

  void setVacationFromDate(DateTime date) {
    vacationFromDate = date;
    notifyListeners();
  }

  void setVacationToDate(DateTime date) {
    vacationToDate = date;
    notifyListeners();
  }

  void clearVacationData() {
    vacationFromDate = null;
    vacationToDate = null;
    vacationRemarkController.clear();
    notifyListeners();
  }

  Future<bool> markCustomerVacation(CustomerDetailsModel customer) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'markCustomerVacation',
    );
    final userData = await getUserData();
    if (vacationFromDate == null || vacationToDate == null) {
      debugPrint('Vacation dates not set');
      return false;
    }

    try {
      debugPrint(
          'Updating vacation status for customer: ${customer.customerId}');
      debugPrint('From: ${vacationFromDate!.toIso8601String()}');
      debugPrint('To: ${vacationToDate!.toIso8601String()}');

      await db.collection('CUSTOMERS').doc(customer.customerId).update({
        // 'VACATION_STATUS': 'YES',
        // 'CUSTOMER_STATUS': 'VACATION',
        'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
        'VACATION_TO': Timestamp.fromDate(vacationToDate!),
        'VACATION_REMARKS': vacationRemarkController.text.trim(),
        'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
        'VACATION_UPDATED_BY': (userData["job_role"] ?? "").toUpperCase(),
      });
      session.trackUpdate('CUSTOMERS', 'doc');

      // Ticket data built directly from in-memory customer model (0 extra reads)
      final vacationData = {
        'CUSTOMER_ID': customer.customerId,
        'BUILDING_NAME': customer.buildingName,
        'BUILDING_NUMBER': customer.buildingNumber,

        'CUSTOMER_CATEGORY': customer.classification,
        'DELIVERY_DAY': customer.serviceDay,
        'FLOOR': customer.floor,
        'CUSTOMER_NAME': customer.customerName,
        'CUSTOMER_PHONE': customer.customerPhone,
        'CUSTOMER_PHONE_NUMBERS': customer.customerPhoneNumbers,
        'REGION': customer.region,
        'REGION_ID': customer.regionId,
        'ROUTE_NUMBER': customer.route,
        'ROUTE': customer.route,

        'ROOM_NUMBER': customer.roomNumber,
        "ADDED_BY_ID": userData["userId"] ?? "",
        "ADDED_BY_NAME": userData["userName"] ?? "",
        "ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
        "ADDED_BY_DESIGNATION": (userData["job_role"] ?? "").toUpperCase(),
        'SEARCHABLE_FIELD': [
          customer.customerName.toLowerCase(),
          customer.customerPhone,
          customer.customerId.toLowerCase()
        ],

        'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': userData["userId"] ?? "",
        'ROLE': userData["job_role"] ?? "",
        'COMPLAINT_BRIEF': vacationRemarkController.text,
        // 'CUSTOMER_MESSAGE': customerMessage ?? '',
        'ADDED_BY_DATE_MILLIS': FieldValue.serverTimestamp(),
        'CREATED_AT': FieldValue.serverTimestamp(),
        'CALL_TYPE': "MARK VACATION",
        'VACATION_STATUS': 'ON_VACATION',
        'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
        'VACATION_TO': Timestamp.fromDate(vacationToDate!),
        'REMARKS': vacationRemarkController.text.trim(),
        'CUSTOMER_MESSAGE': vacationRemarkController.text,

        'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
      };
      String key = DateTime.now().millisecondsSinceEpoch.toString();
      await db
          .collection("CUSTOMER_LOGS")
          .doc(key)
          .set(vacationData, SetOptions(merge: true));
      session.trackWrite('CUSTOMER_LOGS', 'doc');
      clearVacationData();
      debugPrint('Vacation marked successfully');
      return true;
    } catch (e) {
      debugPrint('Error marking vacation: $e');
      return false;
    } finally {
      session.end();
    }
  }

  List<AdvanceSearchModel> routeBuildingList = [];
  List<AdvanceLocationModel> routeLocationList = [];
  List<AdvanceSearchModel> routeBuildingNumberList = [];
  List<AdvanceSearchFloorModel> routeFloorNumbersList = [];
  List<AdvanceSearchRoomModel> routeRoomNumbersList = [];
  TextEditingController buildingSearchCt = TextEditingController();
  TextEditingController locationSearchCt = TextEditingController();
  TextEditingController buildingNumberSearchCt = TextEditingController();
  TextEditingController floorSearchCt = TextEditingController();
  TextEditingController roomSearchCt = TextEditingController();
  List<AdvanceSearchModel> filterRouteBuildingNumberList = [];
  List<AdvanceSearchFloorModel> filterRouteFloorNumbersList = [];
  List<AdvanceSearchRoomModel> filterRouteRoomNumbersList = [];
  void filterBuildingNumbers(
    String buildingId,
  ) {
    print("wwwwwwwwwwwwwww $buildingId");

    buildingNumberSearchCt.clear();
    filterRouteBuildingNumberList = routeBuildingNumberList
        .where((e) => e.buildingId == buildingId)
        .toList();
    print(
        "ddddddbbbbbbbbbbbbbbbbbeeeee ${filterRouteBuildingNumberList.length}");

    notifyListeners();
  }

  void filterBuildingFloors(String buildingId) {
    advancedSearchList.clear();
    floorSearchCt.clear();
    roomSearchCt.clear();
    filterRouteRoomNumbersList.clear();
    print("hdhbsbcysby : $buildingId");
    filterRouteFloorNumbersList =
        routeFloorNumbersList.where((e) => e.buildingId == buildingId).toList();
    print("Filtered Floors Count: ${filterRouteFloorNumbersList.length}");
    notifyListeners();
  }

  void filterBuildingRooms(String buildingId, String floor) {
    print("jnhdnhbsuhbue $buildingId");
    print("jnhdnhbsuhbue floor $floor");
    roomSearchCt.clear();
    filterRouteRoomNumbersList = routeRoomNumbersList
        .where((e) => e.buildingId == buildingId && e.floor == floor)
        .toList();
    print(
        "filterRouteRoomNumbersList floor ${filterRouteRoomNumbersList.length}");

    notifyListeners();
  }

  clearSearchControllers(TextEditingController controller, String fromWhere) {
    controller.clear();
    switch (fromWhere) {
      case "location":
        buildingSearchCt.clear();
        buildingNumberSearchCt.clear();
        floorSearchCt.clear();
        roomSearchCt.clear();
        filterRouteFloorNumbersList.clear();
        filterRouteRoomNumbersList.clear();
        break;
      case "building":
        floorSearchCt.clear();
        roomSearchCt.clear();
        filterRouteFloorNumbersList.clear();
        filterRouteRoomNumbersList.clear();
        break;
      case "buildingNumber":
        floorSearchCt.clear();
        roomSearchCt.clear();
        filterRouteFloorNumbersList.clear();
        filterRouteRoomNumbersList.clear();
        break;
      case "floor":
        roomSearchCt.clear();
        floorSearchCt.clear();
      case "room":
        roomSearchCt.clear();
        break;
      default:
        break;
    }
    notifyListeners();
  }

  void clearAdvanceSearchControllers() {
    print("Clearing controllers...");
    try {
      locationSearchCt.clear();
      buildingSearchCt.clear();
      buildingNumberSearchCt.clear();
      searchPhoneOrderCt.clear();
      floorSearchCt.clear();
      roomSearchCt.clear();
      advancedSearchList.clear();
      filterAdvancedSearchList.clear();
      filterRouteFloorNumbersList.clear();
      filterRouteBuildingNumberList.clear();
      filterRouteRoomNumbersList.clear();
      serviceDayCt.clear();
      selectedServiceDayForReport = "";
      notifyListeners();
    } catch (e) {
      print("Error: $e");
    }
  }

  String? _lastRouteWiseCacheKey;
  List<AdvanceSearchModel> _cachedRouteBuildingList = [];
  List<AdvanceSearchModel> _cachedRouteBuildingNumberList = [];

  Future<void> fetchBuildingsRouteWise(String regionId, String routeNumber,
      {bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBuildingsRouteWise',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> routeNumbers = prefs.getStringList('routeString') ?? [];
      if (routeNumbers.isEmpty && routeNumber.isNotEmpty) {
        routeNumbers = [routeNumber];
      }

      if (routeNumbers.isEmpty) {
        debugPrint("No routes found for fetchBuildingsRouteWise");
        return;
      }

      final String currentCacheKey = "$regionId:${routeNumbers.join(',')}";

      // Reuse in-memory cache if params haven't changed and forceRefresh is false
      if (!forceRefresh &&
          _lastRouteWiseCacheKey == currentCacheKey &&
          _cachedRouteBuildingList.isNotEmpty) {
        routeBuildingList = List.from(_cachedRouteBuildingList);
        routeBuildingNumberList = List.from(_cachedRouteBuildingNumberList);
        filterRouteBuildingNumberList = List.from(routeBuildingNumberList);
        notifyListeners();
        return;
      }

      routeBuildingList.clear();
      routeBuildingNumberList.clear();

      final querySnapshot = await db
          .collection("BUILDINGS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", whereIn: routeNumbers)
          .get();
      session.trackRead('BUILDINGS', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        // Using a Map to track unique buildings by building name
        Map<String, AdvanceSearchModel> uniqueBuildingsMap = {};

        for (var doc in querySnapshot.docs) {
          final map = doc.data();
          String buildingName = map["BUILDING_NAME"] ?? '';
          String uniqueKey = buildingName;

          final model = AdvanceSearchModel(
            map["REGION"] ?? '',
            map["REGION_ID"] ?? '',
            map["ROUTE_NUMBER"] ?? '',
            buildingName,
            map["BUILDING_NUMBER"] ?? '',
            map["BUILDING_ID"] ?? '',
            map["FLOOR"] ?? '',
            map["ROOM_NUMBER"] ?? '',
          );

          if (!uniqueBuildingsMap.containsKey(uniqueKey)) {
            uniqueBuildingsMap[uniqueKey] = model;
          }
          routeBuildingNumberList.add(model);
        }

        // Convert the map values to a list
        routeBuildingList = uniqueBuildingsMap.values.toList();

        // Optional: Sort the list alphabetically by building name for better UI
        routeBuildingList
            .sort((a, b) => a.buildingName.compareTo(b.buildingName));
        routeBuildingNumberList
            .sort((a, b) => a.buildingNumber.compareTo(b.buildingNumber));
        filterRouteBuildingNumberList = List.from(routeBuildingNumberList);

        // Update in-memory cache
        _lastRouteWiseCacheKey = currentCacheKey;
        _cachedRouteBuildingList = List.from(routeBuildingList);
        _cachedRouteBuildingNumberList = List.from(routeBuildingNumberList);

        debugPrint("Total Unique Buildings: ${routeBuildingList.length}");
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching buildings: $e");
    } finally {
      session.end();
    }
  }

  String? _lastLocationCacheKey;
  List<AdvanceLocationModel> _cachedRouteLocationList = [];

  Future<void> fetchLocationRouteWise(String regionId, String routeNumber,
      {bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchLocationRouteWise',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> routeNumbers = prefs.getStringList('routeString') ?? [];
      if (routeNumbers.isEmpty && routeNumber.isNotEmpty) {
        routeNumbers = [routeNumber];
      }

      if (routeNumbers.isEmpty) {
        debugPrint("No routes found for fetchLocationRouteWise");
        return;
      }

      final String currentCacheKey = "$regionId:${routeNumbers.join(',')}";

      if (!forceRefresh &&
          _lastLocationCacheKey == currentCacheKey &&
          _cachedRouteLocationList.isNotEmpty) {
        routeLocationList = List.from(_cachedRouteLocationList);
        notifyListeners();
        return;
      }

      routeLocationList.clear();

      final querySnapshot = await db
          .collection("LOCATIONS")
          .where("LOCATION_REGION_ID", isEqualTo: regionId)
          .where("LOCATION_ROUTE", whereIn: routeNumbers)
          .get();
      session.trackRead('LOCATIONS', 'query', querySnapshot.size);

      if (querySnapshot.docs.isNotEmpty) {
        // Using a Map to track unique locations by name
        Map<String, AdvanceLocationModel> uniqueBuildingsMap = {};

        for (var doc in querySnapshot.docs) {
          final map = doc.data();
          String locationName = map["LOCATION_NAME"] ?? '';
          String uniqueKey = locationName;

          // Only add if this unique key hasn't been seen before
          if (!uniqueBuildingsMap.containsKey(uniqueKey)) {
            uniqueBuildingsMap[uniqueKey] = AdvanceLocationModel(
              map["LOCATION_REGION"] ?? '',
              map["LOCATION_REGION_ID"] ?? '',
              map["LOCATION_ROUTE"] ?? '',
              locationName,
            );
          }
        }

        // Convert the map values to a list
        routeLocationList = uniqueBuildingsMap.values.toList();

        // Optional: Sort the list alphabetically by location name for better UI
        routeLocationList.sort((a, b) => a.location.compareTo(b.location));

        _lastLocationCacheKey = currentCacheKey;
        _cachedRouteLocationList = List.from(routeLocationList);

        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching locations: $e");
    } finally {
      session.end();
    }
  }

  String? _lastFloorsCacheKey;
  List<AdvanceSearchFloorModel> _cachedRouteFloorNumbersList = [];

  Future<void> fetchBuildingsFloorsWise(
    String regionId,
    String routeNumber, {
    bool forceRefresh = false,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBuildingsFloorsWise',
    );
    try {
      final String currentCacheKey = "$regionId:$routeNumber";

      if (!forceRefresh &&
          _lastFloorsCacheKey == currentCacheKey &&
          _cachedRouteFloorNumbersList.isNotEmpty) {
        routeFloorNumbersList = List.from(_cachedRouteFloorNumbersList);
        filterRouteFloorNumbersList = List.from(routeFloorNumbersList);
        notifyListeners();
        return;
      }

      filterRouteFloorNumbersList.clear();
      routeFloorNumbersList.clear();

      final querySnapshot = await db
          .collection("FLOOR_NUMBERS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();
      session.trackRead('FLOOR_NUMBERS', 'query', querySnapshot.size);

      if (querySnapshot.docs.isNotEmpty) {
        filterRouteFloorNumbersList.clear();
        routeFloorNumbersList.clear();
        for (var doc in querySnapshot.docs) {
          final map = doc.data();
          routeFloorNumbersList.add(AdvanceSearchFloorModel(
            map["REGION"] ?? '',
            map["REGION_ID"] ?? '',
            map["ROUTE_NUMBER"] ?? '',
            map["BUILDING_NAME"] ?? '',
            map["BUILDING_NUMBER"] ?? '',
            map["BUILDING_ID"] ?? '',
            map["FLOOR"] ?? '',
            map["ROOM_NUMBER"] ?? '',
          ));
        }

        _lastFloorsCacheKey = currentCacheKey;
        _cachedRouteFloorNumbersList = List.from(routeFloorNumbersList);

        debugPrint("Total Unique Floors: ${routeFloorNumbersList.length}");
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching floors: $e");
    } finally {
      session.end();
    }
  }

  String? _lastRoomsCacheKey;
  List<AdvanceSearchRoomModel> _cachedRouteRoomNumbersList = [];

  Future<void> fetchBuildingsRoomsWise(
    String regionId,
    String routeNumber, {
    bool forceRefresh = false,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBuildingsRoomsWise',
    );
    try {
      final String currentCacheKey = "$regionId:$routeNumber";

      if (!forceRefresh &&
          _lastRoomsCacheKey == currentCacheKey &&
          _cachedRouteRoomNumbersList.isNotEmpty) {
        routeRoomNumbersList = List.from(_cachedRouteRoomNumbersList);
        notifyListeners();
        return;
      }

      routeRoomNumbersList.clear();

      final querySnapshot = await db
          .collection("ROOM_NUMBERS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .get();
      session.trackRead('ROOM_NUMBERS', 'query', querySnapshot.size);

      if (querySnapshot.docs.isNotEmpty) {
        routeRoomNumbersList.clear();
        routeRoomNumbersList = querySnapshot.docs.map((element) {
          final map = element.data();
          return AdvanceSearchRoomModel(
            map["REGION"] ?? '',
            map["REGION_ID"] ?? '',
            map["ROUTE_NUMBER"] ?? '',
            map["BUILDING_NAME"] ?? '',
            map["BUILDING_NUMBER"] ?? '',
            map["BUILDING_ID"] ?? '',
            map["FLOOR"] ?? '',
            map["ROOM_NUMBER"] ?? '',
          );
        }).toList();

        _lastRoomsCacheKey = currentCacheKey;
        _cachedRouteRoomNumbersList = List.from(routeRoomNumbersList);

        debugPrint("Total Rooms: ${routeRoomNumbersList.length}");
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching rooms: $e");
    } finally {
      session.end();
    }
  }

  String serviceAgreementType(CustomerDetailsModel? customerData) {
    List<String> types = [];
    if (extraFiveGallonDepositQty != 0 ||
        extraFiveGallonFacilityQty != 0 ||
        getSelectedExtraAgreementItems()
            .any((e) => e.isSelected && e.salesCount != 0) ||
        couponsDataList
            .any((c) => c.isSelected && c.couponProducts.isNotEmpty)) {
      types.add("Extra");
    }

    if (fiveGallonReturnDeposit != 0 ||
        fiveGallonReturnFacility != 0 ||
        getSelectedReturnAgreementItems().any((e) => e.salesCount != 0)) {
      types.add("Return");
    }

    if (fiveGallonLostDeposit != 0 ||
        fiveGallonLostFacility != 0 ||
        getSelectedLostAgreementItems().any((e) => e.salesCount != 0)) {
      types.add("Lost");
    }

    if (isCancelAgreement == "YES") {
      types.add("Cancel");
    }

    if (customerData != null && (customerData.extraRequestedCount ?? 0) > 0) {
      types.add("Foc Extra");
    }

    if (customerData != null &&
        (customerData.extraRequestedMFOCCount ?? 0) > 0) {
      types.add("M-Foc Extra");
    }

    return types.isNotEmpty ? types.join(", ") : "None";
  }

  List<InformationModelForSalesman> informationListForSaleMan = [];
  Future<void> fetchInformationForSalesman() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchInformationForSalesman',
    );
    informationListForSaleMan.clear();
    try {
      var value = await db.collection("INFORMATIONS").get();
      session.trackRead('INFORMATIONS', 'query', value.size);

      if (value.docs.isNotEmpty) {
        informationListForSaleMan.clear();
        for (var element in value.docs) {
          Map<String, dynamic> map = element.data();
          DateTime addedDate = DateTime.now();
          if (map['ADDED_BY_DATE'] is Timestamp) {
            addedDate = (map['ADDED_BY_DATE'] as Timestamp).toDate();
          }

          informationListForSaleMan.add(InformationModelForSalesman(
            map["TITLE"] ?? "",
            map["DESCRIPTION"] ?? "",
            map["PHOTO"] ?? "",
            map["INFORMATION_FOR"] ?? "",
            addedDate,
          ));
        }

        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching information: $e");
    } finally {
      session.end();
    }
  }

  /// salesman stock functions

  List<ProductStockModel> productStockListForRoute = [];
  Future<void> checkStockAvailable(String routeId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'checkStockAvailable',
    );
    productStockListForRoute.clear();
    print("entered to checkStockAvailable    .. ");
    try {
      final subCollectionQuery = await db
          .collection("STOCKS")
          .doc(routeId)
          .collection("PRODUCTS")
          .get();
      session.trackRead('STOCKS', 'query', subCollectionQuery.size);
      if (subCollectionQuery.docs.isNotEmpty) {
        for (var doc in subCollectionQuery.docs) {
          final productMap = doc.data();

          productStockListForRoute.add(ProductStockModel(
            productMap["PRODUCT_ID"] ?? "",
            productMap["NAME"] ?? "",
            productMap["PRODUCT_CATEGORY_ID"] ?? "",
            productMap["PRODUCT_CATEGORY_NAME"] ?? "",
            (productMap["STOCK"] ?? 0) as int,
          ));
        }
        print(
            "entered to checkStockAvailable    .. ${productStockListForRoute.length}");
        notifyListeners();
      } else {
        productStockListForRoute.clear();
        print("No products found for route.");
      }
    } catch (e) {
      print("Error checking stock availability: $e");
    } finally {
      session.end();
    }
  }

  loopRouteId() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loopRouteId',
    );
    final query = await db
        .collection("CUSTOMERS")
        .where("ROUTE_NUMBER", isEqualTo: "8181")
        .get();
    session.trackRead('CUSTOMERS', 'query', query.size);
    if (query.docs.isNotEmpty) {
      for (var element in query.docs) {
        final map = element.data();
        print("Route ID: ${map['ROUTE_ID']}");
        await db
            .collection("CUSTOMERS")
            .doc(element.id)
            .update({"ROUTE_ID": 'Route1750674302724'});
        session.trackUpdate('CUSTOMERS', 'doc');
      }
    }
    session.end();
  }

  Future<bool> checkStockAndShowAlert(BuildContext context) async {
    // petBottlesWithTissueList.add(
    //   ProductModel(
    //     '1747818474929',
    //     '',
    //     'Filled Five Gallon Bottle',
    //     20.0,
    //     dsrSaleCount,
    //     true,
    //     '',
    //     '',
    //     0,
    //     0,
    //     '',
    //   ),
    // );
    List<String> insufficientMessages = [];
    print("Product stock list length: ${productStockListForRoute.length}");

    // Get products with sales count > 0, removing duplicates properly
    List<ProductModel> productsToCheck =
        petBottlesWithTissueList.where((e) => e.salesCount > 0).toList();

    // Remove duplicates by productId if needed
    Map<String, ProductModel> uniqueProducts = {};
    for (var product in productsToCheck) {
      uniqueProducts[product.productId] = product;
    }

    for (var product in uniqueProducts.values) {
      final stock = productStockListForRoute.firstWhere(
        (s) => s.productId == product.productId,
        orElse: () => ProductStockModel("", "", "", "", 0),
      );

      int remainingStock = stock.stockCount - product.salesCount;
      print(
          "Product: ${product.productName}, Remaining stock: $remainingStock");

      if (remainingStock < 0) {
        insufficientMessages.add(
          "${product.productName} - Available: ${stock.stockCount}, Required: ${product.salesCount}",
        );
      }
    }

    print("Insufficient messages count: ${insufficientMessages.length}");

    if (insufficientMessages.isNotEmpty) {
      return false;
    }

    return true;
  }

  Future<void> decrementInStocksOld(String routeId, String regionId,
      String routeNumber, String billId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'decrementInStocksOld',
    );
    if (kDebugMode) {
      print("Route ID: $routeId");
      print("regionId: $regionId");
    }
    final now = DateTime.now();
    final startOfToday = DateTime(now.year, now.month, now.day);
    final startOfTomorrow = startOfToday.add(const Duration(days: 1));

    try {
      final stockDoc = await db.collection("STOCKS").doc(routeId).get();
      session.trackRead('STOCKS', 'query', 1);

      if (!stockDoc.exists) {
        print("Stock document not found for route: $routeId");
        return;
      }

      final stockData = stockDoc.data()!;
      String filledFiveGallonId =
          stockData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? "";
      String emptyFiveGallonId = stockData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? "";

      if (filledFiveGallonId.isEmpty || emptyFiveGallonId.isEmpty) {
        print("Filled ID: $filledFiveGallonId, Empty ID: $emptyFiveGallonId");
        return;
      }

      final transferQuery = await db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
          .where('ADDED_DATE', isLessThan: Timestamp.fromDate(startOfTomorrow))
          .get();
      session.trackRead('STOCKS', 'query', transferQuery.size);

      /// Store all LOADED product stocks Map...............
      Map<String, int> productStockMap = {};
      int totalFilledGallonStock = 0;
      int totalEmptyGallonStock = 0;

      for (var doc in transferQuery.docs) {
        final data = doc.data();

        totalFilledGallonStock +=
            (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        totalEmptyGallonStock +=
            (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        print("filled..................$totalEmptyGallonStock");
        print("empty..................$totalEmptyGallonStock");
        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (otherProducts != null) {
          for (var productData in otherProducts) {
            final productMap = productData as Map<String, dynamic>;
            String productId = productMap['productId'];
            int quantity = productMap['quantity'] ?? 0;

            productStockMap[productId] =
                (productStockMap[productId] ?? 0) + quantity;
          }
        }
      }

      final unloadedTransferQuery = await db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
          .where('ADDED_DATE', isLessThan: Timestamp.fromDate(startOfTomorrow))
          .get();
      session.trackRead('STOCKS', 'query', unloadedTransferQuery.size);

      /// Store all UNLOADED product stocks Map...............
      Map<String, int> unloadedProductStockMap = {};
      int totalUnloadedFilledGallonStock = 0;
      int totalUnloadedEmptyGallonStock = 0;

      for (var doc in unloadedTransferQuery.docs) {
        final data = doc.data();

        totalUnloadedFilledGallonStock +=
            (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        totalUnloadedEmptyGallonStock +=
            (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        print(
            "unloaded filled..................$totalUnloadedFilledGallonStock");
        print("unloaded empty..................$totalUnloadedEmptyGallonStock");

        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (otherProducts != null) {
          for (var productData in otherProducts) {
            final productMap = productData as Map<String, dynamic>;
            String productId = productMap['productId'];
            int quantity = productMap['quantity'] ?? 0;

            unloadedProductStockMap[productId] =
                (unloadedProductStockMap[productId] ?? 0) + quantity;
          }
        }
      }

      int actualFilledGallonStock =
          totalFilledGallonStock - totalUnloadedFilledGallonStock;
      int actualEmptyGallonStock =
          totalEmptyGallonStock - totalUnloadedEmptyGallonStock;

      print("LOADED Filled Gallon Stock: $totalFilledGallonStock");
      print("UNLOADED Filled Gallon Stock: $totalUnloadedFilledGallonStock");
      print("ACTUAL Filled Gallon Stock: $actualFilledGallonStock");

      print("LOADED Empty Gallon Stock: $totalEmptyGallonStock");
      print("UNLOADED Empty Gallon Stock: $totalUnloadedEmptyGallonStock");
      print("ACTUAL Empty Gallon Stock: $actualEmptyGallonStock");

      try {
        print("Processing filled gallon bottle sales...");
        print("Using filled gallon ID: $filledFiveGallonId");

        var filledBottleQuery = await db
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
            .where('ADDED_BY_DATE',
                isLessThan: Timestamp.fromDate(startOfTomorrow))
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get();
        session.trackRead('BILLS', 'query', 1);

        int filledSoldCount =
            filledBottleQuery.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
        int updatedFilledStock = actualFilledGallonStock - filledSoldCount;

        await db
            .collection("STOCKS")
            .doc(routeId)
            .collection("PRODUCTS")
            .doc(filledFiveGallonId)
            .set({"STOCK": updatedFilledStock}, SetOptions(merge: true));
        session.trackWrite('STOCKS', 'doc');

        await db.collection("STOCKS").doc(routeId).set(
            {"FILLED_FIVE_GALLON_BOTTLE_STOCK": updatedFilledStock},
            SetOptions(merge: true));
        session.trackWrite('STOCKS', 'doc');
      } catch (e) {
        print("Error updating filled bottle stock: $e");
      }

      print("Processing dsrReturnCount $dsrReturnCount");

      try {
        print("Processing returned bottles...");
        print("Using empty gallon ID: $emptyFiveGallonId");

        var returnQuery = await db
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
            .where('ADDED_BY_DATE',
                isLessThan: Timestamp.fromDate(startOfTomorrow))
            .aggregate(sum('RETURN_BOTTLES'))
            .get();
        session.trackRead('BILLS', 'query', 1);

        int returnBottleCount =
            returnQuery.getSum('RETURN_BOTTLES')?.toInt() ?? 0;

        print("Returned bottles today: $returnBottleCount");

        await db
            .collection("STOCKS")
            .doc(routeId)
            .collection("PRODUCTS")
            .doc(emptyFiveGallonId)
            .set({"STOCK": actualEmptyGallonStock + returnBottleCount},
                SetOptions(merge: true));
        session.trackWrite('STOCKS', 'doc');

        await db.collection("STOCKS").doc(routeId).set({
          "EMPTY_FIVE_GALLON_BOTTLE_STOCK":
              actualEmptyGallonStock + returnBottleCount
        }, SetOptions(merge: true));
        session.trackWrite('STOCKS', 'doc');

        notifyListeners();
      } catch (e) {
        print("Error updating return bottle stock: $e");
      }

      Map<String, String> allBillProducts = {};

      final billsSnapshot = await db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
          .where('ADDED_BY_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
          .where('ADDED_BY_DATE',
              isLessThan: Timestamp.fromDate(startOfTomorrow))
          .get();
      session.trackRead('STOCKS', 'query', 1);

      for (var doc in billsSnapshot.docs) {
        final productsMap = doc.data()['PRODUCTS'] as Map<String, dynamic>?;
        final couponsMap = doc.data()['COUPON_DATA'] as Map<String, dynamic>?;
        if (productsMap != null) {
          for (var entry in productsMap.entries) {
            final productData = entry.value as Map<String, dynamic>;
            String productId = productData['PRODUCT_ID'] ?? '';
            // final productName = productData['PRODUCT_NAME'] ?? '';
            final agreementType = productData['AGREEMENT_TYPE'] ?? '';
            if (productId.isNotEmpty && agreementType.isNotEmpty) {
              allBillProducts[productId] = agreementType;
            }
          }
        }
        if (couponsMap != null) {
          for (var entry in couponsMap.entries) {
            final couponData = entry.value as Map<String, dynamic>;
            String couponId = couponData['COUPON_ID'] ?? '';

            if (couponId == salesExecutiveProvider.couponPlusCooler) {
              print("bjcubcuuceb entered tooooooo ");
              allBillProducts[salesExecutiveProvider.freshCoolerProductId] =
                  "NIL";
            }
          }
        }
      }

      for (String productId in allBillProducts.keys) {
        int totalLoadedQuantity = productStockMap[productId] ?? 0;
        int totalUnloadedQuantity = unloadedProductStockMap[productId] ?? 0;
        int actualTransferQuantity =
            totalLoadedQuantity - totalUnloadedQuantity;

        int totalSoldQuantity = 0;
        int couponPlusCoolerQuantity = 0;

        for (var doc in billsSnapshot.docs) {
          final productsMap = doc.data()['PRODUCTS'] as Map<String, dynamic>?;
          final couponsMap = doc.data()['COUPON_DATA'] as Map<String, dynamic>?;

          if (productsMap != null) {
            for (var entry in productsMap.entries) {
              final productData = entry.value as Map<String, dynamic>;
              final currentProductId = productData['PRODUCT_ID'];
              final quantity = productData['QUANTITY'];
              final agreementType = productData['AGREEMENT_TYPE'];
              final safeQuantity = (quantity is int)
                  ? quantity
                  : (quantity as num?)?.toInt() ?? 0;

              if (currentProductId == productId) {
                if (agreementType == "RETURN" || agreementType == "CANCEL") {
                  totalSoldQuantity -= safeQuantity;
                } else if (agreementType == "EXTRA" ||
                    agreementType == "NIL" ||
                    agreementType == "NEW") {
                  totalSoldQuantity += safeQuantity;
                }
              }
            }
          }
          if (couponsMap != null) {
            for (var entry in couponsMap.entries) {
              final couponData = entry.value as Map<String, dynamic>;
              final currentCouponId = couponData['COUPON_ID'];
              final quantity = couponData['QUANTITY'];
              final safeQuantity = (quantity is int)
                  ? quantity
                  : (quantity as num?)?.toInt() ?? 0;

              if (currentCouponId == salesExecutiveProvider.couponPlusCooler) {
                couponPlusCoolerQuantity += safeQuantity;
              }
            }
          }
        }

        if (productId == salesExecutiveProvider.freshCoolerProductId) {
          totalSoldQuantity += couponPlusCoolerQuantity;
        }
        int remainingStock = actualTransferQuantity - totalSoldQuantity;
        // if (allBillProducts.values.any((type) => type == "RETURN" || type == "CANCEL")) {
        //   remainingStock = actualTransferQuantity + totalSoldQuantity;
        // }

        await db
            .collection("STOCKS")
            .doc(routeId)
            .collection("PRODUCTS")
            .doc(productId)
            .set({"STOCK": remainingStock}, SetOptions(merge: true));
        session.trackWrite('STOCKS', 'doc');
      }

      /// new function for update stock to another collection :- yasar
      lastBillStockUpdateForDsr(routeId, billId);
    } catch (e) {
      print("Error while decrementing stock: $e");
    } finally {
      session.end();
    }
  }

//   Future<void> decrementInStocks(
//     String routeId,
//     String regionId,
//     String routeNumber,
//     String billId,
//     String userId,
//     CustomerDetailsModel? customerData,
//   )
//   async {
//     if (kDebugMode) {
//       print(userId);
//       print("Route IDstockdecrement: $routeId, Region ID: $regionId");
//       print("Routenumberrrrrrrrrrrr: $routeNumber, Region ID: $regionId");
//     }
//     final now = DateTime.now();
//     final startOfToday = DateTime(now.year, now.month, now.day);
//     final startOfTomorrow = startOfToday.add(const Duration(days: 1));
//
//     try {
//       // Execute all queries in parallel for maximum speed
//       final futures = await Future.wait([
//         // Query 1: Stock document
//         db.collection("STOCKS").doc(routeId).get(),
//
//         // Query 2: Loaded transfers
//         db
//             .collection('STOCK_TRANSFER')
//             .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('TRANSFER_STATUS', isEqualTo: 'Approved')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .get(),
//
//         // Query 3: Unloaded transfers
//         db
//             .collection('STOCK_TRANSFER')
//             .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('TRANSFER_STATUS', isEqualTo: 'Approved')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .get(),
//
//         db
//             .collection('STOCK_TRANSFER')
//             .where('ROUTE_ID', arrayContains: routeId)
//             .where('TRANSFER_STATUS', isEqualTo: 'Approved')
//             .where('ADDED_BY_TYPE', isEqualTo: "Driver")
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .get(),
//
//         // Query 4: Bills for today
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_BY_DESIGNATION',
//                 whereIn: ['SALESMAN', 'DRIVER', 'SERVICE TECHNICIAN'])
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .get(),
//
//         // Query 5: Aggregate filled bottle sales
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
//             .get(),
//
//         // Query 6: Aggregate return bottles
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('RETURN_BOTTLES'))
//             .get(),
//
//         db
//             .collection('MARK_DAMAGE')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ADDED_BY_TYPE', isEqualTo: "Driver")
//             .where('ROUTE_NUMBER', arrayContains: routeNumber)
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
//             .get(),
//
//         db
//             .collection('MARK_DAMAGE')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ADDED_BY_TYPE', isEqualTo: "Driver")
//             .where('ROUTE_NUMBER', arrayContains: routeNumber)
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
//             .get(),
//
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('FOC_BOTTLES'))
//             .get(),
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('M_FOC_BOTTLES'))
//             .get(),
//         db
//             .collection('STOCK_TRANSFER')
//             .where('TRANSFER_TO_STAFF_ID', isEqualTo: userId)
//             .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
//             .where('TRANSFER_STATUS', isEqualTo: 'Approved')
//             .where('TYPE', isEqualTo: 'LOADING')
//             .get(),
//
//         db
//             .collection('BILLS')
//             .where('ADDED_BY_ID', isEqualTo: userId)
//             .where('COUPON_BOOK', isEqualTo: 'YES')
//             .get(),
//         db
//             .collection('BILLS')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('TRANSFER_TYPE', isEqualTo: 'SERVICE_RETURN')
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .get(),
//
//         // Query: Aggregate total extra FOC count for today (to offset RETURN_BOTTLES)
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('IS_EXTRA_APPROVED_FOC_BILL', isEqualTo: 'YES')
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('EXTRA_APPROVED_FOC_COUNT'))
//             .get(),
//         db
//             .collection('STOCK_TRANSFER')
//             .where('TRANSFER_TO_STAFF_ID', isEqualTo: userId)
//             .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
//             .where('TRANSFER_STATUS', isEqualTo: 'Approved')
//             .where('TYPE', isEqualTo: 'UNLOADING')
//             .get(),
//
//       ]);
//
//       final stockDoc = futures[0] as DocumentSnapshot;
//       final transferQuery = futures[1] as QuerySnapshot;
//       final unloadedTransferQuery = futures[2] as QuerySnapshot;
//       final sentTransferQuery = futures[3] as QuerySnapshot;
//       final billsSnapshot = futures[4] as QuerySnapshot;
//       final filledBottleQuery = futures[5] as AggregateQuerySnapshot;
//       final returnQuery = futures[6] as AggregateQuerySnapshot;
//       final damageFilledQuery = futures[7] as AggregateQuerySnapshot;
//       final damageEmptyQuery = futures[8] as AggregateQuerySnapshot;
//       final focBottleQuery = futures[9] as AggregateQuerySnapshot;
//       final mfocBottleQuery = futures[10] as AggregateQuerySnapshot;
//       final couponTransferDocs = futures[11] as QuerySnapshot;
//       final couponBillDocs = futures[12] as QuerySnapshot;
//       final serviceReturnQuery = futures[13] as QuerySnapshot;
//       final AggregateQuerySnapshot totalFocDeductionQuery = futures[14] as AggregateQuerySnapshot;
//       final couponUnloadingDocs = futures[15] as QuerySnapshot;
//       // final AggregateQuerySnapshot totalMFocDeductionQuery = futures[15] as AggregateQuerySnapshot;
//
//       print("==================DEBUG COUPON QUERIES==================");
//
//       print("userId: $userId");
//       print("Coupon Transfer Docs Count: ${couponTransferDocs.docs.length}");
//       print("Coupon Bill Docs Count: ${couponBillDocs.docs.length}");
//       print("========================================================");
//       if (!stockDoc.exists) {
//         print("Stock document not found for route: $routeId");
//         return;
//       }
//
//       final stockData = stockDoc.data()! as Map<String, dynamic>;
//       final String filledFiveGallonId =
//           stockData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? "";
//       final String emptyFiveGallonId =
//           stockData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? "";
//
//       if (filledFiveGallonId.isEmpty || emptyFiveGallonId.isEmpty) {
//         print("Filled ID: $filledFiveGallonId, Empty ID: $emptyFiveGallonId");
//         return;
//       }
//
//       // Process loaded transfers - optimized single loop
//       Map<String, int> productStockMap = {};
//       int totalFilledGallonStock = 0;
//       int totalEmptyGallonStock = 0;
//
//       for (var doc in transferQuery.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//
//         totalFilledGallonStock +=
//             (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//         totalEmptyGallonStock +=
//             (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//
//         final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
//         if (otherProducts != null) {
//           for (var productData in otherProducts) {
//             final productMap = productData as Map<String, dynamic>;
//             final String productId = productMap['productId'] ?? '';
//             final int quantity = productMap['quantity'] ?? 0;
//
//             if (productId.isNotEmpty) {
//               productStockMap[productId] =
//                   (productStockMap[productId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//
//       // Process unloaded transfers - optimized single loop
//       Map<String, int> unloadedProductStockMap = {};
//       int totalUnloadedFilledGallonStock = 0;
//       int totalUnloadedEmptyGallonStock = 0;
//
//       for (var doc in unloadedTransferQuery.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//
//         totalUnloadedFilledGallonStock +=
//             (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//         totalUnloadedEmptyGallonStock +=
//             (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//
//         final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
//         if (otherProducts != null) {
//           for (var productData in otherProducts) {
//             final productMap = productData as Map<String, dynamic>;
//             final String productId = productMap['productId'] ?? '';
//             final int quantity = productMap['quantity'] ?? 0;
//
//             if (productId.isNotEmpty) {
//               unloadedProductStockMap[productId] =
//                   (unloadedProductStockMap[productId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//
//       Map<String, int> sentProductStockMap = {};
//       int totalSentFilledGallonStock = 0;
//       int totalSentEmptyGallonStock = 0;
//
//       for (var doc in sentTransferQuery.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//
//         totalSentFilledGallonStock +=
//             (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//         totalSentEmptyGallonStock +=
//             (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//
//         final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
//         if (otherProducts != null) {
//           for (var productData in otherProducts) {
//             final productMap = productData as Map<String, dynamic>;
//             final String productId = productMap['productId'] ?? '';
//             final int quantity = productMap['quantity'] ?? 0;
//
//             if (productId.isNotEmpty) {
//               sentProductStockMap[productId] =
//                   (sentProductStockMap[productId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//       // ← NEW: Process Coupon Transfers Approved ...........
//       Map<String, int> couponApprovedMap = {};
//       for (var doc in couponTransferDocs.docs) {
//         print("Processing coupon transfer document: ${doc.id}");
//         final data = doc.data() as Map<String, dynamic>;
//         List? coupons = data['COUPONS'] as List?;
//         if (coupons != null) {
//           for (var coupon in coupons) {
//             String couponId = coupon['couponId'] ?? '';
//             int quantity = coupon['quantity'] ?? 0;
//             if (couponId.isNotEmpty) {
//               couponApprovedMap[couponId] =
//                   (couponApprovedMap[couponId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
// // ← NEW: Process unloading.........
//       Map<String, int> couponUnloadingMap = {};
//       for (var doc in couponUnloadingDocs.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//         List? coupons = data['COUPONS'] as List?;
//         if (coupons != null) {
//           for (var coupon in coupons) {
//             String couponId = coupon['couponId'] ?? '';
//             int quantity = coupon['quantity'] ?? 0;
//             if (couponId.isNotEmpty) {
//               couponUnloadingMap[couponId] = (couponUnloadingMap[couponId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//       // ← NEW: Process Coupon Bills Sold.........
//       Map<String, int> couponSoldMap = {};
//       for (var doc in couponBillDocs.docs) {
//         print("Processing coupon bill document: ${doc.id}");
//         final data = doc.data() as Map<String, dynamic>;
//
//         final couponsMap = data['COUPON_DATA'] as Map<String, dynamic>?;
//         if (couponsMap != null) {
//           for (var entry in couponsMap.entries) {
//             final couponData = entry.value as Map<String, dynamic>;
//             String couponId = couponData['COUPON_ID'] ?? '';
//             int quantity = (couponData['QUANTITY'] is int)
//                 ? couponData['QUANTITY']
//                 : (couponData['QUANTITY'] as num?)?.toInt() ?? 0;
//
//             if (couponId.isNotEmpty && quantity > 0) {
//               couponSoldMap[couponId] =
//                   (couponSoldMap[couponId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//
//       final int actualFilledGallonStock = totalFilledGallonStock -
//           totalUnloadedFilledGallonStock -
//           totalSentFilledGallonStock;
//       final int actualEmptyGallonStock = totalEmptyGallonStock -
//           totalUnloadedEmptyGallonStock -
//           totalSentEmptyGallonStock;
//
//       if (kDebugMode) {
//         print("filled..................$totalFilledGallonStock");
//         print("empty..................$totalEmptyGallonStock");
//         print(
//             "unloaded filled..................$totalUnloadedFilledGallonStock");
//         print("unloaded empty..................$totalUnloadedEmptyGallonStock");
//         print(
//             "ACTUAL Filled: $actualFilledGallonStock, ACTUAL Empty: $actualEmptyGallonStock");
//       }
//
//       // Get aggregated sales data (already fetched in parallel)
//       final int filledSoldCount =
//           filledBottleQuery.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
//       final int returnBottleCount =
//           returnQuery.getSum('RETURN_BOTTLES')?.toInt() ?? 0;
//       final int focBottleCount =
//           focBottleQuery.getSum('FOC_BOTTLES')?.toInt() ?? 0;
//       final int mfocBottleCount =
//           mfocBottleQuery.getSum('M_FOC_BOTTLES')?.toInt() ?? 0;
//
//       final int filledDamage =
//           damageFilledQuery.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
//       final int emptyDamage =
//           damageEmptyQuery.getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
//
//       print(mfocBottleCount);
//
//       print("actualFilledGallonStock: $actualFilledGallonStock");
//       print("filledSoldCount: $filledSoldCount");
//       print("filledDamage: $filledDamage");
//       print("focBottleCount: $focBottleCount");
//       print("mfocBottleCount: $mfocBottleCount");
//
//       final int updatedFilledStock = actualFilledGallonStock -
//           (filledSoldCount + filledDamage + focBottleCount + mfocBottleCount);
//
//       print("updatedFilledStock: $updatedFilledStock");
//
//       print(
//           "mfocBottleCount - FOC $focBottleCount ${customerData?.extraRequestedCount!} KRKNF $updatedFilledStock");
//
//       // final int updatedEmptyStock =
//       //     actualEmptyGallonStock + (returnBottleCount - emptyDamage)  - (customerData?.extraRequestedCount??0);
//       final int totalFocDeduction =
//           totalFocDeductionQuery.getSum('EXTRA_APPROVED_FOC_COUNT')?.toInt() ?? 0;
//       //
//       // final int totalMFocDeduction =
//       //     totalMFocDeductionQuery.getSum('EXTRA_APPROVED_MFOC_COUNT')?.toInt() ?? 0;
//
//       print('MFOC  FOC ${(customerData?.extraRequestedMFOCCount??0)} $totalFocDeduction actualEmptyGallonStock $actualEmptyGallonStock returnBottleCount $returnBottleCount emptyDamage $emptyDamage mFOC $mfocBottleCount');
//
//       int mfocSelected = 0;
//       if((customerData?.extraRequestedMFOCCount??0)==0 && (int.tryParse(mFocSelectedCountCT.text.trim())??0)>0){
//        print(customerData?.extraRequestedMFOCCount);
//        print(mFocSelectedCountCT.text);
//        print("mFocSelectedCountCT.text");
//
//
//         mfocSelected = int.parse(mFocSelectedCountCT.text);
//       }
//       print('$mfocSelected KFMKERMFERF ');
//       final int updatedEmptyStock =
//           mfocSelected + actualEmptyGallonStock + (returnBottleCount - emptyDamage) - totalFocDeduction ;
// print(mfocSelected);
// print(actualEmptyGallonStock);
// print(returnBottleCount);
// print(emptyDamage);
// print(totalFocDeduction);
// print("totalFocDeduction");
//
//
//       print(
//           ' Empty Stockk $updatedEmptyStock $actualEmptyGallonStock kRFMKFMR $returnBottleCount FFF $emptyDamage');
//
//       Map<String, String> allBillProducts = {};
//       Map<String, int> productSalesMap = {};
//       int couponPlusCoolerQuantity = 0;
//
//       for (var doc in billsSnapshot.docs) {
//         print("Processingddddddddddd bill document: ${doc.id}");
//         final data = doc.data() as Map<String, dynamic>;
//
//         // Process regular products
//         final productsMap = data['PRODUCTS'] as Map<String, dynamic>?;
//         if (productsMap != null) {
//           for (var entry in productsMap.entries) {
//             final productData = entry.value as Map<String, dynamic>;
//             final String productId = productData['PRODUCT_ID'] ?? '';
//             final String returnProductId = productData['RETURN_PRODUCT_ID'] ?? '';
//             final String agreementType = productData['AGREEMENT_TYPE'] ?? '';
//             final int quantity = ((productData['QUANTITY'] is int)
//                 ? productData['QUANTITY']
//                 : (productData['QUANTITY'] as num?)?.toInt() ?? 0) +
//             ((productData['FOC'] is int)
//                 ? productData['FOC']
//                 : (productData['FOC'] as num?)?.toInt() ?? 0);
// print(quantity);
// print(productData['QUANTITY']);
// print("this are counts");
//             // if (productId.isNotEmpty && agreementType.isNotEmpty) {
//             //   allBillProducts[productId] = agreementType;
//
//             if (productId.isNotEmpty && agreementType.isNotEmpty) {
//               String targetProductId = productId;
//
//               if ((agreementType == "RETURN" ||
//                       agreementType == "CANCEL" ||
//                       agreementType == "WITH_TECHNICIAN") &&
//                   returnProductId.isNotEmpty) {
//                 targetProductId = returnProductId;
//               }
//               allBillProducts[targetProductId] = agreementType;
//
//               // Calculate sales in same loop
//               final int currentSales = productSalesMap[targetProductId] ?? 0;
//               switch (agreementType) {
//                 case "RETURN":
//                 case "CANCEL":
//                 case "WITH_TECHNICIAN":
//                   productSalesMap[targetProductId] = currentSales - quantity;
//                   if (agreementType == "WITH_TECHNICIAN") {
//                     productSalesMap[targetProductId] = currentSales + quantity;
//                   }
//                   break;
//                 case "EXTRA":
//                 case "FOC":
//
//                 case "NIL":
//                 case "NEW":
//                   productSalesMap[targetProductId] = currentSales + quantity;
//                   break;
//               }
//             }
//           }
//         }
//
//         final couponsMap = data['COUPON_DATA'] as Map<String, dynamic>?;
//         if (couponsMap != null) {
//           for (var entry in couponsMap.entries) {
//             final couponData = entry.value as Map<String, dynamic>;
//             final String couponId = couponData['COUPON_ID'] ?? '';
//             final String name = couponData['NAME'] ?? '';
//
//             final int quantity = (couponData['QUANTITY'] is int)
//                 ? couponData['QUANTITY']
//                 : (couponData['QUANTITY'] as num?)?.toInt() ?? 0;
//             if (name.contains('J Coupon- 28+Cooler') ||
//                 name.contains('U Coupon Cooler - 11')) {
//               allBillProducts[salesExecutiveProvider.freshCoolerProductId] =
//                   "NIL";
//               couponPlusCoolerQuantity += quantity;
//               print("bjcubcuuceb enteredddddd $couponPlusCoolerQuantity");
//             }
//           }
//         }
//       }
//
//       // Add coupon quantity for specific product
//       if (allBillProducts
//           .containsKey(salesExecutiveProvider.freshCoolerProductId)) {
//         productSalesMap[salesExecutiveProvider.freshCoolerProductId] =
//             (productSalesMap[salesExecutiveProvider.freshCoolerProductId] ??
//                     0) +
//                 couponPlusCoolerQuantity;
//       }
//
//       // Prepare all updates for batch write
//       final WriteBatch batch = db.batch();
//
//       // Update filled gallon bottle stock
//       print(routeId);
//       print(filledFiveGallonId);
//       print(updatedFilledStock);
//       batch.set(
//           db
//               .collection("STOCKS")
//               .doc(routeId)
//               .collection("PRODUCTS")
//               .doc(filledFiveGallonId),
//           {"STOCK": updatedFilledStock},
//           SetOptions(merge: true));
//
//       batch.set(
//           db.collection("STOCKS").doc(routeId),
//           {"FILLED_FIVE_GALLON_BOTTLE_STOCK": updatedFilledStock},
//           SetOptions(merge: true));
//
//       // Update empty gallon bottle stock
//       batch.set(
//           db
//               .collection("STOCKS")
//               .doc(routeId)
//               .collection("PRODUCTS")
//               .doc(emptyFiveGallonId),
//           {"STOCK": updatedEmptyStock},
//           SetOptions(merge: true));
//
//       batch.set(
//           db.collection("STOCKS").doc(routeId),
//           {"EMPTY_FIVE_GALLON_BOTTLE_STOCK": updatedEmptyStock},
//           SetOptions(merge: true));
//
//       Map<String, int> serviceReturnProductMap = {};
//
//       for (var doc in serviceReturnQuery.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//         final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
//
//         if (otherProducts != null) {
//           for (var productData in otherProducts) {
//             final productMap = productData as Map<String, dynamic>;
//             final String productId = productMap['productId'] ?? '';
//             final int quantity = productMap['quantity'] ?? 0;
//
//             if (productId.isNotEmpty) {
//               allBillProducts[productId] = 'SERVICE_RETURN';
//               serviceReturnProductMap[productId] =
//                   (serviceReturnProductMap[productId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//
//       // Update other products
//       for (String productId in allBillProducts.keys) {
//         final int totalLoadedQuantity = productStockMap[productId] ?? 0;
//         final int totalUnloadedQuantity =
//             unloadedProductStockMap[productId] ?? 0;
//         final int totalSentQuantity = sentProductStockMap[productId] ?? 0;
//         final int serviceReturnQuantity =
//             serviceReturnProductMap[productId] ?? 0;
//
//         final int actualTransferQuantity =
//             (totalLoadedQuantity - totalUnloadedQuantity - totalSentQuantity) +
//                 serviceReturnQuantity;
//         final int totalSoldQuantity = productSalesMap[productId] ?? 0;
//         final int remainingStock = actualTransferQuantity - totalSoldQuantity;
//
//         batch.set(
//             db
//                 .collection("STOCKS")
//                 .doc(routeId)
//                 .collection("PRODUCTS")
//                 .doc(productId),
//             {"STOCK": remainingStock},
//             SetOptions(merge: true));
//       }
//       print(userId);
//       print('llllllllllllllll');
//       // ← NEW: Update Coupon Stock
//       for (String couponId in couponApprovedMap.keys) {
//         final int approvedQty  = couponApprovedMap[couponId] ?? 0;
//         final int unloadingQty = couponUnloadingMap[couponId] ?? 0;
//         final int soldQty      = couponSoldMap[couponId] ?? 0;
//         final int finalCouponStock = approvedQty - unloadingQty - soldQty;
//
//         batch.set(
//             db
//                 .collection("STOCKS")
//                 .doc(userId)
//                 .collection("PRODUCTS")
//                 .doc(couponId),
//             {"STOCK": finalCouponStock},
//             SetOptions(merge: true));
//
//         print("Couponfinalstock $couponId: Approved=$approvedQty, Unloading=$unloadingQty, Sold=$soldQty, Final=$finalCouponStock");
//       }
//
//       // Execute all updates in single batch - MUCH FASTER
//       await batch.commit();
//
//       // Execute final operations in parallel
//       await Future.wait([
//         lastBillStockUpdateForDsr(routeId, billId),
//         Future.sync(() => notifyListeners()),
//       ]);
//     } catch (e) {
//       print("Error while decrementing stock: $e");
//       rethrow;
//     }
//   }

//   Future<void> decrementInStocks(
//     String routeId,
//     String regionId,
//     String routeNumber,
//     String billId,
//     String userId,
//     CustomerDetailsModel? customerData,
//   )
//   async {
//     if (kDebugMode) {
//       print(userId);
//       print("Route IDstockdecrement: $routeId, Region ID: $regionId");
//       print("Routenumberrrrrrrrrrrr: $routeNumber, Region ID: $regionId");
//     }
//     final now = DateTime.now();
//     final startOfToday = DateTime(now.year, now.month, now.day);
//     final startOfTomorrow = startOfToday.add(const Duration(days: 1));
//
//     try {
//       // Execute all queries in parallel for maximum speed
//       final futures = await Future.wait([
//         // Query 1: Stock document
//         db.collection("STOCKS").doc(routeId).get(),
//
//         // Query 2: Loaded transfers
//         db
//             .collection('STOCK_TRANSFER')
//             .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('TRANSFER_STATUS', isEqualTo: 'Approved')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .get(),
//
//         // Query 3: Unloaded transfers
//         db
//             .collection('STOCK_TRANSFER')
//             .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('TRANSFER_STATUS', isEqualTo: 'Approved')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .get(),
//
//         db
//             .collection('STOCK_TRANSFER')
//             .where('ROUTE_ID', arrayContains: routeId)
//             .where('TRANSFER_STATUS', isEqualTo: 'Approved')
//             .where('ADDED_BY_TYPE', isEqualTo: "Driver")
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .get(),
//
//         // Query 4: Bills for today
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_BY_DESIGNATION',
//                 whereIn: ['SALESMAN', 'DRIVER', 'SERVICE TECHNICIAN'])
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .get(),
//
//         // Query 5: Aggregate filled bottle sales
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
//             .get(),
//
//         // Query 6: Aggregate return bottles
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('RETURN_BOTTLES'))
//             .get(),
//
//         db
//             .collection('MARK_DAMAGE')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ADDED_BY_TYPE', isEqualTo: "Driver")
//             .where('ROUTE_NUMBER', arrayContains: routeNumber)
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
//             .get(),
//
//         db
//             .collection('MARK_DAMAGE')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ADDED_BY_TYPE', isEqualTo: "Driver")
//             .where('ROUTE_NUMBER', arrayContains: routeNumber)
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('EMPTY_FIVE_GALLON_BOTTLE'))
//             .get(),
//
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('FOC_BOTTLES'))
//             .get(),
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('M_FOC_BOTTLES'))
//             .get(),
//         db
//             .collection('STOCK_TRANSFER')
//             .where('TRANSFER_TO_STAFF_ID', isEqualTo: userId)
//             .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
//             .where('TRANSFER_STATUS', isEqualTo: 'Approved')
//             .where('TYPE', isEqualTo: 'LOADING')
//             .get(),
//
//         db
//             .collection('BILLS')
//             .where('ADDED_BY_ID', isEqualTo: userId)
//             .where('COUPON_BOOK', isEqualTo: 'YES')
//             .get(),
//         db
//             .collection('BILLS')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('TRANSFER_TYPE', isEqualTo: 'SERVICE_RETURN')
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .get(),
//
//         // Query: Aggregate total extra FOC count for today (to offset RETURN_BOTTLES)
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('IS_EXTRA_APPROVED_FOC_BILL', isEqualTo: 'YES')
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('EXTRA_APPROVED_FOC_COUNT'))
//             .get(),
//         db
//             .collection('STOCK_TRANSFER')
//             .where('TRANSFER_TO_STAFF_ID', isEqualTo: userId)
//             .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
//             .where('TRANSFER_STATUS', isEqualTo: 'Approved')
//             .where('TYPE', isEqualTo: 'UNLOADING')
//             .get(),
//         db
//             .collection('MARKETING_FOC_REQUESTS')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('ADDED_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('APPROVED_FOC_BOTTLES'))
//             .get(),
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('IS_EXTRA_APPROVED_MFOC_BILL', isEqualTo: 'YES')
//             .where('AGREEMENTS', arrayContains: 'EXTRA')
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('EXTRA_APPROVED_MFOC_COUNT'))
//             .get(),
//
//         db
//             .collection('STOCK_TRANSFER')
//             .where('REGION_ID', isEqualTo: regionId)
//             .where('ROUTE_NUMBER', isEqualTo: routeNumber)
//             .where('IS_EXTRA_APPROVED_MFOC_BILL', isEqualTo: 'YES')
//             .where('AGREEMENTS', arrayContains: 'EXTRA')
//             .where('ADDED_BY_DATE',
//                 isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
//             .where('ADDED_BY_DATE',
//                 isLessThan: Timestamp.fromDate(startOfTomorrow))
//             .aggregate(sum('M_FOC_BOTTLES'))
//             .get(),
//       ]);
//
//       final stockDoc = futures[0] as DocumentSnapshot;
//       final transferQuery = futures[1] as QuerySnapshot;
//       final unloadedTransferQuery = futures[2] as QuerySnapshot;
//       final sentTransferQuery = futures[3] as QuerySnapshot;
//       final billsSnapshot = futures[4] as QuerySnapshot;
//       final filledBottleQuery = futures[5] as AggregateQuerySnapshot;
//       final returnQuery = futures[6] as AggregateQuerySnapshot;
//       final damageFilledQuery = futures[7] as AggregateQuerySnapshot;
//       final damageEmptyQuery = futures[8] as AggregateQuerySnapshot;
//       final focBottleQuery = futures[9] as AggregateQuerySnapshot;
//       final mfocBottleQuery = futures[10] as AggregateQuerySnapshot;
//       final couponTransferDocs = futures[11] as QuerySnapshot;
//       final couponBillDocs = futures[12] as QuerySnapshot;
//       final serviceReturnQuery = futures[13] as QuerySnapshot;
//       final AggregateQuerySnapshot totalFocDeductionQuery =
//           futures[14] as AggregateQuerySnapshot;
//       final couponUnloadingDocs = futures[15] as QuerySnapshot;
//       final AggregateQuerySnapshot totalMFocDeductionQuery =
//           futures[16] as AggregateQuerySnapshot;
//       final AggregateQuerySnapshot extraMfocApprovedQuery =
//           futures[17] as AggregateQuerySnapshot;
//       final AggregateQuerySnapshot extraMfocSoldQuery =
//           futures[18] as AggregateQuerySnapshot;
//       // final AggregateQuerySnapshot totalMFocDeductionQuery = futures[15] as AggregateQuerySnapshot;
//
//       print("==================DEBUG COUPON QUERIES==================");
//
//       print("userId: $userId");
//       print("Coupon Transfer Docs Count: ${couponTransferDocs.docs.length}");
//       print("Coupon Bill Docs Count: ${couponBillDocs.docs.length}");
//       print("========================================================");
//       if (!stockDoc.exists) {
//         print("Stock document not found for route: $routeId");
//         return;
//       }
//
//       final stockData = stockDoc.data()! as Map<String, dynamic>;
//       final String filledFiveGallonId =
//           stockData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? "";
//       final String emptyFiveGallonId =
//           stockData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? "";
//
//       if (filledFiveGallonId.isEmpty || emptyFiveGallonId.isEmpty) {
//         print("Filled ID: $filledFiveGallonId, Empty ID: $emptyFiveGallonId");
//         return;
//       }
//
//       // Process loaded transfers - optimized single loop
//       Map<String, int> productStockMap = {};
//       int totalFilledGallonStock = 0;
//       int totalEmptyGallonStock = 0;
//
//       for (var doc in transferQuery.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//
//         totalFilledGallonStock +=
//             (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//         totalEmptyGallonStock +=
//             (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//
//         final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
//         if (otherProducts != null) {
//           for (var productData in otherProducts) {
//             final productMap = productData as Map<String, dynamic>;
//             final String productId = productMap['productId'] ?? '';
//             final int quantity = productMap['quantity'] ?? 0;
//
//             if (productId.isNotEmpty) {
//               productStockMap[productId] =
//                   (productStockMap[productId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//
//       // Process unloaded transfers - optimized single loop
//       Map<String, int> unloadedProductStockMap = {};
//       int totalUnloadedFilledGallonStock = 0;
//       int totalUnloadedEmptyGallonStock = 0;
//
//       for (var doc in unloadedTransferQuery.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//
//         totalUnloadedFilledGallonStock +=
//             (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//         totalUnloadedEmptyGallonStock +=
//             (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//
//         final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
//         if (otherProducts != null) {
//           for (var productData in otherProducts) {
//             final productMap = productData as Map<String, dynamic>;
//             final String productId = productMap['productId'] ?? '';
//             final int quantity = productMap['quantity'] ?? 0;
//
//             if (productId.isNotEmpty) {
//               unloadedProductStockMap[productId] =
//                   (unloadedProductStockMap[productId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//
//       Map<String, int> sentProductStockMap = {};
//       int totalSentFilledGallonStock = 0;
//       int totalSentEmptyGallonStock = 0;
//
//       for (var doc in sentTransferQuery.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//
//         totalSentFilledGallonStock +=
//             (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//         totalSentEmptyGallonStock +=
//             (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
//
//         final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
//         if (otherProducts != null) {
//           for (var productData in otherProducts) {
//             final productMap = productData as Map<String, dynamic>;
//             final String productId = productMap['productId'] ?? '';
//             final int quantity = productMap['quantity'] ?? 0;
//
//             if (productId.isNotEmpty) {
//               sentProductStockMap[productId] =
//                   (sentProductStockMap[productId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//       // ← NEW: Process Coupon Transfers Approved ...........
//       Map<String, int> couponApprovedMap = {};
//       for (var doc in couponTransferDocs.docs) {
//         print("Processing coupon transfer document: ${doc.id}");
//         final data = doc.data() as Map<String, dynamic>;
//         List? coupons = data['COUPONS'] as List?;
//         if (coupons != null) {
//           for (var coupon in coupons) {
//             String couponId = coupon['couponId'] ?? '';
//             int quantity = coupon['quantity'] ?? 0;
//             if (couponId.isNotEmpty) {
//               couponApprovedMap[couponId] =
//                   (couponApprovedMap[couponId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
// // ← NEW: Process unloading.........
//       Map<String, int> couponUnloadingMap = {};
//       for (var doc in couponUnloadingDocs.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//         List? coupons = data['COUPONS'] as List?;
//         if (coupons != null) {
//           for (var coupon in coupons) {
//             String couponId = coupon['couponId'] ?? '';
//             int quantity = coupon['quantity'] ?? 0;
//             if (couponId.isNotEmpty) {
//               couponUnloadingMap[couponId] =
//                   (couponUnloadingMap[couponId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//       // ← NEW: Process Coupon Bills Sold.........
//       Map<String, int> couponSoldMap = {};
//       for (var doc in couponBillDocs.docs) {
//         print("Processing coupon bill document: ${doc.id}");
//         final data = doc.data() as Map<String, dynamic>;
//
//         final couponsMap = data['COUPON_DATA'] as Map<String, dynamic>?;
//         if (couponsMap != null) {
//           for (var entry in couponsMap.entries) {
//             final couponData = entry.value as Map<String, dynamic>;
//             String couponId = couponData['COUPON_ID'] ?? '';
//             int quantity = (couponData['QUANTITY'] is int)
//                 ? couponData['QUANTITY']
//                 : (couponData['QUANTITY'] as num?)?.toInt() ?? 0;
//
//             if (couponId.isNotEmpty && quantity > 0) {
//               couponSoldMap[couponId] =
//                   (couponSoldMap[couponId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//
//       final int actualFilledGallonStock = totalFilledGallonStock -
//           totalUnloadedFilledGallonStock -
//           totalSentFilledGallonStock;
//       final int actualEmptyGallonStock = totalEmptyGallonStock -
//           totalUnloadedEmptyGallonStock -
//           totalSentEmptyGallonStock;
//
//       if (kDebugMode) {
//         print("filled..................$totalFilledGallonStock");
//         print("empty..................$totalEmptyGallonStock");
//         print(
//             "unloaded filled..................$totalUnloadedFilledGallonStock");
//         print("unloaded empty..................$totalUnloadedEmptyGallonStock");
//         print(
//             "ACTUAL Filled: $actualFilledGallonStock, ACTUAL Empty: $actualEmptyGallonStock");
//       }
//
//       // Get aggregated sales data (already fetched in parallel)
//       final int filledSoldCount =
//           filledBottleQuery.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
//       final int returnBottleCount =
//           returnQuery.getSum('RETURN_BOTTLES')?.toInt() ?? 0;
//       final int focBottleCount =
//           focBottleQuery.getSum('FOC_BOTTLES')?.toInt() ?? 0;
//       final int mfocBottleCount =
//           mfocBottleQuery.getSum('M_FOC_BOTTLES')?.toInt() ?? 0;
//
//       final int filledDamage =
//           damageFilledQuery.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
//       final int emptyDamage =
//           damageEmptyQuery.getSum('EMPTY_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
//       final int totalMFocDeduction =
//           totalMFocDeductionQuery.getSum('APPROVED_FOC_BOTTLES')?.toInt() ?? 0;
//       final int extraMfocApproved =
//           extraMfocApprovedQuery.getSum('EXTRA_APPROVED_MFOC_COUNT')?.toInt() ??
//               0;
//       final int extraMfocSold =
//           extraMfocSoldQuery.getSum('M_FOC_BOTTLES')?.toInt() ?? 0;
//       final int extraMfocNetDeduction = extraMfocSold - extraMfocApproved;
//       print(mfocBottleCount);
//
//       print("actualFilledGallonStock: $actualFilledGallonStock");
//       print("filledSoldCount: $filledSoldCount");
//       print("filledDamage: $filledDamage");
//       print("focBottleCount: $focBottleCount");
//       print("mfocBottleCount: $mfocBottleCount");
//
//       // ============================================================
//       // FILLED STOCK FINAL CALCULATION DEBUG
//       // ============================================================
//       print("============ FILLED STOCK CALCULATION ============");
//       print(
//           "Loaded Filled (from STOCK_TRANSFER LOADED)     : $totalFilledGallonStock");
//       print(
//           "Unloaded Filled (UNLOADED transfers deducted)  : $totalUnloadedFilledGallonStock");
//       print(
//           "Sent Filled (Driver LOADED deducted)           : $totalSentFilledGallonStock");
//       print(
//           "Actual Filled in Truck                         : $actualFilledGallonStock  [= $totalFilledGallonStock - $totalUnloadedFilledGallonStock - $totalSentFilledGallonStock]");
//       print("--------------------------------------------------");
//       print(
//           "Filled Sold today (FILLED_FIVE_GALLON_BOTTLE)  : $filledSoldCount");
//       print("Filled Damaged today (MARK_DAMAGE filled)      : $filledDamage");
//       print("FOC Bottles today                              : $focBottleCount");
//       print(
//           "MFOC Bottles today                             : $mfocBottleCount");
//       print(
//           "Total Deductions from Filled                   : ${filledSoldCount + filledDamage + focBottleCount + mfocBottleCount}  [= $filledSoldCount + $filledDamage + $focBottleCount + $mfocBottleCount]");
//       print(
//           "FINAL updatedFilledStock                       : $actualFilledGallonStock - ${filledSoldCount + filledDamage + focBottleCount + mfocBottleCount}");
//       print("==================================================");
//
//       final int updatedFilledStock = actualFilledGallonStock -
//           (filledSoldCount + filledDamage + focBottleCount + mfocBottleCount);
//
//       print("updatedFilledStock: $updatedFilledStock");
//
//       print(
//           "mfocBottleCount - FOC $focBottleCount ${customerData?.extraRequestedCount!} KRKNF $updatedFilledStock");
//
//       // final int updatedEmptyStock =
//       //     actualEmptyGallonStock + (returnBottleCount - emptyDamage)  - (customerData?.extraRequestedCount??0);
//       final int totalFocDeduction =
//           totalFocDeductionQuery.getSum('EXTRA_APPROVED_FOC_COUNT')?.toInt() ??
//               0;
//       //
//       // final int totalMFocDeduction =
//       //     totalMFocDeductionQuery.getSum('EXTRA_APPROVED_MFOC_COUNT')?.toInt() ?? 0;
//
//       print(
//           'MFOC  FOC ${(customerData?.extraRequestedMFOCCount ?? 0)} $totalFocDeduction actualEmptyGallonStock $actualEmptyGallonStock returnBottleCount $returnBottleCount emptyDamage $emptyDamage mFOC $mfocBottleCount');
//
//       int mfocSelected = 0;
//       if ((customerData?.extraRequestedMFOCCount ?? 0) == 0 &&
//           (int.tryParse(mFocSelectedCountCT.text.trim()) ?? 0) > 0) {
//         mfocSelected = int.parse(mFocSelectedCountCT.text);
//       }
//       print('$mfocSelected KFMKERMFERF ');
//
//       // ============================================================
//       // EMPTY STOCK FINAL CALCULATION DEBUG
//       // ============================================================
//       print("============ EMPTY STOCK CALCULATION ============");
//       print(
//           "Loaded Empty (from STOCK_TRANSFER LOADED)      : $totalEmptyGallonStock");
//       print(
//           "Unloaded Empty (UNLOADED transfers deducted)   : $totalUnloadedEmptyGallonStock");
//       print(
//           "Sent Empty (Driver LOADED deducted)            : $totalSentEmptyGallonStock");
//       print(
//           "Actual Empty in Truck                          : $actualEmptyGallonStock  [= $totalEmptyGallonStock - $totalUnloadedEmptyGallonStock - $totalSentEmptyGallonStock]");
//       print("-------------------------------------------------");
//       print(
//           "Return Bottles collected today                 : $returnBottleCount");
//       print("Empty Damaged today (MARK_DAMAGE empty)        : $emptyDamage");
//       print(
//           "Return after damage deduction                  : ${returnBottleCount - emptyDamage}  [= $returnBottleCount - $emptyDamage]");
//       print(
//           "Total FOC Deduction (EXTRA_APPROVED_FOC_COUNT) : $totalFocDeduction");
//       print("MFOC Selected (from text field / customerData) : $mfocSelected");
//       print(
//           "extraRequestedMFOCCount from customerData      : ${customerData?.extraRequestedMFOCCount ?? 0}");
//       print(
//           "mFocSelectedCountCT text value                 : ${mFocSelectedCountCT.text.trim()}");
//       print("-------------------------------------------------");
//       print(
//           "Formula: mfocSelected + actualEmptyGallonStock + (returnBottleCount - emptyDamage) - totalFocDeduction");
//       print(
//           "Formula: $mfocSelected + $actualEmptyGallonStock + (${returnBottleCount} - ${emptyDamage}) - $totalFocDeduction");
//       print(
//           "FINAL updatedEmptyStock                        : ${mfocSelected + actualEmptyGallonStock + (returnBottleCount - emptyDamage) - totalFocDeduction}");
//       print("=================================================");
//
//       final int updatedEmptyStock = actualEmptyGallonStock +
//           (returnBottleCount - emptyDamage) -
//           totalFocDeduction;
//
//       print(
//           ' Empty Stockk $updatedEmptyStock $actualEmptyGallonStock kRFMKFMR $returnBottleCount FFF $emptyDamage');
//
//       Map<String, String> allBillProducts = {};
//       Map<String, int> productSalesMap = {};
//       int couponPlusCoolerQuantity = 0;
//
//       for (var doc in billsSnapshot.docs) {
//         print("Processingddddddddddd bill document: ${doc.id}");
//         final data = doc.data() as Map<String, dynamic>;
//
//         // Process regular products
//         final productsMap = data['PRODUCTS'] as Map<String, dynamic>?;
//         if (productsMap != null) {
//           for (var entry in productsMap.entries) {
//             final productData = entry.value as Map<String, dynamic>;
//             final String productId = productData['PRODUCT_ID'] ?? '';
//             final String returnProductId =
//                 productData['RETURN_PRODUCT_ID'] ?? '';
//             final String agreementType = productData['AGREEMENT_TYPE'] ?? '';
//             final int quantity = ((productData['QUANTITY'] is int)
//                     ? productData['QUANTITY']
//                     : (productData['QUANTITY'] as num?)?.toInt() ?? 0) +
//                 ((productData['FOC'] is int)
//                     ? productData['FOC']
//                     : (productData['FOC'] as num?)?.toInt() ?? 0);
//             print(quantity);
//             print(productData['QUANTITY']);
//             print("this are counts");
//             // if (productId.isNotEmpty && agreementType.isNotEmpty) {
//             //   allBillProducts[productId] = agreementType;
//
//             if (productId.isNotEmpty && agreementType.isNotEmpty) {
//               String targetProductId = productId;
//
//               if ((agreementType == "RETURN" ||
//                       agreementType == "CANCEL" ||
//                       agreementType == "WITH_TECHNICIAN") &&
//                   returnProductId.isNotEmpty) {
//                 targetProductId = returnProductId;
//               }
//               allBillProducts[targetProductId] = agreementType;
//
//               // Calculate sales in same loop
//               final int currentSales = productSalesMap[targetProductId] ?? 0;
//               switch (agreementType) {
//                 case "RETURN":
//                 case "CANCEL":
//                 case "WITH_TECHNICIAN":
//                   productSalesMap[targetProductId] = currentSales - quantity;
//                   if (agreementType == "WITH_TECHNICIAN") {
//                     productSalesMap[targetProductId] = currentSales + quantity;
//                   }
//                   break;
//                 case "EXTRA":
//                 case "FOC":
//                 case "NIL":
//                 case "NEW":
//                   productSalesMap[targetProductId] = currentSales + quantity;
//                   break;
//               }
//             }
//           }
//         }
//
//         final couponsMap = data['COUPON_DATA'] as Map<String, dynamic>?;
//         if (couponsMap != null) {
//           for (var entry in couponsMap.entries) {
//             final couponData = entry.value as Map<String, dynamic>;
//             final String couponId = couponData['COUPON_ID'] ?? '';
//             final String name = couponData['NAME'] ?? '';
//
//             final int quantity = (couponData['QUANTITY'] is int)
//                 ? couponData['QUANTITY']
//                 : (couponData['QUANTITY'] as num?)?.toInt() ?? 0;
//             if (name.contains('J Coupon- 28+Cooler') ||
//                 name.contains('U Coupon Cooler - 11')) {
//               allBillProducts[salesExecutiveProvider.freshCoolerProductId] =
//                   "NIL";
//               couponPlusCoolerQuantity += quantity;
//               print("bjcubcuuceb enteredddddd $couponPlusCoolerQuantity");
//             }
//           }
//         }
//       }
//
//       // Add coupon quantity for specific product
//       if (allBillProducts
//           .containsKey(salesExecutiveProvider.freshCoolerProductId)) {
//         productSalesMap[salesExecutiveProvider.freshCoolerProductId] =
//             (productSalesMap[salesExecutiveProvider.freshCoolerProductId] ??
//                     0) +
//                 couponPlusCoolerQuantity;
//       }
//
//       // Prepare all updates for batch write
//       final WriteBatch batch = db.batch();
//
//       // Update filled gallon bottle stock
//       print(routeId);
//       print(filledFiveGallonId);
//       print(updatedFilledStock);
//       batch.set(
//           db
//               .collection("STOCKS")
//               .doc(routeId)
//               .collection("PRODUCTS")
//               .doc(filledFiveGallonId),
//           {"STOCK": updatedFilledStock},
//           SetOptions(merge: true));
//
//       batch.set(
//           db.collection("STOCKS").doc(routeId),
//           {"FILLED_FIVE_GALLON_BOTTLE_STOCK": updatedFilledStock},
//           SetOptions(merge: true));
//
//       // Update empty gallon bottle stock
//       batch.set(
//           db
//               .collection("STOCKS")
//               .doc(routeId)
//               .collection("PRODUCTS")
//               .doc(emptyFiveGallonId),
//           {"STOCK": updatedEmptyStock},
//           SetOptions(merge: true));
//
//       batch.set(
//           db.collection("STOCKS").doc(routeId),
//           {"EMPTY_FIVE_GALLON_BOTTLE_STOCK": updatedEmptyStock},
//           SetOptions(merge: true));
//
//       Map<String, int> serviceReturnProductMap = {};
//
//       for (var doc in serviceReturnQuery.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//         final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
//
//         if (otherProducts != null) {
//           for (var productData in otherProducts) {
//             final productMap = productData as Map<String, dynamic>;
//             final String productId = productMap['productId'] ?? '';
//             final int quantity = productMap['quantity'] ?? 0;
//
//             if (productId.isNotEmpty) {
//               allBillProducts[productId] = 'SERVICE_RETURN';
//               serviceReturnProductMap[productId] =
//                   (serviceReturnProductMap[productId] ?? 0) + quantity;
//             }
//           }
//         }
//       }
//
//       // Update other products
//       for (String productId in allBillProducts.keys) {
//         final int totalLoadedQuantity = productStockMap[productId] ?? 0;
//         final int totalUnloadedQuantity =
//             unloadedProductStockMap[productId] ?? 0;
//         final int totalSentQuantity = sentProductStockMap[productId] ?? 0;
//         final int serviceReturnQuantity =
//             serviceReturnProductMap[productId] ?? 0;
//
//         final int actualTransferQuantity =
//             (totalLoadedQuantity - totalUnloadedQuantity - totalSentQuantity) +
//                 serviceReturnQuantity;
//         final int totalSoldQuantity = productSalesMap[productId] ?? 0;
//         final int remainingStock = actualTransferQuantity - totalSoldQuantity;
//
//         batch.set(
//             db
//                 .collection("STOCKS")
//                 .doc(routeId)
//                 .collection("PRODUCTS")
//                 .doc(productId),
//             {"STOCK": remainingStock},
//             SetOptions(merge: true));
//       }
//       print(userId);
//       print('llllllllllllllll');
//       // ← NEW: Update Coupon Stock
//       for (String couponId in couponApprovedMap.keys) {
//         final int approvedQty = couponApprovedMap[couponId] ?? 0;
//         final int unloadingQty = couponUnloadingMap[couponId] ?? 0;
//         final int soldQty = couponSoldMap[couponId] ?? 0;
//         final int finalCouponStock = approvedQty - unloadingQty - soldQty;
//
//         batch.set(
//             db
//                 .collection("STOCKS")
//                 .doc(userId)
//                 .collection("PRODUCTS")
//                 .doc(couponId),
//             {"STOCK": finalCouponStock},
//             SetOptions(merge: true));
//
//         print(
//             "Couponfinalstock $couponId: Approved=$approvedQty, Unloading=$unloadingQty, Sold=$soldQty, Final=$finalCouponStock");
//       }
//
//       // Execute all updates in single batch - MUCH FASTER
//       await batch.commit();
//
//       // Execute final operations in parallel
//       await Future.wait([
//         lastBillStockUpdateForDsr(routeId, billId),
//         Future.sync(() => notifyListeners()),
//       ]);
//     } catch (e) {
//       print("Error while decrementing stock: $e");
//       rethrow;
//     }
//   }
  Future<bool> checkBackendConnection() async {
    try {
      final url = Uri.parse("$backendUrl/api/health");
      final response = await http.get(url).timeout(const Duration(seconds: 5));
      return response.statusCode == 200;
    } catch (e) {
      log("Backend unreachable: $e");
      return false;
    }
  }

  Future<void> decrementInStocks(
    String routeId,
    String regionId,
    String routeNumber,
    String billId,
    String userId,
    CustomerDetailsModel? customerData,
    String billDate,
    // String billDate,
  ) async {
    print("========== decrementInStocks START ==========");
    print("routeNumber: $routeNumber");
    print("billDate passed: $billDate");
    print("routeId: $routeId | regionId: $regionId | billId: $billId");
    print("userId: $userId");
    print(routeNumber);
    print("routeNumber123");
    try {
      // final url = Uri.parse("$backendUrl/api/decrement-in-stocks");
      final url = Uri.parse("$backendUrl/api/decrement-in-stocks-test");
      // final url = Uri.parse("$backendUrl/api/decrement-in-stocks-bigquery");
      //
      final requestBody = {
        "routeId": routeId,
        "regionId": regionId,
        "routeNumber": routeNumber,
        "billId": billId,
        "userId": userId,
        "billDate": DateTime.now().toIso8601String(),
        "customerData": customerData != null
            ? {
                "extraRequestedCount": customerData.extraRequestedCount ?? 0,
                "extraRequestedMFOCCount":
                    customerData.extraRequestedMFOCCount ?? 0,
              }
            : {},
      };

      log("--- DECREMENT IN STOCK REQUEST ---");
      log(jsonEncode(requestBody));

      final response = await http
          .post(
            url,
            headers: {
              "Content-Type": "application/json",
              "Accept-Encoding": "gzip",
            },
            body: jsonEncode(requestBody),
          )
          .timeout(const Duration(minutes: 1));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        log(
          "--- DECREMENT STOCK API FAILED ---\n"
          "Status: ${response.statusCode}\n"
          "Body: ${response.body}",
        );
        return;
      }

      dynamic responseData;
      try {
        responseData = jsonDecode(response.body);
      } on FormatException catch (e) {
        log("--- DECREMENT STOCK API INVALID JSON: $e ---");
        return;
      }

      log("--- DECREMENT STOCK RESPONSE ---");
      log(jsonEncode(responseData["data"]));
      log("----------------------------------");

      // await lastBillStockUpdateForDsr(routeId, billId);
      notifyListeners();

      log("--- Stock Decrement Successfully Completed (Backend) ---");
    } on SocketException catch (e) {
      log("--- DECREMENT STOCK NETWORK ERROR ---\n$e");
    } on http.ClientException catch (e) {
      log("--- DECREMENT STOCK CLIENT/CONNECTION ERROR ---\n$e");
    } on TimeoutException catch (e) {
      log("--- DECREMENT STOCK TIMEOUT ---\n$e");
    } catch (e, stackTrace) {
      log(
        "--- DECREMENT STOCK UNEXPECTED ERROR ---\n"
        "Error: $e\n"
        "StackTrace: $stackTrace",
      );
    }
  }

  Future<void> lastBillStockUpdateForDsr(String routeId, String billId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'lastBillStockUpdateForDsr',
    );
    if (billId.isEmpty) {
      print('⚠️ billId is empty, skipping lastBillStockUpdateForDsr');
      return;
    }
    final addedDate = DateTime.now();

    // Fetch stock
    final stockSnapshot =
        await db.collection("STOCKS").doc(routeId).collection("PRODUCTS").get();
    session.trackRead('STOCKS', 'query', 1);

    if (stockSnapshot.docs.isEmpty) {
      print("Stock document not found for routeId: $routeId");
      return;
    }

    // Save product stock to LAST_BILL_STOCK
    for (var element in stockSnapshot.docs) {
      final map = element.data();
      await db
          .collection("LAST_BILL_STOCK")
          .doc(billId)
          .collection("PRODUCTS_STOCK")
          .doc(element.id)
          .set(map);
      session.trackWrite('STOCKS', 'doc');
    }

    // Save bill metadata
    await db.collection("LAST_BILL_STOCK").doc(billId).set({
      "ADDED_DATE": addedDate,
      "ADDED_DATE_MILLI": addedDate.millisecondsSinceEpoch, // ✅ fixed
      "BILL_ID": billId,
      "ADDED_BY": routeId,
      "FROM_WHERE": "DSR",
    });
    session.trackWrite('STOCKS', 'doc');
    session.end();
  }

  Future<void> incrementInStocks(String billId, String routeId, String regionId,
      String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'incrementInStocks',
    );
    print("Increment Stock - Bill ID: $billId");
    final now = DateTime.now();
    final startOfToday = DateTime(now.year, now.month, now.day);
    final startOfTomorrow = startOfToday.add(const Duration(days: 1));

    try {
      final stockDoc = await db.collection("STOCKS").doc(routeId).get();
      session.trackRead('STOCKS', 'query', 1);

      if (!stockDoc.exists) {
        print("Stock document not found for route: $routeId");
        return;
      }

      final stockData = stockDoc.data()!;
      String filledFiveGallonId =
          stockData['FILLED_FIVE_GALLON_BOTTLE_ID'] ?? "";
      String emptyFiveGallonId = stockData['EMPTY_FIVE_GALLON_BOTTLE_ID'] ?? "";

      if (filledFiveGallonId.isEmpty || emptyFiveGallonId.isEmpty) {
        print("Error: Product IDs not found in stock document");
        return;
      }

      final transferQuery = await db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
          .where('ADDED_DATE', isLessThan: Timestamp.fromDate(startOfTomorrow))
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', transferQuery.docs.length);

      Map<String, int> productStockMap = {};
      int totalFilledGallonStock = 0;
      int totalEmptyGallonStock = 0;

      for (var doc in transferQuery.docs) {
        final data = doc.data();
        totalFilledGallonStock +=
            (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        totalEmptyGallonStock +=
            (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;

        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (otherProducts != null) {
          for (var productData in otherProducts) {
            final productMap = productData as Map<String, dynamic>;
            String productId = productMap['productId'];
            int quantity = productMap['quantity'] ?? 0;
            productStockMap[productId] =
                (productStockMap[productId] ?? 0) + quantity;
          }
        }
      }

      final unloadedTransferQuery = await db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('REGION_ID', isEqualTo: regionId)
          .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
          .where('ADDED_DATE', isLessThan: Timestamp.fromDate(startOfTomorrow))
          .get();
      session.trackRead(
          'STOCK_TRANSFER', 'query', unloadedTransferQuery.docs.length);

      Map<String, int> unloadedProductStockMap = {};
      int totalUnloadedFilledGallonStock = 0;
      int totalUnloadedEmptyGallonStock = 0;

      for (var doc in unloadedTransferQuery.docs) {
        final data = doc.data();
        totalUnloadedFilledGallonStock +=
            (data['FILLED_FIVE_GALLON_BOTTLE'] as int?) ?? 0;
        totalUnloadedEmptyGallonStock +=
            (data['EMPTY_FIVE_GALLON_BOTTLE'] as int?) ?? 0;

        final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
        if (otherProducts != null) {
          for (var productData in otherProducts) {
            final productMap = productData as Map<String, dynamic>;
            String productId = productMap['productId'];
            int quantity = productMap['quantity'] ?? 0;
            unloadedProductStockMap[productId] =
                (unloadedProductStockMap[productId] ?? 0) + quantity;
          }
        }
      }

      int actualFilledGallonStock =
          totalFilledGallonStock - totalUnloadedFilledGallonStock;
      int actualEmptyGallonStock =
          totalEmptyGallonStock - totalUnloadedEmptyGallonStock;

      final serviceAgreementQuery = await db
          .collection('STOCK_TRANSFER')
          .where('BILL_ID', isEqualTo: billId)
          .where('AGREEMENT_TYPE', whereIn: ['RETURN', 'CANCEL'])
          .where('ADDED_BY_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfToday))
          .where('ADDED_BY_DATE',
              isLessThan: Timestamp.fromDate(startOfTomorrow))
          .get();
      session.trackRead(
          'STOCK_TRANSFER', 'query', serviceAgreementQuery.docs.length);

      if (serviceAgreementQuery.docs.isEmpty) {
        print("No service agreement found for bill ID: $billId");
        return;
      }
      for (var agreementDoc in serviceAgreementQuery.docs) {
        final agreementData = agreementDoc.data();
        final fiveGallonBottle =
            agreementData['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>?;
        if (fiveGallonBottle != null) {
          int totalCount = (fiveGallonBottle['TOTAL_COUNT'] as int?) ?? 0;

          int newEmptyStock = actualEmptyGallonStock + totalCount;

          await db
              .collection("STOCKS")
              .doc(routeId)
              .collection("PRODUCTS")
              .doc(emptyFiveGallonId)
              .update({"STOCK": FieldValue.increment(totalCount)});
          session.trackUpdate('STOCKS', 'doc');

          await db.collection("STOCKS").doc(routeId).update({
            "EMPTY_FIVE_GALLON_BOTTLE_STOCK": FieldValue.increment(totalCount)
          });
          session.trackUpdate('STOCKS', 'doc');
        }

        final productsMap = agreementData['PRODUCTS'] as Map<String, dynamic>?;
        if (productsMap != null) {
          for (var entry in productsMap.entries) {
            final productData = entry.value as Map<String, dynamic>;
            String productId = productData['PRODUCT_ID'] ?? '';
            int quantity = ((productData['QUANTITY'] is int)
                    ? productData['QUANTITY']
                    : (productData['QUANTITY'] as num?)?.toInt()) ??
                0;

            if (productId.isNotEmpty && quantity > 0) {
              int totalLoadedQuantity = productStockMap[productId] ?? 0;
              int totalUnloadedQuantity =
                  unloadedProductStockMap[productId] ?? 0;
              int currentStock = totalLoadedQuantity - totalUnloadedQuantity;
              int incrementedStock = currentStock + quantity;

              print(
                  'Incrementing stock for $productId by $quantity. New stock: $incrementedStock');

              await db
                  .collection("STOCKS")
                  .doc(routeId)
                  .collection("PRODUCTS")
                  .doc(productId)
                  .update({"STOCK": FieldValue.increment(quantity)});
              session.trackUpdate('STOCKS', 'doc');
            }
          }
        }
      }

      print("Stock increment completed successfully");
    } catch (e) {
      print("Error while incrementing stock: $e");
    } finally {
      session.end();
    }
  }

  loopBuildingSection() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loopBuildingSection',
    );
    print("entered to collection");
    final query = await db.collection("CUSTOMERS").get();
    session.trackRead('CUSTOMERS', 'query', query.docs.length);

    if (query.docs.isNotEmpty) {
      HashMap<String, Object> newMap = HashMap();
      for (var element in query.docs) {
        Map<dynamic, dynamic> map = element.data();

        newMap["BUILDING_ID"] = map["BUILDING_ID"] ?? "";
        newMap["REGION"] = map["REGION"] ?? "";
        newMap["REGION_ID"] = map["REGION_ID"] ?? "";
        newMap["ROUTE"] = map["ROUTE_NUMBER"] ?? "";
        newMap["LOCATION"] = map["LOCATION"] ?? "";
        newMap["BUILDING_NAME"] = map["BUILDING_NAME"] ?? "";
        newMap["BUILDING_NUMBER"] = map["BUILDING_NUMBER"] ?? "";
        newMap["LATITUDE"] = 55.2708;
        newMap["LONGITUDE"] = 25.2048;
        newMap["BUILDING_STREET_NAME"] =
            'Sheikh Zayed Road, Al Khail Road, and Hessa Street';
        newMap["ADDED_BY"] = 'Admin';
        newMap["ADDED_DATE"] = DateTime.now();
        newMap["SECTION"] = map["SECTION"] ?? "";

        print("element .id  ${element.id}");
        try {
          if (map["BUILDING_ID"] != "") {
            await db
                .collection("BUILDINGS")
                .doc(map["BUILDING_ID"] ?? "")
                .set(newMap, SetOptions(merge: true));
            session.trackWrite('BUILDINGS', 'doc');
          }
        } catch (e) {
        } finally {
          session.end();
        }
      }
    }
  }

  /// go to driver function

  Future<String?> fetchActiveDriverNumber(
      String routeNumber, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchActiveDriverNumber',
    );
    final query = await db
        .collection("STAFF_DETAILS")
        .where("STAFF_REGION_ID", isEqualTo: regionId)
        .where("STATUS", isEqualTo: "ACTIVE")
        .where("STAFF_JOB_ROLE", isEqualTo: "Driver")
        .where("STAFF_ROUTE", arrayContains: routeNumber)
        .get();
    session.trackRead('STAFF_DETAILS', 'query', query.docs.length);
    session.end();

    if (query.docs.isNotEmpty) {
      Map<String, dynamic> map = query.docs.first.data();
      return map["STAFF_PHONE_NUMBER"];
    }

    return null;
  }

  Future<void> switchToDriver() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');
    String? phoneNumber = prefs.getString('phoneNumber');
    String? route = prefs.getString('route');
    String? region = prefs.getString('region');
    String? regionId = prefs.getString('regionId');
    String? jobRole = prefs.getString('job_role');
    String? section = prefs.getString('section');

    if (userId != null) await prefs.setString('SM_userId', userId);
    if (userName != null) await prefs.setString('SM_userName', userName);
    if (phoneNumber != null)
      await prefs.setString('SM_phoneNumber', phoneNumber);
    if (route != null) await prefs.setString('SM_route', route);
    if (region != null) await prefs.setString('SM_region', region);
    if (regionId != null) await prefs.setString('SM_regionId', regionId);
    if (jobRole != null) await prefs.setString('SM_job_role', jobRole);
    if (section != null) await prefs.setString('SM_section', section);
  }

  Future<Map<String, String?>> fetchSMSharedPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? smUserId = prefs.getString('SM_userId');
    String? smUserName = prefs.getString('SM_userName');
    String? smPhoneNumber = prefs.getString('SM_phoneNumber');
    String? smRoute = prefs.getString('SM_route');
    String? smRegion = prefs.getString('SM_region');
    String? smRegionId = prefs.getString('SM_regionId');
    String? smJobRole = prefs.getString('SM_job_role');
    String? smSection = prefs.getString('SM_section');

    return {
      'SM_userId': smUserId,
      'SM_userName': smUserName,
      'SM_phoneNumber': smPhoneNumber,
      'SM_route': smRoute,
      'SM_region': smRegion,
      'SM_regionId': smRegionId,
      'SM_job_role': smJobRole,
      'SM_section': smSection,
    };
  }

  Future<void> switchToSalesman() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? userId = prefs.getString('SM_userId');
    String? userName = prefs.getString('SM_userName');
    String? phoneNumber = prefs.getString('SM_phoneNumber');
    String? route = prefs.getString('SM_route');
    String? region = prefs.getString('SM_region');
    String? regionId = prefs.getString('SM_regionId');
    String? jobRole = prefs.getString('SM_job_role');
    String? section = prefs.getString('SM_section');

    if (userId != null) await prefs.setString('userId', userId);
    if (userName != null) await prefs.setString('userName', userName);
    if (phoneNumber != null) await prefs.setString('phoneNumber', phoneNumber);
    if (route != null) await prefs.setString('route', route);
    if (region != null) await prefs.setString('region', region);
    if (regionId != null) await prefs.setString('regionId', regionId);
    if (jobRole != null) await prefs.setString('job_role', jobRole);
    if (section != null) await prefs.setString('section', section);
  }

  List<CouponDetailsModel> couponsDataList = [];

  double? _cachedCoolerPrice;
  String? _cachedCoolerPriceRegion;

  Future<double> fetchCoolerPrice(String regionName) async {
    if (_cachedCoolerPrice != null && _cachedCoolerPriceRegion == regionName) {
      return _cachedCoolerPrice!;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCoolerPrice',
    );
    print("DEBUG: fetchCoolerPrice called for regionName: $regionName");
    try {
      final productDoc =
          await db.collection("PRODUCTS").doc("1774249286458").get();
      session.trackRead('PRODUCTS', 'query', 1);
      if (productDoc.exists) {
        final data = productDoc.data();
        print("DEBUG: Cooler Product Data found for ${productDoc.id}");
        if (data != null && data["PRODUCT_PRICE"] != null) {
          var priceMap = data["PRODUCT_PRICE"];

          // Try direct match
          if (priceMap[regionName] != null) {
            double price = (priceMap[regionName]["PRICE"] ?? 0).toDouble();
            print("DEBUG: Fetched price for region $regionName: $price");
            _cachedCoolerPrice = price;
            _cachedCoolerPriceRegion = regionName;
            return price;
          }

          // Fallback: search keys case-insensitively or with trim
          String normRegion = regionName.toLowerCase().trim();
          for (var key in priceMap.keys) {
            if (key.toString().toLowerCase().trim() == normRegion) {
              double price = (priceMap[key]["PRICE"] ?? 0).toDouble();
              print(
                  "DEBUG: Fetched price for region $key (matched from $regionName): $price");
              return price;
            }
          }
          print(
              "DEBUG: Price for region $regionName not found in product data. Available keys: ${priceMap.keys}");
        } else {
          print("DEBUG: PRODUCT_PRICE null or not found in product data");
        }
      } else {
        print("DEBUG: Cooler product document 1774249286458 does not exist");
      }
    } catch (e) {
      print("DEBUG: Error fetching cooler price: $e");
    } finally {
      session.end();
    }
    return 0.0;
  }

  fetchCoupons(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCoupons',
    );
    print(regionId);
    print("regionId");
    couponsDataList.clear();
    coolerCouponIds.clear();
    final query = await db
        .collection("COUPONS")
        .where("REGION_ID", isEqualTo: regionId)
        .get();
    session.trackRead('COUPONS', 'query', query.docs.length);

    if (query.docs.isNotEmpty) {
      print("askaksdkdkdk");
      couponsDataList.clear();
      print("couponcalled22222222222");

      for (var element in query.docs) {
        Map<dynamic, dynamic> map = element.data();
        String couponName = map["NAME"] ?? "";
        double couponPrice = (map["COUPON_PRICE"] ?? 0).toDouble();
        String currentRegionName = map["REGION"]?.toString() ?? "";

        if (currentRegionName.isEmpty) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          currentRegionName = prefs.getString('region') ?? "";
        }

        print(
            "DEBUG: Processing coupon: $couponName, Initial Price: $couponPrice, RegionName: $currentRegionName");

        final Map<String, dynamic> couponProductsMap =
            Map<String, dynamic>.from(map['COUPON_PRODUCTS'] ?? {});

        if ((couponName.toLowerCase().contains("cooler") ||
                hasCoolerProductInCoupon(couponProductsMap)) &&
            couponPrice == 0) {
          print(
              "DEBUG: Cooler coupon detected with 0 price, fetching correct price for $currentRegionName...");
          couponPrice = await fetchCoolerPrice(currentRegionName);
        }

        final String couponId = map["COUPON_ID"] ?? "";
        if (hasCoolerProductInCoupon(couponProductsMap) &&
            couponId.isNotEmpty) {
          coolerCouponIds.add(couponId);
        }

        final num rawIndex =
            map["INDEX"] ?? map["INDEX_NUMBER"] ?? map["SORT_INDEX"] ?? 999;
        final int indexVal = rawIndex is num
            ? rawIndex.toInt()
            : int.tryParse(rawIndex.toString()) ?? 999;

        couponsDataList.add(CouponDetailsModel(
          couponId,
          map["COUPON_IMAGE"] ?? "",
          couponName,
          map["SYMBOL"] ?? "",
          map["REGION"] ?? "",
          map["REGION_ID"] ?? "",
          map["DESCRIPTION"] ?? "",
          false,
          couponPrice,
          map["COUPON_OFFER_PRICE"] ?? 0,
          map["BOTTLE_COUNT"] ?? 0,
          map["LEAF_COUNT"] ?? 0,
          map["STOCK"] ?? 0,
          map["COUPON_LEAF_CALCULATION_PRICE"] ?? 0,
          map["SERIAL_NUMBER"] ?? '',
          couponProducts: couponProductsMap,
          index: indexVal,
        ));
      }
      couponsDataList.sort((a, b) => a.index.compareTo(b.index));
      print("couponsDataList.map((e) => e.couponName");

      notifyListeners();
    }
    session.end();
  }

  // Future<void> fetchCouponsStaff(String salesmanId) async {
  //   print("fetchCouponsStaff called for salesmanId: $salesmanId");
  //   couponsDataList.clear();
  //   notifyListeners();
  //
  //   try {
  //     final stockQuery = await db
  //         .collection("STOCKS")
  //         .doc(salesmanId)
  //         .collection("PRODUCTS")
  //         .get();
  //
  //     if (stockQuery.docs.isNotEmpty) {
  //       couponsDataList.clear();
  //
  //       for (var stockDoc in stockQuery.docs) {
  //         Map<dynamic, dynamic> map = stockDoc.data();
  //
  //         if (map["COUPON_ID"] != null &&
  //             map["COUPON_ID"].toString().isNotEmpty) {
  //           couponsDataList.add(CouponDetailsModel(
  //             map["COUPON_ID"] ?? "",
  //             map["COUPON_IMAGE"] ?? "",
  //             map["NAME"] ?? "",
  //             mapn["SYMBOL"] ?? "",
  //             map["REGION"] ?? "",
  //             map["REGION_ID"] ?? "",
  //             map["DESCRIPTION"] ?? "",
  //             false,
  //             map["COUPON_PRICE"] ?? 0,
  //             map["COUPON_OFFER_PRICE"] ?? 0,
  //             map["BOTTLE_COUNT"] ?? 0,
  //             map["LEAF_COUNT"] ?? 0,
  //             map["STOCK"] ?? 0,
  //             map["COUPON_LEAF_CALCULATION_PRICE"] ?? 0,
  //             map["SERIAL_NUMBER"] ?? '',
  //           ));
  //         }
  //       }
  //
  //       notifyListeners();
  //     }
  //   } catch (e) {
  //     print("Error fetching salesman coupons: $e");
  //   }
  // }

  Future<void> fetchCouponsStaff(String salesmanId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponsStaff',
    );
    print("fetchCouponsStaff called for salesmanId: $salesmanId");
    couponsDataList.clear();
    coolerCouponIds.clear();
    notifyListeners();

    try {
      final stockQuery = await db
          .collection("STOCKS")
          .doc(salesmanId)
          .collection("PRODUCTS")
          .get();

      Map<String, int> couponIndexMap = {};

      if (stockQuery.docs.isNotEmpty) {
        final Set<String> stockCouponIds = {};
        for (var stockDoc in stockQuery.docs) {
          Map<dynamic, dynamic> map = stockDoc.data();
          final String cId = (map["COUPON_ID"] ?? "").toString();
          if (cId.isNotEmpty) {
            stockCouponIds.add(cId);
          }
        }

        if (stockCouponIds.isNotEmpty) {
          try {
            final idsList = stockCouponIds.toList();
            for (var i = 0; i < idsList.length; i += 30) {
              final batch = idsList.sublist(
                  i, i + 30 > idsList.length ? idsList.length : i + 30);
              var masterCouponsSnap = await db
                  .collection("COUPONS")
                  .where("COUPON_ID", whereIn: batch)
                  .get();
              if (masterCouponsSnap.docs.isEmpty) {
                masterCouponsSnap = await db
                    .collection("COUPONS")
                    .where(FieldPath.documentId, whereIn: batch)
                    .get();
              }
              for (var cDoc in masterCouponsSnap.docs) {
                final cData = cDoc.data();
                final cId = (cData["COUPON_ID"] ?? cDoc.id).toString();
                final rawIdx = cData["INDEX"] ??
                    cData["INDEX_NUMBER"] ??
                    cData["SORT_INDEX"];
                if (cId.isNotEmpty && rawIdx != null) {
                  final int idxVal = rawIdx is num
                      ? rawIdx.toInt()
                      : (rawIdx is String ? int.tryParse(rawIdx) ?? 999 : 999);
                  couponIndexMap[cId] = idxVal;
                  couponIndexMap[cDoc.id] = idxVal;
                }
              }
            }
          } catch (err) {
            print("Error fetching master coupons for index mapping: $err");
          }
        }
        print("hiiii");
        print("hiiii11111111111111111111111");
        print("couponcalled11111111111");
        for (var stockDoc in stockQuery.docs) {
          Map<dynamic, dynamic> map = stockDoc.data();

          if (map["COUPON_ID"] != null &&
              map["COUPON_ID"].toString().isNotEmpty) {
            String couponName = map["NAME"] ?? "";
            double couponPrice = (map["COUPON_PRICE"] ?? 0).toDouble();
            String regionName = map["REGION"]?.toString() ?? "";

            print(
                "DEBUG STAFF: Processing coupon: $couponName, Initial Price: $couponPrice, RegionName: $regionName");

            final Map<String, dynamic> couponProductsMap =
                Map<String, dynamic>.from(map['COUPON_PRODUCTS'] ?? {});

            if ((couponName.toLowerCase().contains("cooler") ||
                    hasCoolerProductInCoupon(couponProductsMap)) &&
                couponPrice == 0) {
              if (regionName.isEmpty ||
                  RegExp(r'^[0-9]+$').hasMatch(regionName)) {
                print(
                    "DEBUG STAFF: Region name is missing or is an ID ($regionName), fetching from prefs...");
                SharedPreferences prefs = await SharedPreferences.getInstance();
                regionName = prefs.getString('region') ?? "";
                print("DEBUG STAFF: Region from prefs: $regionName");
              }
              if (regionName.isNotEmpty) {
                couponPrice = await fetchCoolerPrice(regionName);
              } else {
                print(
                    "DEBUG STAFF: Region name still empty, cannot fetch cooler price");
              }
            }
            print(couponPrice);
            print("couponPrice");

            final String couponId = map["COUPON_ID"] ?? "";
            if (hasCoolerProductInCoupon(couponProductsMap) &&
                couponId.isNotEmpty) {
              coolerCouponIds.add(couponId);
            }

            final num? rawIndex =
                map["INDEX"] ?? map["INDEX_NUMBER"] ?? map["SORT_INDEX"];
            int indexVal = 999;
            if (couponId.isNotEmpty && couponIndexMap.containsKey(couponId)) {
              indexVal = couponIndexMap[couponId]!;
            } else if (rawIndex != null) {
              indexVal = rawIndex is num
                  ? rawIndex.toInt()
                  : (rawIndex is String
                      ? int.tryParse(rawIndex.toString()) ?? 999
                      : 999);
            }

            couponsDataList.add(CouponDetailsModel(
              couponId,
              map["COUPON_IMAGE"] ?? "",
              couponName,
              map["SYMBOL"] ?? "",
              map["REGION"] ?? "",
              map["REGION_ID"] ?? "",
              map["DESCRIPTION"] ?? "",
              false,
              couponPrice,
              map["COUPON_OFFER_PRICE"] ?? 0,
              map["BOTTLE_COUNT"] ?? 0,
              map["LEAF_COUNT"] ?? 0,
              map["STOCK"] ?? 0,
              map["COUPON_LEAF_CALCULATION_PRICE"] ?? 0,
              map["SERIAL_NUMBER"] ?? '',
              couponProducts: couponProductsMap,
              index: indexVal,
            ));
          }
        }
        couponsDataList.sort((a, b) => a.index.compareTo(b.index));
        print(couponsDataList.map((e) => e.couponName));
        print("joooad");
        notifyListeners();
      }
    } catch (e) {
      print("Error fetching salesman coupons: $e");
    } finally {
      session.end();
    }
  }

  String dailyClosingStatus = "";
  fetchDailyClosingStatus(String regionId, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDailyClosingStatus',
    );
    dailyClosingStatus = "";
    final now = DateTime.now();
    final firstDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
    final endDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

    final query = await db
        .collection("DAILY_CLOSING")
        .where("APPROVED_BY_REGION_ID", isEqualTo: regionId)
        .where("APPROVED_ROUTE_NUMBER", isEqualTo: routeNumber)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        // .limit(1)
        .get();
    session.trackRead('DAILY_CLOSING', 'query', query.docs.length);
    if (query.docs.isNotEmpty) {
      Map<dynamic, dynamic> map = query.docs.first.data();
      dailyClosingStatus = map["STATUS "] ?? "";
      notifyListeners();
    }
    session.end();
  }

  num totalSold = 0;
  Future<void> fetchDashboardData(
      String regionId, String routeNumber, String staffId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDashboardData',
    );
    totalSold = 0;
    notifyListeners();

    final DateTime now = DateTime.now();
    final DateTime startOfToday = DateTime(now.year, now.month, now.day);
    final DateTime startOfTomorrow = startOfToday.add(const Duration(days: 1));
    String startDate =
        "${startOfToday.year}-${startOfToday.month.toString().padLeft(2, '0')}-${startOfToday.day.toString().padLeft(2, '0')} 00:00:00";
    String endDate =
        "${startOfTomorrow.year}-${startOfTomorrow.month.toString().padLeft(2, '0')}-${startOfTomorrow.day.toString().padLeft(2, '0')} 00:00:00";

    try {
      final futures = await Future.wait([
        /// Sold bottles
        db
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('ADDED_BY_ID', isEqualTo: staffId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThan: endDate)
            .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
            .get(),

        ///FOC bottles
        db
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('ADDED_BY_ID', isEqualTo: staffId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThan: endDate)
            .aggregate(sum('FOC_BOTTLES'))
            .get(),

        ///FOC bottles
        db
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('ADDED_BY_ID', isEqualTo: staffId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThan: endDate)
            .aggregate(sum('M_FOC_BOTTLES'))
            .get(),
      ]);

      final num sold = futures[0].getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
      final num foc = futures[1].getSum('FOC_BOTTLES') ?? 0;

      final num mfoc = futures[2].getSum('M_FOC_BOTTLES') ?? 0;

      session.trackRead('BILLS', 'query', 3);

      totalSold = sold + foc + mfoc;
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching dashboard data: $e');
    } finally {
      session.end();
    }
  }

  List<CouponPurchaseModel> selectedCustomerCoupons = [];

  void selectCoupon(String couponId) {
    selectedPaymentTypes.clear();

    for (var coupon in couponsDataList) {
      if (coupon.couponId == couponId) {
        coupon.isSelected = !coupon.isSelected; // Toggle selection
        coupon.selectedQuantity =
            coupon.isSelected ? 1 : 0; // Initialize quantity

        // Add/remove from customerCouponList as customer coupon
        if (coupon.isSelected) {
          couponControllers[couponId] ??= TextEditingController(text: '0');
          couponControllers[couponId]?.text = '1';

          final alreadyExists = selectedCustomerCoupons.any(
            (c) => c.couponId == coupon.couponId && c.isCustomerCoupon,
          );
          if (!alreadyExists) {
            selectedCustomerCoupons.add(
              CouponPurchaseModel(
                id: coupon.couponId,
                couponId: coupon.couponId,
                couponName: coupon.couponName,
                price: coupon.couponPrice.toDouble(),
                leafCount: coupon.leafCount.toInt(),
                leafCalculationPrice:
                    coupon.couponLeafCalculationPrice.toDouble(),
                usedLeafCount: 0,
                isCustomerCoupon: true,
                totalLeaf: coupon.leafCount.toInt(),
                currentStock: coupon.leafCount.toInt(),
                selectedQuantity: 1, // Initialize quantity
              ),
            );
          }
        } else {
          selectedCustomerCoupons.removeWhere(
            (c) => c.couponId == coupon.couponId && c.isCustomerCoupon,
          );
          couponControllers[coupon.couponId]?.text = '0';
        }

        break;
      }
    }
    if (selectedCoupons.isNotEmpty) {
      selectedCoupons.clear();
      paymentControllers["Coupon"]?.clear();
      numberOfCoupons = 0;
    }

    notifyListeners();
  }

  void incrementSalesCouponQuantity(String couponId,
      [CustomerDetailsModel? customerData]) {
    for (var coupon in couponsDataList) {
      if (coupon.couponId == couponId) {
        if (coupon.selectedQuantity < coupon.stock) {
          coupon.selectedQuantity++;
          // Also update selectedCustomerCoupons if it exists there
          final index =
              selectedCustomerCoupons.indexWhere((c) => c.couponId == couponId);
          if (index != -1) {
            final existing = selectedCustomerCoupons[index];
            selectedCustomerCoupons[index] = CouponPurchaseModel(
              id: existing.id,
              couponId: existing.couponId,
              couponName: existing.couponName,
              price: existing.price,
              leafCount: existing.leafCount,
              leafCalculationPrice: existing.leafCalculationPrice,
              usedLeafCount: existing.usedLeafCount,
              isCustomerCoupon: existing.isCustomerCoupon,
              totalLeaf: existing.totalLeaf,
              currentStock: existing.currentStock,
              selectedQuantity: existing.selectedQuantity + 1,
            );
          }
          if (customerData != null) {
            salesDetailsGrandTotalSum(customerData);
          }
          notifyListeners();
        }
        break;
      }
    }
  }

  void decrementSalesCouponQuantity(String couponId,
      [CustomerDetailsModel? customerData]) {
    for (var coupon in couponsDataList) {
      if (coupon.couponId == couponId) {
        if (coupon.selectedQuantity > 1) {
          coupon.selectedQuantity--;
          // Also update selectedCustomerCoupons if it exists there
          final index =
              selectedCustomerCoupons.indexWhere((c) => c.couponId == couponId);
          if (index != -1) {
            final existing = selectedCustomerCoupons[index];
            selectedCustomerCoupons[index] = CouponPurchaseModel(
              id: existing.id,
              couponId: existing.couponId,
              couponName: existing.couponName,
              price: existing.price,
              leafCount: existing.leafCount,
              leafCalculationPrice: existing.leafCalculationPrice,
              usedLeafCount: existing.usedLeafCount,
              isCustomerCoupon: existing.isCustomerCoupon,
              totalLeaf: existing.totalLeaf,
              currentStock: existing.currentStock,
              selectedQuantity: existing.selectedQuantity - 1,
            );
          }
          if (customerData != null) {
            salesDetailsGrandTotalSum(customerData);
          }
          notifyListeners();
        } else if (coupon.selectedQuantity == 1) {
          // Deselect if quantity reaches 0 (or stays 1 and user clicks again, but here it's decrement buttons)
          // For now let's just keep it at 1 or use selectCoupon to toggle off.
        }
        break;
      }
    }
  }

  void clearCoupon() {
    if (selectedCoupons.isNotEmpty) {
      selectedCoupons.clear(); // Remove all selected coupons
      paymentControllers["Coupon"]?.clear(); // Clear coupon field
      numberOfCoupons = 0; // reset internal count if used
    }
  }

  /// fetch credit Amount..........
  // double totalCreditAmount = 0.0;
  // bool isLoadingCreditAmount = false;
  // Future<void> fetchCreditAmount(String staffId) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchCreditAmount',
  //   );
  //   print("Fetching credit amount for staffId: $staffId");
  //   isLoadingCreditAmount = true;
  //   notifyListeners();
  //
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? regionId = prefs.getString('regionId');
  //
  //   totalCreditAmount = 0.0;
  //
  //   try {
  //     /// -------- Pendings from CASHIER_SETTLEMENT --------
  //     final pendingQuery = await db
  //         .collection('CASHIER_SETTLEMENT')
  //         .where('REGION_ID', isEqualTo: regionId)
  //         .where('STAFF_ID', isEqualTo: staffId)
  //         .aggregate(sum('PENDING_AMOUNT'))
  //         .get();
  //     session.trackRead('CASHIER_SETTLEMENT', 'query', 1);
  //
  //     double pendingAmount =
  //         (pendingQuery.getSum('PENDING_AMOUNT') ?? 0).toDouble();
  //
  //     print("Pending Amount: $pendingAmount");
  //
  //     /// -------- Received from CREDIT_SETTLEMENT --------
  //     final receivedQuery = await db
  //         .collection('CREDIT_SETTLEMENT')
  //         .where('REGION_ID', isEqualTo: regionId)
  //         .where('STAFF_ID', isEqualTo: staffId)
  //         .aggregate(sum('RECEIVED_AMOUNT'))
  //         .get();
  //     session.trackRead('CREDIT_SETTLEMENT', 'query', 1);
  //
  //     double receivedAmount =
  //         (receivedQuery.getSum('RECEIVED_AMOUNT') ?? 0).toDouble();
  //
  //     print("Received Amount: $receivedAmount");
  //
  //     final shortageTakenQuery = await db
  //         .collection('CASHIER_SETTLEMENT')
  //         .where('STAFF_ID', isEqualTo: staffId)
  //         .aggregate(sum('SHORTAGE_TAKEN_FROM_EXCESS'))
  //         .get();
  //     session.trackRead('CASHIER_SETTLEMENT', 'query', 1);
  //
  //     double shortageTakenAmount =
  //         (shortageTakenQuery.getSum('SHORTAGE_TAKEN_FROM_EXCESS') ?? 0)
  //             .toDouble();
  //
  //     print("Shortage Taken Amount: $shortageTakenAmount");
  //
  //     /// -------- Final Credit (Pending - Received) -------
  //     totalCreditAmount =
  //         pendingAmount - (receivedAmount + shortageTakenAmount);
  //     print("Final Credit Balance: $totalCreditAmount");
  //   } catch (e) {
  //     print("Error fetching credit amount: $e");
  //   } finally {
  //     isLoadingCreditAmount = false;
  //     notifyListeners();
  //     session.end();
  //   }
  // }
  /// fetch credit Amount..........
  double totalCreditAmount = 0.0;
  bool isLoadingCreditAmount = false;

  Future<void> fetchCreditAmount(String staffId) async {
    print("Fetching credit amount for staffId: $staffId");
    isLoadingCreditAmount = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');

    totalCreditAmount = 0.0;

    try {
      final response = await http.post(
        Uri.parse("$backendUrl/api/fetch-credit-amount"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "staffId": staffId,
          "regionId": regionId,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception("Server error ${response.statusCode}: ${response.body}");
      }

      final data = jsonDecode(response.body);

      totalCreditAmount = (data['totalCreditAmount'] ?? 0).toDouble();

      print("Final Credit Balance: $totalCreditAmount");
    } catch (e) {
      print("Error fetching credit amount: $e");
    } finally {
      isLoadingCreditAmount = false;
      notifyListeners();
    }
  }
  double totalCreditPaidAmount = 0.0;
  Future<void> fetchTotalPaidCreditAmount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTotalPaidCreditAmount',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    String? staffId = prefs.getString('userId');
    String? routeNo = prefs.getString('route');

    print('$regionId $routeNo DAAATAAA');
    totalCreditPaidAmount = 0.0;

    try {
      final totalBottleQuery = db
          .collection('CREDIT_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver']);

      final aggregateQuery = totalBottleQuery
          .aggregate(sum('RECEIVED_AMOUNT')); // Correct aggregation syntax

      final snapshot =
          await aggregateQuery.get(); // Get the AggregateQuerySnapshot
      session.trackRead('CREDIT_SETTLEMENT', 'query', 1);

      totalCreditPaidAmount = snapshot.getSum('RECEIVED_AMOUNT') ??
          0.0; // Use getSum to retrieve the sum

      print("Total Credit Amount: $totalCreditPaidAmount");
    } catch (e) {
      print("Error fetching credit amount: $e");
      totalCreditPaidAmount = 0.0; // Reset on error
    } finally {
      session.end();
    }

    notifyListeners();
  }

  bool shouldShowInvoice() {
    final extraAgreementItems = getSelectedExtraAgreementItems();
    // print("🟡 extraAgreementItems count: ${extraAgreementItems.length}");
    // for (var e in extraAgreementItems) {
    //   print("🟡   item: ${e.productName}, plans: ${e.plans}, salesCount: ${e.salesCount}");
    // }
    // print("🟡 dsrSaleCount: $dsrSaleCount");
    // print("🟡 extraFiveGallonFacilityQty: $extraFiveGallonFacilityQty");
    // print("🟡 extraFiveGallonDepositQty: $extraFiveGallonDepositQty");
    String cash = paymentControllers['Cash']?.text ?? '0';
    double cashTotal = cash.trim().isEmpty ? 0.0 : double.parse(cash);

    String card = paymentControllers['Card']?.text ?? '0';
    double cardTotal = card.trim().isEmpty ? 0.0 : double.parse(card);

    final hasExtraConditions = extraFiveGallonDepositQty != 0 ||
        (extraFiveGallonFacilityQty != 0 && extraFiveGallonDepositQty != 0) ||
        (extraAgreementItems.isNotEmpty ||
                extraAgreementItems
                    .any((e) => e.isSelected && e.salesCount != 0)) &&
            !extraAgreementItems.any((e) =>
                (e.plans == "Sale" || e.plans == "Facility") &&
                e.salesCount > 0);
    final isMismatch = extraFiveGallonTotalPrice != (cashTotal + cardTotal);

    final baseCondition = dsrSaleCount > 0 ||
        getSelectedProductsItems().isNotEmpty ||
        couponsDataList.any((item) => item.isSelected) ||
        getSelectedExtraAgreementItems().any((item) => item.plans == "Sale") ||
        getSelectedExtraAgreementItems()
            .any((item) => item.plans == "Facility") ||
        fiveGallonLostFacility > 0;

    // If hasExtraConditions → isMismatch must also be true
    // If NOT hasExtraConditions → just use baseCondition as-is
    // return baseCondition;
    final hasFacilityOnlyExtra = extraAgreementItems
            .any((e) => e.plans == "Facility" && e.salesCount > 0) &&
        !extraAgreementItems.any((e) => e.plans == "Sale" && e.salesCount > 0);

    if (hasFacilityOnlyExtra) return true;
    if (isCoolerAdded) return true; // Force invoice visibility for cooler sales
    return baseCondition && (!hasExtraConditions || isMismatch);
  }

  bool shouldShowInvoiceForSaleCompleted(
      List<SummaryDetailsModel> summaryList) {
    return summaryList.any((summary) =>
        summary.filledfivegallonbottle > 0 ||
        summary.products.values.any((item) =>
            (item.productCategory == "Accessories" && item.plans == "Sale") ||
            item.productCategory == "Pet Bottles") ||
        (summary.agreementType == "LOST") ||
        summary.couponDataList.values.isNotEmpty);
  }

  /// phone order rescheduled function
  String rescheduleSelectDate = "";
  DateTime? rescheduleSelectDatetime;
  TextEditingController rescheduleRemarkCt = TextEditingController();
  String? rescheduleSelectedReason;

  rescheduleDateSelected(String pickedDate) {
    rescheduleSelectDate = pickedDate;
    notifyListeners();
  }

  clearRescheduleCt() {
    rescheduleSelectDate = "";
    rescheduleSelectDatetime = null;
    rescheduleRemarkCt.clear();
    rescheduleSelectedReason = null;
    notifyListeners();
  }

  Future<void> addRescheduledData(String orderId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addRescheduledData',
    );
    final prefs = await SharedPreferences.getInstance();
    String? jobRole = prefs.getString('job_role');
    String? userId = prefs.getString('userId');
    String? userName = prefs.getString('userName');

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

    try {
      final Map<String, dynamic> data = {
        "ORDER_STATUS": "Rescheduled",
        "PHONE_ORDER_STATUS": "Rescheduled",
        "PHONE_ORDER_DELIVERY_DATE": rescheduleSelectDatetime,
        "PHONE_ORDER_RESCHEDULED_DATE_TIME": rescheduleSelectDatetime,
        "PHONE_ORDER_RESCHEDULED_DATE":
            outputDateFormat.format(rescheduleSelectDatetime!),
        "DELIVERY_DATE": outputDateFormat.format(rescheduleSelectDatetime!),
        "RESCHEDULED_DATE_MILLI":
            rescheduleSelectDatetime!.millisecondsSinceEpoch,
        "RESCHEDULED_MESSAGE": rescheduleRemarkCt.text.trim(),
        "RESCHEDULED_REMARK": rescheduleRemarkCt.text.trim(),
        "RESCHEDULED_REASON": rescheduleRemarkCt.text.trim(),
        "REMARKS": rescheduleRemarkCt.text.trim(),
        "RESCHEDULED_BY_ID": userId,
        "RESCHEDULED_BY_DESIGNATION": jobRole,
        "RESCHEDULED_BY_NAME": userName,
        "RESCHEDULED_BY_DATE": addedDate,
        "UPDATED_AT": FieldValue.serverTimestamp(),
        "UPDATED_BY_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
      };

      // --- Update PHONE_ORDERS ---
      await db
          .collection("PHONE_ORDERS")
          .doc(orderId)
          .set(data, SetOptions(merge: true));
      session.trackWrite('PHONE_ORDERS', 'doc');

      // --- Add entry to ORDER_STATUS_HISTORY ---
      await db
          .collection("PHONE_ORDERS")
          .doc(orderId)
          .collection("ORDER_STATUS_HISTORY")
          .add({
        "STATUS": "Rescheduled",
        "REMARKS": rescheduleRemarkCt.text.trim(),
        "ADDED_BY": userId,
        "ADDED_BY_DATE": DateTime.now(),
        "ADDED_BY_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
      });

      // --- Safe update for CUSTOMER_LOGS ---
      final customerLogDoc = db.collection("CUSTOMER_LOGS").doc(orderId);
      final customerLogSnap = await customerLogDoc.get();
      session.trackRead('CUSTOMER_LOGS', 'query', 1);
      if (customerLogSnap.exists) {
        await customerLogDoc.set(data, SetOptions(merge: true));
        session.trackWrite('CUSTOMER_LOGS', 'doc');
      }

      // --- Safe update for CUSTOMER_CARE_LOGS ---
      final customerCareDoc = db.collection("CUSTOMER_CARE_LOGS").doc(orderId);
      final customerCareSnap = await customerCareDoc.get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);
      if (customerCareSnap.exists) {
        await customerCareDoc.set(data, SetOptions(merge: true));
        session.trackWrite('CUSTOMER_CARE_LOGS', 'doc');
      }
    } catch (e) {
      print("Error updating rescheduled data: $e");
    } finally {
      session.end();
    }
  }

  void showRescheduledDialog(BuildContext context, String orderId) {
    fetchRescheduleRemarks();
    rescheduleSelectedReason = null;
    rescheduleRemarkCt.clear();

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Select Rescheduled Date',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date Picker Section
                  Consumer<SalesManProvider>(
                      builder: (context, salesManPro, child) {
                    return InkWell(
                      onTap: () async {
                        salesManPro.selectDateDialogue(
                          context: context,
                          lastDate: DateTime(2100),
                          firstDate: DateTime.now().add(const Duration(days: 1)),
                          initialDate:
                              DateTime.now().add(const Duration(days: 1)),
                          iconColor: blue3F9D,
                          onDateSelected: (DateTime selectedDate) {
                            salesManPro.rescheduleSelectDatetime = selectedDate;
                            String dateFormat =
                                DateFormat('dd-MM-yyyy').format(selectedDate);
                            salesManPro.rescheduleDateSelected(dateFormat);
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 15, horizontal: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              salesManPro.rescheduleSelectDate.isEmpty
                                  ? 'Select Date'
                                  : salesManPro.rescheduleSelectDate,
                              style: TextStyle(
                                color: salesManPro.rescheduleSelectDate.isEmpty
                                    ? Colors.grey
                                    : Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 17),

                  // Remark Header
                  Row(
                    children: [
                      Text(
                        "Remark",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF344054),
                        ),
                      ),
                      const Text(
                        " *",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Remark Dropdown Section
                  Consumer<SalesManProvider>(
                    builder: (context, salesmanPro, child) {
                      if (salesmanPro.isRescheduleRemarksLoading &&
                          salesmanPro.rescheduleRemarkOptions.isEmpty) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: blue3F9D,
                              ),
                            ),
                          ),
                        );
                      }
                      final reasons = salesmanPro.rescheduleRemarkOptions;
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            itemHeight: null,
                            value: (salesmanPro.rescheduleSelectedReason !=
                                        null &&
                                    reasons.contains(
                                        salesmanPro.rescheduleSelectedReason))
                                ? salesmanPro.rescheduleSelectedReason
                                : null,
                            hint: Text(
                              "Select a reason...",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                            icon: const Icon(
                              Icons.keyboard_arrow_down,
                              color: grey5454,
                            ),
                            selectedItemBuilder: (BuildContext context) {
                              return reasons.map((String reason) {
                                return Container(
                                  alignment: Alignment.centerLeft,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  child: Text(
                                    reason,
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: Colors.black,
                                    ),
                                    softWrap: true,
                                  ),
                                );
                              }).toList();
                            },
                            items: reasons.map((String reason) {
                              return DropdownMenuItem<String>(
                                value: reason,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  child: Text(
                                    reason,
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: Colors.black,
                                    ),
                                    softWrap: true,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              salesmanPro.rescheduleSelectedReason = newValue;
                              if (newValue?.toLowerCase() != "other") {
                                salesmanPro.rescheduleRemarkCt.clear();
                              }
                              salesmanPro.notifyListeners();
                            },
                          ),
                        ),
                      );
                    },
                  ),

                  // Other Custom Reason TextField
                  Consumer<SalesManProvider>(
                    builder: (context, salesmanPro, child) {
                      if (salesmanPro.rescheduleSelectedReason?.toLowerCase() !=
                          "other") {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: TextFormField(
                          controller: salesmanPro.rescheduleRemarkCt,
                          keyboardType: TextInputType.multiline,
                          minLines: 3,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            fillColor: whiteFFFF,
                            filled: true,
                            border: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(color: blue3F9D),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            hintText: 'Enter remarks...',
                            hintStyle: const TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          maxLines: 4,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            // Cancel Button
            Container(
              margin: const EdgeInsets.only(right: 8),
              height: 40,
              width: 95,
              decoration: BoxDecoration(
                border: Border.all(color: blue3F9D),
                borderRadius: BorderRadius.circular(
                  10,
                ),
              ),
              child: TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(
                  'Cancel',
                  style: GoogleFonts.poppins(
                    color: blue3F9D,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            // Save Button
            Consumer<SalesManProvider>(builder: (context, salesmanPro, child) {
              return Container(
                height: 40,
                width: 100,
                decoration: BoxDecoration(
                  color: blue3F9D,
                  border: Border.all(color: blue3F9D),
                  borderRadius: BorderRadius.circular(
                    10,
                  ),
                ),
                child: TextButton(
                  onPressed: () {
                    if (salesmanPro.rescheduleSelectDatetime == null) {
                      showSnackbar(context, "Please select rescheduled date");
                      return;
                    }
                    if (salesmanPro.rescheduleSelectedReason == null ||
                        salesmanPro.rescheduleSelectedReason!.isEmpty) {
                      showSnackbar(context, "Please select a remark");
                      return;
                    }
                    if (salesmanPro.rescheduleSelectedReason!.toLowerCase() ==
                        "other") {
                      if (salesmanPro.rescheduleRemarkCt.text.trim().isEmpty) {
                        showSnackbar(context, "Please enter the reason");
                        return;
                      }
                    } else {
                      salesmanPro.rescheduleRemarkCt.text =
                          salesmanPro.rescheduleSelectedReason!;
                    }

                    salesmanPro.addRescheduledData(orderId);
                    salesmanPro.addToCustomerOrders(orderId, "Rescheduled", '');
                    Navigator.of(dialogContext).pop();
                    Navigator.of(dialogContext).pop();
                    Navigator.of(dialogContext).pop();
                  },
                  child: Text(
                    'Save',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }

  addToCustomerOrders(String key, String from, String billId) async {
    try {
      HashMap<String, Object> orderMap = HashMap();
      final now = Timestamp.fromDate(DateTime.now());

      if (from == "Rescheduled") {
        orderMap["RESCHEDULED_DATE"] = now;
        orderMap["ORDER_STATUS"] = "Rescheduled";
      } else if (from == "cancelled") {
        orderMap["CANCELLED_DATE"] = now;
        orderMap["ORDER_STATUS"] = "CANCELLED";
        orderMap["PAYMENT_TYPE"] =
            selectedPaymentTypes.isEmpty ? ["CASH"] : selectedPaymentTypes;
      } else {
        orderMap["COMPLETED_DATE"] = now;
        orderMap["ORDER_STATUS"] = "COMPLETED";
        orderMap["BILL_ID"] = billId;
        orderMap["PAYMENT_TYPE"] =
            selectedPaymentTypes.isEmpty ? ["CASH"] : selectedPaymentTypes;
      }

      await db
          .collection("ORDERS")
          .doc(key)
          .set(orderMap, SetOptions(merge: true));
      notifyListeners();
    } catch (e) {
      debugPrint("failed to add to orders :$e");
      notifyListeners();
    }
  }

  /// route pending tasks
  List<TicketModelSm> ticketPendingTasks = [];
  // Future<void> fetchAssignedPendingTasks(String regionId, String routeNumber,
  //     String fromWhere, String userId)
  // async {
  //   print("userIdddddd"+userId);
  //   print("routenumber"+routeNumber);
  //   print("regionIdd"+regionId);
  //   ticketPendingTasks.clear();
  //
  //   QuerySnapshot<Map<String, dynamic>> querySnapshot;
  //
  //   if (fromWhere == "SALESMAN") {
  //     querySnapshot = await db
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where("CALL_TYPE", whereIn: [
  //           "TICKET",
  //           "SHIFT_LOCATION",
  //           "OTHERCALL",
  //           "PRODUCT RETURN",
  //         "Replacement",
  //       "LostAdjustment",
  //       "CancelAgreement",
  //       "LostAgreement",
  //
  //     ])
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
  //         .where("CALLED_STATUS", isEqualTo: "Pending")
  //         .get();
  //   } else {
  //     querySnapshot = await db
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where("CALL_TYPE", whereIn: [
  //       "TICKET",
  //       "SHIFT_LOCATION",
  //       "OTHERCALL",
  //       "PRODUCT RETURN",
  //       "Replacement",
  //       "LostAdjustment",
  //       "CancelAgreement",
  //       "LostAgreement",
  //       "TICKET",
  //       "NEW CUSTOMER",
  //       "NEW_CONNECTION",
  //       "ENQUIRY",
  //
  //     ])
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where('ASSIGNED_EXECUTIVE_STAFF_ID', arrayContains: userId)
  //         .where("CALLED_STATUS", isEqualTo: "Pending")
  //         .get();
  //   }
  //
  //   if (querySnapshot.docs.isNotEmpty) {
  //     ticketPendingTasks.clear();
  //     for (var doc in querySnapshot.docs) {
  //       ticketPendingTasks.add(
  //         TicketModelSm.fromMap(doc.data(), doc.id),
  //       );
  //     }
  //     notifyListeners();
  //   }
  // }
  DateTime? selectedTaskDate;

  Future<void> selectTaskFilterDate({
    required BuildContext context,
    required String regionId,
    required String routeNumber,
    required String fromWhere,
    required String userId,
    String status = "Pending",
    DateTime? firstDate,
    DateTime? lastDate,
    Color? iconColor,
  }) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedTaskDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(2020),
      lastDate: lastDate ?? DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: iconColor != null
                ? ColorScheme.light(primary: iconColor)
                : Theme.of(context).colorScheme,
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      selectedTaskDate = pickedDate;
      dateController.text = DateFormat('E,dd MMM').format(pickedDate);
      notifyListeners();

      if (status == "Completed") {
        await fetchCompletedAssignedTasks(
          regionId,
          routeNumber,
          fromWhere,
          userId,
          filterDate: pickedDate,
        );
      } else {
        await fetchAssignedPendingTasks(
          regionId,
          routeNumber,
          fromWhere,
          userId,
          status: status,
          filterDate: pickedDate,
        );
      }

      if (fromWhere == "SE") {
        try {
          final salesExPro =
              Provider.of<SalesExecutiveProvider>(context, listen: false);
          String responseStatus = status == "Pending"
              ? "PENDING"
              : (status == "Rescheduled" ? "RESCHEDULED" : "COMPLETED");
          await salesExPro.fetchDeliveriesCount(regionId, responseStatus);
        } catch (e) {
          debugPrint(
              "Error fetching deliveries count in selectTaskFilterDate: $e");
        }
      }
    }
  }

  Future<void> fetchAssignedPendingTasks(
    String regionId,
    String routeNumber,
    String fromWhere,
    String userId, {
    String status = "Pending",
    DateTime? filterDate,
  }) async {
    print("--- fetchAssignedPendingTasks DEBUG ---");
    print("Status requested: '$status'");
    print("RegionId: '$regionId'");
    print("RouteNumber: '$routeNumber'");
    print("FromWhere: '$fromWhere'");
    print("FromWhere: '$userId'");
    print("FromWhere: '$userId'");

    print("---------------------------------------");

    ticketPendingTasks.clear();
    List<QuerySnapshot<Map<String, dynamic>>> snapshots = [];
    final DateTime effectiveFilterDate =
        filterDate ?? selectedTaskDate ?? DateTime.now();
    final String todayDate =
        DateFormat('yyyy-MM-dd').format(effectiveFilterDate);
    final String currentSystemDate =
        DateFormat('yyyy-MM-dd').format(DateTime.now());
    final bool isToday = todayDate == currentSystemDate;
    print("Filtering by date: $todayDate (isToday: $isToday)");

    try {
      final context = navigatorKey.currentContext;
      if (context != null) {
        final serviceController =
            Provider.of<Servicerequestcontrollers>(context, listen: false);
        final DateTime targetDate =
            filterDate ?? selectedTaskDate ?? DateTime.now();
        final String targetDateStr =
            DateFormat('yyyy-MM-dd').format(targetDate);
        final String currentSystemDateStr =
            DateFormat('yyyy-MM-dd').format(DateTime.now());
        final bool isTargetToday = targetDateStr == currentSystemDateStr;

        if (status == "Pending") {
          if (isTargetToday) {
            await serviceController.fetchPendingServiceRequests(
                routeNumber, regionId,
                filterDate: targetDate);
          } else {
            serviceController.clearPendingServiceRequests();
          }
        } else if (status == "Rescheduled") {
          await serviceController.fetchRescheduledServiceRequests(
              routeNumber, regionId,
              filterDate: targetDate);
        }
      }
    } catch (e) {
      print("Error synchronizing pending service requests: $e");
    }

    try {
      if (fromWhere == "SALESMAN" || fromWhere == "SM" || fromWhere == "DRIVER") {
        print("Querying CUSTOMER_CARE_LOGS for $fromWhere...");

        final q1 = db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALL_TYPE", whereIn: [
              "TICKET",
              "SHIFT_LOCATION",
              "OTHERCALL",
              "PRODUCT RETURN",
              "Replacement",
              "LostAdjustment",
              "CancelAgreement",
              "LostAgreement",
              "NEW CUSTOMER",
              "NEW_CONNECTION",
              "ENQUIRY",
              "Quality",
              "Other",
              "EXISTING CUSTOMER",
              "EXISTING_CUSTOMER"
            ])
            .where("REGION_ID", isEqualTo: regionId)
            .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
            .where("CALLED_STATUS", isEqualTo: status)
            .get();

        final q2 = db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALL_TYPE", whereIn: [
              "TICKET",
              "SHIFT_LOCATION",
              "OTHERCALL",
              "PRODUCT RETURN",
              "Replacement",
              "LostAdjustment",
              "CancelAgreement",
              "LostAgreement",
              "NEW CUSTOMER",
              "NEW_CONNECTION",
              "ENQUIRY",
              "Quality",
              "Other",
              "EXISTING CUSTOMER",
              "EXISTING_CUSTOMER"
            ])
            .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
            .where("CALLED_STATUS", isEqualTo: status)
            .get();

        // If searching for Rescheduled, also check CALL_TYPE_STATUS field which might be 'RESCHEDULED'
        if (status == "Rescheduled") {
          final q3 = db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Quality",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("CALL_TYPE_STATUS", isEqualTo: "RESCHEDULED")
              .get();
          snapshots = await Future.wait([q1, q2, q3]);
        } else if (status == "Pending") {
          final q3 = db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Quality",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("CALLED_STATUS", isEqualTo: "Rescheduled")
              .get();
          final q4 = db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Quality",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("CALLED_STATUS", isEqualTo: "Rescheduled")
              .get();
          final q5 = db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Quality",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("CALL_TYPE_STATUS", isEqualTo: "RESCHEDULED")
              .get();
          snapshots = await Future.wait([q1, q2, q3, q4, q5]);
        } else {
          snapshots = await Future.wait([q1, q2]);
        }

        print("Snapshots retrieved: ${snapshots.length}");
      } else {
        print("Querying CUSTOMER_CARE_LOGS for $fromWhere...");
        final q1 = db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALL_TYPE", whereIn: [
              "TICKET",
              "SHIFT_LOCATION",
              "OTHERCALL",
              "PRODUCT RETURN",
              "Replacement",
              "LostAdjustment",
              "CancelAgreement",
              "LostAgreement",
              "NEW CUSTOMER",
              "NEW_CONNECTION",
              "ENQUIRY",
              "Quality",
              "Other",
              "EXISTING CUSTOMER",
              "EXISTING_CUSTOMER"
            ])
            .where("ASSIGNED_EXECUTIVE_STAFF_ID", arrayContains: userId)
            .where("CALLED_STATUS", isEqualTo: status)
            .get();

        if (status == "Rescheduled") {
          final q2 = db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Quality",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("ASSIGNED_EXECUTIVE_STAFF_ID", arrayContains: userId)
              .where("CALL_TYPE_STATUS", isEqualTo: "RESCHEDULED")
              .get();
          snapshots = await Future.wait([q1, q2]);
        } else if (status == "Pending") {
          final q2 = db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Quality",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_EXECUTIVE_STAFF_ID", arrayContains: userId)
              .where("CALLED_STATUS", isEqualTo: "Rescheduled")
              .get();
          final q3 = db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Quality",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("ASSIGNED_EXECUTIVE_STAFF_ID", arrayContains: userId)
              .where("CALL_TYPE_STATUS", isEqualTo: "RESCHEDULED")
              .get();
          snapshots = await Future.wait([q1, q2, q3]);
        } else {
          snapshots.add(await q1);
        }
        print("Snapshots retrieved: ${snapshots.length}");
      }
    } catch (e, stack) {
      print("Error fetching assigned tasks: $e");
      print(stack);
    }
    print(regionId);
    print(routeNumber);

    final Map<String, TicketModelSm> tempMap = {};

    for (int i = 0; i < snapshots.length; i++) {
      var snap = snapshots[i];
      print("Snapshot $i docs count: ${snap.docs.length}");
      for (var doc in snap.docs) {
        var data = doc.data();

        // Exclude tasks assigned to Sales Manager from Salesman/Driver view
        final String assignedRole = (data['ROLE'] ?? data['ASSIGNED_TO'] ?? '')
            .toString()
            .trim()
            .replaceAll(' ', '')
            .toLowerCase();
        if (assignedRole == 'salesmanager') {
          continue;
        }

        if (doc.id == "Cl1787222830961726"){
          print("hiCl1787222830961726");
        }
        print("Found Doc ID: ${doc.id}");
        print(" - CALLED_STATUS: ${data['CALLED_STATUS']}");
        print(" - CALL_TYPE_STATUS: ${data['CALL_TYPE_STATUS']}");
        print(" - DATE Field: '${data['DATE']}'");
        print(" - ADDED_DATE Field: '${data['ADDED_DATE']}'");
        print(" - RESCHEDULED_DATE_STR: ${data['RESCHEDULED_DATE_STR']}");

        String? dateStr;

        if (data['DATE'] != null &&
            data['DATE'].toString() != 'null' &&
            data['DATE'].toString().trim().isNotEmpty) {
          dateStr = data['DATE'].toString().trim();
        } else if (data['ADDED_DATE'] != null &&
            data['ADDED_DATE'].toString() != 'null') {
          var addedDate = data['ADDED_DATE'];

          if (addedDate is Timestamp) {
            DateTime dt = addedDate.toDate();
            dateStr = DateFormat('yyyy-MM-dd').format(dt);
          } else if (addedDate is String) {
            dateStr = addedDate.trim();
          }
        } else if (data['CREATED_AT'] != null &&
            data['CREATED_AT'].toString() != 'null') {
          var createdAt = data['CREATED_AT'];

          if (createdAt is Timestamp) {
            DateTime dt = createdAt.toDate();
            dateStr = DateFormat('yyyy-MM-dd').format(dt);
          } else if (createdAt is String) {
            dateStr = createdAt.trim();
          }
        }
        // bool shouldAdd = false;
        // if (status == "Pending") {
        //   // Pending tasks should be shown regardless of date to ensure overdue/drifted tasks are never missed,
        //   // but we should filter out future tasks whose EFFECTIVE_DATE is strictly after today.
        //   bool isFuture = false;
        //   if (data['EFFECTIVE_DATE'] != null) {
        //     DateTime effDate;
        //     if (data['EFFECTIVE_DATE'] is Timestamp) {
        //       effDate = (data['EFFECTIVE_DATE'] as Timestamp).toDate();
        //     } else if (data['EFFECTIVE_DATE'] is String) {
        //       effDate = DateTime.tryParse(data['EFFECTIVE_DATE']) ?? DateTime.now();
        //     } else {
        //       effDate = DateTime.now();
        //     }
        //     DateTime now = DateTime.now();
        //     DateTime endOfToday = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
        //     if (effDate.isAfter(endOfToday)) {
        //       isFuture = true;
        //     }
        //   }
        //   shouldAdd = !isFuture;
        // }
        bool shouldAdd = false;

        DateTime? parseDate(String? input) {
          if (input == null || input.isEmpty || input == 'null') return null;
          try {
            if (input.contains('-')) {
              List<String> parts = input.split('-');
              if (parts.length == 3) {
                if (parts[0].length == 4) {
                  return DateTime(int.parse(parts[0]), int.parse(parts[1]),
                      int.parse(parts[2]));
                } else if (parts[2].length == 4) {
                  return DateTime(int.parse(parts[2]), int.parse(parts[1]),
                      int.parse(parts[0]));
                }
              }
            } else if (input.contains('/')) {
              List<String> parts = input.split('/');
              if (parts.length == 3) {
                if (parts[0].length == 4) {
                  return DateTime(int.parse(parts[0]), int.parse(parts[1]),
                      int.parse(parts[2]));
                } else if (parts[2].length == 4) {
                  return DateTime(int.parse(parts[2]), int.parse(parts[1]),
                      int.parse(parts[0]));
                }
              }
            }
            return DateTime.tryParse(input);
          } catch (_) {
            return null;
          }
        }

        // Determine if it is rescheduled
        final bool isRescheduledTask = data['CALLED_STATUS'] == "Rescheduled" ||
            data['CALL_TYPE_STATUS'] == "RESCHEDULED";

        // 1. Get creation date
        String? addedByDateStr;
        if (data['ADDED_BY_DATE'] != null) {
          var abdRaw = data['ADDED_BY_DATE'];
          if (abdRaw is Timestamp) {
            addedByDateStr = DateFormat('yyyy-MM-dd').format(abdRaw.toDate());
          } else if (abdRaw is String && abdRaw.trim().isNotEmpty) {
            addedByDateStr = abdRaw.trim();
          }
        }
        String? creationDateStr = addedByDateStr ?? dateStr;

        // 2. Get target rescheduled date
        String? rescheduledTargetDateStr;
        if (isRescheduledTask) {
          if (data['RESCHEDULED_DATE'] != null) {
            var resRaw = data['RESCHEDULED_DATE'];
            if (resRaw is Timestamp) {
              rescheduledTargetDateStr =
                  DateFormat('yyyy-MM-dd').format(resRaw.toDate());
            } else if (resRaw is String && resRaw.trim().isNotEmpty) {
              rescheduledTargetDateStr = resRaw.trim();
            }
          } else if (data['RESCHEDULED_DATE_STR'] != null &&
              data['RESCHEDULED_DATE_STR'].toString() != 'null' &&
              data['RESCHEDULED_DATE_STR'].toString().trim().isNotEmpty) {
            rescheduledTargetDateStr =
                data['RESCHEDULED_DATE_STR'].toString().trim();
          }
        }

        // 3. Get action date (when the reschedule action was performed)
        DateTime? parsedActionDate;
        if (data['RESCHEDULED_ACTION_DATE'] != null) {
          var actRaw = data['RESCHEDULED_ACTION_DATE'];
          if (actRaw is Timestamp) {
            parsedActionDate = actRaw.toDate();
          } else if (actRaw is String) {
            parsedActionDate = parseDate(actRaw.trim());
          }
        } else if (data['RESCHEDULED_BY_DATE'] != null) {
          var actRaw = data['RESCHEDULED_BY_DATE'];
          if (actRaw is Timestamp) {
            parsedActionDate = actRaw.toDate();
          } else if (actRaw is String) {
            parsedActionDate = parseDate(actRaw.trim());
          }
        } else if (data['UPDATED_AT'] != null &&
            data['UPDATED_AT'] is Timestamp) {
          parsedActionDate = (data['UPDATED_AT'] as Timestamp).toDate();
        } else if (data['UPDATED_BY_DATE_MILLI'] != null &&
            data['UPDATED_BY_DATE_MILLI'] is int) {
          parsedActionDate = DateTime.fromMillisecondsSinceEpoch(
              data['UPDATED_BY_DATE_MILLI']);
        }

        // Normalize dates to DateTime for comparison
        DateTime? parsedCreation = parseDate(creationDateStr);
        DateTime? parsedTarget = parseDate(rescheduledTargetDateStr);
        DateTime? parsedToday = parseDate(todayDate);

        // Fallback for action date
        parsedActionDate ??= parsedCreation;

        DateTime? parsedEffectiveDate;
        if (data['EFFECTIVE_DATE'] != null) {
          var effRaw = data['EFFECTIVE_DATE'];
          if (effRaw is Timestamp) {
            parsedEffectiveDate = effRaw.toDate();
          } else if (effRaw is String) {
            parsedEffectiveDate = parseDate(effRaw.trim());
          }
        }

        if (status == "Rescheduled") {
          // In "Rescheduled" tab, ONLY list tasks whose reschedule action was done on the selected date
          if (isRescheduledTask &&
              parsedActionDate != null &&
              parsedToday != null) {
            shouldAdd = parsedActionDate.year == parsedToday.year &&
                parsedActionDate.month == parsedToday.month &&
                parsedActionDate.day == parsedToday.day;
          }
        } else if (status == "Pending") {
          // In "Pending" tab:
          if (isRescheduledTask) {
            // A rescheduled task ONLY appears in Pending on its TARGET rescheduled date
            DateTime? targetDate = parsedTarget ??
                (data['EFFECTIVE_DATE'] != null ? parsedEffectiveDate : null) ??
                parsedCreation;
            if (targetDate != null && parsedToday != null) {
              shouldAdd = targetDate.year == parsedToday.year &&
                  targetDate.month == parsedToday.month &&
                  targetDate.day == parsedToday.day;
            }
          } else {
            // Non-rescheduled tasks only appear in "Pending" tab on their creation/effective date
            DateTime? effectiveOrCreation =
                parsedEffectiveDate ?? parsedCreation;
            if (effectiveOrCreation != null && parsedToday != null) {
              shouldAdd = effectiveOrCreation.year == parsedToday.year &&
                  effectiveOrCreation.month == parsedToday.month &&
                  effectiveOrCreation.day == parsedToday.day;
            }
          }
        }

        if (shouldAdd) {
          try {
            tempMap[doc.id] = TicketModelSm.fromMap(data, doc.id);
          } catch (e, stack) {
            print("Error parsing pending ticket/task ${doc.id}: $e");
            print(stack);
          }
        }
      }
    }

    ticketPendingTasks =
        tempMap.values.where((task) => task.isCompleted != true).toList();
    ticketPendingTasks.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    notifyListeners();
  }

  Future<TicketModelSm?> fetchSingleTicket(String docId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSingleTicket',
    );
    final doc = await db.collection("CUSTOMER_CARE_LOGS").doc(docId).get();
    session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);
    session.end();
    if (doc.exists) {
      return TicketModelSm.fromMap(doc.data()!, doc.id);
    }
    return null;
  }

  List<TicketModelSm> shiftedLocationTasks = [];
  bool shiftedCustomerLoader = false;

  Future<void> fetchAssignedShiftedLocationTasks(
    String userId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAssignedShiftedLocationTasks',
    );
    shiftedCustomerLoader = true;
    shiftedLocationTasks.clear();
    notifyListeners();

    final snapshot = await db
        .collection("CUSTOMER_CARE_LOGS")
        .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
        .where("CUSTOMER_ADDED_BY_ID", isEqualTo: userId)
        .where("CALLED_STATUS", isEqualTo: "Completed")
        .get();
    session.trackRead('CUSTOMER_CARE_LOGS', 'query', snapshot.docs.length);

    final Map<String, TicketModelSm> tempMap = {};

    for (var doc in snapshot.docs) {
      try {
        tempMap[doc.id] = TicketModelSm.fromMap(doc.data(), doc.id);
      } catch (e, stack) {
        print("Error parsing shifted location task ${doc.id}: $e");
        print(stack);
      }
    }

    shiftedLocationTasks = tempMap.values.toList();
    shiftedCustomerLoader = false;
    notifyListeners();
    session.end();
  }

  Future<void> updateTaskStatus(String docId, String callType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateTaskStatus',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId');
      final userName = prefs.getString('userName');
      final userPhone = prefs.getString('phoneNumber');

      final Map<String, dynamic> updateData = {
        "CALLED_STATUS": "Completed",
        "CALL_TYPE_STATUS": "COMPLETED",
        "COMPLETED_DATE": DateTime.now(),
        "COMPLETED_DATE_MILLI": DateTime.now().millisecondsSinceEpoch,
        "COMPLETED_BY_ID": userId ?? "",
        "COMPLETED_BY_NAME": userName ?? "",
        "COMPLETED_BY_PHONE": userPhone ?? "",
      };

      if (callType == "PRODUCT RETURN") {
        updateData["RETURN_STATUS"] = "COMPLETED";
      }

      final careDoc = await FirebaseFirestore.instance
          .collection("CUSTOMER_CARE_LOGS")
          .doc(docId)
          .get();
      final Map<String, dynamic> careData =
          (careDoc.data() as Map<String, dynamic>?) ?? {};
      final String activeLogId = (careData['ACTIVE_LOG_ID'] != null &&
          careData['ACTIVE_LOG_ID'].toString().isNotEmpty)
          ? careData['ACTIVE_LOG_ID'].toString()
          : docId;
      await FirebaseFirestore.instance
          .collection("CUSTOMER_CARE_LOGS")
          .doc(activeLogId)
          .set(updateData, SetOptions(merge: true));
      session.trackWrite('CUSTOMER_CARE_LOGS', 'doc');

      await FirebaseFirestore.instance
          .collection("CUSTOMER_LOGS")
          .doc(activeLogId)
          .set(updateData, SetOptions(merge: true));
      session.trackWrite('CUSTOMER_LOGS', 'doc');

      await FirebaseFirestore.instance
          .collection("TICKETS")
          .doc(docId)
          .set(updateData, SetOptions(merge: true));

      await FirebaseFirestore.instance
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(docId)
          .delete();

      print("Task status updated: $docId");
    } catch (e) {
      print("Error updating task status: $e");
    } finally {
      session.end();
    }
  }

  void removeTaskFromList(String docId) {
    print("🔍 [DEBUG] removeTaskFromList called with docId: '$docId'");
    print(
        "🔍 [DEBUG] Current ticketPendingTasks docIds: ${ticketPendingTasks.map((t) => t.docId).toList()}");
    final beforeCount = ticketPendingTasks.length;
    ticketPendingTasks.removeWhere(
        (task) => task.docId == docId || task.agreementId == docId);
    final afterCount = ticketPendingTasks.length;
    print(
        "🔍 [DEBUG] Task removed from list. Before count: $beforeCount, After count: $afterCount");
    notifyListeners();
  }

  List<TicketModelSm> completedAssignedTasksList = [];
  // Future<void> fetchCompletedAssignedTasks(
  //     String regionId,
  //     String routeNumber,
  //     String fromWhere,
  //     String userId)
  // async {
  //
  //   completedAssignedTasksList.clear();
  //
  //   QuerySnapshot<Map<String, dynamic>> querySnapshot;
  //
  //   if (fromWhere == "SM") {
  //     querySnapshot = await db
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where("CALL_TYPE", whereIn: [
  //       "TICKET",
  //       "SHIFT_LOCATION",
  //       "OTHERCALL",
  //       "PRODUCT RETURN",
  //
  //     ])
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
  //         .where("CALLED_STATUS", isEqualTo: "Completed")
  //         .get();
  //   }
  //   else {
  //     querySnapshot = await db
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where("CALL_TYPE", whereIn: [
  //       "TICKET", "OTHERCALL","NEW CUSTOMER",
  //       "NEW_CONNECTION",
  //
  //       // "PRODUCT RETURN"
  //     ]).where("REGION_ID", isEqualTo: regionId)
  //         .where('ASSIGNED_EXECUTIVE_STAFF_ID', arrayContains: userId)
  //         .where("CALLED_STATUS", isEqualTo: "Completed")
  //         .get();
  //   }
  //
  //
  //
  //   if (querySnapshot.docs.isNotEmpty) {
  //     completedAssignedTasksList.clear();
  //     for (var doc in querySnapshot.docs) {
  //       completedAssignedTasksList.add(
  //         TicketModelSm.fromMap(doc.data(), doc.id),
  //       );
  //     }
  //     notifyListeners();
  //   }
  // }

  Future<void> fetchCompletedAssignedTasks(
      String regionId, String routeNumber, String fromWhere, String userId,
      {DateTime? filterDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCompletedAssignedTasks',
    );
    isLoadingCompletedTasks = true;
    notifyListeners();
    completedAssignedTasksList.clear();
    final targetDate = filterDate ?? selectedTaskDate ?? DateTime.now();
    final startOfDay =
        DateTime(targetDate.year, targetDate.month, targetDate.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    try {
      try {
        final context = navigatorKey.currentContext;
        if (context != null) {
          final serviceController =
              Provider.of<Servicerequestcontrollers>(context, listen: false);
          final DateTime now = DateTime.now();
          if (targetDate.year != now.year ||
              targetDate.month != now.month ||
              targetDate.day != now.day) {
            serviceController.clearApprovedServiceRequests();
          } else {
            await serviceController.fetchApprovedServiceRequests(
                routeNumber, regionId);
          }
        }
      } catch (e) {
        print("Error synchronizing approved service requests: $e");
      }

      final List<QueryDocumentSnapshot<Map<String, dynamic>>> fetchedDocs = [];

      if (fromWhere == "SM" || fromWhere == "SALESMAN" || fromWhere == "DRIVER") {
        final queryResults = await Future.wait([
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Other",
                "Quality",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("CALLED_STATUS", whereIn: ["Completed", "COMPLETED"])
              .where("COMPLETED_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("COMPLETED_DATE", isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("CALLED_STATUS", isEqualTo: "Completed")
              .where("TASK_COMPLETED_BY_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("TASK_COMPLETED_BY_DATE",
                  isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("IS__TASK_COMPLETED", isEqualTo: true)
              .where("COMPLETED_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("COMPLETED_DATE", isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("IS__TASK_COMPLETED", isEqualTo: true)
              .where("TASK_COMPLETED_BY_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("TASK_COMPLETED_BY_DATE",
                  isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
              .where("SHIFTED_REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("CALLED_STATUS", isEqualTo: "Completed")
              .where("COMPLETED_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("COMPLETED_DATE", isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
              .where("SHIFTED_REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("CALLED_STATUS", isEqualTo: "Completed")
              .where("TASK_COMPLETED_BY_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("TASK_COMPLETED_BY_DATE",
                  isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
              .where("SHIFTED_REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("IS__TASK_COMPLETED", isEqualTo: true)
              .where("COMPLETED_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("COMPLETED_DATE", isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
              .where("SHIFTED_REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
              .where("IS__TASK_COMPLETED", isEqualTo: true)
              .where("TASK_COMPLETED_BY_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("TASK_COMPLETED_BY_DATE",
                  isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
        ]);

        for (var snap in queryResults) {
          session.trackRead('CUSTOMER_CARE_LOGS', 'query', snap.docs.length);
          for (var doc in snap.docs) {
            if (!fetchedDocs.any((d) => d.id == doc.id)) {
              fetchedDocs.add(doc);
            }
          }
        }
      } else {
        final queryResultsSE = await Future.wait([
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "TICKET",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Other",
                "Quality",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_EXECUTIVE_STAFF_ID', arrayContains: userId)
              .where("CALLED_STATUS", whereIn: ["Completed", "COMPLETED"])
              .where("COMPLETED_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("COMPLETED_DATE", isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "TICKET",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_EXECUTIVE_STAFF_ID', arrayContains: userId)
              .where("CALLED_STATUS", isEqualTo: "Completed")
              .where("TASK_COMPLETED_BY_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("TASK_COMPLETED_BY_DATE",
                  isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "TICKET",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_EXECUTIVE_STAFF_ID', arrayContains: userId)
              .where("IS__TASK_COMPLETED", isEqualTo: true)
              .where("COMPLETED_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("COMPLETED_DATE", isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", whereIn: [
                "TICKET",
                "SHIFT_LOCATION",
                "OTHERCALL",
                "PRODUCT RETURN",
                "Replacement",
                "LostAdjustment",
                "CancelAgreement",
                "LostAgreement",
                "TICKET",
                "NEW CUSTOMER",
                "NEW_CONNECTION",
                "ENQUIRY",
                "Other",
                "EXISTING CUSTOMER",
                "EXISTING_CUSTOMER"
              ])
              .where("REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_EXECUTIVE_STAFF_ID', arrayContains: userId)
              .where("IS__TASK_COMPLETED", isEqualTo: true)
              .where("TASK_COMPLETED_BY_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("TASK_COMPLETED_BY_DATE",
                  isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
              .where("SHIFTED_REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_EXECUTIVE_STAFF_ID', arrayContains: userId)
              .where("CALLED_STATUS", isEqualTo: "Completed")
              .where("COMPLETED_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("COMPLETED_DATE", isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
              .where("SHIFTED_REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_EXECUTIVE_STAFF_ID', arrayContains: userId)
              .where("CALLED_STATUS", isEqualTo: "Completed")
              .where("TASK_COMPLETED_BY_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("TASK_COMPLETED_BY_DATE",
                  isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
              .where("SHIFTED_REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_EXECUTIVE_STAFF_ID', arrayContains: userId)
              .where("IS__TASK_COMPLETED", isEqualTo: true)
              .where("COMPLETED_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("COMPLETED_DATE", isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
          db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
              .where("SHIFTED_REGION_ID", isEqualTo: regionId)
              .where('ASSIGNED_EXECUTIVE_STAFF_ID', arrayContains: userId)
              .where("IS__TASK_COMPLETED", isEqualTo: true)
              .where("TASK_COMPLETED_BY_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
              .where("TASK_COMPLETED_BY_DATE",
                  isLessThan: Timestamp.fromDate(endOfDay))
              .get(),
        ]);

        for (var snap in queryResultsSE) {
          session.trackRead('CUSTOMER_CARE_LOGS', 'query', snap.docs.length);
          for (var doc in snap.docs) {
            if (!fetchedDocs.any((d) => d.id == doc.id)) {
              fetchedDocs.add(doc);
            }
          }
        }
      }

      if (fetchedDocs.isNotEmpty) {
        completedAssignedTasksList.clear();
        for (var doc in fetchedDocs) {
          try {
            completedAssignedTasksList.add(
              TicketModelSm.fromMap(doc.data(), doc.id),
            );
          } catch (e, stack) {
            print("Error parsing completed assigned task ${doc.id}: $e");
            print(stack);
          }
        }
      }

      QuerySnapshot<Map<String, dynamic>> replacementSnapshot = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where("CALL_TYPE", whereIn: [
            "Replacement",
            "LostAdjustment",
            "CancelAgreement",
            "LostAgreement",
          ])
          .where("REGION_ID", isEqualTo: regionId)
          .where('ASSIGNED_ROUTE', isEqualTo: routeNumber)
          .where("CALLED_STATUS", isEqualTo: "Completed")
          .where("COMPLETED_DATE",
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where("COMPLETED_DATE", isLessThan: Timestamp.fromDate(endOfDay))
          .get();
      session.trackRead(
          'CUSTOMER_CARE_LOGS', 'query', replacementSnapshot.docs.length);

      if (replacementSnapshot.docs.isNotEmpty) {
        for (var doc in replacementSnapshot.docs) {
          try {
            completedAssignedTasksList.add(
              TicketModelSm.fromMap(doc.data(), doc.id),
            );
          } catch (e, stack) {
            print("Error parsing completed replacement task ${doc.id}: $e");
            print(stack);
          }
        }
      }
      completedAssignedTasksList
          .sort((a, b) => a.createdAt.compareTo(b.createdAt));
    } catch (e) {
      print("Error in fetchCompletedAssignedTasks: $e");
    } finally {
      isLoadingCompletedTasks = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchCompletedReturnProductDetails(
      BuildContext context,
      String taskId,
      String customerId,
      String addedByPhone,
      String addedById,
      String addedByName,
      String fromWhere) async {
    clearAgreementLoadingStates();
    try {
      print("jhguyuf $customerId salesManHomeDateTime=$salesManHomeDateTime");
      invoiceLoader(false);
      agreementLoader(false);
      DateTime firstDate = DateTime(salesManHomeDateTime.year,
          salesManHomeDateTime.month, salesManHomeDateTime.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      final customerDetailsModel = await getCustomerDetails(customerId);
      if (customerDetailsModel == null) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Customer details not found')));
        return;
      }
      final completedDetails = await fetchProductReturnBillsForCustomer(
        taskId: taskId,
        customerId: customerId,
        startDate: firstDate,
        endDate: endDate,
      );
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? jobRole = prefs.getString('job_role');

      if (completedDetails.isNotEmpty) {
        print("completedDeasasasastails: ${completedDetails.length}");
        clearLoadingStates();
        toggleDismiss();
        callNext(
          CompletedSalesDetailsScreen(
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName,
            customerData: customerDetailsModel,
            summaryData: completedDetails,
            from: jobRole!,
            fromWhere: fromWhere,
            viewFrom: '',
          ),
          context,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Completed details not found')));
      }
    } catch (error) {
      customerDetailsLoader(false); // Ensure loading state is updated
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: ${error.toString()}')));
    }
  }

  Future<List<SummaryDetailsModel>> fetchProductReturnBillsForCustomer({
    required String customerId,
    required String taskId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchProductReturnBillsForCustomer',
    );
    try {
      print("customerId $customerId");
      print("taskId  $taskId");
      final snapshot = await db
          .collection("BILLS")
          .where('TASK_ID', isEqualTo: taskId)
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .where('STATUS', isEqualTo: "COMPLETED")
          .where('ADDED_BY_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
          .where('ADDED_BY_DATE',
              isLessThanOrEqualTo: Timestamp.fromDate(endDate))
          .get();
      session.trackRead('BILLS', 'query', snapshot.docs.length);

      if (snapshot.docs.isEmpty) {
        return [];
      }

      List<SummaryDetailsModel> bills = [];

      for (var doc in snapshot.docs) {
        final billData = doc.data();
        print("kssssssssssssssssss $billData");

        final billId = doc.id;
        bills.add(SummaryDetailsModel.fromMap(billData, billId));
      }

      bills.sort((b, a) => a.addedDate.compareTo(b.addedDate));
      notifyListeners();
      return bills;
    } catch (e) {
      print("Error: $e");
      return [];
    } finally {
      session.end();
    }
  }

  TextEditingController otherCallRemarkCt = TextEditingController();
  Future<void> addOtherCallCompletedStatus(String taskId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addOtherCallCompletedStatus',
    );
    final prefs = await SharedPreferences.getInstance();
    print('task id  $taskId');
    final String? userId = prefs.getString('userId');
    final String? userName = prefs.getString('userName');
    final String? phoneNumber = prefs.getString('phoneNumber');

    // Retrieve SHIFTED_ROUTE and SHIFTED_ROUTE_ID before removing the task from the list
    final taskIndex = ticketPendingTasks.indexWhere((e) => e.docId == taskId);
    String? shiftedRoute;
    String? shiftedRouteId;
    if (taskIndex != -1) {
      shiftedRoute = ticketPendingTasks[taskIndex].shiftedRoute;
      shiftedRouteId = ticketPendingTasks[taskIndex].shiftedRouteId;
    }

    if (shiftedRoute == null || shiftedRoute.isEmpty) {
      try {
        final docSnap = await db.collection("CUSTOMER_LOGS").doc(taskId).get();
        session.trackRead('CUSTOMER_LOGS', 'query', 1);
        if (docSnap.exists) {
          final data = docSnap.data();
          if (data != null) {
            shiftedRoute = data['SHIFTED_ROUTE']?.toString();
            shiftedRouteId = data['SHIFTED_ROUTE_ID']?.toString();
          }
        }
      } catch (e) {
        print("Error fetching shifted route: $e");
      }
    }

    ticketPendingTasks.removeWhere((e) => e.docId == taskId);
    final Map<String, dynamic> taskMap = {
      "REMARKS": otherCallRemarkCt.text,
      "CALLED_STATUS": "Completed",
      "CALL_TYPE_STATUS": "COMPLETED",
      "SHIFTED_STATUS": "COMPLETED",
      "COMPLAINT_STATUS": "COMPLETED",
      "TASK_COMPLETED_BY": userName ?? "",
      "TASK_COMPLETED_BY_ID": userId ?? "",
      "TASK_COMPLETED_BY_PHONE": phoneNumber ?? "",
      "TASK_COMPLETED_BY_DATE": DateTime.now(),
    };

    if (shiftedRoute != null && shiftedRoute.isNotEmpty) {
      taskMap["SHIFTED_ROUTE"] = shiftedRoute;
    }
    if (shiftedRouteId != null && shiftedRouteId.isNotEmpty) {
      taskMap["SHIFTED_ROUTE_ID"] = shiftedRouteId;
    }

    // Update CUSTOMER_LOGS
    await db
        .collection("CUSTOMER_LOGS")
        .doc(taskId)
        .set(taskMap, SetOptions(merge: true));
    session.trackWrite('CUSTOMER_LOGS', 'doc', 1);

    // Check and update CUSTOMER_CARE_LOGS
    final queryCc = await db.collection("CUSTOMER_CARE_LOGS").doc(taskId).get();
    session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);
    if (queryCc.exists) {
      await db
          .collection("CUSTOMER_CARE_LOGS")
          .doc(taskId)
          .set(taskMap, SetOptions(merge: true));
      session.trackWrite('CUSTOMER_CARE_LOGS', 'doc', 1);
    }

    // Check and update CUSTOMER_CARE_PENDING_TASKS
    final queryCcpt =
        await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(taskId).get();
    session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'query', 1);
    if (queryCcpt.exists) {
      await db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(taskId)
          .set(taskMap, SetOptions(merge: true));
      session.trackWrite('CUSTOMER_CARE_PENDING_TASKS', 'doc', 1);
    }

    notifyListeners();
    session.end();
  }

  /// product return agreement

  void productReturnSuccessAlert(
      BuildContext context,
      CustomerDetailsModel customerData,
      String billId,
      String userPhone,
      String jobRole) {
    String gifImage = getGifForCategory();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipOval(
                  child: Image.asset(
                    gifImage,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                Text_Widget(
                  text: "Product picked up successfully",
                  fontSize: 14,
                  fontweight: wt500,
                  color: black0000,
                ),
              ],
            ),
          ),
        );
      },
    );

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pop(context);
      callNextReplacement(
        InvoiceScreenForSalesMan(
          customerData: customerData,
          billId: billId,
          totalAmount: 0,
          userPhone: userPhone,
          fromWhere: "RETURN_PRODUCT",
          userDesignation: jobRole,
        ),
        context,
      );
    });
  }

  setReturnProductTotal() {
    salesGrandTotal = returnAgreementGrandTotal;
    salesDetailsGrandTotal = returnAgreementGrandTotal;
    notifyListeners();
  }

  List<Map<String, dynamic>> returnProductList = [];
  String getProductNameById(String id) {
    final product = returnProductList.firstWhere(
      (item) => item['id'] == id,
      orElse: () => {'name': id}, // fallback if not found
    );
    return product['name'] as String;
  }

  fetchReturnProducts(String taskId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchReturnProducts',
    );
    returnProductList.clear();
    final querySnapshot =
        await db.collection("CUSTOMER_CARE_LOGS").doc(taskId).get();
    session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);
    if (querySnapshot.exists) {
      returnProductList.clear();
      final data = querySnapshot.data() as Map<String, dynamic>;
      final productReturnData =
          data['PRODUCT_RETURN_DATA'] as Map<String, dynamic>;

      final products = productReturnData['products'] as Map<String, dynamic>;
      final fiveGallonBottle =
          productReturnData['fiveGallonBottle'] as Map<String, dynamic>;
      returnProductList.add({
        'id': 'fiveGallonBottle',
        'name': 'Five Gallon Bottle',
        'returnCount': fiveGallonBottle['return'] ?? 0,
      });

// Add other products
      returnProductList.addAll(
        products.entries.map((entry) {
          final productId = entry.key;
          final returnCount = entry.value['return'] ?? 0;

          // Replace with your Firestore product name lookup if needed
          final productName = getProductNameById(productId);

          return {
            'id': productId,
            'name': productName,
            'returnCount': returnCount,
          };
        }),
      );

      notifyListeners();
    }
    session.end();
  }

  productReturnAgreement(
      CustomerDetailsModel customerData,
      String key,
      String taskId,
      String fromWhere,
      String agreementType,
      ServiceProductModel products) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'productReturnAgreement',
    );
    print("customerDasdsdsdsdsdta ${customerData.customerName}");
    print("FROMMMDMDMDMDMDMDMD ${fromWhere}");
    final userData = await getUserData();
    Map<String, dynamic> updateReturnFiveGallonBottleMap = {};
    Map<String, dynamic> returnProductsMap = {};
    Map<String, dynamic> salesMap = {};
    Map<String, dynamic> returnAgreementMap = {};
    productsMapToBills = {};
    salesMap["AGREEMENTS"] = [agreementType];
    salesMap["AGREEMENTS_ID"] = ["Rt$key"];
    salesMap["TASK_ID"] = taskId;
    salesMap["SERVICE_PICK_UP"] = "NO";
    salesMap["PRODUCT_STATUS"] = "Stand By";
    returnAgreementMap["PRODUCT_STATUS"] = "Stand By";
    returnAgreementMap["SERVICE_PICK_UP"] = "NO";
    returnAgreementMap["SERVICE_PICK_UP_DATE"] = DateTime.now();
    String routeIdString = userData["routeId"] ?? "";
    String loginUserId = userData["userId"] ?? "";
    int totalReturnBottles = fiveGallonReturnDeposit +
        fiveGallonReturnFacility +
        fiveGallonReturnFoc;
    salesMap['DSR_BOTTLES'] = customerData.dsrBottles - totalReturnBottles;

    int index = 0;
    int baseTime = DateTime.now().millisecondsSinceEpoch;
    Map<String, dynamic> productMap = {};
    if (fromWhere == "SERVICE_REQUEST") {
      // productMap = {
      //   'AGREEMENT_TYPE': agreementType,
      //   'BILL_ID': "${userData["route"] ?? ""}_$key",
      //   'PRODUCT_ID': products.productId,
      //   'NAME': products.productName,
      //   // 'IMAGE_URL': products.productImage,
      //   'PRICE': 0,
      //   'QUANTITY': 1,
      //   'PLAN': products.plans,
      //   'CATEGORY': products.productCategory,
      //   'RETURN_PRODUCT_ID': products.returnProductId,
      // };
      productMap = {
        'AGREEMENT_TYPE': agreementType,
        'BILL_ID': "${userData["route"] ?? ""}_$key",
        'PRODUCT_ID': "1774590579153",
        'NAME': "Service Cooler",
        'PRICE': 0,
        'QUANTITY': 1,
        'PLAN': products.plans,
        'CATEGORY': products.productCategory,
        'RETURN_PRODUCT_ID': "1774590579153",
        'INHAND_PRODUCT_ID': "1747819277742",
      };
      String productKey = "${baseTime}_$index";
      returnProductsMap[productKey] = productMap;
    } else {
      for (var accessory in getSelectedReturnAgreementItems()
          .where((item) => item.salesCount > 0)) {
        String productKey = "${baseTime}_$index";
        returnProductsMap[productKey] = createProductMap("RETURN", accessory,
            customerData.route, key, customerData.customerTaxCategory!,
            isReturn: true);
        index++;
      }
    }
    productsMapToBills.addAll(returnProductsMap);
    await populateBaseSalesData(salesMap, userData, customerData, key);
    updateFiveGallonBottle(
      updateReturnFiveGallonBottleMap,
      fiveGallonReturnDeposit,
      fiveGallonReturnFacility,
      returnFiveGallonTotalPrice,
      false,
    );

    // salesMap["PRODUCTS"]=returnProductsMap;
    await createAgreement(
      salesMap,
      returnAgreementMap,
      updateReturnFiveGallonBottleMap,
      returnProductsMap,
      customerData,
      key,
      userData,
      agreementType,
      "Rt$key",
      "Rt",
      "PRODUCT_RETURN",
      '',
      returnAgreementGrandTotal,
    );
    if (taskId.isNotEmpty) {
      addOtherCallCompletedStatus(taskId);
    }

    await db
        .collection("BILLS")
        .doc("${customerData.route}_$key")
        .set(salesMap);
    session.trackWrite('BILLS', 'doc');
    await db
        .collection("STOCK_TRANSFER")
        .doc("${customerData.route}_$key")
        .set(salesMap);
    session.trackWrite('STOCK_TRANSFER', 'doc');
    await db
        .collection("TRANSACTIONS")
        .doc("${customerData.route}_$key")
        .set(salesMap, SetOptions(merge: true));
    session.trackWrite('TRANSACTIONS', 'doc');

    if (fromWhere == "RETURN_PRODUCT") {
      final key = DateTime.now().microsecondsSinceEpoch.toString();
      selectedSaleAgreements.add(
        AgreementType.returnAgreement,
      );
      updateCustomerProducts(customerData, key);
    }
    if (userData["job_role"] == "Sales Executive") {
      await db
          .collection("STOCKS")
          .doc(loginUserId)
          .collection("STOCK_TRANSFER")
          .doc("${customerData.route}_$key")
          .set(salesMap);
      session.trackWrite('STOCKS', 'doc');
      salesExecutiveProvider.updateFiveGallonStock(
          loginUserId: loginUserId, billId: "${customerData.route}_$key");
    } else if (userData["job_role"] == "Service Technician") {
      String routeId = await fetchCustomerRouteId(customerData.route);
      print("job_role ID: ${userData["job_role"]}");
      print("Route ID: $routeId");
      await db
          .collection("STOCKS")
          .doc(routeId)
          .collection("STOCK_TRANSFER")
          .doc("${customerData.route}_$key")
          .set(salesMap);
      session.trackWrite('STOCKS', 'doc');
      await decrementInStocks(
        routeId,
        userData["regionId"] ?? "",
        customerData.route,
        "${customerData.route}_$key",
        userData["userId"] ?? "",
        customerData,
        DateTime.now().toIso8601String(),
      );
    } else {
      await db
          .collection("STOCKS")
          .doc(routeIdString)
          .collection("STOCK_TRANSFER")
          .doc("${customerData.route}_$key")
          .set(salesMap);
      session.trackWrite('STOCKS', 'doc');
      await decrementInStocks(
        routeIdString,
        userData["regionId"] ?? "",
        customerData.route,
        "${customerData.route}_$key",
        userData["userId"] ?? "",
        customerData,
        DateTime.now().toIso8601String(),
      );
    }
    session.end();
  }

  Future<void> processExtraAgreementForStandby({
    required CustomerDetailsModel customerData,
    required String billId,
    required Map<String, dynamic> userData,
    required dynamic extraProduct,
    required String fromNew,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'processExtraAgreementForStandby',
    );
    print(
        "Processing Standby Extra Agreement for ${customerData.customerName}");

    final String key = billId;

    Map<String, dynamic> updateReturnFiveGallonBottleMap = {};
    Map<String, dynamic> extraProductMap = {};
    Map<String, dynamic> salesMap = {};
    Map<String, dynamic> extraAgreementMap = {};
    productsMapToBills = {};

    salesMap["AGREEMENTS"] = ["EXTRA"];
    salesMap["AGREEMENTS_ID"] = ["Ex$key"];
    salesMap["TASK_ID"] = "";
    salesMap["SERVICE_PICK_UP"] = "NO";
    salesMap["PRODUCT_STATUS"] = "Stand By";
    extraAgreementMap["PRODUCT_STATUS"] = "Stand By";
    extraAgreementMap["SERVICE_PICK_UP"] = "NO";
    extraAgreementMap["SERVICE_PICK_UP_DATE"] = DateTime.now();

    String routeIdString = userData["routeId"] ?? "";
    String loginUserId = userData["userId"] ?? "";

    int totalReturnBottles = fiveGallonReturnDeposit +
        fiveGallonReturnFacility +
        fiveGallonReturnFoc;
    salesMap['DSR_BOTTLES'] = customerData.dsrBottles - totalReturnBottles;

    int index = 0;
    int baseTime = DateTime.now().millisecondsSinceEpoch;

    Map<String, dynamic> extraProductMapdb = {
      'AGREEMENT_TYPE': "EXTRA",
      'BILL_ID': "${userData["route"] ?? ""}_$key",
      'PRODUCT_ID': extraProduct.productId ?? "1774590579153",
      'NAME': extraProduct.productName ?? "Hot & Cool Dispenser",
      'PRICE': 0,
      'QUANTITY':
          (extraProduct.salesCount == null || extraProduct.salesCount == 0)
              ? 1
              : extraProduct.salesCount,
      'PLAN': extraProduct.plans ?? "Facility",
      'CATEGORY': "Accessories",
      'RETURN_PRODUCT_ID': extraProduct.returnProductId ?? "1774590579153",
    };

    String productKey = "${baseTime}_$index";

    extraProductMap[productKey] = extraProductMapdb;

    productsMapToBills.addAll(extraProductMap);

    await populateBaseSalesData(salesMap, userData, customerData, key);

    updateFiveGallonBottle(
      updateReturnFiveGallonBottleMap,
      fiveGallonReturnDeposit,
      fiveGallonReturnFacility,
      returnFiveGallonTotalPrice,
      false,
    );

    await createAgreement(
      salesMap,
      extraAgreementMap,
      updateReturnFiveGallonBottleMap,
      extraProductMap,
      customerData,
      key,
      userData,
      "EXTRA",
      "Ex$key",
      "Ex",
      "STANDBY_EXTRA",
      '',
      returnAgreementGrandTotal,
    );

    await db
        .collection("BILLS")
        .doc("${customerData.route}_$key")
        .set(salesMap);
    session.trackWrite('BILLS', 'doc');

    await db
        .collection("STOCK_TRANSFER")
        .doc("${customerData.route}_$key")
        .set(salesMap);
    session.trackWrite('STOCK_TRANSFER', 'doc');

    await db
        .collection("TRANSACTIONS")
        .doc("${customerData.route}_$key")
        .set(salesMap, SetOptions(merge: true));
    session.trackWrite('TRANSACTIONS', 'doc');

    if (userData["job_role"] == "Sales Executive") {
      await db
          .collection("STOCKS")
          .doc(loginUserId)
          .collection("STOCK_TRANSFER")
          .doc("${customerData.route}_$key")
          .set(salesMap);
      session.trackWrite('STOCKS', 'doc');

      salesExecutiveProvider.updateFiveGallonStock(
          loginUserId: loginUserId, billId: "${customerData.route}_$key");
    } else if (userData["job_role"] == "Service Technician") {
      String routeId = await fetchCustomerRouteId(customerData.route);
      await db
          .collection("STOCKS")
          .doc(routeId)
          .collection("STOCK_TRANSFER")
          .doc("${customerData.route}_$key")
          .set(salesMap);
      session.trackWrite('STOCKS', 'doc');

      await decrementInStocks(
        routeId,
        userData["regionId"] ?? "",
        customerData.route,
        "${customerData.route}_$key",
        userData["userId"] ?? "",
        customerData,
        DateTime.now().toIso8601String(),
      );
    } else {
      await db
          .collection("STOCKS")
          .doc(routeIdString)
          .collection("STOCK_TRANSFER")
          .doc("${customerData.route}_$key")
          .set(salesMap);
      session.trackWrite('STOCKS', 'doc');

      // await decrementInStocks(
      //   routeIdString,
      //   userData["regionId"] ?? "",
      //   customerData.route,
      //   "${customerData.route}_$key",
      //   userData["userId"] ?? "",
      //   customerData,
      // );
    }

    print("Standby Extra Agreement created successfully with billId: $key");
  }

  Future<String> fetchCustomerRouteId(String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerRouteId',
    );
    final query = await db
        .collection("ROUTES")
        .where("ROUTE_NO", isEqualTo: routeNumber)
        .get();
    session.trackRead('STOCKS', 'query', 1);
    session.end();

    if (query.docs.isNotEmpty) {
      Map<String, dynamic> map = query.docs.first.data();
      return map["ROUTE_ID"]?.toString() ?? "";
    }
    return "";
  }

  /// service product pick up

  TextEditingController pickUpProductSerialCt = TextEditingController();
  setPickupProductData(String scannedData) {
    pickUpProductSerialCt.text = scannedData;
    notifyListeners();
  }

  changeCustomerDeposit() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'changeCustomerDeposit',
    );
    final qq = await db
        .collection("CUSTOMERS")
        .where("LOOP_NUMBER", isEqualTo: 20)
        .where("REGION_ID", isEqualTo: "1756891204994000")
        .where("ROUTE_NUMBER", isEqualTo: "8086")
        .where("DELIVERY_DAY_LOWERCASE",
            isEqualTo: "tuesday") // lowercase aanu field
        .get();
    session.trackRead('STOCKS', 'query', qq.docs.length);

    for (var ee in qq.docs) {
      Map<String, dynamic> map = ee.data();
      // FIVE_GALLON_BOTTLE
      // Map<String, dynamic> bottle = Map<String, dynamic>.from(map["FIVE_GALLON_BOTTLE"]);
      //
      // // Deposit update
      // bottle["DEPOSIT"] = 6;
      //
      // // DSR_BOTTLES calculate
      // int newDSR = (bottle["DEPOSIT"] ?? 0) + (bottle["FACILITY"] ?? 0);
      //
      // // Firestore update
      // await db.collection("CUSTOMERS").doc(ee.id).update({
      //   "FIVE_GALLON_BOTTLE": bottle,
      //   "DSR_BOTTLES": newDSR,
      // });
      session.trackUpdate('STOCKS', 'doc');
      await db.collection("CUSTOMERS").doc(ee.id).delete();
      session.trackDelete('STOCKS', 'doc');

      print(
          "Updated Customer ${map["CUSTOMER_NAME_LOWERCASE"]} → DEPOSIT: 6, DSR_BOTTLES: ");
    }
    session.end();
  }

  bool servicePickUpLoader = false;
  isLoadingPickUp(bool value) {
    servicePickUpLoader = value;
    notifyListeners();
  }

  Future<ServiceProductModel?> getServiceProductIfExists(
      String serialNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getServiceProductIfExists',
    );
    final querySnapshot = await db
        .collection("SERIAL_NUMBER") // 👈 change to your real collection name
        .where("SERIAL_NUMBER", isEqualTo: serialNumber.trim())
        .where("STATUS",
            isEqualTo: 'ACTIVE') // only if STATUS exists for products
        .limit(1)
        .get();
    session.trackRead('STOCKS', 'query', querySnapshot.docs.length);
    session.end();

    if (querySnapshot.docs.isNotEmpty) {
      final data = querySnapshot.docs.first.data();
      return ServiceProductModel.fromMap(data);
    } else {
      return null;
    }
  }

  DateTime selectedDate = DateTime.now();
  DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);

  void setDateBmSalesFilter(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  void setCurrentMonthBmSalesFilter(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  DateTime? selectedFromDateSalesMenBM;
  DateTime? selectedToDateSalesMenBM;

  void clearFilterDates() {
    selectedFromDateSalesMenBM = null;
    selectedToDateSalesMenBM = null;
    notifyListeners();
  }

  Future<void> fromDatePickerSalesMenBM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesMenBM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesMenBM) {
      selectedFromDateSalesMenBM = picked;
      // Reset to-date if it’s before from-date
      if (selectedToDateSalesMenBM != null &&
          selectedToDateSalesMenBM!.isBefore(picked)) {
        selectedToDateSalesMenBM = null;
      }
      notifyListeners();
    }
  }

  Future<void> toDatePickerSalesMenBM(BuildContext context, String selectedType,
      String routeID, String regionID, String routeNo, String section) async {
    // ✅ Step 1: Validate if from-date is selected first
    if (selectedFromDateSalesMenBM == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Center(child: Text("Please select 'From Date' first.")),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // ✅ Step 2: Pick To-Date after From-Date
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesMenBM ?? selectedFromDateSalesMenBM!,
      firstDate: selectedFromDateSalesMenBM!,
      lastDate: DateTime(2050),
    );

    // ✅ Step 3: Validate selection
    if (picked != null && picked != selectedToDateSalesMenBM) {
      if (picked.isBefore(selectedFromDateSalesMenBM!)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Center(child: Text("To Date must be after From Date.")),
            duration: Duration(seconds: 2),
          ),
        );
        return;
      }

      selectedToDateSalesMenBM = picked;

      DateTime firstDate = DateTime(selectedToDateSalesMenBM!.year,
          selectedToDateSalesMenBM!.month, selectedToDateSalesMenBM!.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      print('$selectedFromDateSalesMenBM START DATE ');
      print('$endDate END DATE ${selectedType.toLowerCase()}');

      fetchSaleBuildingsFromToDatesFilter(
          context,
          selectedType.toLowerCase(),
          selectedFromDateSalesMenBM,
          endDate,
          routeID,
          routeNo,
          regionID,
          section);
      notifyListeners();
    }
  }

  /// For Branch manager date wise filter code is below

  Future<void> fetchSaleBuildingsFromToDatesFilter(
    BuildContext context,
    String type, // "cancelled", "completed", "pending"
    DateTime? startDate,
    DateTime? endDate,
    String routeId,
    String routeNumber,
    String regionId,
    String section,
  ) async {
    // 🔹 Step 1: Validate dates before calling Firestore
    if (startDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select 'From Date' first."),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select 'To Date' first."),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (endDate.isBefore(startDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("'To Date' must be after 'From Date'."),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // 🔹 Step 2: Start loading
    isBuildingLoad = true;
    clearHomeCts();
    notifyListeners();

    try {
      // 🔹 Step 3: Fetch based on type
      if (type == "cancelled") {
        salesBuildingsData = await fetchCancelledSaleCustomersBMFilter(
          startDate,
          endDate,
          routeId,
          routeNumber,
          regionId,
          section,
        );
      } else if (type == "completed") {
        salesBuildingsData = await fetchCompletedSaleCustomersForBMReport(
          startDate,
          endDate,
          routeId,
          routeNumber,
          regionId,
          section,
        );
      } else if (type == "pending") {
        salesBuildingsData = await fetchPendingSaleCustomersBMfilter(
          startDate,
          endDate,
          routeId,
          routeNumber,
          regionId,
          section,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Invalid type: $type")),
        );
        return;
      }

      // 🔹 Step 4: Filter & count total enquiries
      filterSalesBuildingsData = salesBuildingsData;

      int count = filterSalesBuildingsData?.buildings.values.fold<int>(
            0,
            (total, building) =>
                total +
                building.floors.values.fold<int>(
                  0,
                  (floorTotal, floor) => floorTotal + floor.enquiries.length,
                ),
          ) ??
          0;

      if (type == "cancelled") {
        cancelledBuildingCustomersCount = count;
      } else if (type == "completed") {
        completedBuildingCustomersCount = count;
      } else if (type == "pending") {
        pendingBuildingCustomersCount = count;
      }

      print('✅ $type customers count: $count');
    } catch (e) {
      print("❌ Error fetching sale buildings ($type): $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading $type buildings: $e")),
      );
    } finally {
      isBuildingLoad = false;
      notifyListeners();
    }
  }

  Future<BuildingsData> fetchCompletedSaleCustomersForBMReport(
    DateTime startDate,
    DateTime endDate,
    String routeId,
    String routeNumber,
    String regionId,
    String section,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCompletedSaleCustomersForBMReport',
    );
    try {
      // 🗓️ Step 1: Generate list of weekdays between startDate and endDate
      List<String> deliveryDays = [];
      DateTime current = startDate;
      while (current.isBefore(endDate.add(const Duration(days: 1)))) {
        deliveryDays.add(DateFormat('EEEE').format(current));
        current = current.add(const Duration(days: 1));
      }
      deliveryDays = deliveryDays.toSet().toList(); // remove duplicates

      // 🗂️ Step 2: Run queries in parallel
      final results = await Future.wait([
        // Query 1: Customers matching ANY weekday in the range
        db
            .collection('CUSTOMERS')
            .where("SECTION", isEqualTo: section)
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("DELIVERY_DAY", arrayContainsAny: deliveryDays)
            .get(),

        // Query 2: Completed bills in the date range
        db
            .collection("STOCKS")
            .doc(routeId)
            .collection("STOCK_TRANSFER")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("ADDED_TYPE", isEqualTo: "DSR")
            .where("STATUS", isEqualTo: "COMPLETED")
            .orderBy('ADDED_BY_DATE', descending: true)
            .get(),

        // Query 3: Driver sales in the range
        db
            .collection("DRIVER_SALES")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),
      ]);

      final customersSnapshot = results[0];
      final billQuerySnapshot = results[1];
      final driverSalesSnapshot = results[2];

      session.trackRead('CUSTOMERS', 'query', customersSnapshot.docs.length);
      session.trackRead('STOCKS', 'query', billQuerySnapshot.docs.length);
      session.trackRead(
          'DRIVER_SALES', 'query', driverSalesSnapshot.docs.length);

      // 🧭 Step 3: Build fast lookup maps
      Map<String, Map<String, dynamic>> customerMap = {};
      for (var doc in customersSnapshot.docs) {
        Map<String, dynamic> data = doc.data();
        data['id'] = doc.id;
        String customerId = (data["CUSTOMER_ID"] ?? "").toString();
        if (customerId.isNotEmpty) {
          customerMap[customerId] = data;
        }
      }

      // 🧾 Step 4: Link customers with their latest bill date and DSR snapshot
      Map<String, Timestamp> customerBillDates = {};
      Map<String, int> customerBillDsr = {};
      for (var doc in billQuerySnapshot.docs) {
        final bData = doc.data();
        String customerId = (bData["CUSTOMER_ID"] ?? "").toString();
        if (customerId.isNotEmpty && customerMap.containsKey(customerId)) {
          customerBillDates.putIfAbsent(
              customerId, () => bData["ADDED_BY_DATE"] as Timestamp);
          if (!customerBillDsr.containsKey(customerId)) {
            int dsr = 0;
            final initDsr = bData["INITIAL_DSR_BOTTLES"];
            if (initDsr is int) {
              dsr = initDsr;
            } else if (initDsr is double) {
              dsr = initDsr.toInt();
            } else if (initDsr is String) {
              dsr = int.tryParse(initDsr) ?? 0;
            }

            if (dsr <= 0) {
              int baseDsr = 0;
              final rawDsr =
                  bData["DSR_BOTTLES"] ?? bData["FILLED_FIVE_GALLON_BOTTLE"];
              if (rawDsr is int) {
                baseDsr = rawDsr;
              } else if (rawDsr is double) {
                baseDsr = rawDsr.toInt();
              } else if (rawDsr is String) {
                baseDsr = int.tryParse(rawDsr) ?? 0;
              }

              int returnBottles = 0;
              final rawReturn = bData["RETURN_BOTTLES"];
              if (rawReturn is int) {
                returnBottles = rawReturn;
              } else if (rawReturn is double) {
                returnBottles = rawReturn.toInt();
              } else if (rawReturn is String) {
                returnBottles = int.tryParse(rawReturn) ?? 0;
              }

              int lostBottles = 0;
              final rawLost = bData["LOST_BOTTLES"];
              if (rawLost is int) {
                lostBottles = rawLost;
              } else if (rawLost is double) {
                lostBottles = rawLost.toInt();
              } else if (rawLost is String) {
                lostBottles = int.tryParse(rawLost) ?? 0;
              }

              dsr = baseDsr + returnBottles + lostBottles;
            }

            if (dsr > 0) {
              customerBillDsr[customerId] = dsr;
            }
          }
        }
      }

      // 🧩 Step 5: Build sorted customer list
      List<Map<String, dynamic>> filteredCustomers =
          customerBillDates.keys.map((customerId) {
        Map<String, dynamic> customerData = Map.from(customerMap[customerId]!);
        customerData['BILL_DATE'] = customerBillDates[customerId];
        if (customerBillDsr.containsKey(customerId)) {
          customerData['DSR_BOTTLES'] = customerBillDsr[customerId];
        }
        return customerData;
      }).toList();

      filteredCustomers.sort((a, b) {
        final dateA = a['BILL_DATE'] as Timestamp? ?? Timestamp(0, 0);
        final dateB = b['BILL_DATE'] as Timestamp? ?? Timestamp(0, 0);
        return dateB.compareTo(dateA);
      });

      // 🏢 Step 6: Get building IDs from driver sales
      Set<String> buildingIdsSet = driverSalesSnapshot.docs
          .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
          .where((id) => id.isNotEmpty)
          .toSet();

      List<String> buildingIds = buildingIdsSet.toList();

      return BuildingsData.fromEnquiries(
          filteredCustomers, buildingIds, {}, {});
    } catch (e) {
      print('Error fetching completed sale customers: $e');
      rethrow;
    } finally {
      session.end();
    }
  }

  Future<BuildingsData> fetchCancelledSaleCustomersBMFilter(
    DateTime startDate,
    DateTime endDate,
    String routeId,
    String routeNumber,
    String regionId,
    String section,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCancelledSaleCustomersBMFilter',
    );
    try {
      // 🗓️ Step 1: Generate all weekdays between startDate and endDate
      List<String> deliveryDays = [];
      DateTime current = startDate;
      while (current.isBefore(endDate.add(const Duration(days: 1)))) {
        deliveryDays.add(DateFormat('EEEE').format(current));
        current = current.add(const Duration(days: 1));
      }
      deliveryDays = deliveryDays.toSet().toList(); // remove duplicates

      // 🗂️ Step 2: Fetch data in parallel for speed
      final results = await Future.wait([
        // Query 1: Cancelled bills in the date range
        db
            .collection('BILLS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("SECTION", isEqualTo: section)
            .where("STATUS", isEqualTo: "CANCELLED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .orderBy("ADDED_BY_DATE", descending: true)
            .get(),

        // Query 2: Completed bills in the same date range
        db
            .collection("STOCKS")
            .doc(routeId)
            .collection("STOCK_TRANSFER")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("SECTION", isEqualTo: section)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get(),

        // Query 3: Fetch customers by delivery day (to match actual customers for the date range)
        db
            .collection('CUSTOMERS')
            .where("SECTION", isEqualTo: section)
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("DELIVERY_DAY", arrayContainsAny: deliveryDays)
            .get(),
      ]);

      final cancelledSnapshot = results[0];
      final completedSnapshot = results[1];
      final customersSnapshot = results[2];

      session.trackRead('BILLS', 'query', cancelledSnapshot.docs.length);
      session.trackRead('STOCKS', 'query', completedSnapshot.docs.length);
      session.trackRead('CUSTOMERS', 'query', customersSnapshot.docs.length);

      // 🧭 Step 3: Build customer lookup for fast mapping
      Map<String, Map<String, dynamic>> customerMap = {};
      for (var doc in customersSnapshot.docs) {
        Map<String, dynamic> data = doc.data();
        data['id'] = doc.id;
        String customerId = (data["CUSTOMER_ID"] ?? "").toString();
        if (customerId.isNotEmpty) {
          customerMap[customerId] = data;
        }
      }

      // 🧾 Step 4: Process cancelled bills
      List<Map<String, dynamic>> cancelledData = [];
      Set<String> cancelledCustomerIds = {};

      for (var doc in cancelledSnapshot.docs) {
        final data = doc.data();
        data['id'] = doc.id;

        String customerId = (data["CUSTOMER_ID"] ?? "").toString();
        if (customerId.isNotEmpty && customerMap.containsKey(customerId)) {
          cancelledData.add(data);
          cancelledCustomerIds.add(customerId);
        }
      }

      // 🧩 Step 5: Exclude customers who have completed bills
      Set<String> completedCustomerIds = completedSnapshot.docs
          .map((doc) => (doc.data()["CUSTOMER_ID"] ?? "").toString())
          .where((id) => id.isNotEmpty)
          .toSet();

      final filteredData = cancelledData
          .where((data) => !completedCustomerIds.contains(data["CUSTOMER_ID"]))
          .toList();

      // ✅ Step 6: Return final mapped structure
      return BuildingsData.fromEnquiries(filteredData, [], {}, {});
    } catch (e) {
      print('Error fetching cancelled sale customers: $e');
      rethrow;
    } finally {
      session.end();
    }
  }

  Future<BuildingsData> fetchPendingSaleCustomersBMfilter(
    DateTime startDate,
    DateTime endDate,
    String routeId,
    String routeNumber,
    String regionId,
    String section,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPendingSaleCustomersBMfilter',
    );
    try {
      // Step 1: Generate all weekdays between startDate and endDate
      List<String> deliveryDays = [];
      DateTime current = startDate;
      while (current.isBefore(endDate.add(const Duration(days: 1)))) {
        deliveryDays.add(DateFormat('EEEE').format(current));
        current = current.add(const Duration(days: 1));
      }
      deliveryDays = deliveryDays.toSet().toList(); // remove duplicates

      // Step 2: Fetch data in parallel
      final results = await Future.wait([
        // Customers with delivery day in range
        db
            .collection('CUSTOMERS')
            .where("SECTION", isEqualTo: section)
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
            .where("DELIVERY_DAY", arrayContainsAny: deliveryDays)
            .get(),

        // Stock transfer/bills in date range
        db
            .collection("STOCKS")
            .doc(routeId)
            .collection("STOCK_TRANSFER")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .get(),

        // Driver sales in date range
        db
            .collection("DRIVER_SALES")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeNumber)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
            .get(),
      ]);

      final customersSnapshot = results[0];
      final billQuerySnapshot = results[1];
      final driverSalesSnapshot = results[2];

      session.trackRead('CUSTOMERS', 'query', customersSnapshot.docs.length);
      session.trackRead('STOCKS', 'query', billQuerySnapshot.docs.length);
      session.trackRead(
          'DRIVER_SALES', 'query', driverSalesSnapshot.docs.length);

      // Step 3: Map customer data
      Map<String, Map<String, dynamic>> customerMap = {};
      for (var doc in customersSnapshot.docs) {
        Map<String, dynamic> data = doc.data();
        data['id'] = doc.id;
        String customerId = (data["CUSTOMER_ID"] ?? "").toString();
        if (customerId.isNotEmpty) customerMap[customerId] = data;
      }

      // Step 4: Collect billed customer IDs
      Set<String> billedCustomerIds = billQuerySnapshot.docs
          .map((doc) => (doc.data()["CUSTOMER_ID"] ?? "").toString())
          .where((id) => id.isNotEmpty)
          .toSet();

      // Step 5: Filter pending customers
      List<Map<String, dynamic>> filteredCustomers = customerMap.values
          .where((cust) => !billedCustomerIds.contains(cust["CUSTOMER_ID"]))
          .toList();

      // Step 6: Get building IDs from driver sales
      Set<String> buildingIdsSet = driverSalesSnapshot.docs
          .map((doc) => (doc.data()["BUILDING_ID"] ?? "").toString())
          .where((id) => id.isNotEmpty)
          .toSet();

      List<String> buildingIds = buildingIdsSet.toList();

      return BuildingsData.fromEnquiries(
          filteredCustomers, buildingIds, {}, {});
    } catch (e) {
      print('Error fetching pending sale customers: $e');
      rethrow;
    } finally {
      session.end();
    }
  }

  bool couponViewMore = false;
  dismissCouponToggle() {
    couponViewMore = false;
    notifyListeners();
  }

  void couponToggle() {
    couponViewMore = !couponViewMore;
    notifyListeners();
  }

  fetchBranchWisePhoneOrdersForSalesMan(
      String regionId,
      String jobRole,
      String routeNumber,
      String orderStatus,
      DateTime firstDate,
      DateTime endDate,
      String userId) async {
    notifyPhoneOrderLoader(true);
    saleManPhoneOrdersList.clear();
    filterSaleManPhoneOrdersList.clear();

    // Keep everything as a List<QueryDocumentSnapshot>
    List<QueryDocumentSnapshot<Map<String, dynamic>>> queryDocs = [];

    switch (orderStatus) {
      case "PENDING":
        if (jobRole == "Sales Executive") {
          // If you actually need BOTH Pending + Rescheduled
          final pendingQuery = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();

          final rescheduledQuery = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: "Rescheduled")
              .where('PHONE_ORDER_DELIVERY_DATE',
                  isGreaterThanOrEqualTo: firstDate)
              .where('PHONE_ORDER_DELIVERY_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("PHONE_ORDER_DELIVERY_DATE", descending: true)
              .get();

          queryDocs = [
            ...pendingQuery.docs,
            ...rescheduledQuery.docs,
          ];
        } else {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("FROM_WHERE",
                  whereNotIn: ['SALES_EXECUTIVE', 'Sales Executive'])
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();
          final rescheduleSnapshot = await db
              .collection("PHONE_ORDERS")
              .where("FROM_WHERE",
                  whereNotIn: ['SALES_EXECUTIVE', 'Sales Executive'])
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
              .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                  isGreaterThanOrEqualTo: firstDate)
              .where('PHONE_ORDER_RESCHEDULED_DATE_TIME',
                  isLessThanOrEqualTo: endDate)
              .orderBy("PHONE_ORDER_RESCHEDULED_DATE_TIME", descending: true)
              .get();

          queryDocs = [...rescheduleSnapshot.docs, ...snapshot.docs];
        }
        break;
      case "COMPLETED":
        if (jobRole == "Sales Executive") {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("COMPLETED_BY_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        } else {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("FROM_WHERE",
                  whereNotIn: ['SALES_EXECUTIVE', 'Sales Executive'])
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('COMPLETED_BY_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('COMPLETED_BY_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("COMPLETED_BY_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        }
        break;
      case "RESCHEDULED":
        if (jobRole == "Sales Executive") {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        } else {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("FROM_WHERE",
                  whereNotIn: ['SALES_EXECUTIVE', 'Sales Executive'])
              .where("REGION_ID", isEqualTo: regionId)
              .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
              .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
              .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("ADDED_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        }
        break;
      default:
        if (jobRole == "Sales Executive") {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("ASSIGNED_STAFF_ID", arrayContains: userId)
              .where("REGION_ID", isEqualTo: regionId)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('CANCELLED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('CANCELLED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("CANCELLED_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        } else {
          final snapshot = await db
              .collection("PHONE_ORDERS")
              .where("FROM_WHERE",
                  whereNotIn: ['SALES_EXECUTIVE', 'Sales Executive'])
              .where("ASSIGNED_ROUTE", isEqualTo: routeNumber)
              .where("REGION_ID", isEqualTo: regionId)
              .where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)
              .where('CANCELLED_DATE', isGreaterThanOrEqualTo: firstDate)
              .where('CANCELLED_DATE', isLessThanOrEqualTo: endDate)
              .orderBy("CANCELLED_DATE", descending: true)
              .get();
          queryDocs = snapshot.docs;
        }
        break;
    }
    if (queryDocs.isNotEmpty) {
      saleManPhoneOrdersList.clear();
      filterSaleManPhoneOrdersList.clear();

      for (var element in queryDocs) {
        Map<String, dynamic> map = element.data();
        saleManPhoneOrdersList
            .add(SalesManPhoneOrderModel.fromMap(map, orderStatus));
      }

      filterSaleManPhoneOrdersList = saleManPhoneOrdersList;
      notifyListeners();
      notifyPhoneOrderLoader(false);
    } else {
      notifyPhoneOrderLoader(false);
    }
  }

  bool _isProcessing = false;
  bool get isProcessing => _isProcessing;

  dismissSaleBool() {
    _isProcessing = false;
    notifyListeners();
  }

  Future<void> saleRunOnce(Future<void> Function() action) async {
    if (_isProcessing) return; // prevent double click
    _isProcessing = true;
    notifyListeners();

    try {
      await action();
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  Future<void> fetchBMTotalPaidCreditAmount(String routeNo) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBMTotalPaidCreditAmount',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    String? staffId = prefs.getString('userId');

    print('$regionId $routeNo DAAATAAA');
    totalCreditPaidAmount = 0.0;

    try {
      final totalBottleQuery = db
          .collection('CREDIT_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', arrayContains: routeNo)
          .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver']);

      final aggregateQuery = totalBottleQuery
          .aggregate(sum('RECEIVED_AMOUNT')); // Correct aggregation syntax

      final snapshot =
          await aggregateQuery.get(); // Get the AggregateQuerySnapshot
      session.trackRead('STOCKS', 'query', 1);

      totalCreditPaidAmount = snapshot.getSum('RECEIVED_AMOUNT') ??
          0.0; // Use getSum to retrieve the sum

      print("Total Credit Amount: $totalCreditPaidAmount");
    } catch (e) {
      print("Error fetching credit amount: $e");
      totalCreditPaidAmount = 0.0; // Reset on error
    } finally {
      session.end();
    }

    notifyListeners();
  }

  Future<void> fetchCreditAmountForBm(
      String staffId, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditAmountForBm',
    );
    isLoadingCreditAmount = true;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');

    totalCreditAmount = 0.0;

    try {
      final query = db
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver']).where(
              'ROUTE_NUMBER',
              arrayContains: routeNumber);
      // .where('STAFF_ID', isEqualTo: staffId);

      final aggregateSnapshot =
          await query.aggregate(sum('PENDING_AMOUNT')).get();
      session.trackRead('CASHIER_SETTLEMENT', 'query', 1);

      totalCreditAmount = aggregateSnapshot.getSum('PENDING_AMOUNT') ?? 0.0;

      print("Total Credit Amount: $totalCreditAmount");
    } catch (e) {
      print("Error fetching credit amount: $e");
    } finally {
      isLoadingCreditAmount = false;
      notifyListeners();
      session.end();
    }
  }

  ///addCustomer Complaint
  Future<void> addCustomerComplaint(
    String userId,
    String userName,
    String customerCode,
    String selectedComplaints,
    String bottleType,
    int bottleCount,
    String mainSubIssue,
    String complaintDetails,
    String fiveGallonId, {
    Map<String, dynamic>? additionalData,
    CustomerDetailsModel? customerDataSalesMan,
    List<Map<String, dynamic>>? damageItems,
  }) async {
    String complaintId =
        'Complaint${DateTime.now().millisecondsSinceEpoch.toString()}';
    String complaintIdSale = DateTime.now().millisecondsSinceEpoch.toString();
    String orderNumber = generateShortOrderNumber('TK');
    final prefs = await SharedPreferences.getInstance();

    String? userIdSalesMn = prefs.getString('userId');
    String? region = prefs.getString('region');
    String? regionId = prefs.getString('regionId');
    String? jobRole = prefs.getString('job_role');
    String? section = prefs.getString('section');
    final isBottleRelated =
        ['Replacement', 'Quality'].contains(selectedComplaints);

    if ((bottleType == "Water Quality") && (bottleCount > 0)) {
      bottleType = 'Five Gallon Bottle';
    }

    Map<String, dynamic> complaintData = {
      "ORDER_NUMBER": orderNumber,
      "COMPLAINT_ID": complaintId,
      "COMPLAINT_TYPES": selectedComplaints,
      "BOTTLE_TYPE": isBottleRelated ? bottleType : '',
      "BOTTLE_COUNT": isBottleRelated ? bottleCount : 0,
      "MAIN_ISSUE": !isBottleRelated ? bottleType : '',
      "SUB_ISSUE": !isBottleRelated ? mainSubIssue : '',
      "COMPLAINT_DETAILS": complaintDetails,
      "STATUS": "PENDING",
      "CALL_TYPE_STATUS": "PENDING",
      "CUSTOMER_ID": userId,
      "CUSTOMER_NAME": userName,
      "CUSTOMER_CODE": customerCode,
      "ADDED_DATE": DateTime.now(),
      "ADDED_BY": userId,
      'FILLED_FIVE_GALLON_BOTTLE_ID': fiveGallonId,
      "DAMAGE_ITEMS": damageItems ?? [],
    };
    Map<String, dynamic> complaintDataSalesMan = {
      "ORDER_NUMBER": orderNumber,
      "COMPLAINT_ID": complaintIdSale,
      "DOC_ID": complaintIdSale,
      "CALLED_STATUS": "Pending",
      "ADDED_BY_ID": userIdSalesMn,
      "ADDED_BY": jobRole,
      "REGION_ID": regionId,
      "CALL_TYPE":
          selectedComplaints == "Other" ? "OTHERCALL" : selectedComplaints,
      "BOTTLE_TYPE": isBottleRelated ? bottleType : '',
      "BOTTLE_COUNT": isBottleRelated ? bottleCount : 0,
      "MAIN_ISSUE": !isBottleRelated ? bottleType : '',
      "SUB_ISSUE": !isBottleRelated ? mainSubIssue : '',
      "COMPLAINT_DETAILS": complaintDetails,
      "DAMAGE_ITEMS": damageItems ?? [],
      "CALL_TYPE_STATUS": "PENDING",
      "ADDED_DATE": DateTime.now(),
      "CREATED_AT": DateTime.now(),
      'FILLED_FIVE_GALLON_BOTTLE_ID': fiveGallonId,
      "ASSIGNED_ROUTE": (customerDataSalesMan?.route != null &&
              customerDataSalesMan!.route.isNotEmpty)
          ? customerDataSalesMan.route
          : '',
      if (customerDataSalesMan != null) ...{
        'CUSTOMER_PHONE': customerDataSalesMan.customerPhone,
        'CUSTOMER_NAME': customerDataSalesMan.customerName,
        'CUSTOMER_ID': customerDataSalesMan.customerId,
        'CUSTOMER_CODE': customerDataSalesMan.customerCode,
        // 'CUSTOMER_PHONE_NUMBERS': customerDataSalesMan.customerPhoneNumbers,
        'BUILDING_NAME': customerDataSalesMan.buildingName,
        'BUILDING_NUMBER': customerDataSalesMan.buildingNumber,
        'LOCATION': customerDataSalesMan.location,
        'REGION': customerDataSalesMan.region,
        'ROUTE_NUMBER': customerDataSalesMan.route,
        'ROOM_NUMBER': customerDataSalesMan.roomNumber,
        'MAIN_ROAD': customerDataSalesMan.mainRoad,
        'LAND_MARK': customerDataSalesMan.landMark,
        'EMAIL_ID': customerDataSalesMan.email,
        'STREET_NAME': customerDataSalesMan.streetName,
        'CUSTOMER_WHATSAP': customerDataSalesMan.whatsappNumber,
        // 'CUSTOMER_WHATSAPP_NUMBERS': customerDataSalesMan.customerWhatsappNumbers ?? [],
        'CUSTOMER_PRICE': customerDataSalesMan.customerPrice,
        'CUSTOMER_STATUS': customerDataSalesMan.customerStatus,
        'DND_STATUS': customerDataSalesMan.dndStatus,
        // 'PAYMENT_MODE': customerDataSalesMan.paymentMode,
        // 'PAYMENT_TYPE': customerDataSalesMan.paymentType,
        'LATITUDE': customerDataSalesMan.latitude,
        'LONGITUDE': customerDataSalesMan.longitude,
        'SECTION': customerDataSalesMan.section,
        'REMARKS': customerDataSalesMan.remarks,
        'WEEKLY_CONSUMPTION': customerDataSalesMan.weeklyConsumption,
        'CUSTOMER_BACHELOR': customerDataSalesMan.isBachelor,
        'CREDIT_CUSTOMER': customerDataSalesMan.isCreditCustomer,
        'APPROVED_CREDIT_CUSTOMER': customerDataSalesMan.approvedCreditCustomer,
        'DSR_BOTTLES': customerDataSalesMan.dsrBottles,
        'CUSTOMER_CATEGORY': customerDataSalesMan.classification,
      },
    };

    // Add any additional data if provided
    if (additionalData != null) {
      complaintData.addAll(additionalData);
    }

    // For specific complaint types, include the appropriate issues lists
    if (bottleType == 'Water Quality') {
      complaintData['WATER_QUALITY_ISSUES'] =
          additionalData?['waterQualityIssues'] ?? [];
    } else if (bottleType == 'Bottle Quality') {
      complaintData['BOTTLE_QUALITY_ISSUES'] =
          additionalData?['bottleQualityIssues'] ?? [];
    } else if (bottleType == 'Delivery Problems') {
      complaintData['DELIVERY_PROBLEMS'] =
          additionalData?['deliveryProblems'] ?? [];
    } else if (bottleType == 'Salesman Behavior') {
      complaintData['SALESMAN_BEHAVIOR_ISSUES'] =
          additionalData?['salesmanBehavior'] ?? [];
    } else if (bottleType == 'Subscription Issues') {
      complaintData['SUBSCRIPTION_ISSUES'] =
          additionalData?['subscriptionIssues'] ?? [];
    } else if (bottleType == 'Cooler Problems') {
      complaintData['COOLER_PROBLEMS'] =
          additionalData?['coolerProblems'] ?? [];
    } else if (bottleType == 'Bottle Dispenser Issues') {
      complaintData['BOTTLE_DISPENSER_ISSUES'] =
          additionalData?['bottleDispenserIssue'] ?? [];
    }

    Map<String, dynamic> customerData = {};
    try {
      DocumentSnapshot customerDoc =
          await db.collection("CUSTOMERS").doc(userId).get();
      if (customerDoc.exists && customerDoc.data() != null) {
        customerData = customerDoc.data() as Map<String, dynamic>;
      } else {
        DocumentSnapshot detailDoc =
            await db.collection("CUSTOMER_DETAILS").doc(userId).get();
        if (detailDoc.exists && detailDoc.data() != null) {
          customerData = detailDoc.data() as Map<String, dynamic>;
        }
      }
    } catch (e) {
      print("⚠️ Error fetching customer doc in addCustomerComplaint: $e");
    }

    // Retrieve forwarded user details from SharedPreferences

    String forwardedById = prefs.getString('userId') ?? 'Unknown';
    String forwardedByName = prefs.getString('userName') ?? 'Unknown';
    String designationID = prefs.getString('job_role') ?? 'Unknown';
    String? type = prefs.getString('job_role');

    final ticketData = {
      'ORDER_NUMBER': orderNumber,
      'CUSTOMER_ID': userId,
      'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
      'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
      'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
      'FLOOR': customerData['FLOOR'] ?? '',
      'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
      'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
      'CUSTOMER_CODE': customerData['CUSTOMER_CODE'] ?? '',
      'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
      'REGION': customerData['REGION'] ?? '',
      'REGION_ID': customerData['REGION_ID'] ?? '',
      'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
      'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
      'ADDED_BY_NAME': forwardedByName,
      'SEARCHABLE_FIELD': [
        customerData['CUSTOMER_NAME']?.toLowerCase() ?? '',
        customerData['CUSTOMER_PHONE'] ?? '',
        userId.toLowerCase()
      ],
      'DATE': DateTime.now().toLocal().toString().split(' ')[0],
      'TIME': DateTime.now().toLocal().toString().split(' ')[1],
      'FORWARDED_BY_ID': forwardedById,
      'FORWARDED_BY_NAME': forwardedByName,
      'MAIN_ISSUE': bottleType,
      // 'SUB_ISSUE': additionalData,
      'SUB_ISSUE': (additionalData != null && additionalData.values.isNotEmpty)
          ? additionalData.values.first.toString()
          : '',
      // 'SUB_DETAILS_ISSUE': _subDetailComplaint,
      'CREATED_AT': FieldValue.serverTimestamp(),
      'CALL_TYPE': "TICKET",
      'CUSTOMER_STATUS': "PENDING",
      'ADDED_ADMIN_TYPE': type,
    };
    String key = DateTime.now().microsecondsSinceEpoch.toString();
    print('$complaintIdSale complaint idsss $complaintId');
    db
        .collection("CUSTOMER_LOGS")
        .doc(complaintIdSale)
        .set(ticketData, SetOptions(merge: true));
    db
        .collection("CUSTOMER_COMPLAINTS")
        .doc(complaintId)
        .set(complaintData, SetOptions(merge: true));
    await db
        .collection("CUSTOMER_CARE_LOGS")
        .doc(complaintIdSale)
        .set(complaintDataSalesMan, SetOptions(merge: true));

    // 🔔 Send push notification to Sales Manager for Complaint
    try {
      String notificationEndpoint =
          "$backendUrl/api/notifications/send-phone-order";

      final payload = {
        "customerId": userId,
        "customerName": userName,
        "routeNo": customerDataSalesMan?.route ??
            (customerData['ROUTE_NUMBER']?.toString() ?? ''),
        "routeId": customerDataSalesMan?.routeId ??
            (customerData['ROUTE_ID']?.toString() ?? ''),
        "regionId": (customerDataSalesMan?.regionId != null &&
                customerDataSalesMan!.regionId.isNotEmpty)
            ? customerDataSalesMan.regionId
            : (regionId ?? ''),
        "targetRole": "Sales Manager",
        "selectedStaffIds": [],
        "assignedByName": forwardedByName,
        "notificationTitle": "New Complaint Registered",
        "notificationType": "TICKET",
        "callType": "COMPLAINT",
        "mainIssue": bottleType.isNotEmpty ? bottleType : selectedComplaints,
      };

      debugPrint(
          "🚀 [addCustomerComplaint] Posting notification to backend: $notificationEndpoint");
      debugPrint("📦 [addCustomerComplaint] Payload: ${jsonEncode(payload)}");

      http
          .post(
        Uri.parse(notificationEndpoint),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(payload),
      )
          .then((response) {
        debugPrint(
            "✅ [addCustomerComplaint] Backend Response Status: ${response.statusCode}, Body: ${response.body}");
      }).catchError((e) {
        debugPrint(
            "⚠️ [addCustomerComplaint] Error triggering notification: $e");
      });
    } catch (e) {
      debugPrint("⚠️ [addCustomerComplaint] Notification block error: $e");
    }

    // getCustomerComplaints();
    notifyListeners();
  }

  /// add customer complaint in customerapp
  Future<void> addCustomerComplaintCustApp(
    String userId,
    String userName,
    String selectedComplaints,
    String bottleType,
    int bottleCount,
    String mainSubIssue,
    String complaintDetails,
    String fiveGallonId, {
    Map<String, dynamic>? additionalData,
    CustomerDetailsModel? customerDataSalesMan,
  }) async {
    String complaintId =
        'Complaint${DateTime.now().millisecondsSinceEpoch.toString()}';
    String complaintIdSale = DateTime.now().millisecondsSinceEpoch.toString();
    String orderNumber = generateShortOrderNumber('TK');
    final prefs = await SharedPreferences.getInstance();

    String? userIdSalesMn = prefs.getString('customerId');
    String? region = prefs.getString('region');
    String? regionId = prefs.getString('regionId');
    // String? jobRole = prefs.getString('job_role');
    // String? section = prefs.getString('section');
    final isBottleRelated =
        ['Replacement', 'Quality'].contains(selectedComplaints);

    if ((bottleType == "Water Quality") && (bottleCount > 0)) {
      bottleType = 'Five Gallon Bottle';
    }

    Map<String, dynamic> complaintData = {
      "ORDER_NUMBER": orderNumber,
      "COMPLAINT_ID": complaintId,
      "COMPLAINT_TYPES": selectedComplaints,
      "BOTTLE_TYPE": isBottleRelated ? bottleType : '',
      "BOTTLE_COUNT": isBottleRelated ? bottleCount : 0,
      "MAIN_ISSUE": !isBottleRelated ? bottleType : '',
      "SUB_ISSUE": !isBottleRelated ? mainSubIssue : '',
      "COMPLAINT_DETAILS": complaintDetails,
      "STATUS": "PENDING",
      "CALL_TYPE_STATUS": "PENDING",
      'ADDED_FROM': 'CUSTOMER_APP',
      "CUSTOMER_ID": userId,
      "CUSTOMER_NAME": userName,
      "ADDED_DATE": DateTime.now(),
      "ADDED_BY": userId,
      'FILLED_FIVE_GALLON_BOTTLE_ID': fiveGallonId,
    };
    Map<String, dynamic> complaintDataSalesMan = {
      "ORDER_NUMBER": orderNumber,
      "COMPLAINT_ID": complaintIdSale,
      "DOC_ID": complaintIdSale,
      "CALLED_STATUS": "Pending",
      'ADDED_FROM': 'CUSTOMER_APP',
      "ADDED_BY_ID": userIdSalesMn,
      'ADDED_BY': "CUSTOMER",
      // "ADDED_BY": jobRole,
      "REGION_ID": regionId,
      "CALL_TYPE":
          selectedComplaints == "Other" ? "OTHERCALL" : selectedComplaints,
      "BOTTLE_TYPE": isBottleRelated ? bottleType : '',
      "BOTTLE_COUNT": isBottleRelated ? bottleCount : 0,
      "MAIN_ISSUE": !isBottleRelated ? bottleType : '',
      "SUB_ISSUE": !isBottleRelated ? mainSubIssue : '',
      "COMPLAINT_DETAILS": complaintDetails,
      "CALL_TYPE_STATUS": "PENDING",
      "ADDED_DATE": DateTime.now(),
      "CREATED_AT": DateTime.now(),
      'FILLED_FIVE_GALLON_BOTTLE_ID': fiveGallonId,
      "ASSIGNED_ROUTE": (customerDataSalesMan?.route != null &&
              customerDataSalesMan!.route.isNotEmpty)
          ? customerDataSalesMan.route
          : '',
      if (customerDataSalesMan != null) ...{
        'CUSTOMER_PHONE': customerDataSalesMan.customerPhone,
        'CUSTOMER_NAME': customerDataSalesMan.customerName,
        'CUSTOMER_ID': customerDataSalesMan.customerId,
        // 'CUSTOMER_PHONE_NUMBERS': customerDataSalesMan.customerPhoneNumbers,
        'BUILDING_NAME': customerDataSalesMan.buildingName,
        'BUILDING_NUMBER': customerDataSalesMan.buildingNumber,
        'LOCATION': customerDataSalesMan.location,
        'REGION': customerDataSalesMan.region,
        'ROUTE_NUMBER': customerDataSalesMan.route,
        'ROOM_NUMBER': customerDataSalesMan.roomNumber,
        'MAIN_ROAD': customerDataSalesMan.mainRoad,
        'LAND_MARK': customerDataSalesMan.landMark,

        'EMAIL_ID': customerDataSalesMan.email,
        'STREET_NAME': customerDataSalesMan.streetName,
        'CUSTOMER_WHATSAP': customerDataSalesMan.whatsappNumber,
        // 'CUSTOMER_WHATSAPP_NUMBERS': customerDataSalesMan.customerWhatsappNumbers ?? [],
        'CUSTOMER_PRICE': customerDataSalesMan.customerPrice,
        'CUSTOMER_STATUS': customerDataSalesMan.customerStatus,
        'DND_STATUS': customerDataSalesMan.dndStatus,
        // 'PAYMENT_MODE': customerDataSalesMan.paymentMode,
        // 'PAYMENT_TYPE': customerDataSalesMan.paymentType,
        'LATITUDE': customerDataSalesMan.latitude,
        'LONGITUDE': customerDataSalesMan.longitude,
        'SECTION': customerDataSalesMan.section,
        'REMARKS': customerDataSalesMan.remarks,
        'WEEKLY_CONSUMPTION': customerDataSalesMan.weeklyConsumption,
        'CUSTOMER_BACHELOR': customerDataSalesMan.isBachelor,
        'CREDIT_CUSTOMER': customerDataSalesMan.isCreditCustomer,
        'APPROVED_CREDIT_CUSTOMER': customerDataSalesMan.approvedCreditCustomer,
        'DSR_BOTTLES': customerDataSalesMan.dsrBottles,
        'CUSTOMER_CATEGORY': customerDataSalesMan.classification,
      },
    };

    // Add any additional data if provided
    if (additionalData != null) {
      complaintData.addAll(additionalData);
    }

    // For specific complaint types, include the appropriate issues lists
    if (bottleType == 'Water Quality') {
      complaintData['WATER_QUALITY_ISSUES'] =
          additionalData?['waterQualityIssues'] ?? [];
    } else if (bottleType == 'Bottle Quality') {
      complaintData['BOTTLE_QUALITY_ISSUES'] =
          additionalData?['bottleQualityIssues'] ?? [];
    } else if (bottleType == 'Delivery Problems') {
      complaintData['DELIVERY_PROBLEMS'] =
          additionalData?['deliveryProblems'] ?? [];
    } else if (bottleType == 'Salesman Behavior') {
      complaintData['SALESMAN_BEHAVIOR_ISSUES'] =
          additionalData?['salesmanBehavior'] ?? [];
    } else if (bottleType == 'Subscription Issues') {
      complaintData['SUBSCRIPTION_ISSUES'] =
          additionalData?['subscriptionIssues'] ?? [];
    } else if (bottleType == 'Cooler Problems') {
      complaintData['COOLER_PROBLEMS'] =
          additionalData?['coolerProblems'] ?? [];
    } else if (bottleType == 'Bottle Dispenser Issues') {
      complaintData['BOTTLE_DISPENSER_ISSUES'] =
          additionalData?['bottleDispenserIssue'] ?? [];
    }

    DocumentSnapshot customerDoc =
        await db.collection("CUSTOMERS").doc(userId).get();

    if (!customerDoc.exists) {}

    Map<String, dynamic> customerData =
        customerDoc.data() as Map<String, dynamic>;

    // Retrieve forwarded user details from SharedPreferences

    String forwardedById = prefs.getString('customerId') ?? 'Unknown';
    String forwardedByName = prefs.getString('customerName') ?? 'Unknown';
    // String designationID = prefs.getString('job_role') ?? 'Unknown';
    // String? type = prefs.getString('job_role');

    final ticketData = {
      'ORDER_NUMBER': orderNumber,
      'CUSTOMER_ID': userId,
      'ADDED_FROM': 'CUSTOMER_APP',
      'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
      'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
      'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
      'FLOOR': customerData['FLOOR'] ?? '',
      'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
      'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
      'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
      'REGION': customerData['REGION'] ?? '',
      'REGION_ID': customerData['REGION_ID'] ?? '',
      'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
      'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
      'ADDED_BY_NAME': forwardedByName,
      'SEARCHABLE_FIELD': [
        customerData['CUSTOMER_NAME']?.toLowerCase() ?? '',
        customerData['CUSTOMER_PHONE'] ?? '',
        userId.toLowerCase()
      ],
      'DATE': DateTime.now().toLocal().toString().split(' ')[0],
      'TIME': DateTime.now().toLocal().toString().split(' ')[1],
      'FORWARDED_BY_ID': forwardedById,
      'FORWARDED_BY_NAME': forwardedByName,
      'MAIN_ISSUE': bottleType,
      // 'SUB_ISSUE': additionalData,
      'SUB_ISSUE': (additionalData != null && additionalData.values.isNotEmpty)
          ? additionalData.values.first.toString()
          : '',
      // 'SUB_DETAILS_ISSUE': _subDetailComplaint,
      'CREATED_AT': FieldValue.serverTimestamp(),
      'ADDED_BY': "CUSTOMER",
      'CALL_TYPE': "TICKET",
      'CALL_TYPE_STATUS': "PENDING",
      'CUSTOMER_STATUS': "PENDING",
      'ADDED_FROM': 'CUSTOMER_APP'
      // 'ADDED_ADMIN_TYPE': type,
    };
    String key = DateTime.now().microsecondsSinceEpoch.toString();
    print('$complaintIdSale complaint idsss $complaintId');
    db
        .collection("CUSTOMER_LOGS")
        .doc(complaintIdSale)
        .set(ticketData, SetOptions(merge: true));
    db
        .collection("CUSTOMER_COMPLAINTS")
        .doc(complaintId)
        .set(complaintData, SetOptions(merge: true));
    db
        .collection("CUSTOMER_CARE_LOGS")
        .doc(complaintIdSale)
        .set(complaintDataSalesMan, SetOptions(merge: true));
    // getCustomerComplaints();
    notifyListeners();
  }

  /// replace update code....

  Future<void> updateReplacementStatus(
    String docId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateReplacementStatus',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');
      String complaintId = "Complaint$docId";
      final complaintsDoc =
          await db.collection('CUSTOMER_COMPLAINTS').doc(complaintId).get();
      session.trackRead('CUSTOMER_COMPLAINTS', 'query', 1);
      if (complaintsDoc.exists) {
        await db.collection('CUSTOMER_COMPLAINTS').doc(complaintId).set({
          'REPLACED_BY_ID': userId,
          'CALLED_STATUS': "Completed",
          'CALL_TYPE_STATUS': "COMPLETED",
          'COMPLETED_DATE': DateTime.now(),
        }, SetOptions(merge: true));
        session.trackWrite('CUSTOMER_COMPLAINTS', 'doc');
      }

      final careLogsDoc =
          await db.collection('CUSTOMER_CARE_LOGS').doc(docId).get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);
      if (careLogsDoc.exists) {
        final Map<String, dynamic> careData =
            (careLogsDoc.data() as Map<String, dynamic>?) ?? {};
        final String activeLogId = (careData['ACTIVE_LOG_ID'] != null &&
                careData['ACTIVE_LOG_ID'].toString().isNotEmpty)
            ? careData['ACTIVE_LOG_ID'].toString()
            : docId;

        await db.collection('CUSTOMER_CARE_LOGS').doc(docId).set({
          'REPLACED_BY_ID': userId,
          'CALLED_STATUS': "Completed",
          'CALL_TYPE_STATUS': "COMPLETED",
          'COMPLETED_DATE': DateTime.now(),
        }, SetOptions(merge: true));
        session.trackWrite('CUSTOMER_CARE_LOGS', 'doc');

        await db.collection('CUSTOMER_LOGS').doc(activeLogId).set({
          'REPLACED_BY_ID': userId,
          'CALLED_STATUS': "Completed",
          'CALL_TYPE_STATUS': "COMPLETED",
          'COMPLETED_DATE': DateTime.now(),
        }, SetOptions(merge: true));
        session.trackWrite('CUSTOMER_LOGS', 'doc');

        await db.collection('CUSTOMER_CARE_PENDING_TASKS').doc(docId).delete();
      }
    } catch (e) {
      print('Error updating bottle count: $e');
    } finally {
      session.end();
    }
  }

  /// lost adjustment increment decrement .............

  int inHandFiveGallonQty = 0;
  Map<String, int> inHandProductQty = {};
  void incrementFiveGallon(CustomerDetailsModel customerData) {
    if (inHandFiveGallonQty < lostDepositQuantity) {
      inHandFiveGallonQty++;
      cancelGrandTotal(customerData);
      notifyListeners();
    }
  }

  void decrementFiveGallon(CustomerDetailsModel customerData) {
    if (inHandFiveGallonQty > 0) {
      inHandFiveGallonQty--;
      cancelGrandTotal(customerData);
      notifyListeners();
    }
  }

  void incrementInHandProduct(
      String productId, CustomerDetailsModel customerData) {
    if (!inHandProductQty.containsKey(productId)) {
      inHandProductQty[productId] = 0;
    }
    int maxQty = lostAccessoriesList
        .firstWhere(
          (item) => item.productId == productId,
          orElse: () => ProductsModel(
              productId: productId,
              productName: "",
              price: 0,
              originalPrice: 0),
        )
        .salesCount;

    if (inHandProductQty[productId]! < maxQty) {
      inHandProductQty[productId] = inHandProductQty[productId]! + 1;
      cancelGrandTotal(customerData);
      notifyListeners();
    }
  }

  void decrementInHandProduct(
      String productId, CustomerDetailsModel customerData) {
    if (inHandProductQty.containsKey(productId) &&
        inHandProductQty[productId]! > 0) {
      inHandProductQty[productId] = inHandProductQty[productId]! - 1;
      cancelGrandTotal(customerData);
      notifyListeners();
    }
  }

  TextEditingController requestRemarkController = TextEditingController();

  void clearRequestRemark() {
    requestRemarkController.clear();
    notifyListeners();
  }

  /// add adjusted data to data base ....

  // Future<void> addLostAdjustMend(CustomerDetailsModel customerDataSalesMan, String remark,BuildContext context)
  // async {
  //   try {
  //     print("clikedddddddddddddddddddd");
  //     final prefs = await SharedPreferences.getInstance();
  //     final salesmanPro = Provider.of<ServiceAgreementProviderForSalesMan>(context,listen: false);
  //     String? userId = prefs.getString('userId');
  //     String? jobRole = prefs.getString('job_role');
  //     String? route = prefs.getString('route');
  //     final FirebaseFirestore db = FirebaseFirestore.instance;
  //     String docId = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //     Map<String, dynamic> productsMap = {};
  //
  //     inHandProductQty.forEach((productId, qty) {
  //       if (qty > 0) {
  //         String productName = "";
  //
  //         final product = cancelledAccessoriesList.firstWhere(
  //               (item) => item.productId == productId,
  //           orElse: () => ProductsModel(
  //             productId: productId,
  //             productName: "",
  //             price: 0,
  //           ),
  //         );
  //
  //         productName = product.productName;
  //
  //         productsMap[productId] = {
  //           "PRODUCT_ID": productId,
  //           "PRODUCT_NAME": productName,
  //           "QUANTITY": qty,
  //         };
  //       }
  //     });
  //
  //     if (inHandFiveGallonQty > 0) {
  //       String fiveGallonId = fiveGallonList.isNotEmpty
  //           ? fiveGallonList.first.productId
  //           : '';
  //
  //       productsMap["FIVE_GALLON_BOTTLE"] = {
  //         "PRODUCT_ID": fiveGallonId,
  //         "PRODUCT_NAME": "Five Gallon Bottle",
  //         "QUANTITY": inHandFiveGallonQty,
  //       };
  //     }
  //
  //
  //     if (productsMap.isEmpty) {
  //       if (customerDataSalesMan.customerStatus == "Cancel" ||
  //           salesmanPro.serviceAgreementCategory == "Cancel") {
  //
  //         cancelledAccessoriesList.forEach((item) {
  //           if (item.salesCount > 0) {
  //             productsMap[item.productId] = {
  //               "PRODUCT_ID": item.productId,
  //               "PRODUCT_NAME": item.productName,
  //               "QUANTITY": item.salesCount,
  //             };
  //           }
  //         });
  //
  //         if (fiveGallonCancelQuantity > 0) {
  //           productsMap["FIVE_GALLON_BOTTLE"] = {
  //             "PRODUCT_ID": "FIVE_GALLON",
  //             "PRODUCT_NAME": "Five Gallon Bottle (Cancel)",
  //             "QUANTITY": fiveGallonCancelQuantity,
  //           };
  //         }
  //       }
  //
  //       if (productsMap.isEmpty) {
  //         print(" No products to add!");
  //         return;
  //       }
  //     }
  //     String callType = "LostAdjustment";
  //
  //     bool hasLostItems =
  //         inHandProductQty.values.any((q) => q > 0) || inHandFiveGallonQty > 0;
  //
  //     if (!hasLostItems &&
  //         (customerDataSalesMan.customerStatus == "Cancel" ||
  //             salesmanPro.serviceAgreementCategory == "Cancel")) {
  //       callType = "CancelAgreement";
  //     }
  //     final logData = {
  //       "CALLED_STATUS":"Pending",
  //       "FROM":"LOST_ADJUSTMENT",
  //       "ADDED_BY_ID": userId,
  //       "ADDED_BY": ["Salesman","Sales Executive","Driver"],
  //       "CALL_TYPE": callType,
  //       "CALL_TYPE_STATUS": "PENDING",
  //       "ADDED_DATE": DateTime.now(),
  //       "CREATED_AT": DateTime.now(),
  //       "ASSIGNED_ROUTE":route,
  //       'DOC_ID': docId,
  //       'CUSTOMER_PHONE': customerDataSalesMan.customerPhone,
  //       'CUSTOMER_NAME': customerDataSalesMan.customerName,
  //       'CUSTOMER_ID': customerDataSalesMan.customerId,
  //       'BUILDING_NAME': customerDataSalesMan.buildingName,
  //       'BUILDING_NUMBER': customerDataSalesMan.buildingNumber,
  //       'LOCATION': customerDataSalesMan.location,
  //       'REGION': customerDataSalesMan.region,
  //       'REGION_ID': customerDataSalesMan.regionId,
  //       'ROUTE_NUMBER': customerDataSalesMan.route,
  //       'ROUTE_ID': customerDataSalesMan.routeId,
  //       'ROOM_NUMBER': customerDataSalesMan.roomNumber,
  //       'MAIN_ROAD': customerDataSalesMan.mainRoad,
  //       'LAND_MARK': customerDataSalesMan.landMark,
  //       'EMAIL_ID': customerDataSalesMan.email,
  //       'STREET_NAME': customerDataSalesMan.streetName,
  //       'CUSTOMER_WHATSAPP': customerDataSalesMan.whatsappNumber,
  //       'CUSTOMER_PRICE': customerDataSalesMan.customerPrice,
  //       'CUSTOMER_STATUS': customerDataSalesMan.customerStatus,
  //       'DND_STATUS': customerDataSalesMan.dndStatus,
  //       'LATITUDE': customerDataSalesMan.latitude,
  //       'LONGITUDE': customerDataSalesMan.longitude,
  //       'SECTION': customerDataSalesMan.section,
  //       'REMARK': remark,
  //       'WEEKLY_CONSUMPTION': customerDataSalesMan.weeklyConsumption,
  //       'CUSTOMER_BACHELOR': customerDataSalesMan.isBachelor,
  //       'CREDIT_CUSTOMER': customerDataSalesMan.isCreditCustomer,
  //       'APPROVED_CREDIT_CUSTOMER': customerDataSalesMan.approvedCreditCustomer,
  //       'DSR_BOTTLES': customerDataSalesMan.dsrBottles,
  //       'CUSTOMER_CATEGORY': customerDataSalesMan.classification,
  //       'PRODUCTS': productsMap,
  //       'CREATED_AT': FieldValue.serverTimestamp(),
  //     };
  //
  //     await db.collection("CUSTOMER_CARE_LOGS").doc(docId).set(logData);
  //
  //     print(" CUSTOMER_CARE_LOGS added successfully with ID: $docId");
  //     clearInHandControllers();
  //
  //     removeCustomerFromFilter(customerDataSalesMan.customerId);
  //     print("Updating customer document for ID: ${customerDataSalesMan.customerId}");
  //
  //   } catch (e) {
  //     print(" Error adding CUSTOMER_CARE_LOGS: $e");
  //   }
  // }

  Future<void> addLostAdjustMend(CustomerDetailsModel customerDataSalesMan,
      String remark, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addLostAdjustMend',
    );
    try {
      print("clikedddddddddddddddddddd");
      final prefs = await SharedPreferences.getInstance();
      final salesmanPro = Provider.of<ServiceAgreementProviderForSalesMan>(
          context,
          listen: false);
      String? userId = prefs.getString('userId');
      String? jobRole = prefs.getString('job_role');
      String? route = prefs.getString('route');
      final FirebaseFirestore db = FirebaseFirestore.instance;
      String docId = DateTime.now().millisecondsSinceEpoch.toString();

      Map<String, dynamic> productsMap = {};

      inHandProductQty.forEach((productId, qty) {
        if (qty > 0) {
          String productName = "";

          final product = cancelledAccessoriesList.firstWhere(
            (item) => item.productId == productId,
            orElse: () => ProductsModel(
              productId: productId,
              productName: "",
              price: 0,
              originalPrice: 0,
            ),
          );

          productName = product.productName;

          productsMap[productId] = {
            "PRODUCT_ID": productId,
            "PRODUCT_NAME": productName,
            "QUANTITY": qty,
          };
        }
      });

      if (inHandFiveGallonQty > 0) {
        String fiveGallonId =
            fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '';

        productsMap["FIVE_GALLON_BOTTLE"] = {
          "PRODUCT_ID": fiveGallonId,
          "PRODUCT_NAME": "Five Gallon Bottle",
          "QUANTITY": inHandFiveGallonQty,
        };
      }

      if (productsMap.isEmpty) {
        if (customerDataSalesMan.customerStatus == "Cancel" ||
            salesmanPro.serviceAgreementCategory == "Cancel") {
          for (var item in cancelledAccessoriesList) {
            if (item.salesCount > 0) {
              productsMap[item.productId] = {
                "PRODUCT_ID": item.productId,
                "PRODUCT_NAME": item.productName,
                "QUANTITY": item.salesCount,
              };
            }
          }

          if (fiveGallonCancelQuantity > 0) {
            productsMap["FIVE_GALLON_BOTTLE"] = {
              "PRODUCT_ID": "FIVE_GALLON",
              "PRODUCT_NAME": "Five Gallon Bottle (Cancel)",
              "QUANTITY": fiveGallonCancelQuantity,
            };
          }
        }

        if (productsMap.isEmpty) {
          print(" No products to add!");
          return;
        }
      }

      Map<String, dynamic> customerMap = {};
      if (customerDataSalesMan.fiveGallonBottle.totalCount > 0) {
        customerMap["FIVE_GALLON_BOTTLE"] = {
          "DEPOSIT": customerDataSalesMan.fiveGallonBottle.deposit,
          "DEPOSIT_PRICE": customerDataSalesMan.fiveGallonBottle.depositPrice,
          "FACILITY": customerDataSalesMan.fiveGallonBottle.facility,
          "FACILITY_PRICE": customerDataSalesMan.fiveGallonBottle.facilityPrice,
          "TOTAL_COUNT":
              customerDataSalesMan.fiveGallonBottle.totalCount.toInt(),
          "TOTAL_PRICE": customerDataSalesMan.fiveGallonBottle.totalPrice,
        };
      }
      Map<String, dynamic> customerProductsMap = {};
      if (customerDataSalesMan.products.isNotEmpty) {
        int baseTime = DateTime.now().millisecondsSinceEpoch;
        int productIndex = 0;

        customerDataSalesMan.products.forEach((key, value) {
          if (value is ProductsModel && value.quantity > 0) {
            String productKey = "${baseTime}_$productIndex";

            customerProductsMap[productKey] = {
              "AGREEMENT_TYPE": value.agreementType.isNotEmpty
                  ? value.agreementType
                  : "CURRENT",
              "CATEGORY": value.productCategory.isNotEmpty
                  ? value.productCategory
                  : "Accessories",
              "IMAGE_URL": value.productImage,
              "NAME": value.productName,
              "PLAN": value.plans.isNotEmpty ? value.plans : "Facility",
              "PRICE": value.price,
              "PRODUCT_ID": value.productId,
              "QUANTITY": value.quantity,
              "REGION": customerDataSalesMan.region,
              "REGION_ID": customerDataSalesMan.regionId,
              "ROUTE_NUMBER": customerDataSalesMan.route,
            };

            productIndex++;
          }
        });
      }

      if (customerProductsMap.isNotEmpty) {
        customerMap["PRODUCTS"] = customerProductsMap;
      }

      String callType = "LostAgreement";

      // bool hasLostItems =
      //     lostDepositQuantity > 0 ||
      //         lostAccessoriesList.any((item) => item.salesCount > 0);
      bool hasLostItems = lostAccessoriesList.any((e) => e.salesCount > 0) ||
          lostDepositFiveGallon > 0 ||
          lostFacilityFiveGallon > 0 ||
          inHandFiveGallonQty > 0 ||
          inHandProductQty.values.any((q) => q > 0);
      if (!hasLostItems && inHandProductQty.values.any((q) => q > 0)) {
        callType = "LostAdjustment";
      }

      if (!hasLostItems &&
          (customerDataSalesMan.customerStatus == "Cancel" ||
              salesmanPro.serviceAgreementCategory == "Cancel")) {
        callType = "CancelAgreement";
      }

      final logData = {
        "CALLED_STATUS": "Pending",
        "FROM": "LOST_ADJUSTMENT",
        "ADDED_BY_ID": userId,
        "ADDED_BY": ["Salesman", "Sales Executive", "Driver"],
        "CALL_TYPE": callType,
        "CALL_TYPE_STATUS": "PENDING",
        "ADDED_DATE": DateTime.now(),
        "CREATED_AT": DateTime.now(),
        "ASSIGNED_ROUTE": route,
        'DOC_ID': docId,
        'CUSTOMER_PHONE': customerDataSalesMan.customerPhone,
        'CUSTOMER_NAME': customerDataSalesMan.customerName,
        'CUSTOMER_ID': customerDataSalesMan.customerId,
        'CUSTOMER_CODE': customerDataSalesMan.customerCode,
        'BUILDING_NAME': customerDataSalesMan.buildingName,
        'BUILDING_NUMBER': customerDataSalesMan.buildingNumber,
        'LOCATION': customerDataSalesMan.location,
        'REGION': customerDataSalesMan.region,
        'REGION_ID': customerDataSalesMan.regionId,
        'ROUTE_NUMBER': customerDataSalesMan.route,
        'ROUTE_ID': customerDataSalesMan.routeId,
        'ROOM_NUMBER': customerDataSalesMan.roomNumber,
        'MAIN_ROAD': customerDataSalesMan.mainRoad,
        'LAND_MARK': customerDataSalesMan.landMark,
        'EMAIL_ID': customerDataSalesMan.email,
        'STREET_NAME': customerDataSalesMan.streetName,
        'CUSTOMER_WHATSAPP': customerDataSalesMan.whatsappNumber,
        'CUSTOMER_PRICE': customerDataSalesMan.customerPrice,
        'CUSTOMER_STATUS': customerDataSalesMan.customerStatus,
        'DND_STATUS': customerDataSalesMan.dndStatus,
        'LATITUDE': customerDataSalesMan.latitude,
        'LONGITUDE': customerDataSalesMan.longitude,
        'SECTION': customerDataSalesMan.section,
        'REMARK': remark,
        'WEEKLY_CONSUMPTION': customerDataSalesMan.weeklyConsumption,
        'DELIVERY_DAY': customerDataSalesMan.serviceDay,
        'DELIVERY_DAYS': customerDataSalesMan.serviceDay,
        'SERVICE_DAY': customerDataSalesMan.serviceDay,
        'SERVICE_DAYS': customerDataSalesMan.serviceDay,
        'CUSTOMER_BACHELOR': customerDataSalesMan.isBachelor,
        'CREDIT_CUSTOMER': customerDataSalesMan.isCreditCustomer,
        'APPROVED_CREDIT_CUSTOMER': customerDataSalesMan.approvedCreditCustomer,
        'DSR_BOTTLES': customerDataSalesMan.dsrBottles,
        'CUSTOMER_CATEGORY': customerDataSalesMan.classification,
        'PRODUCTS': productsMap,
        'CUSTOMER_MAP': customerMap,
        'CREATED_AT': FieldValue.serverTimestamp(),
      };

      await db.collection("CUSTOMER_CARE_LOGS").doc(docId).set(logData);
      session.trackWrite('STOCKS', 'doc');

      print(" CUSTOMER_CARE_LOGS added successfully with ID: $docId");
      clearInHandControllers();

      removeCustomerFromFilter(customerDataSalesMan.customerId);
      print(
          "Updating customer document for ID: ${customerDataSalesMan.customerId}");
    } catch (e) {
      print(" Error adding CUSTOMER_CARE_LOGS: $e");
    } finally {
      session.end();
    }
  }

  void clearInHandControllers() {
    inHandProductQty.clear();
    inHandFiveGallonQty = 0;
    notifyListeners();
  }

  /// update status lostAdjustment............

  Future<void> updateLostAdjustmentStatus({String? agreementId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateLostAdjustmentStatus',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userId');

      if (agreementId != null && agreementId.isNotEmpty) {
        print("Agreement ID coming: $agreementId");

        final complaintsDoc =
            await db.collection('CUSTOMER_CARE_LOGS').doc(agreementId).get();
        session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

        if (complaintsDoc.exists) {
          List<String> docIds = [];

          final agreementsIdField = complaintsDoc.data()?['AGREEMENTS_ID'];

          if (agreementsIdField != null) {
            if (agreementsIdField is List) {
              docIds = List<String>.from(agreementsIdField);
              print("AGREEMENTS_ID is Array: $docIds");
            } else if (agreementsIdField is String) {
              docIds = [agreementsIdField];
              print("AGREEMENTS_ID is String: $docIds");
            }
          } else {
            docIds = [agreementId];
            print("No AGREEMENTS_ID field, using agreementId: $docIds");
          }

          await Future.wait(
            docIds.map((id) async {
              print("Updating document: $id");

              final careLogsDoc =
                  await db.collection('CUSTOMER_CARE_LOGS').doc(id).get();
              session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);
              if (careLogsDoc.exists) {
                await db.collection('CUSTOMER_CARE_LOGS').doc(id).set({
                  'CALLED_STATUS': "Completed",
                }, SetOptions(merge: true));
                session.trackWrite('CUSTOMER_CARE_LOGS', 'doc');
              }

              ticketPendingTasks.removeWhere((item) => item.agreementId == id);
            }).toList(),
          );

          print("All documents updated successfully via agreementId");
        } else {
          print("Document not found: $agreementId");
        }
      } else {
        print("Error: agreementId is null or empty");
      }

      notifyListeners();
    } catch (e) {
      print('Error updating status: $e');
    } finally {
      session.end();
    }
  }

  // Future<void> updateLostAdjustmentStatus(String docId,) async {
  //   try {
  //     print("docid............."+docId);
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? userId = prefs.getString('userId');
  //
  //     final complaintsDoc = await db.collection('CUSTOMER_COMPLAINTS').doc(docId).get();
  //     if (complaintsDoc.exists) {
  //       await db.collection('CUSTOMER_COMPLAINTS').doc(docId).set({
  //         'CALLED_STATUS': "Completed",
  //       }, SetOptions(merge: true));
  //     }
  //
  //     final careLogsDoc = await db.collection('CUSTOMER_CARE_LOGS').doc(docId).get();
  //     if (careLogsDoc.exists) {
  //       await db.collection('CUSTOMER_CARE_LOGS').doc(docId).set({
  //         'CALLED_STATUS': "Completed",
  //       }, SetOptions(merge: true));
  //     }
  //     ticketPendingTasks.removeWhere((item) => item.docId == docId);
  //     notifyListeners();
  //   } catch (e) {
  //     print('Error updating bottle count: $e');
  //   }
  // }

  /// fetch the Lost adjustment counts.........
  int originalLostDeposit = 0;
  int originalLostFacility = 0;
  Map<String, int> originalLostAccessoriesCount = {};
  bool isLoadingLostQuantities = false;
  Future<void> fetchLostQuantities(
      String docId, CustomerDetailsModel customerData, String status) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchLostQuantities',
    );
    try {
      isLoadingLostQuantities = true;
      notifyListeners();
      final docSnapshot =
          await db.collection("CUSTOMER_CARE_LOGS").doc(docId).get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

      final data = docSnapshot.data();
      if (data == null) {
        print("No data found");
        return;
      }

      final productsMap = data.containsKey('PRODUCTS')
          ? data['PRODUCTS'] as Map<String, dynamic>
          : <String, dynamic>{};

      final customerMap = data.containsKey('CUSTOMER_MAP')
          ? data['CUSTOMER_MAP'] as Map<String, dynamic>
          : <String, dynamic>{};

      /// LOST SECTION - FIVE GALLON.....
      if (productsMap.containsKey('FIVE_GALLON_BOTTLE')) {
        final fiveGallonData =
            productsMap['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>;
        int fetchedQty = fiveGallonData['QUANTITY'] ?? 0;
        lostDepositQuantity = fetchedQty;
      }

      /// CANCEL SECTION - FIVE GALLON......
      int productsQty = 0;
      int customerMapQty = 0;

      if (productsMap.containsKey('FIVE_GALLON_BOTTLE')) {
        final fiveGallonData =
            productsMap['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>;
        productsQty = fiveGallonData['QUANTITY'] ?? 0;
      }

      if (customerMap.containsKey('FIVE_GALLON_BOTTLE')) {
        final customerFiveGallon =
            customerMap['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>;
        customerMapQty = customerFiveGallon['TOTAL_COUNT'] ?? 0;
      }

      fiveGallonCancelQuantity = customerMapQty - productsQty;

      if (productsMap.containsKey('FIVE_GALLON_BOTTLE')) {
        final fiveGallonData =
            productsMap['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>;
        int qty = fiveGallonData['QUANTITY'] ?? 0;
        inHandFiveGallonQty = qty;
      }

      productsMap.forEach((key, value) {
        if (key == 'FIVE_GALLON_BOTTLE') return;

        if (value is Map<String, dynamic>) {
          String productId = value['PRODUCT_ID'] ?? '';
          int fetchedQty = value['QUANTITY'] ?? 0;

          if (productId.isEmpty) return;

          for (var item in lostAccessoriesList) {
            if (item.productId == productId) {
              item.salesCount = fetchedQty;
              break;
            }
          }
        }
      });

      Map<String, dynamic> customerProducts = {};
      if (customerMap.containsKey('PRODUCTS')) {
        customerProducts = customerMap['PRODUCTS'] as Map<String, dynamic>;
      }

      /// LOST ACCESSORIES - Direct from PRODUCTS......
      for (var lostItem in lostAccessoriesList) {
        int productsQty = 0;

        productsMap.forEach((key, value) {
          if (key == 'FIVE_GALLON_BOTTLE') return;
          if (value is Map<String, dynamic>) {
            String prodId = value['PRODUCT_ID'] ?? '';
            if (prodId == lostItem.productId) {
              productsQty = value['QUANTITY'] ?? 0;
            }
          }
        });

        lostItem.salesCount = productsQty;
        print("LOST: ${lostItem.productName} = $productsQty");
      }

      /// Save original lost accessories......
      originalLostAccessoriesCount.clear();
      for (var item in lostAccessoriesList) {
        if (item.salesCount > 0) {
          originalLostAccessoriesCount[item.productId] = item.salesCount;
        }
      }

      /// CANCEL ACCESSORIES - CUSTOMER_MAP minus PRODUCTS.....
      for (var cancelItem in cancelledAccessoriesList) {
        int customerQty = 0;
        int productsQty = 0;

        customerProducts.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            String custProductId = value['PRODUCT_ID'] ?? '';
            if (custProductId == cancelItem.productId) {
              customerQty = value['QUANTITY'] ?? 0;
            }
          }
        });

        productsMap.forEach((key, value) {
          if (key == 'FIVE_GALLON_BOTTLE') return;
          if (value is Map<String, dynamic>) {
            String prodId = value['PRODUCT_ID'] ?? '';
            if (prodId == cancelItem.productId) {
              productsQty = value['QUANTITY'] ?? 0;
            }
          }
        });

        cancelItem.quantity = customerQty - productsQty;
        cancelItem.salesCount = cancelItem.quantity;
        print(
            "CANCEL: ${cancelItem.productName} = $customerQty - $productsQty = ${cancelItem.quantity}");
      }

      /// In-hand product quantities....
      inHandProductQty.clear();

      productsMap.forEach((key, value) {
        if (key == 'FIVE_GALLON_BOTTLE') return;

        if (value is Map<String, dynamic>) {
          String productId = value['PRODUCT_ID'] ?? '';
          int fetchedQty = value['QUANTITY'] ?? 0;

          if (productId.isEmpty) return;

          for (var item in cancelledAccessoriesList) {
            if (item.productId == productId && item.plans != "Sale") {
              inHandProductQty[productId] = fetchedQty;
              break;
            }
          }
        }
      });

      // int availableFacilityFromCustomer = customerData.fiveGallonBottle.facility + customerData.approvedFocBottles;
      int availableFacilityFromCustomer =
          customerData.fiveGallonBottle.facility;
      int availableDepositFromCustomer = customerData.fiveGallonBottle.deposit;

      /// LOST FIVE GALLON - Deposit first, then Facility
      int remainingLost = lostDepositQuantity;

      //  Deposit first
      lostDepositFiveGallon = remainingLost < availableDepositFromCustomer
          ? remainingLost
          : availableDepositFromCustomer;
      remainingLost -= lostDepositFiveGallon;

      //  Facility
      lostFacilityFiveGallon = remainingLost < availableFacilityFromCustomer
          ? remainingLost
          : availableFacilityFromCustomer;

      originalLostDeposit = lostDepositFiveGallon;
      originalLostFacility = lostFacilityFiveGallon;

      if (status == "APPROVED") {
        lostFacilityFiveGallon = 0;
        lostDepositFiveGallon = 0;
        for (var item in lostAccessoriesList) {
          item.salesCount = 0;
        }
      }

      /// CANCEL FIVE GALLON - Facility first, then Deposit
      int remainingCancel = fiveGallonCancelQuantity;
      cancelledFacilityFiveGallon =
          remainingCancel < availableFacilityFromCustomer
              ? remainingCancel
              : availableFacilityFromCustomer;
      remainingCancel -= cancelledFacilityFiveGallon;
      cancelledDepositFiveGallon =
          remainingCancel < availableDepositFromCustomer
              ? remainingCancel
              : availableDepositFromCustomer;

      cancelGrandTotal(customerData);
      isLoadingLostQuantities = false;
      notifyListeners();
    } catch (e) {
      print("Error in fetchLostQuantities: $e");
    } finally {
      session.end();
    }
  }

  // Future<String?> getUnifiedRouteId(BuildContext context) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final list = prefs.getStringList('routeId');
  //   if (list != null && list.isNotEmpty) return list.first;
  //
  //   final single = prefs.getString('routeId');
  //   if (single != null && single.isNotEmpty) return single;
  //
  //   showWarningSnackBar(context, '⚠️ Route ID not found in preferences');
  //   return null;
  // }

  Future<String?> getUnifiedRouteId(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final jobRole = prefs.getString('job_role');
    final userId = prefs.getString('userId');

    print('🔍 getUnifiedRouteId - jobRole: $jobRole, userId: $userId');

    if (jobRole == "Sales Executive") {
      print('➡️ Branch: Sales Executive check');
      if (userId != null && userId.isNotEmpty) {
        print('✅ Using userId as stockId: $userId');
        return userId;
      }
      print('❌ No staff ID found for Sales Executive');
      showWarningSnackBar(context, '⚠️ No staff ID found');
      return null;
    }

    print('➡️ Branch: Non-executive (Salesman/Driver) check');
    final list = prefs.getStringList('routeId');
    print('🔍 routeId list: $list');
    if (list != null && list.isNotEmpty) {
      print('✅ Using routeId list.first as stockId: ${list.first}');
      return list.first;
    }

    final single = prefs.getString('routeId');
    print('🔍 routeId single: $single');
    if (single != null && single.isNotEmpty) {
      print('✅ Using routeId single as stockId: $single');
      return single;
    }

    print('❌ Route ID not found in preferences');
    showWarningSnackBar(context, '⚠️ Route ID not found in preferences');
    return null;
  }

  TextEditingController couponNameController = TextEditingController();
  TextEditingController couponIDController = TextEditingController();
  TextEditingController couponLeafPriceController = TextEditingController();
  TextEditingController newPriceController = TextEditingController();

  clearNewPriceController() {
    newPriceController.clear();
    notifyListeners();
  }

  clearCouponNameController() {
    couponNameController.clear();
    notifyListeners();
  }

  setSelectedCoupenDetails(
    String couponName,
    String couponID,
    int leafCount,
    double price,
  ) {
    couponNameController.text = couponName;
    couponIDController.text = couponID;

    // Prevent divide-by-zero crash
    double leafPrice = 0;
    if (leafCount > 0) {
      leafPrice = price / leafCount;
    }

    // Format to avoid long decimal digits
    couponLeafPriceController.text = leafPrice.toStringAsFixed(2);

    notifyListeners();
  }

  List<CouponPurchaseModel> couponPurchaseList = [];
  List<CouponPurchaseModel> customerCouponList = [];
  List<CouponPurchaseModel> combinedFullCoupon = [];
  Future<void> getCustomerCoupons(String region,
      {required String customerId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerCoupons',
    );
    combinedFullCoupon.clear();
    customerCouponList.clear();
    couponPurchaseList.clear();
    log("Fetching coupons for customerId: $customerId");
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection("COUPONS")
          .where("REGION", isEqualTo: region)
          .get();
      session.trackRead('COUPONS', 'query', 1);
      final snapshot1 = await FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .doc(customerId)
          .collection('COUPONS')
          // .collection('COUPON_PURCHASE_DETAILS')
          // .where('CUSTOMER_ID', isEqualTo: customerId)
          ///asif commented for meeeting chagnge januvary 1 2026
          // .collection("COUPONS")
          // .where("REGION", isEqualTo: region)
          .get();
      session.trackRead('CUSTOMERS', 'query', 1);

      couponPurchaseList = snapshot.docs.map((doc) {
        return CouponPurchaseModel.fromDoc(doc.id, doc.data());
      }).toList();
      customerCouponList = snapshot1.docs.map((doc) {
        return CouponPurchaseModel.fromDoc(doc.id, doc.data(),
            isCustomerCoupon: true);
      }).toList();
      combinedFullCoupon = [...couponPurchaseList, ...customerCouponList];
      log("COUPON LOADED: ${couponPurchaseList.length} and Customer Coupons Loaded: ${customerCouponList.length}");
    } catch (e) {
      print("Error fetching coupons: $e");
    } finally {
      session.end();
    }
  }

  void setApprovedFocCount(int focCount) {
    focSelectedCountCT.text = focCount.toString();
    soldFocBottles = focCount;
    notifyListeners();
  }

  void setMFocDetails(int approvedMFOC) {
    mFocSelectedCountCT.text = approvedMFOC.toString();
    soldMFocBottles = approvedMFOC;
    notifyListeners();
  }

  // add enquary for all coupons
  List<CouponPurchaseModel> allCouponsList = [];
  bool _isLoadingAllCoupons = false;

  Future<void> getAllCoupons() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllCoupons',
    );
    print("coupons fetch");

    // Prevent multiple simultaneous calls
    if (_isLoadingAllCoupons) {
      return;
    }

    // If list is already populated, skip fetching
    if (allCouponsList.isNotEmpty) {
      return;
    }

    _isLoadingAllCoupons = true;
    final prefs = await SharedPreferences.getInstance();
    String? regionId = prefs.getString('regionId');
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('COUPONS')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      session.trackRead('COUPONS', 'query', 1);

      allCouponsList = snapshot.docs.map((doc) {
        final data = doc.data();

        return CouponPurchaseModel(
          id: doc.id,
          couponId: data['COUPON_ID'] ?? '',
          couponName: data['NAME'] ?? '',
          price: _parsePrice(data['COUPON_PRICE']), // 🔥 FIXED
          leafCount: (data['LEAF_COUNT'] ?? 0).toInt(),
          leafCalculationPrice: _parsePrice(
              data['COUPON_LEAF_CALCULATION_PRICE'] ?? data['COUPON_PRICE']),
          usedLeafCount: data['USED_LEAF_COUNT'] != null
              ? (data['USED_LEAF_COUNT'] as num).toInt()
              : 0,
          currentStock: data['CURRENT_STOCK'] != null
              ? (data['CURRENT_STOCK'] as num).toInt()
              : 0,
          totalLeaf: data['TOTAL_LEAF'] != null
              ? (data['TOTAL_LEAF'] as num).toInt()
              : 0,
        );
      }).toList();

      print("couponcalled2222222222");
      notifyListeners();
    } catch (e) {
      print("Error fetching coupons: $e");
    } finally {
      _isLoadingAllCoupons = false;
      session.end();
    }
  }

  double _parsePrice(dynamic value) {
    if (value == null) return 0.0;

    // If it's already a number
    if (value is int) return value.toDouble();
    if (value is double) return value;

    // If Firestore stored it as a string
    if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }

    // If it's a Map (your case)
    if (value is Map) {
      // Try common keys
      if (value.containsKey('value')) {
        return _parsePrice(value['value']);
      }
      if (value.containsKey('amount')) {
        return _parsePrice(value['amount']);
      }
    }

    return 0.0;
  }

  /// new cancl with lost logic add  .............
  bool isLostWith = false;
  Future<void> lostWithCancelAdd(
    BuildContext context,
    CustomerDetailsModel customerData,
    String remark,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'lostWithCancelAdd',
    );
    try {
      print("clikeddddddddddddddddddddffffffff");
      final prefs = await SharedPreferences.getInstance();
      final salesmanPro = Provider.of<ServiceAgreementProviderForSalesMan>(
          context,
          listen: false);
      String? userId = prefs.getString('userId');
      String? jobRole = prefs.getString('job_role');
      String? route = prefs.getString('route');
      loadingSales(true);

      String key = DateTime.now().microsecondsSinceEpoch.toString();
      final userData = await getUserData();

      // bool hasLostItems = lostAccessoriesList.any((e) => e.salesCount != 0) ||
      //     lostFacilityFiveGallon > 0 ||
      //     lostDepositFiveGallon > 0;

      bool hasLostItems = lostAccessoriesList.any((e) => e.salesCount > 0) ||
          lostDepositFiveGallon > 0 ||
          lostFacilityFiveGallon > 0 ||
          inHandFiveGallonQty > 0 ||
          inHandProductQty.values.any((q) => q > 0);

      Map<String, dynamic> cancelProductsMap = {};
      int cancelIndex = 0;
      int cancelBaseTime = DateTime.now().millisecondsSinceEpoch;

      for (var accessory in cancelledAccessoriesList) {
        String productKey = "${cancelBaseTime}_$cancelIndex";
        cancelProductsMap[productKey] = {
          "PRODUCT_ID": accessory.productId,
          "PRODUCT_NAME": accessory.productName,
          "PRICE": accessory.price,
          "QUANTITY": accessory.salesCount,
          "TOTAL_PRICE": accessory.price * accessory.salesCount,
          "PLAN_TYPE": accessory.plans,
          "CATEGORY": accessory.productCategory,
          "ADDED_TIME": DateTime.now(),
          "ADDED_TIME_MILLIS": DateTime.now().millisecondsSinceEpoch,
        };
        cancelIndex++;
      }

      final fiveGallonData = {
        "DEPOSIT_PRICE": customerData.fiveGallonBottle.depositPrice,
        "FACILITY_PRICE": customerData.fiveGallonBottle.facilityPrice,
        "DEPOSIT": cancelledDepositFiveGallon,
        // "FACILITY": cancelledFacilityFiveGallon,
        "FACILITY": cancelledFacilityFiveGallon + cancelledFocBottles,
        "TOTAL_PRICE": cancelledDepositFiveGallon *
            customerData.fiveGallonBottle.depositPrice,
        "TOTAL_COUNT": cancelledDepositFiveGallon + cancelledFacilityFiveGallon,
      };
      String finalCallType = "CancelAgreement";

      if (hasLostItems) {
        if (inHandProductQty.values.any((q) => q > 0) ||
            inHandFiveGallonQty > 0) {
          finalCallType = "LostAdjustment";
        } else {
          finalCallType = "LostAgreement";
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

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";
      Map<String, dynamic> cancelAgreementMap = {
        "FOC_CANCELLED": cancelledFocBottles,
        "CALL_TYPE": finalCallType,
        "PRODUCTS": cancelProductsMap,
        "FIVE_GALLON_BOTTLE": fiveGallonData,
        "BILL_ID": "${customerData.route}_$key",
        "AGREEMENT_TYPE": "CANCEL",
        "AGREEMENT_ID": "Cl$key",
        "DSR_BOTTLES": customerData.dsrBottles,
        "REQUIRED_BOTTLES": customerData.dsrBottles,
        "CUSTOMER_CATEGORY": customerData.classification,
        "CUSTOMER_ID": customerData.customerId,
        "CUSTOMER_NAME": customerData.customerName,
        "CUSTOMER_PHONE": customerData.customerPhone,
        "STREET": customerData.streetName,
        "BUILDING_NAME": customerData.buildingName,
        "BUILDING_NUMBER": customerData.buildingNumber,
        "BUILDING_ID": customerData.buildingId,
        "LANDMARK": customerData.landMark,
        "REGION_ID": customerData.regionId,
        "REGION": customerData.region,
        "FLOOR": customerData.floor,
        "ROOM_NUMBER": customerData.roomNumber,
        "ROUTE_NUMBER": customerData.route,
        "RETURN_AMOUNT": cancelAgreementDepositReturnAmount,
        "TOTAL_PRICE": cancelAgreementTotalAmount,
        "TOTAL_BILL_AMOUNT": cancelAgreementGrandTotal,
        "GRAND_TOTAL": cancelAgreementGrandTotal,
        "CANCELLED_REMARKS": remark,
        "REQUEST_REMARK": remark,
        "REQUEST_STATUS": "PENDING",
        "REQUEST_TYPE": hasLostItems ? "CANCEL_WITH_LOST" : "CANCEL_ONLY",
        "ADDED_BY_ID": userData["userId"] ?? "",
        "ADDED_BY_NAME": userData["userName"] ?? "",
        "ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
        "ADDED_BY_DATE": addedDate,
        "ADDED_ADMIN_TYPE": (userData["job_role"] ?? "").toUpperCase(),
        "ADDED_BY_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
        "SEARCHABLE_FIELD": [
          customerData.customerName.toLowerCase(),
          customerData.customerPhone,
          customerData.customerId.toLowerCase(),
        ],
        "CALLED_STATUS": "Pending",
        "FROM": "LOST_ADJUSTMENT",
        "ADDED_BY": ["Salesman", "Sales Executive", "Driver"],
        "CALL_TYPE_STATUS": "PENDING",
        "ADDED_DATE": DateTime.now(),
        "CREATED_AT": DateTime.now(),
        "ASSIGNED_ROUTE": route,
        'DOC_ID': ["Cl$key", "Lt$key"],
        'LOCATION': customerData.location,
        'ROUTE_ID': customerData.routeId,
        'MAIN_ROAD': customerData.mainRoad,
        'LAND_MARK': customerData.landMark,
        'EMAIL_ID': customerData.email,
        'STREET_NAME': customerData.streetName,
        'CUSTOMER_WHATSAPP': customerData.whatsappNumber,
        'CUSTOMER_PRICE': customerData.customerPrice,
        'CUSTOMER_STATUS': customerData.customerStatus,
        'CUSTOMER_CODE': customerData.customerCode,
        'DND_STATUS': customerData.dndStatus,
        'LATITUDE': customerData.latitude,
        'LONGITUDE': customerData.longitude,
        'SECTION': customerData.section,
        'REMARK': remark,
        'WEEKLY_CONSUMPTION': customerData.weeklyConsumption,
        'DELIVERY_DAY': customerData.serviceDay,
        'DELIVERY_DAYS': customerData.serviceDay,
        'SERVICE_DAY': customerData.serviceDay,
        'SERVICE_DAYS': customerData.serviceDay,
        'CUSTOMER_BACHELOR': customerData.isBachelor,
        'CREDIT_CUSTOMER': customerData.isCreditCustomer,
        'APPROVED_CREDIT_CUSTOMER': customerData.approvedCreditCustomer,
        'EFFECTIVE_DATE': Timestamp.now(),
      };

      print('$hasLostItems Has Lost Items ');
      if (hasLostItems) {
        Map<String, dynamic> lostProductsMap = {};
        int lostIndex = 0;
        int lostBaseTime = DateTime.now().millisecondsSinceEpoch + 100;

        Map<String, dynamic> productsMap = {};

        inHandProductQty.forEach((productId, qty) {
          if (qty > 0) {
            String productName = "";

            final product = cancelledAccessoriesList.firstWhere(
              (item) => item.productId == productId,
              orElse: () => ProductsModel(
                productId: productId,
                productName: "",
                price: 0,
                originalPrice: 0,
              ),
            );

            productName = product.productName;

            productsMap[productId] = {
              "PRODUCT_ID": productId,
              "PRODUCT_NAME": "$productName (Lost Ad)",
              "QUANTITY": qty,
              "PRICE": product.price,
            };
          }
        });
        print("ifsectionnnnnnnnnnnnnnnnnnnnnnn1");
        if (inHandFiveGallonQty > 0) {
          print("inHandFiveGallonQty....$inHandFiveGallonQty");
          String fiveGallonId =
              fiveGallonList.isNotEmpty ? fiveGallonList.first.productId : '';

          productsMap["FIVE_GALLON_BOTTLE"] = {
            "PRODUCT_ID": fiveGallonId,
            "PRODUCT_NAME": "Five Gallon Bottle(Lost Ad)",
            "QUANTITY": inHandFiveGallonQty,
          };
        }

        if (productsMap.isEmpty) {
          if (customerData.customerStatus == "Cancel" ||
              salesmanPro.serviceAgreementCategory == "Cancel") {
            for (var item in cancelledAccessoriesList) {
              if (item.salesCount > 0) {
                productsMap[item.productId] = {
                  "PRODUCT_ID": item.productId,
                  "PRODUCT_NAME": item.productName,
                  "QUANTITY": item.salesCount,
                  "PRICE": item.price,
                };
              }
            }
            print("ifsectionnnnnnnnnnnnnnnnnnnnnnn2");
            if (fiveGallonCancelQuantity > 0) {
              String fiveGallonId = fiveGallonList.isNotEmpty
                  ? fiveGallonList.first.productId
                  : '';
              productsMap["FIVE_GALLON_BOTTLE"] = {
                "PRODUCT_ID": fiveGallonId,
                "PRODUCT_NAME": "Five Gallon Bottle (Cancel)",
                "QUANTITY": fiveGallonCancelQuantity,
              };
            }
          }

          // if (productsMap.isEmpty) {
          //   print(" No products to add!");
          //   return;
          // }
        }

        for (var accessory
            in lostAccessoriesList.where((item) => item.salesCount > 0)) {
          String productKey = "${lostBaseTime}_$lostIndex";
          lostProductsMap[productKey] = {
            "PRODUCT_ID": accessory.productId,
            "PRODUCT_NAME": accessory.productName,
            "PRICE": accessory.price,
            "QUANTITY": accessory.salesCount,
            "TOTAL_PRICE": accessory.price * accessory.salesCount,
            "PLAN_TYPE": accessory.plans,
            "CATEGORY": accessory.productCategory,
            "ADDED_TIME": DateTime.now(),
            "ADDED_TIME_MILLIS": DateTime.now().millisecondsSinceEpoch,
          };
          lostIndex++;
        }
        print("ifsectionnnnnnnnnnnnnnnnnnnnnnn33");
        final lostFiveGallonData = {
          "DEPOSIT_PRICE": customerData.fiveGallonBottle.depositPrice,
          "FACILITY_PRICE": customerData.fiveGallonBottle.facilityPrice,
          "DEPOSIT": lostDepositFiveGallon,
          "FACILITY": lostFacilityFiveGallon,
          "TOTAL_PRICE": lostFiveGallonTotalPrice,
          "TOTAL_COUNT": lostDepositFiveGallon + lostFacilityFiveGallon,
        };

        /// new map,,,,,,,,,,,
        Map<String, dynamic> lostProductsGiven = {};
        if (lostFacilityFiveGallon > 0) {
          lostProductsGiven["FIVE_GALLON"] = {
            "PRODUCT_ID": fiveGallonList.isNotEmpty
                ? fiveGallonList.first.productId
                : 'FIVE_GALLON',
            "PRODUCT_NAME": "Five Gallon Bottle",
            "QUANTITY": lostFacilityFiveGallon,
            "PRICE": customerData.fiveGallonBottle.depositPrice,
          };
        }
        for (var item in lostAccessoriesList.where((e) => e.salesCount > 0)) {
          lostProductsGiven[item.productId] = {
            "PRODUCT_ID": item.productId,
            "PRODUCT_NAME": item.productName,
            "QUANTITY": item.salesCount,
            "PRICE": item.price,
          };
        }
        print("ifsectionnnnnnnnnnnnnnnnnnnnnnn4444");
        Map<String, dynamic> lostProductsNotGiven = {};
        if (inHandFiveGallonQty > 0) {
          lostProductsNotGiven["FIVE_GALLON"] = {
            "PRODUCT_ID": fiveGallonList.isNotEmpty
                ? fiveGallonList.first.productId
                : 'FIVE_GALLON',
            "PRODUCT_NAME": "Five Gallon Bottle",
            "QUANTITY": inHandFiveGallonQty,
            "FACILITY_QUANTITY": lostFacilityFiveGallon,
            "NOT_GIVEN_QUANTITY":
                (lostFacilityFiveGallon - inHandFiveGallonQty) < 0
                    ? 0
                    : (lostFacilityFiveGallon - inHandFiveGallonQty),
            "PRICE": customerData.fiveGallonBottle.depositPrice,
          };
        }
        print("ifsectionnnnnnnnnnnnnnnnnnnnnnn555");
        inHandProductQty.forEach((productId, qty) {
          if (qty > 0) {
            final product = cancelledAccessoriesList.firstWhere(
              (item) => item.productId == productId,
              orElse: () => ProductsModel(
                productId: productId,
                productName: "",
                price: 0,
                originalPrice: 0,
              ),
            );
            int facilityQty = product.salesCount ?? 0;

            lostProductsNotGiven[productId] = {
              "PRODUCT_ID": productId,
              "PRODUCT_NAME": product.productName,
              "FACILITY_QUANTITY": facilityQty,
              "NOT_GIVEN_QUANTITY":
                  (facilityQty - qty) < 0 ? 0 : (facilityQty - qty),
              "QUANTITY": qty,
              "PRICE": product.price,
            };
          }
        });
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
        Map<String, dynamic> lostAgreementMap = {
          "FOC_CANCELLED": cancelledFocBottles,
          "CALL_TYPE": finalCallType,
          "PRODUCTS": lostProductsMap,
          "FIVE_GALLON_BOTTLE": lostFiveGallonData,
          "BILL_ID": "${customerData.route}_$key",
          "AGREEMENT_TYPE": "LOST",
          "AGREEMENT_ID": "Lt$key",
          "DSR_BOTTLES": customerData.dsrBottles,
          "REQUIRED_BOTTLES": customerData.dsrBottles,
          "CUSTOMER_CATEGORY": customerData.classification,
          "CUSTOMER_ID": customerData.customerId,
          "CUSTOMER_NAME": customerData.customerName,
          "CUSTOMER_PHONE": customerData.customerPhone,
          "STREET": customerData.streetName,
          "BUILDING_NAME": customerData.buildingName,
          "BUILDING_NUMBER": customerData.buildingNumber,
          "BUILDING_ID": customerData.buildingId,
          "LANDMARK": customerData.landMark,
          "REGION_ID": customerData.regionId,
          "REGION": customerData.region,
          "FLOOR": customerData.floor,
          "ROOM_NUMBER": customerData.roomNumber,
          "ROUTE_NUMBER": customerData.route,
          // "TOTAL_PRICE": lostAgreementTotalAmount,
          "TOTAL_BILL_AMOUNT": lostAgreementGrandTotal,
          "GRAND_TOTAL": lostAgreementGrandTotal,
          "REQUEST_REMARK": remark,
          "REQUEST_STATUS": "PENDING",
          "AGREEMENTS": ["CANCELLED", "LOST"],
          "AGREEMENTS_ID": ["Cl$key", "Lt$key"],
          "IN_HAND_FIVE_GALLON": inHandFiveGallonQty,
          "IN_HAND_PRODUCTS": Map<String, int>.from(inHandProductQty),
          "ADDED_BY_ID": userData["userId"] ?? "",
          "ADDED_BY_NAME": userData["userName"] ?? "",
          "ADDED_BY_PHONE": userData["phoneNumber"] ?? "",
          "ADDED_BY_DATE": addedDate,
          "ADDED_ADMIN_TYPE": (userData["job_role"] ?? "").toUpperCase(),
          "ADDED_BY_DATE_MILLIS": DateTime.now().millisecondsSinceEpoch,
          "SEARCHABLE_FIELD": [
            customerData.customerName.toLowerCase(),
            customerData.customerPhone,
            customerData.customerId.toLowerCase(),
          ],
          "CALLED_STATUS": "Pending",
          "FROM": "LOST_ADJUSTMENT",
          "ADDED_BY": ["Salesman", "Sales Executive", "Driver"],
          "CALL_TYPE_STATUS": "PENDING",
          "ADDED_DATE": DateTime.now(),
          "CREATED_AT": DateTime.now(),
          "ASSIGNED_ROUTE": route,
          'DOC_ID': ["Cl$key", "Lt$key"],
          'LOCATION': customerData.location,
          'ROUTE_ID': customerData.routeId,
          'MAIN_ROAD': customerData.mainRoad,
          'LAND_MARK': customerData.landMark,
          'EMAIL_ID': customerData.email,
          'STREET_NAME': customerData.streetName,
          'CUSTOMER_WHATSAPP': customerData.whatsappNumber,
          'CUSTOMER_PRICE': customerData.customerPrice,
          'CUSTOMER_STATUS': customerData.customerStatus,
          'CUSTOMER_CODE': customerData.customerCode,
          'DND_STATUS': customerData.dndStatus,
          'LATITUDE': customerData.latitude,
          'LONGITUDE': customerData.longitude,
          'SECTION': customerData.section,
          'REMARK': remark,
          'WEEKLY_CONSUMPTION': customerData.weeklyConsumption,
          'DELIVERY_DAY': customerData.serviceDay,
          'DELIVERY_DAYS': customerData.serviceDay,
          'SERVICE_DAY': customerData.serviceDay,
          'SERVICE_DAYS': customerData.serviceDay,
          'CUSTOMER_BACHELOR': customerData.isBachelor,
          'CREDIT_CUSTOMER': customerData.isCreditCustomer,
          'APPROVED_CREDIT_CUSTOMER': customerData.approvedCreditCustomer,
          'LOST_PRODUCTS': productsMap,
          'LOST_PRODUCTS_GIVEN': lostProductsGiven,
          'LOST_PRODUCTS_NOT_GIVEN': lostProductsNotGiven,
          'EFFECTIVE_DATE': Timestamp.now(),
        };

        print('$hasLostItems KRJFNRJKFNRKRF Cl$key');
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc("Lt$key")
            .set(lostAgreementMap);
        session.trackWrite('CUSTOMER_CARE_LOGS', 'doc');

        // Update Cancel Agreement with Lost reference
        cancelAgreementMap["AGREEMENTS"] = ["CANCELLED", "LOST"];
        cancelAgreementMap["AGREEMENTS_ID"] = ["Cl$key", "Lt$key"];
      }

      await db
          .collection("CUSTOMER_CARE_LOGS")
          .doc("Cl$key")
          .set(cancelAgreementMap);
      session.trackWrite('CUSTOMER_CARE_LOGS', 'doc');

      debugPrint("Request submitted to CUSTOMER_CARE_LOGS successfully");

      // 🔔 Send push notification to Sales Manager for Service Agreement Request
      try {
        String notificationEndpoint =
            "$backendUrl/api/notifications/send-phone-order";

        final payload = {
          "customerId": customerData.customerId,
          "customerName": customerData.customerName,
          "routeNo": customerData.route,
          "routeId": customerData.routeId,
          "regionId": customerData.regionId,
          "targetRole": "Sales Manager",
          "selectedStaffIds": [],
          "assignedByName": userData["userName"] ?? "",
          "notificationTitle": "Service Agreement Request",
          "notificationType": "TICKET",
          "callType": finalCallType,
          "mainIssue":
              "Service Agreement Request (${hasLostItems ? 'Cancel with Lost' : 'Cancel Only'})",
        };

        debugPrint(
            "🚀 [lostWithCancelAdd] Posting notification to backend: $notificationEndpoint");
        debugPrint("📦 [lostWithCancelAdd] Payload: ${jsonEncode(payload)}");

        http
            .post(
          Uri.parse(notificationEndpoint),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(payload),
        )
            .then((response) {
          debugPrint(
              "✅ [lostWithCancelAdd] Backend Response Status: ${response.statusCode}, Body: ${response.body}");
        }).catchError((e) {
          debugPrint(
              "⚠️ [lostWithCancelAdd] Error triggering notification: $e");
        });
      } catch (e) {
        debugPrint("⚠️ [lostWithCancelAdd] Notification block error: $e");
      }

      loadingSales(false);
      notifyListeners();
    } catch (e) {
      debugPrint(" Error submitting request: $e");
      loadingSales(false);
      notifyListeners();
      rethrow;
    } finally {
      session.end();
    }
  }

  /// fetch the dats .......
  List<ProductsModel> cancelledAccessoriesFromAgreement = [];
  Future<void> fetchCancelLostData(
      String agreementId, CustomerDetailsModel customerData) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCancelLostData',
    );
    try {
      DocumentSnapshot doc =
          await db.collection("CUSTOMER_CARE_LOGS").doc(agreementId).get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

      if (!doc.exists) {
        print("Document not found!");
        return;
      }

      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      String agreementType = data['AGREEMENT_TYPE'] ?? '';

      List<dynamic> agreementIds = data['AGREEMENTS_ID'] ?? [];

      String cancelAgreementId = '';
      String lostAgreementId = '';

      for (String id in agreementIds) {
        if (id.startsWith('Cl')) {
          cancelAgreementId = id;
        } else if (id.startsWith('Lt')) {
          lostAgreementId = id;
        }
      }

      /// CANCEL DATA FETCH
      if (cancelAgreementId.isNotEmpty) {
        DocumentSnapshot cancelDoc = await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(cancelAgreementId)
            .get();
        session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

        if (cancelDoc.exists) {
          Map<String, dynamic> cancelData =
              cancelDoc.data() as Map<String, dynamic>;

          Map<String, dynamic> cancelFiveGallon =
              cancelData['FIVE_GALLON_BOTTLE'] ?? {};
          int cancelDeposit = cancelFiveGallon['DEPOSIT'] ?? 0;
          int cancelFacility = cancelFiveGallon['FACILITY'] ?? 0;

          fiveGallonCancelQuantity = cancelDeposit + cancelFacility;
          cancelledDepositFiveGallon = cancelDeposit;
          cancelledFacilityFiveGallon = cancelFacility;
          cancelFiveGallonTotalPrice =
              (cancelDeposit * customerData.fiveGallonBottle.depositPrice);
          Map<String, dynamic> cancelProducts = cancelData['PRODUCTS'] ?? {};
          for (var accessory in cancelledAccessoriesList) {
            int savedCount = 0;
            cancelProducts.forEach((key, value) {
              if (value['PRODUCT_ID'] == accessory.productId) {
                savedCount = value['QUANTITY'] ?? 0;
                print("   ✓ ${accessory.productName}: $savedCount");
              }
            });
            accessory.salesCount = savedCount;
          }

          cancelledAccessoriesFromAgreement.clear();
          cancelProducts.forEach((key, value) {
            if (value is Map &&
                value['QUANTITY'] != null &&
                value['QUANTITY'] > 0) {
              cancelledAccessoriesFromAgreement.add(
                ProductsModel(
                  productId: value['PRODUCT_ID']?.toString() ?? '',
                  productName: value['PRODUCT_NAME']?.toString() ?? 'Unknown',
                  plans: value['PLAN_TYPE']?.toString() ?? 'Facility',
                  price: (value['PRICE'] ?? 0).toDouble(),
                  quantity: value['QUANTITY'] as int,
                  salesCount: value['QUANTITY'] as int,
                  productCategory: "Accessories",
                  originalPrice: (value['ORIGINAL_PRICE'] ?? 0).toDouble(),
                ),
              );
            }
          });

          print("CANCELLED ACCESSORIES FROM AGREEMENT:");
          if (cancelledAccessoriesFromAgreement.isEmpty) {
            print("   → Empty (Customer lost everything or no return)");
          } else {
            for (var item in cancelledAccessoriesFromAgreement) {
              print("   → ${item.productName} × ${item.salesCount}");
            }
          }
        }
      }

      /// LOST DATA FETCH
      if (lostAgreementId.isNotEmpty) {
        DocumentSnapshot lostDoc = await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(lostAgreementId)
            .get();
        session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

        if (lostDoc.exists) {
          Map<String, dynamic> lostData =
              lostDoc.data() as Map<String, dynamic>;

          Map<String, dynamic> lostFiveGallon =
              lostData['FIVE_GALLON_BOTTLE'] ?? {};
          int fetchedLostDeposit = lostFiveGallon['DEPOSIT'] ?? 0;
          int fetchedLostFacility = lostFiveGallon['FACILITY'] ?? 0;

          // print("Lost Five Gallon - Deposit: $fetchedLostDeposit, Facility: $fetchedLostFacility");

          /// TOTAL LOST = DEPOSIT + FACILITY..........
          lostDepositQuantity = fetchedLostDeposit + fetchedLostFacility;

          lostDepositFiveGallon = fetchedLostDeposit;
          lostFacilityFiveGallon = fetchedLostFacility;

          fiveGallonLostDeposit = fetchedLostDeposit;
          fiveGallonLostFacility = fetchedLostFacility;

          /// Calculate total pric................
          lostFiveGallonTotalPrice = (fetchedLostDeposit *
                  customerData.fiveGallonBottle.depositPrice) +
              (fetchedLostFacility *
                  customerData.fiveGallonBottle.facilityPrice);

          // print(" Total LOST Count: $lostDepositQuantity");
          // print(" Lost Total Price: $lostFiveGallonTotalPrice");

          Map<String, dynamic> lostProducts = lostData['PRODUCTS'] ?? {};

          for (var accessory in lostAccessoriesList) {
            int savedCount = 0;
            lostProducts.forEach((key, value) {
              if (value['PRODUCT_ID'] == accessory.productId) {
                savedCount = value['QUANTITY'] ?? 0;
                // print(" ${accessory.productName}: $savedCount");
              }
            });
            accessory.salesCount = savedCount;
          }

          Map<String, dynamic> inHandProducts =
              lostData['IN_HAND_PRODUCTS'] ?? {};
          // print("In-Hand Products: $inHandProducts");
          inHandFiveGallonQty = lostData['IN_HAND_FIVE_GALLON'] ?? 0;
          // print(" In-Hand Five Gallon: $inHandFiveGallonQty");
        }
      }

      cancelGrandTotal(customerData);

      // print(" Fetch completed successfully!");
      // print(" Final Values:");
      // print("Lost Deposit Quantity: $lostDepositQuantity");
      // print("Lost Facility Quantity: $fiveGallonCancelQuantity");
      // print("Cancel Quantity: $fiveGallonCancelQuantity");

      notifyListeners();
    } catch (e) {
      print("Error fetching cancel/lost data: $e");
    } finally {
      session.end();
    }
  }

  ///advance search for create phone order section
  String selectedServiceDayForReport = '';
  TextEditingController serviceDayCt = TextEditingController();
  void setSelectedServiceDayForCustomerReport(String type) {
    selectedServiceDayForReport = type;
    serviceDayCt.text = type;
    notifyListeners();
  }

  String _indexName = "";
  SearchClient _client = SearchClient(
    appId: 'KAB6856A75',
    apiKey: 'bb2ba37e0cdad2bfdfc672867a895a65',
  );
  // List<CustomerReportModel> customersReportList = [];
  List<EnquiryModel> filterAdvancedSearchList = [];
  int customersPageSize = 10;
  int customersCurrentPageIndex = 0;
  int customersTotalPages = 0;
  int customersDocCount = 0;
  bool isUsingAlgolia = false;
  bool isLoadingCustomers = false;
  bool hasMoreCustomers = true;
  bool isLoadingMoreCustomers = false;
  Future<List<EnquiryModel>> searchAllCustomers({
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
    int page = 0,
  }) async {
    print(location);
    print(serviceDayQuery);
    print(buildingName);
    print(buildingNumber);
    print(floor);
    print(room);

    try {
      print('============================');
      print(_indexName);
      // print(_client.a);
      print('============================');
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      String? routeNumber = prefs.getString('route');
      List<String> routes = prefs.getStringList('routeString') ?? [];
      if (routes.isEmpty && routeNumber != null && routeNumber.isNotEmpty) {
        routes = [routeNumber];
      }
      print("Region ID for Algolia Search: $regionId");
      final filterableFields = {
        'REGION_ID': regionId,
        // Service Day
        'DELIVERY_DAY':
            (serviceDayQuery == null || serviceDayQuery == "Service Day")
                ? null
                : serviceDayQuery,
        'BUILDING_NAME': (buildingName == null || buildingName.trim().isEmpty)
            ? null
            : buildingName,
        'BUILDING_NUMBER':
            (buildingNumber == null || buildingNumber.trim().isEmpty)
                ? null
                : buildingNumber,
        'FLOOR': (floor == null || floor.trim().isEmpty) ? null : floor,

        'ROOM_NUMBER': (room == null || room.trim().isEmpty) ? null : room,
        // REMOVED 'LOCATION' from strict filters to allow fuzzy search
      };

      List<String> filtersList = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
          print(filtersList);
        }
      });

      if (routes.isNotEmpty) {
        final routeFilters =
            routes.map((r) => 'ROUTE_NUMBER:"$r"').join(' OR ');
        filtersList.add('($routeFilters)');
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      // Use locationQuery text if available, otherwise empty
      final String searchQuery =
          (location != null && location.trim().isNotEmpty)
              ? location.trim()
              : "";

      if (filters == null && searchQuery.isEmpty) {
        print("⚠️ No filters and no queryText — skipping Algolia request.");
        return [];
      }

      print("📌 Final Query: '$searchQuery'");
      print("📌 Final Filters sent to Algolia: $filters");

      // Step 3: Build request
      final searchParams = SearchForHits(
        indexName: _indexName,
        query: searchQuery, // Using location for fuzzy search
        hitsPerPage: customersPageSize,
        page: page,
        filters: filters,
        restrictSearchableAttributes: ['LOCATION'],
      );

      final response = await _client.search(
          searchMethodParams: SearchMethodParams(requests: [searchParams]));
      print(response);
      final result = response.results.first;
      final hits = result['hits'] as List;

      // // Step 4: Pagination
      customersDocCount = result['nbHits'] ?? hits.length;
      customersTotalPages = result['nbPages'] ?? 1;
      customersCurrentPageIndex = result['page'] ?? 0;

      // Step 5: map results
      return hits
          .map((hit) =>
              EnquiryModel.fromMap(Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      print("Algolia search error: $e\n$st");
      return [];
    }
  }

  Future<List<EnquiryModel>> searchAllCustomersForExecutive({
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
    int page = 0,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('regionId');
      List<String> routes = prefs.getStringList('routeString') ?? [];

      debugPrint("Region ID for Algolia Search: $regionId");
      debugPrint("Routes: $routes");

      if (routes.isEmpty) {
        debugPrint(
            "⚠️ No routes assigned to staff — skipping Algolia request.");
        return [];
      }

      final String routeFilter =
          '(${routes.map((r) => 'ROUTE_NUMBER:"$r"').join(' OR ')})';

      final filterableFields = {
        'REGION_ID': regionId,
        'DELIVERY_DAY':
            (serviceDayQuery == null || serviceDayQuery == "Service Day")
                ? null
                : serviceDayQuery,
        'BUILDING_NAME': (buildingName == null || buildingName.trim().isEmpty)
            ? null
            : buildingName,
        'BUILDING_NUMBER':
            (buildingNumber == null || buildingNumber.trim().isEmpty)
                ? null
                : buildingNumber,
        'FLOOR': (floor == null || floor.trim().isEmpty) ? null : floor,
        'ROOM_NUMBER': (room == null || room.trim().isEmpty) ? null : room,
      };

      List<String> filtersList = [routeFilter];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      final filters = filtersList.join(' AND ');

      final String searchQuery =
          (location != null && location.trim().isNotEmpty)
              ? location.trim()
              : "";

      if (searchQuery.isEmpty && filtersList.length == 1) {
        // Only route filter present and no text query
        print(
            "⚠️ No additional filters and no queryText — skipping Algolia request.");
        return [];
      }

      print("📌 Final Query: '$searchQuery'");
      print("📌 Final Filters sent to Algolia: $filters");

      final searchParams = SearchForHits(
        indexName: _indexName,
        query: searchQuery,
        hitsPerPage: customersPageSize,
        page: page,
        filters: filters,
      );

      final response = await _client.search(
          searchMethodParams: SearchMethodParams(requests: [searchParams]));

      final result = response.results.first;
      final hits = result['hits'] as List;

      customersDocCount = result['nbHits'] ?? hits.length;
      customersTotalPages = result['nbPages'] ?? 1;
      customersCurrentPageIndex = result['page'] ?? 0;

      return hits
          .map((hit) =>
              EnquiryModel.fromMap(Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      print("Algolia search error: $e\n$st");
      return [];
    }
  }

  bool hasActiveFilters({
    String? queryText,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
  }) {
    return [
      queryText,
      serviceDayQuery,
      buildingName,
      buildingNumber,
      floor,
      room,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  void _processFetchedDataForCustomers(List<EnquiryModel> results) {
    filterAdvancedSearchList = results;
    advancedSearchList = List<EnquiryModel>.from(results);
    notifyListeners();
  }

  void assignSerialNumbers(List<EnquiryModel> list, {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].sortNumber = start + i;
    }
  }

  Future<void> fetchInitialCustomersReport({
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
    required String fromWhere,
  }) async {
    print(location);
    print(serviceDayQuery);
    print(buildingName);
    print(buildingNumber);
    print(floor);
    print(room);

    isLoadingCustomers = true;
    isLoadingMoreCustomers = true;
    hasMoreCustomers = true;

    advancedSearchList.clear();
    filterAdvancedSearchList.clear();
    customersCurrentPageIndex = 0;

    notifyListeners();
    final results;
    if (fromWhere != 'SALES_EXECUTIVE') {
      results = await searchAllCustomers(
        page: 0,
        location: location,
        serviceDayQuery: serviceDayQuery,
        buildingName: buildingName,
        buildingNumber: buildingNumber,
        floor: floor,
        room: room,
      );
    } else {
      results = await searchAllCustomersForExecutive(
        page: 0,
        location: location,
        serviceDayQuery: serviceDayQuery,
        buildingName: buildingName,
        buildingNumber: buildingNumber,
        floor: floor,
        room: room,
      );
    }

    if (results.isEmpty) {
      hasMoreCustomers = false;
    }

    advancedSearchList.addAll(results);
    filterAdvancedSearchList = List.from(advancedSearchList);

    customersCurrentPageIndex = 0;
    customersTotalPages = customersTotalPages; // already received from algolia

    isLoadingMoreCustomers = false;
    isLoadingCustomers = false;
    notifyListeners();
  }

  Future<void> fetchCustomersReportAtPage(
    int pageIndex, {
    String? location,
    String? serviceDayQuery,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? room,
  }) async {
    if (isLoadingMoreCustomers) return;
    if (!hasMoreCustomers) return;
    if (pageIndex >= customersTotalPages) return;

    isLoadingMoreCustomers = true;
    notifyListeners();

    try {
      final results = await searchAllCustomers(
        page: pageIndex,
        location: location,
        serviceDayQuery: serviceDayQuery,
        buildingName: buildingName,
        buildingNumber: buildingNumber,
        floor: floor,
        room: room,
      );

      if (results.isEmpty) {
        hasMoreCustomers = false;
      } else {
        advancedSearchList.addAll(results);
        filterAdvancedSearchList = List.from(advancedSearchList);
      }

      customersCurrentPageIndex = pageIndex;
    } catch (e) {
      print("LoadMore Error: $e");
    }

    isLoadingMoreCustomers = false;
    notifyListeners();
  }

  List<SelectedCouponModel> selectedCouponsList = [];

  void removeSelectedCoupon(int index) {
    if (index >= 0 && index < selectedCoupons.length) {
      selectedCoupons.removeAt(index);
      notifyListeners();
    } else {
      print("⚠️ removeSelectedCoupon: Invalid index $index");
    }
  }

  void removeFullSelectedCoupon() {
    selectedCoupons.clear();

    notifyListeners();
  }

  double get totalCouponAmount {
    return selectedCouponsList.fold(
        0.0, (sum, c) => sum + (c.leafPrice * c.redeemedCount));
  }

  List<SelectedCouponModel> selectedCoupons = [];

  void addSelectedCoupon(SelectedCouponModel model) {
    selectedCoupons
        .removeWhere((c) => c.couponId == model.couponId); // merge logic
    selectedCoupons.add(model);
    notifyListeners();
  }

  void clearSelectedCoupons() {
    selectedCoupons.clear();
    notifyListeners();
  }

  void clearSelectedCouponsInitial() {
    selectedCoupons.clear();
    selectedCustomerCoupons.clear();
    // Deselect all grid coupon tiles
    for (final c in couponsDataList) {
      c.isSelected = false;
    }
    notifyListeners();
  }

  List<PhoneOrderProductModel> allProductListForRegionVicePhoneOrder = [];

  Future<void> getAllProductsForPhoneOrder(String region) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllProductsForPhoneOrder',
    );
    try {
      allProductListForRegionVicePhoneOrder.clear();

      final snapshot = await db.collection("PRODUCTS").get();
      session.trackRead('PRODUCTS', 'query', snapshot.docs.length);

      for (var doc in snapshot.docs) {
        final map = doc.data();

        String productCategory = map["PRODUCT_CATEGORY_NAME"] ?? "";

        if (productCategory != "Pet Bottles" &&
            productCategory != "Accessories" &&
            productCategory != "Others") {
          continue;
        }

        double price = 0;
        if (map["PRODUCT_PRICE"] != null &&
            map["PRODUCT_PRICE"][region] != null) {
          var regionData = map["PRODUCT_PRICE"][region];
          price = (regionData['PRICE'] ?? 0).toDouble();
        }

        allProductListForRegionVicePhoneOrder.add(PhoneOrderProductModel(
          map["PRODUCT_ID"] ?? "",
          map["PRODUCT_IMAGE"] ?? "",
          map["PRODUCT_NAME"] ?? "",
          price,
          productCategory,
          0,
        ));
      }

      notifyListeners();
    } catch (e, s) {
      debugPrint("Error fetching all products: $e");
      debugPrintStack(stackTrace: s);
    } finally {
      session.end();
    }
  }

  List<SimpleCouponModel> couponsByRegionList = [];
  bool isLoadingCoupons = false;

  Future<void> fetchCouponsByRegion(String salesmanId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponsByRegion',
    );
    try {
      isLoadingCoupons = true;
      couponsByRegionList.clear();
      notifyListeners();

      final snapshot = await FirebaseFirestore.instance
          .collection("STOCKS")
          .doc(salesmanId)
          .collection("PRODUCTS")
          .get();
      session.trackRead('STOCKS', 'query', snapshot.docs.length);

      Map<String, int> couponIndexMap = {};

      if (snapshot.docs.isNotEmpty) {
        final Set<String> stockCouponIds = {};
        for (var doc in snapshot.docs) {
          Map<dynamic, dynamic> map = doc.data();
          final String cId = (map["COUPON_ID"] ?? "").toString();
          if (cId.isNotEmpty) {
            stockCouponIds.add(cId);
          }
        }

        if (stockCouponIds.isNotEmpty) {
          try {
            final idsList = stockCouponIds.toList();
            for (var i = 0; i < idsList.length; i += 30) {
              final batch = idsList.sublist(
                  i, i + 30 > idsList.length ? idsList.length : i + 30);
              var masterCouponsSnap = await db
                  .collection("COUPONS")
                  .where("COUPON_ID", whereIn: batch)
                  .get();
              if (masterCouponsSnap.docs.isEmpty) {
                masterCouponsSnap = await db
                    .collection("COUPONS")
                    .where(FieldPath.documentId, whereIn: batch)
                    .get();
              }
              for (var cDoc in masterCouponsSnap.docs) {
                final cData = cDoc.data();
                final cId = (cData["COUPON_ID"] ?? cDoc.id).toString();
                final rawIdx = cData["INDEX"] ??
                    cData["INDEX_NUMBER"] ??
                    cData["SORT_INDEX"];
                if (cId.isNotEmpty && rawIdx != null) {
                  final int idxVal = rawIdx is num
                      ? rawIdx.toInt()
                      : (rawIdx is String ? int.tryParse(rawIdx) ?? 999 : 999);
                  couponIndexMap[cId] = idxVal;
                  couponIndexMap[cDoc.id] = idxVal;
                }
              }
            }
          } catch (err) {
            print(
                "Error fetching master coupons for index mapping in fetchCouponsByRegion: $err");
          }
        }
        couponsByRegionList.clear();
        for (var doc in snapshot.docs) {
          Map<dynamic, dynamic> map = doc.data();
          final String cId = (map["COUPON_ID"] ?? "").toString();
          if (cId.isNotEmpty) {
            int? overrideIdx = couponIndexMap[cId];
            couponsByRegionList.add(
              SimpleCouponModel.fromMap(
                Map<String, dynamic>.from(doc.data()),
                indexOverride: overrideIdx,
              ),
            );
          }
        }
        couponsByRegionList.sort((a, b) => a.index.compareTo(b.index));
      }
      isLoadingCoupons = false;
      notifyListeners();
    } catch (e) {
      isLoadingCoupons = false;
      notifyListeners();
      debugPrint('Error fetching coupons: $e');
    } finally {
      session.end();
    }
  }

  List<PhoneOrderProductModel> selectedProducts = [];

  void incrementQuantity(int index) {
    allProductListForRegionVicePhoneOrder[index].quantity++;
    _updateSelectedProducts();
    notifyListeners();
  }

  void decrementQuantity(int index) {
    if (allProductListForRegionVicePhoneOrder[index].quantity > 0) {
      allProductListForRegionVicePhoneOrder[index].quantity--;
      _updateSelectedProducts();
      notifyListeners();
    }
  }

  void _updateSelectedProducts() {
    selectedProducts = allProductListForRegionVicePhoneOrder
        .where((product) => product.quantity > 0)
        .toList();
  }

  // List<SimpleCouponModel> selectedCoupons = [];

  void incrementCouponQuantity(int index) {
    final coupon = couponsByRegionList[index];

    if (coupon.quantity >= coupon.stock) {
      return; // stop increment
    }
    // couponsByRegionList[index].quantity++;
    coupon.quantity++;

    _updateSelectedCoupons();
    notifyListeners();
  }

  void decrementCouponQuantity(int index) {
    if (couponsByRegionList[index].quantity > 0) {
      couponsByRegionList[index].quantity--;
      _updateSelectedCoupons();
      notifyListeners();
    }
  }

  void _updateSelectedCoupons() {
    selectedCouponsNew =
        couponsByRegionList.where((coupon) => coupon.quantity > 0).toList();
  }

  void setProductQuantity(int index, int quantity) {
    if (index >= 0 && index < allProductListForRegionVicePhoneOrder.length) {
      allProductListForRegionVicePhoneOrder[index].quantity = quantity;
      _updateSelectedProducts();
      notifyListeners();
    }
  }

  void setCouponQuantity(int index, int quantity) {
    if (index >= 0 && index < couponsByRegionList.length) {
      couponsByRegionList[index].quantity = quantity;
      _updateSelectedCoupons();
      notifyListeners();
    }
  }

  void clearPhoneOrderProductSelection() {
    selectedCoupons.clear();
    selectedProducts.clear();
    notifyListeners();
  }

  /// SALESMAN COUPON TRANSFER SECTION................

  List<TransferModel> salesmanCouponPendingList = [];
  List<TransferModel> salesmanCouponApprovedList = [];
  List<TransferModel> salesmanCouponRejectedList = [];
  bool isLoadingSalesmanCouponPending = false;
  bool isLoadingSalesmanCouponApproved = false;
  bool isLoadingSalesmanCouponRejected = false;
  String selectedSalesmanCouponTab = "Pending";
  void setSelectedSalesmanCouponTab(String tab) {
    selectedSalesmanCouponTab = tab;
    notifyListeners();
  }

  DateTime? salesmanCouponFromDate;
  DateTime? salesmanCouponToDate;

  void setSalesmanCouponDateRange(DateTime? from, DateTime? to) {
    if (from != null && to != null) {
      salesmanCouponFromDate = DateTime(from.year, from.month, from.day, 0, 0, 0);
      salesmanCouponToDate = DateTime(to.year, to.month, to.day, 23, 59, 59);
    } else {
      salesmanCouponFromDate = null;
      salesmanCouponToDate = null;
    }
    notifyListeners();
  }

  Future<void> refreshCurrentSalesmanCouponList(String salesmanId) async {
    if (selectedSalesmanCouponTab == "Pending") {
      await getSalesmanPendingCoupons(salesmanId);
    } else if (selectedSalesmanCouponTab == "Approved") {
      await getSalesmanApprovedCoupons(salesmanId);
    } else if (selectedSalesmanCouponTab == "Rejected") {
      await getSalesmanRejectedCoupons(salesmanId);
    }
  }

  Future<void> getSalesmanPendingCoupons(String salesmanId,
      {DateTime? fromDate, DateTime? toDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesmanPendingCoupons',
    );
    if (isLoadingSalesmanCouponPending) return;
    isLoadingSalesmanCouponPending = true;
    notifyListeners();

    try {
      DateTime start = fromDate ?? salesmanCouponFromDate ?? DateTime.now();
      DateTime end = toDate ?? salesmanCouponToDate ?? DateTime.now();
      String firstDate =
          "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Pending")
          .where("TRANSFER_TO_STAFF_ID", isEqualTo: salesmanId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

      salesmanCouponPendingList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        TransferModel transfer = TransferModel.fromJson(data);
        salesmanCouponPendingList.add(transfer);
      }
    } catch (e) {
      print("Error fetching salesman pending coupons: $e");
    } finally {
      isLoadingSalesmanCouponPending = false;
      notifyListeners();
      session.end();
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

  Future<void> getSalesmanApprovedCoupons(String salesmanId,
      {DateTime? fromDate, DateTime? toDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesmanApprovedCoupons',
    );
    if (isLoadingSalesmanCouponApproved) return;
    isLoadingSalesmanCouponApproved = true;
    notifyListeners();

    try {
      DateTime start = fromDate ?? salesmanCouponFromDate ?? DateTime.now();
      DateTime end = toDate ?? salesmanCouponToDate ?? DateTime.now();
      String firstDate =
          "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Approved")
          .where("TRANSFER_TO_STAFF_ID", isEqualTo: salesmanId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

      salesmanCouponApprovedList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        TransferModel transfer = TransferModel.fromJson(data);
        salesmanCouponApprovedList.add(transfer);
      }
    } catch (e) {
      print("Error fetching salesman approved coupons: $e");
    } finally {
      isLoadingSalesmanCouponApproved = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> getSalesmanRejectedCoupons(String salesmanId,
      {DateTime? fromDate, DateTime? toDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSalesmanRejectedCoupons',
    );
    if (isLoadingSalesmanCouponRejected) return;
    isLoadingSalesmanCouponRejected = true;
    notifyListeners();

    try {
      DateTime start = fromDate ?? salesmanCouponFromDate ?? DateTime.now();
      DateTime end = toDate ?? salesmanCouponToDate ?? DateTime.now();
      String firstDate =
          "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')} 23:59:59";
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("TRANSFER_TYPE", isEqualTo: "COUPON_TRANSFER")
          .where("TRANSFER_STATUS", isEqualTo: "Rejected")
          .where("TRANSFER_TO_STAFF_ID", isEqualTo: salesmanId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

      salesmanCouponRejectedList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        TransferModel transfer = TransferModel.fromJson(data);
        salesmanCouponRejectedList.add(transfer);
      }
    } catch (e) {
      print("Error fetching salesman rejected coupons: $e");
    } finally {
      isLoadingSalesmanCouponRejected = false;
      notifyListeners();
      session.end();
    }
  }


  /// backed code sreerag commented..... for new coupon logic COUPON_STOCK
  Future<void> approveSalesmanCouponTransfer(
    BuildContext context,
    TransferModel transfer,
    String currentSalesmanId,
  )
  async {
    print(
        "[approveSalesmanCouponTransfer] STEP 1 - dialog shown transferId=${transfer.id} currentSalesmanId=$currentSalesmanId");

    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Approval'),
          content: const Text(
              'Are you sure you want to approve this coupon transfer?'),
          actions: [
            TextButton(

              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    print(
        "[approveSalesmanCouponTransfer] STEP 2 - user confirm=$confirm transferId=${transfer.id}");

    if (confirm != true) {
      print(
          "[approveSalesmanCouponTransfer] STEP 2 - user cancelled transferId=${transfer.id}");
      return;
    }

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Center(
            child: Image.asset('assets/loading.gif', scale: 4.5),
          );
        },
      );

      print(
          "[approveSalesmanCouponTransfer] STEP 3 - calling backend API transferId=${transfer.id} currentSalesmanId=$currentSalesmanId url=$backendUrl/api/approve-salesman-coupon-transfer");

      final response = await http.post(
        Uri.parse('$backendUrl/api/approve-salesman-coupon-transfer'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'transferId': transfer.id,
          'currentSalesmanId': currentSalesmanId,
        }),
      );

      print(
          "[approveSalesmanCouponTransfer] STEP 4 - API response statusCode=${response.statusCode} body=${response.body}");

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 && responseData['success'] == true) {
        print(
            "[approveSalesmanCouponTransfer] STEP 5 - SUCCESS transferId=${transfer.id} currentSalesmanId=$currentSalesmanId");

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
                (transfer.type == 'UNLOADING');
            final cbtBatch = FirebaseFirestore.instance.batch();
            cbtBatch.update(cbtDoc.reference, {
              'status': 'Approved',
              'approvedBy': currentSalesmanId,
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
                      'currentHolderId': currentSalesmanId,
                      'currentHolderName': transfer.transferToStaffName ?? '',
                      'currentHolderRole': 'Salesman',
                      'currentHolderType': 'SALESMAN',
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
          debugPrint("Error finalizing COUPONBOOKS on salesman approval: $e");
        }

        Navigator.of(context).pop();

        salesmanCouponPendingList.removeWhere((t) => t.id == transfer.id);
        transfer.transferStatus = 'Approved';
        transfer.approvedBy = currentSalesmanId;
        salesmanCouponApprovedList.insert(0, transfer);

        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Coupon transfer approved successfully'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        print(
            "[approveSalesmanCouponTransfer] STEP 5 - BACKEND RETURNED FAILURE transferId=${transfer.id} message=${responseData['message']} error=${responseData['error']}");

        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  'Error: ${responseData['message'] ?? 'Approval failed'}')),
        );
      }
    } catch (e) {
      print(
          "[approveSalesmanCouponTransfer] STEP X - EXCEPTION transferId=${transfer.id} currentSalesmanId=$currentSalesmanId error=$e");

      Navigator.of(context).pop();
      print("Error approving transfer: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }


  /// new coupon logic code .................
  // Future<void> approveSalesmanCouponTransfer(
  //     BuildContext context,
  //     TransferModel transfer,
  //     String currentSalesmanId,
  //     )
  // async {
  //   print('>>> SM-APPROVE STEP 1 dialog transferId=${transfer.id} '
  //       'salesman=$currentSalesmanId');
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
  //   print('>>> SM-APPROVE STEP 2 confirm=$confirm');
  //   if (confirm != true) return;
  //
  //   final db = FirebaseFirestore.instance;
  //
  //   try {
  //     // ---------------- 2. COUPON_STOCKS (staff latest doc) ----------------
  //     int n(dynamic v) => (v as num?)?.toInt() ?? 0;
  //
  //     // latest doc of this staff: COUPON_STOCKS/{staffId}_{date}
  //     final latestSnap = await db
  //         .collection('COUPON_STOCKS')
  //         .where(FieldPath.documentId, isGreaterThan: '${currentSalesmanId}_')
  //         .where(FieldPath.documentId,
  //         isLessThan: '${currentSalesmanId}_\uf8ff')
  //         .orderBy(FieldPath.documentId, descending: true)
  //         .limit(1)
  //         .get();
  //
  //     if (latestSnap.docs.isEmpty) {
  //       print('>>> SM-APPROVE no COUPON_STOCKS doc for staff=$currentSalesmanId');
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
  //     print('>>> SM-APPROVE STEP 3 staff=$currentSalesmanId '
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
  //         if (p is Map && (p['status'] == 'Pending' || isUnloadTransfer)) {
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
  //         updates['APPROVED_BY'] = currentSalesmanId;
  //         tx.update(targetRef, updates);
  //       }
  //       print('>>> SM-APPROVE doc=${targetRef.id} '
  //           'updatedFields=${updates.length}');
  //     });
  //
  //     // ---------------- 3. STOCK_TRANSFER status -> Approved ----------------
  //     final String cashierId = transfer.addedBy ?? '';
  //     final Map<String, dynamic> statusData = {
  //       'TRANSFER_STATUS': 'Approved',
  //       'APPROVED_BY': currentSalesmanId,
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
  //           .doc(currentSalesmanId)
  //           .collection('STOCK_TRANSFER')
  //           .doc(transfer.id),
  //       statusData,
  //       SetOptions(merge: true),
  //     );
  //     await statusBatch.commit();
  //     print('>>> SM-APPROVE STEP 4 STOCK_TRANSFER status Approved');
  //
  //     // ---------------- 4. COUPONBOOKS finalize (existing logic) ----------------
  //     try {
  //       final cbtDoc =
  //       await db.collection('COUPON_BOOK_TRANSFERS').doc(transfer.id).get();
  //       if (cbtDoc.exists) {
  //         final cbtData = cbtDoc.data()!;
  //         final bIds = cbtData['bookIds'];
  //         final isUnload = (cbtData['transferType'] == 'STAFF_TO_CASHIER') ||
  //             (transfer.type == 'UNLOADING');
  //         final cbtBatch = db.batch();
  //         cbtBatch.update(cbtDoc.reference, {
  //           'status': 'Approved',
  //           'approvedBy': currentSalesmanId,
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
  //                 'currentHolderId': currentSalesmanId,
  //                 'currentHolderName': transfer.transferToStaffName ?? '',
  //                 'currentHolderRole': 'Salesman',
  //                 'currentHolderType': 'SALESMAN',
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
  //       debugPrint('Error finalizing COUPONBOOKS on salesman approval: $e');
  //     }
  //
  //     // ---------------- 5. LIST REMOVE ----------------
  //     salesmanCouponPendingList.removeWhere((t) => t.id == transfer.id);
  //     transfer.transferStatus = 'Approved';
  //     transfer.approvedBy = currentSalesmanId;
  //     salesmanCouponApprovedList.insert(0, transfer);
  //     notifyListeners();
  //     print('>>> SM-APPROVE STEP 5 list updated, DONE');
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
  //     print('>>> SM-APPROVE EXCEPTION transferId=${transfer.id} error=$e\n$st');
  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Error: ${e.toString()}')),
  //       );
  //     }
  //   }
  // }


  Future<void> rejectSalesmanCouponTransfer(
    BuildContext context,
    TransferModel transfer,
    String currentSalesmanId,
  )
  async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Rejection'),
          content: const Text(
              'Are you sure you want to reject this coupon transfer?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('OK'),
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
            child: Image.asset('assets/loading.gif', scale: 4.5),
          );
        },
      );

      final transferSnap = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .doc(transfer.id)
          .get();
      final String addedDate =
      (transferSnap.data()?['ADDED_DATE'] ?? '').toString();
      if (addedDate.length < 10) {
        throw Exception('ADDED_DATE missing on transfer');
      }
      await _revertCashierToStaffOnReject(
        transferId: transfer.id,
        staffId: currentSalesmanId,
        isUnloading: transfer.type == 'UNLOADING',
      );
      final String stockDocId = '${currentSalesmanId}_${addedDate.substring(0, 10)}';

// update() = doc must exist, else error and nothing below runs
      await FirebaseFirestore.instance
          .collection('COUPON_STOCKS')
          .doc(stockDocId)
          .update({
        'TRANSFER_STATUS': 'Rejected',
        'APPROVED_BY': currentSalesmanId,
        'APPROVED_DATE': FieldValue.serverTimestamp(),
      });
      print("[rejectSalesmanCouponTransfer] COUPON_STOCKS doc=$stockDocId -> Rejected");
      await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .doc(transfer.id)
          .set({
        'TRANSFER_STATUS': 'Rejected',
        'APPROVED_BY': currentSalesmanId,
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
        'APPROVED_BY': currentSalesmanId,
        'APPROVED_DATE': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      await FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(currentSalesmanId)
          .collection('STOCK_TRANSFER')
          .doc(transfer.id)
          .set({
        'TRANSFER_STATUS': 'Rejected',
        'APPROVED_BY': currentSalesmanId,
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
              (transfer.type == 'UNLOADING');
          final cbtBatch = FirebaseFirestore.instance.batch();
          cbtBatch.update(cbtDoc.reference, {
            'status': 'Rejected',
            'rejectedBy': currentSalesmanId,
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
                    'currentHolderId': currentSalesmanId,
                    'currentHolderName': transfer.transferToStaffName ?? '',
                    'currentHolderRole': 'Salesman',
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
        debugPrint("Error reverting COUPONBOOKS on salesman rejection: $e");
      }

      Navigator.of(context).pop();

      salesmanCouponPendingList.removeWhere((t) => t.id == transfer.id);
      transfer.transferStatus = 'Rejected';
      salesmanCouponRejectedList.insert(0, transfer);

      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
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
    final cashierRef = db.collection('COUPON_STOCKS').doc('${cashierId}_$date');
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
  // ================= updateCashierStockForSalesman =================
  Future<void> updateCashierStockForSalesman(
    String cashierId,
    String regionId,
    String salesmanId,
    List coupons,
  ) async {
    print(
        "[updateCashierStockForSalesman] STEP 1 - calling backend cashierId=$cashierId regionId=$regionId salesmanId=$salesmanId couponsCount=${coupons.length}");

    try {
      final response = await http.post(
        Uri.parse('$backendUrl/api/update-cashier-stock-salesman'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'cashierId': cashierId,
          'regionId': regionId,
          'salesmanId': salesmanId,
          'coupons': coupons,
        }),
      );

      print(
          "[updateCashierStockForSalesman] STEP 2 - API response statusCode=${response.statusCode} body=${response.body}");

      final responseData = jsonDecode(response.body);
      if (response.statusCode == 200 && responseData['success'] == true) {
        print(
            "[updateCashierStockForSalesman] STEP 3 - SUCCESS cashierId=$cashierId");
      } else {
        print(
            "[updateCashierStockForSalesman] STEP 3 - FAILED cashierId=$cashierId error=${responseData['error']}");
      }
    } catch (e) {
      print(
          "[updateCashierStockForSalesman] STEP X - EXCEPTION cashierId=$cashierId error=$e");
    }
  }

// ================= updateSalesmanStock =================
  Future<void> updateSalesmanStock(
    String salesmanId,
    String regionId,
    List coupons,
  ) async {
    print(
        "[updateSalesmanStock] STEP 1 - calling backend salesmanId=$salesmanId regionId=$regionId couponsCount=${coupons.length}");

    try {
      final response = await http.post(
        Uri.parse('$backendUrl/api/update-salesman-stock'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'salesmanId': salesmanId,
          'regionId': regionId,
          'coupons': coupons,
        }),
      );

      print(
          "[updateSalesmanStock] STEP 2 - API response statusCode=${response.statusCode} body=${response.body}");

      final responseData = jsonDecode(response.body);
      if (response.statusCode == 200 && responseData['success'] == true) {
        print("[updateSalesmanStock] STEP 3 - SUCCESS salesmanId=$salesmanId");
      } else {
        print(
            "[updateSalesmanStock] STEP 3 - FAILED salesmanId=$salesmanId error=${responseData['error']}");
      }
    } catch (e) {
      print(
          "[updateSalesmanStock] STEP X - EXCEPTION salesmanId=$salesmanId error=$e");
    }
  }
  // Future<void> updateCashierStockForSalesman(
  //   WriteBatch batch,
  //   String cashierId,
  //   String regionId,
  //   String salesmanId,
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
  //   // Cashier SENT to Salesman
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
  // Future<void> updateSalesmanStock(
  //   WriteBatch batch,
  //   String salesmanId,
  //   String regionId,
  //   List coupons,
  // )
  // async {
  //   final loadingSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('TRANSFER_TO_STAFF_ID', isEqualTo: salesmanId)
  //       .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
  //       .where('TRANSFER_STATUS', isEqualTo: 'Approved')
  //       .where('TYPE', isEqualTo: 'LOADING')
  //       .get();
  //
  //   final unloadingSnapshot = await FirebaseFirestore.instance
  //       .collection('STOCK_TRANSFER')
  //       .where('TRANSFER_TO_STAFF_ID', isEqualTo: salesmanId)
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
  //       .where('ADDED_BY_ID', isEqualTo: salesmanId)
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
  //     int finalStock = totalReceived - totalUnloaded - totalSold;
  //
  //     final stockDoc = FirebaseFirestore.instance
  //         .collection('STOCKS')
  //         .doc(salesmanId)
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

  String formatTime(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('hh:mm a').format(date);
    }
    return 'No Time';
  }

  bool isPhoneOrdersLoading = false;

  void setPhoneOrdersLoading(bool value) {
    isPhoneOrdersLoading = value;
    notifyListeners();
  }

  /// coupon report.................

  DateTime? salesmanSelectedReportDate;
  String salesmanSelectedReportCoupon = 'All';
  List<Map<String, dynamic>> salesmanReportCouponList = [];
  List<Map<String, dynamic>> salesmanAllReportData = [];
  List<Map<String, dynamic>> salesmanFilteredReportData = [];
  bool isSalesmanLoadingReport = false;
  void selectSalesmanReportDate(DateTime date) {
    salesmanSelectedReportDate = date;
    notifyListeners();
  }

  void selectSalesmanReportCoupon(String couponId) {
    salesmanSelectedReportCoupon = couponId;
    notifyListeners();
  }

  Future<void> fetchSalesmanCouponReport(String salesmanId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesmanCouponReport',
    );
    if (isSalesmanLoadingReport) return;

    isSalesmanLoadingReport = true;
    notifyListeners();

    try {
      DateTime targetDate = salesmanSelectedReportDate ?? DateTime.now();
      String startDate =
          "${targetDate.year}-${targetDate.month.toString().padLeft(2, '0')}-${targetDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDate =
          "${targetDate.year}-${targetDate.month.toString().padLeft(2, '0')}-${targetDate.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('.snapshots()', isEqualTo: salesmanId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

      salesmanAllReportData.clear();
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

          salesmanAllReportData.add({
            'transferId': doc.id,
            'date': DateFormat('dd/MM/yyyy').format(displayDate),
            'time': DateFormat('hh:mm a').format(displayDate),
            'from': data['ADDED_BY_NAME'] ?? 'Cashier',
            'count': coupon['quantity'],
            'couponId': coupon['couponId'],
            'couponName': coupon['couponName'],
            'couponData': (coupon is Map)
                ? Map<String, dynamic>.from(coupon)
                : <String, dynamic>{},
          });
        }
      }

      salesmanReportCouponList.clear();

      if (couponIds.isNotEmpty) {
        List<Future<DocumentSnapshot>> futures = [];
        for (String couponId in couponIds) {
          futures.add(db.collection('COUPONS').doc(couponId).get());
        }
        session.trackRead('COUPONS', 'query', couponIds.length);

        List<DocumentSnapshot> couponDocs = await Future.wait(futures);

        for (var couponDoc in couponDocs) {
          if (couponDoc.exists) {
            Map<String, dynamic> couponData =
                couponDoc.data() as Map<String, dynamic>;
            salesmanReportCouponList.add({
              'couponId': couponDoc.id,
              'name': couponData['NAME'] ?? '',
            });
          }
        }
      }

      filterSalesmanReportData();
    } catch (e) {
      print('Error fetching salesman report: $e');
    } finally {
      isSalesmanLoadingReport = false;
      notifyListeners();
      session.end();
    }
  }

  void filterSalesmanReportData() {
    salesmanFilteredReportData = salesmanAllReportData.where((data) {
      bool couponMatch = salesmanSelectedReportCoupon == 'All' ||
          data['couponId'] == salesmanSelectedReportCoupon;

      return couponMatch;
    }).toList();

    notifyListeners();
  }

  double calculateLeafPrice(
    CouponPurchaseModel coupon,
    String? taxCategory,
  ) {
    // if (coupon.isCustomerCoupon) {
    //   print("🧮 calculateLeafPrice CALLED (CUSTOMER COUPON)");
    //   print(" couponName: ${coupon.couponName}");
    //   print(" price: ${coupon.price}");
    //   print(" leafCount: ${coupon.leafCount}");
    //
    //   if (coupon.leafCount == 0) {
    //     print(" ⚠️ leafCount is 0 — returning 0.0");
    //     return 0.0;
    //   }
    //
    //   double result = coupon.price / coupon.leafCount;
    //   print(" CUSTOMER COUPON → leafPrice result: $result");
    //   return result;
    // }
    if (coupon.isCustomerCoupon) {
      print("🧮 calculateLeafPrice CALLED (CUSTOMER COUPON)");
      print("   couponName: ${coupon.couponName}");
      print("   price: ${coupon.price}");
      print("   leafCount: ${coupon.leafCount}");
      print("   taxCategory: $taxCategory");

      if (coupon.leafCount == 0) {
        print("   ⚠️ leafCount is 0 — returning 0.0");
        return 0.0;
      }

      double result;
      if (taxCategory?.trim().toUpperCase() == "INCLUDING") {
        double priceAfterVat = coupon.price / 1.05;
        result = priceAfterVat / coupon.leafCount;
      } else {
        result = coupon.price / coupon.leafCount;
      }

      print("   CUSTOMER COUPON → leafPrice result: $result");
      return result;
    }
    double calcPrice = coupon.leafCalculationPrice;

    print("🧮 calculateLeafPrice CALLED");
    print("   couponName: ${coupon.couponName}");
    print("   leafCalculationPrice: $calcPrice");
    print("   leafCount: ${coupon.leafCount}");
    print("   taxCategory: $taxCategory");

    if (calcPrice == 0) {
      print("   ⚠️ calcPrice is 0 — returning 0.0");
      return 0.0;
    }

    if (taxCategory == "INCLUDING") {
      // OLD (WRONG):  return coupon.leafCount / calcPriceAfterVat
      // NEW (CORRECT):
      double calcPriceAfterVat = calcPrice / 1.05;
      double result = calcPriceAfterVat / coupon.leafCount;
      print("   INCLUDING → calcPriceAfterVat: $calcPriceAfterVat");
      print("   INCLUDING → leafPrice result: $result");
      return result;
    } else {
      // OLD (WRONG):  return coupon.leafCount / calcPrice
      // NEW (CORRECT):
      double result = calcPrice / coupon.leafCount;
      print("   EXCLUDING → leafPrice result: $result");
      return result;
    }
  }

  /// foc return section ...........
  int fiveGallonReturnFoc = 0;
  TextEditingController returnFocController = TextEditingController(text: '0');

  void incrementFocReturnQuantity(int approvedFocBottles) {
    print(
        "🔵 FOC RETURN INCREMENT - before: fiveGallonReturnFoc=$fiveGallonReturnFoc, fiveGallonReturnQuantity=$fiveGallonReturnQuantity");
    if (fiveGallonReturnFoc < approvedFocBottles) {
      fiveGallonReturnFoc++;
      fiveGallonReturnQuantity++;
      returnFocController.text = fiveGallonReturnFoc.toString();
    }
    print(
        "🔵 FOC RETURN INCREMENT - after: fiveGallonReturnFoc=$fiveGallonReturnFoc, fiveGallonReturnQuantity=$fiveGallonReturnQuantity");
    notifyListeners();
  }

  void decrementFocReturnQuantity() {
    if (fiveGallonReturnFoc > 0) {
      fiveGallonReturnFoc--;
      fiveGallonReturnQuantity--;
      returnFocController.text = fiveGallonReturnFoc.toString();
      notifyListeners();
    }
  }

  void updateFocReturnQuantity(int newQuantity, int approvedFocBottles) {
    if (newQuantity <= approvedFocBottles && newQuantity >= 0) {
      int diff = newQuantity - fiveGallonReturnFoc;
      fiveGallonReturnFoc = newQuantity;
      fiveGallonReturnQuantity += diff;
      returnFocController.text = fiveGallonReturnFoc.toString();
    }
    notifyListeners();
  }

  void resetFoc() {
    fiveGallonReturnQuantity -= fiveGallonReturnFoc;
    fiveGallonReturnFoc = 0;
    returnFocController.text = '0';
    notifyListeners();
  }

  /// foc lost section................

  int lostFocQuantity = 0;

  void incrementLostFoc(
      int approvedFocBottles, CustomerDetailsModel customerData) {
    double depositPrice = customerData.fiveGallonBottle.depositPrice;
    if (lostFocQuantity < approvedFocBottles) {
      lostFocQuantity++;
      lostFiveGallonTotalPrice =
          (fiveGallonLostFacility + lostFocQuantity) * depositPrice;
      lostGrandTotal();
    }
    notifyListeners();
  }

  void decrementLostFoc(CustomerDetailsModel customerData) {
    double depositPrice = customerData.fiveGallonBottle.depositPrice;
    if (lostFocQuantity > 0) {
      lostFocQuantity--;
      lostFiveGallonTotalPrice =
          (fiveGallonLostFacility + lostFocQuantity) * depositPrice;
      lostGrandTotal();
    }
    notifyListeners();
  }

  // Future<void> addProduct() async {
  //   final db = FirebaseFirestore.instance;
  //
  //   String docId = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //   Map<String, dynamic> productPrice = {
  //     "Abu Dhabi": {
  //       "PRICE": 350,
  //       "OFFER_PRICE": 350,
  //       "OFF_PRICE": 2,
  //     },
  //     "Ajman": {
  //       "PRICE": 350,
  //       "OFFER_PRICE": 350,
  //       "OFF_PRICE": 2,
  //     },
  //     "Al Ain": {
  //       "PRICE": 350,
  //       "OFFER_PRICE": 350,
  //       "OFF_PRICE": 1,
  //     },
  //     "Al Barsha": {
  //       "PRICE": 10,
  //       "OFFER_PRICE": 9,
  //       "OFF_PRICE": 10,
  //     },
  //     "Al Test Region": {
  //       "PRICE": 350,
  //       "OFFER_PRICE": 9,
  //       "OFF_PRICE": 10,
  //     },
  //     "Dubai": {
  //       "PRICE": 350,
  //       "OFFER_PRICE": 350,
  //       "OFF_PRICE": 1,
  //     },
  //     "Ras al Kaima": {
  //       "PRICE": 350,
  //       "OFFER_PRICE": 0.79,
  //       "OFF_PRICE": 21,
  //     },
  //     "RasalKaima": {
  //       "PRICE": 350,
  //       "OFFER_PRICE": 0.99,
  //       "OFF_PRICE": 1,
  //     },
  //     "Sharjah": {
  //       "PRICE": 350,
  //       "OFFER_PRICE": 350,
  //       "OFF_PRICE": 1,
  //     },
  //     "Test Region": {
  //       "PRICE": 50,
  //       "OFFER_PRICE": 9,
  //       "OFF_PRICE": 50,
  //     },
  //   };
  //   await db.collection("PRODUCTS").doc(docId).set({
  //     "ADDED_BY": "user123",
  //     "ADDED_BY_NAME": "Asif",
  //     "ADDED_TIME": FieldValue.serverTimestamp(),
  //     "DOC_ID": docId,
  //
  //     "PRODUCT_CATEGORY_ID": "1739006945144",
  //     "PRODUCT_CATEGORY_NAME": "Accessories",
  //     "PRODUCT_DESCRIPTION": "xcx",
  //
  //     "PRODUCT_ID": docId,
  //     "PRODUCT_IMAGE": "https://firebasestorage.googleapis.com/v0/b/riviere-a1ff4.firebasestorage.app/o/products%2F1773913106421.jpg?alt=media&token=a6a66e0e-4726-47d3-b5c4-938272224bbe",
  //     "PRODUCT_IMAGE_BASE64": "base64string",
  //     "PRODUCT_NAME": "Coupon cooler",
  //
  //     "PRODUCT_PRICE": productPrice,
  //
  //     "RETURN_PRODUCT_ID": "1747819226933",
  //     "SUB_CATEGORY_ID": "1747810634647",
  //     "SUB_CATEGORY_NAME": "Hot&CoolDispenser",
  //   }, SetOptions(merge: true));
  // }
  bool isViewMoreFiveSalesDetails = false;
  void toggleFiveGallenForSalesdDetails() {
    isViewMoreFiveSalesDetails = !isViewMoreFiveSalesDetails;
    notifyListeners();
  }

  bool isViewMoreCouponSalesDetails = false;
  void toggleCouponForSalesdDetails() {
    isViewMoreCouponSalesDetails = !isViewMoreCouponSalesDetails;
    notifyListeners();
  }

  void resetViewMore() {
    isViewMoreFiveSalesDetails = false;
    isViewMoreCouponSalesDetails = false;
    notifyListeners();
  }

  /// manual entry typing sectoin ...............................
  ///
  Future<void> setDepositQtyDirectly(BuildContext context,
      CustomerDetailsModel customerData, int typedQty) async {
    if (typedQty == 0) {
      extraFiveGallonDepositQty = 0;
      calculateFiveGallonTotalPrice(customerData);
      extraGrandTotal();
      notifyListeners();
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final staffRouteId = prefs.getStringList('routeId');

    final jobRole = prefs.getString('job_role');
    String? userId = prefs.getString('userId');
    print("🔍 setFacilityQtyDirectly - staffId: $userId, jobRole: $jobRole");

    String stockId;
    if (jobRole == "Sales Executive") {
      if (userId == null || userId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No staff ID found');
        return;
      }
      stockId = userId;
    } else {
      if (staffRouteId == null || staffRouteId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No route ID found');
        return;
      }
      stockId = staffRouteId.first;
    }

    if (fiveGallonProductId == '') {
      showWarningSnackBar(context, '⚠️ No five gallon product found');
      return;
    }
    print(
        "🔍 setFacilityQtyDirectly - stockId: $stockId, fiveGallonProductId: $fiveGallonProductId");
    final int stockCount = await getStockCount(
      stockId,
      fiveGallonProductId!,
    );

    final int totalUsed = typedQty + extraFiveGallonFacilityQty;
    if (totalUsed > stockCount) {
      showWarningSnackBar(
          context, '⚠️ Only $stockCount items available in stock');
      extraFiveGallonDepositQty = stockCount - extraFiveGallonFacilityQty;
    } else {
      extraFiveGallonDepositQty = typedQty;
    }

    calculateFiveGallonTotalPrice(customerData);
    extraGrandTotal();
    notifyListeners();
  }

  Future<void> setFacilityQtyDirectly(
      BuildContext context, int typedQty) async {
    if (typedQty == 0) {
      extraFiveGallonFacilityQty = 0;
      notifyListeners();
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final staffRouteId = prefs.getStringList('routeId');
    final jobRole = prefs.getString('job_role');
    String? userId = prefs.getString('userId');
    print("🔍 setFacilityQtyDirectly - staffId: $userId, jobRole: $jobRole");

    String stockId;
    if (jobRole == "Sales Executive") {
      if (userId == null || userId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No staff ID found');
        return;
      }
      stockId = userId;
    } else {
      if (staffRouteId == null || staffRouteId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No route ID found');
        return;
      }
      stockId = staffRouteId.first;
    }

    if (fiveGallonProductId == '') {
      showWarningSnackBar(context, '⚠️ No five gallon product found');
      return;
    }
    print(
        "🔍 setFacilityQtyDirectly - stockId: $stockId, fiveGallonProductId: $fiveGallonProductId");
    final int stockCount = await getStockCount(
      stockId,
      fiveGallonProductId!,
    );

    final int totalUsed = extraFiveGallonDepositQty + typedQty;
    if (totalUsed > stockCount) {
      showWarningSnackBar(
          context, '⚠️ Only $stockCount items available in stock');
      extraFiveGallonFacilityQty = stockCount - extraFiveGallonDepositQty;
    } else {
      extraFiveGallonFacilityQty = typedQty;
    }

    notifyListeners();
  }

  void setLostQtyDirectly(CustomerDetailsModel customerData, int typedQty) {
    if (typedQty == 0) {
      final int current = lostDepositQuantity;
      for (int i = 0; i < current; i++) {
        decrementLostAgreement(customerData);
      }
      lostGrandTotal();
      return;
    }

    final int current = lostDepositQuantity;

    if (typedQty > current) {
      final int diff = typedQty - current;
      for (int i = 0; i < diff; i++) {
        incrementLostAgreement(
          customerData.fiveGallonBottle!.deposit,
          customerData.fiveGallonBottle!.facility,
          customerData.approvedFocBottles,
          customerData,
        );
      }
    } else if (typedQty < current) {
      final int diff = current - typedQty;
      for (int i = 0; i < diff; i++) {
        decrementLostAgreement(customerData);
      }
    }
    lostGrandTotal();
    notifyListeners();
  }

  final Map<String, TextEditingController> lostAccessoriesControllers = {};

  TextEditingController getLostAccessoriesController(String productId) {
    lostAccessoriesControllers[productId] ??= TextEditingController(text: '0');
    return lostAccessoriesControllers[productId]!;
  }

  void setLostAccessoriesQtyDirectly(String productId, int typedQty) {
    int index =
        lostAccessoriesList.indexWhere((item) => item.productId == productId);
    if (index == -1) return;

    final item = lostAccessoriesList[index];
    final int maxQty = item.quantity;

    if (typedQty == 0) {
      lostAccessoriesList[index] =
          lostAccessoriesList[index].copyWith(saleCount: 0);
      lostGrandTotal();
      notifyListeners();
      return;
    }

    if (typedQty > maxQty) {
      lostAccessoriesList[index] =
          lostAccessoriesList[index].copyWith(saleCount: maxQty);
    } else {
      lostAccessoriesList[index] =
          lostAccessoriesList[index].copyWith(saleCount: typedQty);
    }

    lostGrandTotal();
    notifyListeners();
  }

  final Map<String, TextEditingController> returnAccessoriesControllers = {};

  TextEditingController getReturnAccessoriesController(String productId) {
    returnAccessoriesControllers[productId] ??=
        TextEditingController(text: '0');
    return returnAccessoriesControllers[productId]!;
  }

  void setReturnAccessoriesQtyDirectly(String productId, int typedQty) {
    int index =
        returnAccessoriesList.indexWhere((item) => item.productId == productId);
    if (index == -1) return;

    final int maxQty = returnAccessoriesList[index].quantity;

    if (typedQty == 0) {
      returnAccessoriesList[index] =
          returnAccessoriesList[index].copyWith(saleCount: 0);
      notifyListeners();
      return;
    }

    if (typedQty > maxQty) {
      returnAccessoriesList[index] =
          returnAccessoriesList[index].copyWith(saleCount: maxQty);
    } else {
      returnAccessoriesList[index] =
          returnAccessoriesList[index].copyWith(saleCount: typedQty);
    }

    notifyListeners();
  }

  final Map<String, TextEditingController> extraAccessoriesControllers = {};

  TextEditingController getExtraAccessoriesController(String productId) {
    extraAccessoriesControllers[productId] ??= TextEditingController(text: '0');
    return extraAccessoriesControllers[productId]!;
  }

  Future<void> setExtraAccessoriesQtyDirectly(
      BuildContext context,
      ProductModel item,
      int typedQty,
      SalesExecutiveProvider salesExPro)
  async {
    // final stockId = await getUnifiedRouteId(context);
    // if (stockId == null) return;
    //
    // final int stockCount = await getStockCount(stockId, item.productId);
    final prefs = await SharedPreferences.getInstance();
    final staffRouteId = prefs.getStringList('routeId');
    final jobRole = prefs.getString('job_role');
    String? userId = prefs.getString('userId');
    print(
        "🔍 setExtraAccessoriesQtyDirectly - staffId: $userId, jobRole: $jobRole");

    String stockId;
    if (jobRole == "Sales Executive") {
      if (userId == null || userId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No staff ID found');
        return;
      }
      stockId = userId;
    } else {
      if (staffRouteId == null || staffRouteId.isEmpty) {
        showWarningSnackBar(context, '⚠️ No route ID found');
        return;
      }
      stockId = staffRouteId.first;
    }

    final int stockCount = await getStockCount(stockId, item.productId);

    if (typedQty == 0) {
      item.salesCount = 0;
      extraGrandTotal();
      notifyListeners();
      return;
    }

    if (typedQty > stockCount) {
      showWarningSnackBar(
          context, '⚠️ Only $stockCount items available in stock');
      item.salesCount = stockCount;
    } else {
      item.salesCount = typedQty;
    }
    getExtraAccessoriesController(item.productId).text =
        item.salesCount.toString();
    item.isSelected = item.salesCount > 0;
    extraGrandTotal();
    notifyListeners();

    final selectedProducts = getSelectedExtraAgreementItems();
    salesExPro.startQRScanningProcess(selectedProducts);
    if (salesExPro.isShowingQRDialog) {
      await salesExPro.showQRDialog(context, selectedProducts);
    }
  }

  final Map<String, TextEditingController> couponControllers = {};

  TextEditingController getCouponController(String couponId) {
    couponControllers[couponId] ??= TextEditingController(text: '0');
    return couponControllers[couponId]!;
  }

  void setCouponQtyDirectly(String couponId, int typedQty,
      CustomerDetailsModel? customerData, BuildContext context) {
    for (var coupon in couponsDataList) {
      if (coupon.couponId == couponId) {
        if (!coupon.isSelected) return;

        if (typedQty > coupon.stock) {
          coupon.selectedQuantity = coupon.stock;
        } else if (typedQty < 1) {
          coupon.selectedQuantity = 1; // ✅ minimum 1
        } else {
          coupon.selectedQuantity = typedQty;
        }

        final index =
            selectedCustomerCoupons.indexWhere((c) => c.couponId == couponId);
        if (index != -1) {
          final existing = selectedCustomerCoupons[index];
          selectedCustomerCoupons[index] = CouponPurchaseModel(
            id: existing.id,
            couponId: existing.couponId,
            couponName: existing.couponName,
            price: existing.price,
            leafCount: existing.leafCount,
            leafCalculationPrice: existing.leafCalculationPrice,
            usedLeafCount: existing.usedLeafCount,
            isCustomerCoupon: existing.isCustomerCoupon,
            totalLeaf: existing.totalLeaf,
            currentStock: existing.currentStock,
            selectedQuantity: coupon.selectedQuantity,
          );
        }

        if (customerData != null) {
          salesDetailsGrandTotalSum(customerData);
        }
        notifyListeners();
        break;
      }
    }
  }

  List<ComplaintProductModel> complaintReasonProducts = [];
  bool isFetchingComplaintProducts = false;

  Future<void> fetchComplaintReasonProducts() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchComplaintReasonProducts',
    );
    isFetchingComplaintProducts = true;
    notifyListeners();
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('PRODUCTS')
          .where('PRODUCT_CATEGORY_NAME',
              isEqualTo: 'Five Gallon Filled Damage Bottle')
          .get();
      session.trackRead('PRODUCTS', 'query', snapshot.docs.length);
      complaintReasonProducts = snapshot.docs
          .map((doc) => ComplaintProductModel.fromMap(doc.data()))
          .toList();
    } catch (e) {
      debugPrint('fetchComplaintReasonProducts error: $e');
    } finally {
      session.end();
    }
    isFetchingComplaintProducts = false;
    notifyListeners();
  }

  void _verifyAgreementSaved(
    String agreementId,
    BuildContext context, {
    required String routeNumber,
    required String customerId,
    required String customerName,
    required String billId,
    required String fromWhere,
  }) {
    Future.delayed(const Duration(seconds: 12), () async {
      try {
        final doc =
            await db.collection("SERVICE_AGREEMENTS").doc(agreementId).get();

        if (!doc.exists) {
          debugPrint("⚠️ Agreement $agreementId NOT on server");

          // 🔍 Log the missing-agreement event for later investigation
          await db.collection("STOCK_UPDATE_DEBUG_LOGS").doc(agreementId).set({
            "AGREEMENT_ID": agreementId,
            "STATUS": "EXTRA AGREEMENT MISSING",
            "ROUTE_NUMBER": routeNumber,
            "CUSTOMER_ID": customerId,
            "CUSTOMER_NAME": customerName,
            "BILL_ID": billId,
            "FROM_WHERE": fromWhere,
            "DETECTED_AT": DateTime.now().toIso8601String(),
            "DETECTED_AT_MILLIS": DateTime.now().millisecondsSinceEpoch,
          }, SetOptions(merge: true));

          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Extra agreement was not saved, please check"),
              ),
            );
          }
        } else {
          debugPrint("✅ Agreement $agreementId confirmed on server");
        }
      } catch (e) {
        debugPrint("⚠️ Verify failed for $agreementId: $e");

        await db.collection("STOCK_UPDATE_DEBUG_LOGS").doc(agreementId).set({
          "AGREEMENT_ID": agreementId,
          "STATUS": "VERIFY_FAILED",
          "ERROR": e.toString(),
          "ROUTE_NUMBER": routeNumber,
          "CUSTOMER_ID": customerId,
          "CUSTOMER_NAME": customerName,
          "BILL_ID": billId,
          "FROM_WHERE": fromWhere,
          "DETECTED_AT": DateTime.now().toIso8601String(),
          "DETECTED_AT_MILLIS": DateTime.now().millisecondsSinceEpoch,
        }, SetOptions(merge: true));
      }
    });
  }

  Future<bool> fetchAlgoliaConfig(String docId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAlgoliaConfig',
    );
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('Algolia')
          .doc(docId)
          .get();
      session.trackRead('Algolia', 'doc', 1);

      if (!snapshot.exists || snapshot.data() == null) {
        return false;
      }

      final config = AlgoliaConfigModel.fromMap(snapshot.data()!);

      if (config.appId.isEmpty ||
          config.apiKey.isEmpty ||
          config.index.isEmpty) {
        throw Exception('Algolia config document is missing required fields');
      }

      _client = SearchClient(
        appId: config.appId,
        apiKey: config.apiKey,
      );
      _indexName = config.index;

      return true;
    } catch (e) {
      throw Exception('Failed to fetch Algolia config: $e');
    } finally {
      session.end();
    }
  }
}
