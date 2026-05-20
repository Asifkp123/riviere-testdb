
import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';
import 'package:algolia_client_search/algolia_client_search.dart';
import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xls;

import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/models/ServiceRequestModel.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:developer';
import '../../../Constants/my_functions.dart';
import '../../../Providers/MainProvider.dart';
import '../../Customer Care (Web)/modalClass/modals.dart';
import '../../../Models/productModel.dart' as pm;
import '../../Sales Executive/models/EnquiryModel.dart' hide CustomerTypeModel;
import '../../SalesManager/modalClass/MissingAndExcessModel.dart';
import '../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../SalesManager/modalClass/serviceAgreementModelForSalesManager.dart';
import '../../Salesman/models/salesDetailsModel.dart';
import '../models/RoutesModel.dart';
import '../models/adminModels.dart';
import '../models/bennersModelClass.dart';
import '../models/bulk_customers_model.dart';
import '../models/composition_model.dart';
import '../models/coupon_redemption_model.dart';
import '../models/daily_sales_report_model.dart';
import '../models/new_enquiry_report_model.dart';
import '../models/phoneOrderModel.dart';
import '../models/shifted_customers_model.dart';
import '../widgets/filter_buttons_for_admin.dart';
import 'admin_web_controller.dart';
import 'dashboardScreenControllerForAdmin.dart';
import 'package:universal_html/html.dart' as html;
import 'dart:ui' as ui;
import '../../SalesManager/modalClass/coupenModel.dart';
import '../../Salesman/models/serviceAgreement_model.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as web_file;
import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'package:printing/printing.dart';
import 'package:firebase_database/firebase_database.dart'
    show FirebaseDatabase, DatabaseReference;

import 'package:excel/excel.dart' as excelLib;

class AdminProvider with ChangeNotifier {
  bool _isLoggedOut = false;
  bool get isLoggedOut => _isLoggedOut;

  AdminProvider() {
    log("AdminProvider initialized");
    _isLoggedOut = false;

    // Initialize FocusNodes (these are fast, no Firestore)
    customerNameFocus = FocusNode();
    mobileNumberFocus = FocusNode();
    whatsappNumberFocus = FocusNode();
    emailFocus = FocusNode();
    streetNameFocus = FocusNode();
    mainRoadFocus = FocusNode();
    landMarkFocus = FocusNode();
    buildingNameFocus = FocusNode();
    buildingNumberFocus = FocusNode();
    floorFocus = FocusNode();
    roomNumberFocus = FocusNode();
    weeklyConsumptionFocus = FocusNode();
    currentWeeklyConsumptionFocus = FocusNode();
    numberOfDispenserFocus = FocusNode();
    remarkFocus = FocusNode();
    buildingLocationFocus = FocusNode();
    bottlePrizeFocus = FocusNode();
    routeFocusNode = FocusNode();
    locationFocusNode = FocusNode();
    currentSupplierFocusNode = FocusNode();
    enterButtonFocusNode = FocusNode();
    customerTypeFocusNode = FocusNode();
    homeFocusNode = FocusNode();

    // ✅ LAZY LOADING: Only fetch essential data first
    // Other data will be fetched when needed (on-demand)
    _loadEssentialData();

    log("✅ AdminProvider constructor completed (lazy loading enabled)");
  }

  /// Load only essential data on startup
  Future<void> _loadEssentialData() async {
    log("🚀 Starting essential data loading...");

    // Priority 1: Regions (needed for most screens)
    await Future.delayed(Duration(milliseconds: 500));
    if (!shouldAbortFetch()) {
      await fetchRegionsFromFirestore();
    }

    // Priority 2: Routes & Locations (needed for navigation)
    await Future.delayed(Duration(milliseconds: 300));
    if (!shouldAbortFetch()) {
      await fetchRegions();
      await getRegionsForAdmin();
      await fetchJobRoles();
      getJobRollForAdmin();
      await getRouteDetails(); // ✅ ADDED: Fetch route details on startup
      await getLocations();
    }

    // Priority 3: Products & Categories (can load later)
    await Future.delayed(Duration(milliseconds: 500));
    if (!shouldAbortFetch()) {
      await getProductCategories();
      await getProductsPriceByCategory();
      await getAllOffers();
    }

    log("✅ Essential data loading completed");

    // Load remaining data in background with delays
    // _loadBackgroundData();
  }

  /// Load non-essential data in background
  Future<void> _loadBackgroundData() async {
    log("🔄 Starting background data loading...");

    // ✅ REORDERED: Light tasks first, heavy tasks last
    // Note: Void functions are wrapped in Future() to make them awaitable
    final backgroundTasks = [
      // Light tasks (fast)
      () => fetchStaffTypes(),
      // () => getRegionsForAdmin(),
      () => fetchFiltersFromBills(),
      () => Future.sync(() => getRegionsForAddRoute()), // Wrap void function
      () => getSuppliers(),
      () => getCustomerTypes(),
      () => fetchJobRoles(),

      // Medium tasks
      () => fetchAllRegions(),
      () => Future.sync(() => _filterCustomers()), // Wrap void function
      () => getRegion(),
      () => fetchAllPendingFOCForAdmin(),
      () => fetchAllApprovedFOCForAdmin(),
      () => fetchAndAddSalesExecutiveNames(),
      () => fetchAndAddSalesExecutiveAndSalesmanNames(),
      () => fetchAndAddSalesManNames(),
      () => getAllregions(),

      // Heavy tasks (last - getBuildings fetches 29k+ records!)
      () => Future.sync(() =>
          getBuildingNamesForSelectedLocationRouteAndRegion()), // Wrap sync function
      () => getBuildings(), // ⚠️ HEAVY: 29,316 buildings
    ];

    // Execute tasks sequentially with delays
    for (int i = 0; i < backgroundTasks.length; i++) {
      await Future.delayed(Duration(milliseconds: 300));
      if (shouldAbortFetch()) {
        log("⚠️ Background loading aborted (user logged out)");
        return;
      }

      try {
        final startTime = DateTime.now().millisecond;
        log("📦 Background task ${i + 1}/${backgroundTasks.length} started");
        await backgroundTasks[i](); // ✅ MUST HAVE AWAIT
        final endTime = DateTime.now().millisecond;
        log("✅ Background task ${i + 1}/${backgroundTasks.length} completed (${endTime - startTime}ms)");
      } catch (e) {
        log("❌ Background task ${i + 1} failed: $e");
      }
    }

    log("✅ All background data loading completed");
  }

  /// Call this method before any fetch operation to check if user is logged out
  bool shouldAbortFetch() {
    return _isLoggedOut;
  }

  /// Call this method when logging out to stop all fetch operations
  void markAsLoggedOut() {
    _isLoggedOut = true;
    log("AdminProvider marked as logged out - all fetch operations will be aborted");
    notifyListeners();
  }

  /// Reset the logout flag when logging in
  void markAsLoggedIn() {
    _isLoggedOut = false;
    log("AdminProvider marked as logged in");
    notifyListeners();
  }

  bool isLoadingInHandProducts = false;
  Map<String, dynamic> inHandProductData = {};

  String selectedPriceRequestStatus = 'Pending';
  DateTime? priceRequestStartDate;
  DateTime? priceRequestEndDate;
  String? selectedPriceRequestRoute;

  void setSelectedPriceRequestStatus(String status) {
    selectedPriceRequestStatus = status;
    notifyListeners();
  }

  void setPriceRequestDateRange(DateTime? start, DateTime? end) {
    priceRequestStartDate = start;
    priceRequestEndDate = end;
    notifyListeners();
  }

  void setPriceRequestRoute(String? route) {
    selectedPriceRequestRoute = route;
    notifyListeners();
  }

  Future<void> fetchInHandProducts(String customerId) async {
    isLoadingInHandProducts = true;
    notifyListeners();

    try {
      final billQuerySnapshot = await db
          .collection("SERVICE_AGREEMENTS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();

      Map<String, dynamic> results = {
        'fiveGallonBottle': {
          'deposit': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
          'facility': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
          'total': 0.0,
          'image': '',
          'totalFiveGallon': 0.0,
        },
        'products': {},
        'productsTotal': 0.0,
        'productsCount': 0.0
      };

      if (billQuerySnapshot.docs.isEmpty) {
        inHandProductData = results;
        isLoadingInHandProducts = false;
        notifyListeners();
        return;
      }

      double depositIssuedCount = 0.0;
      double depositReturnCount = 0.0;
      double facilityIssuedCount = 0.0;
      double facilityReturnCount = 0.0;
      double depositPricePerUnit = 0.0;
      String productImage = "";

      for (var doc in billQuerySnapshot.docs) {
        final map = Map<String, dynamic>.from(doc.data());
        final agreementType = (map["AGREEMENT_TYPE"] ?? "").toString();
        final existingCustomer = (map["EXISTING_CUSTOMER"] ?? "").toString();
        final isNewOrExtra = agreementType == "NEW" || agreementType == "EXTRA";

        // ---- Handle Five Gallon Bottle ----
        if (map["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
          final bottleData =
              Map<String, dynamic>.from(map["FIVE_GALLON_BOTTLE"]);

          final deposit = (bottleData["DEPOSIT"] ?? 0).toDouble();
          final facility = (bottleData["FACILITY"] ?? 0).toDouble();
          productImage = (bottleData["PRODUCT_IMAGE"] ?? "").toString();
          depositPricePerUnit = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();

          if (existingCustomer == "YES" && agreementType.isEmpty) {
            depositIssuedCount += deposit;
            facilityIssuedCount += facility;
          } else {
            if (isNewOrExtra) {
              depositIssuedCount += deposit;
              facilityIssuedCount += facility;
            } else if (agreementType == "LOST") {
              // Decrement from Issued so it doesn't show in Return count
              depositIssuedCount -= deposit;
              facilityIssuedCount -= facility;
            } else if (agreementType == "RETURN" || agreementType == "CANCEL") {
              depositReturnCount += deposit;
              facilityReturnCount += facility;
            }
          }
        }

        // ---- Handle Products ----
        if (map['PRODUCTS'] is Map<String, dynamic>) {
          try {
            final productsMap = Map<String, dynamic>.from(map['PRODUCTS']);

            for (var entry in productsMap.entries) {
              // final productId = entry.key; // Not used in original logic
              final productData = Map<String, dynamic>.from(entry.value);

              final planType = (productData["PLAN"] ?? '').toString();
              final category = (productData["CATEGORY"] ?? '').toString();
              final productName = (productData["NAME"] ?? '').toString();
              final imageUrl = (productData["IMAGE_URL"] ?? '').toString();
              final quantity = (productData["QUANTITY"] ?? 0).toDouble();
              final price = (productData["PRICE"] ?? 0).toDouble();

              // Include Accessories, Pet Bottles, Dispensers and other relevant categories
              if ((category == "Accessories" ||
                      category == "Pet Bottles" ||
                      category == "PET BOTTLES" ||
                      category == "Water Dispenser" ||
                      category == "Dispenser" ||
                      category == "Cooler") &&
                  productName != "Tissue (5pcs)") {
                // Use product name as the unique key instead of productId to group same products
                final uniqueKey = productName;

                results['products'].putIfAbsent(
                    uniqueKey,
                    () => {
                          'name': productName,
                          'image': imageUrl,
                          'price': price,
                          'facility': {
                            'issued': 0.0,
                            'return': 0.0,
                            'net': 0.0
                          },
                          'sale': {'issued': 0.0, 'return': 0.0, 'net': 0.0},
                          'total': 0.0,
                          'totalCount': 0.0
                        });

                final product = results['products'][uniqueKey];

                if (existingCustomer == "YES" && agreementType.isEmpty) {
                  if (planType == "Facility") {
                    product['facility']['issued'] += quantity;
                  } else if (planType == "Sale") {
                    product['sale']['issued'] += quantity;
                  }
                } else {
                  if (planType == "Facility") {
                    (isNewOrExtra)
                        ? product['facility']['issued'] += quantity
                        : (agreementType == "LOST")
                            ? product['facility']['issued'] -= quantity
                            : (agreementType == "RETURN" ||
                                    agreementType == "CANCEL")
                                ? product['facility']['return'] += quantity
                                : null;
                  } else if (planType == "Sale") {
                    (isNewOrExtra)
                        ? product['sale']['issued'] += quantity
                        : (agreementType == "LOST")
                            ? product['sale']['issued'] -= quantity
                            : (agreementType == "RETURN" ||
                                    agreementType == "CANCEL")
                                ? product['sale']['return'] += quantity
                                : null;
                  }
                }
              }
            }
          } catch (e, stackTrace) {
            debugPrint('Error parsing PRODUCTS: $e');
            debugPrintStack(stackTrace: stackTrace);
          }
        }
        // ---- Handle Products ----
      }

      // ---- Final calculations ----
      final depositNet = depositIssuedCount - depositReturnCount;
      final facilityNet = facilityIssuedCount - facilityReturnCount;
      final totalFiveGallon = depositNet + facilityNet;

      results['fiveGallonBottle']['deposit'] = {
        'issued': depositIssuedCount,
        'return': depositReturnCount,
        'net': depositNet,
        'total': depositNet * depositPricePerUnit,
        'image': productImage,
      };

      results['fiveGallonBottle']['facility'] = {
        'issued': facilityIssuedCount,
        'return': facilityReturnCount,
        'net': facilityNet,
        'total': 0.0,
        'image': productImage,
      };

      results['fiveGallonBottle']['total'] =
          results['fiveGallonBottle']['deposit']['total'];
      results['fiveGallonBottle']['totalFiveGallon'] = totalFiveGallon;

      double totalProductsAmount = 0.0;
      double totalProductsCount = 0.0;

      results['products'].forEach((_, product) {
        product['facility']['net'] = (product['facility']['issued'] ?? 0.0) -
            (product['facility']['return'] ?? 0.0);
        product['sale']['net'] = (product['sale']['issued'] ?? 0.0) -
            (product['sale']['return'] ?? 0.0);

        product['total'] = product['sale']['net'] * (product['price'] ?? 0.0);
        product['totalCount'] =
            product['sale']['net'] + product['facility']['net'];

        totalProductsAmount += product['total'];
        totalProductsCount += product['totalCount'];
      });

      results['productsTotal'] = totalProductsAmount;
      results['productsCount'] = totalProductsCount;

      inHandProductData = results;
    } catch (e) {
      print('Error fetching inHandProducts: $e');
      inHandProductData = {};
    }

    isLoadingInHandProducts = false;
    notifyListeners();
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;
  firebase_storage.Reference ref = FirebaseStorage.instance.ref("IMAGEURL");

// sub category function...
  String? _selectedSubCategory;

  String? get selectedSubCategory => _selectedSubCategory;

  void setSelectedSubCategory(String value) {
    _selectedSubCategory = value;
    notifyListeners();
  }

  List<SubCategoryClass> subCategoriesList = [];

  Future<void> addSubCategoryToFirestore(BuildContext context) async {
    try {
      final String docId = DateTime.now().millisecondsSinceEpoch.toString();
      final String subCategoryId = docId;

      await FirebaseFirestore.instance
          .collection('SUB_CATEGORY')
          .doc(docId)
          .set({
        'SUB_CATEGORY_ID': subCategoryId,
        'SUB_CATEGORY_NAME': _selectedSubCategory,
        'MAIN_CATEGORY_ID': '',
        'MAIN_CATEGORY_NAME': '',
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sub-category added successfully')),
      );

      _selectedSubCategory = null;
      notifyListeners();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add sub-category: $e')),
      );
    }
  }

  Future<void> getSubCategoriesByMainCategory(String mainCategoryId) async {
    try {
      subCategoriesList.clear();

      QuerySnapshot subcategorySnapshot = await db
          .collection("SUB_CATEGORY") // Make sure collection name is correct
          .where("MAIN_CATEGORY_ID", isEqualTo: mainCategoryId)
          .get();

      print("Subcategories found: ${subcategorySnapshot.docs.length}");

      for (var doc in subcategorySnapshot.docs) {
        subCategoriesList.add(
          SubCategoryClass(
            subCategoryId: doc.get("SUB_CATEGORY_ID"),
            subCategoryName: doc.get("SUB_CATEGORY_NAME"),
            mainCategoryId: doc.get("MAIN_CATEGORY_ID"),
            mainCategoryName: doc.get("MAIN_CATEGORY_NAME"),
          ),
        );
      }

      // Reset selected subcategory when main category changes
      _selectedSubCategory = null;

      notifyListeners();
    } catch (e) {
      print("Error fetching subcategories: $e");
    }
  }

  int _selectedIndex = 0;
  String _selectedCity = 'All';

  int get selectedIndex => _selectedIndex;

  String get selectedCity => _selectedCity;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    getFilteredStaffList(addStaffDetailsList, false, index);
    notifyListeners();
  }

  void setSelectedStaffIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setSelectedDsrIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  // void setSelectedCity(String city) {
  //   _selectedCity = city;
  //   notifyListeners();
  // }

  // String _selectedRegion = 'Dubai';
  //
  // String get selectedRegion => _selectedRegion;
  //
  // void updateRegion(String newRegion) {
  //   _selectedRegion = newRegion;
  //   notifyListeners();
  // }

  String _selectedMineralCompanies = 'Current Supplier';

  String get selectedMineralCompanies => _selectedMineralCompanies;

  void updateCurrentSupplier(String newCategory) {
    _selectedMineralCompanies = newCategory;
    notifyListeners();
  }

  String _selectedEmployeeType = 'Select Job Role';

  String get selectedEmployeeType => _selectedEmployeeType;

  void updateEmployeeType(String newCategory) {
    _selectedEmployeeType = newCategory;
    notifyListeners();
  }

  void setSelectedJobRole(String jobRole) {
    _selectedEmployeeType = jobRole;
    notifyListeners();
  }

  void initializeJobRole(String jobRole) {
    _selectedJobRole = jobRole;
    notifyListeners();
  }

  String _selectedCategory = 'Pet Bottles';

  String get selectedCategory => _selectedCategory;

  void updateCategory(String newCategory) {
    _selectedCategory = newCategory;
    notifyListeners();
  }

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  String? _selectedValue;

  String? get selectedValue => _selectedValue;

  set selectedValue(String? value) {
    _selectedValue = value;
    notifyListeners();
  }

  ///view less or view more
  bool _isExpanded = true;

  bool get isExpanded => _isExpanded;

  void toggleExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  ///from date to date

  DateTime? _fromDate;
  DateTime? _toDate;

  DateTime? get fromDate => _fromDate;

  DateTime? get toDate => _toDate;

  Future<void> selectFromDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _fromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      // Set time to start of the selected day (00:00:00)
      _fromDate =
          DateTime(picked.year, picked.month, picked.day, 0, 0, 0, 0, 0);
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _toDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      // Set time to end of the selected day (23:59:59)
      _toDate =
          DateTime(picked.year, picked.month, picked.day, 23, 59, 59, 999, 999);
      notifyListeners();
    }
  }

  List<String> regions = [];

  Future<void> getAllregions() async {
    try {
      // Access the 'regions' collection in Firestore
      QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection('REGIONS').get();
      regions =
          snapshot.docs.map((doc) => doc['REGION_NAME'] as String).toList();
    } catch (e) {
      print('Error fetching regions: $e');
      regions = []; // Fallback to empty list on error
    }
    notifyListeners();
  }

  ///route

  String _selectedRouteCategoryForMissingOrExcessAdjust = "Missing";

  String get selectedRouteCategoryForMissingOrExcessAdjust =>
      _selectedRouteCategoryForMissingOrExcessAdjust;

  final int _selectedRoutePageIndexForMissingOrExcessAdjust = 0;

  int get selectedRoutePageIndexForMissingOrExcessAdjust =>
      _selectedRoutePageIndexForMissingOrExcessAdjust;

  void setRouteCategoryForMissingOrExcessAdjust(String category) {
    _selectedRouteCategoryForMissingOrExcessAdjust = category;
    notifyListeners();
  }

  int _selectedPageIndex = 0;

  int get selectedPageIndex => _selectedPageIndex;

  void setPageIndex(int index) {
    _selectedPageIndex = index;
    notifyListeners();
  }

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  DateTime? selectedFromDateMA;
  DateTime? selectedToDateMA;

  Future<void> selectFromDateMA(
    BuildContext context,
  ) async {
    final dateProvider = Provider.of<AdminProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedFromDateMA,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedFromDateMA) {
      dateProvider.adminFromDateMA(picked);
    }
  }

  Future<void> selectToDateMA(
    BuildContext context,
  ) async {
    final dateProvider = Provider.of<AdminProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedToDateMA,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedToDateMA) {
      dateProvider.adminToDateMA(picked);
    }
  }

  String regionIdDynamic = '';
  String routeNoDynamic = '';

  void adminFromDateMA(DateTime? date) {
    selectedFromDateMA = date;
    notifyListeners();
  }

  void adminToDateMA(DateTime? date) {
    selectedToDateMA = date;
    notifyListeners();
  }

  /// Unified service agreement state
  int originalFiveGallonDepositAd = 0;
  int originalFiveGallonFacilityAd = 0;
  int currentFiveGallonDepositAd = 0;
  int currentFiveGallonFacilityAd = 0;

  List<pm.ProductModel> currentProductsAd = [];
  double customerBottlePriceAd = 0;
  Map<String, int> originalProductsMapAd = {};
  Map<String, String> originalProductsPlanMapAd = {};
  Map<String, CouponModel> customerCouponsAd = {};
  Map<String, Map<String, int>> originalCouponsMapAd = {};
  bool isLoadingCouponsAd = false;

  List<CouponModel> availableCouponsAd = [];
  bool isLoadingAvailableCouponsAd = false;

  Future<void> fetchCustomerCouponsAd(String customerId) async {
    print(customerId);
    print("customerId");
    isLoadingCouponsAd = true;
    notifyListeners();
    try {
      final couponSnapshot = await db
          .collection('CUSTOMERS')
          .doc(customerId)
          .collection('COUPONS')
          .get();

      customerCouponsAd = {};
      originalCouponsMapAd = {};
      if (couponSnapshot.docs.isNotEmpty) {
        for (var doc in couponSnapshot.docs) {
          final coupon = CouponModel.fromMap(doc.data());
          customerCouponsAd[doc.id] = coupon;
          originalCouponsMapAd[doc.id] = {
            "STOCK": coupon.currentStock,
            "LEAF": coupon.totalLeaf,
          };
        }
      }
    } catch (e) {
      debugPrint('Error fetching coupons: $e');
    }
    isLoadingCouponsAd = false;
    notifyListeners();
  }

  Future<void> fetchAvailableCouponsAd(String regionId) async {
    isLoadingAvailableCouponsAd = true;
    notifyListeners();
    try {
      final query = await db
          .collection("COUPONS")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      availableCouponsAd =
          query.docs.map((doc) => CouponModel.fromMap(doc.data())).toList();
    } catch (e) {
      debugPrint("Error fetching available coupons: $e");
    } finally {
      isLoadingAvailableCouponsAd = false;
      notifyListeners();
    }
  }

  // void toggleAvailableCouponSelectionAd(int index) {
  //   if (index >= 0 && index < availableCouponsAd.length) {
  //     availableCouponsAd[index] = availableCouponsAd[index].copyWith(
  //       isSelected: !(availableCouponsAd[index].isSelected ?? false),
  //     );
  //     notifyListeners();
  //   }
  // }

  void toggleAvailableCouponSelectionAd(int index) {
    if (index >= 0 && index < availableCouponsAd.length) {
      final coupon = availableCouponsAd[index];
      final newSelectedState = !(coupon.isSelected ?? false);

      availableCouponsAd[index] = coupon.copyWith(isSelected: newSelectedState);

      if (newSelectedState) {
        final original = originalCouponsMapAd[coupon.couponId];
        if (original != null) {
          // Existed before — add on top of ORIGINAL values
          customerCouponsAd[coupon.couponId] =
              customerCouponsAd[coupon.couponId]!.copyWith(
            currentStock: original["STOCK"]!.toInt() + coupon.leafCount.toInt(),
            totalLeaf: original["LEAF"]!.toInt() + coupon.leafCount.toInt(),
          );
        } else {
          // Brand new coupon — add fresh
          customerCouponsAd[coupon.couponId] = coupon.copyWith(
            currentStock: coupon.leafCount,
            totalLeaf: coupon.leafCount,
            isSelected: true,
          );
        }
      } else {
        final original = originalCouponsMapAd[coupon.couponId];
        if (original != null) {
          // Restore to original
          customerCouponsAd[coupon.couponId] =
              customerCouponsAd[coupon.couponId]!.copyWith(
            currentStock: original["STOCK"]!.toInt(),
            totalLeaf: original["LEAF"]!.toInt(),
          );
        } else {
          // Was newly added — remove
          customerCouponsAd.remove(coupon.couponId);
        }
      }

      notifyListeners();
    }
  }

  void incrementCouponAd(String couponId) {
    if (customerCouponsAd.containsKey(couponId)) {
      final coupon = customerCouponsAd[couponId]!;
      customerCouponsAd[couponId] = coupon.copyWith(
        currentStock: coupon.currentStock + 1,
        totalLeaf: coupon.totalLeaf + 1,
      );
      notifyListeners();
    }
  }

  void decrementCouponAd(String couponId) {
    if (customerCouponsAd.containsKey(couponId)) {
      final coupon = customerCouponsAd[couponId]!;
      if (coupon.currentStock > 0 || coupon.totalLeaf > 0) {
        customerCouponsAd[couponId] = coupon.copyWith(
          currentStock: coupon.currentStock > 0 ? coupon.currentStock - 1 : 0,
          totalLeaf: coupon.totalLeaf > 0 ? coupon.totalLeaf - 1 : 0,
        );
        notifyListeners();
      }
    }
  }

  // Future<void> initializeAgreementAd(CustomerDetailsModel customerData) async {
  //   originalFiveGallonDepositAd = customerData.fiveGallonBottle.deposit.toInt();
  //   originalFiveGallonFacilityAd = (customerData.fiveGallonBottle.facility + (customerData.approvedFocBottles ?? 0)).toInt();
  //   customerBottlePriceAd = customerData.customerPrice;
  //
  //   currentFiveGallonDepositAd = originalFiveGallonDepositAd;
  //   currentFiveGallonFacilityAd = originalFiveGallonFacilityAd;
  //
  //   originalProductsMapAd = {};
  //   currentProductsAd = customerData.products.values.map((p) {
  //     final prod = p as ProductsModel;
  //     originalProductsMapAd[prod.productId] = prod.quantity;
  //     originalProductsPlanMapAd[prod.productId] = prod.plans.isEmpty ? 'Sale' : prod.plans;
  //     return pm.ProductModel(
  //       prod.productId,
  //       prod.productImage,
  //       prod.productName,
  //       prod.price,
  //       prod.quantity,
  //       true, // isSelected
  //       prod.plans.isEmpty ? 'Sale' : prod.plans,
  //       prod.productCategory,
  //       0.0, // offerPrice
  //       0.0, // offPrice
  //       customerData.region,
  //       TextEditingController(),
  //       TextEditingController(),
  //       prod.price,
  //       prod.returnProductId,
  //       0.0, // weight/etc
  //     );
  //   }).toList();
  //
  //   notifyListeners();
  //   await fetchCustomerCouponsAd(customerData.customerId);
  //   await fetchAvailableCouponsAd(customerData.regionId);
  // }

  Future<void> initializeAgreementAd(CustomerDetailsModel customerData) async {
    originalFiveGallonDepositAd = customerData.fiveGallonBottle.deposit.toInt();
    originalFiveGallonFacilityAd = (customerData.fiveGallonBottle.facility +
            (customerData.approvedFocBottles ?? 0))
        .toInt();
    customerBottlePriceAd = customerData.customerPrice;

    currentFiveGallonDepositAd = originalFiveGallonDepositAd;
    currentFiveGallonFacilityAd = originalFiveGallonFacilityAd;

    originalProductsMapAd = {};
    originalProductsPlanMapAd = {};

    final Map<String, pm.ProductModel> mergedMap = {};

    for (final p in customerData.products.values) {
      final prod = p as ProductsModel;

      final isSale = prod.plans.isEmpty || prod.plans == 'Sale';
      final saleQty = isSale ? prod.quantity : 0;
      final facilityQty = isSale ? 0 : prod.quantity;

      if (mergedMap.containsKey(prod.productId)) {
        final existing = mergedMap[prod.productId]!;
        existing.salesQty += saleQty;
        existing.facilityQty += facilityQty;

        // Accumulate original qty
        originalProductsMapAd[prod.productId] =
            (originalProductsMapAd[prod.productId] ?? 0) + prod.quantity;
      } else {
        originalProductsMapAd[prod.productId] = prod.quantity;
        originalProductsPlanMapAd[prod.productId] =
            isSale ? 'Sale' : prod.plans;

        mergedMap[prod.productId] = pm.ProductModel(
          prod.productId,
          prod.productImage,
          prod.productName,
          prod.price,
          prod.quantity,
          true,
          isSale ? 'Sale' : prod.plans,
          prod.productCategory,
          0.0,
          0.0,
          customerData.region,
          TextEditingController(),
          TextEditingController(),
          prod.price,
          prod.returnProductId,
          prod.approvalStatus ?? '',
          prod.focApprovalStatus ?? '',
          0.0,
          salesQty: saleQty,
          facilityQty: facilityQty,
        );
      }
    }

    currentProductsAd = mergedMap.values.toList();

    notifyListeners();
    await fetchCustomerCouponsAd(customerData.customerId);
    await fetchAvailableCouponsAd(customerData.regionId);
  }

  // Future<void> initializeAgreementAd(CustomerDetailsModel customerData) async {
  //   originalFiveGallonDepositAd = customerData.fiveGallonBottle.deposit.toInt();
  //   originalFiveGallonFacilityAd =
  //       (customerData.fiveGallonBottle.facility + (customerData.approvedFocBottles ?? 0)).toInt();
  //   customerBottlePriceAd = customerData.customerPrice;
  //
  //   currentFiveGallonDepositAd = originalFiveGallonDepositAd;
  //   currentFiveGallonFacilityAd = originalFiveGallonFacilityAd;
  //
  //   originalProductsMapAd = {};
  //   currentProductsAd = customerData.products.values.map((p) {
  //     final prod = p as ProductsModel;
  //     originalProductsMapAd[prod.productId] = prod.quantity;
  //     originalProductsPlanMapAd[prod.productId] = prod.plans.isEmpty ? 'Sale' : prod.plans;
  //
  //     // Derive initial salesQty/facilityQty from existing plan + quantity
  //     final isFacility = prod.plans == 'Facility';
  //     return pm.ProductModel(
  //       prod.productId,
  //       prod.productImage,
  //       prod.productName,
  //       prod.price,
  //       prod.quantity,
  //       true,
  //       prod.plans.isEmpty ? 'Sale' : prod.plans,
  //       prod.productCategory,
  //       0.0,
  //       0.0,
  //       customerData.region,
  //       TextEditingController(),
  //       TextEditingController(),
  //       prod.price,
  //       prod.returnProductId,
  //       0.0,
  //       salesQty: prod.salesQty,
  //       facilityQty: prod.facilityQty,
  //     );
  //   }).toList();
  //
  //   notifyListeners();
  //   await fetchCustomerCouponsAd(customerData.customerId);
  //   await fetchAvailableCouponsAd(customerData.regionId);
  // }

  void incrementAdFiveGallonDeposit() {
    currentFiveGallonDepositAd++;
    notifyListeners();
  }

  void decrementAdFiveGallonDeposit() {
    if (currentFiveGallonDepositAd > 0) {
      currentFiveGallonDepositAd--;
      notifyListeners();
    }
  }

  void incrementAdFiveGallonFacility() {
    currentFiveGallonFacilityAd++;
    notifyListeners();
  }

  void decrementAdFiveGallonFacility() {
    if (currentFiveGallonFacilityAd > 0) {
      currentFiveGallonFacilityAd--;
      notifyListeners();
    }
  }

  void incrementAdProductSaleQty(pm.ProductModel item) {
    item.salesQty++;
    notifyListeners();
  }

  void decrementAdProductSaleQty(pm.ProductModel item) {
    if (item.salesQty > 0) {
      item.salesQty--;
      notifyListeners();
    }
  }

  void incrementAdProductFacilityQty(pm.ProductModel item) {
    item.facilityQty++;
    notifyListeners();
  }

  void decrementAdProductFacilityQty(pm.ProductModel item) {
    if (item.facilityQty > 0) {
      item.facilityQty--;
      notifyListeners();
    }
  }

  void incrementAdProductQty(pm.ProductModel item) {
    item.salesCount++;
    notifyListeners();
  }

  void decrementAdProductQty(pm.ProductModel item) {
    if (item.salesCount > 0) {
      item.salesCount--;
      notifyListeners();
    }
  }

  void setProductPlanAd(pm.ProductModel item, String plan) {
    item.plans = plan;
    notifyListeners();
  }

  // void addExtraProductAd(ProductClass product, CustomerDetailsModel customerData) {
  //   // Check if product already exists in current list
  //   int index = currentProductsAd.indexWhere((element) => element.productId == product.productId);
  //   if (index != -1) {
  //     currentProductsAd[index].salesCount++;
  //   } else {
  //     final regionalPrice = product.getPriceForRegion(customerData.region);
  //     currentProductsAd.add(pm.ProductModel(
  //       product.productId,
  //       product.productImage,
  //       product.productName,
  //       regionalPrice?.price ?? 0.0,
  //       1,
  //       true,
  //       'Sale',
  //       product.productCategoryName,
  //       regionalPrice?.offerPrice ?? 0.0,
  //       regionalPrice?.offPrice ?? 0.0,
  //       customerData.region,
  //       TextEditingController(),
  //       TextEditingController(),
  //       regionalPrice?.price ?? 0.0,
  //       "",
  //       0.0,
  //     ));
  //   }
  //   notifyListeners();
  // }
  void addExtraProductAd(
      ProductClass product, CustomerDetailsModel customerData) {
    int index = currentProductsAd
        .indexWhere((element) => element.productId == product.productId);
    if (index != -1) {
      currentProductsAd[index].salesQty++;
    } else {
      final regionalPrice = product.getPriceForRegion(customerData.region);
      currentProductsAd.add(pm.ProductModel(
        product.productId,
        product.productImage,
        product.productName,
        regionalPrice?.price ?? 0.0,
        1,
        true,
        'Sale',
        product.productCategoryName,
        regionalPrice?.offerPrice ?? 0.0,
        regionalPrice?.offPrice ?? 0.0,
        customerData.region,
        TextEditingController(),
        TextEditingController(),
        regionalPrice?.price ?? 0.0,
        "",
        "",
        "",
        0.0,
        salesQty: 1,
        facilityQty: 0,
      ));
    }
    notifyListeners();
  }

  double get totalUnifiedPriceAd {
    double total = 0;
    // Extra Five Gallon Deposit
    if (currentFiveGallonDepositAd > originalFiveGallonDepositAd) {
      total += (currentFiveGallonDepositAd - originalFiveGallonDepositAd) *
          customerBottlePriceAd;
    }

    for (var item in currentProductsAd) {
      int initialQty = originalProductsMapAd[item.productId] ?? 0;
      if (item.salesCount > initialQty) {
        double price = (item.plans == 'Facility') ? 0.0 : item.price;
        total += (item.salesCount - initialQty) * price;
      }
    }
    return total;
  }

  bool updateAgreementLoader = false;

//   Future<void> submitUnifiedAgreementAd(BuildContext context, {
//     required CustomerDetailsModel customerData,
//     String? phoneOrderId,
//   }) async {
//     updateAgreementLoader = true;
//     notifyListeners();
//     try {
//       print(customerData.customerId);
//       print("customerData.customerId");
//       final userData = await getUserData();
//       String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
//
//       // 1. Identify Extra items
//       // Map<String, dynamic> extraProducts = {};
//       // int extraDeposit = (currentFiveGallonDepositAd > originalFiveGallonDepositAd) ? (currentFiveGallonDepositAd - originalFiveGallonDepositAd) : 0;
//       // int extraFacility = (currentFiveGallonFacilityAd > originalFiveGallonFacilityAd) ? (currentFiveGallonFacilityAd - originalFiveGallonFacilityAd) : 0;
//       // double extraAmount = 0;
//       //
//       // // Calculate extra amount for bottles (if applicable)
//       // extraAmount += extraDeposit * customerData.customerPrice;
//       //
//       // for (var item in currentProductsAd) {
//       //   int initialQty = originalProductsMapAd[item.productId] ?? 0;
//       //   if (item.salesCount > initialQty) {
//       //     int diff = item.salesCount - initialQty;
//       //     extraProducts[item.productId] = {
//       //       "NAME": item.productName,
//       //       "QUANTITY": diff,
//       //       "PLAN": item.plans,
//       //       "PRICE": item.price,
//       //       "IMAGE_URL": item.productImage,
//       //       "CATEGORY": item.productCategory,
//       //     };
//       //     double itemPrice = (item.plans == 'Facility') ? 0.0 : item.price;
//       //     extraAmount += diff * itemPrice;
//       //   }
//       // }
//       //
//       // // 2. Identify Cancel items
//       // Map<String, dynamic> cancelProducts = {};
//       // int cancelDeposit = (currentFiveGallonDepositAd < originalFiveGallonDepositAd) ? (originalFiveGallonDepositAd - currentFiveGallonDepositAd) : 0;
//       // int cancelFacility = (currentFiveGallonFacilityAd < originalFiveGallonFacilityAd) ? (originalFiveGallonFacilityAd - currentFiveGallonFacilityAd) : 0;
//       // int cancelBottlesTotal = cancelDeposit + cancelFacility;
//       // double cancelAmount = 0;
//       //
//       // for (var item in currentProductsAd) {
//       //   int initialQty = originalProductsMapAd[item.productId] ?? 0;
//       //   if (item.salesCount < initialQty) {
//       //     int diff = initialQty - item.salesCount;
//       //     cancelProducts[item.productId] = {
//       //       "NAME": item.productName,
//       //       "QUANTITY": diff,
//       //       "PLAN": item.plans,
//       //       "PRICE": item.price,
//       //       "IMAGE_URL": item.productImage,
//       //       "CATEGORY": item.productCategory,
//       //     };
//       //     cancelAmount += diff * item.price;
//       //   }
//       // }
// // 1. Identify Extra items
//       Map<String, dynamic> extraProducts = {};
//       int extraDeposit = (currentFiveGallonDepositAd > originalFiveGallonDepositAd)
//           ? (currentFiveGallonDepositAd - originalFiveGallonDepositAd)
//           : 0;
//       int extraFacility = (currentFiveGallonFacilityAd > originalFiveGallonFacilityAd)
//           ? (currentFiveGallonFacilityAd - originalFiveGallonFacilityAd)
//           : 0;
//       double extraAmount = 0;
//
//       extraAmount += extraDeposit * customerData.customerPrice;
//
//       for (var item in currentProductsAd) {
//         final origTotal = originalProductsMapAd[item.productId] ?? 0;
//         final origPlan = originalProductsPlanMapAd[item.productId] ?? 'Sale';
//
//         final origSaleQty = (origPlan == 'Facility') ? 0 : origTotal;
//         final origFacilityQty = (origPlan == 'Facility') ? origTotal : 0;
//
//         final extraSale = (item.salesQty > origSaleQty) ? item.salesQty - origSaleQty : 0;
//         final extraFac = (item.facilityQty > origFacilityQty) ? item.facilityQty - origFacilityQty : 0;
//
//         if (extraSale > 0 || extraFac > 0) {
//           extraProducts[item.productId] = {
//             "NAME": item.productName,
//             "SALE_QUANTITY": extraSale,
//             "FACILITY_QUANTITY": extraFac,
//             "PRICE": item.price,
//             "IMAGE_URL": item.productImage,
//             "CATEGORY": item.productCategory,
//           };
//           extraAmount += extraSale * item.price; // facility is free
//         }
//       }
//
// // 2. Identify Cancel items
//       Map<String, dynamic> cancelProducts = {};
//       int cancelDeposit = (currentFiveGallonDepositAd < originalFiveGallonDepositAd)
//           ? (originalFiveGallonDepositAd - currentFiveGallonDepositAd)
//           : 0;
//       int cancelFacility = (currentFiveGallonFacilityAd < originalFiveGallonFacilityAd)
//           ? (originalFiveGallonFacilityAd - currentFiveGallonFacilityAd)
//           : 0;
//       int cancelBottlesTotal = cancelDeposit + cancelFacility;
//       double cancelAmount = 0;
//
//       for (var item in currentProductsAd) {
//         final origTotal = originalProductsMapAd[item.productId] ?? 0;
//         final origPlan = originalProductsPlanMapAd[item.productId] ?? 'Sale';
//
//         final origSaleQty = (origPlan == 'Facility') ? 0 : origTotal;
//         final origFacilityQty = (origPlan == 'Facility') ? origTotal : 0;
//
//         final cancelSale = (item.salesQty < origSaleQty) ? origSaleQty - item.salesQty : 0;
//         final cancelFac = (item.facilityQty < origFacilityQty) ? origFacilityQty - item.facilityQty : 0;
//
//         if (cancelSale > 0 || cancelFac > 0) {
//           cancelProducts[item.productId] = {
//             "NAME": item.productName,
//             "SALE_QUANTITY": cancelSale,
//             "FACILITY_QUANTITY": cancelFac,
//             "PRICE": item.price,
//             "IMAGE_URL": item.productImage,
//             "CATEGORY": item.productCategory,
//           };
//           cancelAmount += cancelSale * item.price;
//         }
//       }
//       // 3. Submit Extra Agreement if any
//       if (extraDeposit > 0 || extraFacility > 0 || extraProducts.isNotEmpty) {
//         String docId = "${timestamp}_EXTRA";
//         Map<String, dynamic> extraMap = {
//           "AGREEMENT_ID": docId,
//           "CUSTOMER_ID": customerData.customerId,
//           "CUSTOMER_NAME": customerData.customerName,
//           "AGREEMENT_TYPE": "EXTRA",
//           "ADDED_BY_ID": userData["userId"] ?? "",
//           "ADDED_BY_NAME": userData["userName"] ?? "",
//           "STATUS": "COMPLETED",
//           "FIVE_GALLON_BOTTLE": {
//             "DEPOSIT": extraDeposit,
//             "FACILITY": extraFacility,
//             // "DEPOSIT_PRICE": customerData.customerPrice,
//           },
//           "PRODUCTS": extraProducts,
//           "TOTAL_AMOUNT": extraAmount,
//         };
//         await db.collection("SERVICE_AGREEMENTS").doc(docId).set(extraMap);
//       }
//
//       // 4. Submit Lost Agreement if any (used for decrements)
//       if (cancelBottlesTotal > 0 || cancelProducts.isNotEmpty) {
//         String docId = "${timestamp}_LOST";
//         Map<String, dynamic> lostMap = {
//           "AGREEMENT_ID": docId,
//           "CUSTOMER_ID": customerData.customerId,
//           "CUSTOMER_NAME": customerData.customerName,
//           "AGREEMENT_TYPE": "LOST",
//           "ADDED_BY_ID": userData["userId"] ?? "",
//           "ADDED_BY_NAME": userData["userName"] ?? "",
//           "STATUS": "COMPLETED",
//           "FIVE_GALLON_BOTTLE": {
//             "DEPOSIT": cancelDeposit,
//             "FACILITY": cancelFacility,
//           },
//           "PRODUCTS": cancelProducts,
//           "TOTAL_AMOUNT": cancelAmount,
//         };
//         await db.collection("SERVICE_AGREEMENTS").doc(docId).set(lostMap);
//       }
//
//       // 5. Identify Coupon changes
//       bool couponsChanged = false;
//       for (var entry in customerCouponsAd.entries) {
//         final original = originalCouponsMapAd[entry.key];
//         if (original != null &&
//             (original["STOCK"] != entry.value.currentStock ||
//              original["LEAF"] != entry.value.totalLeaf)) {
//           couponsChanged = true;
//           break;
//         }
//       }
//
//       // Fix productsChanged to use salesQty/facilityQty
//       bool productsChanged = false;
//       for (var item in currentProductsAd) {
//         final origTotal = originalProductsMapAd[item.productId] ?? 0;
//         final origPlan = originalProductsPlanMapAd[item.productId] ?? 'Sale';
//         final origSaleQty = (origPlan == 'Facility') ? 0 : origTotal;
//         final origFacilityQty = (origPlan == 'Facility') ? origTotal : 0;
//         if (item.salesQty != origSaleQty || item.facilityQty != origFacilityQty) {
//           productsChanged = true;
//           break;
//         }
//       }
//
//
//
//       if ((extraDeposit > 0 || extraFacility > 0) ||
//           (cancelBottlesTotal > 0) ||
//           productsChanged ||
//           couponsChanged ||
//           availableCouponsAd.any((c) => c.isSelected ?? false)) {
//
//         // 5. ALSO Update the CUSTOMERS document to keep it in sync
//         Map<String, dynamic> updatedProductsMap = {};
//         for (var p in currentProductsAd) {
//           if (p.salesQty > 0 || p.facilityQty > 0) {
//             updatedProductsMap[p.productId] = {
//               "PRODUCT_ID": p.productId,
//               "NAME": p.productName,
//               "PRICE": p.price,
//               "IMAGE_URL": p.productImage,
//               "CATEGORY": p.productCategory,
//               "facility": {
//                 "QUANTITY": p.facilityQty,
//                 "PRICE": 0.0,
//               },
//               "sale": {
//                 "QUANTITY": p.salesQty,
//                 "PRICE": p.price,
//               },
//             };
//           }
//         }
//
//         // 6. Update coupons if any changes were made
//         // if (customerCouponsAd.isNotEmpty) {
//         //   for (var entry in customerCouponsAd.entries) {
//         //     await db
//         //         .collection("CUSTOMERS")
//         //         .doc(customerData.customerId)
//         //         .collection("COUPONS")
//         //         .doc(entry.key)
//         //         .update({
//         //       "CURRENT_STOCK": entry.value.currentStock,
//         //       "TOTAL_LEAF": entry.value.totalLeaf,
//         //     });
//         //   }
//         // }
//         if (customerCouponsAd.isNotEmpty) {
//           for (var entry in customerCouponsAd.entries) {
//             try {
//               // print("STEP 6 — couponId=${entry.key}, inOriginal=${originalCouponsMapAd.containsKey(entry.key)}, stock=${entry.value.currentStock}, leaf=${entry.value.totalLeaf}");
//
//               final docRef = db
//                   .collection("CUSTOMERS")
//                   .doc(customerData.customerId)
//                   .collection("COUPONS")
//                   .doc(entry.key);
//
//               if (originalCouponsMapAd.containsKey(entry.key)) {
//                 // Existed before — update only
//                 await docRef.update({
//                   "CURRENT_STOCK": entry.value.currentStock,
//                   "TOTAL_LEAF": entry.value.totalLeaf,
//                 });
//                 // print("STEP 6 — updated existing coupon ${entry.key} ");
//               } else {
//                 // New coupon — set full doc
//                 await docRef.set({
//                   'BOTTLE_COUNT': entry.value.leafCount,
//                   'COUPON_ID': entry.value.couponId,
//                   'IMAGE_URL': entry.value.imageUrl,
//                   'COUPON_PRICE': entry.value.price,
//                   'OFFER_PRICE': entry.value.offerPrice,
//                   'LEAF_COUNT': entry.value.leafCount,
//                   'TOTAL_LEAF': entry.value.totalLeaf,
//                   'CURRENT_STOCK': entry.value.currentStock,
//                   'NAME': entry.value.name,
//                   'REGION': entry.value.region,
//                   'SYMBOL': entry.value.symbol,
//                   'USED_LEAF_COUNT': 0,
//                 });
//                 // print("STEP 6 — set new coupon ${entry.key} ");
//               }
//             } catch (e) {
//               print("=== STEP 6 FAILED for coupon ${entry.key} : $e ===");
//               rethrow;
//             }
//           }
//         }
//         // 7. Purchase new coupons
//         final selectedNewCoupons = availableCouponsAd.where((c) => c.isSelected ?? false).toList();
//         if (selectedNewCoupons.isNotEmpty) {
//           for (var coupon in selectedNewCoupons) {
//             Map<String, dynamic> couponDataToStore = {
//               'BOTTLE_COUNT': coupon.leafCount, // Assuming 1 leaf = 1 bottle for these books
//               'COUPON_ID': coupon.couponId,
//               'IMAGE_URL': coupon.imageUrl,
//               'COUPON_PRICE': coupon.price,
//               'OFFER_PRICE': coupon.offerPrice,
//               'LEAF_COUNT': coupon.leafCount,
//               'TOTAL_LEAF': coupon.leafCount,
//               'CURRENT_STOCK': coupon.leafCount,
//               'NAME': coupon.name,
//               'REGION': coupon.region,
//               'SYMBOL': coupon.symbol,
//               'USED_LEAF_COUNT': 0,
//             };
//           print(customerData.customerId);
//           print('sdjbghdbghjdsbghj');
//             // Check if customer already has this coupon to add to it
//             // otherwise set new
//             // final docRef = db
//             //     .collection("CUSTOMERS")
//             //     .doc(customerData.customerId)
//             //     .collection("COUPONS")
//             //     .doc(coupon.couponId);
//             //
//             // final doc = await docRef.get();
//             // if (doc.exists) {
//             //   final existingData = doc.data()!;
//             //   int existingTotal = (existingData['TOTAL_LEAF'] ?? 0).toInt();
//             //   int existingStock = (existingData['CURRENT_STOCK'] ?? 0).toInt();
//             //
//             //   await docRef.set({
//             //     'TOTAL_LEAF': existingTotal + coupon.leafCount,
//             //     'CURRENT_STOCK': existingStock + coupon.leafCount,
//             //   },SetOptions(merge: true));
//             // } else {
//             //   await docRef.set(couponDataToStore);
//             // }
//
//             // Record Purchase
//             String purchaseId = "${timestamp}_${coupon.couponId}";
//             Map<String, dynamic> purchaseMap = {
//               "PURCHASE_ID": purchaseId,
//               "CUSTOMER_ID": customerData.customerId,
//               "CUSTOMER_NAME": customerData.customerName,
//               "COUPON_ID": coupon.couponId,
//               "COUPON_NAME": coupon.name,
//               "COUPON_PRICE": coupon.price,
//               "QUANTITY": 1,
//               "TOTAL_AMOUNT": coupon.price,
//               "ADDED_BY_ID": userData["userId"] ?? "",
//               "ADDED_BY_NAME": userData["userName"] ?? "",
//               "ADDED_TIME": FieldValue.serverTimestamp(),
//               "STATUS": "COMPLETED",
//             };
//             await db.collection("COUPON_PURCHASE_DETAILS").doc(purchaseId).set(purchaseMap);
//           }
//         }
//
//         // 7. Recalculate 'inHandProducts' structure which Customer Care widgets rely on
//         // First wait for the new agreement(s) to be fully available (minor delay for safety)
//         await Future.delayed(const Duration(milliseconds: 500));
//         await fetchInHandProducts(customerData.customerId);
//
//         await db.collection("CUSTOMERS").doc(customerData.customerId).update({
//           "FIVE_GALLON_BOTTLE": {
//             "DEPOSIT": currentFiveGallonDepositAd,
//             "FACILITY": currentFiveGallonFacilityAd,
//             "TOTAL_PRICE": (currentFiveGallonDepositAd + currentFiveGallonFacilityAd) * customerBottlePriceAd,
//             "TOTAL_COUNT": (currentFiveGallonDepositAd + currentFiveGallonFacilityAd).toDouble(),
//             "DEPOSIT_PRICE": customerBottlePriceAd,
//           },
//           "PRODUCTS": updatedProductsMap,
//           "inHandProducts": inHandProductData, // Use the recalculated results
//           "UPDATED_AT": FieldValue.serverTimestamp(),
//         });
//
//         // 8. Log the update to UPDATE_AGREEMENTS
//         String updateDocId = "${timestamp}_UPDATE";
//         Map<String, dynamic> updateHistoryMap = {
//           "ENQUIRY_ID": updateDocId,
//           "CUSTOMER_CATEGORY": customerData.classification,
//           "BUILDING_NAME": customerData.buildingName,
//           "BUILDING_ID": customerData.buildingId,
//           "CUSTOMER_NAME": customerData.customerName,
//           "CUSTOMER_PHONE": customerData.customerPhone,
//           "CUSTOMER_ID": customerData.customerId,
//           "ROUTE_NUMBER": customerData.route,
//           "BUILDING_NUMBER": customerData.buildingNumber,
//           "DND_STATUS": customerData.dndStatus,
//           "RECENTLY_ADDED": "NO",
//           "VACATION_STATUS": customerData.vacationRemarks.isNotEmpty ? "YES" : "NO",
//           "ENQUIRY_STATUS": "COMPLETED",
//           "FOLLOWUP_STATUS": "COMPLETED",
//           "ROOM_NUMBER": customerData.roomNumber,
//           "FLOOR": customerData.floor,
//           "REQUIRED_BOTTLES": currentFiveGallonDepositAd,
//           "DSR_BOTTLES": currentFiveGallonFacilityAd,
//           "CUSTOMER_PRICE": customerData.customerPrice,
//           "VAT_AMOUNT": customerData.totalVatAmount,
//           "ENQUIRY_DATE": FieldValue.serverTimestamp(),
//           "FOLLOW_UP_DATE": FieldValue.serverTimestamp(),
//           "ADDED_DATE": FieldValue.serverTimestamp(),
//           "WHATSAPP_NUMBER": customerData.whatsappNumber,
//           "DELIVERY_DAY": customerData.serviceDay,
//           "EMAIL_ID": customerData.email,
//           "LOCATION": customerData.location,
//           "STREET_NAME": customerData.streetName,
//           "MAIN_ROAD": customerData.mainRoad,
//           "ADDED_BY_NAME": userData["userName"] ?? "",
//           "ADDED_BY_ID": userData["userId"] ?? "",
//           "LATITUDE": customerData.latitude,
//           "LONGITUDE": customerData.longitude,
//           "ADDED_ADMIN_TYPE": userData["job_role"] ?? "Admin",
//           "REGION": customerData.region,
//           "LAND_MARK": customerData.landMark,
//           "REMARKS": customerData.remarks,
//           "SECTION": customerData.section ?? "",
//           "CUSTOMER_STATUS": customerData.customerStatus,
//           "CUSTOMER_TAX_CATEGORY": customerData.customerTaxCategory ?? "",
//           "PRODUCTS": updatedProductsMap,
//           "COUPON_DATA": customerData.coupons,
//           "UPDATED_AT": FieldValue.serverTimestamp(),
//         };
//         await db.collection("UPDATE_AGREEMENTS").doc(updateDocId).set(updateHistoryMap);
//
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//                   backgroundColor: Colors.green,
//               content: Text('Agreement updated successfully')),
//         );
//         Navigator.pop(context);
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//               backgroundColor: Colors.red,
//               content: Text('No changes detected')),
//         );
//       }
//
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to update agreement: $e')),
//       );
//     }
//     updateAgreementLoader = false;
//     notifyListeners();
//   }
  Future<void> submitUnifiedAgreementAd(
    BuildContext context, {
    required CustomerDetailsModel customerData,
    String? phoneOrderId,
  }) async {
    updateAgreementLoader = true;
    notifyListeners();
    try {
      print(customerData.customerId);
      print("customerData.customerId");
      final userData = await getUserData();
      String timestamp = DateTime.now().millisecondsSinceEpoch.toString();

      // 1. Identify Extra items
      Map<String, dynamic> extraProducts = {};
      int extraDeposit =
          (currentFiveGallonDepositAd > originalFiveGallonDepositAd)
              ? (currentFiveGallonDepositAd - originalFiveGallonDepositAd)
              : 0;
      int extraFacility =
          (currentFiveGallonFacilityAd > originalFiveGallonFacilityAd)
              ? (currentFiveGallonFacilityAd - originalFiveGallonFacilityAd)
              : 0;
      double extraAmount = 0;

      // Calculate extra amount for bottles (if applicable)
      extraAmount += extraDeposit * customerData.customerPrice;

      // for (var item in currentProductsAd) {
      //   int initialQty = originalProductsMapAd[item.productId] ?? 0;
      //   if (item.salesCount > initialQty) {
      //     int diff = item.salesCount - initialQty;
      //     extraProducts[item.productId] = {
      //       "NAMEE": item.productName,
      //       "QUANTITY": diff,
      //       "PLAN": item.plans,
      //       "PRICE": item.price,
      //       "IMAGE_URL": item.productImage,
      //       "CATEGORY": item.productCategory,
      //     };
      //     double itemPrice = (item.plans == 'Facility') ? 0.0 : item.price;
      //     extraAmount += diff * itemPrice;
      //   }
      // }
      for (var item in currentProductsAd) {
        // int initialQty = originalProductsMapAd[item.productId] ?? 0;
        if ((item.facilityQty) != 0) {
          extraProducts["${item.productId}_0"] = {
            "NAME": item.productName,
            "QUANTITY": item.facilityQty,
            "PLAN": "Facility",
            "PRICE": item.price,
            "IMAGE_URL": item.productImage,
            "CATEGORY": item.productCategory,
          };
        }
        if ((item.salesQty) != 0) {
          extraProducts["${item.productId}_1"] = {
            "NAME": item.productName,
            "QUANTITY": item.salesQty,
            "PLAN": "Sale",
            "PRICE": item.price,
            "IMAGE_URL": item.productImage,
            "CATEGORY": item.productCategory,
          };
        }
      }

      // 2. Identify Cancel items
      Map<String, dynamic> cancelProducts = {};
      int cancelDeposit =
          (currentFiveGallonDepositAd < originalFiveGallonDepositAd)
              ? (originalFiveGallonDepositAd - currentFiveGallonDepositAd)
              : 0;
      int cancelFacility =
          (currentFiveGallonFacilityAd < originalFiveGallonFacilityAd)
              ? (originalFiveGallonFacilityAd - currentFiveGallonFacilityAd)
              : 0;
      int cancelBottlesTotal = cancelDeposit + cancelFacility;
      double cancelAmount = 0;

      for (var item in currentProductsAd) {
        int initialQty = originalProductsMapAd[item.productId] ?? 0;
        if (item.salesCount < initialQty) {
          int diff = initialQty - item.salesCount;
          cancelProducts[item.productId] = {
            "NAME": item.productName,
            "QUANTITY": diff,
            "PLAN": item.plans,
            "PRICE": item.price,
            "IMAGE_URL": item.productImage,
            "CATEGORY": item.productCategory,
          };
          cancelAmount += diff * item.price;
        }
      }
      final SharedPreferences pref = await SharedPreferences.getInstance();
      String? adminPhone = pref.getString(
        "adminPhone",
      );
      String? adminName = pref.getString(
        'adminName',
      );
      String? adminId = pref.getString(
        'adminId',
      );
      // 3. Submit Extra Agreement if any
      if (extraDeposit > 0 || extraFacility > 0 || extraProducts.isNotEmpty) {
        String docId = timestamp;
        Map<String, dynamic> extraMap = {
          "AGREEMENT_ID": docId,
          "CUSTOMER_ID": customerData.customerId,
          "CUSTOMER_NAME": customerData.customerName,
          "CUSTOMER_PHONE": customerData.customerPhone,
          "AGREEMENT_TYPE": "EXTRA",
          "ADDED_BY_ID": adminId ?? "",
          "ADDED_BY_NAME": adminName ?? "",
          "STATUS": "COMPLETED",
          "FIVE_GALLON_BOTTLE": {
            "DEPOSIT": extraDeposit,
            "FACILITY": extraFacility,
            // "DEPOSIT_PRICE": customerData.customerPrice,
          },
          "PRODUCTS": extraProducts,
          "TOTAL_AMOUNT": extraAmount,
        };
        await db.collection("SERVICE_AGREEMENTS").doc(docId).set(extraMap);
      }

      // 4. Submit Lost Agreement if any (used for decrements)
      if (cancelBottlesTotal > 0 || cancelProducts.isNotEmpty) {
        String docId = "${timestamp}_LOST";
        Map<String, dynamic> lostMap = {
          "AGREEMENT_ID": docId,
          "CUSTOMER_ID": customerData.customerId,
          "CUSTOMER_NAME": customerData.customerName,
          "AGREEMENT_TYPE": "LOST",
          "ADDED_BY_ID": adminId ?? "",
          "ADDED_BY_NAME": adminName ?? "",
          "STATUS": "COMPLETED",
          "FIVE_GALLON_BOTTLE": {
            "DEPOSIT": cancelDeposit,
            "FACILITY": cancelFacility,
          },
          "PRODUCTS": cancelProducts,
          "TOTAL_AMOUNT": cancelAmount,
        };
        await db.collection("SERVICE_AGREEMENTS").doc(docId).set(lostMap);
      }

      // 5. Identify Coupon changes
      bool couponsChanged = false;
      for (var entry in customerCouponsAd.entries) {
        final original = originalCouponsMapAd[entry.key];
        if (original != null &&
            (original["STOCK"] != entry.value.currentStock ||
                original["LEAF"] != entry.value.totalLeaf)) {
          couponsChanged = true;
          break;
        }
      }

      bool productsChanged = false;
      for (var item in currentProductsAd) {
        int initialQty = originalProductsMapAd[item.productId] ?? 0;
        String initialPlan =
            originalProductsPlanMapAd[item.productId] ?? 'Sale';
        if (item.salesCount != initialQty || item.plans != initialPlan) {
          productsChanged = true;
          break;
        }
      }

      if ((extraDeposit > 0 || extraFacility > 0) ||
          (cancelBottlesTotal > 0) ||
          productsChanged ||
          couponsChanged ||
          availableCouponsAd.any((c) => c.isSelected ?? false)) {
        // 5. ALSO Update the CUSTOMERS document to keep it in sync
        // Map<String, dynamic> updatedProductsMap = {};
        // for (var p in currentProductsAd) {
        //   updatedProductsMap[p.productId] = {
        //     "PRODUCT_ID": p.productId,
        //     "NAME": p.productName,
        //     "PRICE": p.price,
        //     "QUANTITY": p.salesQty+ p.facilityQty,
        //     "PLAN": p.plans,
        //     "CATEGORY": p.productCategory,
        //     "IMAGE_URL": p.productImage,
        //   };
        // }

        Map<String, dynamic> updatedProductsMap = {};
        for (var p in currentProductsAd) {
          if ((p.facilityQty) != 0) {
            updatedProductsMap['${p.productId}_0'] = {
              "LAST_MODIFIED": FieldValue.serverTimestamp(),
              "PRODUCT_ID": p.productId,
              "NAME": p.productName,
              "PRICE": p.price,
              "PRODUCT_VAT_AMOUNT_TOTAL": p.vatAmount,
              "QUANTITY": p.facilityQty,
              "PLAN": "Facility",
              "CATEGORY": p.productCategory,
              "IMAGE_URL": p.productImage,
              "ROUTE_NUMBER": customerData.route,
              "REGION": customerData.region,
              "REGION_ID": customerData.regionId,
              "CUSTOMER_ID": customerData.customerId,
            };
          }

          if ((p.salesQty) != 0) {
            updatedProductsMap['${p.productId}_1'] = {
              "LAST_MODIFIED": FieldValue.serverTimestamp(),
              "PRODUCT_ID": p.productId,
              "NAME": p.productName,
              "PRICE": p.price,
              "PRODUCT_VAT_AMOUNT_TOTAL": p.vatAmount,
              "QUANTITY": p.salesQty,
              "PLAN": "Sale",
              "CATEGORY": p.productCategory,
              "IMAGE_URL": p.productImage,
              "ROUTE_NUMBER": customerData.route,
              "REGION": customerData.region,
              "REGION_ID": customerData.regionId,
              "CUSTOMER_ID": customerData.customerId,
            };
          }
        }

        // Map<String, dynamic> inHandProductsProducts = {};
        // for (var p in currentProductsAd) {
        //   final uniqueKey = p.productName;
        //   inHandProductsProducts[uniqueKey] = {
        //     'name': p.productName,
        //     'image': p.productImage,
        //     'price': p.price,
        //     'facility': {
        //       'issued': p.facilityQty.toDouble(),
        //       'return': 0.0,
        //       'net': p.facilityQty.toDouble(),
        //     },
        //     'sale': {
        //       'issued': p.salesQty.toDouble(),
        //       'return': 0.0,
        //       'net': p.salesQty.toDouble(),
        //       'total': p.salesQty * p.price,
        //     },
        //     'total': p.salesQty * p.price,
        //     'totalCount': (p.salesQty + p.facilityQty).toDouble(),
        //   };
        // }

        // 6. Update coupons if any changes were made
        // if (customerCouponsAd.isNotEmpty) {
        //   for (var entry in customerCouponsAd.entries) {
        //     await db
        //         .collection("CUSTOMERS")
        //         .doc(customerData.customerId)
        //         .collection("COUPONS")
        //         .doc(entry.key)
        //         .update({
        //       "CURRENT_STOCK": entry.value.currentStock,
        //       "TOTAL_LEAF": entry.value.totalLeaf,
        //     });
        //   }
        // }
        if (customerCouponsAd.isNotEmpty) {
          for (var entry in customerCouponsAd.entries) {
            try {
              // print("STEP 6 — couponId=${entry.key}, inOriginal=${originalCouponsMapAd.containsKey(entry.key)}, stock=${entry.value.currentStock}, leaf=${entry.value.totalLeaf}");

              final docRef = db
                  .collection("CUSTOMERS")
                  .doc(customerData.customerId)
                  .collection("COUPONS")
                  .doc(entry.key);

              if (originalCouponsMapAd.containsKey(entry.key)) {
                // Existed before — update only
                await docRef.update({
                  "CURRENT_STOCK": entry.value.currentStock,
                  "TOTAL_LEAF": entry.value.totalLeaf,
                });
                // print("STEP 6 — updated existing coupon ${entry.key} ");
              } else {
                // New coupon — set full doc
                await docRef.set({
                  'BOTTLE_COUNT': entry.value.leafCount,
                  'COUPON_ID': entry.value.couponId,
                  'IMAGE_URL': entry.value.imageUrl,
                  'COUPON_PRICE': entry.value.price,
                  'OFFER_PRICE': entry.value.offerPrice,
                  'LEAF_COUNT': entry.value.leafCount,
                  'TOTAL_LEAF': entry.value.totalLeaf,
                  'CURRENT_STOCK': entry.value.currentStock,
                  'NAME': entry.value.name,
                  'REGION': entry.value.region,
                  'SYMBOL': entry.value.symbol,
                  'USED_LEAF_COUNT': 0,
                });
                // print("STEP 6 — set new coupon ${entry.key} ");
              }
            } catch (e) {
              print("=== STEP 6 FAILED for coupon ${entry.key} : $e ===");
              rethrow;
            }
          }
        }
        // 7. Purchase new coupons
        final selectedNewCoupons =
            availableCouponsAd.where((c) => c.isSelected ?? false).toList();
        if (selectedNewCoupons.isNotEmpty) {
          for (var coupon in selectedNewCoupons) {
            Map<String, dynamic> couponDataToStore = {
              'BOTTLE_COUNT': coupon
                  .leafCount, // Assuming 1 leaf = 1 bottle for these books
              'COUPON_ID': coupon.couponId,
              'IMAGE_URL': coupon.imageUrl,
              'COUPON_PRICE': coupon.price,
              'OFFER_PRICE': coupon.offerPrice,
              'LEAF_COUNT': coupon.leafCount,
              'TOTAL_LEAF': coupon.leafCount,
              'CURRENT_STOCK': coupon.leafCount,
              'NAME': coupon.name,
              'REGION': coupon.region,
              'SYMBOL': coupon.symbol,
              'USED_LEAF_COUNT': 0,
            };
            print(customerData.customerId);
            print('sdjbghdbghjdsbghj');
            // Check if customer already has this coupon to add to it
            // otherwise set new
            // final docRef = db
            //     .collection("CUSTOMERS")
            //     .doc(customerData.customerId)
            //     .collection("COUPONS")
            //     .doc(coupon.couponId);
            //
            // final doc = await docRef.get();
            // if (doc.exists) {
            //   final existingData = doc.data()!;
            //   int existingTotal = (existingData['TOTAL_LEAF'] ?? 0).toInt();
            //   int existingStock = (existingData['CURRENT_STOCK'] ?? 0).toInt();
            //
            //   await docRef.set({
            //     'TOTAL_LEAF': existingTotal + coupon.leafCount,
            //     'CURRENT_STOCK': existingStock + coupon.leafCount,
            //   },SetOptions(merge: true));
            // } else {
            //   await docRef.set(couponDataToStore);
            // }

            // Record Purchase
            String purchaseId = "${timestamp}_${coupon.couponId}";
            Map<String, dynamic> purchaseMap = {
              "PURCHASE_ID": purchaseId,
              "CUSTOMER_ID": customerData.customerId,
              "CUSTOMER_NAME": customerData.customerName,
              "COUPON_ID": coupon.couponId,
              "COUPON_NAME": coupon.name,
              "COUPON_PRICE": coupon.price,
              "QUANTITY": 1,
              "TOTAL_AMOUNT": coupon.price,
              "ADDED_BY_ID": userData["userId"] ?? "",
              "ADDED_BY_NAME": userData["userName"] ?? "",
              "ADDED_TIME": FieldValue.serverTimestamp(),
              "STATUS": "COMPLETED",
            };
            await db
                .collection("COUPON_PURCHASE_DETAILS")
                .doc(purchaseId)
                .set(purchaseMap);
          }
        }

        // 7. Recalculate 'inHandProducts' structure which Customer Care widgets rely on
        // First wait for the new agreement(s) to be fully available (minor delay for safety)
        await Future.delayed(const Duration(milliseconds: 500));
        await fetchInHandProducts(customerData.customerId);

        await db.collection("CUSTOMERS").doc(customerData.customerId).update({
          "DSR_BOTTLES":
              currentFiveGallonDepositAd + currentFiveGallonFacilityAd,
          "FIVE_GALLON_BOTTLE": {
            "DEPOSIT": currentFiveGallonDepositAd,
            "FACILITY": currentFiveGallonFacilityAd,
            "TOTAL_PRICE":
                (currentFiveGallonDepositAd + currentFiveGallonFacilityAd) *
                    customerBottlePriceAd,
            "TOTAL_COUNT":
                (currentFiveGallonDepositAd + currentFiveGallonFacilityAd)
                    .toDouble(),
            "DEPOSIT_PRICE": customerBottlePriceAd,
          },
          "PRODUCTS": updatedProductsMap,
          "inHandProducts": {
            ...inHandProductData,
            // "products": inHandProductsProducts,
          },
          "UPDATED_AT": FieldValue.serverTimestamp(),
        });

        // 8. Log the update to UPDATE_AGREEMENTS
        String updateDocId = "${timestamp}_UPDATE";
        Map<String, dynamic> updateHistoryMap = {
          "ENQUIRY_ID": updateDocId,
          "CUSTOMER_CATEGORY": customerData.classification,
          "BUILDING_NAME": customerData.buildingName,
          "BUILDING_ID": customerData.buildingId,
          "CUSTOMER_NAME": customerData.customerName,
          "CUSTOMER_PHONE": customerData.customerPhone,
          "CUSTOMER_ID": customerData.customerId,
          "ROUTE_NUMBER": customerData.route,
          "BUILDING_NUMBER": customerData.buildingNumber,
          "DND_STATUS": customerData.dndStatus,
          "RECENTLY_ADDED": "NO",
          "VACATION_STATUS":
              customerData.vacationRemarks.isNotEmpty ? "YES" : "NO",
          "ENQUIRY_STATUS": "COMPLETED",
          "FOLLOWUP_STATUS": "COMPLETED",
          "ROOM_NUMBER": customerData.roomNumber,
          "FLOOR": customerData.floor,
          "REQUIRED_BOTTLES": currentFiveGallonDepositAd,
          "DSR_BOTTLES": currentFiveGallonFacilityAd,
          "CUSTOMER_PRICE": customerData.customerPrice,
          "VAT_AMOUNT": customerData.totalVatAmount,
          "ENQUIRY_DATE": FieldValue.serverTimestamp(),
          "FOLLOW_UP_DATE": FieldValue.serverTimestamp(),
          "ADDED_DATE": FieldValue.serverTimestamp(),
          "WHATSAPP_NUMBER": customerData.whatsappNumber,
          "DELIVERY_DAY": customerData.serviceDay,
          "EMAIL_ID": customerData.email,
          "LOCATION": customerData.location,
          "STREET_NAME": customerData.streetName,
          "MAIN_ROAD": customerData.mainRoad,
          "ADDED_BY_NAME": userData["userName"] ?? "",
          "ADDED_BY_ID": userData["userId"] ?? "",
          "LATITUDE": customerData.latitude,
          "LONGITUDE": customerData.longitude,
          "ADDED_ADMIN_TYPE": userData["job_role"] ?? "Admin",
          "REGION": customerData.region,
          "LAND_MARK": customerData.landMark,
          "REMARKS": customerData.remarks,
          "SECTION": customerData.section ?? "",
          "CUSTOMER_STATUS": customerData.customerStatus,
          "CUSTOMER_TAX_CATEGORY": customerData.customerTaxCategory ?? "",
          "PRODUCTS": updatedProductsMap,
          "COUPON_DATA": customerData.coupons,
          "UPDATED_AT": FieldValue.serverTimestamp(),
        };
        await db
            .collection("UPDATE_AGREEMENTS")
            .doc(updateDocId)
            .set(updateHistoryMap);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              backgroundColor: Colors.green,
              content: Text('Agreement updated successfully')),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              backgroundColor: Colors.red,
              content: Text('No changes detected')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to update agreement: $e')),
      );
    }
    updateAgreementLoader = false;
    notifyListeners();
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

  ///increment / decrement count

  DateTime? _selectedProductWiseFromDate;
  DateTime? _selectedCProductWiseToDate;

  DateTime? get selectedProductWiseFromDate => _selectedProductWiseFromDate;

  DateTime? get selectedProductWiseToDate => _selectedCProductWiseToDate;

  Future<void> selectProductWiseFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedProductWiseFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedProductWiseFromDate) {
      _selectedProductWiseFromDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectProductWiseToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedCProductWiseToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null && picked != _selectedCProductWiseToDate) {
      _selectedCProductWiseToDate = picked;
      notifyListeners();
    }
  }

  /// for add region-------------------------------------------------------------------

  TextEditingController regionNameController = TextEditingController();

  // void addRegionsForAdmin(BuildContext context, String from, String oldId) {
  //   String id = oldId;
  //   HashMap<String, Object> addRegion = HashMap();
  //   String stockId = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //   String regionName = regionNameController.text.trim();
  //   print("Region Name from controller: $regionName");
  //
  //   if (from == "NEW") {
  //     id = DateTime.now().microsecondsSinceEpoch.toString();
  //     addRegion["REGION_ID"] = id;
  //     addRegion["ADDED_DATE"] = DateTime.now();
  //   }
  //
  //   addRegion["REGION_NAME"] = regionName;
  //   addRegion["ADDED_BY"] = "";
  //
  //   // ✅ Set region data
  //   db
  //       .collection("REGIONS")
  //       .doc(id)
  //       .set(addRegion, SetOptions(merge: true))
  //       .then((value) async {
  //     // ✅ Show immediate success SnackBar
  //     if (from == "NEW") {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text("Successfully Added New Region"),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text("Region Edited Successfully"),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //       getRegionsForAdmin();
  //       // ✅ Add edit log
  //       HashMap<String, Object> logmap = HashMap();
  //       logmap["EDITED_BY"] = "";
  //       logmap["EDITED_TIME"] = DateTime.now();
  //
  //       db
  //           .collection("REGIONS")
  //           .doc(oldId)
  //           .collection("LOGS")
  //           .doc(id)
  //           .set(logmap, SetOptions(merge: true));
  //     }
  //
  //     // 🕓 Background Firebase logic (can take time, won't block UI)
  //     try {
  //       String filledBottleId = "";
  //       String emptyBottleId = "";
  //
  //       final QuerySnapshot<Map<String, dynamic>> productsSnapshot =
  //       await db.collection("PRODUCTS").get();
  //
  //       for (var doc in productsSnapshot.docs) {
  //         final productMap = doc.data();
  //         if (productMap["PRODUCT_NAME"] == "Filled Five Gallon Bottle") {
  //           filledBottleId = productMap["PRODUCT_ID"];
  //         }
  //         if (productMap["PRODUCT_NAME"] == "Empty Five Gallon Bottle") {
  //           emptyBottleId = productMap["PRODUCT_ID"];
  //         }
  //       }
  //
  //       Map<String, dynamic> stockData = {
  //         "TYPE": "WAREHOUSE",
  //         "REGION_NAME": regionName,
  //         "REGION_ID": id,
  //         "TYPE_NAME": "WAREHOUSE",
  //         "TYPE_ID": id,
  //         "FILLED_FIVE_GALLON_BOTTLE_STOCK": 0,
  //         "EMPTY_FIVE_GALLON_BOTTLE_STOCK": 0,
  //         "FILLED_FIVE_GALLON_BOTTLE_ID": filledBottleId,
  //         "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyBottleId,
  //         "TOTAL_FILLED_STOCK": 0,
  //       };
  //
  //       print("Stock data being saved: $stockData");
  //
  //       await db.collection("STOCKS").doc(stockId).set(
  //         stockData,
  //         SetOptions(merge: true),
  //       );
  //       print("Region stock updated with ID: $stockId");
  //
  //       final QuerySnapshot<Map<String, dynamic>> snapshot =
  //       await db.collection("PRODUCTS").get();
  //
  //       if (snapshot.docs.isNotEmpty) {
  //         for (var element in snapshot.docs) {
  //           final productMap = element.data();
  //           await db
  //               .collection("STOCKS")
  //               .doc(stockId)
  //               .collection("PRODUCTS")
  //               .doc(element.id)
  //               .set({
  //             "PRODUCT_ID": productMap["PRODUCT_ID"],
  //             "LAST_UPDATE": DateTime.now(),
  //             "NAME": productMap["PRODUCT_NAME"],
  //             "PRODUCT_CATEGORY_ID": productMap["PRODUCT_CATEGORY_ID"],
  //             "PRODUCT_CATEGORY_NAME": productMap["PRODUCT_CATEGORY_NAME"],
  //             "STOCK": 0,
  //             "MINIMUM_STOCK": 0,
  //             "TOTAL_STOCK": 0,
  //           }, SetOptions(merge: true));
  //         }
  //       }
  //     } catch (e) {
  //       print("Error while updating stocks: $e");
  //     }
  //
  //    // Refresh region list
  //     notifyListeners();
  //   });
  // }
  bool isAddingRegion = false;

  Future<void> addRegionsForAdmin(
      BuildContext context, String from, String oldId) async {
    try {
      isAddingRegion = true;

      String id = oldId;
      HashMap<String, Object> addRegion = HashMap();
      String regionName = regionNameController.text.trim();

      if (from == "NEW") {
        id = DateTime.now().microsecondsSinceEpoch.toString();
        addRegion["REGION_ID"] = id;
        addRegion["ADDED_DATE"] = DateTime.now();
      }
      addRegion["REGION_NAME"] = regionName;
      addRegion["ADDED_BY"] = "";

      await db
          .collection("REGIONS")
          .doc(id)
          .set(addRegion, SetOptions(merge: true));
      Future.delayed(Duration(milliseconds: 2), () {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(from == "NEW"
                ? "Successfully Added New Region"
                : "Region Edited Successfully"),
            backgroundColor: Colors.green,
          ),
        );
      });
      if (from != "NEW") {
        getRegionsForAdmin();
        HashMap<String, Object> logmap = HashMap();
        logmap["EDITED_BY"] = "";
        logmap["EDITED_TIME"] = DateTime.now();
        String logsId = DateTime.now().millisecondsSinceEpoch.toString();
        await db
            .collection("REGIONS")
            .doc(oldId)
            .collection("LOGS")
            .doc(logsId)
            .set(logmap, SetOptions(merge: true));
      }

      // --- STOCK UPDATE ---
      try {
        String filledBottleId = "";
        String emptyBottleId = "";
        String stockDocId = "";

        // Find product IDs

        final QuerySnapshot<Map<String, dynamic>> productsSnapshot =
            await db.collection("PRODUCTS").get();
        print("📦 TOTAL PRODUCTS: ${productsSnapshot.docs.length}");
        for (var doc in productsSnapshot.docs) {
          final productMap = doc.data();
          final name = productMap["PRODUCT_NAME"];
          final category = productMap["PRODUCT_CATEGORY_NAME"];

          print("➡️ PRODUCT: $name | CATEGORY: $category");

          // 🔥 Special check for Spare Parts
          if (category == "Spare Parts") {
            print("🧨 FOUND SPARE PART → $name");
          }
          if (productMap["PRODUCT_NAME"] == "Filled Five Gallon Bottle") {
            filledBottleId = productMap["PRODUCT_ID"];
          }
          if (productMap["PRODUCT_NAME"] == "Empty Five Gallon Bottle") {
            emptyBottleId = productMap["PRODUCT_ID"];
          }
        }
        // Check if STOCK document exists for this region
        final QuerySnapshot<Map<String, dynamic>> stockSnapshot = await db
            .collection("STOCKS")
            .where("REGION_ID", isEqualTo: id)
            .limit(1)
            .get();

        if (stockSnapshot.docs.isNotEmpty) {
          stockDocId = stockSnapshot.docs.first.id;
        } else {
          stockDocId = DateTime.now().millisecondsSinceEpoch.toString();
        }
        Map<String, dynamic> stockData = {
          "TYPE": "WAREHOUSE",
          "REGION_NAME": regionName,
          "REGION_ID": id,
          "TYPE_NAME": "WAREHOUSE",
          "TYPE_ID": id,
          "FILLED_FIVE_GALLON_BOTTLE_STOCK": 0,
          "EMPTY_FIVE_GALLON_BOTTLE_STOCK": 0,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledBottleId,
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyBottleId,
          "TOTAL_FILLED_STOCK": 0,
        };

        await db.collection("STOCKS").doc(stockDocId).set(
              stockData,
              SetOptions(merge: true),
            );

        final QuerySnapshot<Map<String, dynamic>> snapshot =
            await db.collection("PRODUCTS").get();

        // Update products inside STOCKS
        if (productsSnapshot.docs.isNotEmpty) {
          for (var element in snapshot.docs) {
            final productMap = element.data();
            await db
                .collection("STOCKS")
                .doc(stockDocId)
                .collection("PRODUCTS")
                .doc(element.id)
                .set({
              "PRODUCT_ID": productMap["PRODUCT_ID"],
              "LAST_UPDATE": DateTime.now(),
              "NAME": productMap["PRODUCT_NAME"],
              "PRODUCT_CATEGORY_ID": productMap["PRODUCT_CATEGORY_ID"],
              "PRODUCT_CATEGORY_NAME": productMap["PRODUCT_CATEGORY_NAME"],
              "STOCK": 0,
              "MINIMUM_STOCK": 0,
              "TOTAL_STOCK": 0,
            }, SetOptions(merge: true));
          }
        }
      } catch (e) {
        print("Error while updating stocks: $e");
      }

      notifyListeners();
    } catch (e) {
      print("⚠️ Error while adding region: $e");
    } finally {
      isAddingRegion = false;
      notifyListeners();
    }
  }

  bool isRegionNameExists(String regionName, String? editingRegionId) {
    return regionModelList.any((region) =>
        region.regionName.toLowerCase() == regionName.toLowerCase() &&
        region.regionId != editingRegionId);
  }

  // void addRegionsForAdmin(BuildContext context, String from, String oldId) {
  //   String id = oldId;
  //   HashMap<String, Object> addRegion = HashMap();
  //   String stockId = DateTime
  //       .now()
  //       .millisecondsSinceEpoch
  //       .toString();
  //
  //   // Make sure regionNameController has value
  //   String regionName = regionNameController.text.trim();
  //   print("Region Name from controller: $regionName");
  //
  //   if (from == "NEW") {
  //     id = DateTime
  //         .now()
  //         .microsecondsSinceEpoch
  //         .toString();
  //     addRegion["REGION_ID"] = id;
  //     addRegion["ADDED_DATE"] = DateTime.now();
  //   }
  //   addRegion["REGION_NAME"] = regionName;
  //   addRegion["ADDED_BY"] = "";
  //
  //   db
  //       .collection("REGIONS")
  //       .doc(id)
  //       .set(addRegion, SetOptions(merge: true))
  //       .then(
  //         (value) {
  //       Map<String, dynamic> stockData = {
  //         "TYPE": "WAREHOUSE",
  //         "UNIT_NAME": "Production Unit DXB",
  //         "REGION_NAME": regionName,
  //         "REGION_ID": id,
  //         "TYPE_NAME": "WAREHOUSE",
  //         "TYPE_ID": id,
  //         "FILLED_FIVE_GALLON_BOTTLE_STOCK": 0,
  //         "EMPTY_FIVE_GALLON_BOTTLE_STOCK": 0,
  //       };
  //
  //       print("Stock data being saved: $stockData");
  //
  //       // Use set with merge option to ensure all fields are updated
  //       db.collection("STOCKS")
  //           .doc(stockId)
  //           .set(stockData, SetOptions(merge: true))
  //           .then((_) {
  //         print("Region stock updated with ID: $stockId");
  //       }).catchError((error) {
  //         print("Error updating stock data: $error");
  //       });
  //
  //       if (from == "NEW") {
  //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  //           content: Text("Successfully Added New Region"),
  //           backgroundColor: Colors.green,
  //         ));
  //       } else {
  //         HashMap<String, Object> logmap = HashMap();
  //         logmap["EDITED_BY"] = "";
  //         logmap["EDITED_TIME"] = DateTime.now();
  //
  //         db
  //             .collection("REGIONS")
  //             .doc(oldId)
  //             .collection("LOGS")
  //             .doc(id)
  //             .set(logmap, SetOptions(merge: true));
  //
  //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  //           content: Text("Region Edited Successfully"),
  //           backgroundColor: Colors.green,
  //         ));
  //       }
  //     },
  //   );
  //
  //   getRegionsForAdmin();
  //   notifyListeners();
  // }

  ///get region

  List<RegionModel> regionModelList = [];
  bool isLoadingRegions = false;
  Future<void> getRegionsForAdmin() async {
    print("dsfhdghdvhf");
    try {
      isLoadingRegions = true;

      final value = await db
          .collection("REGIONS")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      if (value.docs.isNotEmpty) {
        regionModelList.clear();
        for (var element in value.docs) {
          final reg = element.data() as Map<String, dynamic>;
          regionModelList.add(
            RegionModel(
              element.id,
              reg["REGION_NAME"]?.toString() ?? "",
              false,
            ),
          );
        }

        if (selectedRegion != null &&
            regionModelList
                .any((region) => region.regionId == selectedRegion)) {
          selectedRegionId = selectedRegion;
        }
      }
    } catch (e) {
      print("⚠️ Error fetching regions: $e");
    } finally {
      isLoadingRegions = false;
      notifyListeners();
    }
  }

  ///clear region
  void clearRegionForAdmin() {
    isAddingRegion = false;

    regionNameController.clear();
    notifyListeners();
  }

  /// Delete region
  bool isDeletingRegion = false;
  Future<void> deleteRegionForAdmin(
      BuildContext context, String regionId) async {
    try {
      isDeletingRegion = true;
      notifyListeners();

      final regionDoc = await db.collection("REGIONS").doc(regionId).get();

      if (!regionDoc.exists) return;

      // Copy data before deleting
      final Map<String, dynamic> delRegion =
          Map<String, dynamic>.from(regionDoc.data() as Map);
      delRegion["DELETED_BY"] = "";
      delRegion["DELETED_TIME"] = DateTime.now();
      await db
          .collection("DELETED_REGIONS")
          .doc(regionId)
          .set(delRegion, SetOptions(merge: true));
      await db.collection("REGIONS").doc(regionId).delete();

      back(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Region deleted successfully."),
          backgroundColor: Colors.red,
        ),
      );
      final stockSnapshot = await db
          .collection("STOCKS")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      for (var stockDoc in stockSnapshot.docs) {
        final productsSnapshot = await db
            .collection("STOCKS")
            .doc(stockDoc.id)
            .collection("PRODUCTS")
            .get();
        for (var productDoc in productsSnapshot.docs) {
          await db
              .collection("STOCKS")
              .doc(stockDoc.id)
              .collection("PRODUCTS")
              .doc(productDoc.id)
              .delete();
        }
        await db.collection("STOCKS").doc(stockDoc.id).delete();
      }
      if (selectedRegionId == regionId) {
        selectedRegionId = null;
      }
      regionModelList.removeWhere((region) => region.regionId == regionId);

      await getRegionsForAdmin();

      // if (context.mounted) {

      // }

      notifyListeners();
    } catch (e) {
      print("❌ Error while deleting region and stocks: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error deleting region: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      isDeletingRegion = false;
      notifyListeners();
    }
  }

  String? editingRegionId; //editing an existing region or adding a new one.
  String? selectedRegionId;

  void editRegionForAdmin(BuildContext context, String regionId) {
    db.collection("REGIONS").doc(regionId).get().then(
      (value) {
        Map<dynamic, dynamic> region = value.data() as Map;
        if (value.exists) {
          regionNameController.text = region["REGION_NAME"].toString();
          editingRegionId = regionId;
        }
      },
    );
  }

  void toggleRegionSelection(String regionId) {
    if (selectedRegionId == regionId) {
      selectedRegionId = null;
    } else {
      selectedRegionId = regionId;
    }
    notifyListeners();
  }

  ///Add customer type--------------------------------------------------------------------------

  TextEditingController customerNameController = TextEditingController();
  bool isLoadingCustomer = false;

  Future<void> addCustomerType(
      BuildContext context, String from, String oldId) async {
    bool isNew = from == "NEW";
    String id =
        isNew ? DateTime.now().microsecondsSinceEpoch.toString() : oldId;

    try {
      // Show loader
      isLoadingCustomer = true;
      notifyListeners();

      // Prepare customer data
      final custType = <String, Object>{
        "CUSTOMER_NAME": customerNameController.text.trim(),
        "ADDED_BY": "",
        if (isNew) ...{
          "CUSTOMER_ID": "C$id",
          "ADDED_DATE": DateTime.now(),
        },
      };

      // Save or update Firestore document
      await db
          .collection("CUSTOMER_TYPES")
          .doc(id)
          .set(custType, SetOptions(merge: true));

      // If editing, log the changes
      if (!isNew) {
        final logData = <String, Object>{
          "EDITED_BY": "",
          "EDITED_TIME": DateTime.now(),
        };

        await db
            .collection("CUSTOMER_TYPES")
            .doc(oldId)
            .collection("LOGS")
            .doc(DateTime.now().microsecondsSinceEpoch.toString())
            .set(logData, SetOptions(merge: true));
      }

      // Success message
      final message = isNew ? "Successfully added" : "Edited successfully";
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );

      // Refresh data
      await getCustomerType();
    } catch (e) {
      // Error handling
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      isLoadingCustomer = false;
      notifyListeners();
    }
  }

  ///get customer types
  List<CustomerTypeModel> customerTypeList = [];

  Future<void> getCustomerType() async {
    db
        .collection("CUSTOMER_TYPES")
        .orderBy("ADDED_DATE", descending: true)
        .get()
        .then(
      (value) {
        if (value.docs.isNotEmpty) {
          customerTypeList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> custType = element.data();
            customerTypeList.add(CustomerTypeModel(
                element.id, custType["CUSTOMER_NAME"].toString() ?? ""));
          }
          notifyListeners();
        }
      },
    );
  }

  ///clear customer types
  void clearCustomerType() {
    customerNameController.clear();
  }

  ///delete customer type
  void deleteCustomerType(BuildContext context, String custId) async {
    DocumentSnapshot value =
        await db.collection("CUSTOMER_TYPES").doc(custId).get();

    if (value.exists) {
      Map<String, dynamic> delRegions =
          Map<String, dynamic>.from(value.data() as Map);
      delRegions["DELETED_BY"] = "";
      delRegions["DELETED_TIME"] = DateTime.now();
      await db.collection("DELETED_CUSTOMER_TYPES").doc(custId).set(delRegions);
      await db.collection("CUSTOMER_TYPES").doc(custId).delete();
      if (selectedCustId == custId) {
        selectedCustId = null;
      }
      customerTypeList.removeWhere(
        (item) => item.custId == custId,
      );
      await getCustomerType();
      notifyListeners();
    }
    notifyListeners();
  }

  String? selectedCustId;

  void toggleCustTypeSelection(String custId) {
    if (selectedCustId == custId) {
      selectedCustId = null;
    } else {
      selectedCustId = custId;
    }
    notifyListeners();
  }

  ///edit customer
  String? editingCustomerId; //editing an existing region or adding a new one.
  void editCustomerType(CustomerTypeModel item) {
    customerNameController.text = item.custName;
    editingCustomerId = item.custId;
  }

  ///Supplier------------------------------------------------------------

  TextEditingController supplierNameController = TextEditingController();

  void addSuppliersForAdmin(BuildContext context, String from, String oldId) {
    String id = oldId;
    HashMap<String, Object> supplier = HashMap();
    if (from == "NEW") {
      id = DateTime.now().microsecondsSinceEpoch.toString();
      supplier["SUPPLIER_ID"] = "S" + id;
      supplier["ADDED_DATE"] = DateTime.now();
    }

    supplier["SUPPLIER_NAME"] = supplierNameController.text;
    supplier["ADDED_BY"] = "";
    db.collection("SUPPLIERS").doc(id).set(supplier, SetOptions(merge: true));

    if (from == "NEW") {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Successfully Added"),
        backgroundColor: Colors.green,
      ));
    } else {
      HashMap<String, Object> logmap = HashMap();
      logmap["EDITED_BY"] = "";
      logmap["EDITED_TIME"] = DateTime.now();
      db
          .collection("SUPPLIERS")
          .doc(oldId)
          .collection("LOGS")
          .doc(id)
          .set(logmap, SetOptions(merge: true));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Edited successfully"),
        backgroundColor: Colors.green,
      ));
    }
    getSupplierForAdmin();
    notifyListeners();
  }

  ///get suppliers

  List<SupplierModel> supplierModelList = [];

  Future<void> getSupplierForAdmin() async {
    db
        .collection("SUPPLIERS")
        .orderBy("ADDED_DATE", descending: true)
        .get()
        .then(
      (value) {
        if (value.docs.isNotEmpty) {
          supplierModelList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> supplier = element.data();
            supplierModelList.add(SupplierModel(
                element.id, supplier["SUPPLIER_NAME"].toString() ?? ""));
          }
          notifyListeners();
        }
      },
    );
  }

  ///clear suppliers
  void clearSupplierForAdmin() {
    supplierNameController.clear();
  }

  ///deletesuppliers

  void deleteSupplierForAdmin(BuildContext context, String supplierId) async {
    DocumentSnapshot value =
        await db.collection("SUPPLIERS").doc(supplierId).get();

    if (value.exists) {
      Map<String, dynamic> delRegions =
          Map<String, dynamic>.from(value.data() as Map);
      delRegions["DELETED_BY"] = "";
      delRegions["DELETED_TIME"] = DateTime.now();
      await db.collection("DELETED_SUPPLIERS").doc(supplierId).set(delRegions);
      await db.collection("SUPPLIERS").doc(supplierId).delete();
      if (selectedSupplierId == supplierId) {
        selectedSupplierId = null;
      }
      supplierModelList.removeWhere(
        (item) => item.supplierId == supplierId,
      );
      // await getSupplierForAdmin();
      notifyListeners();
    }
    notifyListeners();
  }

  String? selectedSupplierId;

  void toggleSupplierSelection(String supplierId) {
    if (selectedSupplierId == supplierId) {
      selectedSupplierId = null;
    } else {
      selectedSupplierId = supplierId;
    }
    notifyListeners();
  }

  ///edit suppilers
  String? editingSupplierId; //editing an existing region or adding a new one.
  void editSupplierForAdmin(BuildContext context, String supplierId) {
    db.collection("SUPPLIERS").doc(supplierId).get().then(
      (value) {
        Map<dynamic, dynamic> supplier = value.data() as Map;
        if (value.exists) {
          supplierNameController.text = supplier["SUPPLIER_NAME"].toString();
          editingSupplierId = supplierId;
        }
      },
    );
  }

  // Set Initial Region

  /// ---------------------------------------------ADD LOCATIONS----------------------------------

  String _selectedLocRegion = '';
  String _selectedLocationRegionId = '';

  String get selectedLocRegion => _selectedLocRegion;
  String get selectedLocRegionId => _selectedLocationRegionId;

  void updateLocRegion(String newRegion, String regionId) {
    _selectedLocRegion = newRegion;
    _selectedLocationRegionId = regionId;

    _selectedLocRoute = '';
    notifyListeners();
  }

  String _selectedLocRoute = '';
  String _selectedLocationRouteId = '';
  String get selectedLocRoute => _selectedLocRoute;
  String get selectedLocationRouteId => _selectedLocationRouteId;

  void updateLocRoute(
    String newRoute,
    String routeId,
  ) {
    _selectedLocRoute = newRoute;
    _selectedLocationRouteId = routeId;
    notifyListeners();
  }

  String _selectedBuildingRegion = '';

  String get selectedBuildingRegion => _selectedBuildingRegion;

  void updateBuildingRegion(String newRegion) {
    _selectedBuildingRegion = newRegion;
    _selectedBuildingRoute = '';
    _selectedBuildingLocation = '';
    notifyListeners();
  }

  String _selectedBuildingRoute = '';

  String get selectedBuildingRoute => _selectedBuildingRoute;

  void updateBuildingRoute(String route) {
    _selectedBuildingRoute = route;
    _selectedBuildingLocation = '';
    loadLocationsForRoute(route);
    notifyListeners();
  }

  String _selectedBuildingLocation = '';

  String get selectedBuildingLocation => _selectedBuildingLocation;

  void updateBuildingLocation(String location) {
    print("Updating location to: $location");
    _selectedBuildingLocation = location;
    notifyListeners();
  }

  String? locationId;
  List<LocationsModel> locationDetailsList = [];

// Add function to get routes for a specific region.....

  List<String> getRoutesByRegion(BuildContext context, String region) {
    print('Region ggggggggggggggg: $region');
    if (region == 'All') {
      final allRoutes = routeDetailsList.map((route) => route.routeNo).toList();
      return allRoutes;
    }

    if (region.isEmpty) {
      return [];
    } else {
      final routes = routeDetailsList
          .where((route) => route.region == region)
          .map((route) => route.routeNo)
          .toList();

      print('Filtered Routes: $routes');
      return routes;
    }
  }

  List<String> getLocationByRoute(BuildContext context, String route) {
    // Print for debugging
    print("Getting locations for route: $route");
    print("Available locations: ${locationDetailsList.length}");

    if (route.isEmpty) {
      return [];
    } else {
      // Filter locations by the selected route
      List<String> locations = locationDetailsList
          .where((location) => location.routeNo == route)
          .map((location) => location.locationName)
          .toList();

      // Print filtered locations for debugging
      print("Filtered locations: $locations");
      return locations;
    }
  }

  Future<void> loadLocationsForRoute(String route) async {
    if (route.isEmpty) return;

    try {
      print("Loading locations for route: $route");

      var value = await db
          .collection("LOCATIONS")
          .where("LOCATION_ROUTE", isEqualTo: route)
          .get();

      locationDetailsList.clear();

      for (var element in value.docs) {
        Map<String, dynamic> loc = element.data();
        DateTime? createdDate;
        if (loc["ADDED_DATE"] is Timestamp) {
          createdDate = (loc["ADDED_DATE"] as Timestamp).toDate();
        } else if (loc["ADDED_DATE"] is String) {
          createdDate = DateTime.tryParse(loc["ADDED_DATE"]);
        }
        locationDetailsList.add(LocationsModel(
            element.id,
            loc["LOCATION_NAME"].toString(),
            loc["LOCATION_REGION"].toString(),
            loc["LOCATION_REGION_ID"].toString(),
            loc["LOCATION_ROUTE_ID"].toString(),
            loc["LOCATION_ROUTE"].toString(),
            createdDate));
      }

      print("Loaded ${locationDetailsList.length} locations for route $route");
      notifyListeners();
    } catch (e) {
      print("Error loading locations for route: $e");
    }
  }

  Future<void> loadLocationsForRouteTo(String route) async {
    if (route.isEmpty) return;

    try {
      print("Loading locations for route To: $route");

      var value = await db
          .collection("LOCATIONS")
          .where("LOCATION_ROUTE", isEqualTo: route)
          .get();

      locationDetailsListTo.clear();

      for (var element in value.docs) {
        Map<String, dynamic> loc = element.data();
        DateTime? createdDate;
        if (loc["ADDED_DATE"] is Timestamp) {
          createdDate = (loc["ADDED_DATE"] as Timestamp).toDate();
        } else if (loc["ADDED_DATE"] is String) {
          createdDate = DateTime.tryParse(loc["ADDED_DATE"]);
        }
        locationDetailsListTo.add(LocationsModel(
            element.id,
            loc["LOCATION_NAME"].toString(),
            loc["LOCATION_REGION"].toString(),
            loc["LOCATION_REGION_ID"].toString(),
            loc["LOCATION_ROUTE_ID"].toString(),
            loc["LOCATION_ROUTE"].toString(),
            createdDate));
      }

      print(
          "LoadedTo ${locationDetailsListTo.length} locations for route $route");
      notifyListeners();
    } catch (e) {
      print("Error loading locations for route To: $e");
    }
  }

  TextEditingController locationNameController = TextEditingController();
  bool isLoadingAddLocation = false;
  Future<void> addLocationsForAdmin(
      BuildContext context, String from, String oldId, String addedBy) async {
    try {
      isLoadingAddLocation = true;
      notifyListeners();

      String id = oldId;
      HashMap<String, Object> addLoc = HashMap();
      final locationName = locationNameController.text.trim();
      final newLocationNormalized =
          locationName.toLowerCase().replaceAll(' ', '');

      // Check for duplicates (same region + same route)
      final duplicateExists = locationsModelList.any((loc) =>
          loc.locationName.toLowerCase().replaceAll(' ', '') ==
              newLocationNormalized &&
          loc.regionId == _selectedLocationRegionId &&
          loc.routeId == _selectedLocationRouteId &&
          (from == "NEW" || loc.locationId != oldId));

      if (duplicateExists) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text_Widget(
                text:
                    "This location already exists in the selected region and route",
                fontSize: 16),
            backgroundColor: Colors.red,
          ),
        );
        return; // stop adding duplicate
      }

      if (from == "NEW") {
        id = DateTime.now().microsecondsSinceEpoch.toString();
        addLoc["LOCATION_ID"] = "L$id";
        addLoc["ADDED_DATE"] = DateTime.now();
      }

      addLoc["LOCATION_NAME"] = locationName;
      // addLoc["LOCATION_NAME_LOWER_CASE"] = locationName.toLowerCase();
      addLoc["LOCATION_REGION"] = _selectedLocRegion;
      addLoc["LOCATION_REGION_ID"] = _selectedLocationRegionId;
      addLoc["LOCATION_ROUTE"] = _selectedLocRoute;
      addLoc["LOCATION_ROUTE_ID"] = _selectedLocationRouteId;
      addLoc["ADDED_BY"] = addedBy;

      // Use async/await to ensure proper synchronization
      await db
          .collection("LOCATIONS")
          .doc(id)
          .set(addLoc, SetOptions(merge: true));
      final newLocation = LocationsModel(
          id,
          locationNameController.text.trim(),
          _selectedLocRegion,
          _selectedLocationRegionId,
          _selectedLocationRouteId,
          _selectedLocRoute,
          DateTime.now());
      if (from == "NEW") {
        // locationsModelList.insert(0, newLocation);
        // Only insert in filtered list if it matches current region filter
        if (_selectedRegions == "All" ||
            _selectedRegions == _selectedLocRegion) {
          _filteredLocationsModelList.insert(0, newLocation);
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            "Location added successfully",
          ),
          backgroundColor: Colors.green,
        ));
      } else {
        await db
            .collection("LOCATIONS")
            .doc(oldId)
            .collection("LOGS")
            .doc(DateTime.now().microsecondsSinceEpoch.toString())
            .set({
          "EDITED_BY": addedBy,
          "EDITED_TIME": DateTime.now(),
        }, SetOptions(merge: true));

        // Update local list instead of fetching entire collection
        final index =
            locationsModelList.indexWhere((e) => e.locationId == oldId);
        if (index != -1) {
          locationsModelList[index] = newLocation;
        }
        final filteredIndex = _filteredLocationsModelList
            .indexWhere((e) => e.locationId == oldId);
        if (filteredIndex != -1) {
          _filteredLocationsModelList[filteredIndex] = newLocation;
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Location edited successfully"),
          backgroundColor: Colors.green,
        ));
      }

      back(context);
      if (from == "NEW") {
        _selectedRegions = "All";
      }
      clearLocationsForAdmin();

      notifyListeners();
    } catch (e) {
      print("❌ Error in addLocationsForAdmin: $e");
    } finally {
      isLoadingAddLocation = false;
      notifyListeners();
    }
  }

  void clearLocationScreen() {
    _selectedRegions = 'All';
    selectedBuildRoute = '';
    filteredRoutes = [];
    searchLocations();
    notifyListeners();
  }

// Update getLocationsForAdmin to return Future
  Future<void> getLocationsForAdmin() async {
    try {
      var value = await db
          .collection("LOCATIONS")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      if (value.docs.isNotEmpty) {
        locationsModelList.clear();
        for (var element in value.docs) {
          Map<String, dynamic> loc = element.data();
          DateTime? createdDate;

          if (loc["ADDED_DATE"] is Timestamp) {
            createdDate = (loc["ADDED_DATE"] as Timestamp).toDate();
          } else if (loc["ADDED_DATE"] is String) {
            createdDate = DateTime.tryParse(loc["ADDED_DATE"]);
          }
          locationsModelList.add(LocationsModel(
              element.id,
              loc["LOCATION_NAME"].toString(),
              loc["LOCATION_REGION"].toString(),
              loc["LOCATION_REGION_ID"].toString(),
              loc["LOCATION_ROUTE_ID"].toString(),
              loc["LOCATION_ROUTE"].toString(),
              createdDate));
        }

        // Update filtered list after refreshing main list
        searchLocations();
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching locations: $e");
    }
  }

  ///location section

  bool isLoadingLocations = false;
  List<LocationsModel> locationsList = [];
  List<LocationsModel> filterLocationsList = [];
  List<List<DocumentSnapshot>> locationPages = [];
  DocumentSnapshot? locationLastDocument;
  int locationCurrentPageIndex = 0;
  int locationDocCount = 0;
  int locationAllDocCount = 0;
  int locationPageSize = 20;
  String selectedRoute = '';

  void locationRefresh() {
    _selectedRegion = '';
    selectedRoute = '';
    // locationPageSize = 20;
    // locationCurrentPageIndex = 0;
    // locationPages.clear();
  }

  void setSelectedLocationRegions(String region, BuildContext context) {
    _selectedRegion = region;

    availableRoutes = getLocationRouteNumbers(context, region);

    notifyListeners();
    fetchInitialLocations(region: region);
  }

  void setSelectedLocationRoutes(String route, region) {
    selectedBuildRoute = route;

    // ✅ refetch locations for selected region + route
    fetchInitialLocations(region: region, route: route);

    notifyListeners();
  }

  // 🧭 Dynamically get route numbers for selected region
  List<String> getLocationRouteNumbers(
      BuildContext context, String regionName) {
    if (regionName == "All") {
      // Return all available routes across regions
      final allRoutes = locationsList.map((e) => e.routeNo).toSet().toList();
      allRoutes.sort();
      return allRoutes;
    } else {
      final regionRoutes = locationsList
          .where((e) => e.regionName == regionName)
          .map((e) => e.routeNo)
          .toSet()
          .toList();
      regionRoutes.sort();
      return regionRoutes;
    }
  }

  void setSelectedRegionReport(String value) {
    _selectedRegions = value;
    selectedBuildRoute = ''; // reset route
    notifyListeners();
  }

  Future<void> fetchInitialLocations({String? region, String? route}) async {
    isLoadingLocations = true;
    notifyListeners();

    try {
      final regionName = region ?? '';
      final routeNo = route ?? '';

      dynamic countQuery = db.collection("LOCATIONS");
      dynamic query = db.collection("LOCATIONS");
      // .limit(locationPageSize);

      // ✅ REGION FILTER
      if (regionName.isNotEmpty && regionName != "All") {
        query = query.where("LOCATION_REGION", isEqualTo: regionName.trim());
        countQuery =
            countQuery.where("LOCATION_REGION", isEqualTo: regionName.trim());
      }

      // ✅ ROUTE FILTER (only apply if user actually selected one)
      if (routeNo.isNotEmpty && routeNo != "All") {
        query = query.where("LOCATION_ROUTE", isEqualTo: routeNo.trim());
        countQuery =
            countQuery.where("LOCATION_ROUTE", isEqualTo: routeNo.trim());
      }

      print("🔍 Fetching LOCATIONS for region=$regionName, route=$routeNo");

      final countSnapshot = await countQuery.count().get();
      locationDocCount = countSnapshot.count ?? 0;

      final queryCountSnapshot = await query.count().get();
      locationAllDocCount = queryCountSnapshot.count ?? 0;

      final querySnapshot = await query.get();

      if (querySnapshot.docs.isNotEmpty) {
        locationPages = [querySnapshot.docs];
        locationLastDocument = querySnapshot.docs.last;
        locationCurrentPageIndex = 0;
        _processFetchedLocationData(querySnapshot.docs);
      } else {
        locationsList.clear();
        filterLocationsList.clear();
        locationDocCount = 0;
      }
    } catch (e) {
      print("❌ Error fetching initial locations: $e");
    } finally {
      isLoadingLocations = false;
      notifyListeners();
    }
  }

  Future<void> fetchLocationPage(int pageIndex) async {
    if (pageIndex < 0 ||
        pageIndex >= (locationDocCount / locationPageSize).ceil()) return;

    isLoadingLocations = true;
    notifyListeners();

    if (pageIndex < locationPages.length) {
      locationCurrentPageIndex = pageIndex;
      _processFetchedLocationData(locationPages[pageIndex]);
      isLoadingLocations = false;
      notifyListeners();
      return;
    }

    for (int i = locationPages.length; i <= pageIndex; i++) {
      await fetchNextLocationPage();
    }

    if (pageIndex < locationPages.length) {
      locationCurrentPageIndex = pageIndex;
      _processFetchedLocationData(locationPages[pageIndex]);
    }

    isLoadingLocations = false;
    notifyListeners();
  }

  Future<void> fetchNextLocationPage() async {
    if (locationLastDocument == null && locationPages.isNotEmpty) return;

    var query = db
        .collection("LOCATIONS")
        .orderBy("ADDED_DATE", descending: true)
        .limit(locationPageSize);

    if (selectedRegion.isNotEmpty && selectedRegion != "All") {
      query = query.where("LOCATION_REGION", isEqualTo: selectedRegion);
    }

    if (selectedRoute.isNotEmpty) {
      query = query.where("LOCATION_ROUTE", isEqualTo: selectedRoute);
    }

    if (locationLastDocument != null) {
      query = query.startAfterDocument(locationLastDocument!);
    }

    try {
      final value = await query.get();
      if (value.docs.isNotEmpty) {
        locationPages.add(value.docs);
        locationLastDocument = value.docs.last;
        if (locationCurrentPageIndex == locationPages.length - 1) {
          _processFetchedLocationData(value.docs);
        }
      } else {
        locationsList.clear();
        filterLocationsList.clear();
      }
    } catch (e) {
      print("Error fetching next location page: $e");
    }
  }

  void _processFetchedLocationData(List<DocumentSnapshot> docs) {
    locationsList.clear();
    filterLocationsList.clear();

    int startSerial = locationCurrentPageIndex * locationPageSize + 1;
    for (int i = 0; i < docs.length; i++) {
      final data = docs[i].data() as Map<String, dynamic>?;
      if (data == null) continue;

      final model = LocationsModel.fromMap(data, startSerial + i);
      locationsList.add(model);
    }

    filterLocationsList = List.from(locationsList);
    notifyListeners();
  }

  ///
  List<LocationsModel> locationsModelList = [];

  String _selectedRegions = 'All';

  String get selectedRegions => _selectedRegions;

  // String selectedRoute = "";
  String selectedBuildRoute = "";
  List<String> filteredRoutes = [];

// This will store the temporary list while not searching
  List<LocationsModel> _filteredLocationsModelList = [];

  void setSelectedLocRegions(String region, BuildContext context) {
    _selectedRegions = region;
    filteredRoutes = getRouteNumbers(context, region);
    _selectedRouteNoForReport = "";
    if (kDebugMode) {
      print(_selectedRegions + "region name");
      print(filteredLocationsModelList.length.toString() + "countddd name");
    }
    notifyListeners();
  }

  void setSelectedLocRoute(String route) {
    selectedRoute = route;
    notifyListeners();
    print("Selected Route Updated: $selectedRoute");
  }

  // Update searchLocations to maintain proper filtering
  void searchLocations() {
    filterLocationsList = locationsList.where((loc) {
      bool matchesRegion =
          _selectedRegions == "All" || loc.regionName == _selectedRegions;
      bool matchesRoute = selectedRoute.isEmpty || loc.routeNo == selectedRoute;
      return matchesRegion && matchesRoute;
    }).toList();

    notifyListeners();
  }

  //
  void resetSelection() {
    _selectedRegions = 'All';
    selectedBuildRoute = '';
    notifyListeners();
    // searchLocations();
    // fetchInitialLocations(region: '', route: selectedBuildRoute);

    // selectedRoute = ""; // Reset selected route to empty
    // filteredRoutes = [];

    // // Filter locations based on the selected region
    // filterLocationsList = locationsList
    //     .where((location) => location.regionName == _selectedRegions)
    //     .toList();

    print(
        "After reset: $_selectedRegions, $selectedRoute, ${filteredRoutes.length}");
  }

// Fix the method name to match what's called in the UI
  void setSelectedLocRoutes(String route) {
    setSelectedLocRoute(route);
  }

// Initialize the filtered list with all locations
  void initializeFilteredList() {
    if (_filteredLocationsModelList.isEmpty) {
      _filteredLocationsModelList = List.from(locationsModelList);
    }
  }

// Getter for the filtered list
  List<LocationsModel> get filteredLocationsModelList {
    // Initialize if empty
    if (_filteredLocationsModelList.isEmpty) {
      initializeFilteredList();
    }
    return _filteredLocationsModelList;
  }

  int get filteredLocationCount {
    return _filteredLocationsModelList.length;
  }

  int get selectedRegionCount {
    if (_selectedRegions == "All") {
      return locationsModelList.length;
    }
    return regionCounts[_selectedRegions] ?? 0;
  }

  ///-----Get Count for Each Region
  Map<String, int> get regionCounts {
    Map<String, int> countMap = {};
    for (var location in locationsModelList) {
      countMap[location.regionName] = (countMap[location.regionName] ?? 0) + 1;
    }
    return countMap;
  }

  List<String> getRouteNumbers(BuildContext context, String selectedRegion) {
    // Fix: Use the parameter selectedRegion instead of the class property
    if (selectedRegion == "All") {
      // If "All" is selected, return all routes
      return routeDetailsList.map((route) => route.routeNo).toList();
    } else {
      // Otherwise filter by the selected region
      return routeDetailsList
          .where((route) => route.region == selectedRegion)
          .map((route) => route.routeNo)
          .toList();
    }
  }

  ///clear Locations
  void clearLocationsForAdmin() {
    locationNameController.clear();
    _selectedLocRoute = "";
    _selectedLocRegion = "";
    isLoadingAddLocation = false;
    notifyListeners();
  }

  bool isLoadingDeleteLocation = false;
  Future<void> deleteLocationsForAdmin(
    BuildContext context,
    String locId,
    String deletedBy,
  ) async {
    try {
      isLoadingDeleteLocation = true;
      notifyListeners();

      final docRef = db.collection("LOCATIONS").doc(locId);
      final snapshot = await docRef.get();

      if (!snapshot.exists) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Location not found"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final Map<String, dynamic> delLoc =
          Map<String, dynamic>.from(snapshot.data() as Map);
      delLoc["DELETED_BY"] = deletedBy;
      delLoc["DELETED_TIME"] = DateTime.now();

      final batch = db.batch();
      batch.set(db.collection("DELETED_LOCATIONS").doc(locId), delLoc);
      batch.delete(docRef);

      await batch.commit();

      locationsModelList.removeWhere((loc) => loc.locationId == locId);
      _filteredLocationsModelList.removeWhere((loc) => loc.locationId == locId);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Location deleted successfully"),
          backgroundColor: Colors.green,
        ),
      );
      back(context);

      notifyListeners();
    } catch (e) {
      print("❌ Error deleting location: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Failed to delete location. Please try again."),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      isLoadingDeleteLocation = false;
      notifyListeners();
    }
  }

  void editLocationForAdmin(String locId) async {
    final value = await db.collection("LOCATIONS").doc(locId).get();

    if (!value.exists || value.data() == null) {
      print("❌ Location document not found or empty for ID: $locId");
      return;
    }

    final loc = value.data() as Map<String, dynamic>;

    locationNameController.text = loc["LOCATION_NAME"]?.toString() ?? "";
    _selectedLocRegion = loc["LOCATION_REGION"]?.toString() ?? "";
    _selectedLocRoute = loc["LOCATION_ROUTE"]?.toString() ?? "";
    _selectedLocationRouteId = loc["LOCATION_ROUTE_ID"]?.toString() ?? "";
    _selectedLocationRegionId = loc["LOCATION_REGION_ID"]?.toString() ?? "";
  }
  // void editLocationForAdmin(String locId) {
  //   db.collection("LOCATIONS").doc(locId).get().then(
  //     (value) {
  //       Map<dynamic, dynamic> loc = value.data() as Map;
  //       if (value.exists) {
  //         locationNameController.text = loc["LOCATION_NAME"].toString();
  //         _selectedLocRegion = loc["LOCATION_REGION"].toString();
  //         _selectedLocRoute = loc["LOCATION_ROUTE"].toString();
  //         _selectedLocationRouteId = loc["LOCATION_ROUTE_ID"].toString();
  //         _selectedLocationRegionId = loc["LOCATION_REGION_ID"].toString();
  //       }
  //     },
  //   );
  // }

  ///zone functions////

  TextEditingController zoneNameController = TextEditingController();
  TextEditingController searchControllerZones = TextEditingController();
  String _selectedRegion = 'All'; // Default to 'All'
  String _selectedRegionToFilter = 'All'; // Default to 'All'
  List<ZonesModel> zoneModelList = [];
  List<ZonesModel> _filteredZonesModelList = [];

  // Getter for selected region
  String get selectedRegion => _selectedRegion;
  String get selectedRegionToFilter => _selectedRegionToFilter;

  // Getter for filtered list
  List<ZonesModel> get filteredZoneModelList => _filteredZonesModelList;

  // Update selected region for filtering
  void setSelectedZonesRegions(String region, BuildContext context) {
    print('Setting selected region: $region');
    _selectedRegion = region;
    ZoneSearch(searchControllerZones.text); // Re-apply search with new region
    notifyListeners();
  }

  void setSelectedZonesRegionsToFilter(String region, BuildContext context) {
    print('Setting selected region: $region');
    _selectedRegionToFilter = region;
    ZoneSearch(searchControllerZones.text); // Re-apply search with new region
    notifyListeners();
  }

  // Update region for zone creation/editing
  void updateZoneRegion(String newRegion) {
    _selectedRegion = newRegion;
    notifyListeners();
  }

  // Search and filter zones
  void ZoneSearch(String query) {
    print(
        'ZoneSearch called with query: $query, selectedRegion: $_selectedRegion');
    final queryLower = query.toLowerCase();

    _filteredZonesModelList = zoneModelList.where((zone) {
      final zoneName = zone.zoneName.toLowerCase();
      final regionName = zone.regionName.toLowerCase();
      final matchesQuery = query.isEmpty ||
          zoneName.contains(queryLower) ||
          regionName.contains(queryLower);
      // final matchesRegion =
      //     _selectedRegion == 'All' || zone.regionName == _selectedRegion;

      final matchesRegionToFilter = _selectedRegionToFilter == 'All' ||
          zone.regionName == _selectedRegionToFilter;

      final result = matchesQuery && matchesRegionToFilter;
      print(
          'Zone ${zone.zoneName} matches: $result (query: $matchesQuery, region: $matchesRegionToFilter)');
      return result;
    }).toList();

    print('Filtered list length: ${_filteredZonesModelList.length}');
    notifyListeners();
  }

  // Reset filter and search
  void resetSelectionZones() {
    _selectedRegion = 'All';
    _selectedRegionToFilter = 'All';
    searchControllerZones.clear();
    getZonesForAdmin();
    // _filteredZonesModelList = List.from(zoneModelList); // Show all zones
    notifyListeners();
  }

  // Get count for each region
  Map<String, int> get regionCountsZones {
    Map<String, int> countMap = {'All': zoneModelList.length};
    for (var zone in zoneModelList) {
      countMap[zone.regionName] = (countMap[zone.regionName] ?? 0) + 1;
    }
    return countMap;
  }

  bool fetchZoneLoader = false;

  // Fetch zones from Firestore
  Future<void> getZonesForAdmin() async {
    fetchZoneLoader = true;
    notifyListeners();
    try {
      var value = await db
          .collection("ZONES")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      zoneModelList.clear();
      // debugPrint('Firestore docs retrieved: ${value.docs.length}');

      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          Map<String, dynamic> zones = element.data();
          debugPrint(
              'Adding zone: ${zones["ZONE_NAME"]}, ${zones["ZONE_REGION"]}');
          zoneModelList.add(ZonesModel(
            element.id,
            zones["ZONE_NAME"]?.toString() ?? '',
            zones["ZONE_REGION"]?.toString() ?? '',
          ));
        }
      } else {
        debugPrint('No zones found in Firestore');
      }

      // Initialize filtered list based on current search and region
      ZoneSearch(searchControllerZones.text);
      fetchZoneLoader = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching zones: $e');
      zoneModelList.clear();
      _filteredZonesModelList.clear();
      fetchZoneLoader = false;
      notifyListeners();
    }
  }

  bool addZoneLoader = false;
  // Add or edit zone
  Future<void> addZoneForAdmin(
      BuildContext context, String from, String oldId, String addedBy) async {
    addZoneLoader = true;
    // notifyListeners();
    String id = oldId;
    HashMap<String, Object> addLoc = HashMap();

    if (from == "NEW") {
      id = DateTime.now().microsecondsSinceEpoch.toString();
      addLoc["ZONE_ID"] = "Z$id";
      addLoc["ADDED_DATE"] = DateTime.now();
    }

    addLoc["ZONE_NAME"] = zoneNameController.text.trim();
    addLoc["ZONE_REGION"] = _selectedRegion;
    addLoc["ADDED_BY"] = addedBy;

    try {
      await db.collection("ZONES").doc(id).set(addLoc, SetOptions(merge: true));

      if (from == "NEW") {
        zoneModelList.insert(
          0,
          ZonesModel(
            id,
            addLoc["ZONE_NAME"].toString(),
            addLoc["ZONE_REGION"].toString(),
          ),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Successfully Added"),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        HashMap<String, Object> logMap = HashMap();
        logMap["EDITED_BY"] = addedBy;
        logMap["EDITED_TIME"] = DateTime.now();
        await db
            .collection("ZONES")
            .doc(oldId)
            .collection("LOGS")
            .doc(id)
            .set(logMap, SetOptions(merge: true));

        int index = zoneModelList.indexWhere((z) => z.zoneId == oldId);
        if (index != -1) {
          zoneModelList[index] = ZonesModel(
            oldId,
            addLoc["ZONE_NAME"].toString(),
            addLoc["ZONE_REGION"].toString(),
          );
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Edited successfully"),
            backgroundColor: Colors.green,
          ),
        );
      }

      // Refresh data
      // await getZonesForAdmin();
      Navigator.pop(context);
      clearZonesForAdmin();
    } catch (e) {
      debugPrint('Error adding/editing zone: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
    addZoneLoader = false;
    notifyListeners();
  }

  // Clear form fields
  void clearZonesForAdmin() {
    zoneNameController.clear();
    searchControllerZones.clear();
    _selectedRegion = 'All';
    _selectedRegionToFilter = 'All';
    ZoneSearch('');
    notifyListeners();
  }

  // Delete zone
  void deleteZoneForAdmin(
      BuildContext context, String locId, String delBy) async {
    DocumentSnapshot value = await db.collection("ZONES").doc(locId).get();

    if (value.exists) {
      Map<String, dynamic> delzone =
          Map<String, dynamic>.from(value.data() as Map);
      delzone["DELETED_BY"] = delBy;
      delzone["DELETED_TIME"] = DateTime.now();

      // Start a batch write to ensure atomicity
      WriteBatch batch = db.batch();
      batch.set(db.collection("DELETED_ZONES").doc(locId), delzone);
      batch.delete(db.collection("ZONES").doc(locId));
      await batch.commit();

      // Update local lists immediately
      zoneModelList.removeWhere((location) => location.zoneId == locId);
      filteredZoneModelList.removeWhere((location) => location.zoneId == locId);

      notifyListeners();
    }
  }

  // Edit zone
  Future<void> editZoneForAdmin(String zoneId) async {
    try {
      DocumentSnapshot value = await db.collection("ZONES").doc(zoneId).get();
      if (value.exists) {
        // Cast the document data to Map<String, dynamic>
        Map<String, dynamic> zones =
            (value.data() as Map).cast<String, dynamic>();
        zoneNameController.text = zones["ZONE_NAME"]?.toString() ?? '';
        _selectedRegion = zones["ZONE_REGION"]?.toString() ?? 'All';
        notifyListeners();
      }
    } catch (e) {
      print('Error fetching zone: $e');
    }
  }

  ///---------------------------------------------------------------------------------------------------------------
  // Enable/Disable Region Editing
  void setRegionEditable(bool isEditable) {
    _regionEditable = isEditable;
    notifyListeners();
  }

  // Add Buildings---------------------------------

  TextEditingController buildingNameController = TextEditingController();
  TextEditingController buildingNumberController = TextEditingController();
  TextEditingController buildingLatitudeController = TextEditingController();
  TextEditingController buildingLongitudeController = TextEditingController();
  TextEditingController buildingStreetNameController = TextEditingController();

  //composition controllers
  TextEditingController compositionNameEnglishController =
      TextEditingController();
  TextEditingController compositionNameArabicController =
      TextEditingController();
  TextEditingController compositionValueController = TextEditingController();
  String capitalizeFirstLetter(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  bool addBuildingLoader = false;
  bool addCompositionLoader = false;

  void addBuildings(BuildContext context) {
    addBuildingLoader = true;
    notifyListeners();
    try {
      // get RegionId............
      String regionId = '';
      for (RegionModel region in regionModelList) {
        if (region.regionName == _selectedBuildingRegion) {
          // Updated to use _selectedBuildingRegion
          regionId = region.regionId;
          break;
        }
      }

      // Validate required fields..

      if (_selectedBuildingRegion.isEmpty ||
          _selectedBuildingRoute.isEmpty ||
          _selectedBuildingLocation.isEmpty) {
        print("Region, route and location are required");
        return;
      }

      String buildingId = DateTime.now().millisecondsSinceEpoch.toString();
      Map<String, dynamic> addBuildings = {
        "BUILDING_ID": buildingId,
        "REGION": _selectedBuildingRegion,
        "REGION_ID": regionId,
        "ROUTE_NUMBER": _selectedBuildingRoute,
        "LOCATION": _selectedBuildingLocation,
        "BUILDING_NUMBER": buildingNumberController.text,
        "BUILDING_NAME":
            capitalizeFirstLetter(buildingNameController.text.trim()),
        "LATITUDE": double.tryParse(buildingLatitudeController.text) ?? 0.0,
        "LONGITUDE": double.tryParse(buildingLongitudeController.text) ?? 0.0,
        "STREET_NAME": buildingStreetNameController.text,
        "ADDED_BY": "Admin",
        "ADDED_DATE": DateTime.now(),
        "SECTION": selectedSection
      };

      // Add to local list first for immediate UI update
      filteredBuildingDetailsList.insert(
        0,
        BuildingsDetails(
            buildingId,
            _selectedBuildingRegion,
            regionId,
            buildingNameController.text,
            buildingNumberController.text,
            double.tryParse(buildingLatitudeController.text) ?? 0.0,
            double.tryParse(buildingLongitudeController.text) ?? 0.0,
            buildingStreetNameController.text,
            _selectedBuildingRoute,
            _selectedBuildingLocation,
            ""),
      );

      // Then save to Firebase
      db
          .collection("BUILDINGS")
          .doc(buildingId)
          .set(addBuildings, SetOptions(merge: true));

      clearBuildingValues();
      back(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Building successfully added'),
          backgroundColor: Colors.green,
        ),
      );
      addBuildingLoader = false;
      notifyListeners();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('failed To Add Building'),
          backgroundColor: Colors.red,
        ),
      );
      addBuildingLoader = false;
      notifyListeners();
    }
  }

  void addBuildingsFromRoute(String regionId, regionName, routeName) {
    String buildingId = DateTime.now().millisecondsSinceEpoch.toString();
    Map<String, dynamic> addBuildings = {
      "BUILDING_ID": buildingId,
      "REGION": regionName,
      "REGION_ID": regionId,
      "ROUTE_NUMBER": routeName,
      "BUILDING_NAME":
          capitalizeFirstLetter(buildingNameController.text.trim()),
      "BUILDING_NUMBER": buildingNumberController.text,
      "STREET_NAME": buildingStreetNameController.text,
      "LATITUDE": double.tryParse(buildingLatitudeController.text) ?? 0.0,
      "LONGITUDE": double.tryParse(buildingLongitudeController.text) ?? 0.0,
      "ADDED_BY": "Admin",
      "ADDED_DATE": DateTime.now(),
      "SECTION": selectedSection
    };

    // Add to local list first for immediate UI update
    buildingDetailsList.insert(
      0,
      BuildingsDetails(
          buildingId,
          _selectedBuildingRegion,
          regionId,
          buildingNameController.text,
          buildingNumberController.text,
          double.tryParse(buildingLatitudeController.text) ?? 0.0,
          double.tryParse(buildingLongitudeController.text) ?? 0.0,
          buildingStreetNameController.text,
          _selectedBuildingRoute,
          _selectedBuildingLocation,
          ""),
    );

    // Then save to Firebase
    db
        .collection("BUILDINGS")
        .doc(buildingId)
        .set(addBuildings, SetOptions(merge: true));

    notifyListeners();
  }

  Future<void> getBuildingDetailsRoutes(String routeno) async {
    print("sdhfsjdhfjshdnj" + routeno);
    buildingDetailsList.clear();

    var datas = await db
        .collection("BUILDINGS")
        .where("ROUTE_NUMBER", isEqualTo: routeno)
        .orderBy("ADDED_DATE", descending: true)
        .get();

    if (datas.docs.isNotEmpty) {
      buildingDetailsList.clear();

      for (var element in datas.docs) {
        Map<String, dynamic> map = element.data();

        buildingId = map["BUILDING_ID"];

        buildingDetailsList.add(BuildingsDetails(
          map["BUILDING_ID"] ?? '',
          map["REGION"] ?? '',
          map["REGION_ID"] ?? '',
          map["BUILDING_NAME"] ?? '',
          map["BUILDING_NUMBER"] ?? '',
          double.tryParse(map["LATITUDE"].toString()) ?? 0.0,
          double.tryParse(map["LONGITUDE"].toString()) ?? 0.0,
          map["STREET_NAME"] ?? '',
          map["ROUTE_NUMBER"] ?? '',
          map["LOCATION"] ?? '',
          map["SECTION"] ?? '',
        ));
      }
      print("8743hkghkjhgskhkshkjhsk" + buildingDetailsList.length.toString());
      notifyListeners();
    }
  }

  // clear AddBuilding values.......
  void clearBuildingValues() {
    _selectedBuildingRegion = '';
    _selectedBuildingRoute = '';
    _selectedBuildingLocation = '';
    selectedSection = '';
    buildingNameController.clear();
    buildingNumberController.clear();
    buildingLatitudeController.clear();
    buildingLongitudeController.clear();
    buildingStreetNameController.clear();
    notifyListeners();
  }

  // Get Building Details........

  String? buildingId;
  List<BuildingsDetails> buildingDetailsList = [];
  List<BuildingsDetails> filteredBuildingDetailsList = [];

  void setSelectedBuildingRegions(String region, BuildContext context) {
    _selectedRegions = region;
    filteredRoutes = getRouteNumbers(context, region);
    selectedBuildRoute = ""; // Reset selected route when region changes
    print(_selectedRegions + "region name");
    print(filteredBuildingDetailsList.length.toString() + "countddd name");
    notifyListeners();
  }

  void updateBuildingregion(String newRegion) {
    _selectedRegions = newRegion;
    notifyListeners();
  }

  void setSelectedBuildRoute(String route) {
    selectedBuildRoute = route;
    searchBuilding();
    notifyListeners();
  }

  void setSelectedLocationRoute(String route) {
    selectedBuildRoute = route;
    searchLocations();
    notifyListeners();
  }

  void setSelectedBuildRoutes(String route) {
    setSelectedBuildRoute(route);
  }

  // Update searchLocations to maintain proper filtering
  void searchBuilding() {
    filteredBuildingDetailsList = buildingDetailsList.where((building) {
      bool matchesRegion = _selectedRegions == "All" ||
          building.buldingRegion == _selectedRegions;
      bool matchesRoute =
          selectedBuildRoute.isEmpty || building.route == selectedBuildRoute;
      return matchesRegion && matchesRoute;
    }).toList();
    updateRegionCounts();
    notifyListeners();
  }

  void clearBuildingScreen() {
    _selectedRegions = 'All';
    selectedBuildRoute = '';
    filteredRoutes = [];
    searchBuilding();
    notifyListeners();
  }

  //

  void resetBuildingSelection() {
    // selectedBuildRoute = ""; // Reset selected route to empty
    // filteredRoutes = [];

    // Filter locations based on the selected region
    // filteredBuildingDetailsList = buildingDetailsList
    //     .where((building) => building.buldingRegion == _selectedRegions)
    //     .toList();
    _selectedRegions = 'All';
    selectedBuildRoute = '';
    filteredRoutes = [];
    searchBuilding();
    getBuildingDetails();
    notifyListeners();
  }

  void updateRegionCounts() {
    buildingRegionCounts.clear();

    for (var building in filteredBuildingDetailsList) {
      final region = building.buldingRegion;
      if (region.isNotEmpty) {
        buildingRegionCounts[region] = (buildingRegionCounts[region] ?? 0) + 1;
      }
    }

    notifyListeners();
  }

// Initialize the filtered list with all locations
//   void initializeBuildingFilteredList() {
//     if (_filteredbuldingDetailsList.isEmpty) {
//       _filteredbuldingDetailsList = List.from(buldingDetailsList);
//     }
//   }

// Getter for the filtered list
//   List<BuildingsDetails> get filteredbuldingDetailsList {
//     // Initialize if empty
//     if (_filteredbuldingDetailsList.isEmpty) {
//       initializeBuildingFilteredList();
//     }
//     return _filteredbuldingDetailsList;
//   }

  // int get selectedBuildigRegionCount {
  //   if (_selectedRegions == "All") {
  //     return buldingDetailsList.length;
  //   }
  //   return regionCounts[_selectedRegions] ?? 0;
  // }

  ///-----Get Count for Each Region
  // Map<String, int> get buildingregionCounts {
  //   Map<String, int> countMap = {};
  //   for (var building in buldingDetailsList) {
  //     countMap[building.buldingRegion] =
  //         (countMap[building.buldingRegion] ?? 0) + 1;
  //   }
  //   return countMap;
  // }

  Map<String, int> buildingRegionCounts = {};

  bool listBuildingDetailsLoader = false;
  Future<void> getBuildingDetails() async {
    listBuildingDetailsLoader = true;
    notifyListeners();
    try {
      var datas = await db
          .collection("BUILDINGS")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      if (datas.docs.isNotEmpty) {
        buildingDetailsList.clear();

        for (var element in datas.docs) {
          Map<String, dynamic> map = element.data();

          buildingId = map["BUILDING_ID"];

          buildingDetailsList.add(BuildingsDetails(
            map["BUILDING_ID"] ?? '',
            map["REGION"] ?? '',
            map["REGION_ID"] ?? '',
            map["BUILDING_NAME"] ?? '',
            map["BUILDING_NUMBER"] ?? '',
            double.tryParse(map["LATITUDE"].toString()) ?? 0.0,
            double.tryParse(map["LONGITUDE"].toString()) ?? 0.0,
            map["STREET_NAME"] ?? '',
            map["ROUTE_NUMBER"] ?? '',
            map["LOCATION"] ?? '',
            map["SECTION"] ?? '',
          ));
        }
        filteredBuildingDetailsList = List.from(buildingDetailsList);
        updateRegionCounts();
        listBuildingDetailsLoader = false;
        notifyListeners();
      }
    } catch (e) {
      listBuildingDetailsLoader = false;
      notifyListeners();
    }
  }

// Edit Buildign Details..................

  Future<void> editBuilding(String buildingId) async {
    addBuildingLoader = true;
    notifyListeners();
    try {
      // Basic validation
      if (buildingNameController.text.isEmpty ||
          buildingNumberController.text.isEmpty ||
          buildingLatitudeController.text.isEmpty ||
          buildingLongitudeController.text.isEmpty ||
          buildingStreetNameController.text.isEmpty ||
          _selectedBuildingRegion.isEmpty ||
          _selectedBuildingRoute.isEmpty ||
          _selectedBuildingLocation.isEmpty) {
        throw Exception('All fields are required');
      }

      // Get region ID
      final region = regionModelList.firstWhere(
        (region) => region.regionName == _selectedBuildingRegion,
        orElse: () => throw Exception('Region not found'),
      );

      // Create building data
      final Map<String, dynamic> updateData = {
        "BUILDING_ID": buildingId,
        "REGION_ID": region.regionId,
        "REGION": _selectedBuildingRegion,
        "ROUTE": _selectedBuildingRoute,
        "LOCATION": _selectedBuildingLocation,
        "BUILDING_NAME": buildingNameController.text,
        "BUILDING_NUMBER": buildingNumberController.text,
        "LATITUDE": double.tryParse(buildingLatitudeController.text) ?? 0.0,
        "LONGITUDE": double.tryParse(buildingLongitudeController.text) ?? 0.0,
        "BUILDING_STREET_NAME": buildingStreetNameController.text,
        "LAST_UPDATED": DateTime.now(),
      };

      // Update Firestore first
      await db
          .collection("BUILDINGS")
          .doc(buildingId)
          .set(updateData, SetOptions(merge: true));

      // Update local list after successful Firestore update
      final index = filteredBuildingDetailsList
          .indexWhere((b) => b.buildingId == buildingId);
      if (index != -1) {
        filteredBuildingDetailsList[index] = BuildingsDetails(
            buildingId,
            _selectedBuildingRegion,
            region.regionId,
            buildingNameController.text,
            buildingNumberController.text,
            double.tryParse(buildingLatitudeController.text) ?? 0.0,
            double.tryParse(buildingLongitudeController.text) ?? 0.0,
            buildingStreetNameController.text,
            _selectedBuildingRoute,
            _selectedBuildingLocation,
            "");
      }

      // Add edit log
      String logId = DateTime.now().millisecondsSinceEpoch.toString();
      await db
          .collection("BUILDINGS")
          .doc(buildingId)
          .collection("LOGS")
          .doc(logId)
          .set({
        "EDITED_BY": "",
        "EDITED_TIME": DateTime.now(),
      });

      // notifyListeners();
    } catch (error) {
      print("Error updating building: $error");
      rethrow;
    }
    addBuildingLoader = false;
    notifyListeners();
  }

  bool deleteBuildingsLoader = false;

  Future<void> deletedBuildings(String buildingId, BuildContext context) async {
    deleteBuildingsLoader = true;
    notifyListeners();
    final buildingDoc = await db.collection("BUILDINGS").doc(buildingId).get();

    if (!buildingDoc.exists) return;

    final buildingData = buildingDoc.data()!;

    await db.collection("DELETED_BUILDINGS").doc(buildingId).set({
      ...buildingData,
      "DELETED_BY": "",
      "DELETED_TIME": DateTime.now(),
    });

    await db.collection("BUILDINGS").doc(buildingId).delete();

    filteredBuildingDetailsList.removeWhere((b) => b.buildingId == buildingId);
    deleteBuildingsLoader = false;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Deleted Successfully"),
        backgroundColor: Colors.red,
      ),
    );
    notifyListeners();
    back(context);
  }

// DeletedBuildings Collection.........

  // Future<void> deletedBuildings(String buildingId, BuildContext context) async {
  //   var buildingDoc = await db.collection("BUILDINGS").doc(buildingId).get();
  //
  //   if (buildingDoc.exists) {
  //     Map<String, dynamic> buildingData = buildingDoc.data()!;
  //     Future.microtask(() {
  //       db.collection("DELETED_BUILDINGS").doc(buildingId).set({
  //         ...buildingData,
  //         "DELETED_BY": "",
  //         "DELETED_TIME": DateTime.now(),
  //       });
  //     });
  //
  //     // delete function
  //     int index =
  //         buildingDetailsList.indexWhere((b) => b.buildingId == buildingId);
  //     if (index != -1) {
  //       buildingDetailsList.removeAt(index);
  //       notifyListeners();
  //     }
  //     Future.microtask(() {
  //       db.collection("BUILDINGS").doc(buildingId).delete();
  //     });
  //   }
  // }

// Add Staf Details ..................

  TextEditingController staffEmployeeIdController = TextEditingController();
  TextEditingController staffRoteController = TextEditingController();
  TextEditingController staffNameController = TextEditingController();
  TextEditingController staffPasswordController = TextEditingController();
  TextEditingController staffPhoneNumberController = TextEditingController();
  TextEditingController staffWhatsappController = TextEditingController();
  TextEditingController staffEmiratesIdController = TextEditingController();

  bool isStaffLoading = false;
  List<String> sectionOptions = [
    "Section A",
    "Section B",
  ];
  String selectedSection = "";
  bool showSectionDropdown = false;

  void updateSection(String value) {
    selectedSection = value;
    notifyListeners();
  }

  Future<void> addStaffDetailsFromRoute(
    BuildContext context,
    String routeNo,
    String regionId,
  ) async {
    try {
      isStaffLoading = true;
      notifyListeners();
      final prefs = await SharedPreferences.getInstance();

      String? addedById = prefs.getString('adminId');
      String? addedByName = prefs.getString('adminName');
      String? addedByPhone = prefs.getString('adminPhone');

      // Upload image first
      staffImageUrl = await uploadStaffImageToFirebase();
      String staffId = DateTime.now().millisecondsSinceEpoch.toString();
      String stockId = DateTime.now().millisecondsSinceEpoch.toString();

      // Get region ID

      // Get route ID.... and store database to list array.........
      List<String> selectedRouteIds = [];
      for (String routeNo in _selectedRoutes) {
        for (RouteDetails route in routeDetailsList) {
          if (route.routeNo == routeNo) {
            selectedRouteIds.add(route.routeId);
            break;
          }
        }
      }
      String joroleId = '';
      for (JobRollModel jobroleId in jobRollModelList) {
        if (jobroleId.jobRollTitle == _selectedJobRole) {
          joroleId = jobroleId.jobRollId;
          break;
        }
      }

      Map<String, dynamic> staffDetails = {
        "STAFF_JOB_ROLE": _selectedJobRole,
        "STAFF_JOB_ROLE_ID": joroleId,
        "STAFF_ID": staffId,
        "STAFF_EMPLOYEE_ID": staffEmployeeIdController.text,
        "STAFF_EMIRATES_ID": staffEmiratesIdController.text,
        "STAFF_REGION_ID": regionId,
        "STAFF_REGION": _selectedRegion,
        "STAFF_REGION_UPPERCASE":
            _selectedRegion.toUpperCase().replaceAll(' ', '_'),
        "STAFF_NAME": staffNameController.text,
        "STAFF_PASSWORD": staffPasswordController.text,
        "STAFF_NAME_LOWERCASE": staffNameController.text.toLowerCase(),
        "STAFF_IMAGE": staffImageUrl,
        "STAFF_IMAGE_BASE64": base64CompressedStaffImage,
        "STAFF_PHONE_NUMBER": staffPhoneNumberController.text,
        "STAFF_WHATSAPP_NUMBER": staffWhatsappController.text,
        "STAFF_ROUTE": _selectedRoutes,
        "STAFF_ROUTE_LOWERCASE":
            _selectedRoutes.map((route) => route.toLowerCase()).toList(),
        "STAFF_ROUTE_ID": selectedRouteIds,
        "CREDIT_LIMIT": 1000,
        "ACTIVE_CUSTOMER": "YES",
        "ADDED_BY": addedByName,
        "ADDED_TIME": DateTime.now(),
        "STATUS": "ACTIVE",
      };
      if (_selectedJobRole == "Salesman") {
        staffDetails["SECTION"] = selectedSection;
      }
      String filledBottleId = "";
      String emptyBottleId = "";
      final QuerySnapshot<Map<String, dynamic>> productsSnapshot =
          await db.collection("PRODUCTS").get();

      for (var doc in productsSnapshot.docs) {
        final productMap = doc.data();
        if (productMap["PRODUCT_NAME"] == "Filled Five Gallon Bottle") {
          filledBottleId = productMap["PRODUCT_ID"];
        }
        if (productMap["PRODUCT_NAME"] == "Empty Five Gallon Bottle") {
          emptyBottleId = productMap["PRODUCT_ID"];
        }
      }
      Map<String, dynamic> stockData = {
        "TYPE": _selectedJobRole,
        "REGION_NAME": _selectedRegion,
        "REGION_ID": regionId,
        "ROUTE": _selectedRoutes,
        "ROUTE_ID": selectedRouteIds,
        "TYPE_NAME": staffNameController.text,
        "TYPE_ID": staffId,
        "FILLED_FIVE_GALLON_BOTTLE_STOCK": 0,
        "EMPTY_FIVE_GALLON_BOTTLE_STOCK": 0,
        "FILLED_FIVE_GALLON_BOTTLE_ID": filledBottleId,
        "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyBottleId,
        "TOTAL_FILLED_STOCK": 0,
      };

      print(staffId + ' FKJERFMKERJF ');

      db.collection("STOCKS").doc(staffId).set(stockData);
      await db
          .collection("STAFF_DETAILS")
          .doc(staffId)
          .set(staffDetails, SetOptions(merge: true));

      final QuerySnapshot<Map<String, dynamic>> snapshot =
          await db.collection("PRODUCTS").get();
      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          final productMap = element.data();
          await db
              .collection("STOCKS")
              .doc(staffId)
              .collection("PRODUCTS")
              .doc(productMap["PRODUCT_ID"])
              .set({
            "PRODUCT_ID": productMap["PRODUCT_ID"],
            "LAST_UPDATE": DateTime.now(),
            "NAME": productMap["PRODUCT_NAME"],
            "PRODUCT_CATEGORY_ID": productMap["PRODUCT_CATEGORY_ID"],
            "PRODUCT_CATEGORY_NAME": productMap["PRODUCT_CATEGORY_NAME"],
            "PRODUCT_IMAGE": productMap["PRODUCT_IMAGE"],
            "PRODUCT_IMAGE_BASE64": productMap["PRODUCT_IMAGE_BASE64"],
            "STOCK": 0,
            "MINIMUM_STOCK": 0,
            "TOTAL_STOCK": 0,
          }, SetOptions(merge: true));
        }
      }

      print("Staff details added successfully");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Staff details added successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      // fetchAdminRoutes();
      fetchStaffData(regionId, routeNo);
      finish(context);

      isStaffLoading = false;
      notifyListeners();
    } catch (e) {
      print("Error adding staff details: $e");
    }
  }

  Future<bool> checkadminExist(String phone) async {
    print(phone + ' hhhh');
    var D = await db
        .collection("ADMINS")
        .where("ADMIN_PHONE", isEqualTo: phone)
        .get();
    if (D.docs.isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }

  // Future<void> addStaffDetails(BuildContext context, String addedBy) async {
  //   try {
  //     isStaffLoading = true;
  //     notifyListeners();
  //
  //     final now = DateTime.now();
  //     final timestampNow = Timestamp.fromDate(now);
  //     final staffId = now.millisecondsSinceEpoch.toString();
  //
  //     // Roles definitions
  //     final Set<String> nonFieldRoles = {
  //       "Customer Care Manager",
  //       "Finance Manager",
  //       "General Manager",
  //       "Customer Care Agent",
  //       "Admin",
  //     };
  //
  //     final Set<String> stockRoles = {"Salesman", "Sales Executive", "Driver"};
  //
  //     //
  //     final regionByName = {
  //       for (var r in regionModelList) r.regionName: r.regionId
  //     };
  //     final routeIdByNo = {
  //       for (var r in routeDetailsList) r.routeNo: r.routeId
  //     };
  //     final jobRoleByTitle = {
  //       for (var j in jobRollModelList) j.jobRollTitle: j.jobRollId
  //     };
  //
  //     final regionId = regionByName[_selectedRegion] ?? '';
  //     final selectedRouteIds = _selectedRoutes
  //         .map((rNo) => routeIdByNo[rNo] ?? '')
  //         .where((id) => id.isNotEmpty)
  //         .toList();
  //     final joroleId = jobRoleByTitle[_selectedJobRole] ?? '';
  //
  //     // Parallel upload + fetch
  //
  //     final results = await Future.wait([
  //       uploadStaffImageToFirebase(),
  //       db.collection('PRODUCTS').get(),
  //     ]);
  //
  //     String staffImageUrl = "";
  //     if (selectedStaffImage != null) {
  //       staffImageUrl =results[0] as String;
  //     }
  //
  //
  //     final QuerySnapshot<Map<String, dynamic>> productsSnapshot =
  //         results[1] as QuerySnapshot<Map<String, dynamic>>;
  //
  //     // Bottle product IDs
  //     String filledBottleId = '';
  //     String emptyBottleId = '';
  //     for (var doc in productsSnapshot.docs) {
  //       final p = doc.data();
  //       final name = p['PRODUCT_NAME']?.toString() ?? '';
  //       if (name == 'Filled Five Gallon Bottle')
  //         filledBottleId = p['PRODUCT_ID'] ?? '';
  //       if (name == 'Empty Five Gallon Bottle')
  //         emptyBottleId = p['PRODUCT_ID'] ?? '';
  //     }
  //
  //     // Base staff data
  //     final Map<String, dynamic> staffDetails = {
  //       "STAFF_JOB_ROLE": _selectedJobRole,
  //       "STAFF_JOB_ROLE_ID": joroleId,
  //       "STAFF_ID": staffId,
  //       "STAFF_EMPLOYEE_ID": staffEmployeeIdController.text.trim(),
  //       "STAFF_EMIRATES_ID": staffEmiratesIdController.text.trim(),
  //       "STAFF_NAME": staffNameController.text.trim(),
  //       "STAFF_NAME_LOWERCASE": staffNameController.text.trim().toLowerCase(),
  //       "STAFF_IMAGE": staffImageUrl,
  //       "STAFF_IMAGE_BASE64": base64CompressedStaffImage,
  //       "STAFF_PHONE_NUMBER": staffPhoneNumberController.text.trim(),
  //       "STAFF_WHATSAPP_NUMBER": staffWhatsappController.text.trim(),
  //       "CREDIT_LIMIT": 1000,
  //       "ACTIVE_CUSTOMER": "YES",
  //       "ADDED_BY": addedBy,
  //       "ADDED_TIME": timestampNow,
  //       "STATUS": "ACTIVE",
  //       "SEARCHABLE_FIELD": generateSearchKeywords(
  //         staffNameController.text.trim(),
  //         staffPhoneNumberController.text.trim(),
  //         staffEmployeeIdController.text.trim(),
  //       ),
  //     };
  //
  //     //  password only for Customer Care Agent
  //     if (_selectedJobRole == "Customer Care") {
  //       staffDetails["STAFF_PASSWORD"] = staffPasswordController.text;
  //     }
  //     // Add region/route only if role requires
  //
  //     if (!nonFieldRoles.contains(_selectedJobRole)) {
  //       staffDetails.addAll({
  //         "STAFF_REGION_ID": regionId,
  //         "STAFF_REGION": _selectedRegion,
  //         "STAFF_REGION_UPPERCASE":
  //             _selectedRegion.toUpperCase().replaceAll(' ', '_'),
  //         "STAFF_ROUTE": _selectedRoutes,
  //         "STAFF_ROUTE_LOWERCASE":
  //             _selectedRoutes.map((r) => r.toLowerCase()).toList(),
  //         "STAFF_ROUTE_ID": selectedRouteIds,
  //       });
  //     }
  //
  //     if (_selectedJobRole == "Salesman") {
  //       staffDetails["SECTION"] = selectedSection;
  //     }
  //
  //     await db
  //         .collection("STAFF_DETAILS")
  //         .doc(staffId)
  //         .set(staffDetails, SetOptions(merge: true));
  //
  //     //admin section
  //     if (_selectedJobRole == "Admin") {
  //       final Map<String, dynamic> adminData = {
  //         "ADMIN_NAME": staffNameController.text.trim(),
  //         "ADMIN_PHONE": staffPhoneNumberController.text.trim(),
  //         "ADMIN_ID": staffId,
  //         "ADDED_BY": addedBy,
  //         "STATUS": "ACTIVE",
  //         "ADDED_TIME": timestampNow,
  //       };
  //       await db
  //           .collection("ADMINS")
  //           .doc(staffId)
  //           .set(adminData, SetOptions(merge: true));
  //     }
  //
  //     //  create STOCKS for stockRoles
  //     if (stockRoles.contains(_selectedJobRole)) {
  //       final Map<String, dynamic> stockData = {
  //         "TYPE": _selectedJobRole,
  //         "TYPE_NAME": staffNameController.text.trim(),
  //         "TYPE_ID": staffId,
  //         "FILLED_FIVE_GALLON_BOTTLE_STOCK": 0,
  //         "EMPTY_FIVE_GALLON_BOTTLE_STOCK": 0,
  //         "FILLED_FIVE_GALLON_BOTTLE_ID": filledBottleId,
  //         "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyBottleId,
  //         "TOTAL_FILLED_STOCK": 0,
  //         "ADDED_TIME": timestampNow,
  //       };
  //
  //       if (!nonFieldRoles.contains(_selectedJobRole)) {
  //         stockData.addAll({
  //           "REGION_NAME": _selectedRegion,
  //           "REGION_ID": regionId,
  //           "ROUTE": _selectedRoutes,
  //           "ROUTE_ID": selectedRouteIds,
  //         });
  //       }
  //
  //       final stockDocRef = db.collection("STOCKS").doc(staffId);
  //       final batch = db.batch();
  //       batch.set(stockDocRef, stockData, SetOptions(merge: true));
  //
  //       int currentOps = 1;
  //       const int batchLimit = 450;
  //       WriteBatch currentBatch = batch;
  //       List<WriteBatch> batches = [batch];
  //
  //       for (var doc in productsSnapshot.docs) {
  //         final p = doc.data();
  //         final productId = p['PRODUCT_ID']?.toString() ?? '';
  //         if (productId.isEmpty) continue;
  //
  //         if (currentOps >= batchLimit) {
  //           currentBatch = db.batch();
  //           batches.add(currentBatch);
  //           currentOps = 0;
  //         }
  //
  //         final productDocRef =
  //             stockDocRef.collection('PRODUCTS').doc(productId);
  //         currentBatch.set(
  //             productDocRef,
  //             {
  //               "PRODUCT_ID": productId,
  //               "LAST_UPDATE": timestampNow,
  //               "NAME": p['PRODUCT_NAME'] ?? '',
  //               "PRODUCT_CATEGORY_ID": p['PRODUCT_CATEGORY_ID'] ?? '',
  //               "PRODUCT_CATEGORY_NAME": p['PRODUCT_CATEGORY_NAME'] ?? '',
  //               "PRODUCT_IMAGE": p['PRODUCT_IMAGE'] ?? '',
  //               "PRODUCT_IMAGE_BASE64": p['PRODUCT_IMAGE_BASE64'] ?? '',
  //               "STOCK": 0,
  //               "MINIMUM_STOCK": 0,
  //               "TOTAL_STOCK": 0,
  //             },
  //             SetOptions(merge: true));
  //
  //         currentOps++;
  //       }
  //       for (var b in batches) {
  //         await b.commit();
  //       }
  //     }
  //
  //     filteredStaffList.insert(0, StaffDetailsClass.fromMap(staffDetails));
  //     finish(context);
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Staff details added successfully!'),
  //         backgroundColor: Colors.green,
  //       ),
  //     );
  //     clearStaffField();
  //
  //     print("✅ Staff added successfully: $staffId ($_selectedJobRole)");
  //   } catch (e, st) {
  //     print("❌ Error adding staff details: $e\n$st");
  //   } finally {
  //     isStaffLoading = false;
  //     notifyListeners();
  //   }
  // }
  Future<void> addStaffDetails(BuildContext context, String addedBy) async {
    try {
      isStaffLoading = true;
      notifyListeners();

      final now = DateTime.now();
      final timestampNow = Timestamp.fromDate(now);
      final staffId = now.millisecondsSinceEpoch.toString();

      // Roles definitions
      final Set<String> nonFieldRoles = {
        "Customer Care Manager",
        "Finance Manager",
        "General Manager",
        "Customer Care Agent",
        "Admin",
      };

      final Set<String> stockRoles = {
        "Salesman",
        "Driver",
        "Store Operator",
        "Cashier",
        "Head Cashier",
        "Finance Manager",
        "Service Technician",
        "Sales Manager",
        "Customer Care Manager",
        "Store Manager",
        "Branch Manager",
        "Sales Executive",
        "General Manager",
        "Customer Care",
        "Admin"
      };

      //
      final regionByName = {
        for (var r in regionModelList) r.regionName: r.regionId
      };
      final routeIdByNo = {
        for (var r in routeDetailsList) r.routeNo: r.routeId
      };
      final jobRoleByTitle = {
        for (var j in jobRollModelList) j.jobRollTitle: j.jobRollId
      };

      final regionId = regionByName[_selectedRegion] ?? '';
      final selectedRouteIds = _selectedRoutes
          .map((rNo) => routeIdByNo[rNo] ?? '')
          .where((id) => id.isNotEmpty)
          .toList();
      final joroleId = jobRoleByTitle[_selectedJobRole] ?? '';

      // Parallel upload + fetch PRODUCTS + fetch COUPONS
      final results = await Future.wait([
        uploadStaffImageToFirebase(),
        db.collection('PRODUCTS').get(),
        db.collection('COUPONS').where('REGION_ID', isEqualTo: regionId).get(),
      ]);

      String staffImageUrl = "";
      if (selectedStaffImage != null) {
        staffImageUrl = results[0] as String;
      }

      final QuerySnapshot<Map<String, dynamic>> productsSnapshot =
          results[1] as QuerySnapshot<Map<String, dynamic>>;

      final QuerySnapshot<Map<String, dynamic>> couponsSnapshot =
          results[2] as QuerySnapshot<Map<String, dynamic>>;
      print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
      print("🔍 CP1 | ROLE = '$_selectedJobRole'");
      print("🔍 CP1 | stockRoles = $stockRoles");
      print("🔍 CP1 | contains = ${stockRoles.contains(_selectedJobRole)}");
      print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");

// 🔍 CHECKPOINT 2 — snapshot check
      print("🔍 CP2 | PRODUCTS count = ${productsSnapshot.docs.length}");
      print("🔍 CP2 | COUPONS count  = ${couponsSnapshot.docs.length}");
      print("🔍 CP2 | regionId = '$regionId'");
      // Bottle product IDs
      String filledBottleId = '';
      String emptyBottleId = '';
      for (var doc in productsSnapshot.docs) {
        final p = doc.data();
        final name = p['PRODUCT_NAME']?.toString() ?? '';
        if (name == 'Filled Five Gallon Bottle')
          filledBottleId = p['PRODUCT_ID'] ?? '';
        if (name == 'Empty Five Gallon Bottle')
          emptyBottleId = p['PRODUCT_ID'] ?? '';
      }

      // Base staff data
      final Map<String, dynamic> staffDetails = {
        "STAFF_JOB_ROLE": _selectedJobRole,
        "STAFF_JOB_ROLE_ID": joroleId,
        "STAFF_ID": staffId,
        "STAFF_EMPLOYEE_ID": staffEmployeeIdController.text.trim(),
        "STAFF_EMIRATES_ID": staffEmiratesIdController.text.trim(),
        "STAFF_NAME": staffNameController.text.trim(),
        "STAFF_NAME_LOWERCASE": staffNameController.text.trim().toLowerCase(),
        "STAFF_IMAGE": staffImageUrl,
        "STAFF_IMAGE_BASE64": base64CompressedStaffImage,
        "STAFF_PHONE_NUMBER": staffPhoneNumberController.text.trim(),
        "STAFF_WHATSAPP_NUMBER": staffWhatsappController.text.trim(),
        "CREDIT_LIMIT": 1000,
        "ACTIVE_CUSTOMER": "YES",
        "ADDED_BY": addedBy,
        "ADDED_TIME": timestampNow,
        "STATUS": "ACTIVE",
        "SEARCHABLE_FIELD": generateSearchKeywords(
          staffNameController.text.trim(),
          staffPhoneNumberController.text.trim(),
          staffEmployeeIdController.text.trim(),
        ),
      };

      // password only for Customer Care Agent
      if (_selectedJobRole == "Customer Care") {
        staffDetails["STAFF_PASSWORD"] = staffPasswordController.text;
      }

      // Add region/route only if role requires
      if (!nonFieldRoles.contains(_selectedJobRole)) {
        staffDetails.addAll({
          "STAFF_REGION_ID": regionId,
          "STAFF_REGION": _selectedRegion,
          "STAFF_REGION_UPPERCASE":
              _selectedRegion.toUpperCase().replaceAll(' ', '_'),
          "STAFF_ROUTE": _selectedRoutes,
          "STAFF_ROUTE_LOWERCASE":
              _selectedRoutes.map((r) => r.toLowerCase()).toList(),
          "STAFF_ROUTE_ID": selectedRouteIds,
        });
      }

      if (_selectedJobRole == "Salesman") {
        staffDetails["SECTION"] = selectedSection;
      }

      await db
          .collection("STAFF_DETAILS")
          .doc(staffId)
          .set(staffDetails, SetOptions(merge: true));

      //admin section
      if (_selectedJobRole == "Admin") {
        final Map<String, dynamic> adminData = {
          "ADMIN_NAME": staffNameController.text.trim(),
          "ADMIN_PHONE": staffPhoneNumberController.text.trim(),
          "ADMIN_ID": staffId,
          "ADDED_BY": addedBy,
          "STATUS": "ACTIVE",
          "ADDED_TIME": timestampNow,
        };
        await db
            .collection("ADMINS")
            .doc(staffId)
            .set(adminData, SetOptions(merge: true));
      }
      print("👉 SELECTED ROLE: $_selectedJobRole");

      // create STOCKS for stockRoles
      if (stockRoles.contains(_selectedJobRole)) {
        print("✅ STOCK BLOCK ENTERED");
        print("🔍 CP3 | staffId = '$staffId'");
        print("🔍 CP3 | filledBottleId = '$filledBottleId'");
        print("🔍 CP3 | emptyBottleId  = '$emptyBottleId'");

        print("📦 PRODUCTS COUNT: ${productsSnapshot.docs.length}");
        print("🎟️ COUPONS COUNT: ${couponsSnapshot.docs.length}");
        final Map<String, dynamic> stockData = {
          "TYPE": _selectedJobRole,
          "TYPE_NAME": staffNameController.text.trim(),
          "TYPE_ID": staffId,
          "FILLED_FIVE_GALLON_BOTTLE_STOCK": 0,
          "EMPTY_FIVE_GALLON_BOTTLE_STOCK": 0,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledBottleId,
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyBottleId,
          "TOTAL_FILLED_STOCK": 0,
          "ADDED_TIME": timestampNow,
        };

        if (!nonFieldRoles.contains(_selectedJobRole)) {
          stockData.addAll({
            "REGION_NAME": _selectedRegion,
            "REGION_ID": regionId,
            "ROUTE": _selectedRoutes,
            "ROUTE_ID": selectedRouteIds,
          });
        }

        final stockDocRef = db.collection("STOCKS").doc(staffId);
        print("📁 STOCK DOC ID: $staffId");
        final batch = db.batch();
        batch.set(stockDocRef, stockData, SetOptions(merge: true));

        int currentOps = 1;
        const int batchLimit = 450;
        WriteBatch currentBatch = batch;
        List<WriteBatch> batches = [batch];

        // ADD PRODUCTS TO SUBCOLLECTION
        for (var doc in productsSnapshot.docs) {
          final p = doc.data();
          final productId = p['PRODUCT_ID']?.toString() ?? '';
          if (productId.isEmpty) continue;
          print("➡️ ADDING PRODUCT: $productId");

          if (currentOps >= batchLimit) {
            currentBatch = db.batch();
            batches.add(currentBatch);
            currentOps = 0;
          }

          final productDocRef =
              stockDocRef.collection('PRODUCTS').doc(productId);
          currentBatch.set(
              productDocRef,
              {
                ...p, // Spread all existing product data
                "STOCK": 0,
                "MINIMUM_STOCK": 0,
                "TOTAL_STOCK": 0,
                "LAST_UPDATE": timestampNow,
              },
              SetOptions(merge: true));

          currentOps++;
        }

        // ADD COUPONS TO PRODUCTS SUBCOLLECTION
        for (var doc in couponsSnapshot.docs) {
          if (currentOps >= batchLimit) {
            currentBatch = db.batch();
            batches.add(currentBatch);
            currentOps = 0;
          }

          final couponId = doc.id;
          final couponMap = doc.data();
          print("🎟️ ADDING COUPON: $couponId");
          final couponDocRef = stockDocRef.collection('PRODUCTS').doc(couponId);
          currentBatch.set(
              couponDocRef,
              {
                ...couponMap, // Spread whole coupon doc
                "STOCK": 0, // Add stock field as int
                "LAST_UPDATE": timestampNow,
              },
              SetOptions(merge: true));

          currentOps++;
        }

        for (var b in batches) {
          print("🚀 COMMITTING BATCH...");
          await b.commit();
        }
        print("✅ STOCKS CREATED SUCCESSFULLY");
      }

      filteredStaffList.insert(0, StaffDetailsClass.fromMap(staffDetails));
      finish(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Staff details added successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      clearStaffField();

      print("✅ Staff added successfully: $staffId ($_selectedJobRole)");
    } catch (e, st) {
      print("❌ ERROR: $e");
      print("❌ STACKTRACE: $st");
      print("❌ Error adding staff details: $e\n$st");
    } finally {
      isStaffLoading = false;
      notifyListeners();
    }
  }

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

  /// Combined search method that uses both keyword search and direct field searches
  Future<void> _performCombinedSearch(
      String queryText, Query baseQuery, Query countQuery) async {
    final searchText = queryText.toLowerCase().trim();
    Set<DocumentSnapshot> allResults = {};

    // Method 1: Keyword search (existing method)
    try {
      Query keywordQuery =
          baseQuery.where("SEARCHABLE_FIELD", arrayContains: searchText);
      QuerySnapshot keywordSnapshot = await keywordQuery.get();
      for (var doc in keywordSnapshot.docs) {
        allResults.add(doc);
      }
    } catch (e) {
      print("Error in keyword search: $e");
    }

    // Method 2: Direct field searches
    // Search in customer name (partial match)
    try {
      Query nameQuery = baseQuery
          .where("CUSTOMER_NAME", isGreaterThanOrEqualTo: searchText)
          .where("CUSTOMER_NAME", isLessThanOrEqualTo: searchText + '\uf8ff');
      QuerySnapshot nameSnapshot = await nameQuery.get();
      for (var doc in nameSnapshot.docs) {
        allResults.add(doc);
      }
    } catch (e) {
      print("Error searching by name: $e");
    }

    // Search in customer ID (exact match)
    try {
      Query idQuery = baseQuery.where("CUSTOMER_ID", isEqualTo: searchText);
      QuerySnapshot idSnapshot = await idQuery.get();
      for (var doc in idSnapshot.docs) {
        allResults.add(doc);
      }
    } catch (e) {
      print("Error searching by ID: $e");
    }

    // Search in customer code (exact match)
    try {
      Query codeQuery = baseQuery.where("CUSTOMER_CODE", isEqualTo: searchText);
      QuerySnapshot codeSnapshot = await codeQuery.get();
      for (var doc in codeSnapshot.docs) {
        allResults.add(doc);
      }
    } catch (e) {
      print("Error searching by code: $e");
    }

    // Search in customer phone (exact match)
    try {
      Query phoneQuery =
          baseQuery.where("CUSTOMER_PHONE", isEqualTo: searchText);
      QuerySnapshot phoneSnapshot = await phoneQuery.get();
      for (var doc in phoneSnapshot.docs) {
        allResults.add(doc);
      }
    } catch (e) {
      print("Error searching by phone: $e");
    }

    // Convert to list and process results
    List<DocumentSnapshot> resultsList = allResults.toList();
    if (resultsList.isNotEmpty) {
      phoneOrderPages = [resultsList];
      phoneOrderCurrentPageIndex = 0;
      phoneOrderLastDocument = resultsList.last;
      _processFetchedPhoneOrders(resultsList, startSerial: 1);
      phoneOrderDocCount = resultsList.length;
    } else {
      adminPhoneOrdersList.clear();
      filterAdminPhoneOrdersList.clear();
      phoneOrderDocCount = 0;
      notifyListeners();
    }
  }

  ///commented on 15/10/2025 fro above new changed function
  // Future<void> addStaffDetails(BuildContext context) async {
  //   try {
  //     isStaffLoading = true;
  //     notifyListeners();
  //     // Upload image first
  //     staffImageUrl = await uploadStaffImageToFirebase();
  //     String staffId = DateTime.now().millisecondsSinceEpoch.toString();
  //     String stockId = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //     // Get region ID
  //     String regionId = '';
  //     for (RegionModel region in regionModelList) {
  //       if (region.regionName == _selectedRegion) {
  //         regionId = region.regionId;
  //         break;
  //       }
  //     }
  //
  //     // Get route ID.... and store database to list array.........
  //     List<String> selectedRouteIds = [];
  //     for (String routeNo in _selectedRoutes) {
  //       for (RouteDetails route in routeDetailsList) {
  //         if (route.routeNo == routeNo) {
  //           selectedRouteIds.add(route.routeId);
  //           break;
  //         }
  //       }
  //     }
  //     String joroleId = '';
  //     for (JobRollModel jobroleId in jobRollModelList) {
  //       if (jobroleId.jobRollTitle == _selectedJobRole) {
  //         joroleId = jobroleId.jobRollId;
  //         break;
  //       }
  //     }
  //
  //     Map<String, dynamic> staffDetails = {
  //       "STAFF_JOB_ROLE": _selectedJobRole,
  //       "STAFF_JOB_ROLE_ID": joroleId,
  //       "STAFF_ID": staffId,
  //       "STAFF_EMPLOYEE_ID": staffEmployeeIdController.text,
  //       "STAFF_EMIRATES_ID": staffEmiratesIdController.text,
  //       // "STAFF_REGION_ID": regionId,
  //       // "STAFF_REGION": _selectedRegion,
  //       // "STAFF_REGION_UPPERCASE":
  //       //     _selectedRegion.toUpperCase().replaceAll(' ', '_'),
  //       "STAFF_NAME": staffNameController.text,
  //       "STAFF_PASSWORD": staffPasswordController.text,
  //       "STAFF_NAME_LOWERCASE": staffNameController.text.toLowerCase(),
  //       "STAFF_IMAGE": staffImageUrl,
  //       "STAFF_IMAGE_BASE64": base64CompressedStaffImage,
  //       "STAFF_PHONE_NUMBER": staffPhoneNumberController.text,
  //       "STAFF_WHATSAPP_NUMBER": staffWhatsappController.text,
  //       // "STAFF_ROUTE": _selectedRoutes,
  //       // "STAFF_ROUTE_LOWERCASE":
  //       //     _selectedRoutes.map((route) => route.toLowerCase()).toList(),
  //       // "STAFF_ROUTE_ID": selectedRouteIds,
  //       "CREDIT_LIMIT": 1000,
  //       "ACTIVE_CUSTOMER": "YES",
  //       "ADDED_BY": '',
  //       "ADDED_TIME": DateTime.now(),
  //       "STATUS": "ACTIVE",
  //     };
  //     if (_selectedJobRole == "Salesman") {
  //       staffDetails["SECTION"] = selectedSection;
  //     }
  //     String filledBottleId = "";
  //     String emptyBottleId = "";
  //     final QuerySnapshot<Map<String, dynamic>> productsSnapshot =
  //         await db.collection("PRODUCTS").get();
  //
  //     for (var doc in productsSnapshot.docs) {
  //       final productMap = doc.data();
  //       if (productMap["PRODUCT_NAME"] == "Filled Five Gallon Bottle") {
  //         filledBottleId = productMap["PRODUCT_ID"];
  //       }
  //       if (productMap["PRODUCT_NAME"] == "Empty Five Gallon Bottle") {
  //         emptyBottleId = productMap["PRODUCT_ID"];
  //       }
  //     }
  //     Map<String, dynamic> stockData = {
  //       "TYPE": _selectedJobRole,
  //       "REGION_NAME": _selectedRegion,
  //       "REGION_ID": regionId,
  //       "ROUTE": _selectedRoutes,
  //       "ROUTE_ID": selectedRouteIds,
  //       "TYPE_NAME": staffNameController.text,
  //       "TYPE_ID": staffId,
  //       "FILLED_FIVE_GALLON_BOTTLE_STOCK": 0,
  //       "EMPTY_FIVE_GALLON_BOTTLE_STOCK": 0,
  //       "FILLED_FIVE_GALLON_BOTTLE_ID": filledBottleId,
  //       "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyBottleId,
  //       "TOTAL_FILLED_STOCK": 0,
  //     };
  //
  //     print(staffId + ' FKJERFMKERJF ');
  //
  //     db.collection("STOCKS").doc(staffId).set(stockData);
  //     await db
  //         .collection("STAFF_DETAILS")
  //         .doc(staffId)
  //         .set(staffDetails, SetOptions(merge: true));
  //
  //     final QuerySnapshot<Map<String, dynamic>> snapshot =
  //         await db.collection("PRODUCTS").get();
  //     if (snapshot.docs.isNotEmpty) {
  //       for (var element in snapshot.docs) {
  //         final productMap = element.data();
  //         await db
  //             .collection("STOCKS")
  //             .doc(staffId)
  //             .collection("PRODUCTS")
  //             .doc(productMap["PRODUCT_ID"])
  //             .set({
  //           "PRODUCT_ID": productMap["PRODUCT_ID"],
  //           "LAST_UPDATE": DateTime.now(),
  //           "NAME": productMap["PRODUCT_NAME"],
  //           "PRODUCT_CATEGORY_ID": productMap["PRODUCT_CATEGORY_ID"],
  //           "PRODUCT_CATEGORY_NAME": productMap["PRODUCT_CATEGORY_NAME"],
  //           "PRODUCT_IMAGE": productMap["PRODUCT_IMAGE"],
  //           "PRODUCT_IMAGE_BASE64": productMap["PRODUCT_IMAGE_BASE64"],
  //           "STOCK": 0,
  //           "MINIMUM_STOCK": 0,
  //           "TOTAL_STOCK": 0,
  //         }, SetOptions(merge: true));
  //       }
  //     }
  //
  //     print("Staff details added successfully");
  //
  //     await fetchStaffDetails();
  //
  //     isStaffLoading = false;
  //     notifyListeners();
  //   } catch (e) {
  //     print("Error adding staff details: $e");
  //   }
  // }

  Future<String?> checkEmpIdExists(String empId) async {
    final firestore = db.collection('STAFF_DETAILS');

    final result = await firestore
        .where('STAFF_EMPLOYEE_ID', isEqualTo: empId)
        .limit(1)
        .get();

    final bool empIdExists = result.docs.isNotEmpty;

    if (empIdExists) {
      return "Employee id already exists";
    } else {
      return null;
    }
  }

  Future<String?> checkPhoneExists(String phoneNumber) async {
    final firestore = db.collection('STAFF_DETAILS');

    final result = await firestore
        .where('STAFF_PHONE_NUMBER', isEqualTo: phoneNumber)
        .get();

    final bool phoneExists = result.docs.isNotEmpty;

    if (phoneExists) {
      return "Phone number already exists";
    } else {
      return null;
    }
  }

  // image picker for staff.........

  Uint8List? selectedStaffImage;
  String? staffImageUrl;

  String base64CompressedStaffImage = "";
  bool isCompressingImage = false;

  Future<void> pickStaffImageexist(BuildContext context) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png'],
        allowMultiple: false,
      );

      if (result != null && result.files.first.bytes != null) {
        String? extension = result.files.first.extension?.toLowerCase();

        print('$extension FKERJERKF');

        if (extension == 'jpg' || extension == 'jpeg' || extension == 'png') {
          Uint8List originalBytes =
              Uint8List.fromList(result.files.first.bytes!);

          img.Image? image = img.decodeImage(originalBytes);

          if (image != null) {
            img.Image processedImage;

            if (extension == 'png') {
              img.Image whiteBackground = img.Image(
                width: image.width,
                height: image.height,
              );

              img.fill(whiteBackground, color: img.ColorRgb8(255, 255, 255));

              img.compositeImage(whiteBackground, image);

              processedImage = img.copyResize(whiteBackground, width: 512);
              print('PNG converted to JPEG with white background successfully');
            } else {
              processedImage = img.copyResize(image, width: 512);
              print('Image resized without conversion');
            }

            selectedStaffImage = Uint8List.fromList(
              img.encodeJpg(processedImage, quality: 70),
            );

            base64CompressedStaffImage = base64Encode(selectedStaffImage!);
            print(
                'Base64 encoded: ${base64CompressedStaffImage.substring(0, 50)}...');

            log('$base64CompressedStaffImage MFKRMFKRFM');
          }
          notifyListeners();
        } else {
          print("Invalid image format. Please select JPG or PNG files only");
          // Show error message to user
        }
      }
    } catch (e) {
      print("Error picking staff image: $e");
    }
  }

  Future<void> pickStaffImage(BuildContext context) async {
    try {
      final res = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png'],
        allowMultiple: false,
        withData: true,
      );

      if (res == null || res.files.first.bytes == null) return;

      final bytes = res.files.first.bytes!;
      final ext = (res.files.first.extension ?? '').toLowerCase();

      selectedStaffImage = bytes;
      isCompressingImage = true;
      notifyListeners();

      final compressed = await _resizeWithUiCodec(bytes, targetWidth: 512);

      selectedStaffImage = compressed;
      base64CompressedStaffImage = base64Encode(compressed);
      isCompressingImage = false;
      notifyListeners();
    } catch (e, st) {
      isCompressingImage = false;
      notifyListeners();
      debugPrint("pickStaffImage error: $e\n$st");
    }
  }

  Future<Uint8List> _resizeWithUiCodec(
    Uint8List inputBytes, {
    int? targetWidth,
    int? targetHeight,
    bool paintWhiteBgIfTransparent = false,
  }) async {
    // Create codec with target size (one of width/height is enough; it keeps aspect ratio)
    final codec = await ui.instantiateImageCodec(
      inputBytes,
      targetWidth: targetWidth,
      targetHeight: targetHeight,
    );

    final frame = await codec.getNextFrame();
    final ui.Image img = frame.image;

    // If you need to flatten transparency to white (PNG -> "JPEG-like"):
    if (paintWhiteBgIfTransparent) {
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      final paint = Paint();

      // white background
      final rect =
          Rect.fromLTWH(0, 0, img.width.toDouble(), img.height.toDouble());
      canvas.drawRect(rect, Paint()..color = const ui.Color(0xFFFFFFFF));
      // draw the image on top
      canvas.drawImage(img, Offset.zero, paint);

      final ui.Image noAlphaImage =
          await recorder.endRecording().toImage(img.width, img.height);

      final byteData =
          await noAlphaImage.toByteData(format: ui.ImageByteFormat.png);
      return byteData!.buffer.asUint8List();
    }

    // Return PNG bytes (Flutter can't encode JPEG natively)
    final byteData = await img.toByteData(format: ui.ImageByteFormat.png);
    return byteData!.buffer.asUint8List();
  }

  // Upload Staff Image to Firebase
  Future<String> uploadStaffImageToFirebase() async {
    try {
      // ✅ If no image selected, just return empty string
      if (selectedStaffImage == null) {
        print("ℹ️ No staff image selected — skipping upload.");
        return "";
      }

      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      SettableMetadata metadata = SettableMetadata(contentType: 'image/jpeg');
      Reference ref =
          FirebaseStorage.instance.ref().child("staff/$fileName.jpg");

      UploadTask uploadTask = ref.putData(selectedStaffImage!, metadata);
      TaskSnapshot taskSnapshot = await uploadTask;
      String imageUrl = await taskSnapshot.ref.getDownloadURL();

      return imageUrl;
    } catch (e) {
      print("❌ Error uploading staff image: $e");
      return ""; // ✅ Return empty string if any issue (don’t throw)
    }
  }

  // Update Staff Image
  // Future<void> updateStaffImage(String staffId) async {
  //   try {
  //     if (selectedStaffImage == null) {
  //       print("No new image selected");
  //       return;
  //     }
  //
  //     DocumentSnapshot staffDoc =
  //     await db.collection("STAFF_DETAILS").doc(staffId).get();
  //     if (staffDoc.exists) {
  //       String? oldImageUrl = staffDoc["STAFF_IMAGE"];
  //       if (oldImageUrl != null && oldImageUrl.isNotEmpty) {
  //         await FirebaseStorage.instance.refFromURL(oldImageUrl).delete();
  //       }
  //     }
  //     print(staffImageUrl);
  //     print("cwdeecfe");
  //
  //     String fileName = DateTime
  //         .now()
  //         .millisecondsSinceEpoch
  //         .toString();
  //     Reference ref =
  //     FirebaseStorage.instance.ref().child("staff/$fileName.jpg");
  //
  //     UploadTask uploadTask = ref.putData(
  //         selectedStaffImage!, SettableMetadata(contentType: 'image/jpeg'));
  //     TaskSnapshot taskSnapshot = await uploadTask;
  //     String newImageUrl = await taskSnapshot.ref.getDownloadURL();
  //
  //     await db.collection("STAFF_DETAILS").doc(staffId).update({
  //       "STAFF_IMAGE": newImageUrl,
  //     });
  //
  //     selectedStaffImage = null;
  //     notifyListeners();
  //
  //     print("Staff image updated successfully!");
  //   } catch (e) {
  //     print("Error updating staff image: $e");
  //   }
  // }

  Future<void> updateStaffImage(String staffId) async {
    try {
      // Get existing staff document first
      DocumentSnapshot staffDoc =
          await db.collection("STAFF_DETAILS").doc(staffId).get();

      if (!staffDoc.exists) {
        print("Staff document not found");
        return;
      }

      String? existingImageUrl = staffDoc["STAFF_IMAGE"];

      // If no new image is selected, preserve the existing image URL
      if (selectedStaffImage == null) {
        print("No new image selected, keeping existing image");
        staffImageUrl = existingImageUrl; // Preserve existing image URL
        notifyListeners();
        return;
      }

      // If there's a new image selected, proceed with upload
      // Delete old image if it exists
      if (existingImageUrl != null && existingImageUrl.isNotEmpty) {
        try {
          await FirebaseStorage.instance.refFromURL(existingImageUrl).delete();
          print("Old image deleted successfully");
        } catch (e) {
          print("Error deleting old image: $e");
          // Continue with upload even if deletion fails
        }
      }

      print("Uploading new image...");

      // Upload new image
      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference ref =
          FirebaseStorage.instance.ref().child("staff/$fileName.jpg");

      UploadTask uploadTask = ref.putData(
          selectedStaffImage!, SettableMetadata(contentType: 'image/jpeg'));

      TaskSnapshot taskSnapshot = await uploadTask;
      String newImageUrl = await taskSnapshot.ref.getDownloadURL();

      // Update Firestore with new image URL
      await db.collection("STAFF_DETAILS").doc(staffId).update({
        "STAFF_IMAGE": newImageUrl,
      });

      // Update local variables
      staffImageUrl = newImageUrl;
      selectedStaffImage = null;
      notifyListeners();

      print("Staff image updated successfully!");
    } catch (e) {
      print("Error updating staff image: $e");
    }
  }

// Additional helper method to load existing image when editing
  Future<void> loadExistingStaffImage(String staffId) async {
    try {
      DocumentSnapshot staffDoc =
          await db.collection("STAFF_DETAILS").doc(staffId).get();

      if (staffDoc.exists) {
        staffImageUrl = staffDoc["STAFF_IMAGE"];
        notifyListeners();
      }
    } catch (e) {
      print("Error loading existing staff image: $e");
    }
  }

  // select Route .............

  String _selectedRouteNo = '';
  bool _isEditable = false;

  String get selectedRouteNo => _selectedRouteNo;

  bool get isEditable => _isEditable;

  // store firebase to list.............
  List<String> _selectedRoutes = [];

  List<String> get selectedRoutes => _selectedRoutes;

  void updateRoutes(List<String> newRoutes) {
    _selectedRoutes = newRoutes;
    notifyListeners();
  }

  void updateRoute(String newRoute) {
    _selectedRouteNo = newRoute;
    notifyListeners();
  }

  String? selectedNewRouteforCustomerlist;

  void filterCustomersByRoute(String? newRoute) {
    selectedNewRouteforCustomerlist = newRoute;
    if (newRoute == null || newRoute.isEmpty) {
      _filteredCustomers = _customersList;
    } else {
      _filteredCustomers = _customersList
          .where((customer) => customer.routeNumber == newRoute)
          .toList();
    }

    notifyListeners();
  }

  void setSelectedRoute(String route) {
    _selectedRouteNo = route;
    notifyListeners();
  }

  void toggleEditMode(bool value) {
    _isEditable = value;
    notifyListeners();
  }

  // region selection Function...........

  bool _regionEditable = true;
  bool _showAllStaff = true;

  String _selectedRouteNoPhoneOrder = '';

  String get selectedRouteNoPhoneOrder => _selectedRouteNoPhoneOrder;

  void setSelectedRouteForPhoneOrder(String route) {
    _selectedRouteNoPhoneOrder = route;
    // filterPhoneOrdersByCityAndStatus();
    notifyListeners();
  }

  bool get regionEditable => _regionEditable;

  bool get showAllStaff => _showAllStaff;

  void updateRegion(String newRegion, BuildContext context) {
    _selectedRegion = newRegion;
    _showAllStaff = false;

    // Clear routes
    _selectedRoutes = [];

    updateRegionForAddCustomer(newRegion);

    notifyListeners();
  }

  //for pass the region to detail page......
  String detailsPageRegion = '';

  void setDetailsPageRegion(String region) {
    detailsPageRegion = region;
    notifyListeners();
  }

  // JobRole selection Function...........

  String _selectedJobRole = '';
  bool _jobRoleEditable = true;
  bool _showAllStaffJobrole = true;

  String get selectedJobRole => _selectedJobRole;

  bool get jobRoleEditable => _jobRoleEditable;

  bool get showAllStaffJobRole => _showAllStaffJobrole;

  void updateJobRole(String newJobRole) {
    if (_jobRoleEditable) {
      _selectedJobRole = newJobRole;
      _showAllStaffJobrole = false;
      print("Updated Job Role: $_selectedJobRole");
      showSectionDropdown = (newJobRole == "Salesman");
      notifyListeners();
    }
  }

  // Get Staff Details.............

  List<StaffDetailsClass> addStaffDetailsList = [];
  List<StaffDetailsClass> filteredStaffList = [];
  List<StaffDetailsClass> phoneOrderStaffList =
      []; // Separate list for phone orders

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // Future<void> getStaffDetails() async {
  //   try {
  //     _isLoading = true;
  //     notifyListeners();
  //
  //     addStaffDetailsList.clear();
  //     _filteredStaffList.clear();
  //
  //     var datas = await db
  //         .collection("STAFF_DETAILS")
  //         .orderBy("ADDED_TIME", descending: true)
  //         .get();
  //
  //     if (datas.docs.isNotEmpty) {
  //       for (var element in datas.docs) {
  //         Map<String, dynamic> map = element.data();
  //
  //         List<String> routes = [];
  //         List<String> routeIds = [];
  //
  //         if (map["STAFF_ROUTE"] is List) {
  //           routes = List<String>.from(map["STAFF_ROUTE"]);
  //         } else if (map["STAFF_ROUTE"] != null) {
  //           routes = [map["STAFF_ROUTE"].toString()];
  //         }
  //
  //         if (map["STAFF_ROUTE_ID"] is List) {
  //           routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
  //         } else if (map["STAFF_ROUTE_ID"] != null) {
  //           routeIds = [map["STAFF_ROUTE_ID"].toString()];
  //         }
  //         String addedDate = '';
  //         if (map['ADDED_TIME'] != null) {
  //           if (map['ADDED_TIME'] is Timestamp) {
  //             addedDate = DateFormat('dd-MM-yyyy').format(
  //                 (map['ADDED_TIME'] as Timestamp).toDate());
  //           } else if (map['ADDED_TIME'] is String) {
  //             addedDate = map['ADDED_TIME'];
  //           }
  //         }
  //         String vacationFrom = '';
  //         String vacationTo = '';
  //
  //         if (map['VACATION_FROM'] != null && map['VACATION_FROM'] is Timestamp) {
  //           vacationFrom = DateFormat('dd-MM-yyyy').format((map['VACATION_FROM'] as Timestamp).toDate());
  //         }
  //
  //         if (map['VACATION_TO'] != null && map['VACATION_TO'] is Timestamp) {
  //           vacationTo = DateFormat('dd-MM-yyyy').format((map['VACATION_TO'] as Timestamp).toDate());
  //         }
  //         String region = '';
  //         if (map['STAFF_REGION'] != null && map['STAFF_REGION'].toString().isNotEmpty) {
  //           region = map['STAFF_REGION'].toString();
  //         } else {
  //           region = "Al Ain"; // default value if null or empty
  //         }
  //         String regionId = '';
  //         if (map['STAFF_REGION_ID'] != null && map['STAFF_REGION_ID'].toString().isNotEmpty) {
  //           region = map['STAFF_REGION_ID'].toString();
  //         } else {
  //           region = "Al Ain"; // default value if null or empty
  //         }
  //         final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
  //
  //
  //
  //         StaffDetailsClass staff = StaffDetailsClass(
  //           map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
  //           map['SECTION'] ?? '',
  //           map['TRANSFER_TO_ROUTE_ID'] ?? '',
  //           map["STAFF_JOB_ROLE"]?.toString() ?? '',
  //           map["STAFF_ID"]?.toString() ?? '',
  //           map["STAFF_REGION"]?.toString() ?? '',
  //           map["STAFF_REGION_ID"]?.toString() ?? '',
  //           map["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
  //           map["STAFF_EMIRATES_ID"]?.toString() ?? '',
  //           map["STAFF_NAME"]?.toString() ?? '',
  //           map["STAFF_IMAGE_BASE64"]?.toString() ?? '',
  //           map["STAFF_PHONE_NUMBER"]?.toString() ?? '',
  //           map["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
  //           map["STAFF_LATITUDE"]?.toString() ?? '',
  //           map["STAFF_LONGITUDE"]?.toString() ?? '',
  //           routes,
  //           routeIds,
  //           map["ACTIVE_CUSTOMER"]?.toString() ?? '',
  //           map['VACATION_STATUS'] ?? '',
  //           addedDate,
  //           vacationFrom,
  //         vacationTo,
  //           isDeactivated: map["ACTIVE_CUSTOMER"]?.toString() == "NO",
  //           map['CREDIT_LIMIT'] ?? 0,
  //         );
  //
  //         addStaffDetailsList.add(staff);
  //
  //         // for salesManager app .......
  //         // if (staff.staffJobRole == "Sales Executive") {
  //         //   salesExecutiveList.add(staff);
  //         // }
  //       }
  //
  //       // Initialize filtered list with all staff
  //       _filteredStaffList = List.from(addStaffDetailsList);
  //       print(_filteredStaffList.length.toString()+"filteredStaffList length");
  //     } else {
  //       print("No staff records found in Firebase");
  //     }
  //   } catch (e) {
  //     print("Error fetching staff details: $e");
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }
  List<List<DocumentSnapshot>> staffPages = [];
  int staffCurrentPageIndex = 0;
  DocumentSnapshot? staffLastDocument;

  int _totalStaffDocCount = 0;

  int get totalStaffDocCount => _totalStaffDocCount;
  int staffDocCount = 0;
  final int staffPageSize = 100;

  /// new functionality
  // Add these properties to your class
  Map<String, int> staffRoleCounts = {};
  Map<String, int> regionCount = {};
  List<String> availableStaffRoles = [];
  List<String> availableRegions = [];
  String selectedStaffRole = 'All';
  String selectedRegionIds = '';

  // Per-role filter presets for staff list
  final Map<String, String> _roleRegionMap = {};
  final Map<String, String> _roleStatusMap = {};

  // Helper methods for per-role presets
  String _getRegionForRole(String role) => _roleRegionMap[role] ?? 'All';
  String _getStatusForRole(String role) => _roleStatusMap[role] ?? 'Active';

  // Add this method to your AdminProvider class
  // Add this method to your AdminProvider class
  int getRegionCountWithRoleFilter(String regionId) {
    // Filter staff by both region and current staff role selection
    return filteredStaffList.where((staff) {
      bool matchesRegion = staff.staffRegion == getRegionNameById(regionId);
      bool matchesRole =
          selectedStaffRole == 'All' || staff.staffJobRole == selectedStaffRole;
      return matchesRegion && matchesRole;
    }).length;
  }

// Helper method to get region name by ID (if you don't have it already)
  String getRegionNameById(String regionId) {
    try {
      final region = regionModelList.firstWhere(
        (region) => region.regionId == regionId,
      );
      return region.regionName;
    } catch (e) {
      return ''; // Return empty string if region not found
    }
  }

// Update your getCurrentFilteredStaffCount method
//   int getCurrentFilteredStaffCount() {
//     if (selectedStaffRole == 'All' && selectedRegionIds.isEmpty) {
//       return staffDocCount; // All staff when no filters are applied
//     } else {
//       // Count staff based on both region and role filters
//       return filteredStaffList.where((staff) {
//         bool matchesRegion = selectedRegionIds.isEmpty ||
//             staff.staffRegion == getRegionNameById(selectedRegionIds);
//         bool matchesRole = selectedStaffRole == 'All' ||
//             staff.staffJobRole == selectedStaffRole;
//         return matchesRegion && matchesRole;
//       }).length;
//     }
//   }

  Future<void> fetchStaffDetailsByroute(
      String routename, String staffRole) async {
    print("routename: $routename, staffRole: $staffRole");
    _isLoading = true;
    isStaffLoading = true;
    notifyListeners();

    selectedRoute = routename ?? '';
    selectedStaffRole = staffRole ?? 'All';

    try {
      staffPages.clear();
      staffCurrentPageIndex = 0;
      staffLastDocument = null;

      // Base queries
      Query baseQuery = db
          .collection("STAFF_DETAILS")
          .orderBy("ADDED_TIME", descending: true);
      Query countQuery = db.collection("STAFF_DETAILS");
      final countSnap = await countQuery.count().get();
      staffDocCount = countSnap.count ?? 0;

      // Apply filters for main query
      if (routename != null && routename.isNotEmpty) {
        baseQuery = baseQuery.where("STAFF_ROUTE", arrayContains: routename);
        countQuery = countQuery.where("STAFF_ROUTE", arrayContains: routename);
      }
      if (staffRole != null && staffRole.isNotEmpty && staffRole != "All") {
        baseQuery = baseQuery.where("STAFF_JOB_ROLE", isEqualTo: staffRole);
        countQuery = countQuery.where("STAFF_JOB_ROLE", isEqualTo: staffRole);
      }

      print("$routename:routeee");

      // Get filtered count
      // final countSnap = await countQuery.count().get();
      // staffDocCount = countSnap.count ?? 0;

      // Fetch counts for all filter combinations
      await _fetchAllFilterCounts();

      // Get paginated data
      final snapshot = await baseQuery.limit(staffPageSize).get();

      if (snapshot.docs.isNotEmpty) {
        staffPages = [snapshot.docs];
        staffCurrentPageIndex = 0;
        staffLastDocument = snapshot.docs.last;
        await _processStaffDocs(snapshot.docs);
      } else {
        addStaffDetailsList.clear();
        filteredStaffList.clear();
      }
    } catch (e) {
      print("Error fetching staff details: $e");
    } finally {
      _isLoading = false;
      isStaffLoading = false;
      notifyListeners();
    }
  }

  ///fetch staff section
  String selectedStatuss = 'Active';
  void setActiveVaction(String status) {
    // Use filter change handler to persist status per role
    onFilterChanged(newStatus: status);
  }

  int currentPage = 0;
  int totalPages = 0;
  int totalStaffCount = 0;
  // Pagination
  int staffTotalPages = 0;
  List<StaffDetailsClass> staffList = [];

  Map<String, int> statusCounts = {};
  Map<String, int> regionCountss = {};
  // Cache filter counts to avoid repeated queries
  DateTime? _lastCountFetch;
  static const _countCacheDuration = Duration(minutes: 5);
  void clearStaff() {
    selectedRegionId = "All";
    _selectedRegions = "All";
    selectedStatuss = "Active";
    selectedStaffRole = "All";
    // Reset per-role presets
    _roleRegionMap.clear();
    _roleStatusMap.clear();
    _roleRegionMap['All'] = 'All';
    _roleStatusMap['All'] = 'Active';
    // Reset UI state
    _showAllStaff = true;
    _selectedRegion = '';
    notifyListeners();
  }

  /// Initial fetch with optimized count queries
  Future<void> fetchStaffDetails({
    String? regionId,
    String? staffRole,
    String? staffRoute,
    String? status,
  }) async {
    isStaffLoading = true;
    notifyListeners();

    // update selected filters
    selectedRegionId = regionId ?? 'All';
    _selectedRegionName = regionId ?? 'All';
    selectedStaffRole = staffRole ?? 'All';
    _selectedRouteNoForReport = staffRoute ?? '';
    selectedStatuss = status ?? 'Active';

    try {
      // reset pagination
      staffPages.clear();
      staffCurrentPageIndex = 0;
      staffLastDocument = null;

      // base query with filters
      Query baseQuery = db
          .collection("STAFF_DETAILS")
          .orderBy("ADDED_TIME", descending: true);
      baseQuery = _applyFilters(baseQuery);

      // count query should also use filters ✅
      Query countQuery = db.collection("STAFF_DETAILS");
      countQuery = _applyFilters(countQuery);

      // get total count for filtered results ✅
      final snapshotCount =
          await countQuery.count().get(source: AggregateSource.server);
      staffDocCount = snapshotCount.count!;

      // first page
      final snapshot = await baseQuery.limit(staffPageSize).get();
      if (snapshot.docs.isNotEmpty) {
        staffPages = [snapshot.docs];
        staffCurrentPageIndex = 0;
        staffLastDocument = snapshot.docs.last;
        await _processStaffDocs(snapshot.docs);
      } else {
        staffList.clear();
        filteredStaffList.clear();
        addStaffDetailsList.clear(); // Also clear addStaffDetailsList
      }
    } catch (e, st) {
      debugPrint('Error fetching staff: $e\n$st');
    } finally {
      isStaffLoading = false;
      notifyListeners();
    }
  }

  TextEditingController searchStaffController = TextEditingController();
  Query _applyFilters(Query query) {
    print(
        '🔍 Applying filters - Region: $selectedRegionId, Role: $selectedStaffRole, Route: "$selectedRouteNoForReport", Status: $selectedStatuss');

    // 🔹 1. Region Filter (skip only if 'All' or null)
    if (selectedRegionId != null &&
        selectedRegionId!.isNotEmpty &&
        selectedRegionId != 'All') {
      print('🔍 Applying region filter: $selectedRegionId');
      query = query.where("STAFF_REGION", isEqualTo: selectedRegionId);
    }

    // 🔹 2. Staff Role Filter (skip only if 'All' or null)
    if (selectedStaffRole != null &&
        selectedStaffRole!.isNotEmpty &&
        selectedStaffRole != 'All') {
      print('🔍 Applying role filter: $selectedStaffRole');
      query = query.where("STAFF_JOB_ROLE", isEqualTo: selectedStaffRole);
    }

    // 🔹 3. Route Filter (ALWAYS WORKS even if region = All)
    if (selectedRouteNoForReport.trim().isNotEmpty) {
      query = query.where(
        "STAFF_ROUTE",
        arrayContains: selectedRouteNoForReport,
      );
    }

    // 🔹 4. Status Filter (skip only if null or empty)
    if (selectedStatuss != null && selectedStatuss!.isNotEmpty) {
      print('🔍 Applying status filter: $selectedStatuss');
      query = query.where(
        "STATUS",
        isEqualTo: selectedStatuss == 'Active' ? 'ACTIVE' : 'VACATION',
      );
    }

    // 🔹 5. Search Filter (optional)
    final searchText = searchStaffController.text.toLowerCase().trim();
    if (searchText.isNotEmpty) {
      query = query.where("SEARCHABLE_FIELD", arrayContains: searchText);
    }

    return query;
  }

  void staffClear() {
    _selectedIndex = 0;
    searchStaffController.clear();
    fetchStaffDetails();
    notifyListeners();
  }

  Future<void> downloadFilteredStaffReportAsExcel(
      List<StaffDetailsClass> staffListForExcel) async {
    final excel = Excel.createExcel();
    final sheet = excel['Sheet1'];

    // Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
        'Staff Report';

    // // Filters shown in excel
    // sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
    //     .value =
    // 'Region: ${selectedRegionIds.isEmpty ? 'All' : selectedRegionIds.join(", ")}  |  '
    //     'Role: ${selectedStaffRole ?? 'All'}';

    // Headers
    final headers = [
      'SL No',
      'Added Date',
      'Staff Name',
      'Phone',
      'Role',
      'Region',
      'Route No',
      // 'Status',
      // 'Added By'
    ];

    for (var i = 0; i < headers.length; i++) {
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    // Staff Data
    int row = 4;
    int sl = 1;

    for (var staff in staffListForExcel) {
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = sl;

      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = staff.addedDate != null ? staff.addedDate : '';

      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = staff.staffName;

      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = staff.staffPhoneNumber;

      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = staff.staffJobRole;

      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = staff.staffRegion;

      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = staff.staffRoute.join(", ");

      // sheet
      //     .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
      //     .value = staff.;

      // sheet
      //     .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
      //     .value = staff.;

      row++;
      sl++;
    }

    // Save File
    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final blob = html.Blob([
          bytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", "staff_report.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      debugPrint("Excel Error: $e");
    }
  }

  bool _shouldRefreshCounts() {
    if (_lastCountFetch == null) return true;
    return DateTime.now().difference(_lastCountFetch!) > _countCacheDuration;
  }

  Future<void> _fetchAllFilterCountsOptimized() async {
    try {
      // Run all count queries in parallel using Future.wait
      await Future.wait([
        _getRegionCounts(),
        _getStaffRoleCounts(),
        _getTotalCount(),
      ]);

      _lastCountFetch = DateTime.now();
    } catch (e) {
      debugPrint('Error fetching filter counts: $e');
    }
  }

  Future<void> _getTotalCount() async {
    Query query = db.collection("STAFF_DETAILS");
    query = _applyFilters(query);
    final count = await query.count().get();
    staffDocCount = count.count ?? 0;
  }

  Future<void> _getRegionCounts() async {
    try {
      final snapshot = await db.collection("STAFF_DETAILS").get();
      regionCounts.clear();

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        final regionId = data['STAFF_REGION']?.toString() ?? '';
        final role = data['STAFF_JOB_ROLE']?.toString() ?? '';
        final status = data['STATUS']?.toString() ?? '';

        // Only count if document matches currently selected job role and status
        if ((selectedStaffRole == 'All' || role == selectedStaffRole) &&
            (selectedStatuss == 'All' || status == selectedStatuss)) {
          if (regionId.isNotEmpty) {
            regionCounts[regionId] = (regionCounts[regionId] ?? 0) + 1;
          }
        }
      }
    } catch (e) {
      debugPrint('Error in _getRegionCounts: $e');
    }
  }

  Future<void> _getStaffRoleCounts() async {
    try {
      final snapshot = await db.collection("STAFF_DETAILS").get();
      staffRoleCounts.clear();

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        final role = data['STAFF_JOB_ROLE']?.toString() ?? '';
        final region = data['STAFF_REGION']?.toString() ?? '';
        final status = data['STATUS']?.toString() ?? '';

        // Only count if document matches currently selected region and status
        if ((selectedRegionId == 'All' || region == selectedRegionId) &&
            (selectedStatuss == 'All' || status == selectedStatuss)) {
          if (role.isNotEmpty) {
            staffRoleCounts[role] = (staffRoleCounts[role] ?? 0) + 1;
          }
        }
      }
    } catch (e) {
      debugPrint('Error in _getStaffRoleCounts: $e');
    }
  }

  /// Process documents efficiently
  Future<void> _processStaffDocs(List<DocumentSnapshot> docs) async {
    print('🔍 Processing ${docs.length} staff documents');
    staffList = docs.map((doc) {
      final map = doc.data() as Map<String, dynamic>;
      return StaffDetailsClass.fromMap(map);
    }).toList();

    filteredStaffList = List.from(staffList);
    addStaffDetailsList =
        List.from(staffList); // Also populate addStaffDetailsList

    // Debug: Print first 5 staff roles
    print('👤 Staff roles fetched:');
    for (var staff in addStaffDetailsList.take(5)) {
      print('  - ${staff.staffName}: ${staff.staffJobRole}');
    }

    notifyListeners();
  }

  /// Pagination methods
  Future<void> fetchNextStaffPage() async {
    if (staffLastDocument == null) return;

    try {
      Query query = db
          .collection("STAFF_DETAILS")
          .orderBy("ADDED_TIME", descending: true)
          .startAfterDocument(staffLastDocument!)
          .limit(staffPageSize);

      query = _applyFilters(query);

      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        staffPages.add(snapshot.docs);
        staffLastDocument = snapshot.docs.last;
        if (staffCurrentPageIndex == staffPages.length - 1) {
          _processStaffDocs(snapshot.docs);
        }
      }
    } catch (e) {
      debugPrint('Error fetching next page: $e');
    }
  }

  Future<void> fetchStaffAtPage(int pageIndex) async {
    if (pageIndex < 0 || pageIndex >= (staffDocCount / staffPageSize).ceil()) {
      return;
    }

    isStaffLoading = true;
    notifyListeners();

    if (pageIndex < staffPages.length) {
      staffCurrentPageIndex = pageIndex;
      _processStaffDocs(staffPages[pageIndex]);
      isStaffLoading = false;
      notifyListeners();
      return;
    }

    for (int i = staffPages.length; i <= pageIndex; i++) {
      await fetchNextStaffPage();
    }

    if (pageIndex < staffPages.length) {
      staffCurrentPageIndex = pageIndex;
      _processStaffDocs(staffPages[pageIndex]);
    }
    isStaffLoading = false;
    notifyListeners();
  }

  /// Filter change handler
  Future<void> onFilterChanged({
    String? newRegionId,
    String? newStaffRole,
    String? newStatus,
    String? route,
  }) async {
    if (newStaffRole != null) {
      // Switching role: load role-specific region and status presets
      selectedStaffRole = newStaffRole;
      String savedRegion = _getRegionForRole(newStaffRole);
      selectedRegionId = savedRegion;
      _selectedRegionName = savedRegion;
      if (savedRegion == 'All') {
        _showAllStaff = true;
        _selectedRegion = '';
        _selectedRegions = 'All';
      } else {
        _showAllStaff = false;
        _selectedRegion = savedRegion;
        _selectedRegions = savedRegion;
      }
      selectedStatuss = _getStatusForRole(newStaffRole);
      // Update selectedIndex based on status (0=Active, 1=Vacation)
      _selectedIndex = (selectedStatuss == 'Active') ? 0 : 1;
    }

    if (newRegionId != null) {
      selectedRegionId = newRegionId;
      _selectedRegionName = newRegionId;
      _roleRegionMap[selectedStaffRole] = newRegionId;
      if (newRegionId == 'All') {
        _showAllStaff = true;
        _selectedRegion = '';
        _selectedRegions = 'All';
      } else {
        _showAllStaff = false;
        _selectedRegion = newRegionId;
        _selectedRegions = newRegionId;
      }
    }
    if (newStatus != null) {
      selectedStatuss = newStatus;
      _roleStatusMap[selectedStaffRole] = newStatus;
      _selectedIndex = (newStatus == 'Active') ? 0 : 1;
    }

    if (route != null) _selectedRouteNoForReport = route;

    await fetchStaffDetails(
      regionId: selectedRegionId,
      staffRole: selectedStaffRole,
      status: selectedStatuss,
      staffRoute: _selectedRouteNoForReport,
    );
  }

  /// Get counts for UI
  int getRegionCount(String regionId) => regionCounts[regionId] ?? 0;
  int getStaffRoleCount(String role) => staffRoleCounts[role] ?? 0;
  int getStatusCount(String status) => statusCounts[status] ?? 0;
  int getCurrentFilteredStaffCounts() => staffDocCount;

  ///

// Enhanced fetch function with proper counting
//   Future<void> fetchStaffDetails({String? regionId, String? staffRole}) async {
//     _isLoading = true;
//     isStaffLoading = true;
//     notifyListeners();
//
//     selectedRegionIds = regionId ?? '';
//     selectedStaffRole = staffRole ?? 'All';
//
//     try {
//       staffPages.clear();
//       staffCurrentPageIndex = 0;
//       staffLastDocument = null;
//
//       // Base queries
//       Query baseQuery = db
//           .collection("STAFF_DETAILS")
//           .orderBy("ADDED_TIME", descending: true);
//       Query countQuery = db.collection("STAFF_DETAILS");
//       final countSnap = await countQuery.count().get();
//       staffDocCount = countSnap.count ?? 0;
//
//       // Apply filters for main query
//       if (regionId != null && regionId.isNotEmpty) {
//         baseQuery = baseQuery.where("STAFF_REGION_ID", isEqualTo: regionId);
//         countQuery = countQuery.where("STAFF_REGION_ID", isEqualTo: regionId);
//       }
//       if (staffRole != null && staffRole.isNotEmpty && staffRole != "All") {
//         baseQuery = baseQuery.where("STAFF_JOB_ROLE", isEqualTo: staffRole);
//         countQuery = countQuery.where("STAFF_JOB_ROLE", isEqualTo: staffRole);
//       }
//
//       // Get filtered count
//       // final countSnap = await countQuery.count().get();
//       // staffDocCount = countSnap.count ?? 0;
//
//       // Fetch counts for all filter combinations
//       await _fetchAllFilterCounts();
//
//       // Get paginated data
//       final snapshot = await baseQuery.limit(staffPageSize).get();
//
//       if (snapshot.docs.isNotEmpty) {
//         staffPages = [snapshot.docs];
//         staffCurrentPageIndex = 0;
//         staffLastDocument = snapshot.docs.last;
//         await _processStaffDocs(snapshot.docs);
//       } else {
//         addStaffDetailsList.clear();
//         filteredStaffList.clear();
//       }
//     } catch (e) {
//       print("Error fetching staff details: $e");
//     } finally {
//       _isLoading = false;
//       isStaffLoading = false;
//       notifyListeners();
//     }
//   }

// Function to fetch all filter counts

// Function to get available filters (roles and regions)
  Future<void> _getAvailableFilters() async {
    try {
      // Get unique staff roles
      final rolesSnapshot = await db.collection("STAFF_DETAILS").get();
      Set<String> roleSet = {};
      Set<String> regionSet = {};

      for (var doc in rolesSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (data['STAFF_JOB_ROLE'] != null) {
          roleSet.add(data['STAFF_JOB_ROLE'].toString());
        }
        if (data['STAFF_REGION_ID'] != null) {
          regionSet.add(data['STAFF_REGION_ID'].toString());
        }
      }

      availableStaffRoles = roleSet.toList();
      availableRegions = regionSet.toList();
    } catch (e) {
      print("Error getting available filters: $e");
    }
  }

// Enhanced pagination functions that maintain filters
  Future<void> fetchNextStaffPageexist() async {
    print("kkdchdkcjhkjcnjks");
    // isStaffLoading=true;
    notifyListeners();
    if (staffLastDocument == null) return;

    try {
      Query baseQuery = db
          .collection("STAFF_DETAILS")
          .orderBy("ADDED_TIME", descending: true)
          .startAfterDocument(staffLastDocument!)
          .limit(staffPageSize);

      // Apply current filters
      if (selectedRegionIds.isNotEmpty) {
        baseQuery =
            baseQuery.where("STAFF_REGION_ID", isEqualTo: selectedRegionId);
      }
      if (selectedStaffRole != 'All') {
        baseQuery =
            baseQuery.where("STAFF_JOB_ROLE", isEqualTo: selectedStaffRole);
      }

      final snapshot = await baseQuery.get();

      if (snapshot.docs.isNotEmpty) {
        staffPages.add(snapshot.docs);
        staffLastDocument = snapshot.docs.last;
      }
    } catch (e) {
      print("Error fetching next staff page: $e");
    }
  }

  Future<void> downloadFilteredStaffAsExcel() async {
    final excel = Excel.createExcel();
    final sheet = excel['Staff_Report'];

    print("filteredStaffList length: ${filteredStaffList.length}");

    // Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
        'Staff Details Report';

    // Date Generated
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1)).value =
        'Generated on: ${DateFormat('dd/MM/yyyy').format(DateTime.now())}';

    // Header Row
    final headers = [
      'Name',
      'Phone',
      'WhatsApp',
      'Role',
      'Region',
      'Routes',
      'Employee ID',
      'Vacation From',
      'Vacation To',
      'Credit Limit',
      'Added Date',
    ];

    for (var i = 0; i < headers.length; i++) {
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    // Data Rows
    var row = 4;
    for (var staff in filteredStaffList) {
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = staff.staffName;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = staff.staffPhoneNumber;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = staff.staffWhatsappNumber;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = staff.staffJobRole;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = staff.staffRegion;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = staff.staffRoute.join(', ');
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = staff.staffEmployeeId;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = staff.vacationFrom;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = staff.vacationTo;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = staff.creditLimit.toString();
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = staff.addedDate;
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final blob = html.Blob([
          bytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", "staff_report.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {
        // Mobile/Desktop saving logic can be added here
      }
    } catch (e) {
      print("Error exporting Excel: $e");
    }
  }

  /// 17/07/2025
  // Fixed pagination functions
  // Future<void> fetchNextStaffPage() async {
  //   print("Fetching next staff page...");
  //
  //   if (staffLastDocument == null) {
  //     print("No last document, cannot fetch next page");
  //     return;
  //   }
  //
  //   // Set loading state
  //   isStaffLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     Query baseQuery = db
  //         .collection("STAFF_DETAILS")
  //         .orderBy("ADDED_TIME", descending: true)
  //         .startAfterDocument(staffLastDocument!)
  //         .limit(staffPageSize);
  //
  //     // Apply current filters - FIXED: use selectedRegionIds instead of selectedRegionId
  //     if (selectedRegionIds.isNotEmpty) {
  //       baseQuery =
  //           baseQuery.where("STAFF_REGION_ID", isEqualTo: selectedRegionIds);
  //     }
  //     if (selectedStaffRole != 'All') {
  //       baseQuery =
  //           baseQuery.where("STAFF_JOB_ROLE", isEqualTo: selectedStaffRole);
  //     }
  //
  //     final snapshot = await baseQuery.get();
  //     print("Next page fetched: ${snapshot.docs.length} documents");
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       staffPages.add(snapshot.docs);
  //       staffLastDocument = snapshot.docs.last;
  //     } else {
  //       print("No more documents available");
  //     }
  //   } catch (e) {
  //     print("Error fetching next staff page: $e");
  //   } finally {
  //     // FIXED: Reset loading state
  //     isStaffLoading = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> _fetchAllFilterCounts() async {
    try {
      await _getAvailableFilters();

      staffRoleCounts.clear();
      regionCount.clear(); // Make sure this matches your variable declaration

      // Count for "All" staff roles (considering region filter)
      Query allRolesQuery = db.collection("STAFF_DETAILS");
      if (selectedRegionIds.isNotEmpty) {
        allRolesQuery = allRolesQuery.where("STAFF_REGION_ID",
            isEqualTo: selectedRegionIds);
      }
      final allRolesCount = await allRolesQuery.count().get();
      staffRoleCounts['All'] = allRolesCount.count ?? 0;

      // Count for each specific staff role (considering region filter)
      for (String role in availableStaffRoles) {
        if (role == 'All') continue; // Skip 'All' as we already handled it

        Query roleQuery = db
            .collection("STAFF_DETAILS")
            .where("STAFF_JOB_ROLE", isEqualTo: role);
        if (selectedRegionIds.isNotEmpty) {
          roleQuery =
              roleQuery.where("STAFF_REGION_ID", isEqualTo: selectedRegionIds);
        }
        final roleCount = await roleQuery.count().get();
        staffRoleCounts[role] = roleCount.count ?? 0;
      }

      // Count for "All" regions (considering staff role filter)
      Query allRegionsQuery = db.collection("STAFF_DETAILS");
      if (selectedStaffRole != 'All') {
        allRegionsQuery = allRegionsQuery.where("STAFF_JOB_ROLE",
            isEqualTo: selectedStaffRole);
      }
      final allRegionsCount = await allRegionsQuery.count().get();
      regionCount['All'] = allRegionsCount.count ?? 0;

      // Count for each specific region (considering staff role filter)
      for (String regionId in availableRegions) {
        Query regionQuery = db
            .collection("STAFF_DETAILS")
            .where("STAFF_REGION_ID", isEqualTo: regionId);
        if (selectedStaffRole != 'All') {
          regionQuery =
              regionQuery.where("STAFF_JOB_ROLE", isEqualTo: selectedStaffRole);
        }
        final regionCountResult = await regionQuery.count().get();
        regionCount[regionId] = regionCountResult.count ?? 0;
      }

      print("Filter counts updated:");
      print("Staff role counts: $staffRoleCounts");
      print("Region counts: $regionCount");
    } catch (e) {
      print("Error fetching filter counts: $e");
    }
  }

  ///17/07/2025
  int getTotalStaffCount() {
    return availableStaffRoles
        .map((role) => getStaffRoleCount(role))
        .fold(0, (sum, count) => sum + count);
  }

  /// end

  String _selectedStaffRole = "All";

  // String get selectedStaffRole => _selectedStaffRole;

  void setSelectedStaffRole(String? role) {
    _selectedStaffRole = role ?? "All";
    notifyListeners();
  }

  String _selectedRegionName = "";

  String get selectedRegionName => _selectedRegionName;

  void setSelectedRegion(String? regionName) {
    _selectedRouteNoForReport = "";
    _selectedRegionName = regionName ?? "All";
    notifyListeners();
  }

  // Future<void> fetchStaffDetails({String? regionId, String? staffRole}) async {
  //   _isLoading = true;
  //   notifyListeners();
  //   selectedRegionId = regionId ?? '';
  //   // selectedStaffRole = staffRole;
  //
  //   try {
  //     staffPages.clear();
  //     staffCurrentPageIndex = 0;
  //     staffLastDocument = null;
  //
  //     Query baseQuery = db.collection("STAFF_DETAILS").orderBy("ADDED_TIME", descending: true);
  //     Query countQuery = db.collection("STAFF_DETAILS");
  //
  //     // Apply filters
  //     if (regionId != null && regionId.isNotEmpty) {
  //       baseQuery = baseQuery.where("STAFF_REGION_ID", isEqualTo: regionId);
  //     }
  //     if (staffRole != null && staffRole.isNotEmpty && staffRole != "All") {
  //       baseQuery = baseQuery.where("STAFF_JOB_ROLE", isEqualTo: staffRole);
  //     }
  //
  //     // 🔥 For count: only apply filters if necessary
  //     if ((regionId?.isNotEmpty ?? false) || (staffRole != null && staffRole != "All")) {
  //       if (regionId != null && regionId.isNotEmpty) {
  //         countQuery = countQuery.where("STAFF_REGION_ID", isEqualTo: regionId);
  //       }
  //       if (staffRole != null && staffRole.isNotEmpty && staffRole != "All") {
  //         countQuery = countQuery.where("STAFF_JOB_ROLE", isEqualTo: staffRole);
  //       }
  //     }
  //
  //     final countSnap = await countQuery.count().get();
  //     staffDocCount = countSnap.count ?? 0;
  //
  //     // For role tabs
  //     _totalStaffDocCount = await db.collection("STAFF_DETAILS").count().get().then((snap) => snap.count ?? 0);
  //
  //     final snapshot = await baseQuery.limit(staffPageSize).get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       staffPages = [snapshot.docs];
  //       staffCurrentPageIndex = 0;
  //       staffLastDocument = snapshot.docs.last;
  //       await _processStaffDocs(snapshot.docs);
  //     } else {
  //       addStaffDetailsList.clear();
  //       filteredStaffList.clear();
  //     }
  //   } catch (e) {
  //     print("Error fetching staff details: $e");
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }
  ///

  // Future<void> fetchNextStaffPage({String? regionId, String? staffRole}) async {
  //   if (staffLastDocument == null) return;
  //
  //   try {
  //     Query baseQuery = db.collection("STAFF_DETAILS")
  //         .orderBy("ADDED_TIME", descending: true)
  //         .startAfterDocument(staffLastDocument!)
  //         .limit(staffPageSize);
  //
  //     if (regionId != null && regionId.isNotEmpty) {
  //       baseQuery = baseQuery.where("STAFF_REGION_ID", isEqualTo: regionId);
  //     }
  //     if (staffRole != null && staffRole != 'All') {
  //       baseQuery = baseQuery.where("STAFF_JOB_ROLE", isEqualTo: staffRole);
  //     }
  //
  //     final snapshot = await baseQuery.get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       staffPages.add(snapshot.docs);
  //       staffLastDocument = snapshot.docs.last;
  //     }
  //   } catch (e) {
  //     print("Error fetching next staff page: $e");
  //   }
  // }
  ///

  // Future<void> fetchStaffPageAt(int pageIndex, {String? regionId, String? staffRole}) async {
  //   if (pageIndex < 0 || pageIndex >= getTotalStaffPages()) return;
  //
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     if (pageIndex < staffPages.length) {
  //       staffCurrentPageIndex = pageIndex;
  //       await _processStaffDocs(staffPages[pageIndex]);
  //     } else {
  //       while (staffPages.length <= pageIndex && staffLastDocument != null) {
  //         await fetchNextStaffPage(regionId: regionId, staffRole: staffRole);
  //         if (staffPages.isNotEmpty && staffPages.last.isEmpty) break;
  //       }
  //
  //       if (pageIndex < staffPages.length) {
  //         staffCurrentPageIndex = pageIndex;
  //         await _processStaffDocs(staffPages[pageIndex]);
  //       }
  //     }
  //   } catch (e) {
  //     print("Error paging staff: $e");
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }
  ///

  // Employee Tab...........
  String? _selectedEmployee = "All"; // default

  String? get selectedEmployee => _selectedEmployee;

  void setSelectedEmployee(String? role) {
    _selectedEmployee = role;
    notifyListeners();
  }

  // Deleted Staffss...........

  Future<void> deletedStaffs(String stafId, BuildContext context) async {
    var staffData = await db.collection("STAFF_DETAILS").doc(stafId).get();

    if (staffData.exists) {
      Map<String, dynamic> staffs = staffData.data()!;

      await db.collection("DELETED_STAFFS").doc(stafId).set({
        ...staffs,
        "DELETED_BY": "",
        "DELETED_TIME": DateTime.now(),
      });

      int index = filteredStaffList.indexWhere((b) => b.staffId == stafId);
      if (index != -1) {
        filteredStaffList.removeAt(index);
        notifyListeners();
      }

      await db.collection("STAFF_DETAILS").doc(stafId).delete();

      await fetchStaffDetails();
      notifyListeners();
    }
  }

  // Staff List Filtter Based On Region Selection..............
  void clearRegionSelection() {
    _selectedRegion = '';
    notifyListeners();
  }

  // List<StaffDetailsClass> get filteredStaffList => _filteredStaffList;
  void resetFilters() {
    filteredStaffList = List.from(addStaffDetailsList);
    _selectedIndex = -1; // Reset selected index
    notifyListeners();
  }

  void filterStaffList(String? region, BuildContext context) {
    if (region == null) return;

    final dashProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    final selectedRole = dashProvider.selectedEmployee;

    if (region == 'All') {
      _showAllStaff = true;
      clearRegionSelection(); // Clear region selection when 'All' press......
      // Filter by selected job role  any
      if (selectedRole != null && selectedRole != 'All') {
        filteredStaffList = addStaffDetailsList
            .where((staff) => staff.staffJobRole == selectedRole)
            .toList();
      } else {
        filteredStaffList = List.from(addStaffDetailsList);
      }
    } else {
      _showAllStaff = false;
      _selectedRegion = region;

      // Filter by both region and selected job role  any
      if (selectedRole != null && selectedRole != 'All') {
        filteredStaffList = addStaffDetailsList
            .where((staff) =>
                staff.staffRegion == region &&
                staff.staffJobRole == selectedRole)
            .toList();
      } else {
        filteredStaffList = addStaffDetailsList
            .where((staff) => staff.staffRegion == region)
            .toList();
      }
    }

    notifyListeners();
  }

  void updateFilteredStaffListByRole(String role, String? region) {
    if (region != null && region.isNotEmpty && region != 'All') {
      filteredStaffList = addStaffDetailsList
          .where((staff) =>
              staff.staffJobRole == role && staff.staffRegion == region)
          .toList();
    } else {
      filteredStaffList = addStaffDetailsList
          .where((staff) => staff.staffJobRole == role)
          .toList();
    }
    notifyListeners();
  }

  List<DsrClearanceRequestsModelForAdmin> dsrClearanceRequestsListAdmin = [];
  List<DsrClearanceRequestsModelForAdmin> filterDsrClearanceRequestsListAdmin =
      [];
  int selectedStatusIndex = 0;
  String selectedDsrStatus = "REQUESTED";

  void setSelectedStatus(String status) {
    dsrClearanceDocCount = 0;
    selectedDsrStatus = status;
    notifyListeners();
  }

  List<StatusFilterItem> statusItems = [
    StatusFilterItem(name: "REQUESTED", count: 0),
    StatusFilterItem(name: "DSR_CLEARED", count: 0),
  ];

  int totalDsrCount = 0;
  String selectedRegionForDSR = "All";
  String selectedRegionNameForDSR = "All";
  void setSelectedRegionForDSR(String region) {
    routeNumberController.clear();
    selectedRegionForDSR = region;
    _selectedLocationForPhoneOrder = 'All';
    notifyListeners();
  }

  void setSelectedRegionNameForDSR(String name) {
    selectedRegionNameForDSR = name;
    notifyListeners();
  }

  // Location filter for phone orders
  String _selectedLocationForPhoneOrder = 'All';
  String get selectedLocationForPhoneOrder => _selectedLocationForPhoneOrder;
  void setSelectedLocationForPhoneOrder(String location) {
    _selectedLocationForPhoneOrder = location;
    notifyListeners();
  }

  bool isDSRLoading = false;

  ///dsr clearence

  int dsrClearancePageSize = 10;
  int dsrClearanceCurrentPageIndex = 0;
  int dsrClearanceTotalPages = 0;
  int dsrClearanceDocCount = 0;

  bool isLoadingDsrClearance = false;
  bool isUsingAlgoliaForDsrClearance = false;

  TextEditingController dsrClearanceSearchQuery = TextEditingController();

  void _processFetchedDataForDsrClearance(
      List<DsrClearanceRequestsModelForAdmin> results) {
    dsrClearanceRequestsListAdmin = results;
    filterDsrClearanceRequestsListAdmin =
        List<DsrClearanceRequestsModelForAdmin>.from(results);
    notifyListeners();
  }

  bool hasActiveDsrClearanceFilters({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      statusQuery,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  Future<void> fetchInitialDsrClearance({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingDsrClearance = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveDsrClearanceFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingAlgoliaForDsrClearance = false;

        dsrClearanceRequestsListAdmin.clear();
        filterDsrClearanceRequestsListAdmin.clear();
        selectedDsrListIndex.clear();
        isEnableSelection = false;
        dsrClearanceCurrentPageIndex = 0;
        dsrClearanceTotalPages = 0;
        dsrClearanceDocCount = 0;
      } else {
        isUsingAlgoliaForDsrClearance = true;
        dsrClearanceCurrentPageIndex = 0;
        selectedDsrListIndex.clear();
        isEnableSelection = false;
        final results = await searchAllDsrClearance(
          queryText: queryText,
          regionQuery: regionQuery,
          statusQuery: statusQuery,
          fromDate: fromDate,
          toDate: toDate,
          page: 0,
        );

        _processFetchedDataForDsrClearance(results);
      }
    } catch (e) {
      print("Error in fetchInitialDsrClearance: $e");
    } finally {
      isLoadingDsrClearance = false;
      notifyListeners();
    }
  }

  Future<void> fetchDsrClearanceAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (!isUsingAlgoliaForDsrClearance) return;

    if (pageIndex < 0 || pageIndex >= dsrClearanceTotalPages) return;

    isLoadingDsrClearance = true;
    notifyListeners();

    try {
      final results = await searchAllDsrClearance(
        page: pageIndex,
        queryText: queryText,
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        fromDate: fromDate,
        toDate: toDate,
      );

      dsrClearanceCurrentPageIndex = pageIndex;

      _processFetchedDataForDsrClearance(results);
    } catch (e) {
      print("Error fetching dsr clearance page: $e");
    } finally {
      isLoadingDsrClearance = false;
      notifyListeners();
    }
  }

  static final SearchClient _dsrClearanceClient = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: '3bcd351950942b0e9a651040b7cb2a11',
  );
  Future<List<DsrClearanceRequestsModelForAdmin>> searchAllDsrClearance({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      final filterableFields = {
        // 'REGION_ID': (regionQuery == null || regionQuery == "Region")
        //     ? null
        //     : regionQuery,
        'STATUS': (statusQuery == null || statusQuery == "Status")
            ? null
            : statusQuery,
      };

      List<String> filtersList = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });
      if (regionQuery != null && regionQuery != "region") {
        if (regionQuery == "All") {
          filtersList.add('REGION_ID:*');
        } else {
          filtersList.add('REGION_ID:"$regionQuery"');
        }
      }

      /// Date Filter
      if (fromDate != null &&
          toDate != null &&
          selectedDsrStatus == "REQUESTED") {
        filtersList.add(
            'REQUEST_ADDED_DATE >= ${fromDate.millisecondsSinceEpoch} AND REQUEST_ADDED_DATE <= ${toDate.millisecondsSinceEpoch}');
      }
      if (fromDate != null &&
          toDate != null &&
          selectedDsrStatus == "DSR_CLEARED") {
        filtersList.add(
            'DSR_CLEAREDDATE >= ${fromDate.millisecondsSinceEpoch} AND DSR_CLEAREDDATE <= ${toDate.millisecondsSinceEpoch}');
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("⚠️ No filters and no queryText — skipping Algolia request.");
        return [];
      }

      final searchParams = SearchForHits(
        indexName: 'dsrclearance',
        query: queryText?.trim() ?? "",
        hitsPerPage: dsrClearancePageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _dsrClearanceClient.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      dsrClearanceDocCount = result['nbHits'] ?? hits.length;
      dsrClearanceTotalPages = result['nbPages'] ?? 1;
      dsrClearanceCurrentPageIndex = result['page'] ?? 0;

      return hits
          .map((hit) => DsrClearanceRequestsModelForAdmin.fromMap(
              Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e) {
      print("Algolia search error dsr clearance: $e");
      return [];
    }
  }

  void clearDsrClearanceFilters() {
    dsrClearanceSearchQuery.clear();
    selectedRegionForDSR = "All";
    selectedRegionNameForDSR = "All";
    _toDate = null;
    _fromDate = null;
    notifyListeners();
  }

  Future<List<DsrClearanceRequestsModelForAdmin>> fetchAllDsrClearanceForExcel({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    List<DsrClearanceRequestsModelForAdmin> allData = [];

    int page = 0;
    bool hasMore = true;

    while (hasMore) {
      final results = await searchAllDsrClearance(
        queryText: queryText,
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        fromDate: fromDate,
        toDate: toDate,
        page: page,
      );

      allData.addAll(results);

      if (results.length < dsrClearancePageSize) {
        hasMore = false;
      } else {
        page++;
      }
    }

    print("Total records fetched for Excel: ${allData.length}");

    return allData;
  }

  Future<void> exportAllDsrClearanceExcel({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    print("Fetching all data for Excel...");

    List<DsrClearanceRequestsModelForAdmin> allData =
        await fetchAllDsrClearanceForExcel(
      queryText: queryText,
      regionQuery: regionQuery,
      statusQuery: statusQuery,
      fromDate: fromDate,
      toDate: toDate,
    );

    await generateDsrClearanceExcel(allData);
  }

  Future<void> generateDsrClearanceExcel(
      List<DsrClearanceRequestsModelForAdmin> list) async {
    var excel = excelLib.Excel.createExcel();
    excelLib.Sheet sheet = excel['Sheet1'];

    /// HEADERS
    List<String> fixedHeaders = [
      'SL',
      'Region',
      'Route',
      'Sales Executive',
      'Executive Remark',
      'Sales Manager',
      'Sales Manager Remark',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Customer Code',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Location',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
    ];

    /// CONVERT DATA TO ROWS
    List<List<String>> convertedRows =
    convertCustomerReportToRows(list);

    List<String> dynamicProducts = convertedRows.first;

    List<List<String>> rows = convertedRows.sublist(1);

    List<String> headers = [
      ...fixedHeaders,
      ...dynamicProducts,
    ];

    /// ADD HEADER
    sheet.appendRow(headers);

    /// HEADER STYLE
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
    /// ADD DATA ROWS
    for (var row in rows) {
      sheet.appendRow(row);
    }

    /// COLUMN WIDTH
    for (int i = 0; i < headers.length; i++) {
      sheet.setColWidth(i, 22);
    }

    /// DOWNLOAD EXCEL
    final bytes = excel.encode();

    if (bytes == null) return;

    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);

    html.AnchorElement(href: url)
      ..setAttribute(
        "download",
        "DSR_Clearance_Report_${DateTime.now().millisecondsSinceEpoch}.xlsx",
      )
      ..click();

    html.Url.revokeObjectUrl(url);
  }

  Future<void> generateDsrClearancePdf(
      List<DsrClearanceRequestsModelForAdmin> list) async {
    final pdf = pw.Document();

    /// HEADERS
    List<String> headers = [
      'SL',
      'Region',
      'Route',
      'Sales Executive',
      'Executive Remark',
      'Sales Manager',
      'Sales Manager Remark',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Product',
      'Quantity'
    ];

    /// DATA ROWS
    List<List<String>> rows = convertCustomerReportToRows(list);

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a3.landscape,
        build: (context) {
          return [
            pw.Text(
              "DSR Clearance Report",
              style: pw.TextStyle(
                fontSize: 18,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Table.fromTextArray(
              headers: headers,
              data: rows,
              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 10,
              ),
              cellStyle: pw.TextStyle(fontSize: 9),
              headerDecoration: pw.BoxDecoration(
                color: PdfColors.grey300,
              ),
              border: pw.TableBorder.all(),
            ),
          ];
        },
      ),
    );

    /// SAVE PDF
    Uint8List bytes = await pdf.save();

    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);

    html.AnchorElement(href: url)
      ..setAttribute(
        "download",
        "DSR_Clearance_Report_${DateTime.now().millisecondsSinceEpoch}.pdf",
      )
      ..click();

    html.Url.revokeObjectUrl(url);
  }

  List<List<String>> convertCustomerReportToRows(
      List<DsrClearanceRequestsModelForAdmin> reports) {
    List<List<String>> rows = [];

    /// GET ALL PRODUCT NAMES
    Set<String> allProducts = {};

    for (var report in reports) {

      if (report.fiveGallonBottle.isNotEmpty) {
        if ((report.fiveGallonBottle["FACILITY"] ?? 0) > 0) {
          allProducts.add("Five Gallon Bottle (Facility)");
        }

        if ((report.fiveGallonBottle["DEPOSIT"] ?? 0) > 0) {
          allProducts.add("Five Gallon Bottle (Deposit)");
        }
      }

      if (report.foc.isNotEmpty) {
        allProducts.add("FOC");
      }

      if (report.mfoc.isNotEmpty) {
        allProducts.add("MFOC");
      }

      report.products.forEach((key, value) {
        allProducts.add(value["NAME"].toString());
      });
    }

    List<String> productHeaders = allProducts.toList();

    int sl = 1;

    for (var report in reports) {

      Map<String, String> productMap = {};

      /// FIVE GALLON
      if (report.fiveGallonBottle.isNotEmpty) {

        if ((report.fiveGallonBottle["FACILITY"] ?? 0) > 0) {
          productMap["Five Gallon Bottle (Facility)"] =
              report.fiveGallonBottle["FACILITY"].toString();
        }

        if ((report.fiveGallonBottle["DEPOSIT"] ?? 0) > 0) {
          productMap["Five Gallon Bottle (Deposit)"] =
              report.fiveGallonBottle["DEPOSIT"].toString();
        }
      }

      /// FOC
      if (report.foc.isNotEmpty) {
        productMap["FOC"] = report.foc;
      }

      /// MFOC
      if (report.mfoc.isNotEmpty) {
        productMap["MFOC"] = report.mfoc;
      }

      /// PRODUCTS
      report.products.forEach((key, value) {
        productMap[value["NAME"].toString()] =
            value["QUANTITY"].toString();
      });

      String serviceDay = report.serviceDay.join(",");

      List<String> row = [
        sl.toString(),
        report.region,
        report.routeNumber,
        report.executiveName,
        report.executiveRemark,
        report.managerName,
        report.managerRemark,
        report.customerCategory,
        report.customerName,
        report.customerId,
        report.customerCode,
        report.customerPhone,
        serviceDay,
        report.dsrBottle.toString(),
        report.location,
        report.buildingName,
        report.buildingNumber,
        report.floor,
        report.roomNumber,
      ];

      /// ADD PRODUCT QUANTITY IN SAME ROW
      for (String product in productHeaders) {
        row.add(productMap[product] ?? "");
      }

      rows.add(row);

      sl++;
    }

    return [productHeaders, ...rows];
  }

  ///

  sendDsrClearanceRequestFromAdmin(
    BuildContext context,
    String docId,
    String customerId,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    String forwardedById = prefs.getString('adminId') ?? 'Unknown';
    String forwardedByName = prefs.getString('adminName') ?? 'Unknown';

    /// 🔹 Get CUSTOMER DATA
    DocumentSnapshot customerDoc =
        await db.collection("CUSTOMERS").doc(customerId).get();

    Map<String, dynamic> updateData = {};

    if (customerDoc.exists) {
      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      /// FOC
      if (customerData.containsKey("APPROVED_FOC_BOTTLES")) {
        updateData["APPROVED_FOC_BOTTLES"] =
            customerData["APPROVED_FOC_BOTTLES"];
      }

      /// MFOC
      if (customerData.containsKey("APPROVED_MARKETING_FOC_BOTTLES")) {
        updateData["APPROVED_MARKETING_FOC_BOTTLES"] =
            customerData["APPROVED_MARKETING_FOC_BOTTLES"];
      }

      /// FIVE GALLON BOTTLE
      if (customerData.containsKey("FIVE_GALLON_BOTTLE")) {
        updateData["FIVE_GALLON_BOTTLE"] = customerData["FIVE_GALLON_BOTTLE"];
      }

      /// PRODUCTS FILTER
      if (customerData.containsKey("PRODUCTS")) {
        Map<String, dynamic> products = customerData["PRODUCTS"];

        Map<String, dynamic> filteredProducts = {};

        products.forEach((key, value) {
          if (value is Map) {
            if (value["CATEGORY"] == "Accessories" &&
                value["PLAN"] == "Facility") {
              filteredProducts[key] = value;
            }
          }
        });

        if (filteredProducts.isNotEmpty) {
          updateData["PRODUCTS"] = filteredProducts;
        }
      }
    }

    /// 🔹 UPDATE DSR CLEARANCE REQUEST
    updateData.addAll({
      "STATUS": "DSR_CLEARED",
      "DSR_CLEARED_BY_ID": forwardedById,
      "DSR_CLEARED_BY_NAME": forwardedByName,
      "DSR_CLEAREDDATE": DateTime.now(),
    });

    await db
        .collection("DSR_CLEARANCE_REQUESTS")
        .doc(docId)
        .set(updateData, SetOptions(merge: true));

    /// UI UPDATE
    dsrClearanceRequestsListAdmin.removeWhere(
      (element) => element.docId == docId,
    );

    notifyListeners();

    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      backgroundColor: Colors.green,
      content: Text("DSR Cleared"),
      duration: Duration(milliseconds: 3000),
    ));
  }

  DateTime? _lastFilterTime;

  List<StaffDetailsClass> getFilteredStaffList(
    List<StaffDetailsClass> staffList,
    bool activeCustomer,
    int selectedIndex,
  ) {
    // Debounce: skip if called within 300ms
    final now = DateTime.now();
    if (_lastFilterTime != null &&
        now.difference(_lastFilterTime!).inMilliseconds < 300) {
      print('Debouncing filter call for index=$selectedIndex, timestamp=$now');
      return filteredStaffList;
    }
    _lastFilterTime = now;
    filteredStaffList.clear();
    print('getFilteredStaffList called: selectedIndex=$selectedIndex, '
        'activeCustomer=$activeCustomer, timestamp=$now, inputListCount=${staffList.length}');

    final newFilteredList = staffList.where((staff) {
      // Handle null values and convert to lowercase for consistent comparison
      String activeCustomerValue = staff.activeCustomer?.toLowerCase() ?? "";
      String vacationCustomerValue =
          staff.vacationCustomer?.toLowerCase() ?? "";

      // Determine statusMatch based on selectedIndex
      bool statusMatch = selectedIndex == 0
          ? activeCustomerValue == "yes" // Active filter
          : selectedIndex == 1
              ? vacationCustomerValue == "on vacation" // Vacation filter
              : false; // Default case for unexpected selectedIndex

      // Ensure activeCustomerMatch respects activeCustomer parameter
      bool activeCustomerMatch = activeCustomer
          ? activeCustomerValue == "yes" && !staff.isDeactivated
          : !staff.isDeactivated;

      // Debugging log
      print(
          'Checking: ${staff.staffName}, isDeactivated: ${staff.isDeactivated}, '
          'activeCustomerMatch: $activeCustomerMatch, statusMatch: $statusMatch, '
          'activeCustomerValue: $activeCustomerValue, vacationCustomerValue: $vacationCustomerValue');

      return statusMatch && activeCustomerMatch;
    }).toList();

    // Compare lists by content (staff IDs or names for simplicity)
    bool listsDiffer = filteredStaffList.length != newFilteredList.length ||
        filteredStaffList.asMap().entries.any((entry) {
          int i = entry.key;
          if (i >= newFilteredList.length) return true;
          return filteredStaffList[i].staffName != newFilteredList[i].staffName;
        });

    if (listsDiffer) {
      filteredStaffList = newFilteredList;
      filteredStaffList = filteredStaffList;
      print('Filtered staff count: ${filteredStaffList.length}');
      print('Filtered staff count: ${filteredStaffList.length}');
      print(
          'Filtered staff: ${filteredStaffList.map((s) => s.staffName).toList()}');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        print(
            'Notifying listeners for filtered list update, selectedIndex=$selectedIndex');
        notifyListeners();
      });
    } else {
      print('No change in filtered list, skipping notifyListeners');
    }

    return filteredStaffList;
  }

// get counts ..............
  int getCountForRegion(String region, String? jobRole) {
    if (region == 'All') {
      if (jobRole == null || jobRole == 'All') {
        return addStaffDetailsList.length;
      } else {
        return addStaffDetailsList
            .where((staff) => staff.staffJobRole == jobRole)
            .length;
      }
    } else {
      if (jobRole == null || jobRole == 'All') {
        return addStaffDetailsList
            .where((staff) => staff.staffRegion == region)
            .length;
      } else {
        return addStaffDetailsList
            .where((staff) =>
                staff.staffRegion == region && staff.staffJobRole == jobRole)
            .length;
      }
    }
  }

  // Edit StaffDetails...........

  // Future<void> editStaffDetails(BuildContext context, staffId) async {
  //   String regionId = '';
  //   for (RegionModel region in regionModelList) {
  //     if (region.regionName == _selectedRegion) {
  //       regionId = region.regionId;
  //       break;
  //     }
  //   }
  //
  //   // Get route ID
  //   List<String> selectedRouteIds = [];
  //   for (String routeNo in _selectedRoutes) {
  //     for (RouteDetails route in routeDetailsList) {
  //       if (route.routeNo == routeNo) {
  //         selectedRouteIds.add(route.routeId);
  //         break;
  //       }
  //     }
  //   }
  //   // staffImageUrl = await uploadStaffImageToFirebase();
  //
  //   Map<String, dynamic> editStaff = {
  //     "STAFF_JOB_ROLE": _selectedJobRole,
  //     "STAFF_ID": staffId,
  //     "STAFF_EMPLOYEE_ID": staffEmployeeIdController.text,
  //     "STAFF_EMIRATES_ID": staffEmiratesIdController.text,
  //     "STAFF_REGION_ID": regionId,
  //     "STAFF_REGION": _selectedRegion,
  //     "STAFF_NAME": staffNameController.text,
  //     "STAFF_IMAGE": staffImageUrl,
  //     "STAFF_PHONE_NUMBER": staffPhoneNumberController.text,
  //     "STAFF_WHATSAPP_NUMBER": staffWhatsappController.text,
  //     "STAFF_ROUTE": _selectedRoutes,
  //     "STAFF_ROUTE_ID": selectedRouteIds,
  //     "ACTIVE_CUSTOMER": _tempDeactivationStatus ? "NO" : "YES",
  //     "ADDED_BY": '',
  //     "ADDED_TIME": DateTime.now(),
  //   };
  //
  //   Future.microtask(() {
  //     db
  //         .collection("STAFF_DETAILS")
  //         .doc(staffId)
  //         .set(editStaff, SetOptions(merge: true));
  //   });
  //
  //   // Log Collection,
  //   String logId = DateTime.now().millisecondsSinceEpoch.toString();db
  //       .collection("STAFF_DETAILS")
  //       .doc(staffId)
  //       .collection("LOGS")
  //       .doc(logId)
  //       .set({
  //     "EDITED_BY": '',
  //     "EDITED_TIME": DateTime.now(),
  //   });
  //   getStaffDetails();
  //   notifyListeners();
  // }
  ///
  Future<void> editStaffDetails(BuildContext context, String staffId) async {
    try {
      isStaffLoading = true;
      notifyListeners();

      final now = DateTime.now();
      final timestampNow = Timestamp.fromDate(now);

      // Role groups
      final Set<String> nonFieldRoles = {
        "Customer Care Manager",
        "Finance Manager",
        "General Manager",
        "Customer Care Agent",
        "Admin",
      };

      final Set<String> stockRoles = {"Salesman", "Sales Executive", "Driver"};

      // Get regionId, routeIds, and jobRoleId
      final regionByName = {
        for (var r in regionModelList) r.regionName: r.regionId
      };
      final routeIdByNo = {
        for (var r in routeDetailsList) r.routeNo: r.routeId
      };
      final jobRoleByTitle = {
        for (var j in jobRollModelList) j.jobRollTitle: j.jobRollId
      };

      final regionId = regionByName[_selectedRegion] ?? '';
      final selectedRouteIds = _selectedRoutes
          .map((rNo) => routeIdByNo[rNo] ?? '')
          .where((id) => id.isNotEmpty)
          .toList();
      final joroleId = jobRoleByTitle[_selectedJobRole] ?? '';

      // Upload new image if changed, else keep old
      String? finalImageUrl;
      if (selectedStaffImage != null) {
        finalImageUrl = await uploadStaffImageToFirebase();
      } else {
        final staffDoc =
            await db.collection("STAFF_DETAILS").doc(staffId).get();
        if (staffDoc.exists) {
          finalImageUrl = staffDoc["STAFF_IMAGE"];
        }
      }
      if (selectedStaffImage != null) {
        finalImageUrl = await uploadStaffImageToFirebase();
      } else {
        final staffDoc =
            await db.collection("STAFF_DETAILS").doc(staffId).get();
        if (staffDoc.exists) {
          finalImageUrl = staffDoc["STAFF_IMAGE"];
        }
      }
      // Fetch product data for stock roles
      final productsSnapshot = await db.collection('PRODUCTS').get();

      String filledBottleId = '';
      String emptyBottleId = '';
      for (var doc in productsSnapshot.docs) {
        final p = doc.data();
        final name = p['PRODUCT_NAME']?.toString() ?? '';
        if (name == 'Filled Five Gallon Bottle') {
          filledBottleId = p['PRODUCT_ID'] ?? '';
        } else if (name == 'Empty Five Gallon Bottle') {
          emptyBottleId = p['PRODUCT_ID'] ?? '';
        }
      }

      // Base editable data
      final Map<String, dynamic> editStaff = {
        "STAFF_JOB_ROLE": _selectedJobRole,
        "STAFF_JOB_ROLE_ID": joroleId,
        "STAFF_EMPLOYEE_ID": staffEmployeeIdController.text.trim(),
        "STAFF_EMIRATES_ID": staffEmiratesIdController.text.trim(),
        "STAFF_NAME": staffNameController.text.trim(),
        "STAFF_NAME_LOWERCASE": staffNameController.text.trim().toLowerCase(),
        "STAFF_IMAGE": finalImageUrl,
        "STAFF_PHONE_NUMBER": staffPhoneNumberController.text.trim(),
        "STAFF_WHATSAPP_NUMBER": staffWhatsappController.text.trim(),
        "ACTIVE_CUSTOMER": _tempDeactivationStatus ? "NO" : "YES",
        "UPDATED_TIME": timestampNow,
        "SEARCHABLE_FIELD": generateSearchKeywords(
          staffNameController.text.trim(),
          staffPhoneNumberController.text.trim(),
          staffEmployeeIdController.text.trim(),
        ),
      };

      if (selectedStaffImage != null) {
        editStaff['STAFF_IMAGE_BASE64'] = base64CompressedStaffImage;
      }

      // Add region/route if field role
      if (!nonFieldRoles.contains(_selectedJobRole)) {
        editStaff.addAll({
          "STAFF_REGION_ID": regionId,
          "STAFF_REGION": _selectedRegion,
          "STAFF_REGION_UPPERCASE":
              _selectedRegion.toUpperCase().replaceAll(' ', '_'),
          "STAFF_ROUTE": _selectedRoutes,
          "STAFF_ROUTE_ID": selectedRouteIds,
          "STAFF_ROUTE_LOWERCASE":
              _selectedRoutes.map((r) => r.toLowerCase()).toList(),
        });
      }

      // Add password for Customer Care
      if (_selectedJobRole == "Customer Care") {
        editStaff["STAFF_PASSWORD"] = staffPasswordController.text.trim();
      }

      // Add section for Salesman
      if (_selectedJobRole == "Salesman") {
        editStaff["SECTION"] = selectedSection;
      }

      // Update staff document
      await db
          .collection("STAFF_DETAILS")
          .doc(staffId)
          .set(editStaff, SetOptions(merge: true));

      // Log the edit
      final logId = DateTime.now().millisecondsSinceEpoch.toString();
      await db
          .collection("STAFF_DETAILS")
          .doc(staffId)
          .collection("LOGS")
          .doc(logId)
          .set({
        "EDITED_BY": '',
        "EDITED_TIME": timestampNow,
      });

      // Update Admin record if applicable
      if (_selectedJobRole == "Admin") {
        final Map<String, dynamic> adminData = {
          "ADMIN_NAME": staffNameController.text.trim(),
          "ADMIN_PHONE": staffPhoneNumberController.text.trim(),
          "ADMIN_ID": staffId,
          "STATUS": "ACTIVE",
          "UPDATED_TIME": timestampNow,
        };
        await db
            .collection("ADMINS")
            .doc(staffId)
            .set(adminData, SetOptions(merge: true));
      }

      // Update stock data for stock roles
      if (stockRoles.contains(_selectedJobRole)) {
        final Map<String, dynamic> stockData = {
          "TYPE": _selectedJobRole,
          "TYPE_NAME": staffNameController.text.trim(),
          "TYPE_ID": staffId,
          "FILLED_FIVE_GALLON_BOTTLE_ID": filledBottleId,
          "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyBottleId,
          "UPDATED_TIME": timestampNow,
        };

        if (!nonFieldRoles.contains(_selectedJobRole)) {
          stockData.addAll({
            "REGION_NAME": _selectedRegion,
            "REGION_ID": regionId,
            "ROUTE": _selectedRoutes,
            "ROUTE_ID": selectedRouteIds,
          });
        }

        final stockDocRef = db.collection("STOCKS").doc(staffId);
        final batch = db.batch();
        batch.set(stockDocRef, stockData, SetOptions(merge: true));

        int currentOps = 1;
        const int batchLimit = 450;
        WriteBatch currentBatch = batch;
        List<WriteBatch> batches = [batch];

        for (var doc in productsSnapshot.docs) {
          final p = doc.data();
          final productId = p['PRODUCT_ID']?.toString() ?? '';
          if (productId.isEmpty) continue;

          if (currentOps >= batchLimit) {
            currentBatch = db.batch();
            batches.add(currentBatch);
            currentOps = 0;
          }

          final productDocRef =
              stockDocRef.collection('PRODUCTS').doc(productId);
          currentBatch.set(
              productDocRef,
              {
                "PRODUCT_ID": productId,
                "LAST_UPDATE": timestampNow,
                "NAME": p['PRODUCT_NAME'] ?? '',
                "PRODUCT_CATEGORY_ID": p['PRODUCT_CATEGORY_ID'] ?? '',
                "PRODUCT_CATEGORY_NAME": p['PRODUCT_CATEGORY_NAME'] ?? '',
                "PRODUCT_IMAGE": p['PRODUCT_IMAGE'] ?? '',
                "PRODUCT_IMAGE_BASE64": p['PRODUCT_IMAGE_BASE64'] ?? '',
                "STOCK": 0,
                "MINIMUM_STOCK": 0,
                "TOTAL_STOCK": 0,
              },
              SetOptions(merge: true));
          currentOps++;
        }

        for (var b in batches) {
          await b.commit();
        }
      }

      // Update local image + clear
      staffImageUrl = finalImageUrl;
      selectedStaffImage = null;

      await fetchStaffDetails();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Staff details updated successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      print("✅ Staff edited successfully: $staffId ($_selectedJobRole)");
    } catch (e, st) {
      print("❌ Error editing staff details: $e\n$st");
    } finally {
      isStaffLoading = false;
      notifyListeners();
    }
  }

  // Future<void> editStaffDetails(BuildContext context, String staffId) async {
  //   try {
  //     String regionId = '';
  //     for (RegionModel region in regionModelList) {
  //       if (region.regionName == _selectedRegion) {
  //         regionId = region.regionId;
  //         break;
  //       }
  //     }
  //
  //     // Get route ID
  //     List<String> selectedRouteIds = [];
  //     for (String routeNo in _selectedRoutes) {
  //       for (RouteDetails route in routeDetailsList) {
  //         if (route.routeNo == routeNo) {
  //           selectedRouteIds.add(route.routeId);
  //           break;
  //         }
  //       }
  //     }
  //
  //     // Handle image update logic
  //     String? finalImageUrl;
  //
  //     if (selectedStaffImage != null) {
  //       // New image selected - upload it
  //       finalImageUrl = await uploadStaffImageToFirebase();
  //     } else {
  //       // No new image selected - get existing image URL from database
  //       DocumentSnapshot staffDoc =
  //           await db.collection("STAFF_DETAILS").doc(staffId).get();
  //       if (staffDoc.exists) {
  //         finalImageUrl = staffDoc["STAFF_IMAGE"];
  //       }
  //     }
  //
  //     Map<String, dynamic> editStaff = {
  //       "STAFF_JOB_ROLE": _selectedJobRole,
  //       "STAFF_ID": staffId,
  //       "STAFF_EMPLOYEE_ID": staffEmployeeIdController.text,
  //       "STAFF_EMIRATES_ID": staffEmiratesIdController.text,
  //       "STAFF_REGION_ID": regionId,
  //       "STAFF_REGION": _selectedRegion,
  //       "STAFF_NAME": staffNameController.text,
  //       "STAFF_PASSWORD": staffPasswordController.text,
  //
  //       "STAFF_IMAGE": finalImageUrl, // Use the determined image URL
  //       "STAFF_PHONE_NUMBER": staffPhoneNumberController.text,
  //       "STAFF_WHATSAPP_NUMBER": staffWhatsappController.text,
  //       "STAFF_ROUTE": _selectedRoutes,
  //       "STAFF_ROUTE_ID": selectedRouteIds,
  //       "ACTIVE_CUSTOMER": _tempDeactivationStatus ? "NO" : "YES",
  //       "ADDED_BY": '',
  //       "ADDED_TIME": DateTime.now(),
  //     };
  //
  //     if (selectedStaffImage != null) {
  //       editStaff['STAFF_IMAGE_BASE64'] = base64CompressedStaffImage;
  //     }
  //     await db
  //         .collection("STAFF_DETAILS")
  //         .doc(staffId)
  //         .set(editStaff, SetOptions(merge: true));
  //
  //     // Log Collection
  //     String logId = DateTime.now().millisecondsSinceEpoch.toString();
  //     await db
  //         .collection("STAFF_DETAILS")
  //         .doc(staffId)
  //         .collection("LOGS")
  //         .doc(logId)
  //         .set({
  //       "EDITED_BY": '',
  //       "EDITED_TIME": DateTime.now(),
  //     });
  //
  //     // Update local staffImageUrl for UI
  //     staffImageUrl = finalImageUrl;
  //
  //     // Clear selected image after successful edit
  //     selectedStaffImage = null;
  //
  //     await fetchStaffDetails();
  //     notifyListeners();
  //
  //     print("Staff details edited successfully");
  //   } catch (e) {
  //     print("Error editing staff details: $e");
  //   }
  // }

  // Call this function when you start editing a staff member
  Future<void> loadStaffForEditing(String staffId) async {
    try {
      DocumentSnapshot staffDoc =
          await db.collection("STAFF_DETAILS").doc(staffId).get();

      if (staffDoc.exists) {
        Map<String, dynamic> data = staffDoc.data() as Map<String, dynamic>;
        // Load existing data into controllers and variables
        staffEmployeeIdController.text = data["STAFF_EMPLOYEE_ID"] ?? '';
        staffEmiratesIdController.text = data["STAFF_EMIRATES_ID"] ?? '';
        staffNameController.text = data["STAFF_NAME"] ?? '';
        staffPasswordController.text = data["STAFF_PASSWORD"] ?? '';
        staffPhoneNumberController.text = data["STAFF_PHONE_NUMBER"] ?? '';
        staffWhatsappController.text = data["STAFF_WHATSAPP_NUMBER"] ?? '';
        mobileNumber = staffPhoneNumberController.text;
        whatsappNumber = staffWhatsappController.text;
        // Check if WhatsApp number is same as mobile number
        isSameAsMobileTwo = whatsappNumber == mobileNumber;
        _selectedRegion = data["STAFF_REGION"] ?? '';
        _selectedJobRole = data["STAFF_JOB_ROLE"] ?? '';
        _selectedRoutes = List<String>.from(data["STAFF_ROUTE"] ?? []);
        selectedSection = data["SECTION"] ?? '';
        showSectionDropdown = (_selectedJobRole == "Salesman");
        // Load existing image URL
        staffImageUrl = data["STAFF_IMAGE"] ?? '';
        // Clear any previously selected new image
        _tempDeactivationStatus = data["ACTIVE_CUSTOMER"] == "NO";
        notifyListeners();
      }
    } catch (e) {
      print("Error loading staff for editing: $e");
    }
  }

  // Customer Deactive RadioButton........

  bool _isDeactivated = false;
  bool _tempDeactivationStatus = false;

  bool get tempDeactivationStatus => _tempDeactivationStatus;

  bool get isDeactivated => _isDeactivated;

  void toggleDeactivation(bool value) {
    _isDeactivated = value;
    notifyListeners();
  }

// data save temp.... Then update click value store...............

  void setTemporaryDeactivation(bool value) {
    _tempDeactivationStatus = value;
    notifyListeners();
  }

  // get Deactivate Status for EditStaff Page...........

  Future<void> fetchDeactivationStatus(String staffId) async {
    var datas = await FirebaseFirestore.instance
        .collection("STAFF_DETAILS")
        .doc(staffId)
        .get();

    if (datas.exists) {
      String status = datas["ACTIVE_CUSTOMER"] ?? "YES";
      _isDeactivated = status == "NO";
      _tempDeactivationStatus = _isDeactivated;
      notifyListeners();
    }
  }

  Future<void> updateDeactivationStatus(String staffId) async {
    try {
      var staffIndex =
          addStaffDetailsList.indexWhere((staff) => staff.staffId == staffId);
      if (staffIndex != -1) {
        addStaffDetailsList[staffIndex].isDeactivated = _tempDeactivationStatus;
        addStaffDetailsList[staffIndex].activeCustomer =
            _tempDeactivationStatus ? "NO" : "YES";

        // Update Firebase
        await db.collection("STAFF_DETAILS").doc(staffId).update(
            {"ACTIVE_CUSTOMER": _tempDeactivationStatus ? "NO" : "YES"});
      }

      _isDeactivated = _tempDeactivationStatus;
      notifyListeners();
    } catch (erorrrrrr) {
      print("Error updating deactivation status: $erorrrrrr");
    }
  }

  // same whatsapp number function
  bool isSameAsMobileTwo = false;
  String whatsappNumber = '';
  String mobileNumber = '';

  void toggleSameAsMobileTwo(bool value) {
    isSameAsMobileTwo = value;
    whatsappNumber = isSameAsMobileTwo ? mobileNumber : '';
    notifyListeners();
  }

  // Clear Staff Details........
  void clearStaffField() {
    staffEmployeeIdController.clear();
    staffRoteController.clear();
    staffNameController.clear();
    staffPhoneNumberController.clear();
    staffWhatsappController.clear();
    staffEmiratesIdController.clear();
    _selectedRegion = '';
    _selectedJobRole = '';
    selectedSection = '';
    _selectedRoutes.clear();
    isSameAsMobileTwo = false;
    selectedStaffImage = null;
    base64CompressedStaffImage = '';
    staffImageUrl = '';
    notifyListeners();
  }

  // for AddStaff Botton Clck then open list item route missing...
  void handleAddNewStaff(BuildContext context) {
    Future.microtask(() {
      List<String> savedRoutes =
          List.from(_selectedRoutes); // Creates a new list....copy
      clearStaffField(); // Clearing copy not  affect original routes....
      _selectedRoutes = savedRoutes; // restore the list ...
      notifyListeners();
    });
  }

  // ProductsCategory DropDown value..........
  String _selectedCategoryForProducts = 'Select Category';

  String get selectedCategoryForProducts => _selectedCategoryForProducts;

  void updateCategoryForProducts(String newCategory) {
    _selectedCategoryForProducts = newCategory;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    _selectedCategoryForProducts = category;
    notifyListeners();
  }

  set selectedCategoryForProducts(String value) {
    _selectedCategoryForProducts = value;
    notifyListeners();
  }

  //  Add Product Category Map............

  void addProductCategory() {
    String categoryId = DateTime.now().millisecondsSinceEpoch.toString();

    //  category mapping.........
    Map<String, String> categoryKeys = {
      "PET BOTTLES": "PET_BOTTLES",
      "FIVE GALLON BOTTLE": "FIVE_GALLONBOTTLE",
      "ACCESSORIES": "ACCESSORIES",
    };

    // Get the category key from the selected category name.....
    String categoryKey = categoryKeys[_selectedCategoryForProducts] ??
        _selectedCategoryForProducts.toUpperCase().replaceAll(" ", "");

    // categoryData mapping.....
    Map<String, dynamic> categoryData = {
      "CATEGORY_NAME": _selectedCategoryForProducts,
      "CATEGORY_ID": categoryId,
    };

    db.collection("DEFAULTS").doc("PRODUCTS").set({
      categoryKey: categoryData,
    }, SetOptions(merge: true));
    notifyListeners();
  }

  // get productCategories........

  List<ProductCategoriesClass> productCategoriesList = [];

  Future<void> getProductCategories() async {
    var docSnapshot = await db.collection("DEFAULTS").doc("PRODUCTS").get();

    if (docSnapshot.exists) {
      Map<String, dynamic>? data = docSnapshot.data();

      if (data != null) {
        productCategoriesList.clear();

        data.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            productCategoriesList.add(ProductCategoriesClass(
              value["CATEGORY_ID"] ?? 'No ID Found',
              value["CATEGORY_NAME"] ?? 'No Name Found',
            ));
          }
        });

        notifyListeners();
      }
    }
  }

  void clearProductForm() {
    productNameController.clear();
    productDescriptionController.clear();

    for (var region in _regionsList) {
      getPriceController(region.regionId).clear();
      getDiscountController(region.regionId).clear();
      getOfferPriceController(region.regionId).clear();
    }

    selectedProductImage = null;
    _selectedCategoryForProducts = 'Select Category';
    notifyListeners();
  }

  // Add Products...........
  bool isAddProductLoading = false;
  bool isLoadingAddCoupon = false;

  // void addProduct(BuildContext context) async {
  //   isAddProductLoading = true;
  //   notifyListeners();
  //
  //   // Upload image first
  //   productImageUrl = await uploadProductImageToFirebase();
  //
  //   await getProductCategories();
  //   String productId = DateTime
  //       .now()
  //       .millisecondsSinceEpoch
  //       .toString();
  //
  //   String selectedCategoryId = '';
  //   for (ProductCategoriesClass category in productCategoriesList) {
  //     if (category.productCategoryName == _selectedCategoryForProducts) {
  //       selectedCategoryId = category.productCategoryId;
  //       break;
  //     }
  //   }
  //
  //   // Map for region-based prices
  //   Map<String, dynamic> productPrices = {};
  //
  //   // for (var region in _regionsList) {
  //   //   String regionKey = region.regionName;
  //   //
  //   //   switch (regionKey) {
  //   //     case "Dubai":
  //   //       productPrices[regionKey] = {
  //   //         "OFF_PRICE":
  //   //         double.tryParse(productOffPriceDubaiController.text) ?? 0.0,
  //   //         "PRICE": double.tryParse(productPriceDubaiController.text) ?? 0.0,
  //   //         "OFFER_PRICE":
  //   //         double.tryParse(productOfferPriceDubaiController.text) ?? 0.0,
  //   //       };
  //   //       break;
  //   //     case "Abu Dhabi":
  //   //       productPrices[regionKey] = {
  //   //         "OFF_PRICE":
  //   //         double.tryParse(productOffPriceAbuDhabiController.text) ?? 0.0,
  //   //         "PRICE":
  //   //         double.tryParse(productPriceAbuDhabiController.text) ?? 0.0,
  //   //         "OFFER_PRICE":
  //   //         double.tryParse(productOfferPriceAbuDhabiController.text) ??
  //   //             0.0,
  //   //       };
  //   //       break;
  //   //     case "Al Ain":
  //   //       productPrices[regionKey] = {
  //   //         "OFF_PRICE":
  //   //         double.tryParse(productOffPriceAlAinController.text) ?? 0.0,
  //   //         "PRICE": double.tryParse(productPriceAlAinController.text) ?? 0.0,
  //   //         "OFFER_PRICE":
  //   //         double.tryParse(productOfferPriceAlAinController.text) ?? 0.0,
  //   //       };
  //   //       break;
  //   //     case "Sharjah":
  //   //       productPrices[regionKey] = {
  //   //         "OFF_PRICE":
  //   //         double.tryParse(productOffPriceSharjahController.text) ?? 0.0,
  //   //         "PRICE": double.tryParse(productPriceSharjaController.text) ?? 0.0,
  //   //         "OFFER_PRICE":
  //   //         double.tryParse(productOfferPriceSharjahController.text) ?? 0.0,
  //   //       };
  //   //       break;
  //   //     case "Ajman":
  //   //       productPrices[regionKey] = {
  //   //         "OFF_PRICE":
  //   //         double.tryParse(productOffPriceAjmanController.text) ?? 0.0,
  //   //         "PRICE": double.tryParse(productPriceAjmanController.text) ?? 0.0,
  //   //         "OFFER_PRICE":
  //   //         double.tryParse(productOfferPriceAjmanController.text) ?? 0.0,
  //   //       };
  //   //       break;
  //   //     default:
  //   //
  //   //       productPrices[regionKey] = {
  //   //         "OFF_PRICE": 0.0,
  //   //         "PRICE": 0.0,
  //   //         "OFFER_PRICE": 0.0,
  //   //       };
  //   //   }
  //   // }
  //   for (var region in _regionsList) {
  //     final regionId = region.regionId; // Use this as key
  //     final regionName = region.regionName;
  //
  //     double offPrice = double.tryParse(getDiscountController(regionId).text) ??
  //         0.0;
  //     double price = double.tryParse(getPriceController(regionId).text) ?? 0.0;
  //     double offerPrice = double.tryParse(
  //         getOfferPriceController(regionId).text) ?? 0.0;
  //
  //     productPrices[regionName] = {
  //       "OFF_PRICE": offPrice,
  //       "PRICE": price,
  //       "OFFER_PRICE": offerPrice,
  //     };
  //   }
  //   // Prepare the product data
  //   Map<String, dynamic> addProduct = {
  //     "PRODUCT_ID": productId,
  //     "PRODUCT_NAME": productNameController.text,
  //     "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
  //     "PRODUCT_CATEGORY_ID": selectedCategoryId,
  //     "PRODUCT_IMAGE": productImageUrl,
  //     "PRODUCT_DESCRIPTION": productDescriptionController.text,
  //     "ADDED_BY": "",
  //     "ADDED_BY_NAME": "",
  //     "ADDED_TIME": DateTime.now(),
  //     "PRODUCT_PRICE": productPrices,
  //   };
  //
  //
  //   Future.microtask(() async {
  //     db
  //         .collection("PRODUCTS")
  //         .doc(productId)
  //         .set(addProduct, SetOptions(merge: true));
  //
  //     List<String> stockDocIds = [];
  //     try {
  //       QuerySnapshot stockSnapshot = await db.collection("STOCKS").get();
  //
  //       for (var doc in stockSnapshot.docs) {
  //         stockDocIds.add(doc.id);
  //       }
  //
  //       print("Fetched ${stockDocIds.length} stock document IDs");
  //     } catch (e) {
  //       print("Error fetching stock document IDs: $e");
  //     }
  //
  //
  //     Map<String, dynamic> regionProductData = {
  //       "NAME": productNameController.text,
  //       "PRODUCT_ID": productId,
  //       "STOCK": 0,
  //       "LAST_UPDATE": "",
  //     };
  //
  //     for (String stockDocId in stockDocIds) {
  //       await db
  //           .collection("STOCKS")
  //           .doc(stockDocId)
  //           .collection("PRODUCTS")
  //           .doc(productId)
  //           .set(regionProductData);
  //     }
  //   });
  //
  //
  //   // Refresh UI
  //   getAllProducts();
  //   getProductCategories();
  //   getProductsPriceByCategory();
  //
  //   // Reset selected image
  //   selectedProductImage = null;
  //
  //   isAddProductLoading = false;
  //   notifyListeners();
  // }
  // void addProduct(BuildContext context) async {
  //   isAddProductLoading = true;
  //   notifyListeners();
  //
  //   // Upload image first
  //   productImageUrl = await uploadProductImageToFirebase();
  //
  //   await getProductCategories();
  //   String productId = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //   String selectedCategoryId = '';
  //   for (ProductCategoriesClass category in productCategoriesList) {
  //     if (category.productCategoryName == _selectedCategoryForProducts) {
  //       selectedCategoryId = category.productCategoryId;
  //       break;
  //     }
  //   }
  //
  //   String selectedSubCategoryId = '';
  //   String selectedSubCategoryName = '';
  //
  //   if (selectedSubCategory != null) {
  //
  //     try {
  //       QuerySnapshot subcategorySnapshot = await db
  //           .collection("SUB_CATEGORY")
  //           .where("SUB_CATEGORY_NAME", isEqualTo: selectedSubCategory)
  //           .where("MAIN_CATEGORY_ID", isEqualTo: selectedCategoryId)
  //           .get();
  //
  //       if (subcategorySnapshot.docs.isNotEmpty) {
  //         selectedSubCategoryId = subcategorySnapshot.docs.first.get("SUB_CATEGORY_ID");
  //         selectedSubCategoryName = subcategorySnapshot.docs.first.get("SUB_CATEGORY_NAME");
  //       }
  //     } catch (e) {
  //       print("Error fetching subcategory: $e");
  //     }
  //   }
  //
  //   // Map for region-based prices
  //   Map<String, dynamic> productPrices = {};
  //
  //   for (var region in _regionsList) {
  //     final regionId = region.regionId;
  //     final regionName = region.regionName;
  //
  //     double offPrice = double.tryParse(getDiscountController(regionId).text) ?? 0.0;
  //     double price = double.tryParse(getPriceController(regionId).text) ?? 0.0;
  //     double offerPrice = double.tryParse(getOfferPriceController(regionId).text) ?? 0.0;
  //
  //     productPrices[regionName] = {
  //       "OFF_PRICE": offPrice,
  //       "PRICE": price,
  //       "OFFER_PRICE": offerPrice,
  //     };
  //   }
  //
  //   // Prepare the product data with subcategory information
  //   Map<String, dynamic> addProduct = {
  //     "PRODUCT_ID": productId,
  //     "PRODUCT_NAME": productNameController.text,
  //     "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
  //     "PRODUCT_CATEGORY_ID": selectedCategoryId,
  //     "SUB_CATEGORY_ID": selectedSubCategoryId,
  //     "SUB_CATEGORY_NAME": selectedSubCategoryName,
  //     "PRODUCT_IMAGE": productImageUrl,
  //     "PRODUCT_DESCRIPTION": productDescriptionController.text,
  //     "ADDED_BY": "",
  //     "ADDED_BY_NAME": "",
  //     "ADDED_TIME": DateTime.now(),
  //     "PRODUCT_PRICE": productPrices,
  //   };
  //
  //   Future.microtask(() async {
  //     db
  //         .collection("PRODUCTS")
  //         .doc(productId)
  //         .set(addProduct, SetOptions(merge: true));
  //
  //     List<String> stockDocIds = [];
  //     try {
  //       QuerySnapshot stockSnapshot = await db.collection("STOCKS").get();
  //
  //       for (var doc in stockSnapshot.docs) {
  //         stockDocIds.add(doc.id);
  //       }
  //
  //       print("Fetched ${stockDocIds.length} stock document IDs");
  //     } catch (e) {
  //       print("Error fetching stock document IDs: $e");
  //     }
  //
  //     Map<String, dynamic> regionProductData = {
  //       "NAME": productNameController.text,
  //       "PRODUCT_ID": productId,
  //       "STOCK": 0,
  //       "LAST_UPDATE": "",
  //     };
  //
  //     for (String stockDocId in stockDocIds) {
  //       await db
  //           .collection("STOCKS")
  //           .doc(stockDocId)
  //           .collection("PRODUCTS")
  //           .doc(productId)
  //           .set(regionProductData);
  //     }
  //   });
  //
  //   // Refresh UI
  //   getAllProducts();
  //   getProductCategories();
  //   getProductsPriceByCategory();
  //
  //   // Reset selected image
  //   selectedProductImage = null;
  //
  //   isAddProductLoading = false;
  //   notifyListeners();
  // }
  void clearForm() {
    productNameController.clear();
    productDescriptionController.clear();
    selectedProductImage = null;
    selectedCategoryForProducts = 'Select Category';
    // Clear region-specific controllers
    for (var region in regionsList) {
      getDiscountController(region.regionId).clear();
      getPriceController(region.regionId).clear();
      getOfferPriceController(region.regionId).clear();
    }
    notifyListeners();
  }

  // Future<void> addProduct(
  //     BuildContext context, String addedBy, String addedById)
  // async {
  //   try {
  //     isAddProductLoading = true;
  //     notifyListeners();
  //
  //     // Upload image
  //     final productImageUrl = await uploadProductImageToFirebase();
  //
  //     // Fetch product categories
  //     await getProductCategories();
  //
  //     // Generate product ID
  //     final productId = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //     // Find selected category ID
  //     String selectedCategoryId = '';
  //     for (ProductCategoriesClass category in productCategoriesList) {
  //       if (category.productCategoryName == _selectedCategoryForProducts) {
  //         selectedCategoryId = category.productCategoryId;
  //         break;
  //       }
  //     }
  //     final productPrices = <String, dynamic>{};
  //     for (var region in _regionsList) {
  //       final regionId = region.regionId;
  //       final regionName = region.regionName;
  //
  //       final offPrice =
  //           double.tryParse(getDiscountController(regionId).text) ?? 0.0;
  //       final price = double.tryParse(getPriceController(regionId).text) ?? 0.0;
  //       final offerPrice =
  //           double.tryParse(getOfferPriceController(regionId).text) ?? 0.0;
  //
  //       productPrices[regionName] = {
  //         "OFF_PRICE": offPrice,
  //         "PRICE": price,
  //         "OFFER_PRICE": offerPrice,
  //       };
  //     }
  //
  //     log(selectedProductImage.toString() + ' KFEKRF ');
  //     // Prepare product data
  //     final addProduct = {
  //       "PRODUCT_ID": productId,
  //       "PRODUCT_NAME": productNameController.text,
  //       "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
  //       "PRODUCT_CATEGORY_ID": selectedCategoryId,
  //       "PRODUCT_IMAGE": productImageUrl,
  //       // "PRODUCT_IMAGE_BASE64": base64CompressedProductImage,
  //       "PRODUCT_DESCRIPTION": productDescriptionController.text,
  //       "ADDED_BY": addedById,
  //       "ADDED_BY_NAME": addedBy,
  //       "ADDED_TIME": DateTime.now(),
  //       "PRODUCT_PRICE": productPrices,
  //     };
  //
  //     if (selectedSubCategory == null || selectedSubCategory!.isEmpty) {
  //       // Save to PRODUCTS collection
  //       await db
  //           .collection("PRODUCTS")
  //           .doc(productId)
  //           .set(addProduct, SetOptions(merge: true));
  //
  //       // Fetch stock document IDs
  //       final stockSnapshot = await db.collection("STOCKS").get();
  //       final stockDocIds = stockSnapshot.docs.map((doc) => doc.id).toList();
  //
  //       // Prepare region product data
  //       final regionProductData = {
  //         "NAME": productNameController.text,
  //         "PRODUCT_ID": productId,
  //         "PRODUCT_CATEGORY_ID": selectedCategoryId,
  //         "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
  //         "PRODUCT_IMAGE": productImageUrl,
  //         // "PRODUCT_IMAGE_BASE64": base64CompressedProductImage,
  //         "STOCK": 0,
  //         "MINIMUM_STOCK": 0,
  //         "TOTAL_STOCK": 0,
  //         "LAST_UPDATE": DateTime.now(),
  //       };
  //       // Batch update stock documents
  //       final batch = db.batch();
  //       for (String stockDocId in stockDocIds) {
  //         batch.set(
  //           db
  //               .collection("STOCKS")
  //               .doc(stockDocId)
  //               .collection("PRODUCTS")
  //               .doc(productId),
  //           regionProductData,
  //         );
  //       }
  //       await batch.commit();
  //     } else {
  //       await db
  //           .collection("SUBCATEGORY_PRODUCTS")
  //           .doc(productId)
  //           .set(addProduct, SetOptions(merge: true));
  //     }
  //
  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text('Product added successfully!'),
  //           backgroundColor: Colors.green,
  //           behavior: SnackBarBehavior.floating,
  //           duration: Duration(seconds: 2),
  //         ),
  //       );
  //     }
  //
  //     // Refresh UI data
  //     await Future.wait([
  //       getAllProducts(),
  //       getProductCategories(),
  //       getProductsPriceByCategory(),
  //     ]);
  //
  //     // Reset state before navigation
  //     selectedProductImage = null;
  //     isAddProductLoading = false;
  //     notifyListeners();
  //
  //     // Delay navigation to allow SnackBar to display
  //     if (context.mounted) {
  //       await Future.delayed(
  //           const Duration(seconds: 1)); // Match SnackBar duration
  //       if (context.mounted) {
  //         finish(context);
  //         clearForm(); // Or Navigator.pop(context)
  //       }
  //     }
  //   } catch (e) {
  //     print("Error adding product: $e");
  //     if (context.mounted) {
  //       finish(context);
  //       clearForm();
  //       // ScaffoldMessenger.of(context).showSnackBar(
  //       //   SnackBar(
  //       //     content: Text('Failed to add product: $e'),
  //       //     backgroundColor: Colors.red,
  //       //     behavior: SnackBarBehavior.floating,
  //       //     duration: const Duration(seconds: 3),
  //       //   ),
  //       // );
  //     }
  //     isAddProductLoading = false;
  //     notifyListeners();
  //   }
  // }

  // Future<void> addProduct(BuildContext context, String addedBy, String addedById)
  // async {
  //   try {
  //     isAddProductLoading = true;
  //     notifyListeners();
  //
  //     // Upload image
  //     final productImageUrl = await uploadProductImageToFirebase();
  //
  //     // Fetch product categories
  //     await getProductCategories();
  //
  //     // Generate product ID
  //     final productId = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //     // Find selected category ID
  //     String selectedCategoryId = '';
  //     for (ProductCategoriesClass category in productCategoriesList) {
  //       if (category.productCategoryName == _selectedCategoryForProducts) {
  //         selectedCategoryId = category.productCategoryId;
  //         break;
  //       }
  //     }
  //     final productPrices = <String, dynamic>{};
  //     for (var region in _regionsList) {
  //       final regionId = region.regionId;
  //       final regionName = region.regionName;
  //
  //       final offPrice =
  //           double.tryParse(getDiscountController(regionId).text) ?? 0.0;
  //       final price = double.tryParse(getPriceController(regionId).text) ?? 0.0;
  //       final offerPrice =
  //           double.tryParse(getOfferPriceController(regionId).text) ?? 0.0;
  //
  //       productPrices[regionName] = {
  //         "OFF_PRICE": offPrice,
  //         "PRICE": price,
  //         "OFFER_PRICE": offerPrice,
  //       };
  //     }
  //
  //     log(selectedProductImage.toString() + ' KFEKRF ');
  //     // Prepare product data
  //     final addProduct = {
  //       "PRODUCT_ID": productId,
  //       "PRODUCT_NAME": productNameController.text,
  //       "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
  //       "PRODUCT_CATEGORY_ID": selectedCategoryId,
  //       "PRODUCT_IMAGE": productImageUrl,
  //       // "PRODUCT_IMAGE_BASE64": base64CompressedProductImage,
  //       "PRODUCT_DESCRIPTION": productDescriptionController.text,
  //       "ADDED_BY": addedById,
  //       "ADDED_BY_NAME": addedBy,
  //       "ADDED_TIME": DateTime.now(),
  //       "PRODUCT_PRICE": productPrices,
  //     };
  //
  //     // Save to PRODUCTS collection
  //     await db
  //         .collection("PRODUCTS")
  //         .doc(productId)
  //         .set(addProduct, SetOptions(merge: true));
  //
  //     // Fetch stock document IDs
  //     final stockSnapshot = await db.collection("STOCKS").get();
  //     final stockDocIds = stockSnapshot.docs.map((doc) => doc.id).toList();
  //
  //     // Prepare region product data
  //     final regionProductData = {
  //       "NAME": productNameController.text,
  //       "PRODUCT_ID": productId,
  //       "PRODUCT_CATEGORY_ID": selectedCategoryId,
  //       "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
  //       "PRODUCT_IMAGE": productImageUrl,
  //       // "PRODUCT_IMAGE_BASE64": base64CompressedProductImage,
  //       "STOCK": 0,
  //       "MINIMUM_STOCK": 0,
  //       "TOTAL_STOCK": 0,
  //       "LAST_UPDATE": DateTime.now(),
  //     };
  //     // Batch update stock documents
  //     final batch = db.batch();
  //     for (String stockDocId in stockDocIds) {
  //       batch.set(
  //         db
  //             .collection("STOCKS")
  //             .doc(stockDocId)
  //             .collection("PRODUCTS")
  //             .doc(productId),
  //         regionProductData,
  //       );
  //     }
  //     await batch.commit();
  //
  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text('Product added successfully!'),
  //           backgroundColor: Colors.green,
  //           behavior: SnackBarBehavior.floating,
  //           duration: Duration(seconds: 2),
  //         ),
  //       );
  //     }
  //
  //     // // Refresh UI data
  //     // await Future.wait([
  //     //   getAllProducts(),
  //     //   getProductCategories(),
  //     //   getProductsPriceByCategory(),
  //     // ]);
  //
  //     // Reset state before navigation
  //     selectedProductImage = null;
  //     isAddProductLoading = false;
  //     notifyListeners();
  //
  //     // Delay navigation to allow SnackBar to display
  //     if (context.mounted) {
  //       await Future.delayed(
  //           const Duration(seconds: 1)); // Match SnackBar duration
  //       if (context.mounted) {
  //         finish(context);
  //         clearForm(); // Or Navigator.pop(context)
  //       }
  //     }
  //   } catch (e) {
  //     print("Error adding product: $e");
  //     if (context.mounted) {
  //       finish(context);
  //       clearForm();
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text('Failed to add product: $e'),
  //           backgroundColor: Colors.red,
  //           behavior: SnackBarBehavior.floating,
  //           duration: const Duration(seconds: 3),
  //         ),
  //       );
  //     }
  //     isAddProductLoading = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> addProduct(
    BuildContext context,
    String addedBy,
    String addedById,
  ) async {
    try {
      print("sadsdasdasdsdasdad");
      isAddProductLoading = true;
      notifyListeners();

      final productImageUrl = await uploadProductImageToFirebase();

      await getProductCategories();

      final productId = DateTime.now().millisecondsSinceEpoch.toString();

      String selectedCategoryId = '';
      for (ProductCategoriesClass category in productCategoriesList) {
        if (category.productCategoryName == _selectedCategoryForProducts) {
          selectedCategoryId = category.productCategoryId;
          break;
        }
      }

      final productPrices = <String, dynamic>{};
      for (var region in _regionsList) {
        final regionId = region.regionId;
        final regionName = region.regionName;

        final offPrice =
            double.tryParse(getDiscountController(regionId).text) ?? 0.0;
        final price = double.tryParse(getPriceController(regionId).text) ?? 0.0;
        final offerPrice =
            double.tryParse(getOfferPriceController(regionId).text) ?? 0.0;

        productPrices[regionName] = {
          "OFF_PRICE": offPrice,
          "PRICE": price,
          "OFFER_PRICE": offerPrice,
        };
      }

      final addProduct = {
        "PRODUCT_ID": productId,
        "PRODUCT_NAME": productNameController.text,
        "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
        "PRODUCT_CATEGORY_ID": selectedCategoryId,
        "PRODUCT_IMAGE": productImageUrl,
        "PRODUCT_DESCRIPTION": productDescriptionController.text,
        "ADDED_BY": addedById,
        "ADDED_BY_NAME": addedBy,
        "ADDED_TIME": DateTime.now(),
        "PRODUCT_PRICE": productPrices,
        'SUB_CATEGORY_ID': '',
        'SUB_CATEGORY_NAME': ''
      };

      await db
          .collection("PRODUCTS")
          .doc(productId)
          .set(addProduct, SetOptions(merge: true));

      await updateStocksInBackground(
          productId, selectedCategoryId, productImageUrl);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Product added successfully!'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
      }

      selectedProductImage = null;
      await getAllProducts();
      isAddProductLoading = false;
      notifyListeners();
      if (context.mounted) {
        await Future.delayed(const Duration(milliseconds: 500));
        if (context.mounted) {
          back(context);
          clearForm();
        }
      }
    } catch (e) {
      print("Error adding product: $e");
      if (context.mounted) {
        finish(context);
        clearForm();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to add product: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 3),
          ),
        );
      }
      isAddProductLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateStocksInBackground(
    String productId,
    String selectedCategoryId,
    String productImageUrl,
  ) async {
    try {
      final stockSnapshot = await db.collection("STOCKS").get();
      final stockDocIds = stockSnapshot.docs.map((doc) => doc.id).toList();

      final regionProductData = {
        "NAME": productNameController.text,
        "PRODUCT_ID": productId,
        "PRODUCT_CATEGORY_ID": selectedCategoryId,
        "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
        "PRODUCT_IMAGE": productImageUrl,
        "STOCK": 0,
        "MINIMUM_STOCK": 0,
        "TOTAL_STOCK": 0,
        "LAST_UPDATE": DateTime.now(),
      };

      final batch = db.batch();
      for (String stockDocId in stockDocIds) {
        batch.set(
          db
              .collection("STOCKS")
              .doc(stockDocId)
              .collection("PRODUCTS")
              .doc(productId),
          regionProductData,
        );
      }
      await batch.commit();
    } catch (e) {
      print("Background STOCKS update failed: $e");
    }
  }

  Future<void> addDefaultSubCategories() async {
    final mainCategoryId = "1739006945144";

    final subCategories = [
      {
        "SUB_CATEGORY_ID": "174000001",
        "SUB_CATEGORY_NAME": "Hot&CoolDispenser",
        "MAIN_CATEGORY_ID": mainCategoryId,
      },
      {
        "SUB_CATEGORY_ID": "174000002",
        "SUB_CATEGORY_NAME": "MiniWaterDispenser",
        "MAIN_CATEGORY_ID": mainCategoryId,
      },
      {
        "SUB_CATEGORY_ID": "174000003",
        "SUB_CATEGORY_NAME": "ManualPump",
        "MAIN_CATEGORY_ID": mainCategoryId,
      },
      {
        "SUB_CATEGORY_ID": "174000004",
        "SUB_CATEGORY_NAME": "BottleRack",
        "MAIN_CATEGORY_ID": mainCategoryId,
      },
      {
        "SUB_CATEGORY_ID": "174000005",
        "SUB_CATEGORY_NAME": "Cup holder",
        "MAIN_CATEGORY_ID": mainCategoryId,
      },
    ];

    final batch = db.batch();

    for (var subCat in subCategories) {
      final docRef =
          db.collection("SUB_CATEGORY").doc(subCat["SUB_CATEGORY_ID"]);
      batch.set(docRef, subCat, SetOptions(merge: true));
    }

    await batch.commit();
    print("✅ Default subcategories added successfully!");
  }

  // product image pick Function..........

  Uint8List? selectedProductImage;
  String? productImageUrl;
  String base64CompressedProductImage = "";

//   Future<void> pickProductImage(BuildContext context) async {
//     try {
//       FilePickerResult? result = await FilePicker.platform.pickFiles(
//         type: FileType.custom,
//         allowedExtensions: ['jpg', 'jpeg', 'png'],
//         allowMultiple: false,
//       );
//
//       if (result != null && result.files.first.bytes != null) {
//         // Get file extension
//         String? extension = result.files.first.extension?.toLowerCase();
//
//         print(extension.toString() + ' FKERJERKF ');
//         if (extension == 'jpg' || extension == 'jpeg' || extension == 'png') {
//           selectedProductImage = Uint8List.fromList(result.files.first.bytes!);
//
//           // ✅ Decode the image using 'image' package
//           img.Image? image = img.decodeImage(selectedProductImage!);
//
//           if (image != null) {
//             img.Image processedImage;
//
//             if (extension == 'png') {
//               // ✅ Handle PNG transparency by creating a white background
//               // Create a white background image with the same dimensions
//               img.Image whiteBackground = img.Image(
//                 width: image.width,
//                 height: image.height,
//               );
//
//               // Fill the background with white color
//               img.fill(whiteBackground, color: img.ColorRgb8(255, 255, 255));
//
//               // Composite the original PNG image onto the white background
//               img.compositeImage(whiteBackground, image);
//
//               // Now resize the image with white background
//               processedImage = img.copyResize(whiteBackground, width: 512);
//
//               print('PNG converted to JPEG with white background successfully');
//             } else {
//               // For JPEG images, just resize normally
//               processedImage = img.copyResize(image, width: 512);
//               print('Image resized without conversion');
//             }
//
//             // ✅ Encode as JPEG with quality (0-100)
//             Uint8List compressedBytes = Uint8List.fromList(
//               img.encodeJpg(processedImage, quality: 70),
//             );
//
//             // ✅ Convert to Base64
//             base64CompressedProductImage = base64Encode(compressedBytes);
//             print(
//                 'Base64 encoded: ${base64CompressedProductImage.substring(0, 50)}...');
//
//             // Fix: Changed variable name from base64CompressedStaffImage to base64CompressedProductImage
//             log(base64CompressedProductImage.toString() + ' MFKRMFKRFM ');
//           }
//           notifyListeners();
//         } else {
//           print("Invalid image format. Please select JPG or PNG files only");
//           // Show error message to user
//         }
//       }
//     } catch (e) {
//       print("Error picking product image: $e");
//     }
//   }
//
// // Upload product image to Firebase  get the URL
//
//   Future<String> uploadProductImageToFirebase() async {
//     try {
//       if (selectedProductImage == null) {
//         throw Exception("No product image selected");
//       }
//
//       String fileName = DateTime.now().millisecondsSinceEpoch.toString();
//
//       SettableMetadata metadata = SettableMetadata(
//         contentType: 'image/jpeg',
//       );
//
//       // Create a reference with the file name
//       Reference ref =
//           FirebaseStorage.instance.ref().child("products/$fileName.jpg");
//
//       // Upload with metadata
//       UploadTask uploadTask = ref.putData(selectedProductImage!, metadata);
//
//       TaskSnapshot taskSnapshot = await uploadTask;
//       String imageUrl = await taskSnapshot.ref.getDownloadURL();
//
//       return imageUrl;
//     } catch (e) {
//       print("Error uploading image: $e");
//       throw e;
//     }
//   }
//
// // update image Product.....
//
//   Future<void> updateProductImage(String productId) async {
//     try {
//       if (selectedProductImage == null ||
//           base64CompressedProductImage == null) {
//         print("No new image selected or processed");
//         return;
//       }
//
//       // Delete old image from Firebase Storage
//       DocumentSnapshot productDoc =
//           await db.collection("PRODUCTS").doc(productId).get();
//       if (productDoc.exists) {
//         String? oldImageUrl = productDoc["PRODUCT_IMAGE"];
//         if (oldImageUrl != null && oldImageUrl.isNotEmpty) {
//           try {
//             await FirebaseStorage.instance.refFromURL(oldImageUrl).delete();
//             print("Old image deleted successfully");
//           } catch (e) {
//             print("Error deleting old image: $e");
//           }
//         }
//       }
//
//       // Upload new processed image
//       String fileName = DateTime.now().millisecondsSinceEpoch.toString();
//       Reference ref =
//           FirebaseStorage.instance.ref().child("products/$fileName.jpg");
//
//       UploadTask uploadTask = ref.putData(
//           selectedProductImage!, SettableMetadata(contentType: 'image/jpeg'));
//
//       TaskSnapshot taskSnapshot = await uploadTask;
//       String newImageUrl = await taskSnapshot.ref.getDownloadURL();
//
//       // Update Firestore document
//       await db.collection("PRODUCTS").doc(productId).update({
//         "PRODUCT_IMAGE": newImageUrl,
//         'PRODUCT_IMAGE_BASE64': base64CompressedProductImage
//       });
//
//       // Clear the selected image data
//       selectedProductImage = null;
//       base64CompressedProductImage = '';
//
//       await getAllProducts();
//       notifyListeners();
//
//       print("Product image updated successfully!");
//     } catch (e) {
//       print("Error updating product image: $e");
//     }
//   }
//
//   void removeProductImage() {
//     selectedProductImage = null;
//     notifyListeners();
//   }

  Future<void> pickProductImage(BuildContext context) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png'],
        allowMultiple: false,
      );

      if (result != null && result.files.first.bytes != null) {
        // Get file extension
        String? extension = result.files.first.extension?.toLowerCase();

        if (extension == 'jpg' || extension == 'jpeg' || extension == 'png') {
          selectedProductImage = Uint8List.fromList(result.files.first.bytes!);
          notifyListeners();
        } else {
          print("Invalid image format. Please select JPG or PNG files only");
          // Show error message to user
        }
      }
    } catch (e) {
      print("Error picking product image: $e");
    }
  }

// Upload product image to Firebase  get the URL

  Future<String> uploadProductImageToFirebase() async {
    try {
      if (selectedProductImage == null) {
        throw Exception("No product image selected");
      }

      String fileName = DateTime.now().millisecondsSinceEpoch.toString();

      SettableMetadata metadata = SettableMetadata(
        contentType: 'image/jpeg',
      );

      // Create a reference with the file name
      Reference ref =
          FirebaseStorage.instance.ref().child("products/$fileName.jpg");

      // Upload with metadata
      UploadTask uploadTask = ref.putData(selectedProductImage!, metadata);

      TaskSnapshot taskSnapshot = await uploadTask;
      String imageUrl = await taskSnapshot.ref.getDownloadURL();

      return imageUrl;
    } catch (e) {
      print("Error uploading image: $e");
      throw e;
    }
  }

// update image Product.....

  Future<void> updateProductImage(String productId) async {
    try {
      if (selectedProductImage == null) {
        print("No new image selected");
        return;
      }

      DocumentSnapshot productDoc =
          await db.collection("PRODUCTS").doc(productId).get();
      if (productDoc.exists) {
        String? oldImageUrl = productDoc["PRODUCT_IMAGE"];
        if (oldImageUrl != null && oldImageUrl.isNotEmpty) {
          await FirebaseStorage.instance.refFromURL(oldImageUrl).delete();
        }
      }

      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference ref =
          FirebaseStorage.instance.ref().child("products/$fileName.jpg");

      UploadTask uploadTask = ref.putData(
          selectedProductImage!, SettableMetadata(contentType: 'image/jpeg'));

      TaskSnapshot taskSnapshot = await uploadTask;
      String newImageUrl = await taskSnapshot.ref.getDownloadURL();

      await db.collection("PRODUCTS").doc(productId).update({
        "PRODUCT_IMAGE": newImageUrl,
      });

      selectedProductImage = null;
      await getAllProducts();
      notifyListeners();

      print("Product image updated successfully!");
    } catch (e) {
      print("Error updating product image: $e");
    }
  }

  void removeProductImage() {
    selectedProductImage = null;
    notifyListeners();
  }

// get Product Details................
  List<ProductClass> fiveGallonList = [];
  List<ProductClass> petBottlesList = [];
  List<ProductClass> accessoriesList = [];
  List<ProductClass> othersList = [];
  List<ProductClass> spareList = [];
  List<String> accessoriesNames = [];
  List<String> petBottlesNames = [];
  List<String> allProductsList = [];
  bool productLoading = false;
  Future<void> getAllProducts() async {
    try {
      if (productLoading) return;
      productLoading = true;
      notifyListeners();
      // Clear existing lists
      fiveGallonList.clear();
      petBottlesList.clear();
      spareList.clear();
      accessoriesList.clear();
      accessoriesNames.clear();
      petBottlesNames.clear();
      allProductsList.clear();

      QuerySnapshot querySnapshot = await db.collection("PRODUCTS").get();

      // Track products by name to avoid duplicates (keep the most recent one)
      Map<String, ProductClass> uniqueProducts = {};
      Map<String, DateTime> productTimestamps = {};

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String productName = data['PRODUCT_NAME'] ?? '';
        String productId = data['PRODUCT_ID'] ?? '';

        // Get timestamp for comparison (prefer most recent)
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

        // for customerWeb......
        if (data['PRODUCT_CATEGORY_NAME'] == 'Accessories') {
          if (!accessoriesNames.contains(productName)) {
            accessoriesNames.add(productName);
          }
        }
        if (data['PRODUCT_CATEGORY_NAME'] == 'Pet Bottles') {
          if (!petBottlesNames.contains(productName)) {
            petBottlesNames.add(productName);
          }
        }
        if (!allProductsList.contains(productId)) {
          allProductsList.add(productId);
        }

        ProductClass product = ProductClass.fromFirestore(data);

        // Check if we already have this product name
        if (uniqueProducts.containsKey(productName)) {
          ProductClass existingProduct = uniqueProducts[productName]!;
          String existingImage = existingProduct.productImage;
          String newImage = product.productImage;

          // Priority: 1) Product with image, 2) Most recent if both have images or both don't have images
          bool shouldReplace = false;

          if (newImage.isNotEmpty && existingImage.isEmpty) {
            // New product has image, existing doesn't - replace
            shouldReplace = true;
          } else if (newImage.isEmpty && existingImage.isNotEmpty) {
            // Existing has image, new doesn't - keep existing
            shouldReplace = false;
          } else if (productTimestamps[productName] != null &&
              productTime.isAfter(productTimestamps[productName]!)) {
            // Both have images or both don't - keep most recent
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

      // Add unique products to respective lists
      for (var product in uniqueProducts.values) {
        if (product.productCategoryName == "Five Gallon Bottle") {
          fiveGallonList.add(product);
        } else if (product.productCategoryName == "Pet Bottles") {
          petBottlesList.add(product);
          print('Pet Bottle products ${petBottlesList.length}');
        } else if (product.productCategoryName == "Accessories") {
          accessoriesList.add(product);
        } else if (product.productCategoryName == "Spare Parts") {
          spareList.add(product);
        } else if (product.productCategoryName == "Others") {
          othersList.add(product);
        }
      }

      _buildExistingCustomersProductDropdownList();
    } catch (e) {
      print('Error fetching products: $e');
      // print('Total products: ${querySnapshot.docs.length}');
    }
    productLoading = false;
    notifyListeners();
  }

  // Region list for dropdown
  List<RegionModel> _regionsList = [];

  List<RegionModel> get regionsList => _regionsList;

  // Selected regions for product form (multi-select filter)
  final Set<String> _selectedRegionIdsForProduct = {};

  bool _isRegionFilterExpandedForProduct = false;

  Set<String> get selectedRegionIdsForProduct => _selectedRegionIdsForProduct;

  bool get isRegionFilterExpandedForProduct =>
      _isRegionFilterExpandedForProduct;

  List<RegionModel> get selectedRegionsForProduct =>
      _selectedRegionIdsForProduct.isEmpty
          ? _regionsList
          : _regionsList
              .where((r) => _selectedRegionIdsForProduct.contains(r.regionId))
              .toList();

  void toggleRegionForProduct(String regionId) {
    if (_selectedRegionIdsForProduct.contains(regionId)) {
      _selectedRegionIdsForProduct.remove(regionId);
    } else {
      _selectedRegionIdsForProduct.add(regionId);
    }
    notifyListeners();
  }

  void clearSelectedRegionsForProduct() {
    _selectedRegionIdsForProduct.clear();
    notifyListeners();
  }

  void toggleRegionFilterExpandedForProduct() {
    _isRegionFilterExpandedForProduct = !_isRegionFilterExpandedForProduct;
    notifyListeners();
  }

  void closeRegionFilterExpandedForProduct() {
    if (_isRegionFilterExpandedForProduct) {
      _isRegionFilterExpandedForProduct = false;
      notifyListeners();
    }
  }

  // Controllers for each region
  final Map<String, Map<String, TextEditingController>> _regionalControllers =
      {};

  // Get region data from Firebase
  Future<void> getRegion() async {
    try {
      final QuerySnapshot snapshot = await db
          .collection("REGIONS")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        _regionsList = snapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return RegionModel(
            doc.id,
            data['REGION_NAME'] ?? '',
            false,
          );
        }).toList();

        // Initialize controllers for each region
        for (var region in _regionsList) {
          if (!_regionalControllers.containsKey(region.regionId)) {
            _regionalControllers[region.regionId] = {
              'waterPrice': TextEditingController(),
              'price': TextEditingController(),
              'discount': TextEditingController(),
              'offerPrice': TextEditingController(),
            };
          }
        }

        notifyListeners();
      }
    } catch (e) {
      print('Error fetching regions: $e');
      _regionsList = [];
      notifyListeners();
    }
  }

// Controller getters
  TextEditingController getPriceController(String regionId) {
    print(regionId + "ffffffffffff");
    _regionalControllers.putIfAbsent(
        regionId,
        () => {
              'waterPrice': TextEditingController(),
              'price': TextEditingController(),
              'discount': TextEditingController(),
              'offerPrice': TextEditingController(),
            });
    return _regionalControllers[regionId]!['price']!;
  }

  TextEditingController getDiscountController(String regionId) {
    _regionalControllers.putIfAbsent(
        regionId,
        () => {
              'waterPrice': TextEditingController(),
              'price': TextEditingController(),
              'discount': TextEditingController(),
              'offerPrice': TextEditingController(),
            });
    return _regionalControllers[regionId]!['discount']!;
  }

  TextEditingController getOfferPriceController(String regionId) {
    _regionalControllers.putIfAbsent(
        regionId,
        () => {
              'waterPrice': TextEditingController(),
              'price': TextEditingController(),
              'discount': TextEditingController(),
              'offerPrice': TextEditingController(),
            });
    return _regionalControllers[regionId]!['offerPrice']!;
  }

  TextEditingController getWaterPriceController(String regionId) {
    // Ensure the map exists
    _regionalControllers.putIfAbsent(
        regionId,
        () => {
              'waterPrice': TextEditingController(),
              'price': TextEditingController(),
              'discount': TextEditingController(),
              'offerPrice': TextEditingController(),
            });

    // Ensure 'waterPrice' key exists even if map was already created
    if (!_regionalControllers[regionId]!.containsKey('waterPrice')) {
      _regionalControllers[regionId]!['waterPrice'] = TextEditingController();
    }

    return _regionalControllers[regionId]!['waterPrice']!;
  }

  // Calculate offer price based on price and discount
  void calculateOfferPrice(String regionId) {
    final priceText = getPriceController(regionId).text.trim();
    final discountText = getDiscountController(regionId).text.trim();

    if (priceText.isEmpty || discountText.isEmpty) {
      getOfferPriceController(regionId).text = '';
      return;
    }

    try {
      final price = double.parse(priceText.replaceAll(RegExp(r'[^0-9.]'), ''));
      final discount =
          double.parse(discountText.replaceAll(RegExp(r'[^0-9.]'), ''));
      final offerPrice = price - (price * discount / 100);
      getOfferPriceController(regionId).text = offerPrice.toStringAsFixed(2);
    } catch (e) {
      print('Error calculating offer price for region: $regionId — $e');
    }

    // notifyListeners();
  }

  String getRegionIdByName(String regionName) {
    for (var region in regionsList) {
      if (region.regionName == regionName) {
        return region.regionId;
      }
    }
    return '';
  }

  String? getRegionIdByNames(String regionName) {
    try {
      return regionModelList
          .firstWhere((region) => region.regionName == regionName)
          .regionId;
    } catch (e) {
      return null; // return null if not found
    }
  }

  bool _isUpdating = false;

  bool get isUpdating => _isUpdating;

  // edit products........
  Future<void> editProductDetails(
      String productId, String docId, BuildContext context) async {
    if (_isUpdating) return; // Prevent multiple calls
    _isUpdating = true;
    notifyListeners();
    try {
      print("Updating product: $productId");
      print("Document ID: $docId");
      // Step 1: Get category ID from selected category name
      String selectedCategoryId = '';
      for (ProductCategoriesClass category in productCategoriesList) {
        if (category.productCategoryName == _selectedCategoryForProducts) {
          selectedCategoryId = category.productCategoryId;
          break;
        }
      }

      // Step 2: Get existing image if new one isn't selected
      DocumentSnapshot productSnapshot =
          await db.collection("PRODUCTS").doc(docId).get();
      String existingImageUrl = '';
      if (productSnapshot.exists) {
        existingImageUrl = productSnapshot.get("PRODUCT_IMAGE") ?? '';
      }

      String updatedImageUrl =
          (productImageUrl != null && productImageUrl!.isNotEmpty)
              ? productImageUrl!
              : existingImageUrl;

      // Step 3: Regional price map
      Map<String, dynamic> productPrices = {};

      for (var region in _regionsList) {
        final regionId = region.regionId;
        final regionName = region.regionName;

        double offPrice =
            double.tryParse(getDiscountController(regionId).text) ?? 0.0;
        double price =
            double.tryParse(getPriceController(regionId).text) ?? 0.0;
        double offerPrice =
            double.tryParse(getOfferPriceController(regionId).text) ?? 0.0;

        productPrices[regionName] = {
          "OFF_PRICE": offPrice,
          "PRICE": price,
          "OFFER_PRICE": offerPrice,
        };
      }

      await db.collection("PRODUCTS").doc(docId).set({
        "PRODUCT_ID": productId,
        "PRODUCT_NAME": productNameController.text,
        "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
        "PRODUCT_CATEGORY_ID": selectedCategoryId,
        "PRODUCT_IMAGE": updatedImageUrl,
        "PRODUCT_IMAGE_BASE64": base64CompressedProductImage,
        "PRODUCT_DESCRIPTION": productDescriptionController.text,
        "PRODUCT_PRICE": productPrices,
      }, SetOptions(merge: true));
      var stocksSnapshot = await db.collection("STOCKS").get();
      WriteBatch batch = db.batch();

      for (var stockDoc in stocksSnapshot.docs) {
        var productRefInStock = db
            .collection("STOCKS")
            .doc(stockDoc.id)
            .collection("PRODUCTS")
            .doc(productId);

        //   batch.update(productRefInStock, {
        //     "PRODUCT_NAME": productNameController.text,
        //     "NAME": productNameController.text,
        //     "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
        //     "PRODUCT_CATEGORY_ID": selectedCategoryId,
        //     "PRODUCT_IMAGE": updatedImageUrl,
        //     "PRODUCT_IMAGE_BASE64": base64CompressedProductImage,
        //     "PRODUCT_DESCRIPTION": productDescriptionController.text,
        //     "PRODUCT_PRICE": productPrices,
        //     "UPDATED_AT": FieldValue.serverTimestamp(),
        //   });
        // }
        batch.set(
          productRefInStock,
          {
            "PRODUCT_ID": productId,
            "PRODUCT_NAME": productNameController.text,
            "NAME": productNameController.text,
            "PRODUCT_CATEGORY_NAME": _selectedCategoryForProducts,
            "PRODUCT_CATEGORY_ID": selectedCategoryId,
            "PRODUCT_IMAGE": updatedImageUrl,
            "PRODUCT_IMAGE_BASE64": base64CompressedProductImage,
            "PRODUCT_DESCRIPTION": productDescriptionController.text,
            "PRODUCT_PRICE": productPrices,
            "UPDATED_AT": FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true),
        );
      }
      await batch.commit();

      // Step 4: Update WATER_PRICE in FIVE_GALLON_BOTTLE collection if it's "Five Gallon Bottle" category and "Filled Five Gallon Bottle" product
      if (_selectedCategoryForProducts == "Five Gallon Bottle" &&
          productNameController.text == "Filled Five Gallon Bottle") {
        try {
          WriteBatch waterPriceBatch = db.batch();
          bool hasUpdates = false;

          for (var region in _regionsList) {
            final regionName = region.regionName;
            final waterPriceText =
                getWaterPriceController(region.regionId).text.trim();

            // Skip if water price is empty
            if (waterPriceText.isEmpty) {
              print("⚠️ Skipping ${regionName}: Water price is empty");
              continue;
            }

            double waterPrice = double.tryParse(waterPriceText) ?? 0.0;

            if (waterPrice > 0) {
              // Update or create WATER_PRICE in FIVE_GALLON_BOTTLE collection
              // Using set() with merge: true to create document if it doesn't exist
              print(regionName);
              print(waterPrice);
              print("waterPrice124");
              final regionDocRef =
                  db.collection("FIVE_GALLON_BOTTLE").doc(regionName);
              waterPriceBatch.set(
                  regionDocRef,
                  {
                    "WATER_PRICE": waterPrice,
                    "REGION": regionName,
                  },
                  SetOptions(merge: true));

              hasUpdates = true;
              print(
                  "✅ Queued update for ${regionName}: WATER_PRICE = $waterPrice");
            } else {
              print("⚠️ Skipping ${regionName}: Water price is 0 or invalid");
            }
          }

          if (hasUpdates) {
            await waterPriceBatch.commit();
            print("✅ Water prices updated in FIVE_GALLON_BOTTLE collection");
          } else {
            print("⚠️ No water price updates to commit");
          }
        } catch (e, stackTrace) {
          print("❌ Error updating water prices in FIVE_GALLON_BOTTLE: $e");
          print("Stack trace: $stackTrace");
        }
      } else {
        print(
            "ℹ️ Skipping water price update - Category: ${_selectedCategoryForProducts}, Product: ${productNameController.text}");
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Product edited successfully!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
      await getAllProducts();
      print("Product updated successfully!");
      if (context.mounted) {
        await Future.delayed(const Duration(seconds: 1));
        if (context.mounted) {
          finish(context);
          finish(context);
        }
      }
    } catch (e) {
      print('Error updating product: $e');
    }
    _isUpdating = false;
    notifyListeners();
  }

  // get Location based Price List.................

  List<LocationPrices> accessoriesLocationPrices = [];
  List<LocationPrices> petBottlesLocationPrices = [];
  List<LocationPrices> fiveGallonLocationPrices = [];

  Future<void> getProductsPriceByCategory() async {
    try {
      accessoriesLocationPrices.clear();
      petBottlesLocationPrices.clear();
      fiveGallonLocationPrices.clear();

      var productPriceData = await db
          .collection("PRODUCTS")
          .orderBy('PRODUCT_ID', descending: true)
          .get();

      if (productPriceData.docs.isNotEmpty) {
        for (var doc in productPriceData.docs) {
          Map<String, dynamic> productData = doc.data();
          String productId = productData['PRODUCT_ID'] ?? '';
          Map<String, dynamic> priceData = productData['PRODUCT_PRICE'] ?? {};

          LocationPrice getPriceForLocation(String location) {
            var locationData = priceData[location] ?? {};
            String offPrice =
                (locationData['OFF_PRICE'] ?? 0.0).toStringAsFixed(2);
            String price = (locationData['PRICE'] ?? 0.0).toStringAsFixed(2);
            String offerPrice =
                (locationData['OFFER_PRICE'] ?? 0.0).toStringAsFixed(2);
            return LocationPrice(offPrice, price, offerPrice);
          }

          LocationPrices prices = LocationPrices(
            dubai: getPriceForLocation('Dubai'),
            abuDhabi: getPriceForLocation('Abu Dhabi'),
            alAin: getPriceForLocation('Al Ain'),
            sharjah: getPriceForLocation('Sharjah'),
            ajman: getPriceForLocation('Ajman'),
          );

          String category = productData['PRODUCT_CATEGORY_NAME'] ?? '';

          switch (category) {
            case 'Accessories':
              accessoriesLocationPrices.add(prices);
              break;
            case 'Pet Bottles':
              petBottlesLocationPrices.add(prices);
              break;
            case 'Five Gallon Bottle':
              fiveGallonLocationPrices.add(prices);
              break;
          }

          var stocksSnapshot = await db.collection("STOCKS").get();
          WriteBatch batch = db.batch();

          for (var stockDoc in stocksSnapshot.docs) {
            var productRefInStock = db
                .collection("STOCKS")
                .doc(stockDoc.id)
                .collection("PRODUCTS")
                .doc(productId);

            batch.update(productRefInStock, {
              "PRODUCT_PRICE": priceData,
              "UPDATED_AT": FieldValue.serverTimestamp(),
            });
          }

          await batch.commit();
        }
        notifyListeners();
      }
    } catch (error) {}
  }

  // Calculate Product OfferPrice Each Regionns.........

  // Dhubai Calculate.......

  void calculateDubaiOfferPrice() {
    if (productOffPriceDubaiController.text.isEmpty) return;

    String priceText = productPriceDubaiController.text;
    String offText = productOffPriceDubaiController.text;

    // Clean and parse values
    String cleanedPriceText = priceText.replaceAll(RegExp(r'[^0-9.]'), '');
    double price = double.tryParse(cleanedPriceText) ?? 0.0;

    String cleanedOffText = offText.replaceAll(RegExp(r'[^0-9.]'), '');
    double offPercentage = double.tryParse(cleanedOffText) ?? 0.0;

    if (price > 0 && offPercentage > 0) {
      double offerPrice = price - (price * offPercentage / 100);
      productOfferPriceDubaiController.text = offerPrice.toStringAsFixed(2);
    }

    notifyListeners();
  }

  // AbhuDhabi Calculate......

  void calculateAbuDhabiOfferPrice() {
    if (productOffPriceAbuDhabiController.text.isEmpty) return;

    String priceText = productPriceAbuDhabiController.text;
    String offText = productOffPriceAbuDhabiController.text;

    // Clean and parse values
    String cleanedPriceText = priceText.replaceAll(RegExp(r'[^0-9.]'), '');
    double price = double.tryParse(cleanedPriceText) ?? 0.0;

    String cleanedOffText = offText.replaceAll(RegExp(r'[^0-9.]'), '');
    double offPercentage = double.tryParse(cleanedOffText) ?? 0.0;

    if (price > 0 && offPercentage > 0) {
      double offerPrice = price - (price * offPercentage / 100);
      productOfferPriceAbuDhabiController.text = offerPrice.toStringAsFixed(2);
    }
    notifyListeners();
  }

  // AlAin Calculate........

  void calculateAlAinOfferPrice() {
    if (productOffPriceAlAinController.text.isEmpty) return;

    String priceText = productPriceAlAinController.text;
    String offText = productOffPriceAlAinController.text;

    // Clean and parse values
    String cleanedPriceText = priceText.replaceAll(RegExp(r'[^0-9.]'), '');
    double price = double.tryParse(cleanedPriceText) ?? 0.0;

    String cleanedOffText = offText.replaceAll(RegExp(r'[^0-9.]'), '');
    double offPercentage = double.tryParse(cleanedOffText) ?? 0.0;

    if (price > 0 && offPercentage > 0) {
      double offerPrice = price - (price * offPercentage / 100);
      productOfferPriceAlAinController.text = offerPrice.toStringAsFixed(2);
    }
    notifyListeners();
  }

  // Sharja Calculate.......

  void calculateSharjahOfferPrice() {
    if (productOffPriceSharjahController.text.isEmpty) return;

    String priceText = productPriceSharjaController.text;
    String offText = productOffPriceSharjahController.text;

    // Clean and parse values
    String cleanedPriceText = priceText.replaceAll(RegExp(r'[^0-9.]'), '');
    double price = double.tryParse(cleanedPriceText) ?? 0.0;

    String cleanedOffText = offText.replaceAll(RegExp(r'[^0-9.]'), '');
    double offPercentage = double.tryParse(cleanedOffText) ?? 0.0;

    if (price > 0 && offPercentage > 0) {
      double offerPrice = price - (price * offPercentage / 100);
      productOfferPriceSharjahController.text = offerPrice.toStringAsFixed(2);
    }
    notifyListeners();
  }

  // Ajman Calculate......

  void calculateAjmanOfferPrice() {
    if (productOffPriceAjmanController.text.isEmpty) return;

    String priceText = productPriceAjmanController.text;
    String offText = productOffPriceAjmanController.text;

    // Clean and parse values
    String cleanedPriceText = priceText.replaceAll(RegExp(r'[^0-9.]'), '');
    double price = double.tryParse(cleanedPriceText) ?? 0.0;

    String cleanedOffText = offText.replaceAll(RegExp(r'[^0-9.]'), '');
    double offPercentage = double.tryParse(cleanedOffText) ?? 0.0;

    if (price > 0 && offPercentage > 0) {
      double offerPrice = price - (price * offPercentage / 100);
      productOfferPriceAjmanController.text = offerPrice.toStringAsFixed(2);
    }
    notifyListeners();
  }

  // Deleted Product ..........

  Future<void> deletedProducts(String productId, BuildContext context) async {
    try {
      // UI instant update
      accessoriesList.removeWhere((product) => product.productId == productId);
      petBottlesList.removeWhere((product) => product.productId == productId);
      fiveGallonList.removeWhere((product) => product.productId == productId);
      notifyListeners();

      // Firestore delete process
      WriteBatch batch = db.batch();

      var productDoc = db.collection("PRODUCTS").doc(productId);
      batch.delete(productDoc);

      var stocksSnapshot = await db.collection("STOCKS").get();
      for (var stockDoc in stocksSnapshot.docs) {
        var productRef = db
            .collection("STOCKS")
            .doc(stockDoc.id)
            .collection("PRODUCTS")
            .doc(productId);

        batch.delete(productRef);
      }

      await batch.commit();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Deleted Successfully"),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      print('❌ Error deleting product: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error deleting: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // clear product clear
  bool showAddProduct = false;

  void showAddProductScreen() {
    showAddProduct = true;
    notifyListeners();
  }

  bool showAddCustomer = false;

  void showAddCustomerScreen() {
    showAddCustomer = true;
    notifyListeners();
  }

  void backToPreviousPage() {
    showAddProduct = false;
    notifyListeners();
  }

  void searchStaff(String item) {
    if (item != '') {
      filteredStaffList = addStaffDetailsList
          .where((element) =>
              element.staffName.toLowerCase().contains(item.toLowerCase()))
          .toList();
      notifyListeners();
    } else {
      filteredStaffList = addStaffDetailsList;
      notifyListeners();
    }
  }

  // Controllers................

  //Staff Search Controller........
  TextEditingController searchController = TextEditingController();
  TextEditingController searchCustomerController = TextEditingController();
  TextEditingController searchPhoneOrderController = TextEditingController();
  TextEditingController searchRouteController = TextEditingController();

  TextEditingController searchControllerProduct = TextEditingController();

  // product controllers.......
  TextEditingController productNameController = TextEditingController();
  TextEditingController couponSeriesController = TextEditingController();
  TextEditingController productDescriptionController = TextEditingController();

// Dubai-specific Controllers
  TextEditingController productOffPriceDubaiController =
      TextEditingController();
  TextEditingController productPriceDubaiController = TextEditingController();
  TextEditingController productOfferPriceDubaiController =
      TextEditingController();

// Abu Dhabi-specific Controllers
  TextEditingController productOffPriceAbuDhabiController =
      TextEditingController();
  TextEditingController productPriceAbuDhabiController =
      TextEditingController();
  TextEditingController productOfferPriceAbuDhabiController =
      TextEditingController();

// Al Ain-specific Controllers
  TextEditingController productOffPriceAlAinController =
      TextEditingController();
  TextEditingController productPriceAlAinController = TextEditingController();
  TextEditingController productOfferPriceAlAinController =
      TextEditingController();

// Sharjah-specific Controllers
  TextEditingController productOffPriceSharjahController =
      TextEditingController();
  TextEditingController productPriceSharjaController = TextEditingController();
  TextEditingController productOfferPriceSharjahController =
      TextEditingController();

// Ajman-specific Controllers
  TextEditingController productOffPriceAjmanController =
      TextEditingController();
  TextEditingController productPriceAjmanController = TextEditingController();
  TextEditingController productOfferPriceAjmanController =
      TextEditingController();

  ///-----------ADD COMPLAINT CATEGORY--------------------------------------------------

  TextEditingController complaintNameController = TextEditingController();
  void addComplaintCategory(
      BuildContext context, bool isNew, String oldId, String addedBy) {
    final id = (isNew || oldId.isEmpty)
        ? DateTime.now().microsecondsSinceEpoch.toString()
        : oldId;

    final now = DateTime.now();

    final newComplaint = ComplaintModel(
      id,
      complaintNameController.text.trim(),
      false,
    );

    final complaintData = {
      "COMPLAINT_ID": id,
      "COMPLAINT": complaintNameController.text.trim(),
      "ADDED_DATE": now,
      "ADDED_BY": addedBy,
    };

    if (isNew) {
      complaintCategoryList.insert(0, newComplaint);
      notifyListeners();

      db
          .collection("COMPLAINT_CATEGORY")
          .doc(id)
          .set(complaintData, SetOptions(merge: true));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text_Widget(
            text: "Successfully Added",
            color: clFFFFFF,
            fontSize: 16,
          ),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      final index =
          complaintCategoryList.indexWhere((c) => c.complaintId == oldId);
      if (index != -1) {
        complaintCategoryList[index] = ComplaintModel(
          complaintCategoryList[index].complaintId,
          complaintNameController.text.trim(),
          complaintCategoryList[index].selected,
        );
        notifyListeners();
      }

      // ✅ Update in Firestore
      db
          .collection("COMPLAINT_CATEGORY")
          .doc(oldId)
          .set(complaintData, SetOptions(merge: true));

      // ✅ Log edit
      final log = {
        "EDITED_BY": addedBy,
        "EDITED_TIME": now,
      };
      db
          .collection("COMPLAINT_CATEGORY")
          .doc(oldId)
          .collection("LOGS")
          .doc(id)
          .set(log);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text_Widget(
            text: "Edited successfully",
            color: clFFFFFF,
            fontSize: 16,
          ),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  ///get complaint category
  List<ComplaintModel> complaintCategoryList = [];

  Future<void> getComplaintCategory() async {
    try {
      final querySnapshot = await db
          .collection("COMPLAINT_CATEGORY")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      if (querySnapshot.docs.isEmpty) {
        complaintCategoryList.clear();
        notifyListeners();
        return;
      }

      complaintCategoryList = querySnapshot.docs.map((doc) {
        final data = doc.data();
        return ComplaintModel(
          data["COMPLAINT_ID"]?.toString() ?? doc.id,
          data["COMPLAINT"]?.toString() ?? "",
          false,
        );
      }).toList();

      notifyListeners();
    } catch (e, stackTrace) {
      debugPrint("Error fetching complaint categories: $e");
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  ///clear complaint category
  void clearComplaintCategory() {
    complaintNameController.clear();
    editingComplaintId = "";
    notifyListeners();
  }

  ///delete complaint category type

  Future<void> deleteComplaintCategory(
    BuildContext context,
    String complaintId,
    String addedBy,
  ) async {
    try {
      complaintCategoryList
          .removeWhere((item) => item.complaintId == complaintId);

      final docRef = db.collection("COMPLAINT_CATEGORY").doc(complaintId);
      final snapshot = await docRef.get();

      if (!snapshot.exists) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Complaint not found"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final data = Map<String, dynamic>.from(snapshot.data() ?? {});
      data["DELETED_BY"] = addedBy;
      data["DELETED_TIME"] = DateTime.now();

      await db
          .collection("DELETED_COMPLAINT_CATEGORY")
          .doc(complaintId)
          .set(data);

      await docRef.delete();
      if (selectedComplaintId == complaintId) {
        selectedComplaintId = null;
      }
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Complaint deleted successfully"),
          backgroundColor: Colors.green,
        ),
      );

      notifyListeners();
    } catch (e, stackTrace) {
      debugPrint("Error deleting complaint category: $e");
      debugPrintStack(stackTrace: stackTrace);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Failed to delete complaint"),
          backgroundColor: Colors.red,
        ),
      );

      notifyListeners();
    }
  }

  String? selectedComplaintId;

  void toggleComplaintSelection(String complaintId) {
    if (selectedComplaintId == complaintId) {
      selectedComplaintId = null;
    } else {
      selectedComplaintId = complaintId;
    }
    notifyListeners();
  }

  ///edit complaint category
  String? editingComplaintId;
  void editComplaintCategory(ComplaintModel item) {
    complaintNameController.text = item.complaintName;
    editingComplaintId = item.complaintId;
    notifyListeners();
  }

  /// ------------------------ADD OFFER----------------------------------

  String _selectedOfferRegion = '';

  String get selectedOfferRegion => _selectedOfferRegion;

  void updateOfferRegion(String newRegion) {
    _selectedOfferRegion = newRegion;
    notifyListeners();
  }

  // Image Management
  Uint8List? offerImage;
  final ImagePicker pickerOffer = ImagePicker();
  bool isLoadingOffer = false;
  String editOfferImage = "";

  Future<void> imageFromGalleryOffer(BuildContext context) async {
    try {
      final pickedFile = await pickerOffer.pickImage(
        source: ImageSource.gallery,
        imageQuality: 15,
      );

      if (pickedFile != null) {
        offerImage = await pickedFile.readAsBytes();
        notifyListeners();
      }
    } catch (e) {
      print("Error picking image: $e");
      throw Exception('Failed to pick image: $e');
    }
  }

  ///correct code but issue in editing
  // Future <void> addOffer(BuildContext context, String from, String oldId) async {
  //   try {
  //     isLoadingOffer = true;
  //     notifyListeners();
  //
  //     if (_selectedOfferRegion.isEmpty) {
  //       throw Exception('Please select a region first');
  //     }
  //
  //     String downloadUrl = "";
  //     String id = from == "NEW" ? DateTime.now().microsecondsSinceEpoch.toString() : oldId;
  //     HashMap<String,dynamic>offerMap = HashMap();
  //     offerMap["OFFER_ID"] = id;
  //     offerMap["ADDED_DATE"] = DateTime.now();
  //     offerMap["OFFER_REGION"] = _selectedOfferRegion;
  //     offerMap["ADDED_BY"] = "";
  //
  //     // **1. Compress the image before uploading**
  //     if (offerImage != null) {
  //       try {
  //         Uint8List compressedImage = await compressImage(offerImage!);
  //         String time = DateTime.now().millisecondsSinceEpoch.toString();
  //         Reference reference = FirebaseStorage.instance.ref().child('Images/offers/$time');
  //
  //         await reference.putData(
  //           compressedImage,
  //           SettableMetadata(contentType: 'image/jpeg'),
  //         );
  //
  //         downloadUrl = await reference.getDownloadURL();
  //         offerMap["OFFER_IMAGE"] = downloadUrl;
  //       } catch (e) {
  //         throw Exception('Failed to upload image: $e');
  //       }
  //     } else if (editOfferImage.isNotEmpty) {
  //       offerMap["OFFER_IMAGE"] = editOfferImage;
  //     } else {
  //       throw Exception('Please select an image');
  //     }
  //
  //     // **2. Use batch write for faster execution**
  //     WriteBatch batch = db.batch();
  //     batch.set(db.collection("OFFERS").doc(id), offerMap, SetOptions(merge: true));
  //
  //     await batch.commit(); // Perform all writes in a single operation
  //
  //     // Show SnackBar after successful operation
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         backgroundColor: Colors.green,
  //         content: Text_Widget(text:
  //           from == "NEW" ? "Successfully added offer" : "Successfully updated offer",fontSize: 14,fontweight: FontWeight.w400,
  //          color: Colors.white),
  //         ),
  //
  //     );
  //     back(context);
  //
  //     if (from == "NEW") {
  //       OfferModel newOffer = OfferModel(id, _selectedOfferRegion, downloadUrl);
  //       offerModelList.insert(0, newOffer);
  //     }
  //     if(from=="EDIT"){
  //       HashMap<String, Object> logmap = HashMap();
  //       logmap["EDITED_BY"] = "";
  //       logmap["EDITED_TIME"] = DateTime.now();
  //       db
  //           .collection("OFFERS")
  //           .doc(oldId)
  //           .collection("LOGS")
  //           .doc(id)
  //           .set(logmap, SetOptions(merge: true));
  //     }
  //     await getAllOffers();
  //
  //     _selectedOfferRegion = '';
  //     offerImage = null;
  //     editOfferImage = "";
  //
  //     isLoadingOffer = false;
  //     notifyListeners();
  //   } catch (e) {
  //     isLoadingOffer = false;
  //     notifyListeners();
  //
  //     //Show error message
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         backgroundColor: Colors.red,
  //         content: Text_Widget(text:
  //           'Failed to add offer: $e',fontSize:15,color: Colors.white,fontweight: FontWeight.w400,),
  //
  //       ),
  //     );
  //   }
  // }

  Future<void> addOffer(BuildContext context, String from, String oldId) async {
    try {
      isLoadingOffer = true;
      notifyListeners();

      String id = from == "NEW"
          ? DateTime.now().microsecondsSinceEpoch.toString()
          : oldId;
      HashMap<String, dynamic> offerMap = HashMap();
      offerMap["OFFER_ID"] = id;
      offerMap["ADDED_DATE"] = DateTime.now();
      offerMap["ADDED_BY"] = "";

      // Handle region updates
      if (_selectedOfferRegion.isNotEmpty) {
        offerMap["OFFER_REGION"] = _selectedOfferRegion;
      } else if (from == "NEW") {
        // Only require region for new offers
        throw Exception('Please select a region first');
      }

      // Handle image updates
      if (offerImage != null) {
        // New image selected
        try {
          Uint8List compressedImage = await compressImage(offerImage!);
          String time = DateTime.now().millisecondsSinceEpoch.toString();
          Reference reference =
              FirebaseStorage.instance.ref().child('Images/offers/$time');

          await reference.putData(
            compressedImage,
            SettableMetadata(contentType: 'image/jpeg'),
          );

          String downloadUrl = await reference.getDownloadURL();
          offerMap["OFFER_IMAGE"] = downloadUrl;
        } catch (e) {
          throw Exception('Failed to upload image: $e');
        }
      } else if (editOfferImage.isNotEmpty) {
        // Keep existing image
        offerMap["OFFER_IMAGE"] = editOfferImage;
      } else if (from == "NEW") {
        // Only require image for new offers
        throw Exception('Please select an image');
      }

      // Validate that at least one field is being updated for edits
      if (from == "EDIT" && offerMap.length <= 3) {
        // 3 is the count of default fields (ID, DATE, ADDED_BY)
        throw Exception('Please make at least one change to update');
      }

      // Use batch write for faster execution
      WriteBatch batch = db.batch();
      batch.set(
          db.collection("OFFERS").doc(id), offerMap, SetOptions(merge: true));

      // Add edit log if editing
      if (from == "EDIT") {
        HashMap<String, Object> logmap = HashMap();
        logmap["EDITED_BY"] = "";
        logmap["EDITED_TIME"] = DateTime.now();
        batch.set(db.collection("OFFERS").doc(oldId).collection("LOGS").doc(id),
            logmap, SetOptions(merge: true));
      }

      await batch.commit();

      // Update local state if new offer
      if (from == "NEW" && offerMap.containsKey("OFFER_IMAGE")) {
        OfferModel newOffer = OfferModel(
            id, offerMap["OFFER_REGION"] ?? "", offerMap["OFFER_IMAGE"]);
        offerModelList.insert(0, newOffer);
      }

      // Reset state
      _selectedOfferRegion = '';
      offerImage = null;
      editOfferImage = "";

      // Refresh offers list
      await getAllOffers();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          content: Text_Widget(
              text: from == "NEW"
                  ? "Successfully created a new offer."
                  : "The existing offer has been successfully updated.",
              fontSize: 14,
              fontweight: FontWeight.w400,
              color: Colors.white),
        ),
      );

      back(context);

      isLoadingOffer = false;
      notifyListeners();
    } catch (e) {
      isLoadingOffer = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text_Widget(
            text: 'Failed to add offer: $e',
            fontSize: 15,
            color: Colors.white,
            fontweight: FontWeight.w400,
          ),
        ),
      );
    }
  }

  void clearOffer() {
    _selectedOfferRegion = "";
    offerImage = null;
  }

  Future<Uint8List> compressImage(Uint8List imageBytes) async {
    return await FlutterImageCompress.compressWithList(
      imageBytes,
      minWidth: 600,
      minHeight: 1200,
      quality: 70, // Reduce quality to speed up upload
    );
  }

  List<OfferModel> offerModelList = [];

  Future<void> getAllOffers() async {
    print('Fetching offers from Firestore...');

    try {
      final snapshot = await db
          .collection("OFFERS")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      print("Fetched ${snapshot.docs.length} offers from Firestore");
      offerModelList.clear();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> offer = element.data() as Map<String, dynamic>;

          // Validate image URL
          String imageUrl = offer["OFFER_IMAGE"] ?? "";
          if (imageUrl.isNotEmpty && Uri.tryParse(imageUrl) != null) {
            offerModelList.add(
                OfferModel(element.id, offer["OFFER_REGION"] ?? "", imageUrl));
          } else {
            print("Invalid or empty image URL for offer: ${element.id}");
            // Still add the offer but with empty image URL
            offerModelList
                .add(OfferModel(element.id, offer["OFFER_REGION"] ?? "", ""));
          }
        }
        print("Processed ${offerModelList.length} offers");
      }
      notifyListeners();
    } catch (error) {
      print("Error fetching offers: $error");
      // Handle error appropriately - maybe show a snackbar or error message
    }
  }

  Future<void> deleteOffer(BuildContext context, String offerId) async {
    try {
      DocumentSnapshot value = await db.collection("OFFERS").doc(offerId).get();

      if (value.exists) {
        Map<String, dynamic> delRegions =
            Map<String, dynamic>.from(value.data() as Map);
        delRegions["DELETED_BY"] = "";
        delRegions["DELETED_TIME"] = DateTime.now();

        await db.collection("DELETED_OFFERS").doc(offerId).set(delRegions);
        await db.collection("OFFERS").doc(offerId).delete();

        // Remove the item from the local list
        offerModelList.removeWhere((item) => item.offerId == offerId);

        notifyListeners();

        // Refresh the list from Firebase
        await getAllOffers();
      }
    } catch (e) {
      print("Error deleting offers: $e");
    }
  }

  Future<void> editOffers(BuildContext context, String offerId) async {
    try {
      // Find the offer in the current list
      final offerToEdit = offerModelList.firstWhere(
        (offer) => offer.offerId == offerId,
        orElse: () => throw Exception("Offer not found"),
      );

      // Set the selected region
      _selectedOfferRegion = offerToEdit.regionName;

      // Load the image from network
      // if (offerToEdit.offerImage.isNotEmpty) {
      //   try {
      //     // final http.Response response =
      //     // await http.get(Uri.parse(offerToEdit.offerImage));
      //     if (response.statusCode == 200) {
      //       offerImage = response.bodyBytes;
      //     } else {
      //       print("Failed to load image: ${response.statusCode}");
      //       offerImage = null;
      //     }
      //   } catch (e) {
      //     print("Error loading image: $e");
      //     offerImage = null;
      //   }
      // } else {
      //   offerImage = null;
      // }

      notifyListeners();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.red,
        content: Text_Widget(
          text: 'Error preparing offer for edit: $e',
          color: whiteFFFF,
          fontweight: FontWeight.w400,
          fontSize: 15,
        ),
      ));
    }
  }

  ///-----------------------------------------------------------------------------------------------------------------
// list mouse Pointer container selection..............
  int _hoveredIndex = -1;

  int get hoveredIndex => _hoveredIndex;

  void setHoveredIndex(int index) {
    _hoveredIndex = index;
    notifyListeners();
  }

  void resetHoveredIndex() {
    _hoveredIndex = -1;
    notifyListeners();
  }

  bool isHovered(int index) {
    return _hoveredIndex == index;
  }

  // Manage Notification functions.......................

  // JobRole DropDown......

  // String _selectedJobRoleNotification = '';
  bool _jobRoleEditableNotification = true;
  bool _showAllStaffJobRoleNotification = true;

  List<String> _selectedJobRoleNotification = [];
  List<String> get selectedJobRoleNotification => _selectedJobRoleNotification;

  bool get jobRoleEditableNotification => _jobRoleEditableNotification;

  bool get showAllStaffJobRoleNotification => _showAllStaffJobRoleNotification;

  void toggleJobRole(String role) {
    if (_selectedJobRoleNotification.contains(role)) {
      _selectedJobRoleNotification.remove(role);
    } else {
      _selectedJobRoleNotification.add(role);
    }
    notifyListeners();
  }

  void setAllJobRoles(List<String> roles) {
    _selectedJobRoleNotification = roles;
    notifyListeners();
  }

  void updateJobRoleNotification(String role) {
    if (_jobRoleEditableNotification) {
      if (_selectedJobRoleNotification.contains(role)) {
        _selectedJobRoleNotification.remove(role); // unselect
      } else {
        _selectedJobRoleNotification.add(role); // select
      }

      _showAllStaffJobRoleNotification = false;

      print("Updated Job Roles: $_selectedJobRoleNotification");

      notifyListeners();
    }
  }

  // Region Multiple..........

  String _selectedNotificationRegion = '';
  bool _isNotificationEditable = false;
  bool _showAllNotification = true;

  bool get showAllNotification => _showAllNotification;

  String get selectedNotificationRegion => _selectedNotificationRegion;

  bool get isNotificationEditable => _isNotificationEditable;

  List<String> _selectedNotificationRegions = [];

  List<String> get selectedNotificationRegions => _selectedNotificationRegions;

  void updateNotificationRegions(List<String> newRegions) {
    _selectedNotificationRegions = newRegions;
    notifyListeners();
  }

  void updateNotificationRegion(String newRegion) {
    _selectedNotificationRegion = newRegion;
    _showAllNotification = false;
    notifyListeners();
  }

  void setSelectedNotificationRegion(String region) {
    _selectedNotificationRegion = region;
    notifyListeners();
  }

  void toggleNotificationEditMode(bool value) {
    _isNotificationEditable = value;
    notifyListeners();
  }

  // JobRole Tab Bar......

  String _selectedEmp = 'All';

  String get selectedEmp => _selectedEmp;

  void setSelectedEmp(String employee) {
    _selectedEmp = employee;
    notifyListeners();
  }

  // Route DropDown..........
  String _selectedNotificationRoute = '';
  bool _isNotificationEditablee = false;

  String get selectedNotificationRoute => _selectedNotificationRoute;

  bool get isNotificationEditablee => _isNotificationEditablee;

  List<String> _selectedNotificationRoutes = [];

  List<String> get selectedNotificationRoutes => _selectedNotificationRoutes;

  void updateNotificationRoutes(List<String> newRoutes) {
    _selectedNotificationRoutes = newRoutes;
    notifyListeners();
  }

  void updateNotificationRoute(String newRoute) {
    _selectedNotificationRoute = newRoute;
    notifyListeners();
  }

  void setSelectedNotificationRoute(String route) {
    _selectedNotificationRoute = route;
    notifyListeners();
  }

  void toggleNotificationEditModee(bool value) {
    _isNotificationEditable = value;
    notifyListeners();
  }

  // Add Notification................

  TextEditingController notificationTitleController = TextEditingController();
  TextEditingController notificationDescriptionController =
      TextEditingController();

  void addNotification(BuildContext context) async {
    String notificationId = DateTime.now().millisecondsSinceEpoch.toString();

    // Get region IDs based on selected region names
    List<String> selectedRegionIdsForNotification = [];
    for (String regionName in _selectedNotificationRegions) {
      for (RegionModel region in regionModelList) {
        if (region.regionName == regionName) {
          selectedRegionIdsForNotification.add(region.regionId);
          break;
        }
      }
    }

    // Get route IDs based on selected route numbers
    List<String> selectedRouteIdsForNotification = [];
    for (String routeNo in _selectedNotificationRoutes) {
      for (RouteDetails route in routeDetailsList) {
        if (route.routeNo == routeNo) {
          selectedRouteIdsForNotification.add(route.routeId);
          break;
        }
      }
    }

    // Prepare notification data for Firestore
    Map<String, dynamic> addNotifications = {
      "NOTIFICATION_ADDED_BY": "ADMIN",
      "NOTIFICATION_ADDED_TIME": DateTime.now(),
      "NOTIFICATION_ID": notificationId,
      "NOTIFICATION_ROUTES_ID": selectedRouteIdsForNotification,
      "NOTIFICATION_REGION_ID": selectedRegionIdsForNotification,
      "NOTIFICATION_REGION": _selectedNotificationRegions,
      "NOTIFICATION_JOB_ROLE": _selectedJobRoleNotification,
      "NOTIFICATION_ROUTES": _selectedNotificationRoutes,
      "NOTIFICATION_TITLE": notificationTitleController.text.trim(),
      "NOTIFICATION_DESCRIPTION": notificationDescriptionController.text.trim(),
      "VIEWED_BY": [],
    };

    // Create NotificationClass instance
    String formattedTime =
        DateTime.now().toString(); // You can format this as needed
    NotificationClass newNotification = NotificationClass(
      notificationId,
      notificationTitleController.text.trim(),
      notificationDescriptionController.text.trim(),
      "ADMIN",
      formattedTime,
      _selectedJobRoleNotification,
      selectedRegionIdsForNotification,
      _selectedNotificationRegions,
      selectedRouteIdsForNotification,
      _selectedNotificationRoutes,
    );

    // Upload to Firestore (full list reload happens in getNotification)
    await db
        .collection("NOTIFICATIONS")
        .doc(notificationId)
        .set(addNotifications, SetOptions(merge: true));

    // Refresh notifications
    await getNotification(isInitialLoad: true);

    notifyListeners();
  }

  // get the NOtification ..........

  List<NotificationClass> notificationList = [];
  List<NotificationClass> _filteredStaffListForNotification = [];

  /// Manage Notifications screen: text filter (title + description).
  String _notificationListSearchQuery = '';

  /// Manage Notifications screen: route filter ('' / All = no filter).
  String _notificationListRouteFilter = '';

  /// Job role tab selection cached for pagination ([getNotification] has no [BuildContext]).
  String _cachedNotificationJobRoleFilter = 'All';

  String get notificationListRouteFilterForDropdown =>
      _notificationListRouteFilter.isEmpty
          ? 'All'
          : _notificationListRouteFilter;

  bool _notificationPassesManageFilters(NotificationClass n) {
    final region = _selectedNotificationRegion.trim();
    if (region.isNotEmpty) {
      final rl = region.toLowerCase();
      if (!n.notificationRegionName.any((x) => x.trim().toLowerCase() == rl)) {
        return false;
      }
    }

    final route = _notificationListRouteFilter.trim();
    if (route.isNotEmpty && route != 'All') {
      final tl = route.toLowerCase();
      if (!n.notificationRouteName.any((x) => x.trim().toLowerCase() == tl)) {
        return false;
      }
    }

    final role = _cachedNotificationJobRoleFilter.trim();
    if (role.isNotEmpty && role != 'All') {
      final jl = role.toLowerCase();
      if (!n.notificationJobRole.any((x) => x.trim().toLowerCase() == jl)) {
        return false;
      }
    }

    final q = _notificationListSearchQuery.trim().toLowerCase();
    if (q.isNotEmpty) {
      final title = n.notificationTitle.toLowerCase();
      final desc = n.notificationDescription.toLowerCase();
      if (!title.contains(q) && !desc.contains(q)) return false;
    }

    return true;
  }

  /// Rebuild [_filteredStaffListForNotification] from [notificationList].
  /// Pass [context] when job role should follow [DashboardScreenProviderForAdmin.selectedEmployee].
  void applyNotificationFilters(BuildContext? context) {
    if (context != null) {
      try {
        final dash = Provider.of<DashboardScreenProviderForAdmin>(context,
            listen: false);
        _cachedNotificationJobRoleFilter = dash.selectedEmployee ?? 'All';
      } catch (_) {}
    }

    _filteredStaffListForNotification =
        notificationList.where(_notificationPassesManageFilters).toList();
    notifyListeners();
  }

  void setNotificationListSearchQuery(String q, BuildContext context) {
    _notificationListSearchQuery = q;
    applyNotificationFilters(context);
  }

  void setNotificationListRouteFilter(String? route, BuildContext context) {
    if (route == null || route.isEmpty || route == 'All') {
      _notificationListRouteFilter = '';
    } else {
      _notificationListRouteFilter = route;
    }
    applyNotificationFilters(context);
  }

  /// True when search, region, route, or job-role tab filters are active.
  bool get hasActiveManageNotificationFilters {
    if (_notificationListSearchQuery.trim().isNotEmpty) return true;
    if (_selectedNotificationRegion.trim().isNotEmpty) return true;
    if (_notificationListRouteFilter.trim().isNotEmpty) return true;
    if (_cachedNotificationJobRoleFilter.trim().isNotEmpty &&
        _cachedNotificationJobRoleFilter != 'All') {
      return true;
    }
    return false;
  }

  /// Clears search, region, route, and job-role tab on Manage Notifications.
  void resetManageNotificationFilters(BuildContext context) {
    _notificationListSearchQuery = '';
    _notificationListRouteFilter = '';
    _selectedNotificationRegion = '';
    _showAllNotification = true;
    _cachedNotificationJobRoleFilter = 'All';
    try {
      Provider.of<DashboardScreenProviderForAdmin>(context, listen: false)
          .setSelectedEmployee('All');
    } catch (_) {}
    applyNotificationFilters(context);
  }

  DocumentSnapshot? _lastDocument;
  bool _hasMore = true;

  bool get hasMore => _hasMore;

  int limit = 20;

// FIXED getNotification method with proper pagination
  Future<void> getNotification({bool isInitialLoad = false}) async {
    // Reset pagination before checking [_hasMore]. Otherwise a prior fetch
    // that returned fewer than [limit] docs leaves [_hasMore] false and blocks
    // every later full refresh (e.g. after create — new item never appears).
    if (isInitialLoad) {
      notificationList.clear();
      filteredStaffListForNotification.clear();
      _lastDocument = null;
      _hasMore = true;
    }

    // Prevent duplicate calls
    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    notifyListeners();

    try {
      Query query = db
          .collection("NOTIFICATIONS")
          .where("NOTIFICATION_ADDED_BY", isEqualTo: "ADMIN")
          .orderBy('NOTIFICATION_ADDED_TIME', descending: true)
          .limit(limit);

      if (_lastDocument != null) {
        query = query.startAfterDocument(_lastDocument!);
      }

      QuerySnapshot datas = await query.get();
      print("Fetched ${datas.docs.length} new notifications");

      if (datas.docs.isEmpty) {
        _hasMore = false;
        _isLoading = false;
        applyNotificationFilters(null);
        notifyListeners();
        return;
      }

      _lastDocument = datas.docs.last;

      // Check if we got fewer docs than limit - means no more data
      if (datas.docs.length < limit) {
        _hasMore = false;
      }

      // Process new documents
      List<NotificationClass> newNotifications = [];
      for (var element in datas.docs) {
        Map<String, dynamic> map = element.data() as Map<String, dynamic>;

        List<String> routesNameForNotification =
            toStringList(map["NOTIFICATION_ROUTES"]);
        List<String> routeIdsForNotification =
            toStringList(map["NOTIFICATION_ROUTES_ID"]);
        List<String> regionNameForNotification =
            toStringList(map["NOTIFICATION_REGION"]);
        List<String> regionIdsForNotification =
            toStringList(map["NOTIFICATION_REGION_ID"]);
        List<String> jobRoles = toStringList(map["NOTIFICATION_JOB_ROLE"]);

        String formattedTime = "";
        if (map["NOTIFICATION_ADDED_TIME"] != null) {
          Timestamp timestamp = map["NOTIFICATION_ADDED_TIME"];
          DateTime dateTime = timestamp.toDate();
          formattedTime = DateFormat("dd-MM-yyyy hh:mm a").format(dateTime);
        }

        newNotifications.add(NotificationClass(
          map["NOTIFICATION_ID"] ?? '',
          map["NOTIFICATION_TITLE"] ?? '',
          map["NOTIFICATION_DESCRIPTION"] ?? '',
          map["NOTIFICATION_ADDED_BY"] ?? '',
          formattedTime,
          jobRoles,
          regionIdsForNotification,
          regionNameForNotification,
          routeIdsForNotification,
          routesNameForNotification,
        ));
      }

      // Add new notifications to master list
      notificationList.addAll(newNotifications);

      applyNotificationFilters(null);
    } catch (e) {
      print("Error loading notifications: $e");
      _hasMore = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<String> toStringList(dynamic value) {
    if (value == null) return [];

    if (value is List) {
      // Convert each item to String
      return value.map((e) => e.toString()).toList();
    }

    // If single string → convert to one-item list
    return [value.toString()];
  }
  // filtter list for notification.........

  List<NotificationClass> get filteredStaffListForNotification =>
      _filteredStaffListForNotification;

  void filterForNotification(String? region, BuildContext context) {
    // Reset route when region changes (routes are scoped to region).
    _notificationListRouteFilter = '';

    if (region == null || region == 'All') {
      _selectedNotificationRegion = '';
      _showAllNotification = true;
    } else {
      _selectedNotificationRegion = region;
      _showAllNotification = false;
    }
    applyNotificationFilters(context);
  }

// get Count for Jobrole tab......
  int getCountForJobroleNotificationFilter(String regionName, String? jobRole) {
    bool matches(NotificationClass staff) {
      if (regionName != 'All' && regionName.isNotEmpty) {
        final rl = regionName.trim().toLowerCase();
        if (!staff.notificationRegionName
            .any((x) => x.trim().toLowerCase() == rl)) {
          return false;
        }
      }
      if (jobRole != null && jobRole.isNotEmpty && jobRole != 'All') {
        final jl = jobRole.trim().toLowerCase();
        if (!staff.notificationJobRole
            .any((x) => x.trim().toLowerCase() == jl)) {
          return false;
        }
      }
      return true;
    }

    return notificationList.where(matches).length;
  }

  // get count for region tab..........

  int getCountForRegionForNotificationRegion(
      String regionName, String? jobRole) {
    try {
      return getCountForJobroleNotificationFilter(regionName, jobRole);
    } catch (e) {
      print("Error in getCountForRegionForNotificationRegion: $e");
      return 0;
    }
  }

  // clear tab .........
  void clearRegionSelectionNotification() {
    _showAllNotification = true;
    _selectedNotificationRegion = '';
    _notificationListRouteFilter = '';
    applyNotificationFilters(null);
  }

  // pass the list page to edit page ............
  void setSelectedNotificationRegions(List<String> regions) {
    _selectedNotificationRegions = regions;
    notifyListeners();
  }

  void setSelectedNotificationRoutes(List<String> routes) {
    _selectedNotificationRoutes = routes;
    notifyListeners();
  }

  // Update Notifications.......

  void editNotifications(BuildContext context, String notificationId) {
    List<String> selectedRegionIdsForNotification = [];
    for (String regionName in _selectedNotificationRegions) {
      for (RegionModel region in regionModelList) {
        if (region.regionName == regionName) {
          selectedRegionIdsForNotification.add(region.regionId);
          break;
        }
      }
    }

    // Get route IDs
    List<String> selectedRouteIdForNotification = [];
    for (String routeNo in _selectedNotificationRoutes) {
      for (RouteDetails route in routeDetailsList) {
        if (route.routeNo == routeNo) {
          selectedRouteIdForNotification.add(route.routeId);
          break;
        }
      }
    }

    Map<String, dynamic> addNotifications = {
      "NOTIFICATION_ADDED_BY": "",
      "NOTIFICATION_ADDED_TIME": DateTime.now(),
      "NOTIFICATION_ID": notificationId,
      "NOTIFICATION_ROUTES_ID": selectedRouteIdForNotification,
      "NOTIFICATION_REGION_ID": selectedRegionIdsForNotification,
      "NOTIFICATION_REGION": _selectedNotificationRegions,
      "NOTIFICATION_JOB_ROLE": _selectedJobRoleNotification,
      "NOTIFICATION_ROUTES": _selectedNotificationRoutes,
      "NOTIFICATION_TITLE": notificationTitleController.text.trim(),
      "NOTIFICATION_DESCRIPTION": notificationDescriptionController.text.trim(),
    };

    Future.microtask(() {
      db
          .collection("NOTIFICATIONS")
          .doc(notificationId)
          .set(addNotifications, SetOptions(merge: true));
    });

    // Log Collection
    String logId = DateTime.now().millisecondsSinceEpoch.toString();
    db
        .collection("NOTIFICATIONS")
        .doc(logId)
        .collection("LOGS")
        .doc(logId)
        .set({
      "EDITED_BY": '',
      "EDITED_TIME": DateTime.now(),
    });

    // ---- 🟢 Update local lists ----
    String formattedTime = DateTime.now().toString();

    NotificationClass updatedNotification = NotificationClass(
      notificationId,
      notificationTitleController.text.trim(),
      notificationDescriptionController.text.trim(),
      "ADMIN",
      formattedTime,
      _selectedJobRoleNotification,
      selectedRegionIdsForNotification,
      _selectedNotificationRegions,
      selectedRouteIdForNotification,
      _selectedNotificationRoutes,
    );

    // Update notificationList
    int existingIndex = notificationList.indexWhere(
        (notification) => notification.notificationId == notificationId);
    if (existingIndex != -1) {
      notificationList[existingIndex] = updatedNotification;
    }

    // Update filtered list if exists
    int filteredIndex = _filteredStaffListForNotification.indexWhere(
        (notification) => notification.notificationId == notificationId);
    if (filteredIndex != -1) {
      _filteredStaffListForNotification[filteredIndex] = updatedNotification;
    }

    applyNotificationFilters(null);

    notifyListeners();

    // Optionally refresh from Firestore
    // getNotification(isInitialLoad: true);
  }

  bool deleteNotiBool = false;

  Future<void> deletedNotifications(
      String notificationId, BuildContext context) async {
    deleteNotiBool = true;
    notifyListeners();

    // Fetch notification data
    var notificationData =
        await db.collection("NOTIFICATIONS").doc(notificationId).get();

    if (notificationData.exists) {
      Map<String, dynamic> notificatios = notificationData.data()!;

      await db.collection("DELETED_NOTIFICATIONS").doc(notificationId).set({
        ...notificatios,
        "DELETED_BY": "",
        "DELETED_TIME": DateTime.now(),
      });

      await db.collection("NOTIFICATIONS").doc(notificationId).delete();

      notificationList
          .removeWhere((item) => item.notificationId == notificationId);
      _filteredStaffListForNotification
          .removeWhere((item) => item.notificationId == notificationId);

      notifyListeners();

      // Success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Center(child: Text("Deleted Successfully")),
          backgroundColor: Colors.green,
        ),
      );

      deleteNotiBool = false;
      notifyListeners();

      finish(context);

      // Optionally refresh notifications
      // await getNotification();
    }
  }

  String notificationRegion = '';

  void setNotificationPageRegion(String region) {
    notificationRegion = region;
    notifyListeners();
  }

  String notificationRoutes = '';

  void setNotificationPageRoutes(String region) {
    notificationRoutes = region;
    notifyListeners();
  }

// clear notification ...
  void clearNotificationFields() {
    notificationTitleController.clear();
    notificationDescriptionController.clear();
    _selectedNotificationRegions.clear();
    _selectedNotificationRoutes.clear();
    _selectedJobRoleNotification.clear();
    notifyListeners();
  }

  //TextEditingControllersFor Add Customer
  final TextEditingController streetNameControllerForAddCustomer =
      TextEditingController();
  final TextEditingController currentWeeklyConsumptionControllerForAddCustomer =
      TextEditingController();
  final TextEditingController customerNameControllerForAddCustomer =
      TextEditingController();
  final TextEditingController mainRoadControllerForAddCustomer =
      TextEditingController();
  final TextEditingController weeklyConsumptionControllerForAddCustomer =
      TextEditingController();
  final TextEditingController bottlePrizeControllerForAddCustomer =
      TextEditingController();
  final TextEditingController mobileNumberControllerForAddCustomer =
      TextEditingController();
  final TextEditingController landMarkControllerForAddCustomer =
      TextEditingController();
  final TextEditingController numberOfDispenserControllerForAddCustomer =
      TextEditingController();
  final TextEditingController whatsappNumberControllerForAddCustomer =
      TextEditingController();

  final TextEditingController emailControllerForAddCustomer =
      TextEditingController();
  final TextEditingController buildingNumberControllerForAddCustomer =
      TextEditingController();
  final TextEditingController floorControllerForAddCustomer =
      TextEditingController();
  final TextEditingController roomNumberControllerForAddCustomer =
      TextEditingController();
  final TextEditingController remarkControllerForAddCustomer =
      TextEditingController();
  final TextEditingController locatrionControllerForAddCustomer =
      TextEditingController();
  final TextEditingController buildingLocationControllerForAddCustomer =
      TextEditingController();

  final TextEditingController addNewRouteController = TextEditingController();
  final TextEditingController addNewRouteDescriptionController =
      TextEditingController();
  TextEditingController jobRollNameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController currentSupplierController =
      TextEditingController();
  final TextEditingController buildingNameControllerForAddCustomer =
      TextEditingController();
  final TextEditingController searchControllerForAddCustomer =
      TextEditingController();

  int? customersCount;

  int customerIndex = 0;
  List<SupplierModel> _suppliersList = [];

  List<SupplierModel> get suppliersList => _suppliersList;
  List<CustomerTypeModel> _customerTypes = [];

  // List<String> get customerTypeNames =>
  //     _customerTypes.map((type) => type.custName).toList();
  final List<String> customerCategoryList = [
    "Residence Customer",
    "Watchman",
    "Corporate Customer",
    "Shop",
  ];

  List<String> get customerTypeNames => customerCategoryList;
  List<String> _jobRoles = [];

  List<String> get jobRoles => _jobRoles;
  List<String> _jobRolesForCustomer = [
    'Admin',
    'Sales Executive',
    'Salesman',
    'Customer Care'
  ];
  String? selectedJobRoleforCustomerlist;

  void filterCustomersByJobRole(String? jobRole) {
    selectedJobRoleforCustomerlist = jobRole;
    if (jobRole == null || jobRole.isEmpty) {
      _filteredCustomers = _customersList;
    } else {
      _filteredCustomers = _customersList
          .where((customer) => customer.addedAdminType == jobRole)
          .toList();
    }
    notifyListeners();
  }

  List<String> get jobRolesForCustomer => _jobRolesForCustomer;

  // List<RegionModel> _regionsList = [];
  // List<RegionModel> get regionsList => _regionsList;
  List<RouteDetails> routeDetailsList = [];
  List<RouteDetails> _filteredRoutes = [];

  List<RouteDetails> get filteredRoutesForSelectCustomer => _filteredRoutes;

  String _selectedRoute = '';

  String get selectedRouteForAddCustomer => _selectedRoute;
  String _selectedLocation = '';

  String get selectedLocation => _selectedLocation;
  String _selectedSupplier = '';

  String get selectedSupplier => _selectedSupplier;
  String _selectedBuilding = '';

  String get selectedBuilding => _selectedBuilding;

  String _selectedBuildingLocationForAddCustomer = '';

  String get selectedBuildingLocationForAddCustomer =>
      _selectedBuildingLocationForAddCustomer;

  String _selectedCustomerType = '';

  String get selectedCustomerType => _selectedCustomerType;
  List<LocationsModel> _locationsList = [];
  List<LocationsModel> _filteredLocations = [];

  List<LocationsModel> get filteredLocations => _filteredLocations;
  List<String> get allLocationNamesForPhoneOrders =>
      _locationsList.map((loc) => loc.locationName).toList();

  List<String> getLocationNamesByRegion(String regionName) {
    if (regionName.isEmpty || regionName == 'All') {
      return _locationsList.map((loc) => loc.locationName).toSet().toList();
    }
    return _locationsList
        .where((loc) => loc.regionName == regionName)
        .map((loc) => loc.locationName)
        .toSet()
        .toList();
  }

  List<BuildingsDetails> _filteredBuildings = [];

  List<BuildingsDetails> get filteredBuildings => _filteredBuildings;
  List<BuildingsDetails> _buildingsList = [];
  List<CustomerDetails> _filteredCustomers = [];

  List<CustomerDetails> get filteredCustomers => _filteredCustomers;
  List<CustomerDetails> _customersList = [];
  List<int> customersDetail = [];
  String _selectedEnquiryBy = '';

  String get selectedEnquiryBy => _selectedEnquiryBy;
  bool isLoadingCustomers = false;
  bool isUpdatingBulkChange = false;
  String _selectedCityForShowCustomer = 'All';

  String get selectedCityForShowCustomer => _selectedCityForShowCustomer;
  String _selectedRegionForAddRoute = '';

  String get selectedRegionForAddRoute => _selectedRegionForAddRoute;
  String _selectedRegionForAddCustomer = 'All';

  String get selectedRegionForAddCustomer => _selectedRegionForAddCustomer;
  String? routeId;
  String? editingJobRollId; //editing an existing region or adding a new one.
  String? selectedJobRollId;

  List<JobRollModel> jobRollModelList = [];

  List<String> getLocationNamesForSelectedRouteAndRegion() {
    print(_selectedRegionForAddRoute + "regionnnn");
    print(_selectedRoute + "ddfdffddf");
    if (_selectedRegionForAddRoute.isEmpty || _selectedRoute.isEmpty) {
      return [];
    }

    return _locationsList
        .where((location) =>
            location.regionName == _selectedRegionForAddRoute &&
            location.routeNo == _selectedRoute)
        .map((location) => location.locationName)
        .toList();
  }

  List<String> getRouteNumbersForRegion(String region) {
    print("Region: $region");
    print("Route Details List: $routeDetailsList");
    if (region.isEmpty || region == null) {
      print("Returning empty list due to empty or null region");
      return [];
    }
    if (region == 'All') {
      return routeDetailsList.map((route) => route.routeNo).toList();
    }
    return routeDetailsList
        .where((route) => route.region == region)
        .map((route) => route.routeNo)
        .toList();
    notifyListeners();
  }

  List<RegionModel> regionList = [];

  void getRegionsForAddRoute() {
    db.collection("REGIONS").get().then(
      (value) {
        if (value.docs.isNotEmpty) {
          regionList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> reg = element.data();
            regionList.add(RegionModel(
                element.id, reg["REGION_NAME"].toString() ?? "", false));
          }
        }
        notifyListeners();
      },
    );
  }

  String _getRegionId(String regionName) {
    final region = regionList.firstWhere(
      (r) => r.regionName == regionName,
      orElse: () => RegionModel('', '', false),
    );
    return region.regionId;
  }

  List<String> getBuildingNames() {
    return _filteredBuildings.map((building) => building.buildingName).toList();
  }

  List<String> getBuildingNamesForSelectedLocationRouteAndRegion() {
    print("Fetching building names...");
    print("Selected Region: $selectedRegionForAddRoute");
    print("Selected Route: $selectedRouteForAddCustomer");
    print("Selected Location: $selectedLocation");

    if (selectedRegionForAddRoute.isEmpty ||
        selectedRouteForAddCustomer.isEmpty ||
        selectedLocation.isEmpty) {
      return [];
    }

    // Debug each building in the list
    for (var building in _buildingsList) {
      print("Building Region: ${building.buldingRegion}");
      print("Building Route: ${building.route}");
      print("Building Location: ${building.location}");
      print("----------");
    }

    return _buildingsList
        .where((building) =>
            building.buldingRegion.trim().toLowerCase() ==
                selectedRegionForAddRoute.trim().toLowerCase() &&
            building.route.trim().toLowerCase() ==
                selectedRouteForAddCustomer.trim().toLowerCase() &&
            building.location.trim().toLowerCase() ==
                selectedLocation.trim().toLowerCase())
        .map((building) => building.buildingName)
        .toList();
  }

  Future<void> getCustomerTypes() async {
    try {
      final QuerySnapshot snapshot =
          await db.collection("CUSTOMER_TYPES").get();

      if (snapshot.docs.isNotEmpty) {
        _customerTypes.clear();

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _customerTypes.add(CustomerTypeModel(
            doc.id,
            data['CUSTOMER_NAME'] ?? '',
          ));
        }

        print('Fetched ${_customerTypes.length} customer types');
      } else {
        print('No customer types found in Firestore');
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching customer types: $e');
      _customerTypes = [];
      notifyListeners();
    }
  }

  Future<void> fetchJobRoles() async {
    try {
      final snapshot = await db.collection("JOBROLLS").get();
      _jobRoles.clear();

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        final title = data['JOBROLL_TITLE']?.toString().trim();

        if (title != null && title.isNotEmpty) {
          _jobRoles.add(title);
        } else {
          debugPrint('Missing JOBROLL_TITLE in doc: ${doc.id}');
        }
      }

      debugPrint(' Fetched ${_jobRoles.length} job roles');
    } catch (e) {
      debugPrint('❌ Error fetching job roles: $e');
    } finally {
      notifyListeners();
    }
  }

  Future<void> fetchRegions() async {
    try {
      allRegionsList.clear();
      final QuerySnapshot snapshot = await db
          .collection("REGIONS")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        _regionsList.clear();
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _regionsList.add(RegionModel(
            doc.id,
            data['REGION_NAME'] ?? '',
            false,
          ));
        }
        notifyListeners();
      }
    } catch (e) {
      print('Error fetching regions: $e');
      _regionsList = [];
      notifyListeners();
    }
  }

  bool isAddingRoute = false;

  Future<void> addRoute(String addedBy, BuildContext context) async {
    try {
      isAddingRoute = true;
      notifyListeners();

      String routeNumber = addNewRouteController.text.trim();
      String routeId = 'Route${DateTime.now().millisecondsSinceEpoch}';

      // ✅ Get selected region safely before anything else
      final RegionModel selectedRegion = regionModelList.firstWhere(
        (region) => region.regionName == _selectedRegionForAddRoute,
        orElse: () => RegionModel('', '', false),
      );

      if (selectedRegion!.regionId.isEmpty) {
        print("⚠️ No matching region found for $_selectedRegionForAddRoute");
        return;
      }

      // ✅ Prepare route data
      Map<String, dynamic> routeData = {
        "ROUTE_ID": routeId,
        "ROUTE_NO": routeNumber,
        "REGION_NAME": _selectedRegionForAddRoute,
        "REGION_ID": selectedRegion.regionId,
        "ROUTE_DESCRIPTION": addNewRouteDescriptionController.text.trim(),
        "ADDED_BY": addedBy,
        "ADDED_DATE": DateTime.now(),
      };

      // ✅ Fetch all products
      final productsSnapshot = await db.collection("PRODUCTS").get();
      if (productsSnapshot.docs.isEmpty) {
        print("⚠️ No products found, cannot create stock entries.");
        return;
      }

      String filledBottleId = "";
      String emptyBottleId = "";

      for (var doc in productsSnapshot.docs) {
        final product = doc.data();
        if (product["PRODUCT_NAME"] == "Filled Five Gallon Bottle") {
          filledBottleId = product["PRODUCT_ID"];
        } else if (product["PRODUCT_NAME"] == "Empty Five Gallon Bottle") {
          emptyBottleId = product["PRODUCT_ID"];
        }
      }

      // ✅ Prepare stock data
      Map<String, dynamic> stockData = {
        "TYPE": "Route",
        "REGION_NAME": _selectedRegionForAddRoute,
        "REGION_ID": selectedRegion.regionId,
        "TYPE_NAME": routeNumber,
        "TYPE_ID": routeId,
        "FILLED_FIVE_GALLON_BOTTLE_STOCK": 0,
        "EMPTY_FIVE_GALLON_BOTTLE_STOCK": 0,
        "FILLED_FIVE_GALLON_BOTTLE_ID": filledBottleId,
        "EMPTY_FIVE_GALLON_BOTTLE_ID": emptyBottleId,
        "TOTAL_FILLED_STOCK": 0,
      };

      await db
          .collection("STOCKS")
          .doc(routeId)
          .set(stockData, SetOptions(merge: true));

      // ✅ Batch all product subcollections together, then commit once
      final WriteBatch batch = db.batch();
      for (var element in productsSnapshot.docs) {
        final product = element.data();
        final productRef = db
            .collection("STOCKS")
            .doc(routeId)
            .collection("PRODUCTS")
            .doc(product["PRODUCT_ID"]);
        batch.set(
            productRef,
            {
              "PRODUCT_ID": product["PRODUCT_ID"],
              "LAST_UPDATE": DateTime.now(),
              "NAME": product["PRODUCT_NAME"],
              "PRODUCT_CATEGORY_ID": product["PRODUCT_CATEGORY_ID"],
              "PRODUCT_CATEGORY_NAME": product["PRODUCT_CATEGORY_NAME"],
              "PRODUCT_IMAGE_BASE64": product["PRODUCT_IMAGE_BASE64"],
              "PRODUCT_IMAGE": product["PRODUCT_IMAGE"],
              "STOCK": 0,
              "MINIMUM_STOCK": 0,
              "TOTAL_STOCK": 0,
            },
            SetOptions(merge: true));
      }
      await batch.commit();

      // ✅ Add route last
      await db
          .collection("ROUTES")
          .doc(routeId)
          .set(routeData, SetOptions(merge: true));

      // ✅ Now safely refresh UI
      await getRouteDetails();

      clearRouteControllers();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Route added successfully!'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green,
      ));
      notifyListeners();

      print("✅ Route added successfully: $routeNumber");
    } catch (e) {
      print("❌ Error adding route: $e");
    } finally {
      isAddingRoute = false;
      notifyListeners();
    }
  }

  void clearRouteControllers() {
    addNewRouteDescriptionController.clear();
    addNewRouteController.clear();
    _selectedRegionForAddRoute = '';
    notifyListeners();
  }

  Future<void> getRouteDetails() async {
    try {
      QuerySnapshot querySnapshot = await db.collection("ROUTES").get();

      if (querySnapshot.docs.isNotEmpty) {
        routeDetailsList.clear(); // ✅ Clear old data

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

          routeDetailsList.add(RouteDetails(
            map["ROUTE_ID"] ?? '',
            map["ROUTE_NO"] ?? '',
            map["REGION_NAME"] ?? '',
            map["REGION_ID"] ?? '',
            map["ROUTE_NAME"] ?? '',
            map["ADDED_BY"] ?? '',
            (map["ADDED_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
          ));
        }
        _filterRoutes(); // Add this line to filter routes after fetching
        notifyListeners(); // ✅ Notify UI updates
      } else {
        print("No routes found in Firestore.");
      }
    } catch (e) {
      print("Error fetching routes: $e");
    }
    notifyListeners();
  }

  void _filterRoutes() {
    if (_selectedRegionForAddCustomer.isEmpty) {
      _filteredRoutes = [];
    } else if (_selectedRegionForAddCustomer == 'All') {
      _filteredRoutes = routeDetailsList;
    } else {
      _filteredRoutes = routeDetailsList
          .where((route) => route.region == _selectedRegionForAddCustomer)
          .toList();
    }
    print(
        'Filtered ${_filteredRoutes.length} routes for region $_selectedRegionForAddCustomer');
  }

  void updateRouteForAddCustomer(String newRoute) {
    print(newRoute + "routeeee");
    _selectedRoute = newRoute;
    _selectedLocation = '';
    _filterLocations();
    _filterBuildings();
    _filterCustomers();
    notifyListeners();
  }

  void updateLocation(String newLocation) {
    print(newLocation + "locationnn");
    _selectedLocation = newLocation;
    _filterBuildings();
    notifyListeners();
  }

  void updateSupplier(String newSupplier, BuildContext context) {
    final adWebPro = Provider.of<AdminWebProvider>(context, listen: false);
    _selectedSupplier = newSupplier;
    adWebPro.currentSupplierController.text = newSupplier;
    notifyListeners();
  }

  void updateBuilding(String newBuilding) {
    _selectedBuilding = newBuilding;
    notifyListeners();
  }

  void updateBuildingLocationForAddCustomer(String location) {
    _selectedBuildingLocationForAddCustomer = location;
    notifyListeners();
  }

  void updateCustomerType(String customerType, BuildContext context) {
    final adWebPro = Provider.of<AdminWebProvider>(context, listen: false);
    _selectedCustomerType = customerType;
    adWebPro.customerTypeController.text = customerType;
    notifyListeners();
  }

  void _filterLocations() {
    if (_selectedRegionForAddRoute.isEmpty || _selectedRoute.isEmpty) {
      _filteredLocations = [];
      return;
    }

    _filteredLocations = _locationsList.where((location) {
      bool matches = location.regionName == _selectedRegionForAddRoute &&
          location.routeNo == _selectedRoute;
      return matches;
    }).toList();

    print(
        'Filtered locations: ${_filteredLocations.length} for region: $_selectedRegionForAddCustomer and route: $_selectedRoute');
  }

  void _filterBuildings() {
    if (_selectedRegionForAddRoute.isEmpty) {
      _filteredBuildings = [];
      return;
    }

    var buildings = _buildingsList
        .where(
            (building) => building.buldingRegion == _selectedRegionForAddRoute)
        .toList();

    if (_selectedRoute.isNotEmpty) {
      buildings = buildings
          .where((building) => building.route == _selectedRoute)
          .toList();
    }

    if (_selectedLocation.isNotEmpty) {
      buildings = buildings
          .where((building) => building.location == _selectedLocation)
          .toList();
    }

    _filteredBuildings = buildings;
  }

  void _filterCustomers() {
    if (_selectedRegionForAddCustomer.isEmpty ||
        _selectedRegionForAddCustomer == 'All') {
      _filteredCustomers = List.from(
          _customersList); // Show all customers when 'All' is selected
      return;
    }

    // Start with all customers
    var filtered = _customersList;

    // Filter by region if not 'All'
    if (_selectedRegionForAddCustomer != 'All') {
      filtered = filtered
          .where((customer) => customer.region == _selectedRegionForAddCustomer)
          .toList();
    }

    // Filter by route if selected
    if (_selectedRoute.isNotEmpty) {
      filtered = filtered
          .where((customer) => customer.routeNumber == _selectedRoute)
          .toList();
    }

    // Filter by ADDED_ADMIN_TYPE if selected
    if (_selectedEnquiryBy.isNotEmpty) {
      String adminType = '';
      switch (_selectedEnquiryBy) {
        case 'Sales Executives':
          adminType = 'SALES_EXECUTIVE';
          break;
        case 'Call Center':
          adminType = 'CUSTOMER_CARE';
          break;
        case 'SalesMan':
          adminType = 'SALESMAN';
          break;
      }

      if (adminType.isNotEmpty) {
        filtered = filtered
            .where((customer) => customer.addedAdminType == adminType)
            .toList();
      }
    }

    _filteredCustomers = filtered;
    print(
        'Filtered ${_filteredCustomers.length} customers for region: $_selectedRegionForAddCustomer, route: $_selectedRoute, enquiry by: $_selectedEnquiryBy');
  }

  void updateEnquiryBy(String value) {
    _selectedEnquiryBy = value;
    _filterCustomers();
    notifyListeners();
  }

  Future<void> deleteCustomer(String customerId) async {
    try {
      // Delete from Firestore
      await db.collection('CUSTOMERS').doc(customerId).delete();

      // Remove from local lists
      _customersList
          .removeWhere((customer) => customer.customerId == customerId);
      _filteredCustomers
          .removeWhere((customer) => customer.customerId == customerId);

      notifyListeners();
    } catch (e) {
      print('Error deleting customer: $e');
      rethrow;
    }
  }

  Future<void> getCustomers() async {
    print("fvggvvggvvgvg");
    try {
      isLoadingCustomers = true;
      // notifyListeners();

      final QuerySnapshot snapshot = await db.collection("CUSTOMERS").get();

      if (snapshot.docs.isNotEmpty) {
        _customersList.clear();

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;

          _customersList.add(CustomerDetails(
            slNO: 0,
            customerId: doc.id,
            customerCode: data['CUSTOMER_CODE']?.toString() ?? '',
            customerName: data['CUSTOMER_NAME']?.toString() ?? '',
            region: data['REGION']?.toString() ?? '',
            routeNumber: data['ROUTE']?.toString() ?? '',
            location: data['LOCATION']?.toString() ?? '',
            streetName: data['STREET_NAME']?.toString() ?? '',
            mainRoad: data['MAIN_ROAD']?.toString() ?? '',

            // Handle list or single number
            mobileNumbers: (data['CUSTOMER_PHONE_NUMBERS'] is List)
                ? List<String>.from(data['CUSTOMER_PHONE_NUMBERS'])
                : (data['CUSTOMER_PHONE_NUMBERS'] != null)
                    ? [data['CUSTOMER_PHONE_NUMBERS'].toString()]
                    : [],

            whatsappNumber: (data['WHATSAPP_NUMBER'] is List)
                ? List<String>.from(data['WHATSAPP_NUMBER'])
                : (data['WHATSAPP_NUMBER'] != null)
                    ? [data['WHATSAPP_NUMBER'].toString()]
                    : [],

            buildingName: data['BUILDING_NAME']?.toString() ?? '',
            buildingNumber: data['BUILDING_NUMBER']?.toString() ?? '',
            floor: data['FLOOR']?.toString() ?? '',
            roomNumber: data['ROOM_NUMBER']?.toString() ?? '',
            email: data['EMAIL_ID']?.toString() ?? '',
            currentSupplier: data['CURRENT_SUPPLIER']?.toString() ?? '',

            weeklyConsumption:
                int.tryParse(data['REQUIRED_BOTTLES']?.toString() ?? '0') ?? 0,
            currentWeeklyConsumption: int.tryParse(
                    data['CURRENT_WEEKLY_CONSUMPTION']?.toString() ?? '0') ??
                0,
            bottlePrice:
                double.tryParse(data['BOTTLE_PRICE']?.toString() ?? '0') ?? 0.0,
            numberOfDispensers:
                int.tryParse(data['NUMBER_OF_DISPENSER']?.toString() ?? '0') ??
                    0,

            landMark: data['LAND_MARK']?.toString() ?? '',
            remark: data['REMARKS']?.toString() ?? '',

            isBachelor: data['BACHELOR']?.toString().toUpperCase() == 'YES',
            isExistingCustomer:
                data['EXISTING_CUSTOMER']?.toString().toUpperCase() == 'YES',
            doNotDisturb: data['DND_STATUS']?.toString().toUpperCase() == 'YES',

            addedDate:
                (data['ADDED_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),

            buildingLocation: data['BUILDING_LOCATION']?.toString() ?? '',
            customerType: data['CUSTOMER_CATEGORY']?.toString() ?? '',
            status: data['CUSTOMER_STATUS']?.toString() ?? 'ACTIVE',
            addedAdminType: data['ADDED_ADMIN_TYPE']?.toString() ?? '',
            serviceDay: data['DELIVERY_DAY'] is List
                ? List<dynamic>.from(data['DELIVERY_DAY'])
                : (data['DELIVERY_DAY'] != null
                    ? [data['DELIVERY_DAY'].toString()]
                    : []),
            mobilenumber: data['CUSTOMER_PHONE']?.toString() ?? '',
            dsrBottleCount: _toInt(data['DSR_BOTTLES']),
            followUpDate: (data['FOLLOW_UP_DATE'] as Timestamp?)?.toDate() ??
                DateTime.now(),
            enquiryDate: (data['ENQUIRY_DATE'] as Timestamp?)?.toDate() ??
                DateTime.now(),
          ));
        }

        _filterCustomers();
        notifyListeners();
        print('Fetched ${_customersList.length} customers');
      }
    } catch (e) {
      print('Error fetching customers22222222: $e');
      _customersList = [];
    } finally {
      isLoadingCustomers = false;
      // notifyListeners();
    }
  }

  void setSelectedCityForShowCustomer(String city) {
    _selectedCityForShowCustomer = city;
    notifyListeners();
  }

  List<String> getRegionNames() {
    return _regionsList.map((region) => region.regionName).toList();
  }

  void updateRegionForAddRoute(String newRegion) {
    _selectedRegionForAddRoute = newRegion;
    print(_selectedRegionForAddRoute);
    notifyListeners();
  }

  void updateRegionForAddCustomer(String newRegion) {
    print(newRegion + "dssssssss");
    _selectedRegionForAddCustomer = newRegion;
    _selectedRoute = '';
    _selectedLocation = '';
    _filterRoutes();
    _filterLocations();
    _filterBuildings();
    _filterCustomers();
    notifyListeners();
  }

  Future<void> getLocations() async {
    try {
      final QuerySnapshot snapshot = await db.collection("LOCATIONS").get();

      if (snapshot.docs.isNotEmpty) {
        _locationsList.clear(); // Clear existing list first

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          DateTime? createdDate;
          if (data["ADDED_DATE"] is Timestamp) {
            createdDate = (data["ADDED_DATE"] as Timestamp).toDate();
          } else if (data["ADDED_DATE"] is String) {
            createdDate = DateTime.tryParse(data["ADDED_DATE"]);
          }
          _locationsList.add(LocationsModel(
              doc.id,
              data['LOCATION_NAME'] ?? '',
              data['LOCATION_REGION'] ?? '',
              data["LOCATION_REGION_ID"].toString(),
              data["LOCATION_ROUTE_ID"].toString(),
              data['LOCATION_ROUTE'] ?? '',
              createdDate));
        }

        print('Fetched ${_locationsList.length} locations'); // Debug log
        _filterLocations();
        notifyListeners();
      } else {
        print('No locations found in Firestore');
      }

      // notifyListeners();
    } catch (e) {
      print('Error fetching locations: $e');
      _locationsList = [];
      _filteredLocations = [];
      notifyListeners();
    }
  }

  void clearControllers(BuildContext context) {
    final mainProvider = Provider.of<MainProvider>(context, listen: false);

    // Clear text controllers
    customerNameControllerForAddCustomer.clear();
    mobileNumberControllerForAddCustomer.clear();
    whatsappNumberControllerForAddCustomer.clear();
    emailControllerForAddCustomer.clear();
    streetNameControllerForAddCustomer.clear();
    mainRoadControllerForAddCustomer.clear();
    landMarkControllerForAddCustomer.clear();
    buildingNameController.clear();
    buildingNumberControllerForAddCustomer.clear();
    floorControllerForAddCustomer.clear();
    roomNumberControllerForAddCustomer.clear();
    weeklyConsumptionControllerForAddCustomer.clear();
    currentWeeklyConsumptionControllerForAddCustomer.clear();
    numberOfDispenserControllerForAddCustomer.clear();
    remarkControllerForAddCustomer.clear();
    buildingLocationControllerForAddCustomer.clear();
    bottlePrizeControllerForAddCustomer.clear();
    currentSupplierController.clear();
    locatrionControllerForAddCustomer.clear();

    // Reset checkbox states
    mainProvider.isBachelor = false;
    mainProvider.isExistingCustomer = false;
    mainProvider.isSameAsMobile = false;

    // Reset selected values
    updateCustomerType('', context);
    updateRegionForAddRoute('');
    updateRouteForAddCustomer('');
    updateLocation('');
    updateSupplier('', context);
    notifyListeners();
  }

  Future<bool> isCustomerMobileExist(String mobile) async {
    final snap = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where('MOBILE_NUMBER', isEqualTo: mobile.trim())
        .limit(1)
        .get();

    return snap.docs.isNotEmpty;
  }

  Future<void> addCustomerexist({
    required String customerName,
    required String mobileNumber,
    required String whatsappNumber,
    required String email,
    required String streetName,
    required String mainRoad,
    required String landmark,
    required String buildingName,
    required String buildingNumber,
    required String floor,
    required String roomNumber,
    required int requiredBottles,
    required int numberOfDispensers,
    required String currentSupplier,
    required String remark,
    required bool isBachelor,
    required bool isExistingCustomer,
    required bool doNotDisturb,
    required String buildingLocation,
    required List<dynamic> deliveryDay,
    required double currentPrize,
    required double currentWeeklyConsumption,
    required String enquiryId,
    required String addedByName,
    required String addedByPhone,
  }) async {
    try {
      if (_selectedRegionForAddCustomer.isEmpty || _selectedRoute.isEmpty) {
        throw Exception('Please select region and route first');
      }

      final String customerId = 'CUST${DateTime.now().millisecondsSinceEpoch}';
      final DateTime now = DateTime.now();

      final Map<String, dynamic> customerData = {
        'CUSTOMER_ID': customerId,
        'CUSTOMER_NAME': customerName,
        'CUSTOMER_PHONE': mobileNumber,
        'EMAIL_ID': email,
        'BACHELOR': isBachelor ? "YES" : "NO",
        'EXISTING_CUSTOMER': isExistingCustomer ? "YES" : "NO",
        'SAME_AS_MOBILE': whatsappNumber == mobileNumber,
        'WHATSAPP_NUMBER': [whatsappNumber],
        'REGION': _selectedRegionForAddRoute,
        'REGION_ID': _getRegionId(_selectedRegionForAddCustomer),
        'ROUTE': _selectedRoute,
        'STREET_NAME': streetName,
        'MAIN_ROAD': mainRoad,
        'LAND_MARK': landmark,
        'BUILDING_NAME': buildingName,
        'BUILDING_NUMBER': buildingNumber,
        'REQUIRED_BOTTLES': requiredBottles,
        'FLOOR': floor,
        'ROOM_NUMBER': roomNumber,
        'NUMBER_OF_DISPENSER': numberOfDispensers,
        'DND_STATUS': doNotDisturb ? "YES" : "NO",
        'REMARKS': remark,
        'DELIVERY_DAY': deliveryDay,
        'LOCATION': _selectedLocation,
        'BOTTLE_PRICE': 6.5,
        'CURRENT_WEEKLY_CONSUMPTION': currentWeeklyConsumption,
        'CURRENT_PRIZE': currentPrize,
        'BUILDING_LOCATION': buildingLocation,
        'CURRENT_SUPPLIER': currentSupplier,
        'CUSTOMER_CATEGORY': _selectedCustomerType,
        'ADDED_DATE': now,
        'ADDED_BY_DATE': now,
        'ADDED_ADMIN_TYPE': "Admin",
        'ADDED_BY_NAME': addedByName,
        'ADDED_BY_PHONE': addedByPhone,
        'CUSTOMER_STATUS': "ACTIVE",
        'ENQUIRY_ID': enquiryId,
        'ENQUIRY_DATE': now,
      };

      await db.collection('CUSTOMERS').doc(customerId).set(customerData);
      print('Customer added successfully');
      // getCustomers();
      notifyListeners();
    } catch (e) {
      print('Error adding customer: $e');
      rethrow;
    }
  }

  bool isAddingCustomer = false;

  void setAddingCustomer(bool value) {
    isAddingCustomer = value;
    notifyListeners();
  }

  Future<void> addCustomer({
    required BuildContext context,
    required String customerName,
    required String mobileNumber,
    required String whatsappNumber,
    required String email,
    required String streetName,
    required String mainRoad,
    required String landmark,
    required String buildingName,
    required String buildingNumber,
    required String floor,
    required String roomNumber,
    required int requiredBottles,
    required int numberOfDispensers,
    required String currentSupplier,
    required String remark,
    required bool isBachelor,
    required bool isExistingCustomer,
    required bool doNotDisturb,
    required String buildingLocation,
    required List<dynamic> deliveryDay,
    required double currentPrize,
    required double currentWeeklyConsumption,
    required String enquiryId,
    required String addedByName,
    required String addedByPhone,
  }) async {
    setAddingCustomer(true);
    try {
      if (_selectedRegionForAddCustomer.isEmpty || _selectedRoute.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select region and route first'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // 🔹 Check if the mobile number already exists
      final existing = await db
          .collection('CUSTOMERS')
          .where('CUSTOMER_PHONE', isEqualTo: mobileNumber.trim())
          .limit(1)
          .get();

      if (existing.docs.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Mobile number already exists'),
            backgroundColor: Colors.red,
          ),
        );
        return; // ❌ Stop here if duplicate
      }

      final String customerId = 'CUST${DateTime.now().millisecondsSinceEpoch}';
      final DateTime now = DateTime.now();

      final Map<String, dynamic> customerData = {
        'CUSTOMER_ID': customerId,
        'CUSTOMER_NAME': customerName,
        'CUSTOMER_PHONE': mobileNumber,
        'EMAIL_ID': email,
        'BACHELOR': isBachelor ? "YES" : "NO",
        'EXISTING_CUSTOMER': isExistingCustomer ? "YES" : "NO",
        'SAME_AS_MOBILE': whatsappNumber == mobileNumber,
        'WHATSAPP_NUMBER': [whatsappNumber],
        'REGION': _selectedRegionForAddRoute,
        'REGION_ID': _getRegionId(_selectedRegionForAddCustomer),
        'ROUTE': _selectedRoute,
        'STREET_NAME': streetName,
        'MAIN_ROAD': mainRoad,
        'LAND_MARK': landmark,
        'BUILDING_NAME': buildingName,
        'BUILDING_NUMBER': buildingNumber,
        'REQUIRED_BOTTLES': requiredBottles,
        'FLOOR': floor,
        'ROOM_NUMBER': roomNumber,
        'NUMBER_OF_DISPENSER': numberOfDispensers,
        'DND_STATUS': doNotDisturb ? "YES" : "NO",
        'REMARKS': remark,
        'DELIVERY_DAY': deliveryDay,
        'LOCATION': _selectedLocation,
        'BOTTLE_PRICE': 6.5,
        'CURRENT_WEEKLY_CONSUMPTION': currentWeeklyConsumption,
        'CURRENT_PRIZE': currentPrize,
        'BUILDING_LOCATION': buildingLocation,
        'CURRENT_SUPPLIER': currentSupplier,
        'CUSTOMER_CATEGORY': _selectedCustomerType,
        'ADDED_DATE': now,
        'ADDED_BY_DATE': now,
        'ADDED_ADMIN_TYPE': "Admin",
        'ADDED_BY_NAME': addedByName,
        'ADDED_BY_PHONE': addedByPhone,
        'CUSTOMER_STATUS': "ACTIVE",
        'ENQUIRY_ID': enquiryId,
        'ENQUIRY_DATE': now,
      };

      await db.collection('CUSTOMERS').doc(customerId).set(customerData);

      // Only clear and navigate **after successful add**
      clearControllers(context);
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Customer added successfully'),
          backgroundColor: Colors.green,
        ),
      );

      // getCustomers();
      notifyListeners();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error adding customer: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setAddingCustomer(false);
    }
  }

  Future<void> updateCustomer({
    required String customerId,
    required String customerName,
    required String mobileNumber,
    required String whatsappNumber,
    required String email,
    required String streetName,
    required String mainRoad,
    required String landmark,
    required String buildingName,
    required String buildingNumber,
    required String floor,
    required String roomNumber,
    required int weeklyConsumption,
    required int numberOfDispensers,
    required String currentSupplier,
    required String remark,
    required bool isBachelor,
    required bool isExistingCustomer,
    required bool doNotDisturb,
    required String buildingLocation,
  }) async {
    try {
      final Map<String, dynamic> updateData = {
        'CUSTOMER_NAME': customerName,
        'CUSTOMER_PHONE': mobileNumber,
        'WHATSAPP_NUMBER': [whatsappNumber],
        'EMAIL_ID': email,
        'STREET_NAME': streetName,
        'MAIN_ROAD': mainRoad,
        'LAND_MARK': landmark,
        'BUILDING_NAME': buildingName,
        'BUILDING_NUMBER': buildingNumber,
        'FLOOR': floor,
        'ROOM_NUMBER': roomNumber,
        'REQUIRED_BOTTLES': weeklyConsumption,
        'NUMBER_OF_DISPENSER': numberOfDispensers,
        'CURRENT_SUPPLIER': currentSupplier,
        'REMARKS': remark,
        'BACHELOR': isBachelor ? "YES" : "NO",
        'EXISTING_CUSTOMER': isExistingCustomer ? "YES" : "NO",
        'DND_STATUS': doNotDisturb ? "YES" : "NO",
        'BUILDING_LOCATION': buildingLocation,
        'LAST_UPDATED': DateTime.now(),
      };

      // Update in Firestore
      await db.collection('CUSTOMERS').doc(customerId).update(updateData);

      // Update in local list
      final index =
          _customersList.indexWhere((c) => c.customerId == customerId);
      if (index != -1) {
        final oldCustomer = _customersList[index];
        _customersList[index] = CustomerDetails(
          slNO: 0,
          customerId: customerId,
          customerCode: oldCustomer.customerCode,
          customerName: customerName,
          region: oldCustomer.region,
          routeNumber: oldCustomer.routeNumber,
          location: oldCustomer.location,
          streetName: streetName,
          mainRoad: mainRoad,
          mobileNumbers: [mobileNumber],
          whatsappNumber: [whatsappNumber],
          buildingName: buildingName,
          buildingNumber: buildingNumber,
          floor: floor,
          roomNumber: roomNumber,
          email: email,
          currentSupplier: currentSupplier,
          weeklyConsumption: weeklyConsumption,
          currentWeeklyConsumption: oldCustomer.currentWeeklyConsumption,
          bottlePrice: oldCustomer.bottlePrice,
          numberOfDispensers: numberOfDispensers,
          landMark: landmark,
          remark: remark,
          isBachelor: isBachelor,
          isExistingCustomer: isExistingCustomer,
          doNotDisturb: doNotDisturb,
          addedDate: oldCustomer.addedDate,
          buildingLocation: buildingLocation,
          customerType: oldCustomer.customerType,
          status: oldCustomer.status,
          addedAdminType: oldCustomer.addedAdminType,
          serviceDay: oldCustomer.serviceDay,
          mobilenumber: mobileNumber,
          dsrBottleCount: 0,
          followUpDate: DateTime.now(),
          enquiryDate: DateTime.now(),
        );
      }

      _filterCustomers();
      notifyListeners();
    } catch (e) {
      print('Error updating customer: $e');
      rethrow;
    }
  }

  void searchCustomers(String query) {
    if (query.isEmpty) {
      _filterCustomers(); // Reset to normal filtered list
      return;
    }

    query = query.toLowerCase();
    _filteredCustomers = _customersList.where((customer) {
      final lowerQuery = query.toLowerCase();
      return customer.customerName.toLowerCase().contains(lowerQuery) ||
          customer.customerId.toLowerCase().contains(lowerQuery) ||
          customer.mobileNumbers
              .any((number) => number.toLowerCase().contains(lowerQuery));
    }).toList();
    print(filteredCustomers.length.toString() + "lengthhhhh");
    notifyListeners();
  }

  void clearSearch() {
    searchCustomerController.clear();
    _filterCustomers(); // Reset filters
    notifyListeners();
  }

  Future<void> getBuildings() async {
    if (shouldAbortFetch()) {
      log("⚠️ getBuildings() aborted - user logged out");
      return;
    }

    log("🏢 Starting getBuildings() - this may take a while (29k+ records)...");
    final startTime = DateTime.now();

    try {
      final QuerySnapshot snapshot = await db.collection("BUILDINGS").get();

      if (shouldAbortFetch()) {
        log("⚠️ getBuildings() aborted after fetch - user logged out");
        return;
      }

      if (snapshot.docs.isNotEmpty) {
        _buildingsList.clear();

        for (var doc in snapshot.docs) {
          if (shouldAbortFetch()) {
            log("⚠️ getBuildings() aborted during processing - user logged out");
            return;
          }

          final data = doc.data() as Map<String, dynamic>;
          _buildingsList.add(BuildingsDetails(
            doc.id,
            data['REGION'] ?? '',
            data['REGION_ID'] ?? '',
            data['BUILDING_NAME'] ?? '',
            data['BUILDING_NUMBER'] ?? '',
            (data['LATITUDE'] ?? 0.0).toDouble(),
            (data['LONGITUDE'] ?? 0.0).toDouble(),
            data['STREET_NAME'] ?? '',
            data["ROUTE_NUMBER"] ?? '',
            data["LOCATION"] ?? '',
            data["SECTION"] ?? '',
          ));
        }

        if (shouldAbortFetch()) return;

        _filterBuildings();
        final duration = DateTime.now().difference(startTime);
        print(
            '✅ Fetched ${_buildingsList.length} buildings in ${duration.inSeconds}s');
      }
      notifyListeners();
    } catch (e) {
      print('Error fetching buildings: $e');
      _buildingsList = [];
      _filteredBuildings = [];
      notifyListeners();
    }
  }

  List<String> getSupplierNames() {
    return _suppliersList
        .map((supplier) =>
            supplier.SupplierName.trim()) // remove leading/trailing spaces
        .where((name) => name.isNotEmpty) // filter out empty names
        .toList();
  }

  List<String> getSupplierNamesNew() {
    return filteredCurrentSupplierList
        .map((supplier) => supplier.SupplierName)
        .toList();
  }

  // Future<void> deleteRoute(String routeId) async {
  //   try {
  //     await db.collection("ROUTES").doc(routeId).delete();
  //
  //     // ✅ Remove from local list
  //     routeDetailsList.removeWhere((route) => route.routeId == routeId);
  //
  //     notifyListeners(); // ✅ Notify UI to update
  //
  //     print("Route deleted successfully.");
  //   } catch (e) {
  //     print("Error deleting route: $e");
  //   }
  // }
  // Future<void> deleteRoute(String routeId, BuildContext context) async {
  //   try {
  //     isAddingRoute = true;
  //     notifyListeners();

  //     print("🗑️ Deleting Route: $routeId");

  //     /// ================= DELETE PRODUCTS SUBCOLLECTION =================
  //     final productsSnapshot = await db
  //         .collection("STOCKS")
  //         .doc(routeId)
  //         .collection("PRODUCTS")
  //         .get();

  //     if (productsSnapshot.docs.isNotEmpty) {
  //       WriteBatch batch = db.batch();

  //       for (var doc in productsSnapshot.docs) {
  //         batch.delete(doc.reference);
  //       }

  //       await batch.commit();
  //     }

  //     /// ================= DELETE STOCK DOCUMENT =================
  //     await db.collection("STOCKS").doc(routeId).delete();

  //     /// ================= DELETE ROUTE DOCUMENT =================
  //     await db.collection("ROUTES").doc(routeId).delete();

  //     /// ================= ✅ UPDATE BOTH LISTS =================
  //     routeDetailsList.removeWhere((route) => route.routeId == routeId);

  //     filteradminViewRoutesList.removeWhere((route) => route.routID == routeId);

  //     notifyListeners();

  //     /// ================= UI FEEDBACK =================
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Route deleted successfully!'),
  //         backgroundColor: Colors.red,
  //       ),
  //     );

  //     print("✅ Route deleted successfully");
  //   } catch (e) {
  //     print("❌ Error deleting route: $e");

  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Error deleting route'),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   } finally {
  //     isAddingRoute = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> deleteRoute(String routeId, BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context, rootNavigator: true);

    try {
      isAddingRoute = true;
      notifyListeners();

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(),
        ),
      );

      final productsSnapshot = await db
          .collection("STOCKS")
          .doc(routeId)
          .collection("PRODUCTS")
          .get();

      if (productsSnapshot.docs.isNotEmpty) {
        WriteBatch batch = db.batch();
        for (var doc in productsSnapshot.docs) {
          batch.delete(doc.reference);
        }
        await batch.commit();
      }

      await db.collection("STOCKS").doc(routeId).delete();
      await db.collection("ROUTES").doc(routeId).delete();

      routeDetailsList.removeWhere((route) => route.routeId == routeId);
      filteradminViewRoutesList.removeWhere((route) => route.routID == routeId);

      notifyListeners();

      navigator.pop();

      messenger.showSnackBar(
        const SnackBar(
          content: Text('Route deleted successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      navigator.pop();

      messenger.showSnackBar(
        const SnackBar(
          content: Text('Error deleting route'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      isAddingRoute = false;
      notifyListeners();
    }
  }

  void editJobRollForAdmin(BuildContext context, String jobRollId) {
    db.collection("JOBROLLS").doc(jobRollId).get().then(
      (value) {
        Map<dynamic, dynamic> region = value.data() as Map;
        if (value.exists) {
          jobRollNameController.text = region["JOBROLL_TITLE"].toString();
          editingJobRollId = jobRollId;
        }
      },
    );
  }

  void getJobRollForAdmin() {
    db.collection("JOBROLLS").get().then(
      (value) {
        if (value.docs.isNotEmpty) {
          jobRollModelList.clear();
          // print("Fetched Job Roles from Firebase");

          value.docs.forEach((element) {
            Map<String, dynamic> reg = element.data();

            // Add to list
            jobRollModelList.add(JobRollModel(
                element.id, reg["JOBROLL_TITLE"].toString() ?? ""));

            // // Print Each Job Roll
            // print("JobRoll ID: ${element.id}, Title: ${reg["JOBROLL_TITLE"]}");
          });

          // print("Total Job Roles: ${jobRollModelList.length}");
        } else {
          print("No Job Roles found in Firebase.");
        }
        notifyListeners();
      },
    ).catchError((error) {
      print("Error fetching Job Roles: $error");
    });
  }

  void toggleJobRollSelection(String jobRollId) {
    if (selectedJobRollId == jobRollId) {
      selectedJobRollId = null;
    } else {
      selectedJobRollId = jobRollId;
    }
    notifyListeners();
  }

  void deleteJobRoll(String jobRollId) async {
    await db.collection("JOBROLLS").doc(jobRollId).delete();
    getJobRollForAdmin();
    notifyListeners();
  }

  void addJobRollsForAdmin(BuildContext context, String from, String oldId) {
    String id = oldId;
    HashMap<String, Object> addJobRoll = HashMap();

    if (from == "NEW") {
      id = 'JOBROLL${DateTime.now().microsecondsSinceEpoch.toString()}';
      addJobRoll["JOBROLL_ID"] = "R" + id;
      addJobRoll["ADDED_DATE"] = DateTime.now();
    }
    addJobRoll["JOBROLL_TITLE"] = jobRollNameController.text;
    addJobRoll["ADDED_BY"] = "";

    db
        .collection("JOBROLLS")
        .doc(id)
        .set(addJobRoll, SetOptions(merge: true))
        .then(
      (value) {
        if (from == "NEW") {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Successfully Added New Job Role"),
            backgroundColor: Colors.green,
          ));
        } else {
          HashMap<String, Object> logmap = HashMap();
          logmap["EDITED_BY"] = "";
          logmap["EDITED_TIME"] = DateTime.now();
          db
              .collection("JOBROLLS")
              .doc(oldId)
              .collection("LOGS")
              .doc(id)
              .set(logmap, SetOptions(merge: true));
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Job Role Edited successfully"),
            backgroundColor: Colors.green,
          ));
          getJobRollForAdmin();
          notifyListeners();
        }
      },
    );
  }

  void clearJobRollForAdmin() {
    jobRollNameController.clear();
  }

  Future<void> getSuppliers() async {
    try {
      final QuerySnapshot snapshot = await db.collection("SUPPLIERS").get();

      if (_suppliersList.isNotEmpty) return;
      _suppliersList.clear();

      _suppliersList = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        return SupplierModel(
          doc.id,
          data['SUPPLIER_NAME'] ?? '',
        );
      }).toList();
    } catch (e) {
      print('Error fetching suppliers: $e');
      _suppliersList = [];
    }
    notifyListeners();
  }

  List<SupplierModel> currentSupplierList = [];
  List<SupplierModel> filteredCurrentSupplierList = [];
  List<String> supplierNamesList = [];

  fetchSuppliers(String region) async {
    print("iufhibhfdibhif");
    try {
      filteredCurrentSupplierList.clear();
      currentSupplierList.clear();

      final QuerySnapshot querySnapshot =
          await db.collection("SUPPLIERS").get();
      if (querySnapshot.docs.isNotEmpty) {
        currentSupplierList = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return SupplierModel(
            data["SUPPLIER_ID"] ?? "",
            data["SUPPLIER_NAME"] ?? "",
          );
        }).toList();

        // filter out empty or whitespace-only names
        filteredCurrentSupplierList = currentSupplierList
            .where((supplier) => supplier.SupplierName.trim().isNotEmpty)
            .toList();
        print("iufhibhfdibhif" + filteredCurrentSupplierList.length.toString());
        supplierNamesList = filteredCurrentSupplierList
            .map((supplier) => supplier.SupplierName.trim().toLowerCase())
            .toSet()
            .toList();
        notifyListeners();
      }
    } catch (error) {
      debugPrint("Error fetching : $error");
    }
  }

  void updateSelectedRoute(String newRoute) {
    _selectedRoute = newRoute;
    _filterLocations();
    notifyListeners();
  }

  // Add FocusNodes
  late FocusNode customerNameFocus;
  late FocusNode mobileNumberFocus;
  late FocusNode whatsappNumberFocus;
  late FocusNode emailFocus;
  late FocusNode streetNameFocus;
  late FocusNode mainRoadFocus;
  late FocusNode landMarkFocus;
  late FocusNode buildingNameFocus;
  late FocusNode buildingNumberFocus;
  late FocusNode floorFocus;
  late FocusNode roomNumberFocus;
  late FocusNode weeklyConsumptionFocus;
  late FocusNode currentWeeklyConsumptionFocus;
  late FocusNode numberOfDispenserFocus;
  late FocusNode remarkFocus;
  late FocusNode buildingLocationFocus;
  late FocusNode bottlePrizeFocus;
  late FocusNode routeFocusNode;
  late FocusNode locationFocusNode;
  late FocusNode currentSupplierFocusNode;
  late FocusNode currentSupplierNewFocusNode;
  late FocusNode enterButtonFocusNode;
  late FocusNode customerTypeFocusNode;
  late FocusNode homeFocusNode;

  // Add keyboard shortcut combinations
  bool isAltPressed = false;
  bool isCtrlPressed = false;

  @override
  void dispose() {
    // Dispose FocusNodes
    _debounceTimer?.cancel();
    _isLoggedOut = true; // Mark as logged out on dispose
    customerNameFocus.dispose();
    mobileNumberFocus.dispose();
    whatsappNumberFocus.dispose();
    emailFocus.dispose();
    streetNameFocus.dispose();
    mainRoadFocus.dispose();
    landMarkFocus.dispose();
    buildingNameFocus.dispose();
    buildingNumberFocus.dispose();
    floorFocus.dispose();
    roomNumberFocus.dispose();
    weeklyConsumptionFocus.dispose();
    currentWeeklyConsumptionFocus.dispose();
    numberOfDispenserFocus.dispose();
    remarkFocus.dispose();
    buildingLocationFocus.dispose();
    bottlePrizeFocus.dispose();
    routeFocusNode.dispose();
    locationFocusNode.dispose();
    currentSupplierFocusNode.dispose();
    enterButtonFocusNode.dispose();
    customerTypeFocusNode.dispose();
    homeFocusNode.dispose();
    super.dispose();
  }

  ///addCustomer Complaint
  Future<void> addCustomerComplaint(
      String userId,
      String userName,
      List<String> selectedComplaints,
      String bottleType,
      int bottleCount,
      String mainSubIssue,
      String complaintDetails,
      String fiveGallonId,
      {Map<String, dynamic>? additionalData,
      CustomerDetailsModel? customerDataSalesMan}) async {
    try {
      print("addCustomerComplaint");
      print("hrer1111111");
      String complaintId =
          'Complaint${DateTime.now().millisecondsSinceEpoch.toString()}';
      String complaintIdSale = DateTime.now().millisecondsSinceEpoch.toString();
      print("complaintIdSale created: $complaintIdSale");
      final prefs = await SharedPreferences.getInstance();

      String? userIdSalesMn = prefs.getString('userId');
      String? region = prefs.getString('region');
      String? regionId = prefs.getString('regionId');
      String? jobRole = prefs.getString('job_role');
      String? section = prefs.getString('section');
      print("jobroleeeeeeeeeeeeeeeeee" + jobRole!);

      // Convert selectedComplaints List to String (use first element for comparison)
      String selectedComplaintsStr =
          selectedComplaints.isNotEmpty ? selectedComplaints.first : '';

      // Create the complaint data map
      Map<String, dynamic> complaintData = {
        "COMPLAINT_ID": complaintId,
        "COMPLAINT_TYPES": selectedComplaints,
        "BOTTLE_TYPE": selectedComplaintsStr == 'Replacement' ? bottleType : '',
        "BOTTLE_COUNT":
            selectedComplaintsStr == 'Replacement' ? bottleCount : '',
        "MAIN_ISSUE": selectedComplaintsStr != 'Replacement' ? bottleType : '',
        "SUB_ISSUE": selectedComplaintsStr != 'Replacement' ? mainSubIssue : '',
        "COMPLAINT_DETAILS": complaintDetails,
        "STATUS": "PENDING",
        "CALL_TYPE_STATUS": "PENDING",
        "CUSTOMER_ID": userId,
        "CUSTOMER_NAME": userName,
        "ADDED_DATE": DateTime.now(),
        "ADDED_BY": userId,
        'FILLED_FIVE_GALLON_BOTTLE_ID': fiveGallonId,
      };

      if (jobRole == "Sales Executive") {
        complaintData['ASSIGNED_EXECUTIVE_STAFF_ID'] = [userIdSalesMn];
      }

      if (additionalData != null) {
        complaintData.addAll(additionalData);
      }
      Map<String, dynamic> complaintDataSalesMan = {
        "COMPLAINT_ID": complaintIdSale,
        "DOC_ID": complaintIdSale,
        "CALLED_STATUS": "Pending",
        "ADDED_BY_ID": userIdSalesMn,
        "ADDED_BY": jobRole,
        "REGION_ID": regionId,
        "CALL_TYPE": selectedComplaintsStr,
        "BOTTLE_TYPE": selectedComplaintsStr == 'Replacement' ? bottleType : '',
        "BOTTLE_COUNT":
            selectedComplaintsStr == 'Replacement' ? bottleCount : '',
        "MAIN_ISSUE": selectedComplaintsStr != 'Replacement' ? bottleType : '',
        "SUB_ISSUE": selectedComplaintsStr != 'Replacement' ? mainSubIssue : '',
        "COMPLAINT_DETAILS": complaintDetails,
        "CALL_TYPE_STATUS": "PENDING",
        "ADDED_DATE": DateTime.now(),
        "CREATED_AT": DateTime.now(),
        'FILLED_FIVE_GALLON_BOTTLE_ID': fiveGallonId,
        "ASSIGNED_ROUTE": customerDataSalesMan?.route ?? '',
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
          'APPROVED_CREDIT_CUSTOMER':
              customerDataSalesMan.approvedCreditCustomer,
          'DSR_BOTTLES': customerDataSalesMan.dsrBottles,
          'CUSTOMER_CATEGORY': customerDataSalesMan.classification,
        },
      };

      if (jobRole == "Sales Executive") {
        complaintDataSalesMan['ASSIGNED_EXECUTIVE_STAFF_ID'] = [userIdSalesMn];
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

      // Try to get customer data from customerDataSalesMan first, otherwise fetch from Firestore
      Map<String, dynamic> customerData;

      if (customerDataSalesMan != null) {
        print("Using customerDataSalesMan for customer data");
        customerData = {
          'BUILDING_NAME': customerDataSalesMan.buildingName ?? '',
          'BUILDING_NUMBER': customerDataSalesMan.buildingNumber ?? '',
          'CUSTOMER_CATEGORY': customerDataSalesMan.classification ?? '',
          'DELIVERY_DAY': customerDataSalesMan.serviceDay ?? [],
          'FLOOR': customerDataSalesMan.floor ?? '',
          'CUSTOMER_NAME': customerDataSalesMan.customerName ?? '',
          'CUSTOMER_PHONE': customerDataSalesMan.customerPhone ?? '',
          'CUSTOMER_PHONE_NUMBERS':
              customerDataSalesMan.customerPhoneNumbers ?? [],
          'REGION': customerDataSalesMan.region ?? '',
          'REGION_ID': customerDataSalesMan.regionId ?? '',
          'ROOM_NUMBER': customerDataSalesMan.roomNumber ?? '',
          'ROUTE_NUMBER': customerDataSalesMan.route ?? '',
          'LOCATION': customerDataSalesMan.location ?? '',
          'MAIN_ROAD': customerDataSalesMan.mainRoad ?? '',
          'STREET_NAME': customerDataSalesMan.streetName ?? '',
          'LAND_MARK': customerDataSalesMan.landMark ?? '',
          'EMAIL_ID': customerDataSalesMan.email ?? '',
          'CUSTOMER_WHATSAP': customerDataSalesMan.whatsappNumber ??
              customerDataSalesMan.customerPhone ??
              '',
          'CUSTOMER_PRICE': customerDataSalesMan.customerPrice ?? 0.0,
          'CUSTOMER_STATUS': customerDataSalesMan.customerStatus ?? '',
          'DND_STATUS': customerDataSalesMan.dndStatus ?? '',
          'LATITUDE': customerDataSalesMan.latitude ?? 0.0,
          'LONGITUDE': customerDataSalesMan.longitude ?? 0.0,
          'SECTION': customerDataSalesMan.section ?? '',
          'REMARKS': customerDataSalesMan.remarks ?? '',
          'WEEKLY_CONSUMPTION': customerDataSalesMan.weeklyConsumption ?? '',
          'CUSTOMER_BACHELOR': customerDataSalesMan.isBachelor ?? '',
          'CREDIT_CUSTOMER': customerDataSalesMan.isCreditCustomer ?? '',
          'APPROVED_CREDIT_CUSTOMER':
              customerDataSalesMan.approvedCreditCustomer ?? '',
          'DSR_BOTTLES': customerDataSalesMan.dsrBottles ?? 0,
        };
        print("Customer data prepared from customerDataSalesMan");
      } else {
        print("Fetching customer document for userId: $userId");
        DocumentSnapshot? customerDoc;
        try {
          customerDoc =
              await db.collection("CUSTOMERS").doc(userId).get().timeout(
                    const Duration(seconds: 5),
                  );
          print("Customer document fetched, exists: ${customerDoc.exists}");
        } on TimeoutException {
          print(
              "Timeout: Failed to fetch customer document, using default values");
          customerDoc = null;
        } catch (e) {
          print("Error fetching customer document: $e");
          customerDoc = null;
        }

        if (customerDoc == null || !customerDoc.exists) {
          print("Customer document not available, using default values");
          customerData = {
            'BUILDING_NAME': '',
            'BUILDING_NUMBER': '',
            'CUSTOMER_CATEGORY': '',
            'DELIVERY_DAY': [],
            'FLOOR': '',
            'CUSTOMER_NAME': userName,
            'CUSTOMER_PHONE': '',
            'CUSTOMER_PHONE_NUMBERS': [],
            'REGION': '',
            'REGION_ID': '',
            'ROOM_NUMBER': '',
            'ROUTE_NUMBER': '',
            'LOCATION': '',
            'MAIN_ROAD': '',
            'STREET_NAME': '',
            'LAND_MARK': '',
            'EMAIL_ID': '',
            'CUSTOMER_WHATSAP': '',
            'CUSTOMER_PRICE': 0.0,
            'CUSTOMER_STATUS': '',
            'DND_STATUS': '',
            'LATITUDE': 0.0,
            'LONGITUDE': 0.0,
            'SECTION': '',
            'REMARKS': '',
            'WEEKLY_CONSUMPTION': '',
            'CUSTOMER_BACHELOR': '',
            'CREDIT_CUSTOMER': '',
            'APPROVED_CREDIT_CUSTOMER': '',
            'DSR_BOTTLES': 0,
          };
        } else {
          Map<String, dynamic>? customerDataMap =
              customerDoc.data() as Map<String, dynamic>?;
          if (customerDataMap == null) {
            print("Customer document data is null, using default values");
            customerData = {
              'BUILDING_NAME': '',
              'BUILDING_NUMBER': '',
              'CUSTOMER_CATEGORY': '',
              'DELIVERY_DAY': [],
              'FLOOR': '',
              'CUSTOMER_NAME': userName,
              'CUSTOMER_PHONE': '',
              'CUSTOMER_PHONE_NUMBERS': [],
              'REGION': '',
              'REGION_ID': '',
              'ROOM_NUMBER': '',
              'ROUTE_NUMBER': '',
              'LOCATION': '',
              'MAIN_ROAD': '',
              'STREET_NAME': '',
              'LAND_MARK': '',
              'EMAIL_ID': '',
              'CUSTOMER_WHATSAP': '',
              'CUSTOMER_PRICE': 0.0,
              'CUSTOMER_STATUS': '',
              'DND_STATUS': '',
              'LATITUDE': 0.0,
              'LONGITUDE': 0.0,
              'SECTION': '',
              'REMARKS': '',
              'WEEKLY_CONSUMPTION': '',
              'CUSTOMER_BACHELOR': '',
              'CREDIT_CUSTOMER': '',
              'APPROVED_CREDIT_CUSTOMER': '',
              'DSR_BOTTLES': 0,
            };
          } else {
            customerData = customerDataMap;
            // Handle field name variations (LANDMARK vs LAND_MARK, MAIN_RODE vs MAIN_ROAD)
            if (customerData['LAND_MARK'] == null &&
                customerData['LANDMARK'] != null) {
              customerData['LAND_MARK'] = customerData['LANDMARK'];
            }
            if (customerData['MAIN_ROAD'] == null &&
                customerData['MAIN_RODE'] != null) {
              customerData['MAIN_ROAD'] = customerData['MAIN_RODE'];
            }
            if (customerData['ROUTE_NUMBER'] == null &&
                customerData['ROUTE'] != null) {
              customerData['ROUTE_NUMBER'] = customerData['ROUTE'];
            }
            if (customerData['CUSTOMER_WHATSAP'] == null &&
                customerData['WHATSAPP_NUMBER'] != null) {
              customerData['CUSTOMER_WHATSAP'] =
                  customerData['WHATSAPP_NUMBER'] is List
                      ? (customerData['WHATSAPP_NUMBER'] as List).isNotEmpty
                          ? customerData['WHATSAPP_NUMBER'][0]
                          : ''
                      : customerData['WHATSAPP_NUMBER'];
            }
            if (customerData['EMAIL_ID'] == null &&
                customerData['EMAIL'] != null) {
              customerData['EMAIL_ID'] = customerData['EMAIL'];
            }
            print("Customer data fetched successfully from Firestore");
          }
        }
      }

      // If customerDataSalesMan was null, populate location fields in complaintDataSalesMan from fetched customerData
      // Also ensure all fields are populated even if customerDataSalesMan was provided (in case some fields were missing)
      if (customerDataSalesMan == null ||
          complaintDataSalesMan['LOCATION'] == null ||
          complaintDataSalesMan['LOCATION'] == '' ||
          complaintDataSalesMan['MAIN_ROAD'] == null ||
          complaintDataSalesMan['MAIN_ROAD'] == '' ||
          complaintDataSalesMan['STREET_NAME'] == null ||
          complaintDataSalesMan['STREET_NAME'] == '') {
        // Populate from customerData if not already set or if customerDataSalesMan was null
        if (complaintDataSalesMan['CUSTOMER_PHONE'] == null ||
            complaintDataSalesMan['CUSTOMER_PHONE'] == '') {
          complaintDataSalesMan['CUSTOMER_PHONE'] =
              customerData['CUSTOMER_PHONE'] ?? '';
        }
        if (complaintDataSalesMan['CUSTOMER_NAME'] == null ||
            complaintDataSalesMan['CUSTOMER_NAME'] == '') {
          complaintDataSalesMan['CUSTOMER_NAME'] =
              customerData['CUSTOMER_NAME'] ?? userName;
        }
        if (complaintDataSalesMan['CUSTOMER_ID'] == null ||
            complaintDataSalesMan['CUSTOMER_ID'] == '') {
          complaintDataSalesMan['CUSTOMER_ID'] = userId;
        }
        if (complaintDataSalesMan['BUILDING_NAME'] == null ||
            complaintDataSalesMan['BUILDING_NAME'] == '') {
          complaintDataSalesMan['BUILDING_NAME'] =
              customerData['BUILDING_NAME'] ?? '';
        }
        if (complaintDataSalesMan['BUILDING_NUMBER'] == null ||
            complaintDataSalesMan['BUILDING_NUMBER'] == '') {
          complaintDataSalesMan['BUILDING_NUMBER'] =
              customerData['BUILDING_NUMBER'] ?? '';
        }
        if (complaintDataSalesMan['LOCATION'] == null ||
            complaintDataSalesMan['LOCATION'] == '') {
          complaintDataSalesMan['LOCATION'] = customerData['LOCATION'] ?? '';
        }
        if (complaintDataSalesMan['REGION'] == null ||
            complaintDataSalesMan['REGION'] == '') {
          complaintDataSalesMan['REGION'] = customerData['REGION'] ?? '';
        }
        if (complaintDataSalesMan['ROUTE_NUMBER'] == null ||
            complaintDataSalesMan['ROUTE_NUMBER'] == '') {
          complaintDataSalesMan['ROUTE_NUMBER'] =
              customerData['ROUTE_NUMBER'] ?? customerData['ROUTE'] ?? '';
        }
        if (complaintDataSalesMan['ROOM_NUMBER'] == null ||
            complaintDataSalesMan['ROOM_NUMBER'] == '') {
          complaintDataSalesMan['ROOM_NUMBER'] =
              customerData['ROOM_NUMBER'] ?? '';
        }
        if (complaintDataSalesMan['MAIN_ROAD'] == null ||
            complaintDataSalesMan['MAIN_ROAD'] == '') {
          complaintDataSalesMan['MAIN_ROAD'] =
              customerData['MAIN_ROAD'] ?? customerData['MAIN_RODE'] ?? '';
        }
        if (complaintDataSalesMan['LAND_MARK'] == null ||
            complaintDataSalesMan['LAND_MARK'] == '') {
          complaintDataSalesMan['LAND_MARK'] =
              customerData['LAND_MARK'] ?? customerData['LANDMARK'] ?? '';
        }
        if (complaintDataSalesMan['EMAIL_ID'] == null ||
            complaintDataSalesMan['EMAIL_ID'] == '') {
          complaintDataSalesMan['EMAIL_ID'] =
              customerData['EMAIL_ID'] ?? customerData['EMAIL'] ?? '';
        }
        if (complaintDataSalesMan['STREET_NAME'] == null ||
            complaintDataSalesMan['STREET_NAME'] == '') {
          complaintDataSalesMan['STREET_NAME'] =
              customerData['STREET_NAME'] ?? '';
        }
        if (complaintDataSalesMan['CUSTOMER_WHATSAP'] == null ||
            complaintDataSalesMan['CUSTOMER_WHATSAP'] == '') {
          var whatsapp = customerData['CUSTOMER_WHATSAP'] ??
              customerData['WHATSAPP_NUMBER'];
          if (whatsapp is List && whatsapp.isNotEmpty) {
            whatsapp = whatsapp[0];
          }
          complaintDataSalesMan['CUSTOMER_WHATSAP'] =
              whatsapp ?? customerData['CUSTOMER_PHONE'] ?? '';
        }
        if (complaintDataSalesMan['CUSTOMER_PRICE'] == null ||
            complaintDataSalesMan['CUSTOMER_PRICE'] == 0.0) {
          complaintDataSalesMan['CUSTOMER_PRICE'] =
              customerData['CUSTOMER_PRICE'] ??
                  customerData['BOTTLE_PRICE'] ??
                  0.0;
        }
        if (complaintDataSalesMan['CUSTOMER_STATUS'] == null ||
            complaintDataSalesMan['CUSTOMER_STATUS'] == '') {
          complaintDataSalesMan['CUSTOMER_STATUS'] =
              customerData['CUSTOMER_STATUS'] ?? '';
        }
        if (complaintDataSalesMan['DND_STATUS'] == null ||
            complaintDataSalesMan['DND_STATUS'] == '') {
          complaintDataSalesMan['DND_STATUS'] =
              customerData['DND_STATUS'] ?? '';
        }
        if (complaintDataSalesMan['LATITUDE'] == null ||
            complaintDataSalesMan['LATITUDE'] == 0.0) {
          complaintDataSalesMan['LATITUDE'] = customerData['LATITUDE'] ?? 0.0;
        }
        if (complaintDataSalesMan['LONGITUDE'] == null ||
            complaintDataSalesMan['LONGITUDE'] == 0.0) {
          complaintDataSalesMan['LONGITUDE'] = customerData['LONGITUDE'] ?? 0.0;
        }
        if (complaintDataSalesMan['SECTION'] == null ||
            complaintDataSalesMan['SECTION'] == '') {
          complaintDataSalesMan['SECTION'] = customerData['SECTION'] ?? '';
        }
        if (complaintDataSalesMan['REMARKS'] == null ||
            complaintDataSalesMan['REMARKS'] == '') {
          complaintDataSalesMan['REMARKS'] = customerData['REMARKS'] ?? '';
        }
        if (complaintDataSalesMan['WEEKLY_CONSUMPTION'] == null ||
            complaintDataSalesMan['WEEKLY_CONSUMPTION'] == '') {
          complaintDataSalesMan['WEEKLY_CONSUMPTION'] =
              customerData['WEEKLY_CONSUMPTION'] ??
                  customerData['CURRENT_WEEKLY_CONSUMPTION'] ??
                  '';
        }
        if (complaintDataSalesMan['CUSTOMER_BACHELOR'] == null ||
            complaintDataSalesMan['CUSTOMER_BACHELOR'] == '') {
          complaintDataSalesMan['CUSTOMER_BACHELOR'] =
              customerData['CUSTOMER_BACHELOR'] ??
                  customerData['BACHELOR'] ??
                  '';
        }
        if (complaintDataSalesMan['CREDIT_CUSTOMER'] == null ||
            complaintDataSalesMan['CREDIT_CUSTOMER'] == '') {
          complaintDataSalesMan['CREDIT_CUSTOMER'] =
              customerData['CREDIT_CUSTOMER'] ?? '';
        }
        if (complaintDataSalesMan['APPROVED_CREDIT_CUSTOMER'] == null ||
            complaintDataSalesMan['APPROVED_CREDIT_CUSTOMER'] == '') {
          complaintDataSalesMan['APPROVED_CREDIT_CUSTOMER'] =
              customerData['APPROVED_CREDIT_CUSTOMER'] ?? '';
        }
        if (complaintDataSalesMan['DSR_BOTTLES'] == null ||
            complaintDataSalesMan['DSR_BOTTLES'] == 0) {
          complaintDataSalesMan['DSR_BOTTLES'] =
              customerData['DSR_BOTTLES'] ?? 0;
        }
        if (complaintDataSalesMan['CUSTOMER_CATEGORY'] == null ||
            complaintDataSalesMan['CUSTOMER_CATEGORY'] == '') {
          complaintDataSalesMan['CUSTOMER_CATEGORY'] =
              customerData['CUSTOMER_CATEGORY'] ?? '';
        }
        if (complaintDataSalesMan['ASSIGNED_ROUTE'] == null ||
            complaintDataSalesMan['ASSIGNED_ROUTE'] == '') {
          complaintDataSalesMan['ASSIGNED_ROUTE'] =
              customerData['ROUTE_NUMBER'] ?? customerData['ROUTE'] ?? '';
        }
      }

      // Retrieve forwarded user details from SharedPreferences
      String forwardedById = prefs.getString('userId') ?? 'Unknown';
      String forwardedByName = prefs.getString('userName') ?? 'Unknown';
      String designationID = prefs.getString('job_role') ?? 'Unknown';
      String? type = prefs.getString('job_role');

      final ticketData = {
        'CUSTOMER_ID': userId,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? [],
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
        'SUB_ISSUE':
            (additionalData != null && additionalData.values.isNotEmpty)
                ? additionalData.values.first.toString()
                : '',
        // 'SUB_DETAILS_ISSUE': _subDetailComplaint,
        'ASSIGNED_EXECUTIVE_STAFF_ID': customerDataSalesMan?.addedById ?? '',
        'CREATED_AT': FieldValue.serverTimestamp(),
        'CALL_TYPE': "TICKET",
        'CUSTOMER_STATUS': "PENDING",
        'ADDED_ADMIN_TYPE': type,
      };
      String key = DateTime.now().microsecondsSinceEpoch.toString();
      print("Writing to CUSTOMER_LOGS");
      await db
          .collection("CUSTOMER_LOGS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));
      print("Writing to CUSTOMER_COMPLAINTS with complaintId: $complaintId");
      await db
          .collection("CUSTOMER_COMPLAINTS")
          .doc(complaintId)
          .set(complaintData, SetOptions(merge: true));
      print("complaintIdSale: $complaintIdSale");
      print(
          "Writing to CUSTOMER_CARE_LOGS with complaintIdSale: $complaintIdSale");
      print(
          "complaintDataSalesMan keys: ${complaintDataSalesMan.keys.toList()}");
      await db
          .collection("CUSTOMER_CARE_LOGS")
          .doc(complaintIdSale)
          .set(complaintDataSalesMan, SetOptions(merge: true));
      print("All data written successfully");

      // getCustomerComplaints();
      notifyListeners();
    } catch (e, stackTrace) {
      print("Error in addCustomerComplaint: $e");
      print("Stack trace: $stackTrace");
      rethrow;
    }
  }

  ///fetch CustomerComplaint

  List<CustomerComplaintModel> customerComplaints = [];
  bool isLoadingComplaints = false;

  void getCustomerComplaints() async {
    customerComplaints.clear();
    isLoadingComplaints = true;
    notifyListeners();

    try {
      QuerySnapshot snapshot = await db.collection('CUSTOMER_COMPLAINTS').get();
      for (int i = 0; i < snapshot.docs.length; i++) {
        var doc = snapshot.docs[i];
        Map map = doc.data() as Map;

        String complaintId = map["COMPLAINT_ID"] ?? "-";
        String customerId = map["CUSTOMER_ID"] ?? "-";
        String customerName = map["CUSTOMER_NAME"] ?? "-";
        List<String> complaintTypes =
            List<String>.from(map["COMPLAINT_TYPES"] ?? []);
        String bottleType = map["BOTTLE_TYPE"] ?? "-";
        int bottleCount = map["BOTTLE_COUNT"] ?? 0;
        String complaintDetails = map["COMPLAINT_DETAILS"] ?? "-";
        String status = map["STATUS"] ?? "PENDING";
        Timestamp addedDate = map["ADDED_DATE"] ?? Timestamp.now();
        String addedBy = map["ADDED_BY"] ?? "-";

        // Handle specific complaint type data
        List<String> waterQualityIssues = [];
        List<String> bottleQualityIssues = [];
        List<String> deliveryProblems = [];
        List<String> salesmanBehavior = [];
        List<String> subscriptionIssues = [];
        List<String> coolerProblems = [];
        List<String> bottleDispenserIssues = [];

        if (bottleType == 'Water Quality' &&
            map.containsKey('WATER_QUALITY_ISSUES')) {
          waterQualityIssues =
              List<String>.from(map["WATER_QUALITY_ISSUES"] ?? []);
        } else if (bottleType == 'Bottle Quality' &&
            map.containsKey('BOTTLE_QUALITY_ISSUES')) {
          bottleQualityIssues =
              List<String>.from(map["BOTTLE_QUALITY_ISSUES"] ?? []);
        } else if (bottleType == 'Delivery Problems' &&
            map.containsKey('DELIVERY_PROBLEMS')) {
          deliveryProblems = List<String>.from(map["DELIVERY_PROBLEMS"] ?? []);
        } else if (bottleType == 'Salesman Behavior' &&
            map.containsKey('SALESMAN_BEHAVIOR_ISSUES')) {
          salesmanBehavior =
              List<String>.from(map["SALESMAN_BEHAVIOR_ISSUES"] ?? []);
        } else if (bottleType == 'Subscription Issues' &&
            map.containsKey('SUBSCRIPTION_ISSUES')) {
          subscriptionIssues =
              List<String>.from(map["SUBSCRIPTION_ISSUES"] ?? []);
        } else if (bottleType == 'Cooler Problems' &&
            map.containsKey('COOLER_PROBLEMS')) {
          coolerProblems = List<String>.from(map["COOLER_PROBLEMS"] ?? []);
        } else if (bottleType == 'Bottle Dispenser Issues' &&
            map.containsKey('BOTTLE_DISPENSER_ISSUES')) {
          bottleDispenserIssues =
              List<String>.from(map["BOTTLE_DISPENSER_ISSUES"] ?? []);
        }

        CustomerComplaintModel complaintModel = CustomerComplaintModel(
          complaintId: complaintId,
          customerId: customerId,
          customerCode: map["CUSTOMER_CODE"]?.toString() ?? "",
          customerName: customerName,
          complaintTypes: complaintTypes,
          bottleType: bottleType,
          bottleCount: bottleCount,
          complaintDetails: complaintDetails,
          status: status,
          addedDate: addedDate,
          addedBy: addedBy,
          waterQualityIssues: waterQualityIssues,
          bottleQualityIssues: bottleQualityIssues,
          deliveryProblems: deliveryProblems,
          salesmanBehavior: salesmanBehavior,
          subscriptionIssues: subscriptionIssues,
          coolerProblems: coolerProblems,
          bottleDispenserIssues: bottleDispenserIssues,
        );

        customerComplaints.add(complaintModel);
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching customer complaints: $e");
    } finally {
      isLoadingComplaints = false;
      notifyListeners();
    }
  }

  DateTime? vacationFromDate;
  DateTime? vacationToDate;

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

    notifyListeners();
  }

  String vacationStatus = '';

  Future<void> fetchStaffVacationDetails(String staffId) async {
    try {
      final doc = await db.collection('STAFF_DETAILS').doc(staffId).get();
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        vacationStatus = data['VACATION_STATUS'] ?? '';
        vacationFromDate = (data['VACATION_FROM'] as Timestamp?)?.toDate();
        vacationToDate = (data['VACATION_TO'] as Timestamp?)?.toDate();
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error fetching vacation details: $e");
    }
  }

  Future<bool> removeStaffVacation(String staffId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final forwardedById = prefs.getString('adminDocId') ?? 'Unknown';
      await db.collection('STAFF_DETAILS').doc(staffId).set({
        "STATUS": "ACTIVE",
        'VACATION_STATUS': 'Available',
        'VACATION_FROM': FieldValue.delete(),
        'VACATION_TO': FieldValue.delete(),
        'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
        'VACATION_UPDATED_BY': forwardedById,
      }, SetOptions(merge: true));
      clearVacationData(); // Clear locally
      return true;
    } catch (e) {
      debugPrint('Error removing vacation: $e');
      return false;
    }
  }

  Future<bool> markStaffVacation(
    String staffId, {
    required BuildContext context,
  }) async {
    if (vacationFromDate == null || vacationToDate == null) {
      debugPrint(' Vacation dates not set');
      return false;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final forwardedById = prefs.getString('adminDocId') ?? 'Unknown';
      final forwardedByName = prefs.getString('adminName') ?? 'Unknown';
      final adminType = prefs.getString('adminType') ?? 'Unknown';

      final staffRef = db.collection('STAFF_DETAILS').doc(staffId);

      // 🧾 Fetch staff data once (needed later for logs)
      final staffDoc = await staffRef.get();
      if (!staffDoc.exists) {
        debugPrint('❌ Staff not found: $staffId');
        return false;
      }
      final staffData = staffDoc.data() as Map<String, dynamic>;

      await staffRef.set({
        "STATUS": "VACATION",
        'VACATION_STATUS': 'On Vacation',
        'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
        'VACATION_TO': Timestamp.fromDate(vacationToDate!),
        'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
        'VACATION_UPDATED_BY': forwardedById,
      }, SetOptions(merge: true));

      //  log data
      final now = DateTime.now().toLocal();
      final key = now.millisecondsSinceEpoch.toString();
      final logData = {
        'CUSTOMER_ID': staffId,
        'CUSTOMER_CATEGORY': staffData['STAFF_JOB_ROLE'] ?? '',
        'CUSTOMER_NAME': staffData['STAFF_NAME'] ?? '',
        'CUSTOMER_PHONE': staffData['STAFF_PHONE_NUMBER'] ?? '',
        'REGION': staffData['STAFF_REGION'] ?? '',
        'REGION_ID': staffData['STAFF_REGION_ID'] ?? '',
        'ROUTE': (staffData['STAFF_ROUTE'] as List?)?.join(', ') ?? '',
        'ADDED_BY_NAME': forwardedByName,
        'FORWARDED_BY_ID': forwardedById,
        'DATE': now.toString().split(' ')[0],
        'TIME': now.toString().split(' ')[1],
        'CALL_TYPE': 'MARK VACATION',
        'VACATION_STATUS': 'On Vacation',
        'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
        'VACATION_TO': Timestamp.fromDate(vacationToDate!),
        'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
        'ADDED_BY_DATE_MILLIS': FieldValue.serverTimestamp(),
        'CREATED_AT': FieldValue.serverTimestamp(),
        '-doneVACATION_UPDATED_BY': forwardedById,
        'ADDED_ADMIN_TYPE': adminType,
      };

      await db
          .collection('CUSTOMER_LOGS')
          .doc(key)
          .set(logData, SetOptions(merge: true));

      clearVacationData();

      debugPrint(' Vacation marked successfully for $staffId');
      return true;
    } catch (e, st) {
      debugPrint('⚠️ Error marking vacation: $e\n$st');
      return false;
    }
  }

  // Future<bool> markStaffVacation(String staffId,
  //     {required BuildContext context}) async {
  //   print("Ddddddddddddd");
  //   if (vacationFromDate == null || vacationToDate == null) {
  //     debugPrint('Vacation dates not set');
  //     return false;
  //   }
  //
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     String forwardedById = prefs.getString('adminDocId') ?? 'Unknown';
  //     String forwardedByName = prefs.getString('adminName') ?? 'Unknown';
  //     // String designationID = prefs.getString('Designation_id') ?? 'Unknown';
  //     String? type = prefs.getString('adminType');
  //
  //     // final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
  //
  //     // Update vacation status in STAFF_DETAILS
  //     await db.collection('STAFF_DETAILS').doc(staffId).update({
  //       'VACATION_STATUS': 'On Vacation',
  //       'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
  //       'VACATION_TO': Timestamp.fromDate(vacationToDate!),
  //       'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
  //       'VACATION_UPDATED_BY': forwardedById,
  //       'VACATION_UPDATED_BY': forwardedById,
  //     });
  //
  //     // Fetch staff data
  //     DocumentSnapshot staffDoc =
  //         await db.collection("STAFF_DETAILS").doc(staffId).get();
  //     if (!staffDoc.exists) {
  //       debugPrint('Staff $staffId not found');
  //       return false;
  //     }
  //     Map<String, dynamic> staffData = staffDoc.data() as Map<String, dynamic>;
  //
  //     // Construct log data
  //     final ticketData = {
  //       'CUSTOMER_ID': staffId,
  //       'CUSTOMER_CATEGORY': staffData['STAFF_JOB_ROLE'] ?? '',
  //       'CUSTOMER_NAME': staffData['STAFF_NAME'] ?? '',
  //       'CUSTOMER_PHONE': staffData['STAFF_PHONE_NUMBER'] ?? '',
  //       'REGION': staffData['STAFF_REGION'] ?? '',
  //       'REGION_ID': staffData['STAFF_REGION_ID'] ?? '',
  //       'ROUTE': (staffData['STAFF_ROUTE'] as List<dynamic>?)?.join(', ') ?? '',
  //       'ADDED_BY_NAME': forwardedByName,
  //       'DATE': DateTime.now().toLocal().toString().split(' ')[0],
  //       'TIME': DateTime.now().toLocal().toString().split(' ')[1],
  //       'FORWARDED_BY_ID': forwardedById,
  //       'ADDED_BY_DATE_MILLIS': FieldValue.serverTimestamp(),
  //       'CREATED_AT': FieldValue.serverTimestamp(),
  //       'CALL_TYPE': "MARK VACATION",
  //       'VACATION_STATUS': 'On Vacation',
  //       'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
  //       'VACATION_TO': Timestamp.fromDate(vacationToDate!),
  //       'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
  //       '-doneVACATION_UPDATED_BY': forwardedById,
  //       'ADDED_ADMIN_TYPE': type,
  //     };
  //
  //     // Use timestamp as unique document ID if not already set
  //     String key = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //     // Write ticket data to both collections
  //
  //     await db
  //         .collection("CUSTOMER_LOGS")
  //         .doc(key)
  //         .set(ticketData, SetOptions(merge: true));
  //
  //     // Refresh activity logs
  //     // pro.fetchLastThreeActivityLogs(pro.selectedCustomerID);
  //
  //     clearVacationData();
  //     debugPrint('Vacation marked successfully');
  //     return true;
  //   } catch (e) {
  //     debugPrint('Error marking vacation: $e');
  //     return false;
  //   }
  // }

  DateTime? fromPhoneOrderDate;
  DateTime? toPhoneOrderDate;

  // void filterPhoneOrdersByCityAndStatus() {
  //   filterAdminPhoneOrdersList = adminPhoneOrdersList.where((order) {
  //     // Status filtering
  //     final statusMatch = selectedStatus == "All" ||
  //         (order.phoneOrderStatus?.trim().toUpperCase() ?? '') ==
  //             selectedStatus.toUpperCase();
  //
  //     // Region filtering
  //     final regionMatch = selectedCitys == "All" ||
  //         (order.region?.trim().toLowerCase() ?? '') ==
  //             selectedCitys.toLowerCase();
  //
  //     // Route filtering - FIXED: Handle empty string as null
  //     bool routeMatch = _selectedRouteNoPhoneOrder == null ||
  //         _selectedRouteNoPhoneOrder == "" ||
  //         _selectedRouteNoPhoneOrder == "All" ||
  //         order.route == _selectedRouteNoPhoneOrder;
  //
  //     // Date filtering - FIXED: Proper inclusive range
  //     bool dateMatch = true;
  //     if (fromPhoneOrderDate != null && toPhoneOrderDate != null) {
  //       // Get order date without time (start of day)
  //       final orderDate = DateTime(
  //           order.dateTime.year, order.dateTime.month, order.dateTime.day);
  //
  //       // Normalize filter dates to start of day
  //       final fromDate = DateTime(fromPhoneOrderDate!.year,
  //           fromPhoneOrderDate!.month, fromPhoneOrderDate!.day);
  //
  //       final toDate = DateTime(toPhoneOrderDate!.year, toPhoneOrderDate!.month,
  //           toPhoneOrderDate!.day);
  //
  //       // Inclusive range check: orderDate >= fromDate AND orderDate <= toDate
  //       dateMatch = (orderDate.isAtSameMomentAs(fromDate) ||
  //               orderDate.isAfter(fromDate)) &&
  //           (orderDate.isAtSameMomentAs(toDate) || orderDate.isBefore(toDate));
  //     } else if (fromPhoneOrderDate != null) {
  //       // Only from date is set
  //       final orderDate = DateTime(
  //           order.dateTime.year, order.dateTime.month, order.dateTime.day);
  //       final fromDate = DateTime(fromPhoneOrderDate!.year,
  //           fromPhoneOrderDate!.month, fromPhoneOrderDate!.day);
  //       dateMatch =
  //           orderDate.isAtSameMomentAs(fromDate) || orderDate.isAfter(fromDate);
  //     } else if (toPhoneOrderDate != null) {
  //       // Only to date is set
  //       final orderDate = DateTime(
  //           order.dateTime.year, order.dateTime.month, order.dateTime.day);
  //       final toDate = DateTime(toPhoneOrderDate!.year, toPhoneOrderDate!.month,
  //           toPhoneOrderDate!.day);
  //       dateMatch =
  //           orderDate.isAtSameMomentAs(toDate) || orderDate.isBefore(toDate);
  //     }
  //
  //     print('Order: ${order.customerName} - ${order.dateTime}');
  //     print('Matches: '
  //         'Status=$statusMatch (selected: $selectedStatus, order: ${order.phoneOrderStatus}), '
  //         'Region=$regionMatch (selected: $selectedCitys, order: ${order.region}), '
  //         'Route=$routeMatch (selected: "$_selectedRouteNoPhoneOrder", route: "${order.route}"), '
  //         'Date=$dateMatch (order date: ${DateTime(order.dateTime.year, order.dateTime.month, order.dateTime.day)}, '
  //         'from: $fromPhoneOrderDate, to: $toPhoneOrderDate)');
  //
  //     return statusMatch && regionMatch && dateMatch && routeMatch;
  //   }).toList();
  //
  //   print('Filtered orders count: ${filterAdminPhoneOrdersList.length}');
  //   notifyListeners();
  // }

// Fixed date selection methods
  void selectFromDatePhoneOrder(BuildContext context) async {
    print("Selecting from date");
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: fromPhoneOrderDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      // Normalize to start of day
      picked = DateTime(picked.year, picked.month, picked.day);

      // If to date is null, set it to the same day
      if (toPhoneOrderDate == null) {
        toPhoneOrderDate = picked;
      }

      // Validate that from is not after to
      final toDateNormalized = DateTime(
        toPhoneOrderDate!.year,
        toPhoneOrderDate!.month,
        toPhoneOrderDate!.day,
      );

      if (picked.isAfter(toDateNormalized)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('From date cannot be after To date'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      fromPhoneOrderDate = picked;
      print("From date set to: $fromPhoneOrderDate");

      // Apply filters immediately
      // filterPhoneOrdersByCityAndStatus();
    }
  }

  void selectToDatePhoneOrder(BuildContext context) async {
    print("Selecting to date");
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: toPhoneOrderDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      // Normalize to start of day
      picked = DateTime(picked.year, picked.month, picked.day);

      // Validate against fromDate
      if (fromPhoneOrderDate != null) {
        final fromDateNormalized = DateTime(fromPhoneOrderDate!.year,
            fromPhoneOrderDate!.month, fromPhoneOrderDate!.day);
        if (picked.isBefore(fromDateNormalized)) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('To date cannot be before From date'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
      }

      toPhoneOrderDate = picked;
      print("To date set to: $toPhoneOrderDate");

      // Apply filters
      // filterPhoneOrdersByCityAndStatus();
    }
  }

  List<PhoneOrderModelAdmin> adminPhoneOrdersList = [];
  List<PhoneOrderModelAdmin> filterAdminPhoneOrdersList = [];

  // void searchPhoneOrders(String query) {
  //   print('Searching for: $query');
  //   if (query.isEmpty) {
  //     // If search query is empty, restore the original list
  //     filterAdminPhoneOrdersList =
  //         List<PhoneOrderModelAdmin>.from(adminPhoneOrdersList);
  //     print(
  //         'Restored original list with ${filterAdminPhoneOrdersList.length} items');
  //   } else {
  //     // Filter the list based on the query
  //     filterAdminPhoneOrdersList = adminPhoneOrdersList.where((enquiry) {
  //       final customerName = enquiry.customerName?.toLowerCase() ?? '';
  //       // Join customerPhone list into a single string for searching
  //       final customerPhone = enquiry.customerPhone?.toLowerCase() ?? '';
  //       final buildingName = enquiry.buildingName?.toLowerCase() ?? '';
  //       final queryLower = query.toLowerCase();
  //
  //       return customerName.contains(queryLower) ||
  //           customerPhone.contains(queryLower) ||
  //           buildingName.contains(queryLower);
  //     }).toList();
  //     print(
  //         'Filtered list to ${filterAdminPhoneOrdersList.length} items for query: $query');
  //   }
  //   notifyListeners(); // Update the UI
  // }

  bool isLoadingPhoneOrder = false;
  String _selectedStatus =
      "Pending"; // Default to "Pending" to match your initial filter
  String get selectedStatus => _selectedStatus;

  void setPhoneOrderStatus(String status) {
    _selectedStatus = status;
    notifyListeners();
  }

  void refreshold(BuildContext context) {
    print("Region list length: ${regionList.length}");
    print(
        "Unique region count: $regionList.map((r) => r.regionName).toSet().length}");

    setSelectedCityIndex(0, 'Pending');
    _selectedRouteNoPhoneOrder = '';
    setSelectedPhoneOrderStatusIndex(0, 'Pending');
    _selectedLocationForPhoneOrder = 'All';
    fromPhoneOrderDate = null;
    toPhoneOrderDate = null;
    searchPhoneOrderController.clear();
    // fetchAllPhoneOrdersForAdmin();
    print('Refreshing with selectedCityRegion: $selectedCitys');
    notifyListeners();
  }

  void refresh(BuildContext context) {
    setSelectedCityIndex(0, 'PENDING');
    setSelectedRouteForCustomerReport('Route');
    fetchAllRegions();
    _selectedRouteNoForReport = 'Route';
    routeNumberController.clear();
    roomNumberController.clear();
    selectedRegionNameForDSR = "All";
    selectedRegionForDSR = "All";
    _selectedLocationForPhoneOrder = 'All';
    setSelectedPhoneOrderStatusIndex(0, 'PENDING');
    _selectedStaffForPhoneOrder = null;
    _fromDate = null;
    _toDate = null;
    searchPhoneOrderController.clear();
    regionController.clear();
    fetchAdminRoutes();

    // ✅ Staff fetch — region filter illaathe all regions
    fetchStaffForPhoneOrderFilter(regionId: null);

    fetchInitialPhoneOrders(
      toDate: toDate,
      fromDate: fromDate,
      regionQuery: selectedRegionForDSR,
      routeQuery: 'Route',
      locationQuery: selectedLocationForPhoneOrder,
      staffQuery: null,
      queryText: searchPhoneOrderController.text,
      statusQuery: selectedStatus,
    );
    notifyListeners();
  }

  Future<void> fetchAndExportAllFilteredStaff(
      String selectedRegion, String selectedRole) async {
    try {
      Query query = FirebaseFirestore.instance.collection('STAFF_DETAILS');

      if (selectedRegion != 'All') {
        query = query.where('STAFF_REGION', isEqualTo: selectedRegion);
      }
      if (selectedRole != 'All') {
        query = query.where('STAFF_JOB_ROLE', isEqualTo: selectedRole);
      }

      QuerySnapshot snapshot = await query.get();

      final List<StaffDetailsClass> allStaff = snapshot.docs
          .map((doc) =>
              StaffDetailsClass.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      exportStaffExcel(allStaff);
    } catch (e) {
      print('❌ Error during export: $e');
    }
  }

  void exportStaffExcel(List<StaffDetailsClass> staffList) {
    final excel = Excel.createExcel();
    final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
    final Sheet sheet = excel[sheetName]!;

    // Header
    sheet.appendRow(['Name', 'Phone', 'Region', 'Role']);

    // Data Rows
    for (var staff in staffList) {
      sheet.appendRow([
        staff.staffName,
        staff.staffPhoneNumber,
        staff.staffRegion,
        staff.staffJobRole,
      ]);
    }

    // Download for Web
    if (kIsWeb) {
      final List<int>? fileBytes = excel.save();
      if (fileBytes != null) {
        final blob = html.Blob([Uint8List.fromList(fileBytes)]);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", "staff_report.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        print('❌ Excel save returned null');
      }
    }
  }

  void exportStaffExcelworking({
    required List<StaffDetailsClass> filteredList,
    required bool isFilterApplied,
  }) async {
    final excel = Excel.createExcel();
    final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
    final Sheet sheet = excel[sheetName]!;

    // Step 1: Add heading row
    sheet.appendRow(['Name', 'Phone', 'Region', 'Role']);

    // Step 2: Fetch full data if no filters are applied
    List<StaffDetailsClass> exportList = [];

    if (!isFilterApplied) {
      // 🔄 Fetch all data directly from Firestore
      final snapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .orderBy('ADDED_TIME', descending: true)
          .get();

      exportList = snapshot.docs.map((doc) {
        final data = doc.data();
        return StaffDetailsClass.fromMap(data);
      }).toList();
    } else {
      // ✅ Use filtered list from memory
      exportList = filteredList;
    }

    // Step 3: Write rows to sheet
    for (var staff in exportList) {
      sheet.appendRow([
        staff.staffName ?? '',
        staff.staffPhoneNumber ?? '',
        staff.staffRegion ?? '',
        staff.staffJobRole ?? '',
      ]);
    }

    // Step 4: Trigger download (for web)
    if (kIsWeb) {
      final List<int>? fileBytes = excel.save();
      if (fileBytes != null) {
        final blob = html.Blob([Uint8List.fromList(fileBytes)]);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", "staff_report.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        print('❌ Excel save returned null');
      }
    }
  }

  void exportTestExcel() {
    var excel = Excel.createExcel();
    final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
    final Sheet sheet = excel[sheetName]!;

    // Step 1: Add header
    sheet.appendRow(['Name', 'Phone']);

    // Step 2: Add dummy data
    sheet.appendRow(['John Doe', '1234567890']);
    sheet.appendRow(['Alice', '9876543210']);

    // Step 3: Save and download
    if (kIsWeb) {
      final List<int>? fileBytes = excel.save();
      if (fileBytes != null) {
        final blob = html.Blob([Uint8List.fromList(fileBytes)]);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", "test.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    }
  }

  Future<void> downloadFilteredPhoneordersAsExcelold() async {
    final excel = Excel.createExcel(); // Create without default sheet
    final customSheet = excel['Sheet1'];

    // Title row
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Phone Order Report';

    // Date filter row
    customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
            .value =
        'Date Range: ${fromPhoneOrderDate != null ? '${DateFormat('dd/MM/yyyy').format(fromPhoneOrderDate!)} - ${DateFormat('dd/MM/yyyy').format(toPhoneOrderDate!)}' : 'All Dates'}';

    // Header row
    final headers = [
      'Date',
      'Customer Name',
      'Mobile Number',
      'Region',
      'Route',
      'Enquiry Added By',
      'Building Name',
      'Building No',
      'Floor No',
      'Room No'
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    // Data rows
    var row = 4;
    for (var settlement in filterAdminPhoneOrdersList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = DateFormat('dd/MM/yyyy').format(settlement.dateTime);
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.route;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.addedBy;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.floor;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.roomNumber;
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final blob = html.Blob([
          bytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", "phoneorder_report.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {
        // Handle non-web platforms (e.g., save to local storage or share)
        // Example: await File('enquiry_report.xlsx').writeAsBytes(bytes);
      }
    } catch (e) {
      print('Error generating Excel: $e');
      // Optionally notify user of the error (e.g., via a snackbar or dialog)
    }
  }

  Future<void> downloadFilteredPhoneordersAsExcel() async {
    // Prevent multiple rapid calls
    if (_isDownloading) {
      print('Download already in progress');
      return;
    }

    // Cancel any existing timer
    _debounceTimer?.cancel();

    // Set debounce timer to prevent rapid multiple calls
    _debounceTimer = Timer(Duration(milliseconds: 300), () async {
      await _performDownload();
    });
  }

  Future<void> _performDownload() async {
    if (_isDownloading) return;

    _isDownloading = true;
    notifyListeners(); // Update UI to show loading state

    try {
      final excel = Excel.createExcel();
      final customSheet = excel['Sheet1'];

      // Title row
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
          .value = 'Phone Order Report';

      // Date filter row
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
              .value =
          'Date Range: ${fromPhoneOrderDate != null ? '${DateFormat('dd/MM/yyyy').format(fromPhoneOrderDate!)} - ${DateFormat('dd/MM/yyyy').format(toPhoneOrderDate!)}' : 'All Dates'}';

      // Header row
      final headers = [
        'Date',
        'Customer Name',
        'Customer ID',
        'Customer Code',
        'Mobile Number',
        'Region',
        'Route',
        'Enquiry Added By',
        'Building Name',
        'Building No',
        'Floor No',
        'Room No',
        'DSR',
        'Price',
        'Five Gallon',
        'Delivery Time',
        'Status',
        'Cancel Reason',
        'Ordered By',
        'Order By Designation',
        'Acknowledgment Status',
        'Acknowledged Staff',
        'Rejected Staff',
      ];
      for (var i = 0; i < headers.length; i++) {
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
            .value = headers[i];
      }

      // Data rows
      var row = 4;
      for (var settlement in filterAdminPhoneOrdersList) {
        customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
                .value =
            DateFormat('dd/MM/yyyy hh:mm a').format(settlement.dateTime);
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
            .value = settlement.customerName;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value = settlement.customerId;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
            .value = settlement.customerCode;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
            .value = settlement.customerPhone;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
            .value = settlement.region;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
            .value = settlement.route;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
            .value = settlement.addedBy;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
            .value = settlement.buildingName;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
            .value = settlement.buildingNumber;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
            .value = settlement.floor;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
            .value = settlement.roomNumber;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
            .value = settlement.dsr;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
            .value = settlement.customerPrice;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
            .value = settlement.fiveGallonBottle;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
            .value = settlement.deliveryTime;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
            .value = settlement.phoneOrderStatus;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row))
            .value = settlement.cancelReason;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 18, rowIndex: row))
            .value = settlement.orderByName;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 19, rowIndex: row))
            .value = settlement.orderByDesignation;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 20, rowIndex: row))
            .value = settlement.acknowledgmentStatus;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 21, rowIndex: row))
            .value = settlement.acknowledgedStaffName;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 22, rowIndex: row))
            .value = settlement.rejectedStaffName;
        row++;
      }

      final bytes = excel.save();
      if (bytes == null) {
        throw Exception('Failed to generate Excel file');
      }

      if (kIsWeb) {
        await _downloadForWeb(bytes);
      } else {
        // await _downloadForMobile(bytes);
      }

      print('Excel file downloaded successfully!');
    } catch (e) {
      print('Error generating Excel: $e');
      rethrow; // Let the UI handle the error
    } finally {
      _isDownloading = false;
      notifyListeners(); // Update UI to hide loading state
    }
  }

  Future<void> _downloadForWeb(List<int> bytes) async {
    // Generate unique filename to avoid caching issues
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final fileName = 'phoneorder_report_$timestamp.xlsx';

    // Create blob
    final blob = html.Blob([bytes],
        'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    final url = html.Url.createObjectUrlFromBlob(blob);

    try {
      // Use window.open - this method is less likely to trigger multiple download dialog
      html.window.open(url, '_blank');

      // Alternative approach if window.open doesn't work:
      // _downloadWithAnchor(url, fileName);
    } finally {
      // Clean up after a delay
      Timer(Duration(seconds: 2), () {
        html.Url.revokeObjectUrl(url);
      });
    }
  }

  // Alternative download method if window.open doesn't work
  void _downloadWithAnchor(String url, String fileName) {
    final anchor = html.AnchorElement()
      ..href = url
      ..style.display = 'none'
      ..download = fileName
      ..target = '_blank';

    html.document.body!.append(anchor);

    // Small delay before clicking
    Timer(Duration(milliseconds: 100), () {
      anchor.click();
      Timer(Duration(milliseconds: 100), () {
        anchor.remove();
      });
    });
  }

  @override
  bool _isDownloading = false;
  Timer? _debounceTimer;

  bool get isDownloading => _isDownloading;
  bool isRefreshingPhoneOrders = false;

  // fetchAllPhoneOrdersForAdmin() async {
  //   if (isLoadingPhoneOrder) return;
  //   print("Admin fetching phone orders for status: ");
  //   isLoadingPhoneOrder = true;
  //   adminPhoneOrdersList.clear();
  //   filterAdminPhoneOrdersList.clear();
  //   // notifyListeners(); // Show loader
  //
  //   DateTime now = DateTime.now();
  //   DateTime firstDate = DateTime(now.year, now.month, now.day);
  //   DateTime endDate =
  //       firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
  //
  //   try {
  //     final querySnapshot;
  //     String dateField = "";
  //
  //     querySnapshot = await db
  //         .collection("PHONE_ORDERS")
  //         // .where("PHONE_ORDER_STATUS", isEqualTo: 'PENDING')
  //         // .where(dateField, isGreaterThanOrEqualTo: firstDate)
  //         .orderBy("ADDED_DATE", descending: true)
  //         // .where(dateField, isLessThanOrEqualTo: endDate)
  //         // .orderBy(dateField, descending: true)
  //         .get();
  //
  //     print("Fetched ${querySnapshot.docs.length} orders");
  //
  //     for (var element in querySnapshot.docs) {
  //       Map<dynamic, dynamic> map = element.data();
  //
  //       DateTime orderDate = map['ADDED_DATE'] != null
  //           ? (map['ADDED_DATE'] as Timestamp).toDate()
  //           : DateTime.now();
  //
  //       DateTime dateTime = map['ADDED_DATE'] != null
  //           ? (map['ADDED_DATE'] as Timestamp).toDate()
  //           : DateTime.now();
  //       double customerPrice = 0.0;
  //       var price = map["CUSTOMER_PRICE"];
  //       if (price is int) {
  //         customerPrice = price.toDouble();
  //       } else if (price is double) {
  //         customerPrice = price;
  //       } else if (price is String) {
  //         customerPrice = double.tryParse(price) ?? 0.0;
  //       }
  //
  //       adminPhoneOrdersList.add(PhoneOrderModelAdmin(
  //         0,
  //         map["PHONE_ORDER_ID"] ?? "",
  //         map["CUSTOMER_ID"] ?? "",
  //         map["CUSTOMER_NAME"] ?? "",
  //         map["CUSTOMER_CATEGORY"] ?? "",
  //         map["CUSTOMER_PHONE"] ?? "",
  //         map["PHONE_ORDER_STATUS"] ?? "",
  //         map["REGION"] ?? "",
  //         map["REGION_ID"] ?? "",
  //         map["BUILDING_NAME"] ?? "",
  //         map["BUILDING_NUMBER"] ?? "",
  //         map["BUILDING_ID"] ?? "",
  //         map["ROOM_NUMBER"] ?? "",
  //         map["ROUTE_NUMBER"] ?? "",
  //         map["FLOOR"] ?? "",
  //         map["DELIVERY_TIME"] ?? "",
  //         map["CUSTOMER_STATUS"] ?? "",
  //         map["DND_STATUS"] ?? "",
  //         orderDate,
  //         map['FIVE_GALLON_BOTTLE'] ?? 0,
  //         customerPrice,
  //         map["REASON"] ?? '',
  //         map["CANCELLATION_TYPE"] ?? '',
  //         dateTime,
  //         map["WHATSAPP"] ?? '',
  //         map["LOCATION"] ?? '',
  //         map["BUILDING_STREET"] ?? '',
  //         map["EMAIL"] ?? '',
  //         map["MAIN_ROAD"] ?? '',
  //         map["ADDED_BY"] ?? '',
  //         map["LATITUDE"]?.toString() ?? '',
  //         map["LONGITUDE"]?.toString() ?? '',
  //         map["ORDER_BY_NAME"]?.toString() ?? '',
  //         map["ORDER_BY_DESIGNATION"]?.toString() ?? '',
  //         map["DSR_BOTTLE"] ?? 0,
  //       ));
  //     }
  //
  //     filterAdminPhoneOrdersList = List.from(adminPhoneOrdersList);
  //     print("Final list countssdddddd: ${filterAdminPhoneOrdersList.length}");
  //   } catch (e) {
  //     print("Error in admin fetcssssh: $e");
  //   }
  //
  //   isLoadingPhoneOrder = false;
  //   notifyListeners();
  // }

  int phoneOrderPageSize = 100;
  int phoneOrderCurrentPageIndex = 0;
  int phoneOrderTotalPages = 0;
  int phoneOrderDocCount = 0;
  bool isUsingAlgoliaForPhoneOrders = false;
  bool isLoadingPhoneOrders = false;
  List<List<DocumentSnapshot>> phoneOrderPages = [];
  DocumentSnapshot? phoneOrderLastDocument;

  // Staff filter for phone orders
  String? _selectedStaffForPhoneOrder;
  String? get selectedStaffForPhoneOrder => _selectedStaffForPhoneOrder;

  void setSelectedStaffForPhoneOrder(String? staffId) {
    _selectedStaffForPhoneOrder = staffId;
    notifyListeners();
  }

  void clearStaffFilter() {
    _selectedStaffForPhoneOrder = null;
    notifyListeners();
  }

  /// Resolves a staff document id to [ADDED_BY_NAME] for Algolia customer search.
  String? staffNameForCustomerReportFilter(String? staffIdOrName) {
    if (staffIdOrName == null || staffIdOrName.trim().isEmpty) return null;
    final trimmed = staffIdOrName.trim();
    for (final staff in phoneOrderStaffList) {
      if (staff.staffId == trimmed) return staff.staffName;
    }
    for (final staff in phoneOrderStaffList) {
      if (staff.staffName == trimmed) return trimmed;
    }
    return trimmed;
  }

  ///fetch phone orders functions
  Future<void> fetchInitialPhoneOrders({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? statusQuery,
    String? locationQuery,
    String? staffQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingPhoneOrders = true;
    notifyListeners();

    // 🧹 Reset pagination data
    phoneOrderPages = [];
    phoneOrderCurrentPageIndex = 0;
    phoneOrderLastDocument = null;
    phoneOrderDocCount = 0;
    adminPhoneOrdersList.clear();
    filterAdminPhoneOrdersList.clear();

    try {
      dynamic countQuery = db.collection("PHONE_ORDERS");
      dynamic query = db
          .collection("PHONE_ORDERS")
          .orderBy("ADDED_DATE", descending: true)
          .limit(phoneOrderPageSize);

      // Apply filters
      if (statusQuery != null &&
          statusQuery.isNotEmpty &&
          statusQuery != "All" &&
          statusQuery != "") {
        if (statusQuery == "RESCHEDULED") {
          statusQuery = "Rescheduled";
        }
        final normalizedStatus = statusQuery != "Rescheduled"
            ? statusQuery.toUpperCase()
            : statusQuery;

        countQuery =
            countQuery.where("PHONE_ORDER_STATUS", isEqualTo: normalizedStatus);
        query = query.where("PHONE_ORDER_STATUS", isEqualTo: normalizedStatus);
      }

      if (regionQuery != null &&
          regionQuery.isNotEmpty &&
          regionQuery != "All") {
        countQuery = countQuery.where("REGION_ID", isEqualTo: regionQuery);
        query = query.where("REGION_ID", isEqualTo: regionQuery);
      }

      if (routeQuery != null &&
          routeQuery.isNotEmpty &&
          routeQuery != "Route" &&
          routeQuery != "") {
        countQuery = countQuery.where("ROUTE_NUMBER", isEqualTo: routeQuery);
        query = query.where("ROUTE_NUMBER", isEqualTo: routeQuery);
      }

      if (locationQuery != null &&
          locationQuery.isNotEmpty &&
          locationQuery != "All") {
        countQuery = countQuery.where("LOCATION", isEqualTo: locationQuery);
        query = query.where("LOCATION", isEqualTo: locationQuery);
      }

      if (staffQuery != null && staffQuery.isNotEmpty && staffQuery != "All") {
        countQuery =
            countQuery.where("ASSIGNED_STAFF_ID", arrayContains: staffQuery);
        query = query.where("ASSIGNED_STAFF_ID", arrayContains: staffQuery);
      }

      if (fromDate != null && toDate != null) {
        countQuery = countQuery
            .where("ADDED_DATE",
                isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate))
            .where("ADDED_DATE",
                isLessThanOrEqualTo: Timestamp.fromDate(toDate));

        query = query
            .where("ADDED_DATE",
                isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate))
            .where("ADDED_DATE",
                isLessThanOrEqualTo: Timestamp.fromDate(toDate));
      }

      if (queryText != null && queryText.trim().isNotEmpty) {
        // Use both keyword search and multi-field search together
        await _performCombinedSearch(queryText, query, countQuery);
        return; // Skip normal query execution when using combined search
      }

      // Get total count
      final snapshotCount =
          await countQuery.count().get(source: AggregateSource.server);
      phoneOrderDocCount = snapshotCount.count ?? 0;

      // Fetch first page
      final value = await query.get();
      if (value.docs.isNotEmpty) {
        phoneOrderPages = [value.docs];
        phoneOrderCurrentPageIndex = 0;
        phoneOrderLastDocument = value.docs.last;
        _processFetchedPhoneOrders(value.docs, startSerial: 1);
      } else {
        adminPhoneOrdersList.clear();
        filterAdminPhoneOrdersList.clear();
      }
    } catch (e) {
      print("❌ Error fetching initial phone orders: $e");
    } finally {
      isLoadingPhoneOrders = false;
      notifyListeners();
    }
  }

  Future<void> fetchPhoneOrdersAtPage(int pageIndex) async {
    if (pageIndex < 0 ||
        pageIndex >= (phoneOrderDocCount / phoneOrderPageSize).ceil()) return;

    isLoadingPhoneOrders = true;
    notifyListeners();

    try {
      // Cached page available
      if (pageIndex < phoneOrderPages.length) {
        phoneOrderCurrentPageIndex = pageIndex;
        _processFetchedPhoneOrders(
          phoneOrderPages[pageIndex],
          startSerial: pageIndex * phoneOrderPageSize + 1,
        );
        return;
      }

      // Load missing pages
      for (int i = phoneOrderPages.length; i <= pageIndex; i++) {
        await fetchNextPhoneOrdersPage();
      }

      if (pageIndex < phoneOrderPages.length) {
        phoneOrderCurrentPageIndex = pageIndex;
        _processFetchedPhoneOrders(
          phoneOrderPages[pageIndex],
          startSerial: pageIndex * phoneOrderPageSize + 1,
        );
      }
    } catch (e) {
      print("❌ Error fetching phone orders page $pageIndex: $e");
    } finally {
      isLoadingPhoneOrders = false;
      notifyListeners();
    }
  }

  Future<void> fetchNextPhoneOrdersPage() async {
    if (phoneOrderLastDocument == null && phoneOrderPages.isNotEmpty) return;

    dynamic query = db
        .collection("PHONE_ORDERS")
        .orderBy("ADDED_DATE", descending: true)
        .limit(phoneOrderPageSize);

    // Apply filters
    if (selectedStatus != null &&
        selectedStatus!.isNotEmpty &&
        selectedStatus != "All" &&
        selectedStatus != "") {
      query = query.where("PHONE_ORDER_STATUS", isEqualTo: selectedStatus);
    }
    if (selectedRegionForDSR != null &&
        selectedRegionForDSR!.isNotEmpty &&
        selectedRegionForDSR != "All") {
      query = query.where("REGION_ID", isEqualTo: selectedRegionForDSR);
    }
    if (selectedRouteNoForReport != null &&
        selectedRouteNoForReport!.isNotEmpty &&
        selectedRouteNoForReport != "Route" &&
        selectedRouteNoForReport != "") {
      query = query.where("ROUTE_NUMBER", isEqualTo: selectedRouteNoForReport);
    }
    if (selectedLocationForPhoneOrder != null &&
        selectedLocationForPhoneOrder.isNotEmpty &&
        selectedLocationForPhoneOrder != "All") {
      query = query.where("LOCATION", isEqualTo: selectedLocationForPhoneOrder);
    }
    if (fromDate != null && toDate != null) {
      query = query
          .where("ADDED_DATE",
              isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!))
          .where("ADDED_DATE",
              isLessThanOrEqualTo: Timestamp.fromDate(toDate!));
    }
    if (searchPhoneOrderController.text.trim().isNotEmpty) {
      query = query.where("SEARCHABLE_FIELD",
          arrayContains: searchPhoneOrderController.text.toLowerCase().trim());
    }

    if (_selectedStaffForPhoneOrder != null &&
        _selectedStaffForPhoneOrder!.isNotEmpty &&
        _selectedStaffForPhoneOrder != "All") {
      query = query.where("ACKNOWLEDGED_BY",
          isEqualTo: _selectedStaffForPhoneOrder);
    }

    if (phoneOrderLastDocument != null) {
      query = query.startAfterDocument(phoneOrderLastDocument!);
    }

    try {
      final value = await query.get();
      if (value.docs.isNotEmpty) {
        phoneOrderPages.add(value.docs);
        phoneOrderLastDocument = value.docs.last;
      }
    } catch (e) {
      print("❌ Error fetching next phone orders page: $e");
    }
  }

  void _processFetchedPhoneOrders(List<DocumentSnapshot> docs,
      {int startSerial = 1}) {
    adminPhoneOrdersList.clear();
    filterAdminPhoneOrdersList.clear();

    for (int i = 0; i < docs.length; i++) {
      final data = docs[i].data() as Map<String, dynamic>?;
      if (data == null) continue;

      PhoneOrderModelAdmin order = PhoneOrderModelAdmin.fromMap(data);
      order.serialNo = startSerial + i;
      adminPhoneOrdersList.add(order);
    }

    filterAdminPhoneOrdersList = List.from(adminPhoneOrdersList);
    notifyListeners();
  }

  // void _processFetchedDataForPhoneOrders(List<PhoneOrderModelAdmin> results) {
  //   adminPhoneOrdersList = results;
  //   filterAdminPhoneOrdersList = List<PhoneOrderModelAdmin>.from(results);
  //   notifyListeners();
  // }
  //
  // void assignSerialNumbersToPhoneOrders(List<PhoneOrderModelAdmin> list,
  //     {int start = 1}) {
  //   for (int i = 0; i < list.length; i++) {
  //     list[i].serialNo = start + i;
  //   }
  // }
  //
  // bool hasActivePhoneOrdersFilters({
  //   String? queryText,
  //   String? regionQuery,
  //   String? statusQuery,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  // }) {
  //   // ✅ Add statusQuery check
  //   if (statusQuery != null && statusQuery.isNotEmpty && statusQuery != "All") {
  //     return true;
  //   }
  //
  //   if (queryText != null && queryText.trim().isNotEmpty) {
  //     return true;
  //   }
  //
  //   if (regionQuery != null && regionQuery.isNotEmpty && regionQuery != "All") {
  //     return true;
  //   }
  //
  //   if (fromDate != null && toDate != null) {
  //     return true;
  //   }
  //
  //   return false;
  // }
  // Future<void> fetchInitialPhoneOrdersAlgolia({
  //   String? queryText,
  //   String? regionQuery,
  //   String? statusQuery,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  // }) async {
  //   isLoadingPhoneOrders = true;
  //   notifyListeners();
  //
  //   try {
  //     // ✅ REPLACE hasActivePhoneOrdersFilters with direct check
  //     final hasFilters =
  //         (statusQuery != null && statusQuery.isNotEmpty && statusQuery != "All") ||
  //             (queryText != null && queryText.trim().isNotEmpty) ||
  //             (regionQuery != null && regionQuery.isNotEmpty && regionQuery != "All");
  //
  //     print("hasFilters: $hasFilters"); // Debug
  //     print("statusQuery: $statusQuery"); // Debug
  //
  //     if (!hasFilters) {
  //       print("No filters detected - clearing lists"); // Debug
  //       isUsingAlgoliaForPhoneOrders = false;
  //       adminPhoneOrdersList.clear();
  //       filterAdminPhoneOrdersList.clear();
  //       phoneOrderCurrentPageIndex = 0;
  //       phoneOrderTotalPages = 0;
  //       phoneOrderDocCount = 0;
  //       notifyListeners();
  //       return;
  //     }
  //
  //     isUsingAlgoliaForPhoneOrders = true;
  //     phoneOrderCurrentPageIndex = 0;
  //
  //     print("About to search Algolia..."); // Debug
  //
  //     final results = await searchAllPhoneOrdersAlgolia(
  //       page: 0,
  //       queryText: queryText,
  //       regionQuery: regionQuery,
  //       statusQuery: statusQuery,
  //       fromDate: fromDate,
  //       toDate: toDate,
  //     );
  //
  //     print("Results fetched: ${results.length}"); // Debug
  //     print("First result: ${results.isNotEmpty ? results.first.customerName : 'none'}"); // Debug
  //
  //     assignSerialNumbersToPhoneOrders(results, start: 1);
  //     _processFetchedDataForPhoneOrders(results);
  //
  //     print("filterAdminPhoneOrdersList length: ${filterAdminPhoneOrdersList.length}"); // Debug
  //
  //   } catch (e, st) {
  //     print("Error in fetchInitialPhoneOrdersAlgolia: $e\n$st");
  //   } finally {
  //     isLoadingPhoneOrders = false;
  //     notifyListeners();
  //   }
  // }
  // Future<void> fetchPhoneOrdersAtPageAlgolia(
  //     int pageIndex, {
  //       String? queryText,
  //       String? regionQuery,
  //       String? statusQuery,
  //       DateTime? fromDate,
  //       DateTime? toDate,
  //     }) async {
  //   if (!isUsingAlgoliaForPhoneOrders) return;
  //   if (pageIndex < 0 || pageIndex >= phoneOrderTotalPages) return;
  //
  //   isLoadingPhoneOrders = true;
  //   notifyListeners();
  //
  //   try {
  //     final results = await searchAllPhoneOrdersAlgolia(
  //       page: pageIndex,
  //       queryText: queryText,
  //       regionQuery: regionQuery,
  //       statusQuery: statusQuery,
  //       fromDate: fromDate,
  //       toDate: toDate,
  //     );
  //
  //     assignSerialNumbersToPhoneOrders(
  //       results,
  //       start: pageIndex * phoneOrderPageSize + 1,
  //     );
  //
  //     phoneOrderCurrentPageIndex = pageIndex;
  //     _processFetchedDataForPhoneOrders(results);
  //   } catch (e) {
  //     print("Error fetching enquiries page $pageIndex: $e");
  //   } finally {
  //     isLoadingPhoneOrders = false;
  //     notifyListeners();
  //   }
  // }
  //
  // Future<List<PhoneOrderModelAdmin>> searchAllPhoneOrdersAlgolia({
  //   String? queryText,
  //   String? routeQuery,
  //   String? regionQuery,
  //   String? addedByType,
  //   String? salesExecutive,
  //   String? statusQuery,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   int page = 0,
  // }) async {
  //   try {
  //     // Build filters dynamically
  //     final filterableFields = {
  //       'PHONE_ORDER_STATUS': (statusQuery?.trim().isEmpty ?? true) ? null : statusQuery,
  //       if (regionQuery != null && regionQuery != 'All' && regionQuery.isNotEmpty)
  //         'REGION': regionQuery,
  //       if (routeQuery != null && routeQuery.isNotEmpty) 'ROUTE_NUMBER': routeQuery,
  //     };
  //
  //     final filtersList = <String>[];
  //     filterableFields.forEach((key, value) {
  //       if (value != null && value.toString().trim().isNotEmpty) {
  //         filtersList.add('$key:${value.toString().trim()}'); // remove quotes
  //       }
  //     });
  //
  //
  //     if (fromDate != null && toDate != null) {
  //       filtersList.add(
  //         'ADDED_DATE >= ${fromDate.millisecondsSinceEpoch} AND ADDED_DATE <= ${toDate.millisecondsSinceEpoch}',
  //       );
  //     }
  //
  //     final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
  //
  //     if ((queryText?.trim().isEmpty ?? true) && filters == null) {
  //       print("No query or filters provided — skipping Algolia search.");
  //       return [];
  //     }
  //
  //     print("Algolia query: '${queryText?.trim()}'");
  //     print("Algolia filters: $filters");
  //
  //     final searchParams = SearchForHits(
  //       indexName: 'phone_order_filters',
  //       query: queryText?.trim().isNotEmpty == true ? queryText!.trim() : "*",
  //       hitsPerPage: phoneOrderPageSize,
  //       page: page,
  //       filters: filters, // PHONE_ORDER_STATUS:COMPLETED
  //       attributesToRetrieve: [
  //         "PHONE_ORDER_ID",
  //         "CUSTOMER_ID",
  //         "CUSTOMER_NAME",
  //         "CUSTOMER_CATEGORY",
  //         "CUSTOMER_PHONE",
  //         "PHONE_ORDER_STATUS",
  //         "REGION",
  //         "REGION_ID",
  //         "BUILDING_NAME",
  //         "BUILDING_NUMBER",
  //         "ROOM_NUMBER",
  //         "ROUTE_NUMBER",
  //         "FLOOR",
  //         "DELIVERY_TIME",
  //         "CUSTOMER_STATUS",
  //         "DND_STATUS",
  //         "ORDER_BY_DATE",
  //         "FIVE_GALLON_BOTTLE",
  //         "CUSTOMER_PRICE",
  //         "REASON",
  //         "CANCELLATION_TYPE",
  //         "ADDED_DATE",
  //         "LOCATION",
  //         "STREET_NAME",
  //         "MAIN_ROAD",
  //         "ADDED_BY_NAME",
  //         "ORDER_BY_NAME",
  //         "ORDER_BY_DESIGNATION",
  //         "DSR_BOTTLE",
  //       ],
  //     );
  //
  //
  //     final response = await _serviceAlgolia.search(
  //       searchMethodParams: SearchMethodParams(requests: [searchParams]),
  //     );
  //
  //     print("Algolia raw results: ${response.results}");
  //
  //     final result = response.results.first;
  //     final hits = result['hits'] as List;
  //
  //     phoneOrderDocCount = result['nbHits'] ?? hits.length;
  //     phoneOrderTotalPages = result['nbPages'] ?? 1;
  //     phoneOrderCurrentPageIndex = result['page'] ?? 0;
  //
  //     return hits
  //         .map((hit) => PhoneOrderModelAdmin.fromMap(
  //         Map<String, dynamic>.from(hit as Map)))
  //         .toList();
  //   } catch (e, st) {
  //     print("Algolia search error in phoneOrder: $e\n$st");
  //     return [];
  //   }
  // }

  int selectedPhoneOrderStatusIndex = 0;
  int selectedCityIndex = 0;

  String selectedStatusNew = "PENDING";
  String selectedCitys = "All";

  // Future<void> setSelectedPhoneOrderStatusIndex(
  //     int index, String status) async {
  //   selectedPhoneOrderStatusIndex = index;
  //   _selectedStatus = status.toUpperCase().trim(); // Use this consistently

  //   // Call main unified filter
  //   // filterPhoneOrdersByCityAndStatus();
  //   notifyListeners();
  // }

  Future<void> setSelectedPhoneOrderStatusIndex(
      int index, String status) async {
    selectedPhoneOrderStatusIndex = index;

    if (index == 0) {
      _selectedStatus = '';
    } else {
      _selectedStatus = status.toUpperCase().trim();
    }

    notifyListeners();
  }

  void setSelectedCityIndex(int index, String city) {
    print(city + "fddfdffd");
    selectedCityIndex = index;
    fromPhoneOrderDate = null;
    toPhoneOrderDate = null;
    selectedCitys = city.trim();
    _selectedRouteNoPhoneOrder = '';
    // filterPhoneOrders();
    notifyListeners(); // combined filter
  }

  // void filterPhoneOrdersByCityAndStatusOLD() {
  //   filterAdminPhoneOrdersList = adminPhoneOrdersList.where((order) {
  //     // final cityMatch = selectedCity == "All" ||
  //     //     (order.region?.trim().toLowerCase() ?? '') == selectedCity.toLowerCase();
  //     final statusMatch = selectedStatus == "All" ||
  //         (order.phoneOrderStatus?.trim().toUpperCase() ?? '') ==
  //             selectedStatus.toUpperCase();
  //
  //     final regionMatch = selectedCitys == "All" ||
  //         (order.region?.trim().toLowerCase() ?? '') ==
  //             selectedCitys.toLowerCase();
  //     bool dateMatch = true;
  //     if (fromPhoneOrderDate != null || toPhoneOrderDate != null) {
  //       final orderDate = DateTime(
  //           order.dateTime.year, order.dateTime.month, order.dateTime.day);
  //       final fromDate = fromPhoneOrderDate ?? DateTime(2000);
  //       final toDate = toPhoneOrderDate ?? DateTime(2101);
  //       dateMatch =
  //           orderDate.isAfter(fromDate.subtract(const Duration(days: 1))) &&
  //               orderDate.isBefore(toDate.add(const Duration(days: 1)));
  //     }
  //     bool routeMatch = _selectedRouteNoPhoneOrder == null ||
  //         order.route == _selectedRouteNoPhoneOrder;
  //     print('Order: ${order.toString()}');
  //     print('Matches: '
  //         'Status=$statusMatch (selected: $selectedStatus, order: ${order.phoneOrderStatus}), '
  //         'Region=$regionMatch (selected: $selectedCitys, order: ${order.region}), '
  //         'Region=$routeMatch (selected: $selectedCitys, route: ${order.route}), '
  //         'Date=$dateMatch (order: ${order.dateTime})');
  //
  //     return statusMatch && regionMatch && dateMatch && routeMatch;
  //   }).toList();
  //
  //   print('Filtered orders count: ${filterAdminPhoneOrdersList.length}');
  //   print(
  //       'Filtered orders: ${filterAdminPhoneOrdersList.map((o) => o.toString()).toList()}');
  //   notifyListeners();
  // }

  // void filterPhoneOrdersByCityAndStatus() {
  //   filterAdminPhoneOrdersList = adminPhoneOrdersList.where((order) {
  //     print(selectedCitys+"Dfffffffffff");
  //     final region = (order.region ?? "").trim().toLowerCase();
  //     final status = (order.phoneOrderStatus ?? "").trim().toUpperCase();
  //
  //     final matchesCity = selectedCitys == "All" ||
  //         region == selectedCitys.toLowerCase();
  //
  //     final matchesStatus =
  //         status == selectedStatusNew;
  //
  //     return matchesCity && matchesStatus;
  //   }).toList();
  //
  //   notifyListeners();
  // }

  // void filterPhoneOrders() {
  //   filterAdminPhoneOrdersList = adminPhoneOrdersList.where((order) {
  //     print(order.region + "djgdlkfj");
  //     final cityMatch = selectedCitys == "All" ||
  //         order.region.toLowerCase() == selectedCitys.toLowerCase();
  //     final statusMatch =
  //         order.phoneOrderStatus.toLowerCase() == selectedStatus.toLowerCase();
  //     return cityMatch && statusMatch;
  //   }).toList();
  //
  //   notifyListeners();
  // }

  // void filterPhoneOrdersByStatus(String status) {
  //   print(status + "fsahdgh");
  //
  //   filterAdminPhoneOrdersList = adminPhoneOrdersList
  //       .where((order) =>
  //           order.phoneOrderStatus.toString().toUpperCase() ==
  //           status.toUpperCase())
  //       .toList();
  //   print(filterAdminPhoneOrdersList.length.toString() + "tefdfdgdg");
  //   notifyListeners();
  // }

  // void setSelectedStatus(String status) {
  //   _selectedStatus = status;
  //   notifyListeners();
  // }

  Map<String, int> getStatusCounts() {
    Map<String, int> counts = {
      'PENDING': 0,
      'COMPLETED': 0,
      'CANCELLED': 0,
      'RESCHEDULED': 0,
    };

    for (var order in adminPhoneOrdersList) {
      String status = order.phoneOrderStatus.toUpperCase();
      if (status == 'RESHEDULED') {
        status = 'RESCHEDULED';
      }
      if (counts.containsKey(status)) {
        counts[status] = counts[status]! + 1;
      }
    }

    return counts;
  }

  // void applyFilters() {
  //   List<PhoneOrderModelAdmin> filteredList = adminPhoneOrdersList;
  //
  //   // Filter by city
  //   if (selectedCity != "All") {
  //     filteredList = filteredList
  //         .where((order) =>
  //             order.region.toLowerCase() == selectedCity.toLowerCase())
  //         .toList();
  //   }
  //
  //   // Filter by status
  //   if (selectedStatus != "All") {
  //     filteredList = filteredList
  //         .where((order) =>
  //             order.phoneOrderStatus.toLowerCase() ==
  //             selectedStatus.toLowerCase())
  //         .toList();
  //   }
  //
  //   filterAdminPhoneOrdersList = filteredList;
  //   print("Filtered list count: ${filterAdminPhoneOrdersList.length}");
  // }

  void setSelectedCity(String city) {
    _selectedCity = city; // Assuming you have this property
    // applyFilters();
    notifyListeners();
  }

  void updateFilters() {
    // applyFilters();
    notifyListeners();
  }

  Future<void> uploadBase64Images() async {
    final firestore = FirebaseFirestore.instance;
    final value = await firestore.collection('STAFF_DETAILS').get();

    if (value.docs.isNotEmpty) {
      for (var ee in value.docs) {
        Map<dynamic, dynamic> map = ee.data() as Map;
        // if (ee.id == '1742612216242') {
        String? base64 =
            await convertImageToBase64New(map['STAFF_IMAGE'].toString());
        HashMap<String, Object> mapppppp = HashMap();
        log((base64 ?? 'null') + ' FRELKMFERLF');
        mapppppp['STAFF_IMAGE_BASE64'] = base64.toString();
        await db
            .collection('STAFF_DETAILS')
            .doc(ee.id)
            .set(mapppppp, SetOptions(merge: true));
        // }
      }
    }
  }

  Future<String?> convertImageToBase64New(String imageUrl) async {
    try {
      if (imageUrl.isNotEmpty) {
        // http.Response response = await http.get(Uri.parse(imageUrl));

        // if (response.statusCode == 200) {
        //   Uint8List imageBytes = response.bodyBytes;
        //
        //   // Decode image
        //   img.Image? image = img.decodeImage(imageBytes);
        //   if (image != null) {
        //     // Resize & compress
        //     img.Image resizedImage = img.copyResize(image, width: 300);
        //     Uint8List compressedBytes =
        //     Uint8List.fromList(img.encodeJpg(resizedImage, quality: 70));
        //
        //     // Convert to Base64
        //     return base64Encode(compressedBytes);
        //   }
        // }
      }
    } catch (e) {
      print("Error converting image: $e");
    }
    return null;
  }

  ///edit enquiry ///
  TextEditingController enqcustomerNameController = TextEditingController();
  TextEditingController phoneNumber1Controller = TextEditingController();
  TextEditingController phoneNumber2Controller = TextEditingController();
  TextEditingController phoneNumber3Controller = TextEditingController();
  TextEditingController phoneNumber4Controller = TextEditingController();
  TextEditingController whatsappNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController streetNameController = TextEditingController();
  TextEditingController buildingNumbersController = TextEditingController();
  TextEditingController floorController = TextEditingController();
  TextEditingController roomNumberController = TextEditingController();
  TextEditingController routeNumberController = TextEditingController();
  TextEditingController requiredBottlesController = TextEditingController();
  TextEditingController customerPriceController = TextEditingController();
  TextEditingController customerTypeController = TextEditingController();
  TextEditingController regionController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController buildingNamesController = TextEditingController();
  TextEditingController landmarkController = TextEditingController();
  TextEditingController mainRoadController = TextEditingController();
  TextEditingController serviceDayController = TextEditingController();
  TextEditingController remarkController = TextEditingController();

  ///                    ///

  List<AdminViewRoutesModel> filteradminViewRoutesList = [];
  List<AdminViewRoutesModel> adminViewRoutesList = [];
  DocumentSnapshot? _lastRouteDoc;
  bool _hasMoreRoutes = true;
  bool isLoadingRoutes = false;
  TextEditingController searchControllerRoutes = TextEditingController();

  void searchRoutess(String query) {
    print('Searching for: $query');
    if (query.isEmpty) {
      // If search query is empty, restore the original list
      filteradminViewRoutesList =
          List<AdminViewRoutesModel>.from(adminViewRoutesList);
      print(
          'Restored original list with ${filteradminViewRoutesList.length} items');
    } else {
      // Filter the list based on the query
      filteradminViewRoutesList = adminViewRoutesList.where((route) {
        final customerName = route.routeName?.toLowerCase() ?? '';
        // Join customerPhone list into a single string for searching
        final customerPhone = route.routeNo?.toLowerCase() ?? '';
        final buildingName = route.routID?.toLowerCase() ?? '';
        final queryLower = query.toLowerCase();

        return customerName.contains(queryLower) ||
            customerPhone.contains(queryLower) ||
            buildingName.contains(queryLower);
      }).toList();
      print(
          'Filtered list to ${filteradminViewRoutesList.length} items for query: $query');
    }
    notifyListeners(); // Update the UI
  }

  Future<void> fetchAdminRoutesold({
    bool isInitial = false,
    String? regionId,
  }) async {
    if (isLoadingRoutes || (!_hasMoreRoutes && !isInitial)) return;

    isLoadingRoutes = true;
    notifyListeners();

    try {
      // 🔥 Use smaller limit for first fetch, then larger
      int fetchLimit = isInitial ? 5 : 10;

      Query query =
          db.collection('ROUTES').orderBy('ADDED_DATE', descending: true);

      if (regionId != null && regionId.isNotEmpty) {
        query = query.where('REGION_ID', isEqualTo: regionId);
      }

      if (!isInitial && _lastRouteDoc != null) {
        query = query.startAfterDocument(_lastRouteDoc!);
      }

      final routeSnapshot = await query.get();

      if (isInitial) {
        adminViewRoutesList.clear();
        _hasMoreRoutes = true;
        _lastRouteDoc = null;
      }

      if (routeSnapshot.docs.isNotEmpty) {
        _lastRouteDoc = routeSnapshot.docs.last;

        await Future.wait(routeSnapshot.docs.map((routeDoc) async {
          Map<String, dynamic> routeData =
              routeDoc.data() as Map<String, dynamic>;
          String regionIdFromDoc = routeData['REGION_ID'];
          String routeno = routeData['ROUTE_NO'];

          DateTime addedDate = routeData['ADDED_DATE'] != null
              ? (routeData['ADDED_DATE'] as Timestamp).toDate()
              : DateTime.now();

          final results = await Future.wait([
            getStaffNamesByRole(regionIdFromDoc, 'Driver', routeno),
            getStaffNamesByRole(regionIdFromDoc, 'Salesman', routeno),
            getStaffNamesByRole(regionIdFromDoc, 'Sales Executive', routeno),
            getbuildingsnames(routeno, regionIdFromDoc),
            getbuildingList(regionIdFromDoc, routeno),
            getCustomersList(regionIdFromDoc, routeno),
          ]);

          adminViewRoutesList.add(AdminViewRoutesModel(
            regionIdFromDoc,
            routeData['ROUTE_NAME'] ?? "",
            routeData['ROUTE_ID'] ?? "",
            routeData['REGION_ID'] ?? "",
            routeData['REGION_NAME'] ?? "",
            routeData['ROUTE_NO'] ?? "",
            addedDate,
            results[0],
            results[1],
            results[2],
            results[3],
            results[4],
            results[5],
          ));

          filteradminViewRoutesList = adminViewRoutesList;
        }));

        if (routeSnapshot.docs.length < fetchLimit) {
          _hasMoreRoutes = false;
        }
      } else {
        _hasMoreRoutes = false;
      }

      notifyListeners();
    } catch (e) {
      print('❌ Error fetching routes: $e');
    } finally {
      isLoadingRoutes = false;
    }
  }

  void searchRoutes(String query) {
    print('🔍 Searching for: "$query"');

    final trimmedQuery = query.trim().toLowerCase();

    // If query is empty — restore the full list instead of clearing it
    if (trimmedQuery.isEmpty) {
      filteradminViewRoutesList = List.from(adminViewRoutesList);
      print(
          'Query cleared → showing all routes (${filteradminViewRoutesList.length})');
      notifyListeners();
      return;
    }

    // Filter efficiently
    filteradminViewRoutesList = adminViewRoutesList.where((route) {
      final routeNo = route.routeNo?.toLowerCase().trim() ?? '';
      final routeName = route.routeName?.toLowerCase().trim() ?? '';
      final drivers = (route.driversList ?? []).join(' ').toLowerCase();
      final salesExecutives =
          (route.salesExecutiveList ?? []).join(' ').toLowerCase();
      final salesMen = (route.salesmanList ?? []).join(' ').toLowerCase();
      final buildings = (route.buildingslist ?? []).join(' ').toLowerCase();
      final region = route.regionName?.toLowerCase() ?? '';

      return routeNo.contains(trimmedQuery) ||
          routeName.contains(trimmedQuery) ||
          drivers.contains(trimmedQuery) ||
          salesExecutives.contains(trimmedQuery) ||
          salesMen.contains(trimmedQuery) ||
          buildings.contains(trimmedQuery) ||
          region.contains(trimmedQuery);
    }).toList();

    print('Found ${filteradminViewRoutesList.length} matching routes');
    notifyListeners();
  }

  List<List<DocumentSnapshot>> routePages = [];
  int routeCurrentPageIndex = 0;
  DocumentSnapshot? routeLastDocument;
  int _totalRouteDocCount = 0;
  int get totalRouteDocCount => _totalRouteDocCount;
  int routeDocCount = 0;
  bool hasMoreRoutes = true;
  final int routePageSize = 100;

  void setCurrentPageIndex(int index) {
    routeCurrentPageIndex = index;
    notifyListeners();
  }

  // Future<void> fetchAdminRoutes() async {
  //   isLoadingRoutes = true;
  //   notifyListeners();

  //   try {
  //     // Reset pagination
  //     routePages.clear();
  //     routeCurrentPageIndex = 0;
  //     routeLastDocument = null;

  //     Query baseQuery =
  //         db.collection("ROUTES").orderBy("ADDED_DATE", descending: true);

  //     baseQuery = _applyRouteFilters(baseQuery);

  //     Query countSnap = db.collection("ROUTES");
  //     countSnap = _applyRouteFilters(countSnap);
  //     final snapshotCount =
  //         await countSnap.count().get(source: AggregateSource.server);
  //     _totalRouteDocCount = snapshotCount.count!;
  //     routeDocCount = _totalRouteDocCount;

  //     if (kDebugMode) print("✅ Total route count: $_totalRouteDocCount");

  //     // Fetch first page
  //     final snapshot = await baseQuery.limit(routePageSize).get();

  //     if (snapshot.docs.isNotEmpty) {
  //       routePages = [snapshot.docs];
  //       routeCurrentPageIndex = 0;
  //       routeLastDocument = snapshot.docs.last;
  //       await _processRouteDocs(snapshot.docs);
  //     } else {
  //       adminViewRoutesList.clear();
  //       filteradminViewRoutesList.clear();
  //     }
  //   } catch (e, st) {
  //     debugPrint("❌ Error fetching routes: $e\n$st");
  //   } finally {
  //     isLoadingRoutes = false;
  //     notifyListeners();
  //   }
  // }

// ─── STATE VARIABLES (add these to your provider if not already present) ───
  bool isFetchingMore = false;

// ─────────────────────────────────────────────────────────────────────────────
  /// Initial fetch — clears everything and loads first batch
// ─────────────────────────────────────────────────────────────────────────────
  static const int _routeBatchSize = 3;

  Future<void> fetchAdminRoutes() async {
    isLoadingRoutes = true;
    hasMoreRoutes = true;
    isFetchingMore = false;
    notifyListeners();

    try {
      // ✅ Clear everything on fresh fetch
      routePages.clear();
      routeCurrentPageIndex = 0;
      routeLastDocument = null;
      adminViewRoutesList.clear();
      filteradminViewRoutesList.clear();

      final t0 = DateTime.now();
      print("⏱️ [1] fetchAdminRoutes started");

      // ✅ Correct order: filters → orderBy
      Query baseQuery = db.collection("ROUTES");
      baseQuery = _applyRouteFilters(baseQuery);
      baseQuery = baseQuery.orderBy("ADDED_DATE", descending: true);

      Query countQuery = db.collection("ROUTES");
      countQuery = _applyRouteFilters(countQuery);

      // ✅ Run count + first page fetch IN PARALLEL — saves one round-trip
      print("⏱️ [2] Starting count + first page in parallel...");
      final t1 = DateTime.now();
      final results = await Future.wait([
        countQuery.count().get(source: AggregateSource.server),
        baseQuery.limit(_routeBatchSize).get(),
      ]);
      print(
          "✅ [2] Parallel fetch done: ${DateTime.now().difference(t1).inMilliseconds}ms");

      final snapshotCount = results[0] as AggregateQuerySnapshot;
      final firstSnapshot = results[1] as QuerySnapshot;

      _totalRouteDocCount = snapshotCount.count ?? 0;
      routeDocCount = _totalRouteDocCount;
      print(
          "✅ Count: $_totalRouteDocCount | Docs: ${firstSnapshot.docs.length}");

      if (firstSnapshot.docs.isEmpty) {
        hasMoreRoutes = false;
        isLoadingRoutes = false;
        notifyListeners();
        return;
      }

      if (firstSnapshot.docs.length < _routeBatchSize) {
        hasMoreRoutes = false;
      }

      routePages = [firstSnapshot.docs];
      routeCurrentPageIndex = 0;
      routeLastDocument = firstSnapshot.docs.last;

      print("⏱️ [3] Processing ${firstSnapshot.docs.length} docs...");
      final t3 = DateTime.now();
      await _processRouteDocs(firstSnapshot.docs);
      print(
          "✅ [3] Processing done: ${DateTime.now().difference(t3).inMilliseconds}ms");

      print(
          "✅ [4] UI updated | total: ${DateTime.now().difference(t0).inMilliseconds}ms");
    } catch (e, st) {
      debugPrint("❌ fetchAdminRoutes error: $e\n$st");
      hasMoreRoutes = false;
    } finally {
      isLoadingRoutes = false;
      notifyListeners();
    }
  }

// ─────────────────────────────────────────────────────────────────────────────
  /// Infinite scroll — fetch next batch and APPEND to existing list
// ─────────────────────────────────────────────────────────────────────────────
  Future<void> fetchNextRoutes() async {
    // ✅ Guard: prevent double fetch
    if (routeLastDocument == null || !hasMoreRoutes || isFetchingMore) return;

    isFetchingMore = true;
    notifyListeners();

    try {
      // ✅ Correct order: filters → orderBy → startAfter → limit
      Query query = db.collection("ROUTES");
      query = _applyRouteFilters(query);
      query = query
          .orderBy("ADDED_DATE", descending: true)
          .startAfterDocument(routeLastDocument!)
          .limit(_routeBatchSize);

      print(
          "⏱️ fetchNextRoutes: fetching next $_routeBatchSize after doc: ${routeLastDocument!.id}");
      final snapshot = await query.get();
      print("✅ fetchNextRoutes: got ${snapshot.docs.length} docs");

      if (snapshot.docs.isNotEmpty) {
        routePages.add(snapshot.docs);
        routeLastDocument = snapshot.docs.last;

        if (snapshot.docs.length < _routeBatchSize) {
          hasMoreRoutes = false;
          print("✅ fetchNextRoutes: reached end of data");
        }

        // ✅ APPEND — _processRouteDocs will addAll, not replace
        await _processRouteDocs(snapshot.docs);
      } else {
        hasMoreRoutes = false;
        print("✅ fetchNextRoutes: no more docs");
      }
    } catch (e, st) {
      debugPrint("❌ fetchNextRoutes error: $e\n$st");
      hasMoreRoutes = false;
    } finally {
      isFetchingMore = false;
      notifyListeners();
    }
  }

// ─────────────────────────────────────────────────────────────────────────────
  /// Jump to specific page (for manual pagination if needed)
// ─────────────────────────────────────────────────────────────────────────────
  Future<void> fetchRoutesAtPage(int pageIndex) async {
    final totalPages = (routeDocCount / routePageSize).ceil();
    if (pageIndex < 0 || pageIndex >= totalPages) {
      debugPrint(
          "⚠️ Invalid page index: $pageIndex (total pages: $totalPages)");
      return;
    }

    isLoadingRoutes = true;
    notifyListeners();

    try {
      // Page already cached — use it directly, no refetch
      if (pageIndex < routePages.length) {
        routeCurrentPageIndex = pageIndex;
        isLoadingRoutes = false;
        notifyListeners();
        return;
      }

      // Fetch all pages up to target
      for (int i = routePages.length; i <= pageIndex; i++) {
        await fetchNextRoutes();
      }

      routeCurrentPageIndex = pageIndex;
    } catch (e, st) {
      debugPrint("❌ fetchRoutesAtPage error: $e\n$st");
    } finally {
      isLoadingRoutes = false;
      notifyListeners();
    }
  }

// ─────────────────────────────────────────────────────────────────────────────
  /// Process docs — ALWAYS APPENDS, never clears
// ─────────────────────────────────────────────────────────────────────────────
// Future<void> _processRouteDocs(List<QueryDocumentSnapshot> docs) async {
//   final newRoutes = docs
//       .map((doc) =>
//           RouteModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
//       .toList();

//   // ✅ Append to existing list — scroll up will still show old items
//   adminViewRoutesList.addAll(newRoutes);
//   filteradminViewRoutesList.addAll(newRoutes);

//   notifyListeners();
// }

// ─────────────────────────────────────────────────────────────────────────────
  /// Filters — applied BEFORE orderBy (Firestore requirement)
// ─────────────────────────────────────────────────────────────────────────────
  Query _applyRouteFilters(Query query) {
    if (selectedRegions != null &&
        selectedRegions != 'All' &&
        selectedRegions!.isNotEmpty) {
      query = query.where("REGION_NAME", isEqualTo: selectedRegions);
    }
    if (selectedRouteNoForReport != null &&
        selectedRouteNoForReport != 'All' &&
        selectedRouteNoForReport != 'Route' &&
        selectedRouteNoForReport!.isNotEmpty) {
      query = query.where("ROUTE_NO", isEqualTo: selectedRouteNoForReport);
    }

    // // Search filter (optional)
    // final searchText = searchStaffController.text.toLowerCase().trim();
    // if (searchText.isNotEmpty) {
    //   print(
    //     'Applying search filter: SEARCHABLE_FIELD arrayContains "$searchText"',
    //   );
    //   query = query.where("SEARCHABLE_FIELD", arrayContains: searchText);
    // } else {
    //   print('No search filter applied');
    // }

    return query;
  }

  /// Process route documents
  // Future<void> _processRouteDocs(List<DocumentSnapshot> docs) async {
  //   if (kDebugMode) {
  //     print("📦 Processing ${docs.length} route documents...");
  //   }

  //   adminViewRoutesList.clear();

  //   if (docs.isEmpty) {
  //     filteradminViewRoutesList.clear();
  //     notifyListeners();
  //     return;
  //   }

  //   try {
  //     final routeFutures = docs.map((doc) async {
  //       final routeData = doc.data() as Map<String, dynamic>;
  //       final regionIdFromDoc = routeData['REGION_ID'];
  //       final routeno = routeData['ROUTE_NO'];

  //       final addedDate = routeData['ADDED_DATE'] != null
  //           ? (routeData['ADDED_DATE'] as Timestamp).toDate()
  //           : DateTime.now();

  //       final results = await Future.wait([
  //         getStaffNamesByRole(regionIdFromDoc, 'Driver', routeno),
  //         getStaffNamesByRole(regionIdFromDoc, 'Salesman', routeno),
  //         getStaffNamesByRole(regionIdFromDoc, 'Sales Executive', routeno),
  //         getbuildingsnames(routeno, regionIdFromDoc),
  //         getbuildingList(regionIdFromDoc, routeno),
  //         getCustomersList(regionIdFromDoc, routeno),
  //       ]);

  //       return AdminViewRoutesModel(
  //         regionIdFromDoc,
  //         routeData['ROUTE_NAME'] ?? "",
  //         routeData['ROUTE_ID'] ?? "",
  //         routeData['REGION_ID'] ?? "",
  //         routeData['REGION_NAME'] ?? "",
  //         routeData['ROUTE_NO'] ?? "",
  //         addedDate,
  //         results[0],
  //         results[1],
  //         results[2],
  //         results[3],
  //         results[4],
  //         results[5],
  //       );
  //     }).toList();

  //     final fetchedRoutes = await Future.wait(routeFutures);

  //     adminViewRoutesList.addAll(fetchedRoutes);
  //     filteradminViewRoutesList = List.from(adminViewRoutesList);

  //     if (kDebugMode) {
  //       print("✅ adminViewRoutesList: ${adminViewRoutesList.length}");
  //     }

  //     notifyListeners();
  //   } catch (e, st) {
  //     debugPrint("❌ Error processing route docs: $e\n$st");
  //   }
  // }

  // Future<void> _processRouteDocs(List<DocumentSnapshot> docs) async {
  //   if (kDebugMode) {
  //     print("📦 Processing ${docs.length} route documents...");
  //   }

  //   if (docs.isEmpty) {
  //     notifyListeners();
  //     return;
  //   }

  //   try {
  //     // ✅ Process ALL docs in parallel — each doc's 6 sub-queries run concurrently
  //     final routeFutures = docs.map((doc) async {
  //       final routeData = doc.data() as Map<String, dynamic>;
  //       final regionIdFromDoc = routeData['REGION_ID'] ?? '';
  //       final routeno = routeData['ROUTE_NO'] ?? '';

  //       final addedDate = routeData['ADDED_DATE'] != null
  //           ? (routeData['ADDED_DATE'] as Timestamp).toDate()
  //           : DateTime.now();

  //       // ✅ Staff queries + building names + COUNT queries (not full doc fetches)
  //       final results = await Future.wait([
  //         getStaffNamesByRole(regionIdFromDoc, 'Driver', routeno), // [0]
  //         getStaffNamesByRole(regionIdFromDoc, 'Salesman', routeno), // [1]
  //         getStaffNamesByRole(
  //             regionIdFromDoc, 'Sales Executive', routeno), // [2]
  //         getbuildingsnames(routeno, regionIdFromDoc), // [3]
  //         // ✅ COUNT queries — much faster than fetching full documents
  //         db
  //             .collection('BUILDINGS')
  //             .where('REGION_ID', isEqualTo: regionIdFromDoc)
  //             .where('ROUTE_NUMBER', isEqualTo: routeno)
  //             .count()
  //             .get(source: AggregateSource.server), // [4]
  //         db
  //             .collection('CUSTOMERS')
  //             .where('REGION_ID', isEqualTo: regionIdFromDoc)
  //             .where('ROUTE_NUMBER', isEqualTo: routeno)
  //             .count()
  //             .get(source: AggregateSource.server), // [5]
  //       ]);

  //       final buildingCount = (results[4] as AggregateQuerySnapshot).count ?? 0;
  //       final customerCount = (results[5] as AggregateQuerySnapshot).count ?? 0;

  //       return AdminViewRoutesModel(
  //         regionIdFromDoc,
  //         routeData['ROUTE_NAME'] ?? "",
  //         routeData['ROUTE_ID'] ?? "",
  //         routeData['REGION_ID'] ?? "",
  //         routeData['REGION_NAME'] ?? "",
  //         routeData['ROUTE_NO'] ?? "",
  //         addedDate,
  //         results[0] as List<dynamic>,
  //         results[1] as List<dynamic>,
  //         results[2] as List<dynamic>,
  //         results[3] as List<dynamic>,
  //         List.filled(buildingCount, null),
  //         List.filled(customerCount, null),
  //       );
  //     }).toList();

  //     // ✅ All docs processed in parallel (not sequentially)
  //     final fetchedRoutes = await Future.wait(routeFutures);

  //     // ✅ APPEND to existing list — old items remain
  //     adminViewRoutesList.addAll(fetchedRoutes);

  //     // ✅ APPEND to filter list too — not replace
  //     filteradminViewRoutesList.addAll(fetchedRoutes);

  //     if (kDebugMode) {
  //       print("✅ Added ${fetchedRoutes.length} routes | "
  //           "Total now: ${adminViewRoutesList.length}");
  //     }

  //     notifyListeners();
  //   } catch (e, st) {
  //     debugPrint("❌ Error processing route docs: $e\n$st");
  //   }
  // }

  Future<void> _processRouteDocs(List<DocumentSnapshot> docs) async {
    if (docs.isEmpty) {
      notifyListeners();
      return;
    }

    try {
      final routeFutures = docs.map((doc) async {
        final routeData = doc.data() as Map<String, dynamic>;
        final regionIdFromDoc = routeData['REGION_ID'] ?? '';
        final routeno = routeData['ROUTE_NO'] ?? '';

        final addedDate = routeData['ADDED_DATE'] != null
            ? (routeData['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        final results = await Future.wait([
          getStaffNamesByRole(regionIdFromDoc, 'Driver', routeno),
          getStaffNamesByRole(regionIdFromDoc, 'Salesman', routeno),
          getStaffNamesByRole(regionIdFromDoc, 'Sales Executive', routeno),
          getbuildingsnames(routeno, regionIdFromDoc),
        ]);

        return AdminViewRoutesModel(
          regionIdFromDoc,
          routeData['ROUTE_NAME'] ?? "",
          routeData['ROUTE_ID'] ?? "",
          routeData['REGION_ID'] ?? "",
          routeData['REGION_NAME'] ?? "",
          routeData['ROUTE_NO'] ?? "",
          addedDate,
          results[0] as List<dynamic>,
          results[1] as List<dynamic>,
          results[2] as List<dynamic>,
          results[3] as List<dynamic>,
          [], // buildings — removed
          [], // customers — removed
        );
      }).toList();

      final fetchedRoutes = await Future.wait(routeFutures);

      adminViewRoutesList.addAll(fetchedRoutes);
      filteradminViewRoutesList.addAll(fetchedRoutes);

      if (kDebugMode) {
        print(
            "✅ Added ${fetchedRoutes.length} routes | Total: ${adminViewRoutesList.length}");
      }

      notifyListeners();
    } catch (e, st) {
      debugPrint("❌ Error processing route docs: $e\n$st");
    }
  }

  void clearRoutePagination() {
    _selectedRouteNoForReport = "";

    routePages.clear();
    routeCurrentPageIndex = 0;
    routeLastDocument = null;
    adminViewRoutesList.clear();
    filteradminViewRoutesList.clear();
    _totalRouteDocCount = 0;
    routeDocCount = 0;
    notifyListeners();
  }

  // List<AdminViewRoutesModel> get paginatedRoutesList => filteradminViewRoutesList;

  // Future<void> fetchAdminRoutes({
  //   bool isInitial = false,
  //   String? regionId, // 🔥 New parameter to filter by REGION_ID
  // }) async {
  //   // if (isLoadingRoutes || (!_hasMoreRoutes && !isInitial)) return;
  //
  //   isLoadingRoutes = true;
  //   notifyListeners();
  //
  //   try {
  //     Query query = db
  //         .collection('ROUTES')
  //         .orderBy('ADDED_DATE', descending: true)
  //         .limit(5);
  //
  //     // 👇 Apply REGION_ID filter if passed
  //     if (regionId != null && regionId.isNotEmpty) {
  //       print(regionId+' FERKJERKF ');
  //       query = query.where('REGION_ID', isEqualTo: regionId);
  //     }
  //
  //     // 👇 Handle pagination
  //     if (!isInitial && _lastRouteDoc != null) {
  //       query = query.startAfterDocument(_lastRouteDoc!);
  //     }
  //
  //     final routeSnapshot = await query.get();
  //
  //     if (isInitial) {
  //       print(' JKFNERJKERF ');
  //       adminViewRoutesList.clear();
  //       _hasMoreRoutes = true;
  //       _lastRouteDoc = null;
  //     }
  //
  //     if (routeSnapshot.docs.isNotEmpty) {
  //       _lastRouteDoc = routeSnapshot.docs.last;
  //
  //       await Future.wait(routeSnapshot.docs.map((routeDoc) async {
  //         Map<String, dynamic> routeData = routeDoc.data() as Map<String, dynamic>;
  //         String regionIdFromDoc = routeData['REGION_ID'];
  //
  //         DateTime addedDate = routeData['ADDED_DATE'] != null
  //             ? (routeData['ADDED_DATE'] as Timestamp).toDate()
  //             : DateTime.now();
  //
  //         final results = await Future.wait([
  //           getStaffNamesByRole(regionIdFromDoc, 'Driver'),
  //           getStaffNamesByRole(regionIdFromDoc, 'Salesman'),
  //           getStaffNamesByRole(regionIdFromDoc, 'Sales Executive'),
  //         ]);
  //
  //         adminViewRoutesList.add(AdminViewRoutesModel(
  //           regionIdFromDoc,
  //           routeData['ROUTE_NAME'] ?? "",
  //           routeData['ROUTE_ID'] ?? "",
  //           routeData['REGION_ID'] ?? "",
  //           routeData['REGION_NAME'] ?? "",
  //           routeData['ROUTE_NO'] ?? "",
  //           addedDate,
  //           results[0],
  //           results[1],
  //           results[2],
  //         ));
  //
  //         filteradminViewRoutesList=adminViewRoutesList;
  //       }));
  //
  //       if (routeSnapshot.docs.length < 10) {
  //         _hasMoreRoutes = false;
  //       }
  //     } else {
  //       _hasMoreRoutes = false;
  //     }
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print('Error fetching routes: $e');
  //   } finally {
  //     isLoadingRoutes = false;
  //   }
  // }
  List<dynamic> drivers = [];
  List<dynamic> SalesExecutive = [];
  List<dynamic> Salesman = [];

  Future<void> fetchStaffData(String regionId, String routeNo) async {
    print("routeteeeeeeeeeeeeee" + routeNo);
    print("regoinssssssssssss" + regionId);
    drivers = await getStaffNamesByRole(regionId, "Driver", routeNo);
    SalesExecutive =
        await getStaffNamesByRole(regionId, "Sales Executive", routeNo);
    Salesman = await getStaffNamesByRole(regionId, "Salesman", routeNo);
    notifyListeners();
  }

  Future<List<dynamic>> getStaffNamesByRole(
    String regionId,
    String role,
    String routeno,
  ) async {
    try {
      final staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_ROUTE', arrayContains: routeno)
          .where('STAFF_JOB_ROLE', isEqualTo: role)
          .get();

      if (staffSnapshot.docs.isEmpty) return [];

      return staffSnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        final base64String = data['STAFF_IMAGE_BASE64'];
        final hasBase64 = base64String != null && base64String.isNotEmpty;

        // ✅ Common data for all roles
        final staffMap = {
          'id': doc.id,
          'staffId': data['STAFF_ID'] ?? '',
          'name': data['STAFF_NAME'] ?? '',
          'phone': data['STAFF_PHONE_NUMBER'] ?? '',
          'whatsapp': data['STAFF_WHATSAPP_NUMBER'] ?? '',
          'routes': List<String>.from(data['STAFF_ROUTE'] ?? []),
          'routeIds': List<String>.from(data['STAFF_ROUTE_ID'] ?? []),
          'empid': data['STAFF_EMPLOYEE_ID'] ?? '',
          'image': data['STAFF_IMAGE'] ?? '',
          'imageBytes': hasBase64 ? base64Decode(base64String) : null,
          'jobRole': data['STAFF_JOB_ROLE'] ?? '',
          'region_id': data['STAFF_REGION_ID'] ?? '',
          'regionName': data['STAFF_REGION'] ?? '',
          'emaratedID': data['STAFF_EMIRATES_ID'] ?? '',
          'creditLimit': (data['CREDIT_LIMIT'] ?? 0).toDouble(),
          'section': data['SECTION'] ?? '',
        };

        // ✅ Add extra fields only for Drivers
        if (role == "Driver") {
          staffMap.addAll({
            'TRANSFER_TO_ROUTE_NUMBER': data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            'TRANSFER_TO_ROUTE_ID': data['TRANSFER_TO_ROUTE_ID'] ?? '',
            'ACTIVE_CUSTOMER': data['ACTIVE_CUSTOMER'] ?? 'NO',
            'VACATION_STATUS': data['VACATION_STATUS'] ?? '',
            'ADDED_TIME': data['ADDED_TIME'],
            'STAFF_LATITUDE': data['STAFF_LATITUDE']?.toString() ?? '',
            'STAFF_LONGITUDE': data['STAFF_LONGITUDE']?.toString() ?? '',
            'STAFF_IMAGE_BASE64': base64String ?? '',
          });
        }

        return staffMap;
      }).toList();
    } catch (e, stackTrace) {
      print('Error in getStaffNamesByRole: $e');
      print(stackTrace);
      return [];
    }
  }

  List<String> buildingList = [];
  Future<void> fetchBuildingList(String region, String route) async {
    final result = await getbuildingList(region, route);

    // Safely cast the result to List<String>
    buildingList = result.map((e) => e['name'].toString()).toList();

    notifyListeners();
  }

  Future<void> fetchBuildingListTo(String region, String route) async {
    final result = await getbuildingList(region, route);

    // Safely cast the result to List<String>
    buildingListTo = result.map((e) => e['name'].toString()).toList();

    notifyListeners();
  }

  Future<List<dynamic>> getbuildingList(String regionId, String routeno) async {
    final buildingSnapshot = await db
        .collection('BUILDINGS')
        .where('REGION_ID', isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeno)
        .get();
    return buildingSnapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      Uint8List? imageBytes;

      return {
        'id': doc.id,
        'name': data['BUILDING_NAME'] ?? '',
      };
    }).toList();
  }

  Future<List<dynamic>> getCustomersList(
    String regionId,
    String routeno,
  ) async {
    try {
      if (regionId.isEmpty || routeno.isEmpty) {
        print(' Invalid input: regionId or routeNo is empty');
        return [];
      }

      final customerSnapshot = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeno)
          .get();

      if (customerSnapshot.docs.isEmpty) {
        if (kDebugMode) {
          print(' No customers found for region: $regionId, routeNo: $routeno');
        }
        return [];
      }

      return customerSnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'id': doc.id,
          'name': data['CUSTOMER_NAME'] ?? '',
        };
      }).toList();
    } catch (e, stackTrace) {
      print('Error fetching customers list: $e');
      print(stackTrace);
      return [];
    }
  }

  List<CustomerModel> buildingNames = [];
  Map<String, List<CustomerModel>> floorsByBuilding = {};
  Future<List<CustomerModel>> getbuildingsnames(
    String routeno,
    String regionId,
  ) async {
    try {
      if (regionId.isEmpty || routeno.isEmpty) {
        return [];
      }

      final customersSnapshot = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeno)
          .get();

      if (customersSnapshot.docs.isEmpty) {
        return [];
      }

      final Map<String, CustomerModel> uniqueBuildingsMap = {};
      final Map<String, List<CustomerModel>> localFloors = {};

      for (final doc in customersSnapshot.docs) {
        try {
          final data = doc.data() as Map<String, dynamic>;
          final customer = CustomerModel.fromJson(data);

          final buildingId = customer.buildingId ?? '';
          if (buildingId.isEmpty) {
            continue;
          }

          localFloors.putIfAbsent(buildingId, () => []);
          localFloors[buildingId]!.add(customer);

          uniqueBuildingsMap.putIfAbsent(buildingId, () => customer);
        } catch (e) {
          print('Error processing customer document: ${doc.id}, error: $e');
        }
      }

      // ✅ Update state once at the end — no intermediate notifyListeners
      buildingNames = uniqueBuildingsMap.values.toList();
      floorsByBuilding = localFloors;

      return buildingNames;
    } catch (e, stackTrace) {
      print('Error fetching buildings: $e');
      return [];
    }
  }

  List<FloorModel> getFloorsList(String buildingId) {
    List<CustomerModel> customers = floorsByBuilding[buildingId] ?? [];

    Map<String, List<CustomerModel>> customersGroupedByFloor = {};

    for (var customer in customers) {
      String floorNumber = customer.floor;

      if (!customersGroupedByFloor.containsKey(floorNumber)) {
        customersGroupedByFloor[floorNumber] = [];
      }
      customersGroupedByFloor[floorNumber]!.add(customer);
    }

    List<FloorModel> floorsList = [];

    customersGroupedByFloor.forEach((floorNumber, floorCustomers) {
      int dsrBottles = 0;

      if (floorCustomers.isNotEmpty) {
        dsrBottles = floorCustomers.fold(
            0, (sum, customer) => sum + (customer.dsrBottles ?? 0));
      }

      floorsList.add(FloorModel(
        name: floorNumber,
        customers: floorCustomers,
        dsrBottles: dsrBottles,
      ));
    });

    return floorsList;
  }

  // dsr Total function ...
  int getTotalDSRBottlesForBuilding(String buildingId) {
    List<CustomerModel> customers = floorsByBuilding[buildingId] ?? [];
    int totalBottles = 0;

    for (var customer in customers) {
      totalBottles += customer.dsrBottles ?? 0;
    }

    return totalBottles;
  }

  Future<void> filterWithRouteNo(String routeNo) async {
    print("Filtering with routeNo: $routeNo");

    final RouteDetails? selectedRoute = routeDetailsList.firstWhere(
      (e) => e.routeNo.trim() == routeNo.trim(),
      orElse: () => null as RouteDetails,
    );

    if (selectedRoute == null) {
      print("Route not found in main list");
      return;
    }

    final results = await Future.wait([
      getStaffNamesByRole(
          selectedRoute.regionId, 'Driver', selectedRoute.routeNo),
      getStaffNamesByRole(
          selectedRoute.regionId, 'Salesman', selectedRoute.routeNo),
      getStaffNamesByRole(
          selectedRoute.regionId, 'Sales Executive', selectedRoute.routeNo),
      getbuildingsnames(selectedRoute.routeNo, selectedRoute.regionId),
      getbuildingList(selectedRoute.regionId, selectedRoute.routeNo),
      getCustomersList(selectedRoute.regionId, selectedRoute.routeNo),
    ]);

    filteradminViewRoutesList = [
      AdminViewRoutesModel(
        "",
        // id
        selectedRoute.routeName ?? "",
        // routeName
        selectedRoute.routeId ?? "",
        // routID
        selectedRoute.regionId ?? "",
        // regionID
        selectedRoute.region ?? "",
        // regionName
        selectedRoute.routeNo ?? "",
        // routeNo
        DateTime.now(),
        // addedTime (RouteDetails-
        results[0],
        // driversList
        results[1],
        // salesmanList
        results[2],
        // salesExecutiveList
        results[3],
        // buildingslist
        results[4],
        // buildingCountList
        results[5], // customersCountList
      )
    ];

    print(
        "Filtered result with full details: ${filteradminViewRoutesList.length}");
    notifyListeners();
  }

  void resetRouteFilter() {
    filteradminViewRoutesList = List.from(adminViewRoutesList);
    notifyListeners();
  }

  List<ServiceAgreementModelForAdmin> serviceAgreementsByAdmin = [];
  List<ServiceAgreementModelForAdmin> filterserviceAgreementsByAdmin = [];

  Future<void> fetchServiceAgreementsForAdmin(
    String addedByRegion,
    String addedRoute,
    String agreementType,
    DateTime startDate,
    DateTime endDate,
  ) async {
    print("=== fetchServiceAgreementsForAdmin CALLED ===");
    print("addedByRegion: $addedByRegion");
    print("addedRoute: $addedRoute");
    print("agreementType: $agreementType");
    print("startDate: $startDate");
    print("endDate: $endDate");

    try {
      serviceAgreementsByAdmin.clear();
      filterserviceAgreementsByAdmin.clear();

      // String format timestamp
      final normalizedStartDate =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      final normalizedEndDate =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      print("normalizedStartDate: $normalizedStartDate");
      print("normalizedEndDate: $normalizedEndDate");

      Query query = FirebaseFirestore.instance
          .collection("SERVICE_AGREEMENTS")
          .where("REGION_ID", isEqualTo: addedByRegion)
          .where("ROUTE_NUMBER", isEqualTo: addedRoute)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: normalizedStartDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: normalizedEndDate)
          .orderBy('ADDED_BY_DATE', descending: true);

      if (agreementType.isNotEmpty && agreementType != "ALL") {
        query = query.where("AGREEMENT_TYPE", isEqualTo: agreementType);
        print("Filtering by agreementType: $agreementType");
      } else {
        print("No agreementType filter — fetching ALL types");
      }

      final billQuerySnapshot = await query.get();
      print("Total documents fetched: ${billQuerySnapshot.docs.length}");

      if (billQuerySnapshot.docs.isNotEmpty) {
        serviceAgreementsByAdmin.clear();

        for (var element in billQuerySnapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          print("--- Document ID: ${element.id} ---");
          print("CUSTOMER_NAME: ${map['CUSTOMER_NAME']}");
          print("AGREEMENT_TYPE: ${map['AGREEMENT_TYPE']}");
          print("REGION_ID: ${map['REGION_ID']}");
          print("ROUTE_NUMBER: ${map['ROUTE_NUMBER']}");
          print("ADDED_BY_DATE: ${map['ADDED_BY_DATE']}");
          print("TOTAL_PRICE: ${map['TOTAL_PRICE']}");

          Map<String, ProductsModel> products = {};
          if (map['PRODUCTS'] != null) {
            try {
              final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
              productsMap.forEach((key, value) {
                if (value["CATEGORY"] == 'Accessories') {
                  products[key] =
                      ProductsModel.fromMap(value as Map<String, dynamic>);
                }
              });
            } catch (e) {
              print('Error parsing PRODUCTS: $e');
            }
          }

          FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
            deposit: 0,
            facility: 0,
            totalPrice: 0,
            totalCount: 0,
            depositPrice: 0,
            facilityPrice: 0,
          );
          if (map['FIVE_GALLON_BOTTLE'] != null) {
            try {
              fiveGallonBottle = FiveGallonBottleModel.fromMap(
                  map['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>);
            } catch (e) {
              print('Error parsing FIVE_GALLON_BOTTLE: $e');
            }
          }

          serviceAgreementsByAdmin.add(ServiceAgreementModelForAdmin(
            billId: map["BILL_ID"] ?? '',
            customerId: map["CUSTOMER_ID"] ?? '',
            customerName: map["CUSTOMER_NAME"] ?? '',
            customerPhone: map["CUSTOMER_PHONE"] ?? '',
            agreementType: map["AGREEMENT_TYPE"] ?? '',
            buildingName: map["BUILDING_NAME"] ?? '',
            buildingNumber: map["BUILDING_NUMBER"] ?? '',
            buildingId: map["BUILDING_ID"] ?? '',
            region: map["REGION"] ?? '',
            regionId: map["REGION_ID"] ?? '',
            landMark: map["LANDMARK"] ?? "",
            roomNumber: map["ROOM_NUMBER"] ?? '',
            route: map["ROUTE_NUMBER"] ?? '',
            floor: map["FLOOR"] ?? '',
            addedDate: map["ADDED_BY_DATE"] is Timestamp
                ? (map["ADDED_BY_DATE"] as Timestamp).toDate()
                : DateTime.parse(map["ADDED_BY_DATE"].toString()),
            fiveGallonBottle: fiveGallonBottle,
            products: products,
            isExpanded: false,
            totalPrice: map["TOTAL_PRICE"] ?? 0,
            serviceDay: map["DELIVERY_DAY"] is List
                ? List<dynamic>.from(map["DELIVERY_DAY"])
                : (map["DELIVERY_DAY"] != null
                    ? [map["DELIVERY_DAY"].toString()]
                    : []),
            email: map["EMAIL_ID"] ?? '',
          ));
        }

        filterserviceAgreementsByAdmin = List.from(serviceAgreementsByAdmin);
        print(
            "=== Final serviceAgreementsByAdmin count: ${serviceAgreementsByAdmin.length} ===");
      } else {
        print("=== NO DOCUMENTS FOUND ===");
        print(
            "Query params: REGION_ID=$addedByRegion, ROUTE_NUMBER=$addedRoute, agreementType=$agreementType");
        serviceAgreementsByAdmin.clear();
      }
      notifyListeners();
    } catch (e, st) {
      print("Error fetching service agreements: $e");
      print("StackTrace: $st");
      serviceAgreementsByAdmin.clear();
      notifyListeners();
    }
  }

  void applyDateFilter(String regionId, String routeNo, String agreementType) {
    if (selectedFromDateMA != null && selectedToDateMA != null) {
      fetchServiceAgreementsForAdmin(
        regionId,
        routeNo,
        agreementType,
        selectedFromDateMA!,
        selectedToDateMA!,
      );
    }
  }

  List<RegionModelNew> allRegionsList = [];

  Future<void> fetchAllRegions() async {
    try {
      print("🔄 Fetching all regions...");
      allRegionsList.clear();

      final querySnapshot = await db.collection('REGIONS').get();
      print("✅ Regions fetched: ${querySnapshot.docs.length}");

      if (querySnapshot.docs.isEmpty) {
        print("⚠️ No regions found in Firestore.");
        notifyListeners();
        return;
      }

      // Convert each region doc into a model asynchronously
      final futures = querySnapshot.docs.map((doc) async {
        final data = doc.data() as Map<String, dynamic>;
        final regionId = data['REGION_ID'] ?? '';
        final regionName = data['REGION_NAME'] ?? '';

        // Fetch routes in parallel
        final noOfRoutes = await regionWiseTotalRoutes(regionId);

        return RegionModelNew(regionId, regionName, noOfRoutes);
      }).toList();

      // Wait for all route counts to complete in parallel
      final regions = await Future.wait(futures);

      // Avoid duplicates
      final uniqueRegions =
          {for (var region in regions) region.regionID: region}.values.toList();

      allRegionsList.addAll(uniqueRegions);

      print(" All regions processed. Total: ${allRegionsList.length}");
      notifyListeners();
    } catch (e, st) {
      print("❌ Error fetching regions: $e\n$st");
    }
  }

  // void fetchAllRegions() {
  //   allRegionsList.clear();
  //   print("fetchAllRegions() called - cleared allRegionsList");
  //
  //   db.collection('REGIONS').get().then((value) async {
  //     print("Firestore query completed. Docs found: ${value.docs.length}");
  //
  //     if (value.docs.isNotEmpty) {
  //       for (var ee in value.docs) {
  //         Map<dynamic, dynamic> detailsMap = ee.data() as Map;
  //         print(
  //             "Processing REGION_ID: ${detailsMap['REGION_ID']}, REGION_NAME: ${detailsMap['REGION_NAME']}");
  //
  //         String noOfRoutes =
  //         await regionWiseTotalRoutes(detailsMap['REGION_ID']);
  //         print("Routes for REGION_ID ${detailsMap['REGION_ID']}: $noOfRoutes");
  //
  //         if (!allRegionsList
  //             .map((e) => e.regionID)
  //             .contains(detailsMap['REGION_ID'])) {
  //           allRegionsList.add(
  //             RegionModelNew(
  //               detailsMap['REGION_ID'],
  //               detailsMap['REGION_NAME'],
  //               noOfRoutes,
  //             ),
  //           );
  //           print(
  //               "Added REGION_ID ${detailsMap['REGION_ID']} to allRegionsList. Current length: ${allRegionsList.length}");
  //         } else {
  //           print(
  //               "REGION_ID ${detailsMap['REGION_ID']} already exists in allRegionsList, skipping.");
  //         }
  //       }
  //       print(
  //           "All regions processed. Final list length: ${allRegionsList.length}");
  //       notifyListeners(); // ✅ Add this after the loop
  //     } else {
  //       print("No regions found in Firestore.");
  //     }
  //   }).catchError((error) {
  //     print("Error fetching regions: $error");
  //   });
  // }
  Future<String> regionWiseTotalRoutes(String regionID) async {
    String totalRountCount = '0';
    try {
      final countSnapshot = await db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionID)
          .count()
          .get();

      totalRountCount = countSnapshot.count.toString(); // ✅ No re-declaration

      // print('📄 Total documents: $totalRountCount ');
      notifyListeners();
    } catch (e) {
      print('❌ Error getting document count: $e');
    }
    return totalRountCount;
  }

  bool isLoadingfoc = false;

  List<FOCCModelAdmin> adminPendingFocDetailsList = [];
  List<FOCCModelAdmin> filteradminPendingFocDetailsList = [];
  List<FOCCModelAdmin> adminApprovedFocDetailsList = [];
  List<FOCCModelAdmin> filteradminApprovedFocDetailsList = [];
  DateTime? fromFOCDate;
  DateTime? toFOCDate;
  String selectedCategoryfordate = 'Pending';
  TextEditingController searchControllerFOC = TextEditingController();

  void setSelectedCategoryfordate(String category) {
    selectedCategoryfordate = category;
    filterFOCByDate(isPending: category == 'Pending');
    notifyListeners();
  }

  void selectFromDateFOC(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: fromFOCDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      fromFOCDate = DateTime(picked.year, picked.month, picked.day);
      applyFOCDateFilter(context);
    }
  }

  void selectToDateFOC(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: toFOCDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      if (fromFOCDate != null && picked.isBefore(fromFOCDate!)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('To date cannot be before From date')),
        );
        return;
      }
      toFOCDate = DateTime(picked.year, picked.month, picked.day);
      applyFOCDateFilter(context);
    }
  }

  void applyFOCDateFilter(BuildContext context) {
    filterFOCByDate(isPending: selectedCategoryfordate == 'Pending');
  }

  void filterFOCByDate({required bool isPending}) {
    final list =
        isPending ? adminPendingFocDetailsList : adminApprovedFocDetailsList;

    if (fromFOCDate == null || toFOCDate == null) {
      // If no date is selected, show all
      isPending
          ? filteradminPendingFocDetailsList = List.from(list)
          : filteradminApprovedFocDetailsList = List.from(list);
      notifyListeners();
      return;
    }

    // Normalize from (start of day) and to (end of day)
    final start =
        DateTime(fromFOCDate!.year, fromFOCDate!.month, fromFOCDate!.day);
    final end = DateTime(
        toFOCDate!.year, toFOCDate!.month, toFOCDate!.day, 23, 59, 59, 999);

    final filtered = list.where((item) {
      final requestDate =
          DateTime.fromMillisecondsSinceEpoch(item.requestDateMilli!);

      return requestDate
              .isAfter(start.subtract(const Duration(milliseconds: 1))) &&
          requestDate.isBefore(end.add(const Duration(milliseconds: 1)));
    }).toList();

    if (isPending) {
      filteradminPendingFocDetailsList = filtered;
    } else {
      filteradminApprovedFocDetailsList = filtered;
    }
    print(filteradminApprovedFocDetailsList.length.toString() + "countt1");

    notifyListeners();
  }

  void searchFOCList(String query) {
    final lowerQuery = query.toLowerCase();
    bool _focSearchMatch(FOCCModelAdmin item, String query) {
      return (item.customerName?.toLowerCase().contains(query) ?? false) ||
          (item.roomNumber?.toLowerCase().contains(query) ?? false) ||
          (item.buildingName?.toLowerCase().contains(query) ?? false) ||
          (item.customerPhone?.toLowerCase().contains(query) ?? false) ||
          (item.remarks?.toLowerCase().contains(query) ?? false);
    }

    if (selectedCategoryfordate == 'Pending') {
      filteradminPendingFocDetailsList =
          adminPendingFocDetailsList.where((item) {
        return _focSearchMatch(item, lowerQuery);
      }).toList();
    } else {
      filteradminApprovedFocDetailsList =
          adminApprovedFocDetailsList.where((item) {
        return _focSearchMatch(item, lowerQuery);
      }).toList();
    }

    notifyListeners();
  }

  void resetFoc() {
    print('Resetting FOC filters');

    // Clear dates
    fromFOCDate = null;
    toFOCDate = null;

    // Clear search field
    searchControllerFOC.clear();

    // Reset filtered list based on selected category
    if (selectedCategoryfordate == 'Pending') {
      filteradminPendingFocDetailsList = List.from(adminPendingFocDetailsList);
    } else {
      filteradminApprovedFocDetailsList =
          List.from(adminApprovedFocDetailsList);
    }

    notifyListeners();
  }

  Future<void> downloadFilteredPendingFOCAsExcel() async {
    final excel = Excel.createExcel(); // Create without default sheet
    final customSheet = excel['Sheet1'];

    // Title row
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Pending FOC Report';

    // Date filter row
    customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
            .value =
        'Date Range: ${fromFOCDate != null ? '${DateFormat('dd/MM/yyyy').format(fromFOCDate!)} - ${DateFormat('dd/MM/yyyy').format(toFOCDate!)}' : 'All Dates'}';

    // Header row
    final headers = [
      'Date',
      'Customer Name',
      'Mobile Number',
      'Region',
      'Route',
      'Enquiry Added By',
      'Building Name',
      'Building No',
      'Floor No',
      'Room No'
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    // Data rows
    var row = 4;
    for (var settlement in filteradminPendingFocDetailsList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.formattedRequestDate!;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.routeNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.addedByName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.floorNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.roomNumber;
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final blob = html.Blob([
          bytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", "Pendingfoc_report.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {
        // Handle non-web platforms (e.g., save to local storage or share)
        // Example: await File('enquiry_report.xlsx').writeAsBytes(bytes);
      }
    } catch (e) {
      print('Error generating Excel: $e');
      // Optionally notify user of the error (e.g., via a snackbar or dialog)
    }
  }

  Future<void> downloadFilteredApprovedFOCAsExcel() async {
    final excel = Excel.createExcel(); // Create without default sheet
    final customSheet = excel['Sheet1'];

    // Title row
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Approved FOC Report';

    // Date filter row
    customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
            .value =
        'Date Range: ${fromFOCDate != null ? '${DateFormat('dd/MM/yyyy').format(fromFOCDate!)} - ${DateFormat('dd/MM/yyyy').format(toFOCDate!)}' : 'All Dates'}';

    // Header row
    final headers = [
      'Date',
      'Customer Name',
      'Mobile Number',
      'Region',
      'Route',
      'Enquiry Added By',
      'Building Name',
      'Building No',
      'Floor No',
      'Room No'
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    // Data rows
    var row = 4;
    for (var settlement in filteradminApprovedFocDetailsList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.formattedRequestDate!;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.routeNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.addedByName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.floorNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.roomNumber;
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final blob = html.Blob([
          bytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", "approvedFOC_report.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {
        // Handle non-web platforms (e.g., save to local storage or share)
        // Example: await File('enquiry_report.xlsx').writeAsBytes(bytes);
      }
    } catch (e) {
      print('Error generating Excel: $e');
      // Optionally notify user of the error (e.g., via a snackbar or dialog)
    }
  }

  Future<void> fetchAllPendingFOCForAdmin() async {
    print("Admin fetching FOC requests...");
    isLoadingfoc = true;
    adminPendingFocDetailsList.clear();
    filteradminPendingFocDetailsList.clear();
    notifyListeners(); // Show loader

    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    try {
      // Query FOC_REQUESTS collection with date filter
      final querySnapshot = await FirebaseFirestore.instance
          .collection("FOC_REQUESTS")
          .where('STATUS', isEqualTo: 'PENDING')
          .orderBy('REQUEST_DATE', descending: true)
          // .where('REQUEST_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(firstDate))
          // .where('REQUEST_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endDate))
          .get();

      print("Fetched ${querySnapshot.docs.length} FOC requests");

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> focData = doc.data() as Map<String, dynamic>;

        // Fetch related enquiry data using CUSTOMER_ID
        Map<String, dynamic>? enquiryData;
        final customerId = focData['CUSTOMER_ID'];
        if (customerId != null && customerId.toString().trim().isNotEmpty) {
          final enquiryDoc = await FirebaseFirestore.instance
              .collection("ENQUIRIES")
              .doc(customerId.toString())
              .get();
          if (enquiryDoc.exists) {
            enquiryData = enquiryDoc.data() as Map<String, dynamic>?;
          }
        }

        // Create FOCCModelAdmin instance using the factory constructor
        adminPendingFocDetailsList.add(FOCCModelAdmin.fromData(
          id: doc.id,
          focData: focData,
          enquiryData: enquiryData,
        ));
      }

      filteradminPendingFocDetailsList = List.from(adminPendingFocDetailsList);
      print("Final list countghjhj: ${adminPendingFocDetailsList.length}");
    } catch (e, stackTrace) {
      print("Error fetching FOC requests: $e");
      print("Stack trace: $stackTrace");
      // Optionally, you can rethrow or handle the error differently
      // rethrow;
    } finally {
      isLoadingfoc = false;
      notifyListeners(); // Hide loader
    }
  }

  Future<void> fetchAllApprovedFOCForAdmin() async {
    print("Admin fetching FOC requests...");
    isLoadingfoc = true;
    adminApprovedFocDetailsList.clear();
    filteradminApprovedFocDetailsList.clear();
    notifyListeners(); // Show loader

    DateTime now = DateTime.now();
    DateTime firstDate = DateTime(now.year, now.month, now.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    try {
      // Query FOC_REQUESTS collection with date filter
      final querySnapshot = await FirebaseFirestore.instance
          .collection("FOC_REQUESTS")
          .where('STATUS', isEqualTo: 'APPROVED')
          .orderBy('APPROVED_TIME', descending: true)
          // .where('REQUEST_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(firstDate))
          // .where('REQUEST_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endDate))
          .get();

      print("Fetched ${querySnapshot.docs.length} FOC requests");

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> focData = doc.data() as Map<String, dynamic>;

        // Fetch related enquiry data using CUSTOMER_ID
        Map<String, dynamic>? enquiryData;
        final customerId = focData['CUSTOMER_ID'];
        if (customerId != null && customerId.toString().trim().isNotEmpty) {
          final enquiryDoc = await FirebaseFirestore.instance
              .collection("ENQUIRIES")
              .doc(customerId.toString())
              .get();
          if (enquiryDoc.exists) {
            enquiryData = enquiryDoc.data() as Map<String, dynamic>?;
          }
        }

        // Create FOCCModelAdmin instance using the factory constructor
        adminApprovedFocDetailsList.add(FOCCModelAdmin.fromData(
          id: doc.id,
          focData: focData,
          enquiryData: enquiryData,
        ));
      }

      filteradminApprovedFocDetailsList =
          List.from(adminApprovedFocDetailsList);
      print("Final list countnjdjn: ${adminApprovedFocDetailsList.length}");
    } catch (e, stackTrace) {
      print("Error fetching FOC requests: $e");
      print("Stack trace: $stackTrace");
      // Optionally, you can rethrow or handle the error differently
      // rethrow;
    } finally {
      isLoadingfoc = false;
      notifyListeners(); // Hide loader
    }
  }

  Future<void> changeApproveOfFocRequestAdmin(
    String id,
    String addedById,
    String addedByName,
    String addedByPhone,
    BuildContext context, {
    int bottleCount = 0, // Optional parameter with default value
  }) async {
    try {
      print("Updating FOC request with ID: $id");
      await FirebaseFirestore.instance
          .collection("FOC_REQUESTS")
          .doc(id)
          .update({
        'STATUS': 'APPROVED',
        'APPROVED_BY_ID': addedById,
        'APPROVED_BY_NAME': addedByName,
        'APPROVED_BY_PHONE': addedByPhone,
        'APPROVED_TIME': DateTime.now(),
        'REQUIRED_BOTTLES': bottleCount,
      });
      showSuccessSnackbar(context, "Approved Successfully");
    } catch (e) {
      print("Error updating FOC request: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error approving request: $e')),
      );
    }
  }

  ///reports functions

  ///fetch customer reports
  List<CustomerReportModel> customersReportList = [];
  List<CustomerReportModel> filterCustomersReportList = [];
  int customersPageSize = 100;
  int customersCurrentPageIndex = 0;
  int customersTotalPages = 0;
  int customersDocCount = 0;
  bool isUsingAlgolia = false;

  bool hasActiveFilters({
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? statusQuery,
    String? routeNumber,
    String? dsrBottlesQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? foc,
    String? mFoc,
    String? fromPetFoc,
    String? fromPetBottle,
    String? fromWhere,
    String? productQuery,
  }) {
    return [
      queryText,
      regionQuery,
      salesExecutiveQuery,
      customerTypeQuery,
      serviceDayQuery,
      statusQuery,
      routeNumber,
      dsrBottlesQuery,
      fromDate,
      toDate,
      foc,
      mFoc,
      fromPetFoc,
      fromPetBottle,
      fromWhere,
      productNameForCustomerReportFilter(productQuery),
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  /// Maps UI product filter values to Algolia [PRODUCT_NAMES] facet values.
  String? productNameForCustomerReportFilter(String? productFilter) {
    if (productFilter == null || productFilter.trim().isEmpty) return null;
    final value = productFilter.trim();
    if (value == 'Product' || value == 'All') return null;
    if (value == 'FILLED_FIVE_GALLON_BOTTLE') {
      return 'Filled Five Gallon Bottle';
    }
    return value;
  }

  void _processFetchedDataForCustomers(List<CustomerReportModel> results) {
    customersReportList = results;
    filterCustomersReportList = List<CustomerReportModel>.from(results);
    notifyListeners();
  }

  void assignSerialNumbers(List<CustomerReportModel> list, {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }

  /// UPDATE CUSTOMER (Firestore + Local List)
  bool isUpdatingCustomer = false;

  /// ---------------- Controllers ----------------
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController whatsappController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController vatAmountController = TextEditingController();

  List<TextEditingController> customerPhoneControllers = [
    TextEditingController()
  ];
  String taxCategory = "INCLUDING";
  void loadCustomerPhones(CustomerReportModel customer) {
    phoneController.text = customer.customerPhone;
    whatsappController.text = customer.whatsappNumber;

    customerPhoneControllers.clear();

    List<String> phones = List.from(customer.customerPhoneNumbers);

    /// remove primary phone
    phones.remove(customer.customerPhone);

    for (var phone in phones) {
      customerPhoneControllers.add(TextEditingController(text: phone));
    }

    if (customerPhoneControllers.isEmpty) {
      customerPhoneControllers.add(TextEditingController());
    }

    notifyListeners();
  }

  /// ---------------- INIT EDIT DATA ----------------
  void initCustomerEdit(CustomerReportModel customer) {
    nameController.text = customer.customerName;
    whatsappController.text = customer.whatsappNumber;
    phoneController.text = customer.customerPhone;
    priceController.text = customer.customerPrice.toString();

    taxCategory = customer.taxCategory;
    customerStatus = customer.customerStatus;

    /// clear existing alternate controllers
    customerPhoneControllers.clear();

    /// copy phone array
    List<String> phones = List<String>.from(customer.customerPhoneNumbers);

    /// remove primary phone
    phones.remove(customer.customerPhone);

    /// create controllers for alternate numbers
    for (var phone in phones) {
      customerPhoneControllers.add(TextEditingController(text: phone));
    }

    /// ensure at least one field exists
    if (customerPhoneControllers.isEmpty) {
      customerPhoneControllers.add(TextEditingController());
    }

    print("Primary Phone: ${customer.customerPhone}");
    print("Alternate Phones: $phones");

    notifyListeners();
  }

  void clearCustomerEdit() {
    nameController.clear();
    phoneController.clear();
    whatsappController.clear();
    priceController.clear();
    vatAmountController.clear();
    taxCategory = "INCLUDING";
    customerStatus = "ACTIVE";
    notifyListeners();
  }

  List<String> generateTrigrams(
      String? name,
      String? phone,
      String? buildingName,
      String? mainRoad,
      String? whatsappNumber,
      String? streetName,
      String? region,
      String? locationName,
      String? email,
      String? id) {
    List<String> keywords = [];

    // Helper function to add prefixes for a string
    void addPrefixes(String? input) {
      if (input == null || input.isEmpty) return;
      String lowerCaseInput = input.toLowerCase();
      for (int i = 1; i <= lowerCaseInput.length; i++) {
        keywords.add(lowerCaseInput.substring(0, i));
      }
    }

    // Add prefixes for each input
    addPrefixes(id);
    addPrefixes(name);
    addPrefixes(email);
    addPrefixes(buildingName);
    addPrefixes(mainRoad);
    addPrefixes(streetName);
    addPrefixes(region);
    addPrefixes(locationName);
    addPrefixes(phone);
    addPrefixes(whatsappNumber);

    print('Keywords: $keywords');
    print('keywords');
    return keywords;
  }

  String? customerStatus;
  String get effectiveCustomerStatus =>
      customerStatus == null || customerStatus!.isEmpty
          ? "ACTIVE"
          : customerStatus!;
  List<String> getAllPhones() {
    List<String> phones = [];

    /// primary phone
    phones.add(phoneController.text);

    /// alternate phones
    for (var controller in customerPhoneControllers) {
      if (controller.text.trim().isNotEmpty) {
        phones.add(controller.text.trim());
      }
    }

    /// remove duplicates
    phones = phones.toSet().toList();

    return phones;
  }

  void removePhoneField(int index) {
    customerPhoneControllers.removeAt(index);
    notifyListeners();
  }

  void addNewPhoneField() {
    if (customerPhoneControllers.length < 3) {
      customerPhoneControllers.add(TextEditingController());
    }
    notifyListeners();
  }

  Future<void> updateCustomerDetails({
    required String customerId,
    required String customerName,
    required String region,
    required String location,
    required String buildingName,
    required String taxCategory,
    required double? customerPrice,
    required String customerStatus,
  }) async {
    try {
      isUpdatingCustomer = true;
      notifyListeners();

      List<String> phones = getAllPhones();

      await db.collection("CUSTOMERS").doc(customerId).set({
        "CUSTOMER_NAME": customerName,
        "CUSTOMER_PHONE": phoneController.text,
        "WHATSAPP_NUMBER": whatsappController.text,
        "CUSTOMER_PHONE_NUMBERS": phones,
        "CUSTOMER_PRICE": customerPrice,
        "CUSTOMER_TAX_CATEGORY": taxCategory,
        "CUSTOMER_STATUS": customerStatus,
        "SEARCHABLE_FIELD": generateTrigrams(
          customerName,
          phoneController.text,
          location,
          buildingName,
          region,
          "",
          "",
          "",
          "",
          "",
        ),
        "UPDATED_AT": FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint("Update error $e");
    } finally {
      isUpdatingCustomer = false;
      notifyListeners();
    }
  }

  Future<void> fetchInitialCustomersReport({
    String? fromWhere,
    String? fromPetBottle,
    String? fromPetBottleFoc,
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? statusQuery,
    String? routeNumber,
    String? dsrBottlesQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? foc,
    String? mFoc,
    String? staffId,
    String? productQuery,
  }) async {
    isLoadingCustomers = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        salesExecutiveQuery: salesExecutiveQuery ?? staffId,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        statusQuery: statusQuery,
        routeNumber: routeNumber,
        dsrBottlesQuery: dsrBottlesQuery,
        fromDate: fromDate,
        toDate: toDate,
        mFoc: mFoc,
        foc: foc,
        fromPetFoc: fromPetBottleFoc,
        fromPetBottle: fromPetBottle,
        fromWhere: fromWhere,
        productQuery: productQuery,
      );

      if (!hasFilters) {
        isUsingAlgolia = false;
        customersReportList.clear();
        filterCustomersReportList.clear();
        customersCurrentPageIndex = 0;
        customersTotalPages = 0;
        customersDocCount = 0;
      } else {
        isUsingAlgolia = true;
        customersCurrentPageIndex = 0;

        final results = await searchAllCustomers(
          fromWhere: fromWhere,
          fromPetBottle: fromPetBottle,
          fromPetBottleFoc: fromPetBottleFoc,
          queryText: queryText,
          regionQuery: regionQuery,
          salesExecutiveQuery: salesExecutiveQuery,
          customerTypeQuery: customerTypeQuery,
          serviceDayQuery: serviceDayQuery,
          statusQuery: statusQuery,
          routeNumber: routeNumber,
          dsrBottlesQuery: dsrBottlesQuery,
          fromDate: fromDate,
          toDate: toDate,
          mFoc: mFoc,
          foc: foc,
          staffId: staffId,
          productQuery: productQuery,
          page: 0,
        );
        assignSerialNumbers(results,
            start: customersCurrentPageIndex * customersPageSize + 1);
        _processFetchedDataForCustomers(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialCustomersReport: $e\n$st");
    } finally {
      isLoadingCustomers = false;
      notifyListeners();
    }
  }

  Future<void> fetchCustomersReportAtPage(
    int pageIndex, {
    String? fromWhere,
    String? fromPetBottle,
    String? fromPetBottleFoc,
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? statusQuery,
    String? routeNumber,
    String? dsrBottlesQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? foc,
    String? mFoc,
    String? staffId,
    String? productQuery,
  }) async {
    if (!isUsingAlgolia) return;
    if (pageIndex < 0 || pageIndex >= customersTotalPages) return;

    isLoadingCustomers = true;
    notifyListeners();

    try {
      // if (isPetBottleFilterClicked) {
      //   // Local pagination for pet bottle customers
      //   int start = pageIndex * customersPageSize;
      //   int end = (pageIndex + 1) * customersPageSize;
      //   if (end > fullPetBottleCustomersReportList.length) {
      //     end = fullPetBottleCustomersReportList.length;
      //   }
      //
      //   final results = fullPetBottleCustomersReportList.sublist(start, end);
      //   assignSerialNumbers(
      //     results,
      //     start: pageIndex * customersPageSize + 1,
      //   );
      //   customersCurrentPageIndex = pageIndex;
      //   _processFetchedDataForCustomers(results);
      // }
      // else {
      // Normal Algolia pagination
      final results = await searchAllCustomers(
        page: pageIndex,
        queryText: queryText,
        fromWhere: fromWhere,
        fromPetBottle: fromPetBottle,
        fromPetBottleFoc: fromPetBottleFoc,
        routeNumber: routeNumber,
        regionQuery: regionQuery,
        salesExecutiveQuery: salesExecutiveQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        statusQuery: statusQuery,
        dsrBottlesQuery:
            (dsrBottlesQuery?.trim().isEmpty ?? true) ? null : dsrBottlesQuery,
        fromDate: fromDate,
        toDate: toDate,
        mFoc: mFoc,
        foc: foc,
        staffId: staffId,
        productQuery: productQuery,
      );
      assignSerialNumbers(
        results,
        start: pageIndex * customersPageSize + 1,
      );
      customersCurrentPageIndex = pageIndex;

      _processFetchedDataForCustomers(results);
      // }
    } catch (e) {
      print("Error fetching Algolia page $pageIndex: $e");
    } finally {
      isLoadingCustomers = false;
      notifyListeners();
    }
  }

  ///search customers

  static final SearchClient _client = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'f164031d32ef57a50209bebddca37df1',
  );
  static final SearchClient _staff = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'b0a95d704430d7df9e154265557d347f',
  );

  static final SearchClient _service = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'd0a20899f1be38ea6ce4d1e6fb5b2d2a',
  );
  Map<String, List<String>> customerStatusSearchMap = {
    'Residence Customer': [
      'residency customer',
      'residence',
      'residance',
      'residence customer',
    ],

    'Watchman': [
      'watchman',
      'Watchman',
    ],

    'Shop': [
      'shop',
    ],

    'Credit Customer': [
      'credit',
    ],

    'Corporate Customer': [
      'corporate customer',
    ],
  };
  Future<List<CustomerReportModel>> searchAllCustomers({
    String? fromWhere,
    String? fromPetBottle,
    String? fromPetBottleFoc,
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? statusQuery,
    String? routeNumber,
    String? dsrBottlesQuery,
    String? building,
    String? location,
    String? salesManQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? foc,
    String? mFoc,
    String? staffId,
    String? productQuery,
    String? customerPrice,
    String? customerStatus,
    String? customerVatCategory,
    String? customerCategory,
    int page = 0,
  }) async {
    try {

      print(queryText);
      print("queryText");
      // Step 1: Build filters
      final filterableFields = {
        'ROUTE_NUMBER': (routeNumber == null ||
                routeNumber == "Route" ||
                routeNumber.trim().isEmpty)
            ? null
            : routeNumber,
        'REGION': (regionQuery == null ||
                regionQuery == "Region" ||
                regionQuery.trim().isEmpty)
            ? null
            : regionQuery,
        'ADDED_BY_NAME': (() {
          if (staffId != null && staffId.trim().isNotEmpty) {
            return staffNameForCustomerReportFilter(staffId);
          } else if (salesExecutiveQuery != null &&
              salesExecutiveQuery != "Sales Executive" &&
              salesExecutiveQuery.trim().isNotEmpty) {
            return staffNameForCustomerReportFilter(salesExecutiveQuery);
          } else if (salesManQuery != null &&
              salesManQuery != "Sales Man" &&
              salesManQuery.trim().isNotEmpty) {
            return staffNameForCustomerReportFilter(salesManQuery);
          }
          return null;
        })(),
        'CUSTOMER_CATEGORY': (customerTypeQuery == null ||
                customerTypeQuery == "Customer Type" ||
                customerTypeQuery.trim().isEmpty)
            ? null
            : customerTypeQuery,
        'DELIVERY_DAY': (serviceDayQuery == null ||
                serviceDayQuery == "Service Day" ||
                serviceDayQuery.trim().isEmpty)
            ? null
            : serviceDayQuery,
        'CUSTOMER_STATUS': (statusQuery == null ||
                statusQuery == "Status" ||
                statusQuery.trim().isEmpty)
            ? null
            : statusQuery,
        'DSR_BOTTLES':
            (dsrBottlesQuery == null || dsrBottlesQuery.trim().isEmpty)
                ? null
                : dsrBottlesQuery,
      };
      List<String> filtersList = [];

      // Step 2: Extra filter for "Existing"
      if (fromWhere == "Existing") {
        filtersList.add('EXISTING_CUSTOMER:"YES"');
      }
      if (fromPetBottle == "Yes") {
        filtersList.add('PET_BOTTLE_CUSTOMER:"YES"');
      }

      if (fromPetBottleFoc != null && fromPetBottleFoc != "") {
        if (fromPetBottleFoc == "All") {
          filtersList.add('PET_BOTTLE_FOC_COUNT > 0');
        }
      }
      if (customerPrice?.isNotEmpty ?? false) {
        final price = double.tryParse(customerPrice!);
        if (price != null) {
          filtersList.add('CUSTOMER_PRICE = $price');
        }
      }
      if (customerStatus?.isNotEmpty ?? false) {
        filtersList.add('CUSTOMER_STATUS:"$customerStatus"');
      }
      if (customerCategory?.isNotEmpty ?? false) {

        List<String> searchKeywords =
            customerStatusSearchMap[customerCategory] ?? [];
        if (searchKeywords.isNotEmpty) {
          String categoryFilter = searchKeywords
              .map((e) => 'CUSTOMER_CATEGORY_LOWERCASE:"$e"')
              .join(' OR ');

          filtersList.add('($categoryFilter)');
        }
      }
      if (customerVatCategory?.isNotEmpty ?? false) {
        filtersList.add(
            'CUSTOMER_TAX_CATEGORY:"$customerVatCategory"'
        );
      }

      final productName = productNameForCustomerReportFilter(productQuery);
      if (productName != null && productName.isNotEmpty) {
        filtersList.add('PRODUCT_NAMES:"$productName"');
      }

      // Step 3: Generate filters
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          if (key == 'DSR_BOTTLES') {
            filtersList.add('$key = $value'); // numeric filter
          } else {
            filtersList.add('$key:"$value"'); // string filter
          }
        }
      });

      /// ✅ FOC FILTER
      // FOC

      /// ✅ COMBINED FOC & MFOC FILTER (OR LOGIC)
      List<String> subFilters = [];

      if (foc == "FOC") {
        subFilters.add('EXTRA_APPROVED_FOC_COUNT > 0');
      }

      if (mFoc == "MFOC") {
        subFilters.add('NUMBER_OF_MARKETING_FOC_BOTTLES > 0');
      }

      if (subFilters.isNotEmpty) {
        if (subFilters.length > 1) {
          filtersList.add('(${subFilters.join(' OR ')})');
        } else {
          filtersList.add(subFilters.first);
        }
      }
      print("============================================");

      /// ✅ FOC FILTER
      // if (foc != null && foc != "FOC" && foc.trim().isNotEmpty) {
      //   if (foc == "All") {
      //     filtersList.add('EXTRA_APPROVED_FOC_COUNT > 0');
      //   } else {
      //     filtersList.add('EXTRA_APPROVED_FOC_COUNT:"$foc"');
      //   }
      // }

      // /// ✅ MFOC FILTER
      // if (mFoc != null && mFoc != "MFOC" && mFoc.trim().isNotEmpty) {
      //   if (mFoc == "All") {
      //     filtersList.add('NUMBER_OF_MARKETING_FOC_BOTTLES > 0');
      //   } else {
      //     filtersList.add('NUMBER_OF_MARKETING_FOC_BOTTLES:"$mFoc"');
      //   }
      // }
      // Step 4: Add date filter
      if (fromDate != null && toDate != null) {
        /// start of day
        final fromMillis = DateTime(
          fromDate.year,
          fromDate.month,
          fromDate.day,
          0,
          0,
          0,
        ).millisecondsSinceEpoch;

        /// end of day
        final toMillis = DateTime(
          toDate.year,
          toDate.month,
          toDate.day,
          23,
          59,
          59,
          999,
        ).millisecondsSinceEpoch;

        filtersList.add(
          'ADDED_DATE_MILLIS >= $fromMillis AND '
          'ADDED_DATE_MILLIS <= $toMillis',
        );
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      // if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
      //   print("⚠️ No filters and no queryText — skipping Algolia request.");
      //   return [];
      // }

      print("📌 Final Filters sent to Algolia: $filters");

      // Step 5: Build request
      final searchParams = SearchForHits(
        indexName: 'customer care advanced search',
        query: (queryText != null && queryText.trim().isNotEmpty)
            ? queryText.trim()
            : "",
        hitsPerPage: customersPageSize,
        page: page,
        filters: filters,
      );

      // Skip request if no filters and no query text
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("⚠️ No filters and no queryText — skipping Algolia request.");
        return [];
      }
      print(searchParams);
      print("searchParams");
      final response = await _client.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      // Step 6: Pagination meta
      customersDocCount = result['nbHits'] ?? hits.length;
      customersTotalPages = result['nbPages'] ?? 1;
      customersCurrentPageIndex = result['page'] ?? 0;

      // Step 7: Map results
      return hits
          .map((hit) => CustomerReportModel.fromMap(
              Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      print("Algolia search error: $e\n$st");
      return [];
    }
  }

  ///new enquiry report section
  TextEditingController enquirySearchController = TextEditingController();
  List<NewEnquiryReportModel> newEnquiryReportList = [];
  List<NewEnquiryReportModel> filterNewEnquiryReportList = [];
  int newEnquiryPageSize = 10;
  int newEnquiryCurrentPageIndex = 0;
  int newEnquiryTotalPages = 0;
  int newEnquiryDocCount = 0;
  bool isUsingNewEnquiryAlgolia = false;
  bool isLoadingEnquiry = false;

  static final SearchClient _enquiry = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'd015ad1a7b7ac9600a1cb621c8b83fb9',
  );

  bool hasNewEnquiryActiveFilters({
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? foc,
    String? mFoc,
    String? fromPetFoc,
    String? fromPetBottle,
  }) {
    return [
      queryText,
      regionQuery,
      salesExecutiveQuery,
      customerTypeQuery,
      routeNumber,
      staffType,
      fromDate,
      toDate,
      foc,
      mFoc,
      fromPetFoc,
      fromPetBottle
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  void _processFetchedDataForNewEnquiry(List<NewEnquiryReportModel> results) {
    newEnquiryReportList = results;
    filterNewEnquiryReportList = List<NewEnquiryReportModel>.from(results);
    notifyListeners();
  }

  void assignNewEnquirySerialNumbers(List<NewEnquiryReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }

  Future<void> fetchInitialNewEnquiryReport({
    String? queryText,
    String? fromPetBottle,
    String? fromPetBottleFoc,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? foc,
    String? mFoc,
  }) async {
    try {
      isLoadingEnquiry = true;
      notifyListeners();

      final hasFilters = hasNewEnquiryActiveFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        salesExecutiveQuery: salesExecutiveQuery,
        customerTypeQuery: customerTypeQuery,
        staffType: staffType,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
        mFoc: mFoc,
        foc: foc,
        fromPetFoc: fromPetBottleFoc,
        fromPetBottle: fromPetBottle,
      );

      if (!hasFilters) {
        isUsingNewEnquiryAlgolia = false;
        newEnquiryReportList.clear();
        filterNewEnquiryReportList.clear();
        newEnquiryCurrentPageIndex = 0;
        newEnquiryTotalPages = 0;
        newEnquiryDocCount = 0;
      } else {
        isUsingNewEnquiryAlgolia = true;
        newEnquiryCurrentPageIndex = 0;

        final results = await searchNewEnquiry(
          fromPetBottle: fromPetBottle,
          fromPetBottleFoc: fromPetBottleFoc,
          queryText: queryText,
          regionQuery: regionQuery,
          salesExecutiveQuery: salesExecutiveQuery,
          customerTypeQuery: customerTypeQuery,
          routeNumber: routeNumber,
          staffType: staffType,
          fromDate: fromDate,
          toDate: toDate,
          mFoc: mFoc,
          foc: foc,
          page: 0,
        );
        assignNewEnquirySerialNumbers(results,
            start: newEnquiryCurrentPageIndex * newEnquiryPageSize + 1);
        _processFetchedDataForNewEnquiry(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialNewEnquiryReport: $e\n$st");
    } finally {
      isLoadingEnquiry = false;
      notifyListeners();
    }
  }

  Future<void> fetchNewEnquiryReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? fromPetBottle,
    String? fromPetBottleFoc,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? foc,
    String? mFoc,
  }) async {
    if (!isUsingNewEnquiryAlgolia) return;
    if (pageIndex < 0 || pageIndex >= newEnquiryTotalPages) return;

    isLoadingEnquiry = true;
    notifyListeners();

    try {
      // if (isPetBottleFilterClicked) {
      //   // Local pagination for pet bottle customers
      //   int start = pageIndex * newEnquiryPageSize;
      //   int end = (pageIndex + 1) * newEnquiryPageSize;
      //   if (end > fullPetBottleNewEnquiryReportList.length) {
      //     end = fullPetBottleNewEnquiryReportList.length;
      //   }
      //
      //   final results = fullPetBottleNewEnquiryReportList.sublist(start, end);
      //   assignNewEnquirySerialNumbers(
      //     results,
      //     start: pageIndex * newEnquiryPageSize + 1,
      //   );
      //   newEnquiryCurrentPageIndex = pageIndex;
      //   _processFetchedDataForNewEnquiry(results);
      // } else {
      // Normal Algolia pagination
      final results = await searchNewEnquiry(
        fromPetBottle: fromPetBottle,
        page: pageIndex,
        queryText: queryText,
        routeNumber: routeNumber,
        regionQuery: regionQuery,
        fromPetBottleFoc: fromPetBottleFoc,
        salesExecutiveQuery: salesExecutiveQuery,
        customerTypeQuery: customerTypeQuery,
        staffType: staffType,
        fromDate: fromDate,
        toDate: toDate,
        mFoc: mFoc,
        foc: foc,
      );
      assignNewEnquirySerialNumbers(
        results,
        start: pageIndex * newEnquiryPageSize + 1,
      );
      newEnquiryCurrentPageIndex = pageIndex;
      _processFetchedDataForNewEnquiry(results);
      // }
    } catch (e) {
      print("Error fetching Enquiry Algolia page $pageIndex: $e");
    } finally {
      isLoadingEnquiry = false;
      notifyListeners();
    }
  }

//enquiry search and filter function
  Future<List<NewEnquiryReportModel>> searchNewEnquiry({
    String? fromPetBottle,
    String? fromPetBottleFoc,
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? foc,
    String? mFoc,
    int page = 0,
  }) async {
    try {
      //  Step 1: Build filters
      final filterableFields = {
        'ROUTE_NUMBER': (routeNumber == null || routeNumber == "Route")
            ? null
            : routeNumber,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'ADDED_BY_NAME':
            (salesExecutiveQuery == null || salesExecutiveQuery == 'Staff Name')
                ? null
                : salesExecutiveQuery,
        'ADDED_ADMIN_TYPE':
            (staffType == null || staffType == 'Staff Type') ? null : staffType,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });
      if (fromPetBottle == "Yes") {
        filtersList.add('PET_BOTTLE_CUSTOMER:"YES"');
      }
      if (fromPetBottleFoc != null && fromPetBottleFoc != "") {
        if (fromPetBottleFoc == "All") {
          filtersList.add('PET_BOTTLE_FOC_COUNT > 0');
        }
      }

      /// ✅ FOC FILTER
      if (foc != null && foc != "FOC") {
        if (foc == "All") {
          filtersList.add('EXTRA_APPROVED_FOC_COUNT > 0');
        } else {
          filtersList.add('EXTRA_APPROVED_FOC_COUNT:"$foc"');
        }
      }

      /// ✅ MFOC FILTER
      if (mFoc != null && mFoc != "MFOC") {
        if (mFoc == "All") {
          filtersList.add('NUMBER_OF_MARKETING_FOC_BOTTLES > 0');
        } else {
          filtersList.add('NUMBER_OF_MARKETING_FOC_BOTTLES:"$mFoc"');
        }
      }
      if (fromDate != null && toDate != null) {
        final from = fromDate.millisecondsSinceEpoch;
        final to = toDate.millisecondsSinceEpoch;
        filtersList.add('ENQUIRY_DATE >= $from AND ENQUIRY_DATE <= $to');
      }
      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print(
            "⚠️ No filters and no queryText — skipping Enquiry Algolia request.");
        return [];
      }

      print("📌 Final Filters sent to Enquiry Algolia: $filters");

      //  Step 3: Build request
      final searchParams = SearchForHits(
        indexName: 'new enquiry reports filter base',
        query: queryText?.trim() ?? "",
        hitsPerPage: newEnquiryPageSize,
        page: page,
        filters: filters,
      );

      final response = await _enquiry.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;
      print(hits);
      print("sssssssssssssssssssssss");
      //  Step 4: Pagination meta
      newEnquiryDocCount = result['nbHits'] ?? hits.length;
      newEnquiryTotalPages = result['nbPages'] ?? 1;
      newEnquiryCurrentPageIndex = result['page'] ?? 0;

      //  Step 5: Map results safely
      return hits
          .map((hit) => NewEnquiryReportModel.fromMap(
              Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      print("Algolia Enquiry search error: $e\n$st");
      return [];
    }
  }

  void refreshNewEnquiryReport() {
    isPetBottleFilterClicked = false;
    selectedStaffTypeReport = "";
    selectedRegionForCustomerReport = '';
    selectedMFocForReport = 'MFOC';
    selectedFocForReport = 'FOC';
    _selectedRouteNoForReport = '';
    selectedValueforreport = '';
    selectedExecutive = '';
    selectedCustomerTypeForReport = '';
    fromEnquiryReportDate = null;
    toEnquiryReportDate = null;
    enquirySearchController.clear();
    newEnquiryReportList.clear();
    filterNewEnquiryReportList.clear();
    newEnquiryCurrentPageIndex = 0;
    newEnquiryTotalPages = 0;
    newEnquiryDocCount = 0;
    isUsingNewEnquiryAlgolia = false;
    notifyListeners();
  }

  Future<void> downloadFilteredNewEnquiryAsExcelWeb(
    List<NewEnquiryReportModel> enquiryList,
    DateTime? fromEnquiryReportDate,
    DateTime? toEnquiryReportDate,
  ) async {
    final csvBuffer = StringBuffer();

    // ---- TITLE ----
    csvBuffer.writeln('New Enquiries Report');

    // ---- DATE RANGE ----
    final dateRange =
        (fromEnquiryReportDate != null && toEnquiryReportDate != null)
            ? '${DateFormat('dd/MM/yyyy').format(fromEnquiryReportDate!)} - '
                '${DateFormat('dd/MM/yyyy').format(toEnquiryReportDate!)}'
            : '-';

    csvBuffer.writeln('Date Range: $dateRange');
    csvBuffer.writeln();

    // ---- HEADERS ----
    final headers = [
      'Region',
      'Route',
      'Date&Time',
      'Staff Type',
      'Staff Name',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
    ];

    csvBuffer.writeln(headers.join(','));

    // ---- ROWS ----
    for (var enquiry in enquiryList) {
      final row = [
        enquiry.region ?? '-',
        enquiry.route ?? '-',
        enquiry.dateTime != null
            ? DateFormat('dd/MM/yyyy hh:mm a').format(enquiry.dateTime!)
            : '',
        enquiry.staff ?? '-',
        enquiry.salesExecutive ?? '-',
        enquiry.customerType ?? '-',
        enquiry.customerName ?? '-',
        enquiry.customerId ?? '-',
        enquiry.phoneNumber ?? '-',
        enquiry.serviceDay.join(', '),
        enquiry.dsrBottles?.toString() ?? '-',
        enquiry.address ?? '-',
        enquiry.buildingName ?? '-',
        enquiry.buildingNumber ?? '-',
        enquiry.floor ?? '-',
        enquiry.roomNumber ?? '-',
      ];

      // Replace commas to avoid breaking CSV
      csvBuffer
          .writeln(row.map((e) => e.toString().replaceAll(',', ';')).join(','));
    }

    // ---- DOWNLOAD CSV FOR WEB ----
    try {
      if (kIsWeb) {
        final fileName =
            "new_enquiry_report_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.csv";

        // BOM for Excel
        final bom = [0xEF, 0xBB, 0xBF];
        final csvBytes = utf8.encode(csvBuffer.toString());
        final bytes = Uint8List.fromList([...bom, ...csvBytes]);

        final blob = html.Blob([bytes], "text/csv;charset=utf-8;");
        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error generating CSV: $e');
    }
  }

  ///shifted customers report
  TextEditingController shiftedCustomerSearchController =
      TextEditingController();
  List<ShiftedCustomerReportModel> shiftedCustomerReportList = [];
  List<ShiftedCustomerReportModel> filterShiftedCustomerReportList = [];
  int shiftedCustomerPageSize = 100;
  int shiftedCustomerCurrentPageIndex = 0;
  int shiftedCustomerTotalPages = 0;
  int shiftedCustomerDocCount = 0;
  bool isUsingShiftedCustomerAlgolia = false;
  bool isLoadingShiftedCustomer = false;

  static final SearchClient _shifted = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'a636b6e723c7180ead590d0fc1ef3bc9',
  );

  bool hasShiftedCustomerActiveFilters({
    String? queryText,
    String? regionQuery,
    String? callType,
    String? customerTypeQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      callType,
      customerTypeQuery,
      routeNumber,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  void _processFetchedDataForShiftedCustomer(
      List<ShiftedCustomerReportModel> results) {
    shiftedCustomerReportList = results;
    filterShiftedCustomerReportList =
        List<ShiftedCustomerReportModel>.from(results);
    notifyListeners();
  }

  void assignShiftedCustomerSerialNumbers(List<ShiftedCustomerReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }

  Future<void> fetchInitialShiftedCustomerReport({
    String? queryText,
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingShiftedCustomer = true;
    notifyListeners();

    try {
      final hasFilters = hasShiftedCustomerActiveFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        customerTypeQuery: customerTypeQuery,
        callType: "SHIFT_LOCATION",
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingShiftedCustomerAlgolia = false;
        shiftedCustomerReportList.clear();
        filterShiftedCustomerReportList.clear();
        shiftedCustomerCurrentPageIndex = 0;
        shiftedCustomerTotalPages = 0;
        shiftedCustomerDocCount = 0;
      } else {
        isUsingShiftedCustomerAlgolia = true;
        shiftedCustomerCurrentPageIndex = 0;

        final results = await searchShiftedCustomer(
          queryText: queryText,
          regionQuery: regionQuery,
          customerTypeQuery: customerTypeQuery,
          callType: "SHIFT_LOCATION",
          routeNumber: routeNumber,
          fromDate: fromDate,
          toDate: toDate,
          page: 0,
        );
        print(results);
        print("results");
        assignShiftedCustomerSerialNumbers(results,
            start:
                shiftedCustomerCurrentPageIndex * shiftedCustomerPageSize + 1);
        _processFetchedDataForShiftedCustomer(results);
      }
    } finally {
      isLoadingShiftedCustomer = false;
      notifyListeners();
    }
  }

  Future<void> fetchShiftedCustomerReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (!isUsingShiftedCustomerAlgolia) return;
    if (pageIndex < 0 || pageIndex >= shiftedCustomerTotalPages) return;

    isLoadingShiftedCustomer = true;
    notifyListeners();

    try {
      final results = await searchShiftedCustomer(
        callType: "SHIFT_LOCATION",
        page: pageIndex,
        queryText: queryText,
        routeNumber: routeNumber,
        regionQuery: regionQuery,
        customerTypeQuery: customerTypeQuery,
        fromDate: fromDate,
        toDate: toDate,
      );
      assignShiftedCustomerSerialNumbers(results,
          start: pageIndex * shiftedCustomerPageSize + 1);
      shiftedCustomerCurrentPageIndex = pageIndex;
      _processFetchedDataForShiftedCustomer(results);
    } finally {
      isLoadingShiftedCustomer = false;
      notifyListeners();
    }
  }

  Future<List<ShiftedCustomerReportModel>> searchShiftedCustomer({
    String? callType,
    String? queryText,
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      // Build a map of filters with non-null values
      final filterableFields = <String, dynamic?>{
        'CALL_TYPE': callType!,
        'CALLED_STATUS': "Completed",
        'REGION': (regionQuery != null && regionQuery != "Region")
            ? regionQuery
            : null,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery != null && customerTypeQuery != "Customer Type")
                ? customerTypeQuery
                : null,
        'ROUTE': (routeNumber != null &&
                routeNumber.trim().isNotEmpty &&
                routeNumber != "Route")
            ? routeNumber
            : null,
      };

      // Convert filters map to a list of strings
      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        final from = fromDate.millisecondsSinceEpoch;
        final to = toDate.millisecondsSinceEpoch;
        filtersList.add('CREATED_AT >= $from AND CREATED_AT <= $to');
      }
      final filters = filtersList.join(' AND ');

      if (filters.isEmpty && (queryText == null || queryText.trim().isEmpty)) {
        print(
            "⚠️ No filters and no queryText — skipping Algolia shifted customers request.");
        return [];
      }

      print("📌 Final Filters sent to shifted customers Algolia: $filters");

      // Send filters in searchParams
      final searchParams = SearchForHits(
        indexName: 'shifted customer report search',
        query: queryText?.trim() ?? "",
        hitsPerPage: shiftedCustomerPageSize,
        page: page,
        filters: filters, // ✅ filters enabled
      );

      final response = await _shifted.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      // Update pagination variables
      shiftedCustomerDocCount = result['nbHits'] ?? hits.length;
      shiftedCustomerTotalPages = result['nbPages'] ?? 1;
      shiftedCustomerCurrentPageIndex = result['page'] ?? 0;

      // Map hits to models
      return hits
          .map((hit) => ShiftedCustomerReportModel.fromMap(
              Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      print("❌ Algolia ShiftedCustomer search error: $e\n$st");
      return [];
    }
  }

  Future<void> downloadFilteredShiftedCustomerAsExcel(
    List<ShiftedCustomerReportModel> shiftedList,
    DateTime? fromDate,
    DateTime? toDate,
  ) async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    // Title
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Shifted Customer Report';

    // Date Range
    customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
            .value =
        'Date Range: ${fromDate != null && toDate != null ? '${DateFormat('dd/MM/yyyy').format(fromDate)} - ${DateFormat('dd/MM/yyyy').format(toDate)}' : '-'}';

    // Headers
    final headers = [
      'Region',
      'Route',
      'Date & Time',
      'Staff Type',
      'Staff Name',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Building Name',
      'Floor',
      'Room Number',
      'Shifted Region',
      'Shifted Route',
      'Shifted Address',
      'Shifted Building Name',
      'Shifted Building Number',
      'Shifted Floor',
      'Shifted Room Number',
    ];

    // Header Styling
    for (var i = 0; i < headers.length; i++) {
      final cell = customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3));
      cell.value = headers[i];
      cell.cellStyle = CellStyle(
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        backgroundColorHex: "#D9D9D9",
      );
      customSheet.setColAutoFit(i);
    }

    // Fill Data Rows
    var row = 4;
    for (var item in shiftedList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = item.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = item.route;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = DateFormat('dd/MM/yyyy hh:mm a').format(item.dateTime);
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = item.staff;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = item.salesExecutive;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = item.customerType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = item.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = item.customerId;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = item.phoneNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = item.serviceDay;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = item.dsrBottles.toString();
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = item.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = item.floor;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
          .value = item.roomNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
          .value = item.shiftedRegion;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
          .value = item.shiftedRoute;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
          .value = item.shiftedAddress;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row))
          .value = item.shiftedBuildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 18, rowIndex: row))
          .value = item.shiftedBuildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 19, rowIndex: row))
          .value = item.shiftedFloor;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 20, rowIndex: row))
          .value = item.shiftedRoomNumber;

      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final fileName =
            "shifted_customer_report_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.xlsx";
        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('❌ Error generating Excel: $e');
    }
  }

  void refreshShiftedCustomerReport() {
    selectedRegionForCustomerReport = '';
    _selectedRouteNoForReport = '';
    selectedCustomerTypeForReport = '';
    fromEnquiryReportDate = null;
    toEnquiryReportDate = null;
    shiftedCustomerSearchController.clear();
    shiftedCustomerReportList.clear();
    filterShiftedCustomerReportList.clear();
    shiftedCustomerCurrentPageIndex = 0;
    shiftedCustomerTotalPages = 0;
    shiftedCustomerDocCount = 0;
    isUsingShiftedCustomerAlgolia = false;
    notifyListeners();
  }

  void refreshCouponRedemptionReport(ReportsProvider adminPro) {
    selectedRegionForCustomerReport = '';
    _selectedRouteNoForReport = '';
    selectedCustomerTypeForReport = '';
    fromEnquiryReportDate = null;
    toEnquiryReportDate = null;
    adminPro.couponRedemptionReportSearchQuery.clear();
    adminPro.couponRedemptionReportList.clear();
    adminPro.filterCouponRedemptionReportList.clear();
    adminPro.couponRedemptionReportCurrentPageIndex = 0;
    adminPro.couponRedemptionReportTotalPages = 0;
    adminPro.couponRedemptionReportDocCount = 0;
    adminPro.isUsingAlgoliaForCouponRedemptionReport = false;
    notifyListeners();
  }

  ///daily sales report

  Future<RegionDeliverySummary> fetchRegionDeliveriesCount(
    String regionId,
    String regionName,
    DateTime selectedDate,
  ) async {
    int totalPhoneOrders = 0;
    int completedBottles = 0;
    int cancelledBottles = 0;

    try {
      final startOfDay = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
      );

      final endOfDay = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
        23,
        59,
        59,
      );

      final results = await Future.wait([
        ///  FILLED
        FirebaseFirestore.instance
            .collection("BILLS")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("REGION_ID", isEqualTo: regionId)
            .aggregate(
              sum('FILLED_FIVE_GALLON_BOTTLE'),
            )
            .get(),

        /// FOC
        FirebaseFirestore.instance
            .collection("BILLS")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("REGION_ID", isEqualTo: regionId)
            .aggregate(
              sum('FOC_BOTTLES'),
            )
            .get(),

        /// CANCELLED
        FirebaseFirestore.instance
            .collection("BILLS")
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
            .where("STATUS", isEqualTo: "CANCELLED")
            .where("REGION_ID", isEqualTo: regionId)
            .aggregate(
              sum('DSR_BOTTLES'),
            )
            .get(),

        ///  PHONE ORDERS
        FirebaseFirestore.instance
            .collection("PHONE_ORDERS")
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
            .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
            .where("REGION_ID", isEqualTo: regionId)
            .count()
            .get(),
      ]);

      /// -------- SAFE EXTRACTION --------
      final filledAgg = results[0] as AggregateQuerySnapshot;
      final focAgg = results[1] as AggregateQuerySnapshot;
      final cancelledAgg = results[2] as AggregateQuerySnapshot;
      final phoneAgg = results[3] as AggregateQuerySnapshot;

      final filled =
          (filledAgg.getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0) as num;

      final foc = (focAgg.getSum('FOC_BOTTLES') ?? 0) as num;

      completedBottles = filled.toInt() + foc.toInt();

      cancelledBottles =
          ((cancelledAgg.getSum('DSR_BOTTLES') ?? 0) as num).toInt();

      totalPhoneOrders = phoneAgg.count ?? 0;

      print(
        "$regionName → "
        "Completed=$completedBottles "
        "(Filled=$filled, FOC=$foc), "
        "Cancelled=$cancelledBottles, "
        "PhoneOrders=$totalPhoneOrders",
      );
    } catch (e, st) {
      print("❌ Error fetching region deliveries for $regionName: $e");
      print(st);
    }

    return RegionDeliverySummary(
      regionId: regionId,
      regionName: regionName,
      totalPhoneOrders: totalPhoneOrders,
      completedBottles: completedBottles,
      cancelledBottles: cancelledBottles,
    );
  }

  List<RegionDeliverySummary> allRegionDeliverySummaries = [];
  bool isLoadingRegionsDeliveries = false;
  Future<void> fetchAllRegionsDeliveriesCount(DateTime selectedDate) async {
    if (isLoadingRegionsDeliveries) return;
    isLoadingRegionsDeliveries = true;
    notifyListeners();

    allRegionDeliverySummaries.clear();
    try {
      QuerySnapshot regionSnapshot = await db.collection("REGIONS").get();

      for (var regionDoc in regionSnapshot.docs) {
        Map<String, dynamic> regionData =
            regionDoc.data() as Map<String, dynamic>;
        String regionId = regionDoc.id;
        String regionName = regionData["REGION_NAME"] ?? "Unknown";

        final summary = await fetchRegionDeliveriesCount(
            regionId, regionName, selectedDate);
        allRegionDeliverySummaries.add(summary);
      }

      print("✅ All region summaries fetched successfully.");
    } catch (e, st) {
      print("❌ Error fetching all region summaries: $e");
      print(st);
    }
    isLoadingRegionsDeliveries = false;
    notifyListeners();
  }

  DateTime selectDailySalesReportDate = DateTime.now();
  DateTime get selectedDailySalesReportDate => selectDailySalesReportDate;
  Future<void> selectDailySalesReportDateWiseFilter(
      BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectDailySalesReportDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      selectDailySalesReportDate = pickedDate;
      notifyListeners();
      await fetchAllRegionsDeliveriesCount(selectDailySalesReportDate);
    }
  }

  bool isDownloadingDailySales = false;

  Future<void> downloadFilteredDailySalesReportAsExcel(
    List<RegionDeliverySummary> enquiryList,
    DateTime? selectedDate,
  ) async {
    if (isDownloadingDailySales) {
      print('⚠️ Download already in progress');
      return;
    }

    isDownloadingDailySales = true;

    try {
      final csvBuffer = StringBuffer();

      // Report Title
      csvBuffer.writeln('Daily Sales Report');
      csvBuffer.writeln();

      // Date Range
      final dateRange = selectedDate != null
          ? DateFormat('dd/MM/yyyy').format(selectedDate)
          : '-';
      csvBuffer.writeln('Date Range: $dateRange');
      csvBuffer.writeln();

      // Headers
      csvBuffer.writeln('Region,Sold Bottles,Cancelled Bottles,Phone Orders');

      // Data rows
      for (var enquiry in enquiryList) {
        final region = (enquiry.regionName ?? '-').replaceAll(',', ';');
        final soldBottles = enquiry.completedBottles ?? 0;
        final cancelledBottles = enquiry.cancelledBottles ?? 0;
        final phoneOrders = enquiry.totalPhoneOrders ?? 0;

        csvBuffer
            .writeln('$region,$soldBottles,$cancelledBottles,$phoneOrders');
      }

      // ❌ Summary section removed completely ❌

      if (kIsWeb) {
        final fileName =
            "daily_sales_report_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.csv";

        final bom = [0xEF, 0xBB, 0xBF];
        final csvBytes = utf8.encode(csvBuffer.toString());
        final bytes = Uint8List.fromList([...bom, ...csvBytes]);

        final blob = html.Blob([bytes], 'text/csv;charset=utf-8;');
        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..style.display = 'none';

        html.document.body?.append(anchor);
        anchor.click();

        await Future.delayed(const Duration(milliseconds: 100));
        anchor.remove();
        html.Url.revokeObjectUrl(url);

        print('✅ CSV downloaded successfully: $fileName');
      } else {
        print('⚠️ CSV download is only supported on web platform');
      }
    } catch (e) {
      print('❌ Error generating CSV: $e');
    } finally {
      await Future.delayed(const Duration(milliseconds: 500));
      isDownloadingDailySales = false;
    }
  }

  ///bulk change section
  String _searchQuery = '';
  String get searchQuery => _searchQuery;
  void selectRegion(String region) {
    _selectedRegion = region;
    notifyListeners();
  }

  void updateSearch(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }

  // void _applyFilters() {
  //   _filteredItems = _allItems.where((item) {
  //     final matchesRegion =
  //         _selectedRegion == 'All' || item.fromRegion == _selectedRegion;
  //     final matchesSearch = _searchQuery.isEmpty ||
  //         item!.fromRegion.toLowerCase().contains(_searchQuery) ||
  //         item.route.toLowerCase().contains(_searchQuery);
  //     return matchesRegion && matchesSearch;
  //   }).toList();
  //   notifyListeners();
  // }

  // void performBulkChange() {
  //   // Mock function for "Change" button
  //   debugPrint('Bulk Change triggered for ${_filteredItems.length} items.');
  // }
  // Dropdown selected values
  String selectedRegionFrom = '107';
  String selectedRouteFrom = '107';
  String selectedLocationFrom = '';
  String selectedSalesmanFrom = 'Rashid';
  String selectedBuildingFrom = '';
  String selectedServiceDayFrom = 'Monday';
  String selectedCustomerStatusFrom = '';
  String selectedCustomerCategoryFrom = '';
  String selectedVatCategoryFrom = '';

  String selectedRegionTo = '';
  String selectedRouteTo = '';
  String selectedLocationTo = '';
  Map<String, String>? selectedSalesExecutiveTo;
  Map<String, String>? selectedSalesMansTo;
  String selectedBuildingTo = '';
  String selectedServiceDayTo = 'Monday';
  String selectedCustomerStatusTo = '';
  String selectedCustomerCategoryTo = '';
  String selectedVatCategoryTo = '';

  List<LocationsModel> locationDetailsListTo = [];
  List<String> buildingListTo = [];
  List<Map<String, String>> salesExecutivesTo = [];
  List<Map<String, String>> salesManTo = [];

  List<String> serviceDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Saturday',
    'Sunday'
  ];

  // Update dropdown selections
  void selectValue(String field, String value) {
    switch (field) {
      case 'regionFrom':
        selectedRegionForCustomerReport = value;
        fetchAndAddSalesExecutiveNames();
        fetchAndAddSalesManNames();
        break;
      case 'routeFrom':
        _selectedRouteNoForReport = value;
        selectedLocationFrom = '';
        selectedBuildingFrom = '';
        selectedSalesExecutive = null;
        selectedSalesMans = null;
        String regId = '';
        try {
          regId = allRegionsList
              .firstWhere(
                  (e) => e.regionName == selectedRegionForCustomerReport)
              .regionID;
        } catch (_) {}
        fetchBuildingList(regId, _selectedRouteNoForReport);
        loadLocationsForRoute(_selectedRouteNoForReport);
        fetchAndAddSalesExecutiveNames();
        fetchAndAddSalesManNames();
        break;
      case 'serviceDayFrom':
        selectedServiceDayFrom = value;
        break;

      case 'buildingFrom':
        selectedBuildingFrom = value;
        break;
      case 'locationFrom':
        selectedLocationFrom = value;
        break;
      case 'fromCustomerStatus':
        selectedCustomerStatusFrom=value;
      case 'fromCustomerCategory':
        selectedCustomerCategoryFrom=value;
      case 'fromVatCategory':
        selectedVatCategoryFrom=value;
      case 'regionTo':
        selectedRegionTo = value;
        selectedRouteTo = '';
        selectedLocationTo = '';
        selectedBuildingTo = '';
        selectedSalesExecutiveTo = null;
        selectedSalesMansTo = null;
        fetchAndAddSalesExecutiveNamesTo();
        fetchAndAddSalesManNamesTo();
        break;
      case 'routeTo':
        selectedRouteTo = value;
        selectedLocationTo = '';
        selectedBuildingTo = '';
        selectedSalesExecutiveTo = null;
        selectedSalesMansTo = null;
        String regId = '';
        try {
          regId = allRegionsList
              .firstWhere((e) => e.regionName == selectedRegionTo)
              .regionID;
        } catch (_) {}
        fetchBuildingListTo(regId, selectedRouteTo);
        loadLocationsForRouteTo(selectedRouteTo);
        fetchAndAddSalesExecutiveNamesTo();
        fetchAndAddSalesManNamesTo();
        break;
      case 'serviceDayTo':
        selectedServiceDayTo = value;
        break;
      case 'locationTo':
        selectedLocationTo = value;
        break;
      case 'buildingTo':
        selectedBuildingTo = value;
        break;
      case 'salesExecutiveTo':
        // Handle Map if value is passed as JSON string or handle via setSelectedSalesExecutiveTo
        break;
      case 'salesmanTo':
        // Handle Map if value is passed as JSON string or handle via setSelectedSalesManTo
        break;
      case 'toCustomerStatus':
        selectedCustomerStatusTo=value;
      case 'toCustomerCategory':
        selectedCustomerCategoryTo=value;
      case 'toVatCategory':
        selectedVatCategoryTo=value;
    }
    notifyListeners();
  }

  void refreshChangeScreenFilters() {
    selectedRegionForCustomerReport = 'Region'; // default
    _selectedRouteNoForReport = '';
    selectedLocationFrom = '';
    selectedSalesExecutive = null;
    selectedSalesMans = null;
    selectedBuildingFrom = '';
    selectedVatCategoryFrom='';
    selectedCustomerCategoryFrom='';
    selectedServiceDayFrom = 'Monday';
    selectedCustomerStatusFrom='';
    bulkFromPriceCtlr.clear();
    buildingList.clear();
    locationDetailsList.clear();

    salesExecutives.clear();
    salesMan.clear();

    filterCustomersReportList.clear();
    customersDocCount = 0;
    customersCurrentPageIndex = 0;
    notifyListeners();
  }

  void clearAllChangeScreenFilters() {
    selectedRegionForCustomerReport = 'Region'; // default
    _selectedRouteNoForReport = '';
    selectedLocationFrom = '';
    selectedSalesExecutive = null;
    selectedSalesMans = null;
    selectedBuildingFrom = '';
    selectedServiceDayFrom = 'Monday';
    selectedCustomerStatusFrom='';
    selectedCustomerStatusTo='';
    selectedVatCategoryFrom='';
    selectedCustomerCategoryFrom='';
    bulkFromPriceCtlr.clear();
    bulkToPriceCtlr.clear();

    selectedRegionTo = 'Region';
    selectedRouteTo = '';
    selectedLocationTo = '';
    selectedSalesExecutiveTo = null;
    selectedSalesMansTo = null;
    selectedBuildingTo = '';
    selectedServiceDayTo = 'Monday';
    selectedVatCategoryTo='';
    selectedCustomerCategoryTo='';

    buildingList.clear();
    locationDetailsList.clear();
    salesExecutives.clear();
    salesMan.clear();

    buildingListTo.clear();
    locationDetailsListTo.clear();
    salesExecutivesTo.clear();
    salesManTo.clear();

    filterCustomersReportList.clear();
    customersDocCount = 0;
    customersCurrentPageIndex = 0;

    notifyListeners();
  }

  //bulk change function
  Future<void> changeCustomers({
    String? fromRegion,
    String? fromRoute,
    String? fromLocation,
    String? fromBuilding,
    String? fromServiceDay,
    String? fromSalesExecutive,
    String? fromSalesMan,
    String? fromCustomerStatus,
    String? fromCustomerPrice,
    String? fromCustomerCategory,
    String? fromVatCategory,
    String? toRegion,
    String? toRoute,
    String? toLocation,
    String? toBuilding,
    String? toServiceDay,
    String? toSalesExecutive,
    String? toSalesMan,
    String? toCustomerPrice,
    String? toCustomerStatus,
    String? toCustomerCategory,
    String? toVatCategory,
    required String addedByName,
    required String addedByPhone,
    required BuildContext context,
  }) async {
    try {
      isUpdatingBulkChange = true;
      notifyListeners();
      if (filterCustomersReportList.isEmpty) {
        print("⚠️ No customers to change.");
        return;
      }

      //  Validation — if Region selected, Route is required
      bool isRegionSelected =
          toRegion != null && toRegion.isNotEmpty && toRegion != 'Region';
      bool isRouteSelected =
          toRoute != null && toRoute.isNotEmpty && toRoute != 'Route';

      if (isRegionSelected && !isRouteSelected) {
        throw Exception("Please select Route along with Region.");
      }

      print(
          "🟡 Bulk changing ${filterCustomersReportList.length} customers...");

      final batch = db.batch();
      final now = DateTime.now();
      final bulkChangeId = DateTime.now().millisecondsSinceEpoch.toString();

      // Prepare bulk change summary
      final Map<String, dynamic> bulkChangeSummary = {
        'BULK_CHANGE_ID': bulkChangeId,
        'ADDED_BY_NAME': addedByName,
        'ADDED_BY_PHONE': addedByPhone,
        'ADDED_TIME': now.millisecondsSinceEpoch,

        // FROM
        'from': {
          'REGION': (fromRegion == null || fromRegion == 'Region' || fromRegion.isEmpty) ? '' : fromRegion,
          'ROUTE': fromRoute ?? '',
          'LOCATION': fromLocation ?? '',
          'BUILDING': fromBuilding ?? '',
          'DELIVERY_DAY': [fromServiceDay ?? ''],
          'SALES_EXECUTIVE': fromSalesExecutive ?? '',
          'SALES_MAN': fromSalesMan ?? '',
          'CUSTOMER_PRICE': double.tryParse(fromCustomerPrice ?? '') ,
          'CUSTOMER_STATUS':fromCustomerStatus??"",
          'CUSTOMER_VAT_CATEGORY':fromVatCategory??'',
          'CUSTOMER_CATEGORY':fromCustomerCategory??"",
        },

        // TO
        'to': {
          'REGION': (fromRegion == null || fromRegion == 'Region' || fromRegion.isEmpty) ? '' : fromRegion,
          'ROUTE': toRoute ?? '',
          'LOCATION': toLocation ?? '',
          'BUILDING': toBuilding ?? '',
          'DELIVERY_DAY': [toServiceDay ?? ''],
          'SALES_EXECUTIVE': toSalesExecutive ?? '',
          'SALES_MAN': toSalesMan ?? '',
          'CUSTOMER_PRICE': double.tryParse(toCustomerPrice ?? ''),
          'CUSTOMER_STATUS':toCustomerStatus??"",
          'CUSTOMER_VAT_CATEGORY':toVatCategory??'',
          'CUSTOMER_CATEGORY':toCustomerCategory??"",
        },

        'CHANGED_CUSTOMERS': filterCustomersReportList.length,
        'CHANGED_DATE': now.millisecondsSinceEpoch,
      };

      // Loop through each selected customer
      for (var customer in filterCustomersReportList) {
        final docRef = db.collection('CUSTOMERS').doc(customer.customerId);
        final updateData = <String, dynamic>{};

        if (toRegion != null &&
            toRegion.isNotEmpty &&
            toRegion != "Region") {
          updateData['REGION'] = toRegion;
          customer.region = toRegion;
        }
        if (toCustomerStatus?.isNotEmpty ?? false) {
          updateData['CUSTOMER_STATUS'] = toCustomerStatus;
          customer.customerStatus = toCustomerStatus!;
        }
        if (toRoute?.isNotEmpty ?? false) {
          updateData['ROUTE_NUMBER'] = toRoute;
          customer.route = toRoute!;
        }
        if (toLocation?.isNotEmpty ?? false) {
          updateData['LOCATION'] = toLocation;
          customer.location = toLocation!;
        }
        if (toCustomerCategory?.isNotEmpty ?? false) {
          updateData['CUSTOMER_CATEGORY'] = toCustomerCategory;
          customer.customerCategory = toCustomerCategory!;
        }
        if (toVatCategory?.isNotEmpty ?? false) {
          updateData['CUSTOMER_TAX_CATEGORY'] = toVatCategory;
          customer.taxCategory = toVatCategory!;
        }
        if (toBuilding?.isNotEmpty ?? false) {
          updateData['BUILDING_NAME'] = toBuilding;
          customer.buildingName = toBuilding!;
        }
        if (toServiceDay?.isNotEmpty ?? false) {
          updateData['DELIVERY_DAY'] = [toServiceDay];
          customer.serviceDay = [toServiceDay!];
        }
        if (toCustomerPrice?.trim().isNotEmpty ?? false) {
          final parsedPrice = double.tryParse(toCustomerPrice ?? '');

          if (parsedPrice != null) {
            updateData['CUSTOMER_PRICE'] = parsedPrice;
            customer.customerPrice = parsedPrice;
          }
        }

        if (toSalesMan?.isNotEmpty ?? false) {
          updateData['ADDED_BY_NAME'] = toSalesMan;
          customer.salesman = toSalesMan!;
          customer.salesexecutive = toSalesMan;
        } else if (toSalesExecutive?.isNotEmpty ?? false) {
          updateData['ADDED_BY_NAME'] = toSalesExecutive;
          customer.salesexecutive = toSalesExecutive!;
          customer.salesman = toSalesExecutive;
        }

        if (updateData.isEmpty) continue;
        updateData['UPDATED_DATE'] = now.millisecondsSinceEpoch;

        // 🔥 Database Update for Customer

        batch.set(docRef, updateData, SetOptions(merge: true));

        // 🔥 Change History Record
        final subRef = docRef.collection('CHANGE_HISTORY').doc();
        batch.set(subRef, {
          'CHANGE_ID': subRef.id,
          'BULK_CHANGE_ID': bulkChangeId,
          'ADDED_BY_NAME': addedByName,
          'ADDED_TIME': now.millisecondsSinceEpoch,
          "FROM": "BULK_CHANGE",
          'from': {
            'REGION': (fromRegion == null || fromRegion == 'Region' || fromRegion.isEmpty) ? '' : fromRegion,
            'ROUTE': fromRoute ?? '',
            'LOCATION': fromLocation ?? '',
            'BUILDING': fromBuilding ?? '',
            'DELIVERY_DAY': [fromServiceDay ?? ''],
            'SALES_EXECUTIVE': fromSalesExecutive ?? '',
            'SALES_MAN': fromSalesMan ?? '',
            'CUSTOMER_PRICE': double.tryParse(fromCustomerPrice ?? ''),
            'CUSTOMER_STATUS':fromCustomerStatus??"",
            'CUSTOMER_VAT_CATEGORY':fromVatCategory??'',
            'CUSTOMER_CATEGORY':fromCustomerCategory??"",
          },
          'to': {
            'REGION': (fromRegion == null || fromRegion == 'Region' || fromRegion.isEmpty) ? '' : fromRegion,
            'ROUTE': toRoute ?? '',
            'LOCATION': toLocation ?? '',
            'BUILDING': toBuilding ?? '',
            'DELIVERY_DAY': [toServiceDay ?? ''],
            'SALES_EXECUTIVE': toSalesExecutive ?? '',
            'SALES_MAN': toSalesMan ?? '',
            'CUSTOMER_PRICE': double.tryParse(toCustomerPrice ?? ''),
            'CUSTOMER_STATUS':toCustomerStatus??"",
            'CUSTOMER_VAT_CATEGORY':toVatCategory??'',
            'CUSTOMER_CATEGORY':toCustomerCategory??"",
          },
        });
      }

      batch.set(
          db.collection('BULK_CHANGE').doc(bulkChangeId), bulkChangeSummary);
      await batch.commit();

      // ✅ Local State Update for Bulk Change List
      final newBulkChange = BulkChangeModel.fromMap(bulkChangeSummary);
      bulkChangeList.insert(0, newBulkChange);

      print("✅ Bulk change completed & recorded successfully.");

      notifyListeners();
      await fetchInitialCustomersReport();
      clearAllChangeScreenFilters();
      back(context);
    } catch (e, st) {
      print("❌ Error while changing customers: $e\n$st");
    } finally {
      isUpdatingBulkChange = false;
      notifyListeners();
    }
  }
  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }
  ///fetch change customers

  bool hasChangeCustomerFilters({
    String? regionQuery,
    String? salesExecutiveQuery,
    String? salesManQuery,
    String? serviceDayQuery,
    String? routeNumber,
    String? building,
    String? location,
    String? customerPrice,
    String? customerStatus,
    String? customerCategory,
    String? customerVatCategory,
  }) {
    return [
      regionQuery,
      salesExecutiveQuery,
      salesManQuery,
      serviceDayQuery,
      routeNumber,
      building,
      location,
      customerPrice,
      customerStatus,
      customerCategory,
      customerVatCategory,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  void assignChangeCustomerSerialNumbers(List<CustomerReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }

  Future<void> fetchInitialChangedCustomersReport({
    String? regionQuery,
    String? salesExecutiveQuery,
    String? salesManQuery,
    String? serviceDayQuery,
    String? routeNumber,
    String? building,
    String? location,
    String? customerPrice,
    String? customerStatus,
    String? customerCategory,
    String? customerVatCategory,
  }) async {
    isLoadingCustomers = true;
    notifyListeners();

    try {
      final hasFilters = hasChangeCustomerFilters(
          regionQuery: regionQuery,
          salesExecutiveQuery: salesExecutiveQuery,
          serviceDayQuery: serviceDayQuery,
          routeNumber: routeNumber,
          building: building,
          location: location,
          salesManQuery: salesManQuery,
        customerPrice:customerPrice,
        customerStatus: customerStatus,
        customerVatCategory: customerVatCategory,
        customerCategory: customerCategory,
          );
      if (!hasFilters) {
        isUsingAlgolia = false;
        customersReportList.clear();
        filterCustomersReportList.clear();
        customersCurrentPageIndex = 0;
        customersTotalPages = 0;
        customersDocCount = 0;
      } else {
        isUsingAlgolia = true;
        customersCurrentPageIndex = 0;

        final results = await searchAllCustomers(
          regionQuery: regionQuery,
          salesExecutiveQuery: salesExecutiveQuery,
          serviceDayQuery: serviceDayQuery,
          routeNumber: routeNumber,
          building: building,
          location: location,
          salesManQuery: salesManQuery,
          customerPrice:customerPrice,
          customerStatus: customerStatus,
          customerCategory: customerCategory,
          customerVatCategory: customerVatCategory,
          page: 0,
        );
        assignChangeCustomerSerialNumbers(results,
            start: customersCurrentPageIndex * customersPageSize + 1);
        _processFetchedDataForCustomers(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialChangeCustomersReport: $e\n$st");
    } finally {
      isLoadingCustomers = false;
      notifyListeners();
    }
  }

  Future<void> fetchChangeCustomersReportAtPage(
    int pageIndex, {
    String? regionQuery,
    String? salesExecutiveQuery,
    String? salesManQuery,
    String? serviceDayQuery,
    String? routeNumber,
    String? building,
    String? location,
  }) async {
    if (!isUsingAlgolia) return;
    if (pageIndex < 0 || pageIndex >= customersTotalPages) return;

    isLoadingCustomers = true;
    notifyListeners();

    try {
      final results = await searchAllCustomers(
        regionQuery: regionQuery,
        salesExecutiveQuery: salesExecutiveQuery,
        serviceDayQuery: serviceDayQuery,
        routeNumber: routeNumber,
        building: building,
        location: location,
        salesManQuery: salesManQuery,
        page: pageIndex,
      );
      assignChangeCustomerSerialNumbers(
        results,
        start: pageIndex * customersPageSize + 1,
      );
      customersCurrentPageIndex = pageIndex;

      _processFetchedDataForCustomers(results);
    } catch (e) {
      print("Error fetching change Algolia page $pageIndex: $e");
    } finally {
      isLoadingCustomers = false;
      notifyListeners();
    }
  }

  ///fetch bulk change
  Future<List<BulkChangeModel>> fetchBulkChanges(
      {required String region}) async {
    try {
      Query query = FirebaseFirestore.instance.collection('BULK_CHANGE');

      // ✅ Region filter — only if not "All"
      if (region != 'All') {
        query = query.where('from.REGION', isEqualTo: region);
      }

      // Sort latest first
      query = query.orderBy('CHANGED_DATE', descending: true);

      final snapshot = await query.get();

      List<BulkChangeModel> list = snapshot.docs
          .map((doc) =>
              BulkChangeModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      debugPrint(
          "✅ Fetched ${list.length} bulk change records for region: $region");
      return list;
    } catch (e, st) {
      debugPrint("❌ Error fetching bulk changes: $e\n$st");
      return [];
    }
  }

  List<BulkChangeModel> bulkChangeList = [];
  bool isLoadingBulkChangeReport = false;

  Future<void> fetchBulkChangeReport(String selectedRegion) async {
    isLoadingBulkChangeReport = true;
    notifyListeners();
    bulkChangeList = await fetchBulkChanges(region: selectedRegion);
    isLoadingBulkChangeReport = false;
    notifyListeners();
  }

  ///fetch customer details report
  Future<void> fetchInitialCustomersDetailsReport({
    String? fromPetBottle,
    String? regionQuery,
    String? routeNumber,
    String? customerTypeQuery,
    String? queryText,
    String? foc,
    String? mFoc,
    String? status,
  }) async {
    isLoadingCustomers = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveDetailsFilters(
        regionQuery: regionQuery,
        queryText: queryText,
        routeNumber: routeNumber,
        customerTypeQuery: customerTypeQuery,
        mFoc: mFoc,
        foc: foc,
        status: status,
      );

      // if (!hasFilters) {
      //   isUsingAlgolia = false;
      //   customersReportList.clear();
      //   filterCustomersReportList.clear();
      //   customersCurrentPageIndex = 0;
      //   customersTotalPages = 0;
      //   customersDocCount = 0;
      // } else {
      isUsingAlgolia = true;
      customersCurrentPageIndex = 0;

      final results = await searchAllCustomers(
        fromPetBottle: fromPetBottle,
        regionQuery: regionQuery,
        routeNumber: routeNumber,
        customerTypeQuery: customerTypeQuery,
        queryText: queryText,
        mFoc: mFoc,
        foc: foc,
        statusQuery: status,
        page: 0,
      );
      print(results);
      print("results");
      assignSerialNumbers(results,
          start: customersCurrentPageIndex * customersPageSize + 1);
      _processFetchedDataForCustomers(results);
      // }
    } catch (e, st) {
      print("Error in fetchInitialCustomersReport: $e\n$st");
    } finally {
      isLoadingCustomers = false;
      notifyListeners();
    }
  }

  Future<void> fetchCustomersDetailsAtPage(
    int pageIndex, {
    String? fromPetBottle,
    String? regionQuery,
    String? routeNumber,
    String? customerTypeQuery,
    String? queryText,
    String? foc,
    String? mFoc,
    String? status,
  }) async {
    if (!isUsingAlgolia) return;
    if (pageIndex < 0 || pageIndex >= customersTotalPages) return;

    isLoadingCustomers = true;
    notifyListeners();

    try {
      // if (isPetBottleFilterClicked) {
      //   // Local pagination for pet bottle customers
      //   int start = pageIndex * customersPageSize;
      //   int end = (pageIndex + 1) * customersPageSize;
      //   if (end > fullPetBottleCustomersReportList.length) {
      //     end = fullPetBottleCustomersReportList.length;
      //   }
      //
      //   final results = fullPetBottleCustomersReportList.sublist(start, end);
      //   assignSerialNumbers(
      //     results,
      //     start: pageIndex * customersPageSize + 1,
      //   );
      //   customersCurrentPageIndex = pageIndex;
      //   _processFetchedDataForCustomers(results);
      // } else {
      // Normal Algolia pagination
      final results = await searchAllCustomers(
        fromPetBottle: fromPetBottle,
        page: pageIndex,
        regionQuery: regionQuery,
        routeNumber: routeNumber,
        customerTypeQuery: customerTypeQuery,
        queryText: queryText,
        mFoc: mFoc,
        foc: foc,
        statusQuery: status,
      );
      assignSerialNumbers(results, start: pageIndex * customersPageSize + 1);
      customersCurrentPageIndex = pageIndex;

      _processFetchedDataForCustomers(results);
      // }
    } catch (e) {
      print("Error fetching Algolia page $pageIndex: $e");
    } finally {
      isLoadingCustomers = false;
      notifyListeners();
    }
  }

  bool hasActiveDetailsFilters({
    String? regionQuery,
    String? queryText,
    String? routeNumber,
    String? customerTypeQuery,
    String? foc,
    String? mFoc,
    String? status,
  }) {
    return [
      regionQuery,
      queryText,
      routeNumber,
      customerTypeQuery,
      foc,
      mFoc,
      status
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  // -----------------------------------------------------------------------------
  // UPDATED CUSTOMERS SECTION
  // -----------------------------------------------------------------------------

  bool isLoadingUpdatedCustomers = false;
  List<CustomerReportModel> updatedCustomersReportList = [];

  // Pagination & Counts
  int updatedCustomersPageSize = 10;
  int updatedCustomersCurrentPageIndex = 0;
  int updatedCustomersTotalPages = 0;
  int updatedCustomersDocCount = 0;

  // Filter Selections
  String _selectedCityForUpdate = 'All';
  String get selectedCityForUpdate => _selectedCityForUpdate;

  String _selectedRouteNoForUpdate = 'Route';
  String get selectedRouteNoForUpdate => _selectedRouteNoForUpdate;

  String _selectedCustomerTypeForUpdate = 'Customer Type';
  String get selectedCustomerTypeForUpdate => _selectedCustomerTypeForUpdate;

  TextEditingController searchUpdatedCustomerController =
      TextEditingController();

  void setSelectedCityForUpdate(String val) {
    _selectedCityForUpdate = val;
    notifyListeners();
  }

  void setSelectedRouteForUpdate(String val) {
    _selectedRouteNoForUpdate = val;
    notifyListeners();
  }

  void setSelectedCustomerTypeForUpdate(String val) {
    _selectedCustomerTypeForUpdate = val;
    notifyListeners();
  }

  Future<void> refreshUpdatedCustomerReport() async {
    updatedCustomersReportList.clear();
    updatedCustomersDocCount = 0;
    updatedCustomersCurrentPageIndex = 0;
    searchUpdatedCustomerController.clear();
    _selectedCityForUpdate = 'All';
    _selectedRouteNoForUpdate = 'Route';
    _selectedCustomerTypeForUpdate = 'Customer Type';
    _lastUpdatedCustomerDoc = null;

    await fetchInitialUpdatedCustomersReport();
  }

  /// Initial Fetch
  Future<void> fetchInitialUpdatedCustomersReport({
    String? regionQuery,
    String? routeNumber,
    String? customerTypeQuery,
    String? queryText,
  }) async {
    isLoadingUpdatedCustomers = true;
    notifyListeners();

    try {
      updatedCustomersCurrentPageIndex = 0;

      final results = await searchAllUpdatedCustomers(
        regionQuery: regionQuery,
        routeNumber: routeNumber,
        customerTypeQuery: customerTypeQuery,
        queryText: queryText,
        page: 0,
        pageSize: updatedCustomersPageSize,
      );

      updatedCustomersReportList = results;
    } catch (e, st) {
      print("Error in fetchInitialUpdatedCustomersReport: $e\n$st");
    } finally {
      isLoadingUpdatedCustomers = false;
      notifyListeners();
    }
  }

  /// Fetch specific page
  Future<void> fetchUpdatedCustomersDetailsAtPage(
    int pageIndex, {
    String? regionQuery,
    String? routeNumber,
    String? customerTypeQuery,
    String? queryText,
  }) async {
    if (pageIndex < 0) return;
    // For Firestore pagination without total count, we might not strictly check upper bound
    // unless we know total pages/docs. We update doc count during fetch.

    isLoadingUpdatedCustomers = true;
    notifyListeners();

    try {
      final results = await searchAllUpdatedCustomers(
        page: pageIndex,
        pageSize: updatedCustomersPageSize,
        regionQuery: regionQuery,
        routeNumber: routeNumber,
        customerTypeQuery: customerTypeQuery,
        queryText: queryText,
      );

      updatedCustomersReportList = results;
      updatedCustomersCurrentPageIndex = pageIndex;
    } catch (e) {
      print("Error fetching Updated Customers page $pageIndex: $e");
    } finally {
      isLoadingUpdatedCustomers = false;
      notifyListeners();
    }
  }

  /// The main query method for UPDATED_CUSTOMERS
  Future<List<CustomerReportModel>> searchAllUpdatedCustomers({
    String? regionQuery,
    String? routeNumber,
    String? customerTypeQuery,
    String? queryText,
    int page = 0,
    int pageSize = 10,
  }) async {
    try {
      Query query = db.collection('UPDATE_AGREEMENTS');

      // 1. apply filters
      if (regionQuery != null &&
          regionQuery != "All" &&
          regionQuery != "Region") {
        query = query.where('REGION', isEqualTo: regionQuery);
      }
      if (routeNumber != null && routeNumber != "Route") {
        query = query.where('ROUTE_NUMBER', isEqualTo: routeNumber);
      }
      if (customerTypeQuery != null && customerTypeQuery != "Customer Type") {
        query = query.where('CUSTOMER_CATEGORY', isEqualTo: customerTypeQuery);
      }

      // NOTE: Firestore doesn't support partial text search natively like SQL LIKE %query%.
      // We can do exact match or simple >= startAt <= endAt logic if indexed properly.
      // For now, if there is a text query, we might need client-side filtering if dataset is small,
      // or rely on a specific field search if designed.
      // Assuming exact match or prefix for now if specific fields provided,
      // OR ignoring queryText if it's broad until user confirms search strategy (Algolia vs Firestore).
      // Given the prompt "data from UPDATED _CUSTOMERS", likely Firestore.

      if (queryText != null && queryText.isNotEmpty) {
        // Naive prefix search on CUSTOMER_NAME
        query = query
            .where('CUSTOMER_NAME', isGreaterThanOrEqualTo: queryText)
            .where('CUSTOMER_NAME', isLessThan: queryText + 'z');
      }

      // 2. Get total count for pagination widget (Optionally)
      // Getting total count in Firestore is expensive (reads all docs).
      // PaginationWidget expects totalDocCount.
      // We can use CountAggregateQuery if available or maintain a counter.
      // For now, let's try to get count if page == 0 to set it once.
      if (page == 0) {
        AggregateQuerySnapshot countSnapshot = await query.count().get();
        updatedCustomersDocCount = countSnapshot.count ?? 0;
        updatedCustomersTotalPages =
            (updatedCustomersDocCount / pageSize).ceil();
      }

      // 3. Pagination
      // Firestore pagination requires cursors (startAfterDocument).
      // Offset based pagination is not efficient but if page number is used, we might need it.
      // However, the standard way is startAfter.
      // Since the UI passes page index, we might need to fetch all previous to get cursor
      // OR use 'limit' and skip (inefficient).
      // For this implementation, I will simply use no-cursor (fetch all and skip)
      // OR ideally use a list of document snapshots to track pages.
      // NOTE: AdminProvider doesn't seem to store cursors for generic pagination.
      // If the collection is large, this simple 'page' approach without cursor management
      // is tricky in Firestore.
      // I'll use a widely accepted workaround if `page` is small:
      // But standard limit/offset in Firestore is not supported.
      // 'updateAgreement' implies potentially fewer items than main customers.

      // Let's attempt to use Sort by ADDED_DATE desc for consistent ordering
      query = query.orderBy('ADDED_DATE', descending: true); // Field must exist

      // Emulate offset
      // Warning: This is expensive as it reads N docs.
      // For better performance, we should track lastDoc of previous page.
      // Given the constraint of fitting into existing provider structure quickly:

      // We will fetch (page + 1) * pageSize and take the last 'pageSize' items.
      // This is not optimal for deep pagination but works for small pages.

      // OPTIMIZATION: If we store the last document of the current page, we can use startAfterDocument.
      // But `fetchUpdatedCustomersDetailsAtPage` only receives an int `pageIndex`.

      // Let's try to use search parameters to just fetch `limit`.
      // The `FirestorePaginationWidget` usually handles logic if we pass it right data?
      // Actually `FirestorePaginationWidget` just calculates page numbers.

      if (page > 0) {
        // Use a global or map to store cursors?
        // Or naively:
        // This relies on the fact we might not have huge data.
        // Or we just fetch everything? No, users hate that.

        // I will assume for now we use the `lastUpdatedCustomerDoc` if I add it.
        // But navigating to page 5 directly is impossible without visiting 4.
        // I will try to fetch with standard query.
      }

      // To properly support jumping to page X without cursors in Firestore is hard.
      // I'll grab the docs with a simple limit if page 0.

      if (page == 0) {
        query = query.limit(pageSize);
      } else {
        // This is a placeholder for offset logic.
        // Realistically, for Firestore, we need "startAfter" the last doc of previous page.
        // I'll assume sequential navigation for now.
        if (_lastUpdatedCustomerDoc != null) {
          query = query
              .startAfterDocument(_lastUpdatedCustomerDoc!)
              .limit(pageSize);
        } else {
          // Fallback: reset to page 0 if cursor lost
          updatedCustomersCurrentPageIndex = 0;
          query = query.limit(pageSize);
        }
      }

      QuerySnapshot snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        _lastUpdatedCustomerDoc = snapshot.docs.last;
      } else {
        // If empty and page > 0, maybe we went too far
      }

      return snapshot.docs
          .map((doc) =>
              CustomerReportModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e, st) {
      print("Firestore upd query error: $e\n$st");
      return [];
    }
  }

  DocumentSnapshot? _lastUpdatedCustomerDoc;

  ///

  ///date filter
  DateTime? fromEnquiryReportDate;
  DateTime? toEnquiryReportDate;

  /// Helper to show a date picker
  Future<DateTime?> pickDate(
    BuildContext context, {
    required DateTime initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    return await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate ?? DateTime(2000),
      lastDate: lastDate ?? DateTime.now(),
    );
  }

  /// Select "From Date"
  Future<void> selectFromDateEnquiryReport(BuildContext context) async {
    final picked = await pickDate(
      context,
      initialDate: fromEnquiryReportDate ?? DateTime.now(),
    );

    if (picked == null) return;

    final normalizedFrom =
        DateTime(picked.year, picked.month, picked.day, 0, 0, 0);

    if (toEnquiryReportDate != null &&
        normalizedFrom.isAfter(toEnquiryReportDate!)) {
      _showError(context, 'From date cannot be after To date');
      return;
    }

    fromEnquiryReportDate = normalizedFrom;
    notifyListeners();
  }

  /// Select "To Date"
  Future<void> selectToDateEnquiryReport(BuildContext context) async {
    final picked = await pickDate(
      context,
      initialDate: toEnquiryReportDate ?? DateTime.now(),
    );
    if (picked == null) return;

    final normalizedTo =
        DateTime(picked.year, picked.month, picked.day, 23, 59, 59, 999);

    if (fromEnquiryReportDate != null &&
        normalizedTo.isBefore(fromEnquiryReportDate!)) {
      _showError(context, 'To date cannot be before From date');
      return;
    }

    toEnquiryReportDate = normalizedTo;
    notifyListeners();
  }

  /// Reusable snackBar
  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  bool isLoadingCustomersReport = false;

  loadingCustomersOn() {
    isLoadingCustomersReport = true;
    notifyListeners();
  }

  loadingCustomersOff() {
    isLoadingCustomersReport = false;
    notifyListeners();
  }

  TextEditingController searchControllerforCustomerReport =
      TextEditingController();

  void searchCustomerReport(String query) {
    if (query.isEmpty) {
      filterCustomersReportList = customersReportList;
    } else {
      filterCustomersReportList = customersReportList.where((report) {
        final name = report.customerName.toLowerCase();
        final id = report.customerId.toLowerCase();
        final building = report.buildingName.toLowerCase();
        final input = query.toLowerCase();

        return name.contains(input) ||
            id.contains(input) ||
            building.contains(input);
      }).toList();
    }
    notifyListeners();
  }

  TextEditingController dsrbottlecontroller = TextEditingController();

  Map<String, int> _calculateBillCounts(List<Map<String, dynamic>> bills) {
    int depositCount = 0;
    int facilityCount = 0;
    int hotAndCoolDispenserCount = 0;

    for (var billMap in bills) {
      if (billMap['PRODUCTS'] != null) {
        Map<String, dynamic> productsMap =
            Map<String, dynamic>.from(billMap['PRODUCTS']);

        productsMap.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            String plan = value["PLAN"]?.toString() ?? "";
            int qty = int.tryParse(value["QUANTITY"]?.toString() ?? "0") ?? 0;

            if (plan == "Fresh Hot & Cool Dispenser") {
              hotAndCoolDispenserCount += qty;
            }
          }
        });
      }

      if (billMap["FIVE_GALLON_BOTTLE"] != null) {
        Map<String, dynamic> bottleMap =
            Map<String, dynamic>.from(billMap["FIVE_GALLON_BOTTLE"]);

        depositCount += (bottleMap["DEPOSIT"] as num?)?.toInt() ?? 0;
        facilityCount += (bottleMap["FACILITY"] as num?)?.toInt() ?? 0;
      }
    }

    return {
      'depositCount': depositCount,
      'facilityCount': facilityCount,
      'hotAndCoolDispenserCount': hotAndCoolDispenserCount,
    };
  }

  String selectedRegionForCustomerReport = 'Region';
  List<String> availableRoutes = [];
  List<String> regionListForRepost = ['Region'];

  Future<void> fetchRegionsFromFirestore() async {
    if (shouldAbortFetch()) return; // Check if logged out
    print('entering adminfetc,,,,,,,,,,,,,,.............');

    final snapshot = await db.collection('REGIONS').get();

    if (shouldAbortFetch()) return; // Check again after await

    print("TOTAL DOCS : ${snapshot.docs.length}");

    regionListForRepost = ['Region'];

    for (var doc in snapshot.docs) {
      print('docdataregions: ${doc.data()}');

      final name = doc['REGION_NAME'] as String?;
      if (name != null && name.isNotEmpty) {
        regionListForRepost.add(name);
      }
    }

    print("FINAL LIST: $regionListForRepost");

    notifyListeners();
  }

  List<String> focListForReport = ['FOC', 'All'];
  String selectedFocForReport = 'All';

  List<String> mFocListForReport = ['MFOC', 'All'];
  String selectedMFocForReport = 'All';
  List<String> productFilterList = ['Product', 'All'];
  String selectedProductFilter = 'Product';
  List<String> productNamesList = [];

  /// Product names for Existing Customers report (from [getAllProducts]).
  List<String> existingCustomersProductList = ['Product'];

  void _buildExistingCustomersProductDropdownList() {
    final names = <String>{};
    for (final product in [
      ...fiveGallonList,
      ...petBottlesList,
      ...accessoriesList,
      ...spareList,
      ...othersList,
    ]) {
      final name = product.productName.trim();
      if (name.isNotEmpty) {
        names.add(name);
      }
    }
    final sorted = names.toList()..sort();
    existingCustomersProductList = ['Product', ...sorted];
  }

  void setSelectedProductForExistingCustomerReport(String value) {
    selectedProductFilter = value;
    notifyListeners();
  }

  Future<void> fetchFiltersFromBills() async {
    print("Fetching Filters from BILLS...");

    // 🔹 Fetch BILLS
    final billsSnapshot = await db.collection('BILLS').get();

    // 🔹 Fetch PRODUCTS collection
    final productsSnapshot = await db.collection('PRODUCTS').get();

    // 🔹 Fetch COUPONS collection
    final couponsSnapshot = await db.collection('COUPONS').get();

    focListForReport = ['FOC', 'All'];
    mFocListForReport = ['MFOC', 'All'];
    productFilterList = ['Product', 'All'];

    Set<String> focSet = {};
    Set<String> mFocSet = {};
    Set<String> productSet = {};

    // =========================
    // ✅ LOOP BILLS (Only for FOC, MFOC, Five Gallon)
    // =========================
    for (var doc in billsSnapshot.docs) {
      final data = doc.data();

      final foc = data['FOC_BOTTLES'];
      final mFoc = data['M_FOC_BOTTLES'];
      final fiveGallon = data['FILLED_FIVE_GALLON_BOTTLE'];

      // ✅ FOC
      if (foc != null && foc is num && foc > 0) {
        focSet.add(foc.toString());
      }

      // ✅ MFOC
      if (mFoc != null && mFoc is num && mFoc > 0) {
        mFocSet.add(mFoc.toString());
      }

      // ✅ Five Gallon
      if (fiveGallon != null && fiveGallon is num && fiveGallon > 0) {
        productSet.add("FILLED_FIVE_GALLON_BOTTLE");
      }
    }

    // =========================
    // ✅ PRODUCTS COLLECTION → PRODUCT_NAME
    // =========================
    for (var doc in productsSnapshot.docs) {
      final data = doc.data();
      final productName = data['PRODUCT_NAME'];

      if (productName != null &&
          productName is String &&
          productName.trim().isNotEmpty) {
        productSet.remove("Filled Five Gallon Bottle");
        productSet.remove("Empty Five Gallon Bottle");
        productSet.add(productName.trim());
      }
    }

    // =========================
    // ✅ COUPONS COLLECTION → NAME
    // =========================
    for (var doc in couponsSnapshot.docs) {
      final data = doc.data();
      final couponName = data['NAME'];

      if (couponName != null &&
          couponName is String &&
          couponName.trim().isNotEmpty) {
        productSet.add(couponName.trim());
      }
    }

    // =========================
    // ✅ ADD TO LIST
    // =========================
    focListForReport.addAll(focSet);
    mFocListForReport.addAll(mFocSet);
    productFilterList.addAll(productSet);

    print("PRODUCT FILTER LIST: $productFilterList");

    notifyListeners();
  }

  void onFocChanged(String value) {
    selectedFocForReport = value;
    notifyListeners();
  }

  void onMFocChanged(String value) {
    selectedMFocForReport = value;
    notifyListeners();
  }

  void onPdtChanged(String displayValue) {
    switch (displayValue) {
      case "Five Gallon":
        selectedProductFilter = "FILLED_FIVE_GALLON_BOTTLE";
        break;
      default:
        selectedProductFilter = displayValue;
    }

    notifyListeners();
  }

  void onRegionChanged(String region) {
    selectedRegionForCustomerReport = region;
    _selectedRouteNoForReport = '';
    selectedLocationFrom = '';
    selectedBuildingFrom = '';
    selectedSalesExecutive = null;
    selectedSalesMans = null;

    fetchAndAddSalesExecutiveNames();
    fetchAndAddSalesManNames();
    notifyListeners(); // ✅ This tells all listeners to rebuild
    print('$selectedRegionForCustomerReport regionnnn');
  }

  void onRegionNewEnquiryChanged(String region) {
    selectedRegionForCustomerReport = region;
    fetchAndAddSalesExecutiveAndSalesmanNames();
    notifyListeners();
    print('$selectedRegionForCustomerReport regionnnn');
  }

  void onRegionChangedServiceAgreement(String region) {
    selectedRegionForCustomerReport = region;
    fetchAndAddSalesManNames();
    notifyListeners();
    print('$selectedRegionForCustomerReport regionnnn');
  }

  String _selectedRouteNoForReport = 'Route';

  String get selectedRouteNoForReport => _selectedRouteNoForReport;

  void setSelectedRouteForCustomerReport(String route) {
    routeNumberController.clear();
    _selectedRouteNoForReport = route;
    onFilterChanged(newRegionId: selectedRegionName, route: route);
    notifyListeners();
  }

  void setSelectedRouteForRoutes(String route) {
    _selectedRouteNoForReport = route;
    fetchAdminRoutes();
    notifyListeners();
  }

  String selectedCustomerTypeForReport = '';

  void setSelecteedCustomerTypeForCustomerReport(String type) {
    selectedCustomerTypeForReport = type;
    notifyListeners();
  }

  String? selectedComplaintTypeForReport;

  void setSelectedComplaintTypeForReport(String type) {
    selectedComplaintTypeForReport = type;
    notifyListeners();
  }

  String selectedProductForReport = 'Product';

  void setSelectedProductForReport(String type) {
    selectedProductForReport = type;
    notifyListeners();
  }

  String selectedServiceDayForReport = 'Service Day';

  void setSelectedServiceDayForCustomerReport(String type) {
    selectedServiceDayForReport = type;
    notifyListeners();
  }

  String selectedCustomerStatus = '';

  void setSelectedCustomerStatus(String type) {
    selectedCustomerStatus = type;
    notifyListeners();
  }

  String selectedProductForServiceAgreementReport = 'Products';

  void setSelectedProductServiceAgreementReport(String type) {
    selectedProductForServiceAgreementReport = type;
    notifyListeners();
  }

  String selectedStaffTypeReport = 'Staff Type';

  void setSelectedStaffTypeReport(String type) {
    selectedStaffTypeReport = type;
    notifyListeners();
  }

  String selectedCustomerStatusForReport = 'Active';

  void setSelectedCustomerStatusForReport(String type) {
    selectedCustomerStatusForReport = type;
    notifyListeners();
  }

  List<String> options = [];
  String selectedValueforreport = '';
  List<String> salesExecutiveNames = [];

  void updateSelectedValue(String value) {
    selectedValueforreport = value;
    // filterSalesExecutive();
    notifyListeners();
  }

  String selectedSalesMan = '';
  List<String> staffTypes = [];

  Future<void> fetchStaffTypes() async {
    try {
      Query query = db.collection('STAFF_DETAILS');

      // Region filter
      if (selectedRegionForCustomerReport != 'Region' &&
          selectedRegionForCustomerReport != 'All') {
        query = query.where(
          'STAFF_REGION',
          isEqualTo: selectedRegionForCustomerReport,
        );
      }
      final snapshot = await query.get();
      staffTypes = snapshot.docs
          .map((doc) => doc['STAFF_JOB_ROLE']?.toString() ?? '')
          .where((name) => name.isNotEmpty)
          .toSet()
          .toList();

      notifyListeners();
    } catch (e) {
      print("Error fetching staff types: $e");
      staffTypes = ["Select Staff"];
    }
  }

  List<String> salesManNames = [];

  void updateSelectedSalesManValue(String value) {
    selectedSalesMan = value;
    notifyListeners();
  }

  List<String> executiveList = [];

  Future<void> fetchExecutivesByRegion(String region, String role) async {
    var query = FirebaseFirestore.instance
        .collection('STAFF_DETAILS')
        .where('STAFF_JOB_ROLE', isEqualTo: role);

    if (region.isNotEmpty && region.toLowerCase() != 'all') {
      query = query.where('STAFF_REGION', isEqualTo: region);
    }

    final snapshot = await query.get();
    executiveList =
        snapshot.docs.map((doc) => doc['STAFF_NAME'] as String).toList();
    notifyListeners();
  }

  String? selectedExecutive;

  void setSelectedExecutive(String? value) {
    selectedExecutive = value;
    notifyListeners();
  }

  List<Map<String, String>> salesExecutives = [];
  Map<String, String>? selectedSalesExecutive;
  void setSelectedSalesExecutive(String id, String name) {
    selectedSalesExecutive = {'id': id, 'name': name};
    notifyListeners();
  }

  Future<void> fetchAndAddSalesExecutiveNames() async {
    try {
      Query query = FirebaseFirestore.instance.collection('STAFF_DETAILS');

      if (selectedRegionForCustomerReport != 'Region' &&
          selectedRegionForCustomerReport != 'All') {
        String regId = '';
        try {
          regId = allRegionsList
              .firstWhere(
                  (e) => e.regionName == selectedRegionForCustomerReport)
              .regionID;
        } catch (_) {}
        query = query.where('STAFF_REGION_ID', isEqualTo: regId);
      }

      if (_selectedRouteNoForReport.isNotEmpty &&
          _selectedRouteNoForReport != 'All') {
        query = query.where('STAFF_ROUTE',
            arrayContains: _selectedRouteNoForReport);
      }

      query = query.where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive');

      final querySnapshot = await query.get();
      salesExecutives = querySnapshot.docs
          .map((doc) {
            final id = doc['STAFF_EMPLOYEE_ID']?.toString() ?? '';
            final name = doc['STAFF_NAME']?.toString() ?? '';
            return {'id': id, 'name': name};
          })
          .where((e) => e['name']!.isNotEmpty)
          .toList();
      print(salesExecutives);
      print("salesExecutives");
      salesExecutiveNames = [
        'Sales Executive',
        ...querySnapshot.docs
            .map((doc) => doc['STAFF_NAME']?.toString() ?? '')
            .where((name) => name.isNotEmpty)
      ];
      notifyListeners();
      print('Filtered Sales Executives: $salesExecutiveNames');
    } catch (e) {
      print('Error fetching filtered sales executivesljnghorwh: $e');
      salesExecutiveNames = [];
    }
  }

  void setSelectedSalesExecutiveTo(String id, String name) {
    selectedSalesExecutiveTo = {'id': id, 'name': name};
    notifyListeners();
  }

  Future<void> fetchAndAddSalesExecutiveNamesTo() async {
    try {
      Query query = FirebaseFirestore.instance.collection('STAFF_DETAILS');

      if (selectedRegionTo != 'Region' &&
          selectedRegionTo != 'All' &&
          selectedRegionTo.isNotEmpty) {
        String regId = '';
        try {
          regId = allRegionsList
              .firstWhere((e) => e.regionName == selectedRegionTo)
              .regionID;
        } catch (_) {}
        query = query.where('STAFF_REGION_ID', isEqualTo: regId);
      }

      if (selectedRouteTo.isNotEmpty && selectedRouteTo != 'All') {
        query = query.where('STAFF_ROUTE', arrayContains: selectedRouteTo);
      }

      query = query.where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive');

      final querySnapshot = await query.get();
      salesExecutivesTo = querySnapshot.docs
          .map((doc) {
            final id = doc['STAFF_EMPLOYEE_ID']?.toString() ?? '';
            final name = doc['STAFF_NAME']?.toString() ?? '';
            return {'id': id, 'name': name};
          })
          .where((e) => e['name']!.isNotEmpty)
          .toList();
      notifyListeners();
    } catch (e) {
      print('Error fetching filtered sales executives To: $e');
      salesExecutivesTo = [];
    }
  }

  Future<void> fetchAndAddSalesManNamesTo() async {
    try {
      Query query = FirebaseFirestore.instance.collection('STAFF_DETAILS');

      if (selectedRegionTo != 'Region' &&
          selectedRegionTo != 'All' &&
          selectedRegionTo.isNotEmpty) {
        String regId = '';
        try {
          regId = allRegionsList
              .firstWhere((e) => e.regionName == selectedRegionTo)
              .regionID;
        } catch (_) {}
        query = query.where('STAFF_REGION_ID', isEqualTo: regId);
      }

      if (selectedRouteTo.isNotEmpty && selectedRouteTo != 'All') {
        query = query.where('STAFF_ROUTE', arrayContains: selectedRouteTo);
      }

      query = query.where('STAFF_JOB_ROLE', isEqualTo: 'Salesman');

      final querySnapshot = await query.get();
      salesManTo = querySnapshot.docs
          .map((doc) {
            final id = doc['STAFF_EMPLOYEE_ID']?.toString() ?? '';
            final name = doc['STAFF_NAME']?.toString() ?? '';
            return {'id': id, 'name': name};
          })
          .where((e) => e['name']!.isNotEmpty)
          .toList();
      notifyListeners();
    } catch (e) {
      print('Error fetching filtered sales Man To: $e');
      salesManTo = [];
    }
  }

  Future<void> fetchAndAddSalesExecutiveAndSalesmanNames() async {
    try {
      Query query = FirebaseFirestore.instance.collection('STAFF_DETAILS');

      if (selectedRegionForCustomerReport != 'Region' &&
          selectedRegionForCustomerReport != 'All') {
        query = query.where('STAFF_REGION',
            isEqualTo: selectedRegionForCustomerReport);
      }

      query = query
          .where('STAFF_JOB_ROLE', whereIn: ['Sales Executive', "Salesman"]);

      final querySnapshot = await query.get();

      salesExecutiveNames = [
        'Staff Name',
        ...querySnapshot.docs
            .map((doc) => doc['STAFF_NAME']?.toString() ?? '')
            .where((name) => name.isNotEmpty)
      ];
      notifyListeners();
    } catch (e) {
      print('Error fetching filtered sales Man and executives: $e');
      salesExecutiveNames = [];
    }
  }

  List<Map<String, String>> salesMan = [];
  Map<String, String>? selectedSalesMans;
  void setSelectedSalesMan(Map<String, String> value) {
    selectedSalesMans = value;
    notifyListeners();
    print('Selected Sales Executive: ${value['name']} (${value['id']})');
  }

  void setSelectedSalesManTo(Map<String, String> value) {
    selectedSalesMansTo = value;
    notifyListeners();
  }

  Future<void> fetchAndAddSalesManNames() async {
    try {
      Query query = FirebaseFirestore.instance.collection('STAFF_DETAILS');

      if (selectedRegionForCustomerReport != 'Region' &&
          selectedRegionForCustomerReport != 'All') {
        String regId = '';
        try {
          regId = allRegionsList
              .firstWhere(
                  (e) => e.regionName == selectedRegionForCustomerReport)
              .regionID;
        } catch (_) {}
        query = query.where('STAFF_REGION_ID', isEqualTo: regId);
      }

      if (_selectedRouteNoForReport.isNotEmpty &&
          _selectedRouteNoForReport != 'All') {
        query = query.where('STAFF_ROUTE',
            arrayContains: _selectedRouteNoForReport);
      }

      query = query.where('STAFF_JOB_ROLE', isEqualTo: 'Salesman');

      final querySnapshot = await query.get();
      salesMan = querySnapshot.docs
          .map((doc) {
            return {
              'id': doc['STAFF_EMPLOYEE_ID']?.toString() ?? '',
              'name': doc['STAFF_NAME']?.toString() ?? '',
            };
          })
          .where((item) => item['name']!.isNotEmpty)
          .toList();
      salesManNames = [
        'Salesman',
        ...querySnapshot.docs
            .map((doc) => doc['STAFF_NAME']?.toString() ?? '')
            .where((name) => name.isNotEmpty)
      ];
      notifyListeners();
      print('Filtered Sales Executives: $salesManNames');
    } catch (e) {
      print('Error fetching filtered sales executives: $e');
      salesManNames = [];
    }
  }

  DateTime? fromCustomerReportDate;
  DateTime? toCustomerReportDate;

  void selectFromDateCustomerReport(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: fromCustomerReportDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      // Set time to start of the day
      picked = DateTime(picked.year, picked.month, picked.day, 0, 0, 0, 0);

      if (toCustomerReportDate != null &&
          picked.isAfter(toCustomerReportDate!)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('From date cannot be after To date')),
        );
        return;
      }

      fromCustomerReportDate = picked;
      notifyListeners();
    }
  }

  void selectToDateCustomerReport(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: toCustomerReportDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      // Set time to end of the day
      picked = DateTime(picked.year, picked.month, picked.day, 23, 59, 59, 999);

      if (fromCustomerReportDate != null &&
          picked.isBefore(fromCustomerReportDate!)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('To date cannot be before From date')),
        );
        return;
      }

      toCustomerReportDate = picked;
      // filterDate(); // you can call here too if needed
      notifyListeners();
    }
  }

  void filterDate() {
    filterCustomersReportList = customersReportList.where((order) {
      bool dateMatch = true;

      if ((fromCustomerReportDate != null || toCustomerReportDate != null) &&
          order.followUpDate != null) {
        final orderDate = DateTime(
          order.followUpDate!.year,
          order.followUpDate!.month,
          order.followUpDate!.day,
        );

        final fromDate = fromCustomerReportDate ?? DateTime(2000);
        final toDate = toCustomerReportDate ?? DateTime(2101);

        dateMatch = !orderDate.isBefore(fromDate) && !orderDate.isAfter(toDate);
      } else if (fromCustomerReportDate != null ||
          toCustomerReportDate != null) {
        dateMatch = false;
      }

      print("order: ${order.followUpDate}, match: $dateMatch");
      return dateMatch;
    }).toList();

    print('Filtered count: ${filterCustomersReportList.length}');
  }

  void filterSalesExecutive() {
    filterCustomersReportList = customersReportList.where((order) {
      final salesExecutivematch = selectedValueforreport == "Sales Executive" ||
          ((order.salesman != null && order.salesman!.trim().isNotEmpty)
              ? order.salesman!.trim().toLowerCase() ==
                  selectedValueforreport.toLowerCase()
              : false);

      return salesExecutivematch;
    }).toList();

    print('Filtered count: ${filterCustomersReportList.length}');
  }

  void filterCustomerReport() {
    filterCustomersReportList = customersReportList.where((order) {
      final statusmatch = selectedCustomerStatusForReport == "Active" ||
          (order.vacationStatus?.trim().toLowerCase() ?? '') ==
              selectedCustomerStatusForReport.toLowerCase();

      final regionMatch = selectedRegionForCustomerReport == "All" ||
          (order.region?.trim().toLowerCase() ?? '') ==
              selectedRegionForCustomerReport.toLowerCase();

      final dsrBottleMatch = dsrbottlecontroller == null ||
          dsrbottlecontroller.text.trim().isEmpty ||
          order.dsrBottles?.toString().trim() ==
              dsrbottlecontroller.text.trim();

      final servicedaysatus = selectedServiceDayForReport == "Service Day" ||
          (order.serviceDay.any((d) =>
              d.toString().trim().toLowerCase() ==
              selectedServiceDayForReport.trim().toLowerCase()));

      final routeMatch = _selectedRouteNoForReport == null ||
          _selectedRouteNoForReport.trim().isEmpty ||
          (order.route?.trim().toLowerCase() ?? '') ==
              _selectedRouteNoForReport.trim().toLowerCase();

      final match = statusmatch &&
          regionMatch &&
          routeMatch &&
          servicedaysatus &&
          dsrBottleMatch;

      if (match) {
        print("✅ Matched Order - Name: ${order.customerName}");
        print("  Status Match: $statusmatch");
        print("  Region Match: $regionMatch");
        print("  Route Match: $routeMatch");
        print("  Service Day Match: $servicedaysatus");
        print("  Bottle Match: $dsrBottleMatch");
      }

      return match;
    }).toList();
    selectedMFocForReport = 'MFOC';
    print('🧮 Filtered orders count: ${filterCustomersReportList.length}');
    notifyListeners();
  }

  void refreshCustomerReport() {
    isPetBottleFilterClicked = false;
    isPetBottleFocFilterClicked = false; // Ithu koodi add cheyyuka
    isFocFilterClicked = false; // Button color reset aakkan
    isMFocFilterClicked = false; // Button color reset aakkan

    _selectedRouteNoForReport = '';
    selectedRegionForCustomerReport = '';

    selectedFocForReport = '';
    selectedMFocForReport = '';

    _selectedCity = '';
    selectedCustomerStatus = '';
    selectedCustomerTypeForReport = '';
    selectedValueforreport = '';
    selectedExecutive = '';
    selectedServiceDayForReport = '';

    fromCustomerReportDate = null;
    toCustomerReportDate = null;

    searchControllerforCustomerReport.clear();
    searchCustomerController.clear();
    dsrbottlecontroller.clear();

    clearStaffFilter();
    selectedProductFilter = 'Product';

    filterCustomersReportList.clear();
    customersReportList.clear();

    customersCurrentPageIndex = 0;
    customersTotalPages = 0;
    customersDocCount = 0;

    isUsingAlgolia = false;
    isEnableMFoc = false;
    isEnableFoc = false;

    notifyListeners();
  }

  bool _isDownloadingExcel = false;

  Future<void> downloadFilteredCustomerReportAsExcel() async {
    if (_isDownloadingExcel) return;
    _isDownloadingExcel = true;

    print("========== EXCEL DOWNLOAD STARTED ==========");

    try {
      var excel = Excel.createExcel();
      Sheet sheetObject = excel['Customer Report'];
      excel.setDefaultSheet('Customer Report');

      if (excel.tables.keys.contains('Sheet1')) {
        try {
          excel.delete('Sheet1');
        } catch (e) {
          print("Error deleting Sheet1 => $e");
        }
      }

      final dateRange = fromCustomerReportDate != null &&
              toCustomerReportDate != null
          ? '${DateFormat('dd/MM/yyyy').format(fromCustomerReportDate!)} - ${DateFormat('dd/MM/yyyy').format(toCustomerReportDate!)}'
          : 'All Dates';

      sheetObject.appendRow(['All Customers Report']);
      sheetObject.appendRow(['Date Range: $dateRange']);
      sheetObject.appendRow([]);

      final headers = [
        'Sl',
        'Date',
        'Customer Name',
        'Customer ID',
        'Mobile Number',
        'Customer Code',
        'Region',
        'Route',
        'Enquiry Added By',
        'Building Name',
        'Building No',
        'Floor No',
        'Room No',
        'Customer Type',
        'Service Day',
        'DSR Bottles',
        'Location',
        'Added_By',
        'Deposit Gallon Bottle',
        'Facility Gallon Bottle',
        'Facility Hot & Cool Dispenser',
      ];

      final CellStyle headerStyle = CellStyle(
        bold: true,
        fontFamily: getFontFamily(FontFamily.Calibri),
        backgroundColorHex: '#E0E0E0',
        horizontalAlign: HorizontalAlign.Center,
      );

      sheetObject.appendRow(headers);

      for (int i = 0; i < headers.length; i++) {
        final cell = sheetObject.cell(
          CellIndex.indexByColumnRow(rowIndex: 3, columnIndex: i),
        );
        cell.cellStyle = headerStyle;
      }

      for (var settlement in filterCustomersReportList) {
        final serviceDayText = settlement.serviceDay
            .map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .join(', ');

        sheetObject.appendRow([
          settlement.serialNo ?? 0,
          settlement.followUpDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.followUpDate!)
              : '',
          settlement.customerName,
          settlement.customerId,
          settlement.customerPhone,
          settlement.customerCode,
          settlement.region,
          settlement.route,
          settlement.salesexecutive.isNotEmpty
              ? settlement.salesexecutive
              : settlement.addedBy,
          settlement.buildingName,
          settlement.buildingNumber,
          settlement.floor,
          settlement.roomNumber,
          settlement.customerCategory,
          serviceDayText,
          settlement.dsrBottles,
          settlement.location,
          settlement.addedBy,
          settlement.depositCount,
          settlement.facilityCount,
          settlement.hotAndCoolDispenserCount,
        ]);
      }

      for (int i = 0; i < headers.length; i++) {
        sheetObject.setColWidth(i, 25);
      }

      if (kIsWeb) {
        final fileBytes = excel.save();

        if (fileBytes == null) {
          print("ERROR => Excel bytes are NULL");
          return;
        }

        // Clean readable file name with date
        final fileName =
            "all_customers_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

        final blob = html.Blob(
          [Uint8List.fromList(fileBytes)],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );

        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..style.display = 'none'
          ..download = fileName;

        html.document.body?.children.add(anchor);
        anchor.click();
        anchor.remove();
        html.Url.revokeObjectUrl(url);

        print("========== EXCEL DOWNLOAD COMPLETED ==========");
      }
    } catch (e, stackTrace) {
      print("========== EXCEL DOWNLOAD ERROR ==========");
      print("Error => $e");
      print("StackTrace => $stackTrace");
    } finally {
      _isDownloadingExcel = false;
    }
  }

  String salesReportFromDate = "";
  DateTime? salesReportFromDateTime = DateTime.now();
  DateTime? salesReportToDateTime = DateTime.now();
  String salesReportToDate = "";

  setSalesReportFromDate(DateTime date) {
    salesReportToDate = "";
    salesReportFromDateTime = date;
    salesReportFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  setSalesReportToDate(DateTime date) {
    salesReportToDateTime = date;
    salesReportToDate = DateFormat('dd-MM-yyyy').format(date);

    notifyListeners();
  }

  int admintaskCount = 0;
  int adminserviceAgreementCount = 0;
  int adminproductWiseSalesReportCount = 0;
  int adminnewEnquiryCount = 0;
  int adminmissingexceessCount = 0;

  /// Today's product sales total (AED) for admin route detail dashboard.
  double adminRouteDetailProductSalesAmount = 0.0;

  bool adminRouteDetailCountsLoading = false;

  /// Route-level dashboard counts (Sales Manager home logic + route filter).
  Future<void> fetchRouteDetailDashboardCountsForAdmin(
    String regionId,
    String routeNumber,
  ) async {
    if (regionId.trim().isEmpty || routeNumber.trim().isEmpty) return;

    adminRouteDetailCountsLoading = true;
    adminserviceAgreementCount = 0;
    adminmissingexceessCount = 0;
    adminRouteDetailProductSalesAmount = 0.0;
    notifyListeners();

    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

    Query<T> applyDateRange<T>(Query<T> q, String dateField) => q
        .where(dateField,
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where(dateField, isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

    try {
      final saCountSnap = await applyDateRange(
        db
            .collection('SERVICE_AGREEMENTS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', isEqualTo: routeNumber),
        'ADDED_BY_DATE',
      ).count().get();

      final shortageCountSnap = await applyDateRange(
        db
            .collection('SHORTAGE_OR_EXCESS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', arrayContains: routeNumber)
            .where('TYPE', whereIn: ['Shortage', 'Excess']),
        'ADDED_DATE',
      ).count().get();

      final billsBaseQuery = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay);

      final billAggregations = await Future.wait([
        billsBaseQuery.aggregate(sum('TOTAL_SALES_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('LOST_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('DEPOSIT_TOTAL')).get(),
      ]);

      adminserviceAgreementCount = saCountSnap.count ?? 0;
      adminmissingexceessCount = shortageCountSnap.count ?? 0;

      final totalSales =
          billAggregations[0].getSum('TOTAL_SALES_AMOUNT') ?? 0.0;
      final totalLost = billAggregations[1].getSum('LOST_AMOUNT') ?? 0.0;
      final totalDeposit = billAggregations[2].getSum('DEPOSIT_TOTAL') ?? 0.0;
      adminRouteDetailProductSalesAmount =
          totalSales - totalLost - totalDeposit;
    } catch (e, st) {
      print('fetchRouteDetailDashboardCountsForAdmin: $e\n$st');
      adminserviceAgreementCount = 0;
      adminmissingexceessCount = 0;
      adminRouteDetailProductSalesAmount = 0.0;
    } finally {
      adminRouteDetailCountsLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchAllReportsCount(
    String routeno,
    String regionId,
    DateTime firstDate,
    DateTime endDate,
  ) async {
    admintaskCount = 0;
    adminnewEnquiryCount = 0;
    adminserviceAgreementCount = 0;
    adminproductWiseSalesReportCount = 0;
    adminmissingexceessCount = 0;
    final now = DateTime.now().toUtc();
    final todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);

    Query<T> applyDateRange<T>(Query<T> q, String dateField) => q
        .where(dateField,
            isGreaterThanOrEqualTo: Timestamp.fromDate(todayStart))
        .where(dateField, isLessThanOrEqualTo: Timestamp.fromDate(todayEnd));

    try {
      print('Fetching counts for regionId: $regionId, routeno: $routeno');
      print('Date range: $todayStart to $todayEnd');

      final enquiryFuture = applyDateRange(
        db
            .collection('ENQUIRIES')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', isEqualTo: routeno)
            .where('ENQUIRY_STATUS', isEqualTo: 'SAVED'),
        'ADDED_BY_DATE',
      ).count().get().then((r) {
        print('Enquiry count: ${r.count}');
        return r.count ?? 0;
      });

      final saFuture = applyDateRange(
        db
            .collection('SERVICE_AGREEMENTS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', isEqualTo: routeno),
        'ADDED_BY_DATE',
      ).count().get().then((r) {
        print('Service Agreement count: ${r.count}');
        return r.count ?? 0;
      });
      final shortageFuture = applyDateRange(
        db
            .collection('SHORTAGE_OR_EXCESS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ROUTE_NUMBER', arrayContains: routeno)
            .where('TYPE', whereIn: ['Shortage', 'Excess']),
        'ADDED_DATE',
      ).count().get().then((r) => r.count ?? 0);

      final (enquiry, sa, missing) =
          await (enquiryFuture, saFuture, shortageFuture).wait;

      adminnewEnquiryCount = enquiry;
      adminserviceAgreementCount = sa;
      adminmissingexceessCount = missing;

      print('Final counts: Enquiries=$enquiry, Service Agreements=$sa');
      // Delay notifyListeners until after the build phase
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    } catch (e, st) {
      print('Error fetching tab counts: $e\n$st');
      adminnewEnquiryCount = 0;
      adminserviceAgreementCount = 0;
      admintaskCount = 0;
      adminproductWiseSalesReportCount = 0;
      adminmissingexceessCount = 0;
      // Delay notifyListeners until after the build phase
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }
  }

  double fiveGallonPriceForAdmin = 0.0;

  int _safeIntConversion(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is num) return value.toInt();
    return 0;
  }

  num fiveGallonBottleCountForAdmin = 0;
  List<ProductDetail> productReportPetBottlesForAdmin = [];
  List<ProductDetail> productReportAccessoriesForAdmin = [];
  bool productReportIsLoadingForAdmin = false;

  Future<void> fetchProductSalesReportForAdmin(
      {required String regionId,
      required String regionName,
      required DateTime startDate,
      required DateTime endDate,
      required String routeName}) async {
    try {
      print("=== fetchProductSalesReportForAdmin CALLED ===");
      print("regionId: $regionId");
      print("regionName: $regionName");
      print("routeName: $routeName");
      print("startDate: $startDate");
      print("endDate: $endDate");

      final startOfDayStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDayStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      print("startOfDayStr: $startOfDayStr");
      print("endOfDayStr: $endOfDayStr");

      productReportIsLoadingForAdmin = true;
      productReportPetBottlesForAdmin.clear();
      productReportAccessoriesForAdmin.clear();
      fiveGallonBottleCountForAdmin = 0;
      notifyListeners();

      final productCategories = await db.collection("PRODUCTS").where(
          "PRODUCT_CATEGORY_NAME",
          whereIn: ['Pet Bottles', 'Accessories']).get();

      print("Total products found: ${productCategories.docs.length}");

      final petBottlesMap = <String, ProductDetail>{};
      final accessoriesMap = <String, ProductDetail>{};
      final productPricesMap = <String, double>{};

      for (var doc in productCategories.docs) {
        final category = doc['PRODUCT_CATEGORY_NAME'];
        final id = doc['PRODUCT_ID'];
        final name = doc['PRODUCT_NAME'];
        final image = doc['PRODUCT_IMAGE'] ?? '';

        final productPriceMap = doc['PRODUCT_PRICE'] as Map<String, dynamic>?;
        double regionPrice = 0.0;

        if (productPriceMap != null &&
            productPriceMap.containsKey(regionName)) {
          final regionPriceData =
              productPriceMap[regionName] as Map<String, dynamic>?;
          if (regionPriceData != null) {
            regionPrice = (regionPriceData['PRICE'] ?? 0.0).toDouble();
          }
        }
        print(
            "Product: $name | Category: $category | RegionPrice: $regionPrice");

        productPricesMap[id] = regionPrice;

        final detail = ProductDetail(
          productId: id,
          productName: name,
          imageUrl: image,
          count: 0,
          productTotal: 0,
        );

        if (category == 'Pet Bottles') {
          petBottlesMap[id] = detail;
        } else if (category == 'Accessories') {
          accessoriesMap[id] = detail;
        }
      }

      final fiveGallonBottleSnapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
          .get();

      double fiveGallonPrice = 0.0;
      if (fiveGallonBottleSnapshot.docs.isNotEmpty) {
        final fiveGallonDoc = fiveGallonBottleSnapshot.docs.first;
        final fiveGallonPriceMap =
            fiveGallonDoc['PRODUCT_PRICE'] as Map<String, dynamic>?;

        if (fiveGallonPriceMap != null &&
            fiveGallonPriceMap.containsKey(regionName)) {
          final regionPriceData =
              fiveGallonPriceMap[regionName] as Map<String, dynamic>?;
          if (regionPriceData != null) {
            fiveGallonPrice = (regionPriceData['PRICE'] ?? 0.0).toDouble();
          }
        }
      }
      fiveGallonPriceForAdmin = fiveGallonPrice;
      print("Five Gallon Price: $fiveGallonPrice");

      print("Fetching BILLS: REGION_ID=$regionId, ROUTE_NUMBER=$routeName");
      final billSnapshot = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeName)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDayStr)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      print("Total BILLS found: ${billSnapshot.docs.length}");

      if (billSnapshot.docs.isNotEmpty) {
        for (var bill in billSnapshot.docs) {
          final billData = bill.data();
          final billId = bill.id;
          print("--- Bill ID: $billId ---");
          print("ADDED_BY_DATE: ${billData['ADDED_BY_DATE']}");

          // Five Gallon
          final bottleData = billData["FIVE_GALLON_BOTTLE"];
          if (bottleData is Map<String, dynamic>) {
            final totalCount = _safeIntConversion(bottleData["TOTAL_COUNT"]);
            fiveGallonBottleCountForAdmin += totalCount;
            print("Five Gallon Count: $totalCount");
          }

          // Products
          final productData = billData["PRODUCTS"];
          print("PRODUCTS raw type: ${productData.runtimeType}");
          print("PRODUCTS raw value: $productData");

          if (productData != null && productData is Map) {
            final productsMap = Map<String, dynamic>.from(productData);
            print("Products in bill: ${productsMap.keys.toList()}");

            for (var productName in productsMap.keys) {
              final productInfo = productsMap[productName];
              if (productInfo is Map<String, dynamic>) {
                final quantity = _safeIntConversion(productInfo['QUANTITY']);
                final plan = productInfo['PLAN'] ?? '';
                final category = productInfo['CATEGORY'] ?? '';
                final productId = productInfo['PRODUCT_ID'] ?? '';
                print(
                    "  Product: $productName | Qty: $quantity | Plan: $plan | Category: $category | ID: $productId");

                if (quantity > 0) {
                  final regionPrice = productPricesMap[productId] ?? 0.0;
                  final isSale = plan == 'Sale' ||
                      category == 'Pet Bottles' ||
                      (category == 'Accessories' &&
                          productName == 'Fresh RiviereTissue');
                  final additionalTotal = isSale ? quantity * regionPrice : 0.0;

                  if (category == 'Pet Bottles' &&
                      petBottlesMap.containsKey(productId)) {
                    final existing = petBottlesMap[productId]!;
                    petBottlesMap[productId] = existing.copyWith(
                      count: existing.count + quantity,
                      productTotal: existing.productTotal + additionalTotal,
                    );
                  } else if (category == 'Accessories' &&
                      accessoriesMap.containsKey(productId)) {
                    final existing = accessoriesMap[productId]!;
                    accessoriesMap[productId] = existing.copyWith(
                      count: existing.count + quantity,
                      productTotal: existing.productTotal + additionalTotal,
                    );
                  }
                }
              }
            }
          } else {
            print(
                "PRODUCTS is not a Map — type: ${productData.runtimeType}, value: $productData");
          }
        }
      } else {
        print("=== NO BILLS FOUND ===");
        print("Check: REGION_ID=$regionId, ROUTE_NUMBER=$routeName");
        print("Check: Date range $startOfDayStr to $endOfDayStr");
      }

      productReportPetBottlesForAdmin
          .addAll(petBottlesMap.values);
      productReportAccessoriesForAdmin
          .addAll(accessoriesMap.values);

      print(
          "=== Final petBottles count: ${productReportPetBottlesForAdmin.length} ===");
      print(
          "=== Final accessories count: ${productReportAccessoriesForAdmin.length} ===");
      print("=== Five Gallon Total: $fiveGallonBottleCountForAdmin ===");

      productReportIsLoadingForAdmin = false;
      notifyListeners();
    } catch (e, st) {
      print("Error in fetchProductSalesReportForAdmin: $e");
      print("StackTrace: $st");
      productReportIsLoadingForAdmin = false;
      notifyListeners();
    }
  }

  Future<double> fetchTotalProductSalesAmountAdmin({
    required String regionId,
    required String regionName,
    required DateTime startDate,
    required DateTime endDate,
    required String routename,
  }) async {
    double totalSales = 0.0;

    try {
      // Step 1: Get region prices for Pet Bottles & Accessories
      final productSnapshot = await db.collection("PRODUCTS").where(
          "PRODUCT_CATEGORY_NAME",
          whereIn: ['Pet Bottles', 'Accessories']).get();

      final productPricesMap = <String, double>{};

      for (var doc in productSnapshot.docs) {
        final id = doc['PRODUCT_ID'];
        final productPriceMap = doc['PRODUCT_PRICE'] as Map<String, dynamic>?;

        if (productPriceMap != null &&
            productPriceMap.containsKey(regionName)) {
          final regionPriceData =
              productPriceMap[regionName] as Map<String, dynamic>?;
          if (regionPriceData != null) {
            productPricesMap[id] = (regionPriceData['PRICE'] ?? 0.0).toDouble();
          }
        }
      }

      // Step 2: Get region price for Five Gallon Bottle
      double fiveGallonPrice = 0.0;
      final fiveGallonSnapshot = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Five Gallon Bottle")
          .get();

      if (fiveGallonSnapshot.docs.isNotEmpty) {
        final doc = fiveGallonSnapshot.docs.first;
        final priceMap = doc['PRODUCT_PRICE'] as Map<String, dynamic>?;
        if (priceMap != null && priceMap.containsKey(regionName)) {
          final priceData = priceMap[regionName] as Map<String, dynamic>?;
          if (priceData != null) {
            fiveGallonPrice = (priceData['PRICE'] ?? 0.0).toDouble();
          }
        }
      }
      final now = DateTime.now().toUtc();
      final todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
      final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);

      // Step 3: Get all bills
      final billSnapshot = await db
          .collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routename)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: todayStart)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: todayEnd)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      for (var bill in billSnapshot.docs) {
        final billData = bill.data();

        // Step 4: Add Five Gallon Bottle sales
        final bottleData = billData["FIVE_GALLON_BOTTLE"];
        if (bottleData is Map<String, dynamic>) {
          final count = _safeIntConversion(bottleData["TOTAL_COUNT"]);
          totalSales += count * fiveGallonPrice;
        }

        // Step 5: Add Pet Bottles & Accessories sales
        final productData = billData["PRODUCTS"];
        if (productData is Map<String, dynamic>) {
          for (var productName in productData.keys) {
            final productInfo = productData[productName];

            if (productInfo is Map<String, dynamic>) {
              final quantity = _safeIntConversion(productInfo['QUANTITY']);
              final plan = productInfo['PLAN'] ?? '';
              final category = productInfo['CATEGORY'] ?? '';
              final productId = productInfo['PRODUCT_ID'] ?? '';

              final regionPrice = productPricesMap[productId] ?? 0.0;
              final isSale = plan == 'Sale' ||
                  (category == 'Pet Bottles') ||
                  (category == 'Accessories' &&
                      productName == 'Fresh RiviereTissue');

              if (quantity > 0 && isSale) {
                totalSales += quantity * regionPrice;
              }
            }
          }
        }
      }
    } catch (e) {
      print("Error in fetchTotalProductSalesAmount: $e");
    }

    return totalSales;
  }

  ///change routes staff
  bool changeRoute = false;

  Future<void> updateRouteForStaff(
    BuildContext context,
    String staffId,
  ) async {
    changeRoute = true;
    try {
      String regionId = '';
      for (RegionModel region in regionModelList) {
        if (region.regionName == _selectedRegion) {
          regionId = region.regionId;
          break;
        }
      }

      // Get route ID.... and store database to list array.........
      List<String> selectedRouteIds = [];
      for (String routeNo in _selectedRoutes) {
        for (RouteDetails route in routeDetailsList) {
          if (route.routeNo == routeNo) {
            selectedRouteIds.add(route.routeId);
            break;
          }
        }
      }
      final docRef = db.collection("STAFF_DETAILS").doc(staffId);

      await docRef.set({
        "STAFF_ROUTE": _selectedRoutes,
        "STAFF_ROUTE_LOWERCASE":
            _selectedRoutes.map((route) => route.toLowerCase()).toList(),
        "STAFF_ROUTE_ID": selectedRouteIds,
        "STAFF_REGION": _selectedRegion,
        "STAFF_REGION_ID": regionId,
        "STAFF_REGION_UPPERCASE":
            _selectedRegion.toUpperCase().replaceAll(' ', '_'),
      }, SetOptions(merge: true));

      changeRoute = false;
      finish(context); // ✅ Close the alert/dialog

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Route updated successfully')),
      );
    } catch (e) {
      print("Failed to update route: $e");
    }
  }

  Future<void> replaceStaffRoute(
    BuildContext context,
    String staffType,
    String staffId,
    String fromRouteNo, // route you came from (to remove)
    String toRouteNo, // newly selected route (to add)
  ) async {
    changeRoute = true;
    try {
      final docRef = db.collection("STAFF_DETAILS").doc(staffId);
      final snap = await docRef.get();

      if (!snap.exists) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Staff not found')),
        );
        changeRoute = false;
        return;
      }

      final data = snap.data() as Map<String, dynamic>;
      List<String> currentRoutes = List<String>.from(data['STAFF_ROUTE'] ?? []);

      // 1) Remove the old one
      currentRoutes.remove(fromRouteNo);

      // 2) Add the new one (avoid duplicates)
      if (!currentRoutes.contains(toRouteNo)) {
        currentRoutes.add(toRouteNo);
      }

      // ---- Recompute helper arrays ----
      // If you must keep all routes in the same region, pick region from the new route.
      // Else, you can keep STAFF_REGION_* as is, or refactor to store region per route.
      String regionId = '';
      String regionName = _selectedRegion; // or derive from toRouteNo

      for (RegionModel region in regionModelList) {
        if (region.regionName == regionName) {
          regionId = region.regionId;
          break;
        }
      }

      // Map routeNo -> routeId
      final selectedRouteIds = <String>[];
      for (final routeNo in currentRoutes) {
        final route = routeDetailsList.firstWhere(
          (r) => r.routeNo == routeNo,
          orElse: () =>
              throw Exception('Route $routeNo not found in routeDetailsList'),
        );
        selectedRouteIds.add(route.routeId);
      }

      await docRef.set({
        "STAFF_ROUTE": currentRoutes,
        "STAFF_ROUTE_LOWERCASE":
            currentRoutes.map((r) => r.toLowerCase()).toList(),
        "STAFF_ROUTE_ID": selectedRouteIds,
        "STAFF_REGION": regionName,
        "STAFF_REGION_ID": regionId,
        "STAFF_REGION_UPPERCASE": regionName.toUpperCase().replaceAll(' ', '_'),
        if (staffType.toLowerCase() == 'salesman') "SECTION": selectedSection,
      }, SetOptions(merge: true));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Route updated successfully')),
      );
    } catch (e, st) {
      debugPrint("Failed to update route: $e\n$st");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to update route')),
      );
    } finally {
      changeRoute = false;
      finish(context); // close dialog
    }
  }

  Future<void> updateRouteForBuilding(
    BuildContext context,
    String buidingId,
  ) async {
    changeRoute = true;
    try {
      String regionId = '';
      for (RegionModel region in regionModelList) {
        if (region.regionName == _selectedRegion) {
          regionId = region.regionId;
          break;
        }
      }

      // Get route ID.... and store database to list array.........
      String selectedRouteNo = '';
      for (String routeNo in _selectedRoutes) {
        for (RouteDetails route in routeDetailsList) {
          if (route.routeNo == routeNo) {
            selectedRouteNo = route.routeNo;
            break;
          }
        }
      }
      final docRef = db.collection("BUILDINGS").doc(buidingId);

      await docRef.set({
        "ROUTE_NUMBER": selectedRouteNo,
        "REGION": _selectedRegion,
        "REGION_ID": regionId,
      }, SetOptions(merge: true));

      buildingDetailsList
          .removeWhere((building) => building.buildingId == buidingId);
      changeRoute = false;
      getBuildingDetailsRoutes(selectedRouteNo);
      finish(context); // ✅ Close the alert/dialog

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Route updated successfully')),
      );
      notifyListeners();
    } catch (e) {
      print("Failed to update route: $e");
    }
  }

  double totalProductSalesAdmin = 0;

  finalTotalProductSalesAdmin(String regionId, String regionName,
      DateTime startDate, DateTime endDate, String routename) async {
    totalProductSalesAdmin = 0;
    totalProductSalesAdmin = await fetchTotalProductSalesAmountAdmin(
        regionId: regionId,
        regionName: regionName,
        startDate: startDate,
        endDate: endDate,
        routename: routename);
    notifyListeners();
  }

  List<MissingAndExcessModel> excessProductsListAdmin = [];

  Future<void> fetchExcessProductsAdmin(DateTime startDate, DateTime endDate,
      String regionId, String routeNumber) async {
    try {
      excessProductsListAdmin.clear();
      var querySnapshot;

      print("dnjsnncuhnuhcnuh");
      querySnapshot = await db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE", isEqualTo: 'Excess')
          .where("ROUTE_NUMBER", arrayContains: routeNumber)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      /// edit routes
      Future<void> routeDetailsForEditing(String routeId) async {
        try {
          final query = await db
              .collection("ROUTES")
              .where("ROUTE_ID", isEqualTo: routeId)
              .get();

          if (query.docs.isNotEmpty) {
            final data = query.docs.first.data();

            addNewRouteController.text = data["ROUTE_NO"] ?? '';
            addNewRouteDescriptionController.text =
                data["ROUTE_DESCRIPTION"] ?? '';

            final String regionName = data["REGION_NAME"] ?? '';

            // This sets the dropdown to correct region name
            updateRegionForAddRoute(regionName);
          } else {
            print("Route not found for ID: $routeId");
          }
        } catch (e) {
          print("Error loading route details: $e");
        }
      }

      Future<void> updateRouteDetails(
        BuildContext context,
        String routeId,
      ) async {
        try {
          String routeNumber = addNewRouteController.text.trim();
          String description = addNewRouteDescriptionController.text.trim();
          String selectedRegionName = selectedRegionForAddRoute;

          // Get REGION_ID from selected region name
          String regionId = '';
          for (RegionModel region in regionModelList) {
            if (region.regionName == selectedRegionName) {
              regionId = region.regionId;
              break;
            }
          }

          if (regionId.isEmpty) {
            throw Exception("Invalid region selected.");
          }

          Map<String, dynamic> updatedData = {
            "ROUTE_NO": routeNumber,
            "ROUTE_DESCRIPTION": description,
            "REGION_NAME": selectedRegionName,
            "REGION_ID": regionId,
            "UPDATED_AT": DateTime.now(),
          };

          // 🔥 Direct update using Firestore document ID
          await db.collection("ROUTES").doc(routeId).update(updatedData);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Route updated successfully.')),
          );

          print("✅ Route updated successfully.");
        } catch (e) {
          print("❌ Failed to update route: $e");
        }
      }

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        String routeNumber = '';
        if (data.containsKey('ROUTE_NUMBER')) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && routeList.isNotEmpty) {
            routeNumber = routeList.first.toString();
          }
        }

        DateTime addedDate = DateTime.now();
        if (data['ADDED_BY_DATE'] is Timestamp) {
          addedDate = (data['ADDED_BY_DATE'] as Timestamp).toDate();
        }

        List<ProductsForSalesManagerModel> productList = [];
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (var item in otherProducts) {
            if (item is Map<String, dynamic>) {
              productList.add(
                ProductsForSalesManagerModel(
                  item["productId"] ?? "",
                  item["productCategory"] ?? "",
                  item["productName"] ?? "",
                  item["quantity"] ?? 0,
                  (item["price"] ?? item["PRICE"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }

        excessProductsListAdmin.add(
          MissingAndExcessModel(
            doc.id,
            routeNumber,
            data["ORDER_STATUS"] ?? "",
            data["TYPE"] ?? "",
            data["APPROVAL_STATUS"] ?? "",
            productList,
            addedDate,
          ),
        );
      }
      notifyListeners();
    } catch (e) {}
  }

  List<MissingAndExcessModel> missingProductsListAdmin = [];
  int totalMissingRequestsCount = 0;
  int totalCompanyAdjustedCount = 0;

  Future<void> fetchMissingProductsAdmin(DateTime startDate, DateTime endDate,
      String regionId, String routeNumber) async {
    totalMissingRequestsCount = 0;
    totalCompanyAdjustedCount = 0;
    final now = DateTime.now().toUtc();
    final todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);

    try {
      missingProductsListAdmin.clear();
      var querySnapshot;
      final results = await Future.wait([
        db
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('ROUTE_NUMBER', arrayContains: routeNumber)
            .where("TYPE", isEqualTo: "Shortage")
            .where("ADDED_DATE", isGreaterThanOrEqualTo: todayStart)
            .where("ADDED_DATE", isLessThanOrEqualTo: todayEnd)
            .count()
            .get(),
        db
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where('ROUTE_NUMBER', arrayContains: routeNumber)
            .where("ORDER_STATUS", isEqualTo: "APPROVED")
            .where("APPROVAL_REQUEST_DATE", isGreaterThanOrEqualTo: todayStart)
            .where("APPROVAL_REQUEST_DATE", isLessThanOrEqualTo: todayEnd)
            .count()
            .get(),
      ]);
      totalMissingRequestsCount = results[0].count ?? 0;
      totalCompanyAdjustedCount = results[1].count ?? 0;
      notifyListeners();

      querySnapshot = await db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE", isEqualTo: 'Shortage')
          .where("ROUTE_NUMBER", arrayContains: routeNumber)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        String routeNoFromDoc = '';
        if (data.containsKey('ROUTE_NUMBER')) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && routeList.isNotEmpty) {
            routeNoFromDoc = routeList.first.toString();
          }
        }

        DateTime addedDate = DateTime.now();
        if (data['ADDED_BY_DATE'] is Timestamp) {
          addedDate = (data['ADDED_BY_DATE'] as Timestamp).toDate();
        }

        List<ProductsForSalesManagerModel> productList = [];
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (var item in otherProducts) {
            if (item is Map<String, dynamic>) {
              productList.add(
                ProductsForSalesManagerModel(
                  item["productId"] ?? "",
                  item["productCategory"] ?? "",
                  item["productName"] ?? "",
                  item["quantity"] ?? 0,
                  (item["price"] ?? item["PRICE"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }

        missingProductsListAdmin.add(
          MissingAndExcessModel(
            doc.id,
            routeNoFromDoc,
            data["ORDER_STATUS"] ?? "",
            data["TYPE"] ?? "",
            data["APPROVAL_STATUS"] ?? "",
            productList,
            addedDate,
          ),
        );
      }
      print(missingProductsListAdmin.length.toString() + "dddffdfdfddf");
      notifyListeners();
    } catch (e, stacktrace) {
      debugPrint('🔥 Error in fetchMissingAndExcess: $e');
    }
  }

  void incrementMissing(ProductsForSalesManagerModel product) {
    product.quantity++;
    notifyListeners();
  }

  void decrementMissing(ProductsForSalesManagerModel product) {
    if (product.quantity > 0) {
      product.quantity--;
    }
    notifyListeners();
  }

  List<CustomerModel> buildingSettingsListAdmin = [];
  bool isLoadingForBuildingSettingsAdmin = false;
  String sectionASalesmanNameByAdmin = '';
  String sectionBSalesmanNameByAdmin = '';
  Map<String, String> buildingToSectionMap =
      {}; // buildingNumber -> Section A/B

  setLoadingForBuildingSettingsAdmin(bool value) {
    isLoadingForBuildingSettingsAdmin = value;
    notifyListeners();
  }

  void clearPendingChanges() {
    pendingChanges.clear();
    notifyListeners();
  }

  Future<void> getSalesmenAdmin(String routeNumber, String regionId) async {
    try {
      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_ROUTE', arrayContains: routeNumber)
          .where('SECTION', whereIn: ['Section A', 'Section B']).get();

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final section = data['SECTION']?.toString() ?? '';
        final name = data['STAFF_NAME']?.toString() ?? '';

        if (section == 'Section A' && sectionASalesmanNameByAdmin.isEmpty) {
          sectionASalesmanNameByAdmin = name;
        } else if (section == 'Section B' &&
            sectionBSalesmanNameByAdmin.isEmpty) {
          sectionBSalesmanNameByAdmin = name;
        }

        if (sectionASalesmanNameByAdmin.isNotEmpty &&
            sectionBSalesmanNameByAdmin.isNotEmpty) {
          break;
        }
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching salesman names: $e');
    }
  }

  Future<void> getBuildingSettingsAdmin(
      String routeNumber, String regionId) async {
    setLoadingForBuildingSettingsAdmin(true);
    try {
      if (regionId.isEmpty) {
        notifyListeners();
        return;
      }

      QuerySnapshot buildingsSnapshot = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .get();

      Map<String, List<CustomerModel>> buildingGroupMap = {};
      for (var doc in buildingsSnapshot.docs) {
        CustomerModel customer =
            CustomerModel.fromJson(doc.data() as Map<String, dynamic>);

        if (customer.buildingNumber.isNotEmpty) {
          buildingGroupMap.putIfAbsent(customer.buildingNumber, () => []);
          buildingGroupMap[customer.buildingNumber]!.add(customer);

          // Identify which section the building belongs to based on addedByName
          final addedBy = customer.addedByName?.toLowerCase() ?? '';
          if (addedBy == sectionASalesmanNameByAdmin.toLowerCase()) {
            buildingToSectionMap[customer.buildingNumber] = 'Section A';
          } else if (addedBy == sectionBSalesmanNameByAdmin.toLowerCase()) {
            buildingToSectionMap[customer.buildingNumber] = 'Section B';
          }
        }
        print(sectionASalesmanNameByAdmin.length.toString() + "Asectionnn0");
        print(sectionBSalesmanNameByAdmin.length.toString() + "Bsectionnn0");
      }

      buildingSettingsListAdmin = buildingGroupMap.entries.map((entry) {
        int totalBuildingBottles =
            entry.value.fold(0, (sum, customer) => sum + customer.dsrBottles);
        CustomerModel firstCustomer = entry.value.first;
        return CustomerModel(
            sameCustomerStatus: firstCustomer.sameCustomerStatus,
            addedAdminType: firstCustomer.addedAdminType,
            customerPhoneNumbers: firstCustomer.customerPhoneNumbers,
            addedByDate: firstCustomer.addedByDate,
            addedByDateMillis: firstCustomer.addedByDateMillis,
            addedById: firstCustomer.addedById,
            addedByName: firstCustomer.addedByName,
            addedByPhone: firstCustomer.addedByPhone,
            addedDate: firstCustomer.addedDate,
            bachelor: firstCustomer.bachelor,
            buildingId: firstCustomer.buildingId,
            buildingLocation: firstCustomer.buildingLocation,
            buildingName: firstCustomer.buildingName,
            buildingNameSearch: firstCustomer.buildingNameSearch,
            buildingNumber: firstCustomer.buildingNumber,
            coupons: firstCustomer.coupons,
            couponAmount: firstCustomer.couponAmount,
            couponCount: firstCustomer.couponCount,
            couponPurchased: firstCustomer.couponPurchased,
            currentPrize: firstCustomer.currentPrize,
            currentSupplier: firstCustomer.currentSupplier,
            currentWeeklyConsumption: firstCustomer.currentWeeklyConsumption,
            customerCategory: firstCustomer.customerCategory,
            customerId: firstCustomer.customerId,
            customerName: firstCustomer.customerName,
            customerPhone: firstCustomer.customerPhone,
            customerPrice: firstCustomer.customerPrice,
            customerStatus: firstCustomer.customerStatus,
            deliveryDay: firstCustomer.deliveryDay,
            dndStatus: firstCustomer.dndStatus,
            dsrBottles: totalBuildingBottles,
            emailId: firstCustomer.emailId,
            enquiryDate: firstCustomer.enquiryDate,
            enquiryId: firstCustomer.enquiryId,
            enquiryStatus: firstCustomer.enquiryStatus,
            existingCustomer: firstCustomer.existingCustomer,
            fiveGallonBottle: firstCustomer.fiveGallonBottle,
            floor: firstCustomer.floor,
            followUpDate: firstCustomer.followUpDate,
            followUpDateMillis: firstCustomer.followUpDateMillis,
            landMark: firstCustomer.landMark,
            latitude: firstCustomer.latitude,
            location: firstCustomer.location,
            longitude: firstCustomer.longitude,
            mainRoad: firstCustomer.mainRoad,
            nameSearch: firstCustomer.nameSearch,
            numberOfDispenser: firstCustomer.numberOfDispenser,
            paymentType: firstCustomer.paymentType,
            products: firstCustomer.products,
            recentlyAdded: firstCustomer.recentlyAdded,
            region: firstCustomer.region,
            regionId: firstCustomer.regionId,
            remarks: firstCustomer.remarks,
            requiredBottles: firstCustomer.requiredBottles,
            roomNumber: firstCustomer.roomNumber,
            routeNumber: firstCustomer.routeNumber,
            saleDate: firstCustomer.saleDate,
            saleDateMilli: firstCustomer.saleDateMilli,
            sameAsMobile: firstCustomer.sameAsMobile,
            streetName: firstCustomer.streetName,
            totalAmount: firstCustomer.totalAmount,
            whatsappNumber: firstCustomer.whatsappNumber,
            section: firstCustomer.section);
      }).toList();
      print(buildingSettingsListAdmin.length.toString() + "lengthhhh");

      setLoadingForBuildingSettingsAdmin(false);
      notifyListeners();
    } catch (e) {
      setLoadingForBuildingSettingsAdmin(false);
      print('Error fetching buildings: $e');
    }
  }

  void setSection(String buildingNumber, String newSection) {
    buildingToSectionMap[buildingNumber] = newSection;
    notifyListeners();
  }

  final Map<String, Map<String, String>> pendingChanges = {};

  void addPendingChange(
      String buildingId, String newSection, String route, String region) {
    print(buildingId);
    print(newSection);
    print('newSection');
    pendingChanges[buildingId] = {
      'section': newSection,
      'route': route,
      'region': region,
    };
    notifyListeners();
  }

  Future<void> updateBuildingSection(String buildingId, String routeNumber,
      String newSection, String regionId) async {
    final querySnapshot = await db
        .collection('BUILDINGS')
        .where('BUILDING_ID', isEqualTo: buildingId)
        .get();

    print(buildingId);
    print(newSection);
    print('buildingId');
    if (querySnapshot.docs.isNotEmpty) {
      final docId = querySnapshot.docs.first.id;

      await db.collection('BUILDINGS').doc(docId).update({
        'SECTION': newSection,
      });
      clearPendingChanges();
      notifyListeners();
      // print("Building section updated successfully.");
      // refreshBuildingSettings(routeNumber,regionId);
    } else {
      print("No document found for buildingId: $buildingId");
    }
  }

  Future<void> refreshBuildingSettings(
      String routeNumber, String regionId) async {
    // Clear previous data
    sectionASalesmanNameByAdmin = '';
    sectionBSalesmanNameByAdmin = '';
    buildingToSectionMap.clear();
    buildingSettingsListAdmin.clear();

    // Ensure salesman mapping is updated
    await getSalesmenAdmin(routeNumber, regionId);

    // Now fetch building settings with updated mappings
    await getBuildingSettingsAdmin(routeNumber, regionId);
  }

  Future<void> routeDetailsForEditing(String routeId) async {
    try {
      final query = await db
          .collection("ROUTES")
          .where("ROUTE_ID", isEqualTo: routeId)
          .get();

      if (query.docs.isNotEmpty) {
        final data = query.docs.first.data();

        addNewRouteController.text = data["ROUTE_NO"] ?? '';
        addNewRouteDescriptionController.text = data["ROUTE_DESCRIPTION"] ?? '';

        final String regionName = data["REGION_NAME"] ?? '';
        updateRegionForAddRoute(regionName);
      } else {
        print("Route not found for ID: $routeId");
      }
    } catch (e) {
      print("Error loading route details: $e");
    }
  }

  Future<void> updateRouteDetails(
    BuildContext context,
    String routeId,
  ) async {
    try {
      String routeNumber = addNewRouteController.text.trim();
      String description = addNewRouteDescriptionController.text.trim();
      String selectedRegionName = selectedRegionForAddRoute;

      // Get REGION_ID from selected region name
      String regionId = '';
      for (RegionModel region in regionModelList) {
        if (region.regionName == selectedRegionName) {
          regionId = region.regionId;
          break;
        }
      }

      if (regionId.isEmpty) {
        throw Exception("Invalid region selected.");
      }

      Map<String, dynamic> updatedData = {
        "ROUTE_NO": routeNumber,
        "ROUTE_DESCRIPTION": description,
        "REGION_NAME": selectedRegionName,
        "REGION_ID": regionId,
        "UPDATED_AT": DateTime.now(),
      };
      await db.collection("ROUTES").doc(routeId).update(updatedData);
      fetchAdminRoutes();
      finish(context);
      notifyListeners();

      print("✅ Route updated successfully.");
    } catch (e) {
      print("❌ Failed to update route: $e");
    }
  }

  int _toInt(dynamic val) {
    if (val == null || val.toString().isEmpty) return 0;
    return int.tryParse(val.toString()) ?? 0;
  }

  /// add coupons.............

  bool isCouponEditMode = false;
  String editingCouponDocId = '';
  String editingCouponId = '';
  String editingCouponRegionId = '';
  String editingCouponRegionName = '';
  String editingCouponImageUrl = '';

  void startCouponEdit(Map<String, dynamic> coupon) {
    isCouponEditMode = true;
    editingCouponDocId = (coupon['DOC_ID'] ?? '').toString();
    editingCouponId = (coupon['COUPON_ID'] ?? '').toString();
    editingCouponRegionId = (coupon['REGION_ID'] ?? '').toString();
    editingCouponRegionName = (coupon['REGION'] ?? '').toString();
    editingCouponImageUrl = (coupon['COUPON_IMAGE'] ?? '').toString();
    isLoadingAddCoupon = false;

    productNameController.text = (coupon['NAME'] ?? '').toString();
    productDescriptionController.text =
        (coupon['DESCRIPTION'] ?? '').toString();
    couponSeriesController.text = (coupon['SERIAL_NUMBER'] ?? '').toString();

    clearSelectedRegionsForProduct();
    closeRegionFilterExpandedForProduct();
    if (editingCouponRegionId.isNotEmpty) {
      _selectedRegionIdsForProduct.add(editingCouponRegionId);
    }

    for (var region in _regionsList) {
      getWaterPriceController(region.regionId).clear();
      getPriceController(region.regionId).clear();
      getDiscountController(region.regionId).clear();
      getOfferPriceController(region.regionId).clear();
    }

    if (editingCouponRegionId.isNotEmpty) {
      getWaterPriceController(editingCouponRegionId).text =
          (coupon['LEAF_COUNT'] ?? 0).toString();
      getPriceController(editingCouponRegionId).text =
          (coupon['COUPON_PRICE'] ?? 0).toString();
    }

    selectedProductImage = null;
    notifyListeners();
  }

  void stopCouponEditMode() {
    isCouponEditMode = false;
    editingCouponDocId = '';
    editingCouponId = '';
    editingCouponRegionId = '';
    editingCouponRegionName = '';
    editingCouponImageUrl = '';
    notifyListeners();
  }

  List<Map<String, dynamic>> _couponProductsList = [];
  List<Map<String, dynamic>> _selectedCouponProducts = [];
  bool _isLoadingCouponProducts = false;

  List<Map<String, dynamic>> get couponProductsList => _couponProductsList;
  List<Map<String, dynamic>> get selectedCouponProducts =>
      _selectedCouponProducts;
  bool get isLoadingCouponProducts => _isLoadingCouponProducts;

  Future<void> fetchCouponProducts() async {
    try {
      _isLoadingCouponProducts = true;
      notifyListeners();

      final snapshot = await db.collection("PRODUCTS").where(
          "PRODUCT_CATEGORY_NAME",
          whereIn: ["Accessories", "Pet Bottles"]).get();

      _couponProductsList = snapshot.docs
          .map((doc) => {'DOC_ID': doc.id, ...doc.data()})
          .toList();
    } catch (e) {
      print("Error fetching coupon products: $e");
    } finally {
      _isLoadingCouponProducts = false;
      notifyListeners();
    }
  }

  void addSelectedCouponProduct(Map<String, dynamic> product, double price) {
    final exists = _selectedCouponProducts
        .any((p) => p['PRODUCT_ID'] == product['PRODUCT_ID']);
    if (!exists) {
      _selectedCouponProducts.add({
        'NAME': product['PRODUCT_NAME'] ?? '',
        'CATEGORY': product['PRODUCT_CATEGORY_NAME'] ?? '',
        'PRICE': price,
        'PRODUCT_ID': product['PRODUCT_ID'] ?? '',
        'QUANTITY': 1,
        'RETURN_PRODUCT_ID':
            product['RETURN_PRODUCT_ID'] ?? product['PRODUCT_ID'] ?? '',
      });
      notifyListeners();
    }
  }

  void removeSelectedCouponProduct(String productId) {
    _selectedCouponProducts.removeWhere((p) => p['PRODUCT_ID'] == productId);
    notifyListeners();
  }

  void clearSelectedCouponProducts() {
    _selectedCouponProducts.clear();
    notifyListeners();
  }

  Future<void> addCoupon(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId') ?? 'Unknown';
    final userName = prefs.getString('userName') ?? 'Unknown';
    final jobRole = prefs.getString('job_role') ?? 'Unknown';

    try {
      isLoadingAddCoupon = true;
      notifyListeners();

      /// = = = = = = = = = = = = = = = = = IMAGE = = = = = = = = = = = = = = = = =
      String productImageUrl = editingCouponImageUrl;
      if (selectedProductImage != null) {
        productImageUrl = await uploadProductImageToFirebase();
      }

      /// = = = = = = = = = = = = = = = = = STOCK UPDATE FUNCTION = = = = = = = = = = = = = = = = =
      Future<void> updateStock({
        required String regionIds, // ✅ CHANGED TO LIST
        required String regionName,
        required String couponId,
        required Map<String, dynamic> couponData,
      }) async {
        try {
          final allowedTypes = [
            "Cashier",
            "Driver",
            "Sales Executive",
            "WAREHOUSE",
            "Salesman"
          ];

          /// 🔥 GET ALL STOCKS FOR MULTIPLE REGIONS WITH SPECIFIC TYPES
          QuerySnapshot stockSnapshot = await db
              .collection("STOCKS")
              .where("REGION_ID",
                  isEqualTo: regionIds) // ✅ USE whereIn FOR MULTIPLE IDs
              .where("TYPE", whereIn: allowedTypes)
              .get();
          if (stockSnapshot.docs.isEmpty) {
            print("No STOCK found for region: $regionIds");
            return;
          }

          /// 🔁 LOOP ALL STOCK DOCS
          for (var stockDoc in stockSnapshot.docs) {
            await stockDoc.reference.collection("PRODUCTS").doc(couponId).set({
              ...couponData, // FULL COPY
              "TYPE": "COUPON",
              "STOCK": 0,
              "UPDATED_AT": DateTime.now(),
            }, SetOptions(merge: true));
          }
        } catch (e) {
          print("Stock update error: $e");
        }
      }

      /// = = = = = = = = = = = = = = = = = EDIT MODE = = = = = = = = = = = = = = = = =
      if (isCouponEditMode) {
        final regionId = editingCouponRegionId;
        final regionName = editingCouponRegionName;

        final couponPrice =
            double.tryParse(getPriceController(regionId).text) ?? 0.0;

        final leafCount =
            int.tryParse(getWaterPriceController(regionId).text) ?? 0;

        final couponData = {
          "BOTTLE_COUNT": 0,
          "COUPON_ID": editingCouponId,
          "COUPON_IMAGE": productImageUrl,
          "COUPON_LEAF_CALCULATION_PRICE": couponPrice,
          "COUPON_PRICE": couponPrice,
          "DESCRIPTION": productDescriptionController.text.trim(),
          "LEAF_COUNT": leafCount,
          "NAME": productNameController.text.trim(),
          "REGION": regionName,
          "REGION_ID": regionId,
          "SERIAL_NUMBER": couponSeriesController.text.trim(),
          "SYMBOL": "AED",
          "UPDATED_TIME": DateTime.now(),
        };

        /// UPDATE COUPON
        await db
            .collection("COUPONS")
            .doc(editingCouponDocId)
            .set(couponData, SetOptions(merge: true));

        /// UPDATE STOCK
        await updateStock(
          regionIds: regionId,
          regionName: regionName,
          couponId: editingCouponId,
          couponData: couponData,
        );
      }

      /// = = = = = = = = = = = = = = = = = ADD MODE = = = = = = = = = = = = = = = = =
      else {
        final selectedRegions = selectedRegionsForProduct;

        for (var region in selectedRegions) {
          final regionId = region.regionId;
          final regionName = region.regionName;
          final couponId = DateTime.now().millisecondsSinceEpoch.toString();

          final couponPrice =
              double.tryParse(getPriceController(regionId).text) ?? 0.0;

          final leafCount =
              int.tryParse(getWaterPriceController(regionId).text) ?? 0;
          int.tryParse(getWaterPriceController(regionId).text) ?? 0;

          final regionDocId = couponId;

          final couponData = {
            "BOTTLE_COUNT": 0,
            "COUPON_ID": couponId,
            "COUPON_IMAGE": productImageUrl,
            "COUPON_LEAF_CALCULATION_PRICE": couponPrice,
            "COUPON_PRICE": couponPrice,
            "DESCRIPTION": productDescriptionController.text.trim(),
            "LEAF_COUNT": leafCount,
            "NAME": productNameController.text.trim(),
            "REGION": regionName,
            "REGION_ID": regionId,
            "SERIAL_NUMBER": couponSeriesController.text.trim(),
            "SYMBOL": "AED",
            "ADDED_BY": userId,
            "ADDED_BY_NAME": userName,
            "ADDED_ADMIN_TYPE": jobRole,
            "ADDED_TIME": DateTime.now(),
            if (_selectedCouponProducts.isNotEmpty)
              "COUPON_PRODUCTS": {
                for (var cp in _selectedCouponProducts)
                  cp['PRODUCT_ID']: {
                    "NAME": cp['NAME'],
                    "CATEGORY": cp['CATEGORY'],
                    "PRICE": cp['PRICE'],
                    "PRODUCT_ID": cp['PRODUCT_ID'],
                    "QUANTITY": cp['QUANTITY'],
                    "RETURN_PRODUCT_ID": cp['RETURN_PRODUCT_ID'],
                    "COUPON_ID": couponId,
                  }
              },
          };

          /// ADD COUPON
          await db
              .collection("COUPONS")
              .doc(regionDocId)
              .set(couponData, SetOptions(merge: true));

          /// UPDATE STOCK (ALL STOCK DOCS IN REGION)
          await updateStock(
            regionIds: regionId,
            regionName: regionName,
            couponId: couponId,
            couponData: couponData,
          );
        }
      }

      /// = = = = = = = = = = = = = = = = = REFRESH = = = = = = = = = = = = = = =
      await fetchAdminCoupons(showLoader: false);
      clearCoupon();
    } catch (e) {
      print("Error adding coupon: $e");
      rethrow;
    } finally {
      isLoadingAddCoupon = false;
      notifyListeners();
    }
  }

  bool isLoadingAdminCoupons = false;
  List<Map<String, dynamic>> adminCouponsList = [];
  String _selectedCouponRegionFilter = 'All';

  String get selectedCouponRegionFilter => _selectedCouponRegionFilter;

  void updateCouponRegionFilter(String regionName) {
    _selectedCouponRegionFilter = regionName;
    notifyListeners();
  }

  Future<void> fetchAdminCoupons({bool showLoader = true}) async {
    try {
      if (showLoader) {
        isLoadingAdminCoupons = true;
        notifyListeners();
      }

      final snapshot = await db
          .collection("COUPONS")
          // .orderBy("ADDED_TIME", descending: true)

          .get();

      adminCouponsList = snapshot.docs.map((doc) {
        final map = doc.data();
        return {
          "DOC_ID": doc.id,
          "BOTTLE_COUNT": map["BOTTLE_COUNT"] ?? 0,
          "COUPON_ID": map["COUPON_ID"] ?? "",
          "COUPON_LEAF_CALCULATION_PRICE":
              map["COUPON_LEAF_CALCULATION_PRICE"] ?? 0,
          "LEAF_COUNT": map["LEAF_COUNT"] ?? 0,
          "NAME": map["NAME"] ?? "",
          "DESCRIPTION": map["DESCRIPTION"] ?? "",
          "COUPON_IMAGE": map["COUPON_IMAGE"] ?? "",
          "SERIAL_NUMBER": map["SERIAL_NUMBER"] ?? map["COUPON_SERIES"] ?? "",
          "COUPON_PRICE": map["COUPON_PRICE"] ?? 0,
          "REGION": map["REGION"] ?? "",
          "REGION_ID": map["REGION_ID"] ?? "",
          "SYMBOL": map["SYMBOL"] ?? "AED",
          "ADDED_TIME": map["ADDED_TIME"],
        };
      }).toList();

      // Debug: Print regional coupon counts
      final Map<String, int> regionalCounts = {};
      for (var coupon in adminCouponsList) {
        String r = coupon["REGION"] ?? "Unknown Region";
        regionalCounts[r] = (regionalCounts[r] ?? 0) + 1;
        print(
            "Coupon Found: Name: ${coupon['NAME']}, Region: $r, DocID: ${coupon['DOC_ID']}");
      }
      print("Regional Coupon Summary: $regionalCounts");
    } catch (e) {
      print("Error fetching admin coupons: $e");
      adminCouponsList = [];
    } finally {
      isLoadingAdminCoupons = false;
      notifyListeners();
    }
  }

  void clearCoupon() {
    productNameController.clear();
    productDescriptionController.clear();
    couponSeriesController.clear();
    selectedProductImage = null;
    isLoadingAddCoupon = false;

    for (var region in _regionsList) {
      getWaterPriceController(region.regionId).clear();
      getPriceController(region.regionId).clear();
      getDiscountController(region.regionId).clear();
      getOfferPriceController(region.regionId).clear();
    }

    stopCouponEditMode();

    notifyListeners();
  }

  Future<void> deleteCouponByDocId(String docId) async {
    try {
      /// ================= FIND COUPON =================
      final couponIndex =
          adminCouponsList.indexWhere((c) => c["DOC_ID"] == docId);

      String baseCouponId = docId;
      String regionId = "";

      if (couponIndex != -1) {
        baseCouponId = (adminCouponsList[couponIndex]["COUPON_ID"] ?? "")
            .toString()
            .trim();

        regionId = (adminCouponsList[couponIndex]["REGION_ID"] ?? "")
            .toString()
            .trim();
      }

      print("🗑 Coupon ID: $baseCouponId");
      print("📍 Region ID: $regionId");

      /// ================= REMOVE FROM UI =================
      adminCouponsList.removeWhere(
        (coupon) => (coupon["DOC_ID"] ?? "").toString() == docId,
      );
      adminCouponsList = List.from(adminCouponsList);
      notifyListeners();

      /// ================= DELETE FROM COUPONS =================
      await db.collection("COUPONS").doc(docId).delete();

      /// ================= FILTER STOCKS BY REGION =================
      QuerySnapshot stockSnapshot = await db
          .collection("STOCKS")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      /// ================= DELETE FROM MATCHED STOCKS =================
      await Future.wait(stockSnapshot.docs.map((stockDoc) async {
        try {
          final productRef =
              stockDoc.reference.collection("PRODUCTS").doc(baseCouponId);

          final docSnap = await productRef.get();

          if (docSnap.exists) {
            await productRef.delete();
            print("✅ Deleted from STOCK: ${stockDoc.id}");
          } else {
            print("❌ Not found in STOCK: ${stockDoc.id}");
          }
        } catch (e) {
          print("🔥 Error in stock ${stockDoc.id}: $e");
        }
      }));

      print("🎉 Completed deletion");
    } catch (e) {
      print("❌ Error: $e");
      await fetchAdminCoupons(); // fallback
    }
  }

  Future<void> updateCouponByDocId({
    required String docId,
    required String name,
    required String description,
    required String serialNumber,
    required int leafCount,
    required double couponPrice,
  }) async {
    await db.collection("COUPONS").doc(docId).set({
      "NAME": name,
      "DESCRIPTION": description,
      "SERIAL_NUMBER": serialNumber,
      "LEAF_COUNT": leafCount,
      "COUPON_PRICE": couponPrice,
      "COUPON_LEAF_CALCULATION_PRICE": couponPrice,
      "SYMBOL": "AED",
      "BOTTLE_COUNT": 0,
      "UPDATED_TIME": DateTime.now(),
    }, SetOptions(merge: true));

    await fetchAdminCoupons();
  }

  ValueNotifier<String?> selectedPendingTaskRegion =
      ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedPendingTaskRoute =
      ValueNotifier<String?>(null);

  ValueNotifier<String?> selectedActivityComplaint =
      ValueNotifier<String?>(null);

  String? selectedActivityRegionn;
  String? selectedActivityRoutee;
  String? selectedActivityComplaintt;

  int pendingTaskPageSize = 10;

  DocumentSnapshot? pendingTaskLastDocument;
  List<List<DocumentSnapshot>> pendingTaskPages = [];
  int pendingTaskCurrentPageIndex = 0;
  bool isLoadingFetchPendingTask = false;
  int pendingTaskDocCount = 0;
  List<ServiceAgreementModel> serviceAgreementReportList = [];
  List<ServiceAgreementModel> filterServiceAgreementReportList = [];

  TextEditingController agreementSearchController = TextEditingController();
  String _selectedServiceAgreementFilter = 'New';

  String get selectedServiceAgreementFilter => _selectedServiceAgreementFilter;

  void setSelectedServiceAgreementFilter(String filter, BuildContext context) {
    _selectedServiceAgreementFilter = filter;
    // fetchInitialServiceAgreements();
    notifyListeners();
  }

  // fetchInitialPendingTasks(
  //     String type, BuildContext context) async {
  //   await applyInitialPendingFilter(type, context);
  // }
  //
  // int totalAgreementsCount = 0;
  // bool isAgreementFilterBool = false;
  //
  // Future<void> fetchCountOfTotalAgreements(String callType,BuildContext context) async {
  //   if (isLoadingFetchPendingTask) {
  //     print("Already loading, skipping count fetch for $callType");
  //     return;
  //   }
  //
  //   print("Fetching count of total agreements for call type: $callType");
  //   totalAgreementsCount = 0;
  //
  //   // Clear cache when fetching new count as filters might have changed
  //   pendingTaskPages.clear();
  //   pendingTaskCurrentPageIndex = -1;
  //
  //   var query = db
  //       .collection("SERVICE_AGREEMENTS")
  //       .where("AGREEMENT_TYPE", isEqualTo: callType);
  //
  //   if (fromDate != null) {
  //     query = query.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
  //     isAgreementFilterBool = true;
  //     print("Applied fromDate filter............: $fromDate");
  //   }
  //   if (toDate != null) {
  //     DateTime endOfDay =
  //     DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
  //     query = query.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //     isAgreementFilterBool = true;
  //     print("Applied toDate filter...............: $endOfDay");
  //   }
  //
  //   // Apply region filter
  //   // if (selectedPendingTaskRegion.value != null &&
  //   //     selectedPendingTaskRegion.value!.isNotEmpty &&
  //   //     selectedPendingTaskRegion.value != "Select Region") {
  //   //   query =
  //   //       query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
  //   //   isAgreementFilterBool = true;
  //   //   print("Applied region filter: ${selectedPendingTaskRegion.value}");
  //   // }
  //
  //   // Apply route filter
  //   // if (selectedPendingTaskRoute.value != null &&
  //   //     selectedPendingTaskRoute.value!.isNotEmpty &&
  //   //     selectedPendingTaskRoute.value != "Select Route") {
  //   //   query = query.where("ROUTE_NUMBER",
  //   //       isEqualTo: selectedPendingTaskRoute.value);
  //   //   isAgreementFilterBool = true;
  //   //   print("Applied route filter: ${selectedPendingTaskRoute.value}");
  //   // }
  //
  //   // Get total count of matching documents
  //   print("pendingTaskPageSize: $pendingTaskPageSize");
  //   final countQuery = query.count();
  //   final countSnapshot = await countQuery.get();
  //   print("countSnapshot.count ${countSnapshot.count}");
  //   totalAgreementsCount = countSnapshot.count ?? 0;
  //   pendingTaskDocCount = totalAgreementsCount; // Sync the counts
  //   print("Total documents found: $totalAgreementsCount");
  //   notifyListeners();
  // }
  //
  // Future<void> applyInitialPendingFilter(
  //     String callType, BuildContext context) async {
  //   if (isLoadingFetchPendingTask) return;
  //   serviceAgreementReportList.clear();
  //   filterServiceAgreementReportList.clear();
  //   isLoadingFetchPendingTask = true;
  //   notifyListeners();
  //
  //   try {
  //     // Base query
  //     var query = db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("AGREEMENT_TYPE", isEqualTo: callType);
  //
  //     // query.get().then((value) {
  //     //   print("Fetched ${value.docs.length} documents with applied filters callType $callType");
  //     // });
  //
  //     // if (fromWhere != "home") {
  //     //   final activityLogsPro =
  //     //   Provider.of<ActivityLogsProvider>(context, listen: false);
  //     //
  //     //   print("heree" + activityLogsPro.selectedCustomerID.toString());
  //     //
  //     //   query = query.where(
  //     //     "CUSTOMER_ID",
  //     //     isEqualTo: activityLogsPro.selectedCustomerID,
  //     //   );
  //     // }
  //     // Apply search filter
  //     if (agreementSearchController.text.isNotEmpty) {
  //       query = query.where("SEARCHABLE_FIELD",
  //           arrayContainsAny: [agreementSearchController.text]);
  //       print("Applied search filter: ${agreementSearchController.text}");
  //     }
  //
  //     // Apply date range filters
  //
  //     // if (fromDate != null) {
  //     //   query = query.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
  //     //   isAgreementFilterBool = true;
  //     //   print("Applied fromDate filter: $fromDate");
  //     // }
  //     // if (toDate != null) {
  //     //   DateTime endOfDay =
  //     //   DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
  //     //   query = query.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //     //   isAgreementFilterBool = true;
  //     //   print("Applied toDate filter: $endOfDay");
  //     // }
  //
  //     // Apply region filter
  //     // if (selectedPendingTaskRegion.value != null &&
  //     //     selectedPendingTaskRegion.value!.isNotEmpty &&
  //     //     selectedPendingTaskRegion.value != "Select Region") {
  //     //   query =
  //     //       query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
  //     //   isAgreementFilterBool = true;
  //     //   print("Applied region filter: ${selectedPendingTaskRegion.value}");
  //     // }
  //
  //     // Apply route filter
  //     // if (selectedPendingTaskRoute.value != null &&
  //     //     selectedPendingTaskRoute.value!.isNotEmpty &&
  //     //     selectedPendingTaskRoute.value != "Select Route") {
  //     //   query = query.where("ROUTE_NUMBER",
  //     //       isEqualTo: selectedPendingTaskRoute.value);
  //     //   isAgreementFilterBool = true;
  //     //   print("Applied route filter: ${selectedPendingTaskRoute.value}");
  //     // }
  //     // Get total count of matching documents
  //     final countQuery = query.count();
  //     final countSnapshot = await countQuery.get();
  //     totalAgreementsCount = countSnapshot.count ?? 0;
  //     pendingTaskDocCount = totalAgreementsCount;
  //     notifyListeners();
  //     int totalDocs = countSnapshot.count ?? 0;
  //     print("Total documents found:........... $totalDocs");
  //
  //     Future.microtask(() async {
  //       try {
  //
  //         final pageQuery = query.orderBy("ADDED_BY_DATE", descending: true)
  //             .limit(pendingTaskPageSize);
  //         final value = await pageQuery.get();
  //         final matchedDocs = value.docs;
  //         print("wwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwww count ${value.docs.length}");
  //         if (matchedDocs.isNotEmpty) {
  //           pendingTaskPages.clear();
  //           serviceAgreementReportList.clear();
  //           filterServiceAgreementReportList.clear();
  //           pendingTaskPages = [matchedDocs];
  //           pendingTaskCurrentPageIndex = 0;
  //           pendingTaskLastDocument = matchedDocs.last;
  //           processFetchedActivities(matchedDocs);
  //         } else {
  //           serviceAgreementReportList.clear();
  //           filterServiceAgreementReportList.clear();
  //           print(
  //               "No documents found with the applied filters for CALL_TYPE: $callType");
  //         }
  //       } catch (e) {
  //         // handle
  //         print("Errorrrrr : MatchedDoc error : $e");
  //       }
  //     });
  //
  //
  //
  //
  //     // Final query with ordering and pagination
  //     // query = query
  //     //     .orderBy("ADDED_BY_DATE", descending: true)
  //     //     .limit(pendingTaskPageSize);
  //     //
  //     // // Execute query
  //     // final value = await query.get();
  //     // List<QueryDocumentSnapshot> matchedDocs = value.docs;
  //     // print("Fetched ${matchedDocs.length} documents with applied filters");
  //
  //
  //   } catch (e) {
  //     print("Unable to fetch the activities with filters: $e");
  //     serviceAgreementReportList.clear();
  //     filterServiceAgreementReportList.clear();
  //   } finally {
  //     isLoadingFetchPendingTask = false;
  //     notifyListeners();
  //   }
  // }
  //
  // Future<void> processFetchedActivities(List<DocumentSnapshot> docs ) async {
  //   print("processFetchedActivities running...  docs=${docs.length}");
  //
  //   if (docs.isEmpty) {
  //     pendingTaskLastDocument = null;
  //     serviceAgreementReportList = [];
  //     filterServiceAgreementReportList = [];
  //     // Don't reset pendingTaskDocCount here as it might be a cached empty page
  //     // The count should only be reset during fresh fetches
  //     isLoadingFetchPendingTask = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   try {
  //     // convert DocumentSnapshot -> Map (serializable)
  //     final docsData = docs.map((d) {
  //       final data = (d.data() as Map<String, dynamic>).map(
  //             (k, v) => MapEntry(k.toString(), v),
  //       );
  //       data['_id'] = d.id;
  //       return data;
  //     }).toList();
  //
  //     // starting serial number
  //     final startSerial = pendingTaskCurrentPageIndex * pendingTaskPageSize + 1;
  //     print("startSerial calculation: $startSerial (pageIndex: $pendingTaskCurrentPageIndex, pageSize: $pendingTaskPageSize)");
  //     // offload heavy parsing to isolate
  //     final parsedData = await compute(
  //       _parseAgreementsIsolate,
  //       {
  //         'docs': docsData,
  //         'startSerial': startSerial,
  //       },
  //     );
  //
  //     // convert back into models on main thread (cheap)
  //     final newList = parsedData
  //         .asMap()
  //         .entries
  //         .map((entry) {
  //       final index = startSerial - 1 + entry.key;
  //       print("fromMap: entry.key=${entry.key}, index=$index, startSerial=$startSerial");
  //       print("fromMap: map serialNumber=${entry.value['serialNumber']}");
  //       final model = ServiceAgreementModel.fromMap(entry.value, index);
  //       print("fromMap: model serialNumber=${model.serialNumber}");
  //       return model;
  //     })
  //         .toList();
  //
  //     serviceAgreementReportList = newList;
  //     filterServiceAgreementReportList = List.from(newList);
  //
  //     // update last doc for pagination
  //     pendingTaskLastDocument = docs.isNotEmpty ? docs.last : null;
  //
  //     // done
  //     isLoadingFetchPendingTask = false;
  //     notifyListeners();
  //   } catch (e, st) {
  //     print("Error in processFetchedActivities: $e\n$st");
  //     isLoadingFetchPendingTask = false;
  //     notifyListeners();
  //   }
  // }
  //
  // List<Map<String, dynamic>> _parseAgreementsIsolate(Map<String, dynamic> message) {
  //   final docsData = (message['docs'] as List).cast<Map<String, dynamic>>();
  //   final startSerial = message['startSerial'] as int;
  //   print("Isolate: startSerial = $startSerial, docs count = ${docsData.length}");
  //
  //   final List<Map<String, dynamic>> parsed = [];
  //   for (var i = 0; i < docsData.length; i++) {
  //     final map = Map<String, dynamic>.from(docsData[i]);
  //     map['serialNumber'] = startSerial + i; // add serial number
  //     print("Isolate: serialNumber for item $i = ${startSerial + i}");
  //     print("Isolate: map serialNumber = ${map['serialNumber']}");
  //     parsed.add(map);
  //   }
  //   return parsed;
  // }
  //
  // void fetchPreviousActivity() {
  //   print("Previous activity");
  //
  //   if (pendingTaskCurrentPageIndex == 0) return;
  //
  //   pendingTaskCurrentPageIndex--;
  //
  //   serviceAgreementReportList.clear();
  //   filterServiceAgreementReportList.clear();
  //
  //   if (pendingTaskPages.isNotEmpty && pendingTaskCurrentPageIndex < pendingTaskPages.length) {
  //     final currentPageDocs = pendingTaskPages[pendingTaskCurrentPageIndex];
  //
  //     if (currentPageDocs.isNotEmpty) {
  //       pendingTaskLastDocument = currentPageDocs.last;
  //       processFetchedActivities(currentPageDocs);
  //     } else {
  //       print("Cached page $pendingTaskCurrentPageIndex is empty; refetching...");
  //       fetchActivityAtPage(pendingTaskCurrentPageIndex, selectedServiceAgreementFilter);
  //       return;
  //     }
  //   } else {
  //     print("Previous page $pendingTaskCurrentPageIndex not cached; refetching...");
  //     fetchActivityAtPage(pendingTaskCurrentPageIndex, selectedServiceAgreementFilter);
  //     return;
  //   }
  //
  //   notifyListeners();
  // }
  //
  // Future<void> fetchNextActivity(String callType) async {
  //   print("Next activity fetch started");
  //   print("pendingTaskDocCount: $pendingTaskDocCount");
  //   print("pendingTaskPageSize: $pendingTaskPageSize");
  //
  //   int totalPages = (pendingTaskDocCount / pendingTaskPageSize).ceil();
  //   print(
  //       "Total pages: $totalPages, Current page: $pendingTaskCurrentPageIndex");
  //   if (pendingTaskCurrentPageIndex >= totalPages) {
  //     print("Reached end of pages");
  //     return;
  //   }
  //
  //   isLoadingFetchPendingTask = true;
  //   notifyListeners();
  //
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     String userID = prefs.getString('id') ?? 'Unknown';
  //     print("User ID: $userID");
  //
  //     var query = db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("AGREEMENT_TYPE", isEqualTo: callType);
  //     // .where("SPECIFIED_ASSIGNED_ID", isEqualTo: userID);
  //
  //     if (agreementSearchController.text.isNotEmpty) {
  //       query = query.where("SEARCHABLE_FIELD",
  //           arrayContainsAny: [agreementSearchController.text]);
  //       print("Applied search filter: ${agreementSearchController.text}");
  //     }
  //
  //     // if (fromDate != null) {
  //     //   query = query.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
  //     //   print("Applied fromDate filter: $fromDate");
  //     // }
  //     // if (toDate != null) {
  //     //   DateTime endOfDay =
  //     //   DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
  //     //   query = query.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //     //   print("Applied toDate filter: $endOfDay");
  //     // }
  //
  //     // if (selectedPendingTaskRegion.value != null &&
  //     //     selectedPendingTaskRegion.value!.isNotEmpty &&
  //     //     selectedPendingTaskRegion.value != "Select Region") {
  //     //   query =
  //     //       query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
  //     //   print("Applied region filter: ${selectedPendingTaskRegion.value}");
  //     // }
  //     //
  //     // if (selectedPendingTaskRoute.value != null &&
  //     //     selectedPendingTaskRoute.value!.isNotEmpty &&
  //     //     selectedPendingTaskRoute.value != "Select Route") {
  //     //   query = query.where("ROUTE", isEqualTo: selectedPendingTaskRoute.value);
  //     //   print("Applied route filter: ${selectedPendingTaskRoute.value}");
  //     // }
  //
  //     query = query
  //         .orderBy("ADDED_BY_DATE", descending: true)
  //         .startAfterDocument(pendingTaskLastDocument!)
  //         .limit(pendingTaskPageSize);
  //
  //     final value = await query.get();
  //     List<QueryDocumentSnapshot> matchedDocs = value.docs;
  //     print("Fetched ${matchedDocs.length} documents");
  //
  //     if (matchedDocs.isNotEmpty) {
  //       pendingTaskPages.add(matchedDocs);
  //       pendingTaskLastDocument = matchedDocs.last;
  //       pendingTaskCurrentPageIndex++;
  //       processFetchedActivities(matchedDocs);
  //       print(
  //           "Fetched ${matchedDocs.length} documents for page $pendingTaskCurrentPageIndex");
  //     } else {
  //       print("No more documents to load");
  //     }
  //   } catch (error) {
  //     print("Failed to fetch next activity: $error");
  //   } finally {
  //     isLoadingFetchPendingTask = false;
  //     notifyListeners();
  //   }
  // }
  //
  // Future<void> fetchActivityAtPage(int pageIndex, String callType) async {
  //   // Validate pageIndex
  //   if (pageIndex < 0 ||
  //       pageIndex >= (pendingTaskDocCount / pendingTaskPageSize).ceil()) {
  //     print("Invalid pageIndex: $pageIndex, max pages: ${(pendingTaskDocCount / pendingTaskPageSize).ceil()}");
  //     return;
  //   }
  //
  //   print("Fetching page: $pageIndex, PageSize: $pendingTaskPageSize, CallType: $callType");
  //
  //   // Check if the page is already cached and has data
  //   if (pageIndex < pendingTaskPages.length &&
  //       pendingTaskPages[pageIndex].isNotEmpty) {
  //     print("Using cached page $pageIndex");
  //     isLoadingFetchPendingTask = true;
  //     notifyListeners();
  //     pendingTaskCurrentPageIndex = pageIndex;
  //     await processFetchedActivities(pendingTaskPages[pageIndex]);
  //     isLoadingFetchPendingTask = false;
  //     notifyListeners();
  //     return;
  //   } else if (pageIndex < pendingTaskPages.length &&
  //       pendingTaskPages[pageIndex].isEmpty) {
  //     print("Cached page $pageIndex is empty, refetching...");
  //     // Remove the empty cached page so it gets refetched
  //     pendingTaskPages[pageIndex] = [];
  //   }
  //
  //   // Prevent concurrent fetches
  //   if (isLoadingFetchPendingTask) {
  //     print("Fetch skipped: Already loading for page $pageIndex");
  //     return;
  //   }
  //
  //   isLoadingFetchPendingTask = true;
  //   notifyListeners();
  //
  //   try {
  //     // Fetch the specific page directly
  //     await fetchSpecificPage(pageIndex, callType);
  //
  //     // Check if the page was successfully fetched
  //     if (pageIndex < pendingTaskPages.length) {
  //       pendingTaskCurrentPageIndex = pageIndex;
  //       await processFetchedActivities(pendingTaskPages[pageIndex]);
  //     } else {
  //       print("Failed to fetch page $pageIndex: Not added to pendingTaskPages");
  //     }
  //   } catch (e) {
  //     print("Error fetching page $pageIndex: $e");
  //   } finally {
  //     isLoadingFetchPendingTask = false;
  //     notifyListeners();
  //   }
  // }
  //
  // Future<void> fetchSpecificPage(int pageIndex, String callType) async {
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     String userID = prefs.getString('id') ?? 'Unknown';
  //     print("Fetching specific page: $pageIndex for callType: $callType");
  //
  //     // Build the base query with all filters (same as fetchNextActivity)
  //     var query = db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("AGREEMENT_TYPE", isEqualTo: callType);
  //
  //     // Apply search filter
  //     if (agreementSearchController.text.isNotEmpty) {
  //       query = query.where("SEARCHABLE_FIELD",
  //           arrayContainsAny: [agreementSearchController.text]);
  //     }
  //
  //     // Apply date filters
  //     // if (fromDate != null) {
  //     //   query = query.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
  //     // }
  //     // if (toDate != null) {
  //     //   DateTime endOfDay =
  //     //   DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
  //     //   query = query.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
  //     // }
  //
  //     // Apply region filter
  //     // if (selectedPendingTaskRegion.value != null &&
  //     //     selectedPendingTaskRegion.value!.isNotEmpty &&
  //     //     selectedPendingTaskRegion.value != "Select Region") {
  //     //   query =
  //     //       query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
  //     // }
  //
  //     // Apply route filter
  //     // if (selectedPendingTaskRoute.value != null &&
  //     //     selectedPendingTaskRoute.value!.isNotEmpty &&
  //     //     selectedPendingTaskRoute.value != "Select Route") {
  //     //   query = query.where("ROUTE", isEqualTo: selectedPendingTaskRoute.value);
  //     // }
  //
  //     // Order by date descending
  //     query = query.orderBy("ADDED_BY_DATE", descending: true);
  //
  //     // For direct page navigation, we need to skip to the specific page
  //     // Calculate how many documents to skip
  //     int documentsToSkip = pageIndex * pendingTaskPageSize;
  //
  //     if (documentsToSkip > 0) {
  //       // Get a cursor document by fetching documents up to the skip position
  //       var cursorQuery = query.limit(documentsToSkip);
  //       var cursorSnapshot = await cursorQuery.get();
  //
  //       if (cursorSnapshot.docs.length == documentsToSkip) {
  //         // Use the last document as cursor for the actual query
  //         query = query.startAfterDocument(cursorSnapshot.docs.last);
  //       } else {
  //         // Not enough documents to skip to this page
  //         print("Not enough documents to reach page $pageIndex");
  //         return;
  //       }
  //     }
  //
  //     // Limit to page size
  //     query = query.limit(pendingTaskPageSize);
  //
  //     // Execute the query
  //     final snapshot = await query.get();
  //     final documents = snapshot.docs;
  //     print("Fetched ${documents.length} documents for page $pageIndex");
  //
  //     // Ensure pendingTaskPages has enough slots
  //     while (pendingTaskPages.length <= pageIndex) {
  //       pendingTaskPages.add([]); // Add empty lists for unfetched pages
  //     }
  //
  //     // Store the fetched documents
  //     pendingTaskPages[pageIndex] = documents;
  //   } catch (e) {
  //     print("Error fetching specific page $pageIndex: $e");
  //     throw e;
  //   }
  // }
  //
  // Future<List<ServiceAgreementModel>> searchAllServiceAgreements({
  //   String? queryText,
  //   String? regionQuery,
  //   String? salesManQuery,
  //   String? customerTypeQuery,
  //   String? serviceDayQuery,
  //   String? routeNumber,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   int page = 0,
  // }) async {
  //   try {
  //     //  Step 1: Build filters
  //     final filterableFields = {
  //       'ROUTE_NUMBER': (routeNumber == null || routeNumber == "Route") ? null : routeNumber,
  //       'REGION': (regionQuery == null || regionQuery == "Region") ? null : regionQuery,
  //       'ADDED_BY_NAME': (salesManQuery == null || salesManQuery == "Salesman") ? null : salesManQuery,
  //       'CUSTOMER_CATEGORY': (customerTypeQuery == null || customerTypeQuery == "Customer Type") ? null : customerTypeQuery,
  //       'DELIVERY_DAY': (serviceDayQuery == null || serviceDayQuery == "Service Day") ? null : serviceDayQuery,
  //     };
  //
  //     List<String> filtersList = [];
  //
  //     filterableFields.forEach((key, value) {
  //       if (value != null && value.toString().trim().isNotEmpty) {
  //         // if (key == 'DSR_BOTTLES') {
  //         //   filtersList.add('$key = $value'); // numeric filter
  //         // } else {
  //         filtersList.add('$key:"$value"');
  //         // }
  //       }
  //     });
  //
  //     //  Step 2: Date filter
  //     if (fromDate != null && toDate != null) {
  //       filtersList.add(
  //         'ADDED_DATE >= ${fromDate.millisecondsSinceEpoch} AND ADDED_DATE <= ${toDate.millisecondsSinceEpoch}',
  //       );
  //     }
  //
  //     final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
  //     if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
  //       print("⚠️ No filters and no queryText — skipping Algolia request.");
  //       return [];
  //     }
  //
  //     print("📌 Final Filters sent to Algolia: $filters");
  //
  //     //  Step 3: Build request
  //     final searchParams = SearchForHits(
  //       indexName: 'customer care advanced search',
  //       query: queryText?.trim() ?? "",
  //       hitsPerPage: customersPageSize,
  //       page: page,
  //       filters: filters,
  //     );
  //
  //     final response = await _client.search(
  //       searchMethodParams: SearchMethodParams(requests: [searchParams]),
  //     );
  //
  //     final result = response.results.first;
  //     final hits = result['hits'] as List;
  //
  //     //  Step 4: Pagination meta
  //     customersDocCount = result['nbHits'] ?? hits.length;
  //     customersTotalPages = result['nbPages'] ?? 1;
  //     customersCurrentPageIndex = result['page'] ?? 0;
  //
  //     //  Step 5: Map results safely
  //     return  hits.asMap().entries.map((entry) {
  //       final index = entry.key;
  //       final hit = entry.value as Map;
  //       return ServiceAgreementModel.fromMap(Map<String, dynamic>.from(hit), index);
  //     }).toList();
  //
  //
  //   } catch (e, st) {
  //     print("Algolia search error: $e\n$st");
  //     return [];
  //   }
  // }

  // -------------------- Service Agreement Pagination --------------------

  int serviceAgreementPageSize = 100;
  int serviceAgreementCurrentPageIndex = 0;
  int serviceAgreementTotalPages = 0;
  int serviceAgreementDocCount = 0;

  bool isLoadingServiceAgreements = false;
  bool isUsingAlgoliaForAgreements = false;

  void _processFetchedDataForServiceAgreements(
      List<ServiceAgreementModel> results) {
    serviceAgreementReportList = results;
    filterServiceAgreementReportList =
        List<ServiceAgreementModel>.from(results);
    notifyListeners();
  }

  void assignSerialNumbersAgreements(List<ServiceAgreementModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  bool hasActiveAgreementFilters({
    String? queryText,
    String? regionQuery,
    String? salesManQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
    String? productName,
    String? staffType,
    String? serviceAgreementType,
  }) {
    return [
      queryText,
      regionQuery,
      salesManQuery,
      customerTypeQuery,
      serviceDayQuery,
      routeNumber,
      fromDate,
      toDate,
      productName,
      staffType,
      serviceAgreementType,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  Future<void> fetchInitialServiceAgreements({
    String? queryText,
    String? regionQuery,
    String? salesManQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? productName,
    String? routeNumber,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? serviceAgreementType,
  }) async {
    isLoadingServiceAgreements = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveAgreementFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        salesManQuery: salesManQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
        productName: productName,
        staffType: staffType,
        serviceAgreementType: serviceAgreementType,
      );

      if (!hasFilters) {
        isUsingAlgoliaForAgreements = false;
        serviceAgreementReportList.clear();
        filterServiceAgreementReportList.clear();
        serviceAgreementCurrentPageIndex = 0;
        serviceAgreementTotalPages = 0;
        serviceAgreementDocCount = 0;
      } else {
        isUsingAlgoliaForAgreements = true;
        serviceAgreementCurrentPageIndex = 0;

        final results = await searchAllServiceAgreements(
          queryText: queryText,
          regionQuery: regionQuery,
          // salesManQuery: salesManQuery,
          customerTypeQuery: customerTypeQuery,
          serviceDayQuery: serviceDayQuery,
          routeNumber: routeNumber,
          productName: productName,
          staffType: staffType,
          fromDate: fromDate,
          toDate: toDate,
          serviceAgreementType: serviceAgreementType,
          page: 0,
        );

        assignSerialNumbersAgreements(results, start: 1);
        _processFetchedDataForServiceAgreements(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialServiceAgreements: $e\n$st");
    } finally {
      isLoadingServiceAgreements = false;
      notifyListeners();
    }
  }

  Future<void> fetchServiceAgreementsAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? salesManQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? productName,
    String? routeNumber,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? serviceAgreementType,
  }) async {
    if (!isUsingAlgoliaForAgreements) return;
    if (pageIndex < 0 || pageIndex >= serviceAgreementTotalPages) return;

    isLoadingServiceAgreements = true;
    notifyListeners();

    try {
      final results = await searchAllServiceAgreements(
        page: pageIndex,
        queryText: queryText,
        regionQuery: regionQuery,
        // salesManQuery: salesManQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        routeNumber: routeNumber,
        productName: productName,
        staffType: staffType,
        fromDate: fromDate,
        toDate: toDate,
        serviceAgreementType: serviceAgreementType,
      );

      assignSerialNumbersAgreements(
        results,
        start: pageIndex * serviceAgreementPageSize + 1,
      );

      serviceAgreementCurrentPageIndex = pageIndex;
      _processFetchedDataForServiceAgreements(results);
    } catch (e) {
      print("Error fetching service agreements page $pageIndex: $e");
    } finally {
      isLoadingServiceAgreements = false;
      notifyListeners();
    }
  }

  Future<List<ServiceAgreementModel>> searchAllServiceAgreements({
    String? queryText,
    String? regionQuery,
    String? salesManQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? productName,
    String? routeNumber,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? serviceAgreementType,
    int page = 0,
  }) async {
    try {
      final filterableFields = {
        'AGREEMENT_TYPE':
            (serviceAgreementType == null || serviceAgreementType == "")
                ? null
                : serviceAgreementType,
        'ROUTE_NUMBER': (routeNumber == null || routeNumber == "Route")
            ? null
            : routeNumber,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'ADDED_BY_NAME': (salesManQuery == null || salesManQuery == "Salesman")
            ? null
            : salesManQuery,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
        'DELIVERY_DAY':
            (serviceDayQuery == null || serviceDayQuery == "Service Day")
                ? null
                : serviceDayQuery,
        'ADDED_ADMIN_TYPE':
            (staffType == null || staffType == "Staff Type") ? null : staffType,
        'PRODUCT_IDS': (productName == null || productName == "Products")
            ? null
            : productName,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        final startOfDay = "${fromDate.year}-${fromDate.month.toString().padLeft(2,'0')}-${fromDate.day.toString().padLeft(2,'0')} 00:00:00";
        final endOfDay = "${toDate.year}-${toDate.month.toString().padLeft(2,'0')}-${toDate.day.toString().padLeft(2,'0')} 23:59:59";
        filtersList.add(
          'ADDED_BY_DATE >= $startOfDay AND ADDED_BY_DATE <= $endOfDay',
        );
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("⚠️ No filters and no queryText — skipping Algolia request.");
        return [];
      }
      print(queryText);
      print("queryTextqueryTextqueryTextqueryText");
      final searchParams = SearchForHits(
        indexName: 'service agreement advanced search',
        query: queryText?.trim() ?? "",
        hitsPerPage: serviceAgreementPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _service.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );
      print(response);

      final result = response.results.first;
      final hits = result['hits'] as List;

      // Pagination meta
      serviceAgreementDocCount = result['nbHits'] ?? hits.length;
      serviceAgreementTotalPages = result['nbPages'] ?? 1;
      serviceAgreementCurrentPageIndex = result['page'] ?? 0;
      print(hits.first);
      print("xjkbhbfg");
      // Map safely
      return hits.asMap().entries.map((entry) {
        final index = entry.key;
        final hit = entry.value as Map;
        return ServiceAgreementModel.fromMap(
            Map<String, dynamic>.from(hit), index);
      }).toList();
    } catch (e, st) {
      print("Algolia search error: $e\n$st");
      return [];
    }
  }

  void clearServiceAgreementReports() {
    selectedCustomerTypeForReport = "Customer Type";
    agreementSearchController.clear();
    selectedRegionForCustomerReport = "Region";
    _selectedRouteNoForReport = 'Route';
    selectedServiceDayForReport = "Service Day";
    selectedStaffTypeReport = 'Staff Type';
    fromCustomerReportDate = null;
    toCustomerReportDate = null;
    _selectedServiceAgreementFilter = "NEW";

    notifyListeners();
  }

  String buildProductAndQuantityString(ServiceAgreementModel model) {
    final List<String> productLines = [];

    /// Five Gallon (Deposit / Facility / Sales)
    if ((model.fiveGallonBottle?['DEPOSIT'] ?? 0) > 0) {
      productLines
          .add("Five Gallon - Deposit : ${model.fiveGallonBottle?['DEPOSIT']}");
    }
    if ((model.fiveGallonBottle?['FACILITY'] ?? 0) > 0) {
      productLines.add(
          "Five Gallon - Facility : ${model.fiveGallonBottle?['FACILITY']}");
    }
    if (model.filledFiveGallonBottle > 0) {
      productLines.add("Five Gallon - Sales : ${model.filledFiveGallonBottle}");
    }

    /// Other Products
    // if ((model.products?['HOT_COOL_DISPENSER'] ?? 0) > 0) {
    //   productLines.add("Hot & Cool Dispenser : ${model.products?['HOT_COOL_DISPENSER']}");
    // }
    // if ((model.products?['BOTTLE_RACK'] ?? 0) > 0) {
    //   productLines.add("Bottle Rack : ${model.products?['BOTTLE_RACK']}");
    // }
    // if ((model.products?['MINI_DISPENSER'] ?? 0) > 0) {
    //   productLines.add("Mini Dispenser : ${model.products?['MINI_DISPENSER']}");
    // }
    if (model.products != null) {
      model.products!.forEach((key, value) {
        if (value is Map<String, dynamic>) {
          final String name = value['NAME']?.toString() ?? key;
          final int quantity = value['QUANTITY'] ?? 0;
          if (quantity > 0) {
            productLines.add("$name : $quantity");
          }
        }
      });
    }

    return productLines.join(", ");
  }

  Future<void> downloadFilteredServiceAgreementReportAsExcelForNew() async {
    final csvBuffer = StringBuffer();

    // ---- TITLE ----
    csvBuffer.writeln('Service Agreement Report');
    csvBuffer.writeln('Agreement Type: New');
    csvBuffer.writeln();

    // ---- HEADERS ----
    final headers = [
      'Region',
      'Route',
      'Date & Time',
      'Staff',
      'Staff Type',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Products & Qty',
    ];

    csvBuffer.writeln(headers.join(','));

    // ---- ROWS ----
    for (var settlement in filterServiceAgreementReportList) {
      final dateTimeStr = settlement.addedByDateMillis != null
          ? DateFormat('dd/MM/yyyy hh:mm a').format(
              DateTime.fromMillisecondsSinceEpoch(
                settlement.addedByDateMillis!,
              ),
            )
          : '';

      final row = [
        settlement.region ?? '',
        settlement.route ?? '',
        dateTimeStr,
        settlement.addedByName ?? '',
        settlement.addedByType ?? '',
        settlement.customerType ?? '',
        settlement.customerName ?? '',
        settlement.customerId ?? '',
        settlement.customerPhone ?? '',
        settlement.serviceDay ?? '',
        settlement.dsrBottle?.toString() ?? '',
        settlement.streetName ?? '',
        settlement.buildingName ?? '',
        settlement.buildingNumber ?? '',
        settlement.floorNumber ?? '',
        settlement.roomNumber ?? '',
        buildProductAndQuantityString(settlement) ?? '',
      ];

      // Replace commas so CSV doesn't break
      csvBuffer.writeln(row.map((e) => e.replaceAll(',', ';')).join(','));
    }

    // ---- DOWNLOAD CSV (WEB) ----
    try {
      if (kIsWeb) {
        final fileName =
            "service_agreement_new_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.csv";

        final bom = [0xEF, 0xBB, 0xBF];
        final csvBytes = utf8.encode(csvBuffer.toString());
        final bytes = Uint8List.fromList([...bom, ...csvBytes]);

        final blob = html.Blob([bytes], "text/csv;charset=utf-8;");
        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error generating CSV: $e');
    }
  }

  Future<void> downloadFilteredServiceAgreementReportAsExcelForExtra() async {
    final csvBuffer = StringBuffer();

    // ---- TITLE ----
    csvBuffer.writeln('Service Agreement Report');
    csvBuffer.writeln('Agreement Type: Extra');
    csvBuffer.writeln();

    // ---- HEADERS ----
    final headers = [
      'Region',
      'Route',
      'Extra bottles',
      'Date & Time',
      'Staff',
      'Staff Type',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Products & Qty',
    ];
    csvBuffer.writeln(headers.join(','));

    // ---- ROWS ----
    for (var settlement in filterServiceAgreementReportList) {
      final dateTimeStr = settlement.addedByDateMillis != null
          ? DateFormat('dd/MM/yyyy hh:mm a').format(
              DateTime.fromMillisecondsSinceEpoch(
                settlement.addedByDateMillis!,
              ),
            )
          : '';

      final row = [
        settlement.region ?? '',
        settlement.route ?? '',
        (settlement.extraDeposit + settlement.extraFacility).toString(),
        dateTimeStr,
        settlement.addedByName ?? '',
        settlement.addedByType ?? '',
        settlement.customerType ?? '',
        settlement.customerName ?? '',
        settlement.customerId ?? '',
        settlement.customerPhone ?? '',
        settlement.serviceDay ?? '',
        settlement.dsrBottle?.toString() ?? '',
        settlement.streetName ?? '',
        settlement.buildingName ?? '',
        settlement.buildingNumber ?? '',
        settlement.floorNumber ?? '',
        settlement.roomNumber ?? '',
        buildProductAndQuantityString(settlement) ?? '',
      ];

      csvBuffer.writeln(row.map((e) => e.replaceAll(',', ';')).join(','));
    }

    // ---- DOWNLOAD CSV (WEB) ----
    try {
      if (kIsWeb) {
        final fileName =
            "service_agreement_extra_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.csv";

        final bom = [0xEF, 0xBB, 0xBF];
        final csvBytes = utf8.encode(csvBuffer.toString());
        final bytes = Uint8List.fromList([...bom, ...csvBytes]);

        final blob = html.Blob([bytes], "text/csv;charset=utf-8;");
        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error generating CSV: $e');
    }
  }

  Future<void> downloadFilteredServiceAgreementReportAsExcelForReturn() async {
    final csvBuffer = StringBuffer();

    // ---- TITLE ----
    csvBuffer.writeln('Service Agreement Report');
    csvBuffer.writeln('Agreement Type: Return');
    csvBuffer.writeln();

    // ---- HEADERS ----
    final headers = [
      'Region',
      'Route',
      'Date & Time',
      'Returned Bottles',
      'Remarks',
      'Staff',
      'Staff Type',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Products & Qty',
    ];
    csvBuffer.writeln(headers.join(','));

    // ---- ROWS ----
    for (var settlement in filterServiceAgreementReportList) {
      final dateTimeStr = settlement.addedByDateMillis != null
          ? DateFormat('dd/MM/yyyy hh:mm a').format(
              DateTime.fromMillisecondsSinceEpoch(
                settlement.addedByDateMillis!,
              ),
            )
          : '';

      final row = [
        settlement.region ?? '',
        settlement.route ?? '',
        dateTimeStr,
        settlement.requiredBottle?.toString() ?? '',
        settlement.remark ?? '',
        settlement.addedByName ?? '',
        settlement.addedByType ?? '',
        settlement.customerType ?? '',
        settlement.customerName ?? '',
        settlement.customerId ?? '',
        settlement.customerPhone ?? '',
        settlement.serviceDay ?? '',
        settlement.dsrBottle?.toString() ?? '',
        settlement.streetName ?? '',
        settlement.buildingName ?? '',
        settlement.buildingNumber ?? '',
        settlement.floorNumber ?? '',
        settlement.roomNumber ?? '',
        buildProductAndQuantityString(settlement) ?? '',
      ];

      // avoid breaking CSV with commas inside values
      csvBuffer.writeln(
        row.map((e) => e.replaceAll(',', ';')).join(','),
      );
    }

    // ---- DOWNLOAD CSV (WEB) ----
    try {
      if (kIsWeb) {
        final fileName =
            "service_agreement_return_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.csv";

        final bom = [0xEF, 0xBB, 0xBF]; // UTF-8 BOM so Excel opens correctly
        final csvBytes = utf8.encode(csvBuffer.toString());
        final bytes = Uint8List.fromList([...bom, ...csvBytes]);

        final blob = html.Blob([bytes], "text/csv;charset=utf-8;");
        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error generating CSV: $e');
    }
  }

  // Future<void> downloadFilteredServiceAgreementReportAsExcelForLost() async {
  //   final excel = Excel.createExcel();
  //   final customSheet = excel['Sheet1'];
  //
  //   customSheet
  //       .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
  //       .value = 'Service Agreement Report';
  //   customSheet
  //       .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
  //       .value = 'Agreement Type: Lost';
  //
  //   final headers = [
  //     'Region',
  //     'Route',
  //     'Date & Time',
  //     'Lost Bottles',
  //     'Remarks',
  //     'Staff',
  //     'Staff Type',
  //     'Customer Type',
  //     'Customer Name',
  //     'Customer ID',
  //     'Phone Number',
  //     'Service Day',
  //     'DSR Bottles',
  //     'Address',
  //     'Building Name',
  //     'Building Number',
  //     'Floor',
  //     'Room Number',
  //     'Products & Qty',
  //   ];
  //   for (var i = 0; i < headers.length; i++) {
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
  //         .value = headers[i];
  //   }
  //
  //   var row = 4;
  //   for (var settlement in filterServiceAgreementReportList) {
  //     // customSheet
  //     //     .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
  //     //     .value =
  //     // settlement.addedByDateMillis != null
  //     //     ? DateFormat('dd/MM/yyyy').format(settlement.addedByDateMillis!)
  //     //     : '';
  //
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
  //         .value = settlement.region;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
  //         .value = settlement.route;
  //     customSheet
  //             .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
  //             .value =
  //         settlement.addedByDateMillis != null
  //             ? DateFormat('dd/MM/yyyy hh:mm a').format(
  //                 DateTime.fromMillisecondsSinceEpoch(
  //                     settlement.addedByDateMillis!))
  //             : '';
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
  //         .value = settlement.requiredBottle;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
  //         .value = settlement.remark;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
  //         .value = settlement.addedByName;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
  //         .value = settlement.addedByType;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
  //         .value = settlement.customerType;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
  //         .value = settlement.customerName;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
  //         .value = settlement.customerId;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
  //         .value = settlement.customerPhone;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
  //         .value = settlement.serviceDay;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
  //         .value = settlement.dsrBottle;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
  //         .value = settlement.streetName;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
  //         .value = settlement.buildingName;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
  //         .value = settlement.buildingNumber;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
  //         .value = settlement.floorNumber;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
  //         .value = settlement.roomNumber;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row))
  //         .value = buildProductAndQuantityString(settlement);
  //
  //     row++;
  //   }
  //
  //   try {
  //     final bytes = excel.save();
  //     if (kIsWeb && bytes != null) {
  //       final blob = html.Blob([
  //         bytes
  //       ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
  //       final url = html.Url.createObjectUrlFromBlob(blob);
  //       final anchor = html.AnchorElement(href: url)
  //         ..setAttribute("download", "allcustomers_report.xlsx")
  //         ..click();
  //       html.Url.revokeObjectUrl(url);
  //     } else if (bytes != null) {}
  //   } catch (e) {
  //     print('Error generating Excel: $e');
  //   }
  // }
  Future<void> downloadFilteredServiceAgreementReportAsExcelForLost() async {
    final csvBuffer = StringBuffer();

    // ---- TITLE ----
    csvBuffer.writeln('Service Agreement Report');
    csvBuffer.writeln('Agreement Type: Lost');
    csvBuffer.writeln();

    // ---- HEADERS ----
    final headers = [
      'Region',
      'Route',
      'Date & Time',
      'Lost Bottles',
      'Remarks',
      'Staff',
      'Staff Type',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Products & Qty',
    ];
    csvBuffer.writeln(headers.join(','));

    // ---- ROWS ----
    for (var settlement in filterServiceAgreementReportList) {
      final dateTimeStr = settlement.addedByDateMillis != null
          ? DateFormat('dd/MM/yyyy hh:mm a').format(
              DateTime.fromMillisecondsSinceEpoch(
                settlement.addedByDateMillis!,
              ),
            )
          : '';

      final row = [
        settlement.region ?? '',
        settlement.route ?? '',
        dateTimeStr,
        settlement.requiredBottle?.toString() ?? '',
        settlement.remark ?? '',
        settlement.addedByName ?? '',
        settlement.addedByType ?? '',
        settlement.customerType ?? '',
        settlement.customerName ?? '',
        settlement.customerId ?? '',
        settlement.customerPhone ?? '',
        settlement.serviceDay ?? '',
        settlement.dsrBottle?.toString() ?? '',
        settlement.streetName ?? '',
        settlement.buildingName ?? '',
        settlement.buildingNumber ?? '',
        settlement.floorNumber ?? '',
        settlement.roomNumber ?? '',
        buildProductAndQuantityString(settlement) ?? '',
      ];

      // Replace commas inside values so CSV doesn't break
      csvBuffer.writeln(
        row.map((e) => e.replaceAll(',', ';')).join(','),
      );
    }

    // ---- DOWNLOAD CSV (WEB) ----
    try {
      if (kIsWeb) {
        final fileName =
            "service_agreement_lost_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.csv";

        final bom = [0xEF, 0xBB, 0xBF]; // UTF-8 BOM for Excel compatibility
        final csvBytes = utf8.encode(csvBuffer.toString());
        final bytes = Uint8List.fromList([...bom, ...csvBytes]);

        final blob = html.Blob([bytes], "text/csv;charset=utf-8;");
        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error generating CSV: $e');
    }
  }

  Future<void>
      downloadFilteredServiceAgreementReportAsExcelForCancelled() async {
    final csvBuffer = StringBuffer();

    // ---- TITLE ----
    csvBuffer.writeln('Service Agreement Report');
    csvBuffer.writeln('Agreement Type: Cancelled');
    csvBuffer.writeln();

    // ---- HEADERS ----
    final headers = [
      'Region',
      'Route',
      'Date & Time',
      'Cancelled Bottles',
      'Remarks',
      'Staff',
      'Staff Type',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Products & Qty',
    ];
    csvBuffer.writeln(headers.join(','));

    // ---- ROWS ----
    for (var settlement in filterServiceAgreementReportList) {
      final dateTimeStr = settlement.addedByDateMillis != null
          ? DateFormat('dd/MM/yyyy hh:mm a').format(
              DateTime.fromMillisecondsSinceEpoch(
                settlement.addedByDateMillis!,
              ),
            )
          : '';

      final row = [
        settlement.region ?? '',
        settlement.route ?? '',
        dateTimeStr,
        settlement.requiredBottle?.toString() ?? '',
        settlement.remark ?? '',
        settlement.addedByName ?? '',
        settlement.addedByType ?? '',
        settlement.customerType ?? '',
        settlement.customerName ?? '',
        settlement.customerId ?? '',
        settlement.customerPhone ?? '',
        settlement.serviceDay ?? '',
        settlement.dsrBottle?.toString() ?? '',
        settlement.streetName ?? '',
        settlement.buildingName ?? '',
        settlement.buildingNumber ?? '',
        settlement.floorNumber ?? '',
        settlement.roomNumber ?? '',
        buildProductAndQuantityString(settlement) ?? '',
      ];

      // Prevent comma-breaking inside CSV fields
      csvBuffer.writeln(
        row.map((e) => e.replaceAll(',', ';')).join(','),
      );
    }

    // ---- DOWNLOAD CSV (WEB) ----
    try {
      if (kIsWeb) {
        final fileName =
            "service_agreement_cancelled_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.csv";

        final bom = [0xEF, 0xBB, 0xBF]; // UTF-8 BOM so Excel opens properly
        final csvBytes = utf8.encode(csvBuffer.toString());
        final bytes = Uint8List.fromList([...bom, ...csvBytes]);

        final blob = html.Blob([bytes], "text/csv;charset=utf-8;");
        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error generating CSV: $e');
    }
  }

  // Future<void>
  //     downloadFilteredServiceAgreementReportAsExcelForCancelled() async {
  //   final excel = Excel.createExcel();
  //   final customSheet = excel['Sheet1'];
  //
  //   customSheet
  //       .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
  //       .value = 'Service Agreement Report';
  //   customSheet
  //       .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
  //       .value = 'Agreement Type: Cancelled';
  //
  //   final headers = [
  //     'Region',
  //     'Route',
  //     'Date & Time',
  //     'Cancelled Bottles',
  //     'Remarks',
  //     'Staff',
  //     'Staff Type',
  //     'Customer Type',
  //     'Customer Name',
  //     'Customer ID',
  //     'Phone Number',
  //     'Service Day',
  //     'DSR Bottles',
  //     'Address',
  //     'Building Name',
  //     'Building Number',
  //     'Floor',
  //     'Room Number',
  //     'Products & Qty',
  //   ];
  //   for (var i = 0; i < headers.length; i++) {
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
  //         .value = headers[i];
  //   }
  //
  //   var row = 4;
  //   for (var settlement in filterServiceAgreementReportList) {
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
  //         .value = settlement.region;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
  //         .value = settlement.route;
  //     customSheet
  //             .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
  //             .value =
  //         settlement.addedByDateMillis != null
  //             ? DateFormat('dd/MM/yyyy hh:mm a').format(
  //                 DateTime.fromMillisecondsSinceEpoch(
  //                     settlement.addedByDateMillis!))
  //             : '';
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
  //         .value = settlement.requiredBottle;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
  //         .value = settlement.remark;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
  //         .value = settlement.addedByName;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
  //         .value = settlement.addedByType;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
  //         .value = settlement.customerType;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
  //         .value = settlement.customerName;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
  //         .value = settlement.customerId;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
  //         .value = settlement.customerPhone;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
  //         .value = settlement.serviceDay;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
  //         .value = settlement.dsrBottle;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
  //         .value = settlement.streetName;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
  //         .value = settlement.buildingName;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
  //         .value = settlement.buildingNumber;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
  //         .value = settlement.floorNumber;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
  //         .value = settlement.roomNumber;
  //     customSheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row))
  //         .value = buildProductAndQuantityString(settlement);
  //
  //     row++;
  //   }
  //
  //   try {
  //     final bytes = excel.save();
  //     if (kIsWeb && bytes != null) {
  //       final blob = html.Blob([
  //         bytes
  //       ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
  //       final url = html.Url.createObjectUrlFromBlob(blob);
  //       final anchor = html.AnchorElement(href: url)
  //         ..setAttribute("download", "allcustomers_report.xlsx")
  //         ..click();
  //       html.Url.revokeObjectUrl(url);
  //     } else if (bytes != null) {}
  //   } catch (e) {
  //     print('Error generating Excel: $e');
  //   }
  // }

  Future<void> getDownLoadExcelForFilter(String filter, BuildContext context) {
    switch (filter) {
      case 'NEW':
        return downloadFilteredServiceAgreementReportAsExcelForNew();
      case 'EXTRA':
        return downloadFilteredServiceAgreementReportAsExcelForExtra();
      case 'RETURN':
        return downloadFilteredServiceAgreementReportAsExcelForReturn();
      case 'LOST':
        return downloadFilteredServiceAgreementReportAsExcelForLost();
      case 'CANCEL':
        return downloadFilteredServiceAgreementReportAsExcelForCancelled();
      default:
        return downloadFilteredServiceAgreementReportAsExcelForNew();
    }
  }

  // int serviceRequestPageSize = 10;
  // int serviceRequestCurrentPageIndex = 0;
  // int serviceRequestTotalPages = 0;
  // int serviceRequestDocCount = 0;
  //
  // bool isLoadingServiceRequest = false;
  // bool isUsingAlgoliaForRequest = false;
  //
  // TextEditingController serviceRequestSearchQuery = TextEditingController();
  //
  // List<ServiceRequestModel> serviceRequestReportList = [];
  // List<ServiceRequestModel> filterServiceRequestReportList = [];
  //
  // void assignSerialNumbersRequests(List<ServiceRequestModel> list,
  //     {int start = 1}) {
  //   for (int i = 0; i < list.length; i++) {
  //     list[i].serialNumber = start + i;
  //   }
  // }
  //
  // void _processFetchedDataForServiceRequests(
  //     List<ServiceRequestModel> results) {
  //   serviceRequestReportList = results;
  //   filterServiceRequestReportList = List<ServiceRequestModel>.from(results);
  //   notifyListeners();
  // }
  //
  // bool hasActiveServiceRequestFilters({
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? customerTypeQuery,
  //   String? complaintType,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  // }) {
  //   return [
  //     queryText,
  //     regionQuery,
  //     routeQuery,
  //     customerTypeQuery,
  //     complaintType,
  //     fromDate,
  //     toDate,
  //   ].any((e) => e != null && e.toString().trim().isNotEmpty);
  // }
  //
  // Future<void> fetchInitialServiceRequests({
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? customerTypeQuery,
  //   String? complaintType,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  // }) async {
  //   isLoadingServiceRequest = true;
  //   notifyListeners();
  //
  //   try {
  //     final hasFilters = hasActiveServiceRequestFilters(
  //       queryText: queryText,
  //       regionQuery: regionQuery,
  //       routeQuery: routeQuery,
  //       customerTypeQuery: customerTypeQuery,
  //       complaintType: complaintType,
  //       fromDate: fromDate,
  //       toDate: toDate,
  //     );
  //
  //     if (!hasFilters) {
  //       isUsingAlgoliaForRequest = false;
  //       serviceRequestReportList.clear();
  //       filterServiceRequestReportList.clear();
  //       serviceRequestCurrentPageIndex = 0;
  //       serviceRequestTotalPages = 0;
  //       serviceRequestDocCount = 0;
  //     } else {
  //       isUsingAlgoliaForRequest = true;
  //       serviceRequestCurrentPageIndex = 0;
  //
  //       final results = await searchAllServiceRequests(
  //         queryText: queryText,
  //         regionQuery: regionQuery,
  //         routeQuery: routeQuery,
  //         customerTypeQuery: customerTypeQuery,
  //         fromDate: fromDate,
  //         toDate: toDate,
  //         complaintType: complaintType,
  //         page: 0,
  //       );
  //
  //       assignSerialNumbersRequests(results, start: 1);
  //       _processFetchedDataForServiceRequests(results);
  //     }
  //   } catch (e, st) {
  //     print("Error in fetchInitialServiceAgreements: $e\n$st");
  //   } finally {
  //     isLoadingServiceRequest = false;
  //     notifyListeners();
  //   }
  // }
  //
  // Future<void> fetchServiceRequestsAtPage(
  //   int pageIndex, {
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? customerTypeQuery,
  //   String? complaintType,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  // }) async {
  //   if (!isUsingAlgoliaForRequest) return;
  //   if (pageIndex < 0 || pageIndex >= serviceRequestTotalPages) return;
  //
  //   isLoadingServiceRequest = true;
  //   notifyListeners();
  //
  //   try {
  //     final results = await searchAllServiceRequests(
  //       page: pageIndex,
  //       queryText: queryText,
  //       regionQuery: regionQuery,
  //       routeQuery: routeQuery,
  //       complaintType: complaintType,
  //       customerTypeQuery: customerTypeQuery,
  //       fromDate: fromDate,
  //       toDate: toDate,
  //     );
  //
  //     assignSerialNumbersRequests(
  //       results,
  //       start: pageIndex * serviceRequestPageSize + 1,
  //     );
  //
  //     serviceRequestCurrentPageIndex = pageIndex;
  //     _processFetchedDataForServiceRequests(results);
  //   } catch (e) {
  //     print("Error fetching service page $pageIndex: $e");
  //   } finally {
  //     isLoadingServiceRequest = false;
  //     notifyListeners();
  //   }
  // }
  //
  // static final SearchClient _serviceReport = SearchClient(
  //   appId: 'Z1LKBOALVV',
  //   apiKey: '896d115d80c4cb41319507a5269dde9a',
  // );
  // Future<List<ServiceRequestModel>> searchAllServiceRequests({
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? customerTypeQuery,
  //   String? complaintType,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   int page = 0,
  // }) async {
  //   try {
  //     final filterableFields = {
  //       'MAIN_ISSUE': (complaintType == null || complaintType == "")
  //           ? null
  //           : complaintType,
  //       'ROUTE_NUMBER':
  //           (routeQuery == null || routeQuery == "Route") ? null : routeQuery,
  //       'REGION': (regionQuery == null || regionQuery == "Region")
  //           ? null
  //           : regionQuery,
  //       'CUSTOMER_CATEGORY':
  //           (customerTypeQuery == null || customerTypeQuery == "Customer Type")
  //               ? null
  //               : customerTypeQuery,
  //     };
  //
  //     List<String> filtersList = [];
  //     filterableFields.forEach((key, value) {
  //       if (value != null && value.toString().trim().isNotEmpty) {
  //         filtersList.add('$key:"$value"');
  //       }
  //     });
  //
  //     if (fromDate != null && toDate != null) {
  //       filtersList.add(
  //         'CREATED_AT >= ${fromDate.millisecondsSinceEpoch} AND CREATED_AT <= ${toDate.millisecondsSinceEpoch}',
  //       );
  //     }
  //
  //     final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
  //     if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
  //       print("⚠️ No filters and no queryText — skipping Algolia request.");
  //       return [];
  //     }
  //
  //     final searchParams = SearchForHits(
  //       indexName: 'service report filters',
  //       query: queryText?.trim() ?? "",
  //       hitsPerPage: serviceRequestPageSize,
  //       page: page,
  //       filters: filters,
  //     );
  //
  //     SearchResponses response = await _serviceReport.search(
  //       searchMethodParams: SearchMethodParams(requests: [searchParams]),
  //     );
  //     print(response);
  //
  //     final result = response.results.first;
  //     final hits = result['hits'] as List;
  //
  //     // Pagination meta
  //     serviceRequestDocCount = result['nbHits'] ?? hits.length;
  //     serviceRequestTotalPages = result['nbPages'] ?? 1;
  //     serviceRequestCurrentPageIndex = result['page'] ?? 0;
  //     print(hits.first);
  //     print("xjkbhbfg");
  //     return hits
  //         .map((hit) => ServiceRequestModel.fromMap(
  //             Map<String, dynamic>.from(hit as Map)))
  //         .toList();
  //   } catch (e, st) {
  //     debugPrint("Algolia search error for ServiceRequest: $e\n$st");
  //     return [];
  //   }
  // }

  // 🔹 Pagination State
  List<List<DocumentSnapshot>> serviceRequestPages = [];
  int serviceRequestCurrentPageIndex = 0;
  DocumentSnapshot? serviceRequestLastDocument;
  int serviceRequestDocCount = 0;
  final int serviceRequestPageSize = 200;

  bool isLoadingServiceRequest = false;

  TextEditingController serviceRequestSearchQuery = TextEditingController();

  List<ServiceRequestModel> serviceRequestReportList = [];

  Future<void> fetchInitialServiceRequests() async {
    isLoadingServiceRequest = true;
    notifyListeners();

    try {
      Query query = db
          .collection("SERVICE_REQUEST")
          .orderBy("CREATED_AT", descending: true)
          .limit(serviceRequestPageSize);

      Query<Map<String, dynamic>> countQuery = db
          .collection("SERVICE_REQUEST")
          .orderBy("CREATED_AT", descending: true);

      if (selectedRegionForCustomerReport != null &&
          selectedRegionForCustomerReport != "Region") {
        query =
            query.where("REGION", isEqualTo: selectedRegionForCustomerReport);
        countQuery = countQuery.where("REGION",
            isEqualTo: selectedRegionForCustomerReport);
      }

      if (selectedRouteNoForReport != null &&
          selectedRouteNoForReport != "Route") {
        query =
            query.where("ROUTE_NUMBER", isEqualTo: selectedRouteNoForReport);
        countQuery = countQuery.where("ROUTE_NUMBER",
            isEqualTo: selectedRouteNoForReport);
      }

      if (selectedCustomerTypeForReport != null &&
          selectedCustomerTypeForReport.isNotEmpty &&
          selectedCustomerTypeForReport != "Customer Type") {
        query = query.where("CUSTOMER_CATEGORY",
            isEqualTo: selectedCustomerTypeForReport);
        countQuery = countQuery.where("CUSTOMER_CATEGORY",
            isEqualTo: selectedCustomerTypeForReport);
      }

      if (selectedComplaintTypeForReport != null &&
          selectedComplaintTypeForReport!.isNotEmpty) {
        query = query.where("MAIN_ISSUE",
            isEqualTo: selectedComplaintTypeForReport);
        countQuery = countQuery.where("MAIN_ISSUE",
            isEqualTo: selectedComplaintTypeForReport);
      }

      if (fromCustomerReportDate != null && toCustomerReportDate != null) {
        query = query
            .where("CREATED_AT",
                isGreaterThanOrEqualTo:
                    Timestamp.fromDate(fromCustomerReportDate!))
            .where("CREATED_AT",
                isLessThanOrEqualTo: Timestamp.fromDate(toCustomerReportDate!));
        countQuery = countQuery
            .where("CREATED_AT",
                isGreaterThanOrEqualTo:
                    Timestamp.fromDate(fromCustomerReportDate!))
            .where("CREATED_AT",
                isLessThanOrEqualTo: Timestamp.fromDate(toCustomerReportDate!));
      }

      if (serviceRequestSearchQuery.text.isNotEmpty) {
        final keyword = serviceRequestSearchQuery.text.toLowerCase();
        query = query.where('SEARCHABLE_FIELD', arrayContains: keyword);
        countQuery =
            countQuery.where('SEARCHABLE_FIELD', arrayContains: keyword);
      }

      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        serviceRequestPages = [snapshot.docs];
        serviceRequestCurrentPageIndex = 0;
        serviceRequestLastDocument = snapshot.docs.last;
        processServiceRequestDocs(snapshot.docs);
      } else {
        serviceRequestReportList.clear();
      }

      final countSnapshot = await countQuery.count().get();
      serviceRequestDocCount = countSnapshot.count!;
    } catch (e) {
      debugPrint("Error fetching service requests: $e");
    } finally {
      isLoadingServiceRequest = false;
      notifyListeners();
    }
    // print(serviceRequestDocCount);
    // print(serviceRequestReportList.length);
    // print("dsghdfgvdfv");
  }

  Future<void> fetchNextServiceRequests() async {
    if (serviceRequestLastDocument == null && serviceRequestPages.isNotEmpty) {
      return;
    }

    isLoadingServiceRequest = true;
    notifyListeners();

    try {
      Query query = FirebaseFirestore.instance
          .collection("SERVICE_REQUEST")
          .orderBy("CREATED_AT", descending: true)
          .startAfterDocument(serviceRequestLastDocument!)
          .limit(serviceRequestPageSize);

      if (selectedRegionForCustomerReport != null &&
          selectedRegionForCustomerReport != "Region") {
        query =
            query.where("REGION", isEqualTo: selectedRegionForCustomerReport);
      }

      if (selectedRouteNoForReport != null &&
          selectedRouteNoForReport != "Route") {
        query =
            query.where("ROUTE_NUMBER", isEqualTo: selectedRouteNoForReport);
      }

      if (selectedCustomerTypeForReport != null &&
          selectedCustomerTypeForReport.isNotEmpty &&
          selectedCustomerTypeForReport != "Customer Type") {
        query = query.where("CUSTOMER_CATEGORY",
            isEqualTo: selectedCustomerTypeForReport);
      }

      if (selectedComplaintTypeForReport != null &&
          selectedComplaintTypeForReport!.isNotEmpty) {
        query = query.where("MAIN_ISSUE",
            isEqualTo: selectedComplaintTypeForReport);
      }

      if (fromDate != null && toDate != null) {
        query = query
            .where("CREATED_AT",
                isGreaterThanOrEqualTo:
                    Timestamp.fromDate(fromCustomerReportDate!))
            .where("CREATED_AT",
                isLessThanOrEqualTo: Timestamp.fromDate(toCustomerReportDate!));
      }

      if (serviceRequestSearchQuery.text.isNotEmpty) {
        final keyword = serviceRequestSearchQuery.text.toLowerCase();
        query = query.where('SEARCHABLE_FIELD', arrayContains: keyword);
      }

      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        serviceRequestPages.add(snapshot.docs);
        serviceRequestLastDocument = snapshot.docs.last;
      }
    } catch (e) {
      debugPrint("❌ Error fetching next service request page: $e");
    } finally {
      isLoadingServiceRequest = false;
      notifyListeners();
    }
  }

  Future<void> fetchServiceRequestsAtPage(int pageIndex) async {
    if (pageIndex < 0 ||
        pageIndex >= (serviceRequestDocCount / serviceRequestPageSize).ceil()) {
      return;
    }

    isLoadingServiceRequest = true;
    notifyListeners();

    if (pageIndex < serviceRequestPages.length) {
      serviceRequestCurrentPageIndex = pageIndex;
      processServiceRequestDocs(serviceRequestPages[pageIndex]);
      isLoadingServiceRequest = false;
      notifyListeners();
      return;
    }

    try {
      for (int i = serviceRequestPages.length; i <= pageIndex; i++) {
        await fetchNextServiceRequests();
      }

      if (pageIndex < serviceRequestPages.length) {
        serviceRequestCurrentPageIndex = pageIndex;
        processServiceRequestDocs(serviceRequestPages[pageIndex]);
      }
    } catch (e) {
      debugPrint("❌ Error paginating service requests: $e");
    } finally {
      isLoadingServiceRequest = false;
      notifyListeners();
    }
  }

  void processServiceRequestDocs(List<DocumentSnapshot> docs) {
    serviceRequestReportList = docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      return ServiceRequestModel.fromMap(data);
    }).toList();

    for (int i = 0; i < serviceRequestReportList.length; i++) {
      serviceRequestReportList[i].serialNumber =
          serviceRequestCurrentPageIndex * serviceRequestPageSize + i + 1;
    }

    debugPrint(
        "✅ Processed ${serviceRequestReportList.length} service requests");
    notifyListeners();
  }

  Future<void> downloadFilteredServiceReportAsExcel() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Service Report';
    final headers = [
      'Product',
      'Product Type',
      'Complaint',
      'Complaint Brief',
      'Customer Name',
      'Customer ID',
      'Region',
      'Route',
      'Salesman',
      'Pickup Date',
      'Pending Date',
      'Postponed Date',
      'Returned Date',
      'Serviced Date',
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    var row = 4;
    for (var settlement in serviceRequestReportList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.products['PRODUCT_NAME'] ?? "";

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.products['SALE_TYPE'] ?? "";
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.complaint;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.complaintBrief;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.customerId;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.route;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.salesMan;
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
              .value =
          settlement.pickupDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.pickupDate!)
              : '';

      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
              .value =
          settlement.pendingDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.pendingDate!)
              : '';

      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
              .value =
          settlement.postponedDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.postponedDate!)
              : '';

      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
              .value =
          settlement.returnedDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.returnedDate!)
              : '';

      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
              .value =
          settlement.servicedDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.servicedDate!)
              : '';
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final blob = html.Blob([
          bytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", "service_report.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {}
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  List<String> complaintTypesList = [];

  Future<void> fetchComplaintTypes() async {
    complaintTypesList.clear();
    try {
      final docSnapshot =
          await db.collection('DEFAULTS').doc('COMPLAINTS').get();

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        if (data != null && data['COMPLAINTS'] != null) {
          complaintTypesList = List<String>.from(data['COMPLAINTS']);
        }
      }
    } catch (e) {
      debugPrint("Error fetching complaints: $e");
      complaintTypesList = [];
    }
    notifyListeners();
  }

  void clearServiceRequestReports() {
    selectedCustomerTypeForReport = "Customer Type";
    serviceRequestSearchQuery.clear();
    selectedRegionForCustomerReport = "Region";
    _selectedRouteNoForReport = 'Route';
    selectedComplaintTypeForReport = null;
    fromCustomerReportDate = null;
    toCustomerReportDate = null;
    serviceRequestReportList.clear();
    fetchInitialServiceRequests();
    notifyListeners();
  }

  int complaintReportPageSize = 100;
  int complaintReportCurrentPageIndex = 0;
  int complaintReportTotalPages = 0;
  int complaintReportDocCount = 0;

  bool isLoadingComplaintReport = false;
  bool isUsingAlgoliaForComplaintReport = false;

  TextEditingController complaintReportSearchQuery = TextEditingController();

  List<ComplaintsReportModel> complaintReportList = [];
  List<ComplaintsReportModel> filterComplaintReportList = [];

  void assignSerialNumbersComplaintReport(List<ComplaintsReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  void _processFetchedDataForComplaintReport(
      List<ComplaintsReportModel> results) {
    complaintReportList = results;
    filterComplaintReportList = List<ComplaintsReportModel>.from(results);
    notifyListeners();
  }

  bool hasActiveComplaintReportFilters({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? complaintType,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      routeQuery,
      customerTypeQuery,
      complaintType,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  Future<void> fetchInitialComplaintReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? complaintType,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingComplaintReport = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveComplaintReportFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        complaintType: complaintType,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingAlgoliaForComplaintReport = false;
        complaintReportList.clear();
        filterComplaintReportList.clear();
        complaintReportCurrentPageIndex = 0;
        complaintReportTotalPages = 0;
        complaintReportDocCount = 0;
      } else {
        isUsingAlgoliaForComplaintReport = true;
        complaintReportCurrentPageIndex = 0;

        final results = await searchAllComplaintReport(
          queryText: queryText,
          regionQuery: regionQuery,
          routeQuery: routeQuery,
          customerTypeQuery: customerTypeQuery,
          fromDate: fromDate,
          toDate: toDate,
          complaintType: complaintType,
          page: 0,
        );

        assignSerialNumbersComplaintReport(results, start: 1);
        _processFetchedDataForComplaintReport(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialServiceAgreements: $e\n$st");
    } finally {
      isLoadingComplaintReport = false;
      notifyListeners();
    }
  }

  Future<void> fetchComplaintReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? complaintType,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (!isUsingAlgoliaForComplaintReport) return;
    if (pageIndex < 0 || pageIndex >= complaintReportTotalPages) return;

    isLoadingComplaintReport = true;
    notifyListeners();

    try {
      final results = await searchAllComplaintReport(
        page: pageIndex,
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        complaintType: complaintType,
        customerTypeQuery: customerTypeQuery,
        fromDate: fromDate,
        toDate: toDate,
      );

      assignSerialNumbersComplaintReport(
        results,
        start: pageIndex * complaintReportPageSize + 1,
      );

      complaintReportCurrentPageIndex = pageIndex;
      _processFetchedDataForComplaintReport(results);
    } catch (e) {
      print("Error fetching complaint report page $pageIndex: $e");
    } finally {
      isLoadingComplaintReport = false;
      notifyListeners();
    }
  }

  static final SearchClient _complaintReport = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'a636b6e723c7180ead590d0fc1ef3bc9',
  );
  Future<List<ComplaintsReportModel>> searchAllComplaintReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? complaintType,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      final filterableFields = {
        'MAIN_ISSUE': (complaintType == null || complaintType == "")
            ? null
            : complaintType,
        'ROUTE_NUMBER':
            (routeQuery == null || routeQuery == "Route") ? null : routeQuery,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        filtersList.add(
          'CREATED_AT >= ${fromDate.millisecondsSinceEpoch} AND CREATED_AT <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      if (filtersList.isNotEmpty ||
          (queryText != null && queryText.trim().isNotEmpty)) {
        filtersList.insert(
          0,
          '(CALL_TYPE:"TICKET" OR CALL_TYPE:"Quality" OR CALL_TYPE:"Service Issue" OR CALL_TYPE:"Equipment Issue" OR CALL_TYPE:"Support Agent" OR CALL_TYPE:"Replacement" OR CALL_TYPE:"Other")',
        );
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("⚠️ No filters and no queryText — skipping Algolia request.");
        return [];
      }

      final searchParams = SearchForHits(
        indexName: 'shifted customer report search',
        query: queryText?.trim() ?? "",
        hitsPerPage: complaintReportPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _complaintReport.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );
      print(response);

      final result = response.results.first;
      final hits = result['hits'] as List;

      complaintReportDocCount = result['nbHits'] ?? hits.length;
      complaintReportTotalPages = result['nbPages'] ?? 1;
      complaintReportCurrentPageIndex = result['page'] ?? 0;
      return hits
          .map((hit) => ComplaintsReportModel.fromMap(
              Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      debugPrint("Algolia search error for complaintReport: $e\n$st");
      return [];
    }
  }

  void clearComplaintsReports() {
    selectedCustomerTypeForReport = "Customer Type";
    complaintReportSearchQuery.clear();
    selectedRegionForCustomerReport = "Region";
    _selectedRouteNoForReport = 'Route';
    selectedComplaintTypeForReport = null;
    fromCustomerReportDate = null;
    toCustomerReportDate = null;
    filterComplaintReportList.clear();
    notifyListeners();
  }

  Future<void> downloadFilteredComplaintReportAsExcel() async {
    final csvBuffer = StringBuffer();

    // ---- TITLE ----
    csvBuffer.writeln('Complaints Report');
    csvBuffer.writeln();

    // ---- HEADERS ----
    final headers = [
      'Sl',
      'Region',
      'Route',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Mobile Number',
      'Ticket Raised Date',
      'Complaint Category',
      'Assigned Staff',
      'Staff Name',
      'Complaint Brief',
      'Status',
    ];
    csvBuffer.writeln(headers.join(','));

    // ---- ROWS ----
    for (var settlement in filterComplaintReportList) {
      final raisedDate = settlement.ticketRaisedDate != null
          ? DateFormat('dd/MM/yyyy').format(settlement.ticketRaisedDate!)
          : '';

      final row = [
        settlement.serialNumber.toString() ?? '',
        settlement.region ?? '',
        settlement.routeNumber ?? '',
        settlement.customerType ?? '',
        settlement.customerName ?? '',
        settlement.customerId ?? '',
        settlement.customerPhone ?? '',
        raisedDate,
        settlement.complaintCategory ?? '',
        settlement.assignedStaff ?? '',
        settlement.assignedToStaffName ?? '',
        settlement.complaintBrief ?? '',
        settlement.status ?? '',
      ];
      csvBuffer.writeln(
        row.map((e) => e.toString().replaceAll(',', ';')).join(','),
      );
    }

    // ---- DOWNLOAD CSV (WEB) ----
    try {
      if (kIsWeb) {
        final fileName =
            "complaint_report_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.csv";

        // UTF-8 BOM for Excel compatibility
        final bom = [0xEF, 0xBB, 0xBF];
        final csvBytes = utf8.encode(csvBuffer.toString());
        final bytes = Uint8List.fromList([...bom, ...csvBytes]);

        final blob = html.Blob([bytes], "text/csv;charset=utf-8;");
        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error generating CSV: $e');
    }
  }

  // List<List<DocumentSnapshot>> customerConsumeReportPages = [];
  // int customerConsumeReportCurrentPageIndex = 0;
  // DocumentSnapshot? customerConsumeReportLastDocument;
  // DocumentSnapshot? customerConsumeReportStartDocument;
  // int customerConsumeReportDocCount = 0;
  // final int customerConsumeReportPageSize = 10;
  // List<CustomerConsumptionReportModel> customerConsumeReportList = [];
  // List<CustomerConsumptionReportModel> filterCustomerConsumeReportList = [];
  //
  // bool customerConsumeReportLoading = false;
  //
  // // TextEditingController searchLedgerCT = TextEditingController();
  //
  // int getCustomerConsumeReportStartingIndex() {
  //   return customerConsumeReportCurrentPageIndex * customerConsumeReportPageSize;
  // }
  //
  // Future<void> fetchInitialCustomerConsumeReport() async {
  //   customerConsumeReportLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     Query query = FirebaseFirestore.instance
  //         .collection("BILLS")
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .orderBy("ADDED_BY_DATE", descending: true)
  //         .limit(customerConsumeReportPageSize);
  //
  //     Query<Map<String, dynamic>> countQuery = FirebaseFirestore.instance
  //         .collection("BILLS")
  //         .where("STATUS", isEqualTo: "COMPLETED");
  //
  //     // if (selectedType != null) {
  //     //   query = query.where("GROUP_TYPE", isEqualTo: selectedType);
  //     //   countQuery = countQuery.where("GROUP_TYPE", isEqualTo: selectedType);
  //     //
  //     //   print(selectedType);
  //     //   print("selectedType");
  //     // }
  //     // if (selectedfilterGroup != null) {
  //     //   query = query.where(
  //     //     "GROUP_NAME",
  //     //     isEqualTo: selectedfilterGroup!.groupName,
  //     //   );
  //     //   countQuery = countQuery.where(
  //     //     "GROUP_NAME",
  //     //     isEqualTo: selectedfilterGroup!.groupName,
  //     //   );
  //     //   print(selectedfilterGroup!.groupName);
  //     //   print("selectedfilterGroup");
  //     // }
  //     //
  //     // if (searchLedgerCT.text.isNotEmpty) {
  //     //   final keyword = searchLedgerCT.text.toLowerCase();
  //     //   query = query.where('KEY_WORDS', arrayContains: keyword);
  //     //   countQuery = countQuery.where('KEY_WORDS', arrayContains: keyword);
  //     // }
  //
  //     final snapshot = await query.get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       customerConsumeReportPages = [snapshot.docs];
  //       customerConsumeReportCurrentPageIndex = 0;
  //       customerConsumeReportLastDocument = snapshot.docs.last;
  //       processCustomerConsumeReportDocs(snapshot.docs);
  //     } else {
  //       customerConsumeReportList.clear();
  //       filterCustomerConsumeReportList.clear();
  //     }
  //
  //     final countSnapshot = await countQuery.count().get();
  //     customerConsumeReportDocCount = countSnapshot.count!;
  //   } catch (e) {
  //     print("Error fetching customerConsumeReport: $e");
  //   } finally {
  //     customerConsumeReportLoading = false;
  //     notifyListeners();
  //   }
  // }
  //
  // Future<void> fetchNextCustomerConsumeReport() async {
  //   if (customerConsumeReportLastDocument == null && customerConsumeReportPages.isNotEmpty) return;
  //
  //   customerConsumeReportLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     Query query = FirebaseFirestore.instance
  //         .collection("BILLS")
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .orderBy("ADDED_BY_DATE", descending: true)
  //         .startAfterDocument(customerConsumeReportLastDocument!)
  //         .limit(customerConsumeReportPageSize);
  //
  //     // if (searchLedgerCT.text.isNotEmpty) {
  //     //   query = query.where(
  //     //     'KEY_WORDS',
  //     //     arrayContains: searchLedgerCT.text.toLowerCase(),
  //     //   );
  //     // }
  //     //
  //     // if (selectedType != null) {
  //     //   query = query.where("GROUP_TYPE", isEqualTo: selectedType);
  //     //   print(selectedType);
  //     //   print("selectedType");
  //     // }
  //     // if (selectedfilterGroup != null) {
  //     //   query = query.where(
  //     //     "GROUP_NAME",
  //     //     isEqualTo: selectedfilterGroup!.groupName,
  //     //   );
  //     //   print(selectedfilterGroup!.groupName);
  //     //   print("selectedfilterGroup");
  //     // }
  //
  //     final snapshot = await query.get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       customerConsumeReportPages.add(snapshot.docs);
  //       customerConsumeReportLastDocument = snapshot.docs.last;
  //     }
  //   } catch (e) {
  //     print("Error fetching next customerConsumeReport page: $e");
  //   } finally {
  //     customerConsumeReportLoading = false;
  //     notifyListeners();
  //   }
  // }
  //
  // Future<void> fetchCustomerConsumeReportAtPage(int pageIndex,) async {
  //   if (pageIndex < 0 || pageIndex >= (customerConsumeReportDocCount / customerConsumeReportPageSize).ceil())
  //     return;
  //
  //   customerConsumeReportLoading = true;
  //   notifyListeners();
  //
  //   if (pageIndex < customerConsumeReportPages.length) {
  //     customerConsumeReportCurrentPageIndex = pageIndex;
  //     processCustomerConsumeReportDocs(customerConsumeReportPages[pageIndex]);
  //     customerConsumeReportLoading = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   try {
  //     for (int i = customerConsumeReportPages.length; i <= pageIndex; i++) {
  //       fetchNextCustomerConsumeReport();
  //     }
  //
  //     if (pageIndex < customerConsumeReportPages.length) {
  //       customerConsumeReportCurrentPageIndex = pageIndex;
  //       processCustomerConsumeReportDocs(customerConsumeReportPages[pageIndex]);
  //     }
  //   } catch (e) {
  //     print("Error paginating ledgers : $e");
  //   } finally {
  //     customerConsumeReportLoading = false;
  //     notifyListeners();
  //   }
  // }
  //
  // void processCustomerConsumeReportDocs(List<DocumentSnapshot> docs) {
  //   customerConsumeReportList =
  //       docs.map((doc) {
  //         Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //         return CustomerConsumptionReportModel.fromMap(data);
  //       }).toList();
  //   filterCustomerConsumeReportList = customerConsumeReportList;
  //   print("Processed ${customerConsumeReportList.length} customerConsumeReport");
  //   notifyListeners();
  // }

  int customerConsumptionReportPageSize = 100;
  int customerConsumptionReportCurrentPageIndex = 0;
  int customerConsumptionReportTotalPages = 0;
  int customerConsumptionReportDocCount = 0;

  bool isLoadingCustomerConsumptionReport = false;
  bool isUsingAlgoliaForCustomerConsumptionReport = false;

  TextEditingController customerConsumptionReportSearchQuery =
      TextEditingController();

  List<CustomerConsumptionReportModel> customerConsumptionReportList = [];
  List<CustomerConsumptionReportModel> filterCustomerConsumptionReportList = [];

  bool showConsumptionStatus = false;
  void setLowConsumptionButtonClicked() {
    showConsumptionStatus = !showConsumptionStatus;
    fetchInitialCustomerConsumptionReport(
      queryText: customerConsumptionReportSearchQuery.text,
      customerTypeQuery: selectedCustomerTypeForReport,
      regionQuery: selectedRegionForCustomerReport,
      routeQuery: selectedRouteNoForReport,
      serviceDay: selectedServiceDayForReport,
      fromDate: fromCustomerReportDate,
      toDate: toCustomerReportDate,
      consumptionStatus: showConsumptionStatus,
    );
    notifyListeners();
  }

  void assignSerialNumbersCustomerConsumptionReport(
      List<CustomerConsumptionReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  void _processFetchedDataForCustomerConsumptionReport(
      List<CustomerConsumptionReportModel> results) {
    customerConsumptionReportList = results;
    filterCustomerConsumptionReportList =
        List<CustomerConsumptionReportModel>.from(results);
    notifyListeners();
  }

  bool hasActiveCustomerConsumptionReportFilters({
    String? fromPetFoc,
    String? fromPetBottle,
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    String? foc,
    String? mFoc,
    String? productCategory,
    DateTime? fromDate,
    DateTime? toDate,
    bool? consumptionStatus,
  }) {
    return (queryText != null && queryText.trim().isNotEmpty) ||
        (fromPetFoc != null && fromPetFoc != "") ||
        (fromPetBottle != null && fromPetBottle != "") ||
        (regionQuery != null && regionQuery != "Region") ||
        (routeQuery != null && routeQuery != "Route") ||
        (customerTypeQuery != null && customerTypeQuery != "Customer Type") ||
        (serviceDay != null && serviceDay != "Service Day") ||
        (foc != null && foc != "FOC") ||
        (mFoc != null && mFoc != "MFOC") ||
        (productCategory != null && productCategory != "Product") ||
        (fromDate != null && toDate != null) ||
        (consumptionStatus == true);
  }

  Future<void> fetchInitialCustomerConsumptionReport({
    String? queryText,
    String? regionQuery,
    String? fromPetBottle,
    String? fromPetBottleFoc,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    String? foc,
    String? mFoc,
    String? productCategory,
    DateTime? fromDate,
    DateTime? toDate,
    bool? consumptionStatus,
  }) async {
    isLoadingCustomerConsumptionReport = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveCustomerConsumptionReportFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDay: serviceDay,
        mFoc: mFoc,
        foc: foc,
        productCategory: productCategory,
        fromDate: fromDate,
        toDate: toDate,
        consumptionStatus: consumptionStatus,
        fromPetFoc: fromPetBottleFoc,
        fromPetBottle: fromPetBottle,
      );

      if (!hasFilters) {
        isUsingAlgoliaForCustomerConsumptionReport = false;
        customerConsumptionReportList.clear();
        filterCustomerConsumptionReportList.clear();
        customerConsumptionReportCurrentPageIndex = 0;
        customerConsumptionReportTotalPages = 0;
        customerConsumptionReportDocCount = 0;
      } else {
        isUsingAlgoliaForCustomerConsumptionReport = true;
        customerConsumptionReportCurrentPageIndex = 0;

        final results = await searchAllCustomerConsumptionReport(
          queryText: queryText,
          fromPetBottle: fromPetBottle,
          fromPetBottleFoc: fromPetBottleFoc,
          regionQuery: regionQuery,
          routeQuery: routeQuery,
          customerTypeQuery: customerTypeQuery,
          fromDate: fromDate,
          toDate: toDate,
          serviceDay: serviceDay,
          productCategory: productCategory,
          mFoc: mFoc,
          foc: foc,
          consumptionStatus: consumptionStatus,
          page: 0,
        );

        assignSerialNumbersCustomerConsumptionReport(results, start: 1);
        _processFetchedDataForCustomerConsumptionReport(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialCustomerConsumption: $e\n$st");
    } finally {
      isLoadingCustomerConsumptionReport = false;
      notifyListeners();
    }
  }

  /// pet bottle customer
  bool isPetBottleFilterClicked = false;
  void setPetBottle() {
    isPetBottleFilterClicked = !isPetBottleFilterClicked;
    notifyListeners();
  }

  /// pet bottle foc

  bool isPetBottleFocFilterClicked = false;
  void setPetBottleFoc() {
    isPetBottleFocFilterClicked = !isPetBottleFocFilterClicked;
    notifyListeners();
  }

  Future<void> fetchCustomerConsumptionReportAtPage(
    int pageIndex, {
    String? queryText,
    String? fromPetBottle,
    String? fromPetBottleFoc,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? productCategory,
    String? serviceDay,
    String? foc,
    String? mFoc,
    DateTime? fromDate,
    DateTime? toDate,
    bool? consumptionStatus,
  }) async {
    if (!isUsingAlgoliaForCustomerConsumptionReport) return;
    if (pageIndex < 0 || pageIndex >= customerConsumptionReportTotalPages)
      return;

    isLoadingCustomerConsumptionReport = true;
    notifyListeners();

    try {
      // if (isPetBottleFilterClicked) {
      //   // Local pagination for pet bottle customers
      //   int start = pageIndex * customerConsumptionReportPageSize;
      //   int end = (pageIndex + 1) * customerConsumptionReportPageSize;
      //   if (end > fullPetBottleCustomerConsumptionReportList.length) {
      //     end = fullPetBottleCustomerConsumptionReportList.length;
      //   }
      //
      //   final results = fullPetBottleCustomerConsumptionReportList.sublist(start, end);
      //   assignSerialNumbersCustomerConsumptionReport(
      //     results,
      //     start: pageIndex * customerConsumptionReportPageSize + 1,
      //   );
      //
      //   customerConsumptionReportCurrentPageIndex = pageIndex;
      //   _processFetchedDataForCustomerConsumptionReport(results);
      // } else {
      // Normal Algolia pagination
      final results = await searchAllCustomerConsumptionReport(
        page: pageIndex,
        queryText: queryText,
        fromPetBottle: fromPetBottle,
        fromPetBottleFoc: fromPetBottleFoc,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        serviceDay: serviceDay,
        mFoc: mFoc,
        foc: foc,
        productCategory: productCategory,
        customerTypeQuery: customerTypeQuery,
        fromDate: fromDate,
        toDate: toDate,
        consumptionStatus: consumptionStatus,
      );

      assignSerialNumbersCustomerConsumptionReport(
        results,
        start: pageIndex * customerConsumptionReportPageSize + 1,
      );

      customerConsumptionReportCurrentPageIndex = pageIndex;
      _processFetchedDataForCustomerConsumptionReport(results);
      // }
    } catch (e) {
      print("Error fetching CustomerConsumption report page $pageIndex: $e");
    } finally {
      isLoadingCustomerConsumptionReport = false;
      notifyListeners();
    }
  }

  static final SearchClient _customerConsumptionReport = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: '4bcd5ec652fc2609c660fb3117e3cb7f',
  );

  Future<List<CustomerConsumptionReportModel>>
      searchAllCustomerConsumptionReport({
    String? queryText,
    String? regionQuery,
    String? fromPetBottle,
    String? fromPetBottleFoc,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    String? foc,
    String? mFoc,
    String? productCategory,
    DateTime? fromDate,
    DateTime? toDate,
    bool? consumptionStatus,
    int page = 0,
  }) async {
    try {
      final filterableFields = {
        'ROUTE_NUMBER':
            (routeQuery == null || routeQuery == "Route") ? null : routeQuery,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
        'DELIVERY_DAY': (serviceDay == null || serviceDay == "Service Day")
            ? null
            : serviceDay,
        'CONSUMPTION_STATUS': (consumptionStatus == true) ? 'LOW' : null,
      };

      List<String> filtersList = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });
      if (fromPetBottle == "Yes") {
        filtersList.add('PET_BOTTLE_CUSTOMER:"YES"');
      }

      /// ✅ FOC FILTER
      if (foc != null && foc != "FOC") {
        if (foc == "All") {
          filtersList.add('FOC_BOTTLES > 0');
        } else {
          filtersList.add('FOC_BOTTLES:"$foc"');
        }
      }
      if (fromPetBottleFoc != null && fromPetBottleFoc != "") {
        if (fromPetBottleFoc == "All") {
          filtersList.add('PET_BOTTLE_FOC_COUNT > 0');
        }
      }

      /// ✅ MFOC FILTER
      if (mFoc != null && mFoc != "MFOC") {
        if (mFoc == "All") {
          filtersList.add('M_FOC_BOTTLES > 0');
        } else {
          filtersList.add('M_FOC_BOTTLES:"$mFoc"');
        }
      }

      /// ✅ PRODUCT CATEGORY FILTER
      if (productCategory != null && productCategory != "Product") {
        if (productCategory == "All") {
          filtersList.add('PRODUCT_COUNT > 0');
        } else {
          filtersList.add('PRODUCT_CATEGORIES:"$productCategory"');
        }
      }

      /// ✅ DATE FILTER
      if (fromDate != null && toDate != null) {
        filtersList.add(
          'ADDED_BY_DATE >= ${fromDate.millisecondsSinceEpoch} AND '
          'ADDED_BY_DATE <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      /// Always filter completed if any filter applied
      if (filtersList.isNotEmpty ||
          (queryText != null && queryText.trim().isNotEmpty)) {
        filtersList.insert(0, 'STATUS:"COMPLETED"');
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("No filters and no queryText — skipping Algolia request.");
        return [];
      }

      print("Algolia Filters Sent: $filters");

      final searchParams = SearchForHits(
        indexName: 'bills filter',
        query: queryText?.trim() ?? "",
        hitsPerPage: customerConsumptionReportPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _customerConsumptionReport.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      customerConsumptionReportDocCount = result['nbHits'] ?? hits.length;
      customerConsumptionReportTotalPages = result['nbPages'] ?? 1;
      customerConsumptionReportCurrentPageIndex = result['page'] ?? 0;
      print("Requested Page Size: $customerConsumptionReportPageSize");
      print("Actual hits returned: ${hits.length}");
      print("nbHits: ${result['nbHits']}");
      print("nbPages: ${result['nbPages']}");
      print("page: ${result['page']}");
      return hits.map((hit) {
        final data = Map<String, dynamic>.from(hit as Map);
        data.forEach((key, value) {
          if (value is List) {
            print("LIST FIELD FOUND -> $key : $value");
          }
        });
        return CustomerConsumptionReportModel.fromMap(data);
      }).toList();
    } catch (e, st) {
      debugPrint(
          "Algolia search error for CustomerConsumptionReportModel: $e\n$st");
      return [];
    }
  }

  Future<void> updateProductCategoriesForAllBills() async {
    try {
      print("Starting PRODUCT_CATEGORIES update...");

      final snapshot = await FirebaseFirestore.instance
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: "1757318619480000")
          .where("ROUTE_NUMBER", isEqualTo: "9048")
          .get();

      for (var doc in snapshot.docs) {
        final data = doc.data();

        List<String> productCategories = [];

        // ==============================
        // 1️⃣ PRODUCTS → CATEGORY VALUE
        // ==============================
        if (data["PRODUCTS"] != null &&
            data["PRODUCTS"] is Map<String, dynamic>) {
          Map<String, dynamic> products =
              Map<String, dynamic>.from(data["PRODUCTS"]);

          for (var product in products.values) {
            if (product is Map &&
                product["CATEGORY"] != null &&
                product["CATEGORY"].toString().trim().isNotEmpty) {
              productCategories.add(product["CATEGORY"].toString());
            }
          }
        }

        // ==============================
        // 2️⃣ COUPON_DATA → KEY NAME
        // ==============================
        if (data["COUPON_DATA"] != null &&
            data["COUPON_DATA"] is Map<String, dynamic>) {
          Map<String, dynamic> coupons =
              Map<String, dynamic>.from(data["COUPON_DATA"]);

          for (var couponKey in coupons.keys) {
            if (couponKey.toString().trim().isNotEmpty) {
              productCategories.add(couponKey.toString());
            }
          }
        }

        // ==============================
        // 3️⃣ FILLED FIVE GALLON → KEY NAME
        // ==============================
        if ((data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0) > 0) {
          productCategories.add("FILLED_FIVE_GALLON_BOTTLE");
        }

        // Remove duplicates
        productCategories = productCategories.toSet().toList();

        if (productCategories.isEmpty) {
          print("Skipped (No product type found): ${doc.id}");
          continue;
        }

        await FirebaseFirestore.instance.collection('BILLS').doc(doc.id).set({
          "PRODUCT_CATEGORIES": productCategories,
          "PRODUCT_COUNT": productCategories.length,
        }, SetOptions(merge: true));

        print("Updated: ${doc.id}");
      }

      print("Process completed ✅");
    } catch (e) {
      print("Error updating PRODUCT_CATEGORIES: $e");
    }
  }

  void clearCustomerConsumptionReportModelReports() {
    isPetBottleFilterClicked = false;
    isPetBottleFocFilterClicked = false;
    selectedCustomerTypeForReport = "Customer Type";
    selectedFocForReport = "FOC";
    selectedMFocForReport = "MFOC";
    selectedProductFilter = "Product";
    customerConsumptionReportSearchQuery.clear();
    selectedRegionForCustomerReport = "Region";
    _selectedRouteNoForReport = 'Route';
    selectedComplaintTypeForReport = null;
    fromCustomerReportDate = null;
    selectedServiceDayForReport = 'Service Day';
    toCustomerReportDate = null;
    showConsumptionStatus = false;
    filterCustomerConsumptionReportList.clear();
    notifyListeners();
  }



  Future<void> downloadFilteredCustomerConsumptionReportModelReportAsExcel() async {
    try {
      // Create workbook
      final xls.Workbook workbook = xls.Workbook();
      final xls.Worksheet sheet = workbook.worksheets[0];

      // Sheet name
      sheet.name = 'Customer Consumption Report';

      // Headers
      final headers = [
        'Sl',
        'Region',
        'Route',
        'Total Consumption',
        'Customer Type',
        'Customer Name',
        'Customer ID',
        'Mobile Number',
        'Service Day',
        'DSR Bottles',
        'Building Name',
        'Building Number',
        'Floor',
        'Room Number',
        'Active Date',
        'Products',
        'Quantity'
      ];

      /// ---------------- Title ----------------
      sheet.getRangeByName('A1').setText('Customer Consumption Report');
      sheet.getRangeByName('A1:Q1').merge();
      sheet.getRangeByName('A1').cellStyle.bold = true;
      sheet.getRangeByName('A1').cellStyle.fontSize = 14;

      /// ---------------- Header Row ----------------
      for (int i = 0; i < headers.length; i++) {
        final cell = sheet.getRangeByIndex(3, i + 1);
        cell.setText(headers[i]);
        cell.cellStyle.bold = true;
        cell.cellStyle.backColor = '#D9EAD3';
      }

      int rowIndex = 4;

      /// ---------------- Data Rows ----------------
      for (var settlement in filterCustomerConsumptionReportList) {
        List<String> productNames = [];
        List<String> quantities = [];

        /// Five Gallon
        final int fiveGallonCount =
            settlement.fiveGallonBottle?.totalCount ?? 0;

        final int totalConsumption =
            settlement.totalConsumption ?? 0;

        final int displayValue =
        fiveGallonCount > 0 ? fiveGallonCount : totalConsumption;

        if (displayValue > 0) {
          productNames.add(
              "Five Gallon(${settlement.agreementType ?? ''})");
          quantities.add(displayValue.toString());
        }

        /// FOC
        if (settlement.focBottles > 0) {
          productNames.add("FOC");
          quantities.add(settlement.focBottles.toString());
        }

        /// M FOC
        if (settlement.mFocBottles > 0) {
          productNames.add("M FOC");
          quantities.add(settlement.mFocBottles.toString());
        }

        /// Products
        for (var p in settlement.products) {
          productNames.add(p.name.trim());
          quantities.add(p.quantity.toString());
        }

        /// Coupons
        for (var c in settlement.coupons) {
          productNames.add(c.name.trim());
          quantities.add(c.quantity.toString());
        }

        final rowData = [
          settlement.serialNumber.toString(),
          settlement.region ?? '',
          settlement.route ?? '',
          settlement.totalConsumption?.toString() ?? '',
          settlement.customerType ?? '',
          settlement.customerName ?? '',
          settlement.customerID ?? '',
          settlement.customerPhone ?? '',
          settlement.serviceDay ?? '',
          settlement.dsrBottles?.toString() ?? '',
          settlement.buildingName ?? '',
          settlement.buildingNumber ?? '',
          settlement.floor ?? '',
          settlement.roomNumber ?? '',
          settlement.activeDate != null
              ? DateFormat('dd/MM/yyyy')
              .format(settlement.activeDate!)
              : '',
          productNames.join('\n'),
          quantities.join('\n'),
        ];

        for (int col = 0; col < rowData.length; col++) {
          final cell =
          sheet.getRangeByIndex(rowIndex, col + 1);

          cell.setText(rowData[col]);

          // Enable wrap text for products/qty
          cell.cellStyle.wrapText = true;
        }

        rowIndex++;
      }

      /// ---------------- Auto fit ----------------
      sheet.autoFitColumn(1);
      sheet.autoFitColumn(2);
      sheet.autoFitColumn(3);
      sheet.autoFitColumn(4);
      sheet.autoFitColumn(5);
      sheet.autoFitColumn(6);
      sheet.autoFitColumn(7);
      sheet.autoFitColumn(8);
      sheet.autoFitColumn(9);
      sheet.autoFitColumn(10);
      sheet.autoFitColumn(11);
      sheet.autoFitColumn(12);
      sheet.autoFitColumn(13);
      sheet.autoFitColumn(14);
      sheet.autoFitColumn(15);
      sheet.autoFitColumn(16);
      sheet.autoFitColumn(17);

      /// Save workbook
      final List<int> bytes = workbook.saveAsStream();
      workbook.dispose();

      if (kIsWeb) {
        final blob = html.Blob(
          [Uint8List.fromList(bytes)],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );

        final url =
        html.Url.createObjectUrlFromBlob(blob);

        html.AnchorElement(href: url)
          ..setAttribute(
              'download',
              'customer_consumption_report.xlsx')
          ..click();

        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print("Excel export error: $e");
    }
  }

  int depositReportPageSize = 100;
  int depositReportCurrentPageIndex = 0;
  int depositReportTotalPages = 0;
  int depositReportDocCount = 0;

  bool isLoadingDepositReport = false;
  bool isUsingAlgoliaForDepositReport = false;

  TextEditingController depositReportSearchQuery = TextEditingController();

  List<DepositReportModel> depositReportList = [];
  List<DepositReportModel> filterDepositReportList = [];

  void assignSerialNumbersDepositReport(List<DepositReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  void _processFetchedDataForDepositReport(List<DepositReportModel> results) {
    depositReportList = results;
    filterDepositReportList = List<DepositReportModel>.from(results);
    notifyListeners();
  }

  bool hasActiveDepositReportFilters({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      routeQuery,
      customerTypeQuery,
      serviceDay,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  Future<void> fetchInitialDepositReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingDepositReport = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveDepositReportFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDay: serviceDay,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingAlgoliaForDepositReport = false;
        depositReportList.clear();
        filterDepositReportList.clear();
        depositReportCurrentPageIndex = 0;
        depositReportTotalPages = 0;
        depositReportDocCount = 0;
      } else {
        isUsingAlgoliaForDepositReport = true;
        depositReportCurrentPageIndex = 0;

        final results = await searchAllDepositReport(
          queryText: queryText,
          regionQuery: regionQuery,
          routeQuery: routeQuery,
          customerTypeQuery: customerTypeQuery,
          fromDate: fromDate,
          toDate: toDate,
          serviceDay: serviceDay,
          page: 0,
        );

        assignSerialNumbersDepositReport(results, start: 1);
        _processFetchedDataForDepositReport(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialCustomerConsumption: $e\n$st");
    } finally {
      isLoadingDepositReport = false;
      notifyListeners();
    }
  }

  Future<void> fetchDepositReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (!isUsingAlgoliaForDepositReport) return;
    if (pageIndex < 0 || pageIndex >= depositReportTotalPages) return;

    isLoadingDepositReport = true;
    notifyListeners();

    try {
      final results = await searchAllDepositReport(
        page: pageIndex,
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        serviceDay: serviceDay,
        customerTypeQuery: customerTypeQuery,
        fromDate: fromDate,
        toDate: toDate,
      );

      assignSerialNumbersDepositReport(
        results,
        start: pageIndex * depositReportPageSize + 1,
      );

      depositReportCurrentPageIndex = pageIndex;
      _processFetchedDataForDepositReport(results);
    } catch (e) {
      print("Error fetching Deposit report page $pageIndex: $e");
    } finally {
      isLoadingDepositReport = false;
      notifyListeners();
    }
  }

  static final SearchClient _depositReport = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: '4bcd5ec652fc2609c660fb3117e3cb7f',
  );

  Future<List<DepositReportModel>> searchAllDepositReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      final filterableFields = {
        'ROUTE_NUMBER':
            (routeQuery == null || routeQuery == "Route") ? null : routeQuery,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
        'DELIVERY_DAY': (serviceDay == null || serviceDay == "Service Day")
            ? null
            : serviceDay,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        filtersList.add(
          'ADDED_BY_DATE >= ${fromDate.millisecondsSinceEpoch} AND ADDED_BY_DATE <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      if (filtersList.isNotEmpty ||
          (queryText != null && queryText.trim().isNotEmpty)) {
        // filtersList.insert(0, 'STATUS:"COMPLETED" AND (AGREEMENT_TYPE:"NEW" OR AGREEMENT_TYPE:"EXTRA")');
        final baseFilter =
            'STATUS:"COMPLETED" AND (AGREEMENT_TYPE:"NEW" OR AGREEMENT_TYPE:"EXTRA") AND FIVE_GALLON_BOTTLE.DEPOSIT > 0';
        filtersList.insert(0, baseFilter);
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("No filters and no queryText — skipping Algolia request.");
        return [];
      }

      final searchParams = SearchForHits(
        indexName: 'bills filter',
        query: queryText?.trim() ?? "",
        hitsPerPage: depositReportPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _depositReport.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );
      print(response);

      final result = response.results.first;
      final hits = result['hits'] as List;

      depositReportDocCount = result['nbHits'] ?? hits.length;
      depositReportTotalPages = result['nbPages'] ?? 1;
      depositReportCurrentPageIndex = result['page'] ?? 0;

      return hits
          .map((hit) =>
              DepositReportModel.fromMap(Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      debugPrint(
          "Algolia search error for CustomerConsumptionReportModel: $e\n$st");
      return [];
    }
  }

  void clearDepositReportModelReports() {
    selectedCustomerTypeForReport = "Customer Type";
    depositReportSearchQuery.clear();
    selectedRegionForCustomerReport = "Region";
    _selectedRouteNoForReport = 'Route';
    selectedComplaintTypeForReport = null;
    fromCustomerReportDate = null;
    selectedServiceDayForReport = 'Service Day';
    toCustomerReportDate = null;
    filterDepositReportList.clear();
    notifyListeners();
  }

  Future<void> downloadFilteredDepositReportModelReportAsExcel() async {
    final csvBuffer = StringBuffer();

    // Title
    csvBuffer.writeln('Deposit Report');
    csvBuffer.writeln();

    // Headers
    final headers = [
      'Sl',
      'Region',
      'Route',
      'Deposit Amount',
      'Quantity',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Mobile Number',
      'Service Day',
      'DSR Bottles',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Active Date'
    ];
    csvBuffer.writeln(headers.join(','));

    // Safe integer conversion (same as your Excel version)
    int safeInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    // Rows
    for (var settlement in filterDepositReportList) {
      int depositQty = safeInt(settlement.fiveGallonBottle?["DEPOSIT"]);
      int depositPrice = safeInt(settlement.fiveGallonBottle?["DEPOSIT_PRICE"]);
      int totalDepositAmount = depositQty * depositPrice;

      final row = [
        settlement.serialNumber.toString() ?? '',
        settlement.region ?? '',
        settlement.route ?? '',
        '${totalDepositAmount.toString()} AED',
        depositQty.toString(),
        settlement.customerType ?? '',
        settlement.customerName ?? '',
        settlement.customerID ?? '',
        settlement.customerPhone ?? '',
        settlement.serviceDay ?? '',
        settlement.dsrBottles?.toString() ?? '',
        settlement.buildingName ?? '',
        settlement.buildingNumber ?? '',
        settlement.floor ?? '',
        settlement.roomNumber ?? '',
        settlement.activeDate != null
            ? DateFormat('dd/MM/yyyy').format(settlement.activeDate!)
            : ''
      ];

      // Replace commas inside data to avoid breaking CSV
      csvBuffer
          .writeln(row.map((e) => e.toString().replaceAll(',', ';')).join(','));
    }

    try {
      if (kIsWeb) {
        final fileName = "deposit_report.csv";

        // Add BOM for UTF-8 (prevents Arabic broken text)
        final bom = [0xEF, 0xBB, 0xBF];
        final csvBytes = utf8.encode(csvBuffer.toString());
        final bytes = Uint8List.fromList([...bom, ...csvBytes]);

        final blob = html.Blob([bytes], "text/csv;charset=utf-8;");
        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error generating CSV: $e');
    }
  }

  void resetAllFilters(BuildContext context) async {
    // if((_selectedRegions!="All"&&_selectedRegions!="")&&_selectedRouteNoForReport!=''){
    _selectedRegions = "All";
    _selectedRouteNoForReport = "";
    await fetchAdminRoutes();
    notifyListeners();
    // }
  }

  bool addBannerLoader = false;

  Future<void> addBanners(BuildContext context) async {
    try {
      addBannerLoader = true;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();

      String? addedById = prefs.getString('adminId');
      String? addedByName = prefs.getString('adminName');
      String? addedByPhone = prefs.getString('adminPhone');

      if (selectedProductImage == null) {
        throw "Image not selected!";
      }

      img.Image? originalImage = img.decodeImage(selectedProductImage!);
      if (originalImage == null) throw "Unable to decode image";

      img.Image resized = img.copyResize(
        originalImage,
        width: 900,
      );

      List<int> compressedBytes = img.encodeJpg(
        resized,
        quality: 80,
      );

      String base64Image = base64Encode(compressedBytes);

      String docId = DateTime.now().millisecondsSinceEpoch.toString();

      Map<String, dynamic> map = {};
      map["BANNER_IMAGE"] = base64Image;
      map["ADDED_BY_NAME"] = addedByName;
      map["ADDED_BY_ID"] = addedById;
      map["ADDED_BY_PHONE"] = addedByPhone;
      map["ADDED_BY_TIME"] = DateTime.now();

      await db.collection('BANNERS').doc(docId).set(map);
    } catch (e) {
      print("failed to add image : $e");
      addBannerLoader = false;
    }

    addBannerLoader = false;
    fetchBanners();
    notifyListeners();
  }

  List<BannerModel> bannersList = [];

  bool listBannersLoader = false;

  Future<void> fetchBanners() async {
    try {
      listBannersLoader = true;
      notifyListeners();

      bannersList.clear();

      QuerySnapshot snapshot = await db
          .collection("BANNERS")
          .orderBy("ADDED_BY_TIME", descending: true)
          .get();

      for (var doc in snapshot.docs) {
        bannersList.add(
          BannerModel.fromMap(doc.data() as Map<String, dynamic>, doc.id),
        );
      }

      print(bannersList.length);
      print("dfdsfdfdsfdsf");
    } catch (e) {
      print("Error fetching banners: $e");
    }

    listBannersLoader = false;
    notifyListeners();
  }

  Future<void> deleteBanner(BuildContext context, String docId) async {
    try {
      await db.collection("BANNERS").doc(docId).delete();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.green,
          content: Text('Banner deleted successfully'),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Failed to delete banner'),
        ),
      );
    }
    fetchBanners();
    notifyListeners();
  }

  ///same customer section
  int pendingCount = 0;
  int approvedCount = 0;
  int rejectedCount = 0;

  bool isLoadingEnquiries = false;

  int enquiryPageSize = 50;
  int enquiryDocCount = 0;
  int enquiryCurrentPageIndex = 0;

  DocumentSnapshot? enquiryLastDocument;
  // List<List<DocumentSnapshot>> enquiryPages = [];

  List<CustomerModel> enquiryList = [];
  List<CustomerModel> filterEnquiryList = [];
  String selectedSameCustomerStatus = 'ALL';
  void sameCusRefresh(AdminWebProvider adminController) {
    debugPrint("🔄 SAME CUSTOMER REFRESH START");

    /// 🔹 Filters
    routeNumberController.clear();

    selectedSameCustomerStatus = 'ALL';
    _selectedCity = '';
    _selectedRouteNoForReport = 'Route';
    adminController.selectedEnquiryBy = '';
    adminController.selectedExecutive = '';
    adminController.selectedEnquiryBy = null;
    adminController.selectedExecutive = null;

    /// 🔹 Dates
    adminController.fromEnquiryDate = null;
    adminController.toEnquiryDate = null;

    /// 🔹 Search
    searchSameCustomerController.clear();

    /// 🔹 Pagination
    enquiryPageSize = 50;
    enquiryCurrentPageIndex = 0;
    enquiryDocCount = 0;
    enquiryLastDocument = null;

    /// 🔹 Lists
    enquiryPages.clear();
    enquiryList.clear();
    filterEnquiryList.clear();

    notifyListeners();

    debugPrint("✅ SAME CUSTOMER FILTERS RESET");
  }

  void selectSameCustomerStatus(String status, AdminWebProvider adminWebPro) {
    selectedSameCustomerStatus = status;
    fetchSameCustomersPage(
      isInitial: true,
      regionQuery: selectedCity,
      enquiryByQuery: adminWebPro.selectedEnquiryBy,
      executiveQuery: adminWebPro.selectedExecutive,
      toDate: adminWebPro.toEnquiryDate,
      statusQuery: selectedSameCustomerStatus,
      queryText: searchSameCustomerController.text,
      routeQuery:
          selectedRouteNoForReport != "Route" ? selectedRouteNoForReport : null,
    );
    notifyListeners();
  }

  String normalizePhone(String phone) {
    return phone.replaceAll(RegExp(r'\D'), '');
  }

  List<String> getCustomerPhonesFromModel(CustomerModel customer) {
    final Set<String> phones = {};

    String normalize(String v) => v.replaceAll(RegExp(r'\D'), '');

    void add(String? v) {
      if (v == null || v.trim().isEmpty) return;
      final p = normalize(v);
      if (p.isNotEmpty) phones.add(p);
    }

    // 🔹 Single fields
    add(customer.customerPhone);
    add(customer.whatsappNumber);
    // add(customer.staffPhone);

    // 🔹 Array field
    if (customer.customerPhoneNumbers != null) {
      for (final p in customer.customerPhoneNumbers!) {
        add(p);
      }
    }

    return phones.toList();
  }

  DateTime? sameCustomerStartDate;
  DateTime? sameCustomerEndDate;
  String selectedSameCustomerRegion = "All";
  TextEditingController searchSameCustomerController = TextEditingController();

  ValueNotifier<String> isClassesScreen = ValueNotifier("SameCustomer");

  changeClasses(String value) {
    isClassesScreen.value = value;
    print("fffffffffffffff ${isClassesScreen.value}");
    // fromPage.value = from;
    notifyListeners();
  }

  Map<int, List<QueryDocumentSnapshot<Map<String, dynamic>>>> enquiryPages = {};
  Map<int, QueryDocumentSnapshot<Map<String, dynamic>>> enquiryLastDocs = {};
  Future<void> fetchSameCustomersPage({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? statusQuery,
    String? enquiryByQuery,
    String? executiveQuery,
    DateTime? fromDate,
    DateTime? toDate,

    /// ✅ PAGE NUMBER
    int page = 1,

    /// ✅ INITIAL LOAD
    bool isInitial = false,
  }) async {
    try {
      /// ✅ PREVENT INVALID PAGE
      if (page < 1) {
        print("invalid");
        page = 1;
      }

      isLoadingEnquiries = true;
      notifyListeners();

      debugPrint("🚀 FETCH PAGE → $page");

      /// ✅ INITIAL LOAD
      if (isInitial) {
        debugPrint("♻️ CLEARING ALL PAGINATION CACHE");

        enquiryPages.clear();
        enquiryLastDocs.clear();

        enquiryList.clear();
        filterEnquiryList.clear();

        /// ✅ RESET TO PAGE 1
        enquiryCurrentPageIndex = 0;

        enquiryDocCount = 0;

        /// ✅ ALWAYS FIRST PAGE
        page = 1;
      }

      /// ✅ LOAD FROM CACHE
      if (enquiryPages.containsKey(page)) {
        debugPrint("⚡ PAGE $page LOADED FROM CACHE");

        enquiryCurrentPageIndex = page - 1;

        enquiryList.clear();
        filterEnquiryList.clear();

        _processFetchedEnquiries(
          enquiryPages[page]!,
        );

        isLoadingEnquiries = false;
        notifyListeners();

        return;
      }

      /// 🔹 BASE QUERY
      Query<Map<String, dynamic>> baseQuery =
          FirebaseFirestore.instance.collection(
        "SAME_CUSTOMERS",
      );

      Query<Map<String, dynamic>> countQuery =
          FirebaseFirestore.instance.collection(
        "SAME_CUSTOMERS",
      );

      /// 🔹 STATUS
      if (statusQuery != null &&
          statusQuery.isNotEmpty &&
          statusQuery != "ALL") {
        baseQuery = baseQuery.where(
          "SAME_CUSTOMER_STATUS",
          isEqualTo: statusQuery,
        );

        countQuery = countQuery.where(
          "SAME_CUSTOMER_STATUS",
          isEqualTo: statusQuery,
        );
      }

      /// 🔹 REGION
      if (regionQuery != null && regionQuery.trim().isNotEmpty) {
        final region = regionQuery.trim();

        baseQuery = baseQuery.where(
          "REGION",
          isEqualTo: region,
        );

        countQuery = countQuery.where(
          "REGION",
          isEqualTo: region,
        );
      }

      /// 🔹 ROUTE
      if (routeQuery != null &&
          routeQuery.isNotEmpty &&
          routeQuery != 'Route') {
        baseQuery = baseQuery.where(
          "ROUTE_NUMBER",
          isEqualTo: routeQuery,
        );

        countQuery = countQuery.where(
          "ROUTE_NUMBER",
          isEqualTo: routeQuery,
        );
      }

      /// 🔹 ENQUIRY BY
      if (enquiryByQuery != null && enquiryByQuery.isNotEmpty) {
        baseQuery = baseQuery.where(
          "ADDED_ADMIN_TYPE",
          isEqualTo: enquiryByQuery.toLowerCase().trim(),
        );

        countQuery = countQuery.where(
          "ADDED_ADMIN_TYPE",
          isEqualTo: enquiryByQuery.toLowerCase().trim(),
        );
      }

      /// 🔹 EXECUTIVE
      if (executiveQuery != null && executiveQuery.isNotEmpty) {
        baseQuery = baseQuery.where(
          "ADDED_BY_NAME",
          isEqualTo: executiveQuery,
        );

        countQuery = countQuery.where(
          "ADDED_BY_NAME",
          isEqualTo: executiveQuery,
        );
      }

      /// 🔹 FROM DATE
      if (fromDate != null) {
        final start = Timestamp.fromDate(fromDate);

        baseQuery = baseQuery.where(
          "ENQUIRY_DATE",
          isGreaterThanOrEqualTo: start,
        );

        countQuery = countQuery.where(
          "ENQUIRY_DATE",
          isGreaterThanOrEqualTo: start,
        );
      }

      /// 🔹 TO DATE
      if (toDate != null) {
        final end = Timestamp.fromDate(
          DateTime(
            toDate.year,
            toDate.month,
            toDate.day,
            23,
            59,
            59,
          ),
        );

        baseQuery = baseQuery.where(
          "ENQUIRY_DATE",
          isLessThanOrEqualTo: end,
        );

        countQuery = countQuery.where(
          "ENQUIRY_DATE",
          isLessThanOrEqualTo: end,
        );
      }

      /// 🔹 SEARCH
      if (queryText != null && queryText.trim().isNotEmpty) {
        final text = queryText.trim().toLowerCase();

        baseQuery = baseQuery.where(
          "SEARCHABLE_FIELD",
          arrayContains: text,
        );

        countQuery = countQuery.where(
          "SEARCHABLE_FIELD",
          arrayContains: text,
        );
      }

      /// 🔹 ORDER
      baseQuery = baseQuery.orderBy(
        "ENQUIRY_DATE",
        descending: true,
      );

      /// 🔹 TOTAL COUNT
      if (page == 1) {
        final countSnap = await countQuery.count().get(
              source: AggregateSource.server,
            );

        enquiryDocCount = countSnap.count ?? 0;

        debugPrint(
          "📊 TOTAL COUNT → $enquiryDocCount",
        );
      }

      /// ✅ FIRST PAGE
      if (page == 1) {
        debugPrint(
          "📥 FETCH FIRST PAGE",
        );

        final snap = await baseQuery.limit(enquiryPageSize).get();

        enquiryPages[1] = snap.docs;

        if (snap.docs.isNotEmpty) {
          enquiryLastDocs[1] = snap.docs.last;
        }

        /// ✅ IMPORTANT
        enquiryCurrentPageIndex = 0;

        enquiryList.clear();
        filterEnquiryList.clear();

        _processFetchedEnquiries(
          snap.docs,
        );
      }

      /// ✅ OTHER PAGES
      else {
        for (int i = 2; i <= page; i++) {
          /// already fetched
          if (enquiryPages.containsKey(i)) {
            continue;
          }

          debugPrint(
            "📥 FETCH PAGE → $i",
          );

          final prevLastDoc = enquiryLastDocs[i - 1];

          if (prevLastDoc == null) {
            debugPrint(
              "⚠️ PREVIOUS PAGE LAST DOC NULL",
            );

            break;
          }

          final snap = await baseQuery
              .startAfterDocument(
                prevLastDoc,
              )
              .limit(enquiryPageSize)
              .get();

          enquiryPages[i] = snap.docs;

          if (snap.docs.isNotEmpty) {
            enquiryLastDocs[i] = snap.docs.last;
          }

          debugPrint(
            "📦 PAGE $i DOCS → ${snap.docs.length}",
          );
        }

        enquiryCurrentPageIndex = page - 1;

        enquiryList.clear();
        filterEnquiryList.clear();

        final docs = enquiryPages[page] ?? [];

        _processFetchedEnquiries(
          docs,
        );
      }
    } catch (e, s) {
      debugPrint("❌ ERROR → $e");

      debugPrintStack(
        stackTrace: s,
      );
    } finally {
      isLoadingEnquiries = false;

      notifyListeners();

      debugPrint("✅ FETCH END");
    }
  }
  // Future<void> fetchInitialSameCustomers({
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? statusQuery,
  //   String? enquiryByQuery,
  //   String? executiveQuery,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  // }) async {
  //   isLoadingEnquiries = true;
  //   notifyListeners();
  //
  //   debugPrint("🚀 fetchInitialSameCustomers START");
  //
  //   try {
  //     Query<Map<String, dynamic>> baseQuery =
  //         FirebaseFirestore.instance.collection("SAME_CUSTOMERS");
  //
  //     Query<Map<String, dynamic>> countQuery =
  //         FirebaseFirestore.instance.collection("SAME_CUSTOMERS");
  //
  //     /// 🔹 STATUS
  //     if (statusQuery != null && statusQuery.isNotEmpty) {
  //       debugPrint("🔎 STATUS filter → $statusQuery");
  //
  //       baseQuery =
  //           baseQuery.where("SAME_CUSTOMER_STATUS", isEqualTo: statusQuery);
  //       countQuery =
  //           countQuery.where("SAME_CUSTOMER_STATUS", isEqualTo: statusQuery);
  //     }
  //
  //     /// 🔹 REGION
  //     if (regionQuery != null && regionQuery.trim().isNotEmpty) {
  //       final region = regionQuery.trim();
  //       debugPrint("🌍 REGION filter → '$region'");
  //
  //       baseQuery = baseQuery.where("REGION", isEqualTo: region);
  //       countQuery = countQuery.where("REGION", isEqualTo: region);
  //     } else {
  //       debugPrint("⚠️ REGION filter skipped");
  //     }
  //
  //     /// 🔹 ROUTE
  //     if (routeQuery != null &&
  //         routeQuery.isNotEmpty &&
  //         routeQuery != 'Route') {
  //       debugPrint("🛣️ ROUTE filter → $routeQuery");
  //
  //       baseQuery = baseQuery.where("ROUTE_NUMBER", isEqualTo: routeQuery);
  //       countQuery = countQuery.where("ROUTE_NUMBER", isEqualTo: routeQuery);
  //     }
  //
  //     /// 🔹 ENQUIRY BY
  //     if (enquiryByQuery != null && enquiryByQuery.isNotEmpty) {
  //       debugPrint("👤 ENQUIRY BY → $enquiryByQuery");
  //
  //       baseQuery = baseQuery.where("ADDED_ADMIN_TYPE",
  //           isEqualTo: enquiryByQuery.toLowerCase().trim());
  //       countQuery = countQuery.where("ADDED_ADMIN_TYPE",
  //           isEqualTo: enquiryByQuery.toLowerCase().trim());
  //     }
  //
  //     /// 🔹 EXECUTIVE
  //     if (executiveQuery != null && executiveQuery.isNotEmpty) {
  //       debugPrint("🧑 EXECUTIVE → $executiveQuery");
  //
  //       baseQuery = baseQuery.where("ADDED_BY_NAME", isEqualTo: executiveQuery);
  //       countQuery =
  //           countQuery.where("ADDED_BY_NAME", isEqualTo: executiveQuery);
  //     }
  //
  //     /// 🔹 DATE RANGE
  //     if (fromDate != null && toDate != null) {
  //       debugPrint(
  //         "📅 DATE RANGE → ${fromDate.toIso8601String()} to ${toDate.toIso8601String()}",
  //       );
  //
  //       final start = Timestamp.fromDate(fromDate);
  //       final end = Timestamp.fromDate(
  //         DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59),
  //       );
  //
  //       baseQuery = baseQuery
  //           .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: start)
  //           .where("ENQUIRY_DATE", isLessThanOrEqualTo: end);
  //
  //       countQuery = countQuery
  //           .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: start)
  //           .where("ENQUIRY_DATE", isLessThanOrEqualTo: end);
  //     }
  //
  //     /// 🔹 SEARCH
  //     if (queryText != null && queryText.trim().isNotEmpty) {
  //       final text = queryText.trim().toLowerCase();
  //       debugPrint("🔍 SEARCH → '$text'");
  //
  //       baseQuery = baseQuery.where("SEARCHABLE_FIELD", arrayContains: text);
  //       countQuery = countQuery.where("SEARCHABLE_FIELD", arrayContains: text);
  //     }
  //
  //     /// 🔹 ORDER
  //     debugPrint("⬇️ ORDER BY → ENQUIRY_DATE desc");
  //     baseQuery = baseQuery.orderBy("ENQUIRY_DATE", descending: true);
  //
  //     /// 🔹 COUNT
  //     debugPrint("📊 COUNT QUERY START");
  //     final countSnap =
  //         await countQuery.count().get(source: AggregateSource.server);
  //
  //     enquiryDocCount = countSnap.count ?? 0;
  //     debugPrint("📊 TOTAL COUNT → $enquiryDocCount");
  //
  //     /// 🔹 FETCH FIRST PAGE
  //     debugPrint("📥 FETCH FIRST PAGE → limit $enquiryPageSize");
  //
  //     final snap = await baseQuery.limit(enquiryPageSize).get();
  //
  //     debugPrint("📦 DOCS FETCHED → ${snap.docs.length}");
  //
  //     enquiryPages.clear();
  //     enquiryList.clear();
  //     filterEnquiryList.clear();
  //
  //     if (snap.docs.isNotEmpty) {
  //       enquiryPages.add(snap.docs);
  //       enquiryLastDocument = snap.docs.last;
  //       enquiryCurrentPageIndex = 0;
  //
  //       debugPrint("📄 LAST DOC ID → ${enquiryLastDocument!.id}");
  //
  //       _processFetchedEnquiries(snap.docs);
  //     } else {
  //       debugPrint("⚠️ NO DOCUMENTS FOUND");
  //     }
  //   } catch (e, s) {
  //     debugPrint("❌ ERROR → $e");
  //     debugPrintStack(stackTrace: s);
  //   } finally {
  //     isLoadingEnquiries = false;
  //     notifyListeners();
  //     debugPrint("✅ fetchInitialSameCustomers END");
  //   }
  // }

  Future<CustomerDetailsModel?> getCustomerDetailsByRoomAndPhone({
    required String room,
    required String custId,
    required String location,
    required String route,
    required String building,
    required String floor,
    required List<String> phones,
  }) async {
    print("🔍 ===== FIND EXISTING CUSTOMER START =====");
    print("📍 Location : $location");
    print("🛣 Route    : $route");
    print("🏢 Building : $building");
    print("🪜 Floor    : $floor");
    print("🚪 Room     : $room");
    print("📞 Phones   : $phones");

    /// 1️⃣ ROOM MATCH (HIGHEST PRIORITY)
    final roomQuery = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where('LOCATION', isEqualTo: location)
        .where('ROUTE_NUMBER', isEqualTo: route)
        .where('BUILDING_NAME', isEqualTo: building)
        .where('FLOOR', isEqualTo: floor)
        .where('ROOM_NUMBER', isEqualTo: room)
        .where('CUSTOMER_ID', isNotEqualTo: custId)
        .limit(1)
        .get();

    if (roomQuery.docs.isNotEmpty) {
      final doc = roomQuery.docs.last;
      print("✅ ROOM MATCHED → customerId: ${doc.id}");

      return CustomerDetailsModel.fromMap(
        doc.data(),
        doc.id,
      );
    }

    /// 2️⃣ PHONE MATCH (GLOBAL)
    for (final phone in phones) {
      final phoneQuery = await FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .where('CUSTOMER_PHONE_NUMBERS', arrayContains: phone)
          .where('CUSTOMER_ID', isNotEqualTo: custId)
          .limit(1)
          .get();

      if (phoneQuery.docs.isNotEmpty) {
        final doc = phoneQuery.docs.first;
        print("✅ PHONE MATCHED → customerId: ${doc.id}");

        return CustomerDetailsModel.fromMap(
          doc.data(),
          doc.id,
        );
      }
    }

    print("🛑 NO ROOM OR PHONE MATCH → REJECTED");
    return null;
  }

  Future<bool> checkPhoneExistsAnywhere(String phone) async {
    final firestore = FirebaseFirestore.instance;
    final normalizedPhone = normalizePhone(phone);

    /// 🔹 String fields
    final stringFields = [
      'WHATSAPP_NUMBER',
      'CUSTOMER_PHONE',
      'STAFF_PHONE',
    ];

    // 1️⃣ Check STRING fields
    for (final field in stringFields) {
      final q = await firestore
          .collection('CUSTOMERS')
          .where(field, isEqualTo: normalizedPhone)
          .limit(1)
          .get();

      if (q.docs.isNotEmpty) {
        return true; // 🔥 FOUND
      }
    }

    // 2️⃣ Check ARRAY field
    final arrayQuery = await firestore
        .collection('CUSTOMERS')
        .where(
          'CUSTOMER_PHONE_NUMBERS',
          arrayContains: normalizedPhone,
        )
        .limit(1)
        .get();

    if (arrayQuery.docs.isNotEmpty) {
      return true; // 🔥 FOUND
    }

    return false; // ❌ NOT FOUND
  }

  void setSameCustomerStatus(String status) {
    selectedSameCustomerStatus = status;
  }

  Query _buildSameCustomerQuery({
    required Query query,
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? statusQuery,
    String? enquiryByQuery,
    String? executiveQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    if (statusQuery != null && statusQuery.isNotEmpty) {
      query = query.where(
        "SAME_CUSTOMER_STATUS",
        isEqualTo: statusQuery,
      );
    }

    if (regionQuery != null && regionQuery.isNotEmpty) {
      query = query.where(
        "REGION_NAME",
        isEqualTo: regionQuery,
      );
    }

    if (routeQuery != null && routeQuery.isNotEmpty && routeQuery != 'Route') {
      query = query.where(
        "ROUTE_NUMBER",
        isEqualTo: routeQuery,
      );
    }

    if (enquiryByQuery != null && enquiryByQuery.isNotEmpty) {
      query = query.where(
        "ADDED_ADMIN_TYPE",
        isEqualTo: enquiryByQuery,
      );
    }

    if (executiveQuery != null && executiveQuery.isNotEmpty) {
      query = query.where(
        "ADDED_BY_NAME",
        isEqualTo: executiveQuery,
      );
    }

    if (fromDate != null && toDate != null) {
      final start = Timestamp.fromDate(fromDate);
      final end = Timestamp.fromDate(
        DateTime(
          toDate.year,
          toDate.month,
          toDate.day,
          23,
          59,
          59,
        ),
      );

      query = query
          .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: start)
          .where("ENQUIRY_DATE", isLessThanOrEqualTo: end);
    }

    if (queryText != null && queryText.trim().isNotEmpty) {
      final text = queryText.toLowerCase().trim();
      query = query.where(
        "SEARCHABLE_FIELD",
        arrayContains: text,
      );
    }

    return query;
  }

  // Future<void> fetchNextEnquiries({
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? statusQuery,
  //   String? enquiryByQuery,
  //   String? executiveQuery,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  // }) async {
  //   if (enquiryLastDocument == null) return;
  //
  //   try {
  //     Query query = FirebaseFirestore.instance
  //         .collection("SAME_CUSTOMERS")
  //         .orderBy("ENQUIRY_DATE", descending: true)
  //         .startAfterDocument(enquiryLastDocument!)
  //         .limit(enquiryPageSize);
  //
  //     query = _buildSameCustomerQuery(
  //       query: query,
  //       queryText: queryText,
  //       regionQuery: regionQuery,
  //       routeQuery: routeQuery,
  //       statusQuery: statusQuery,
  //       enquiryByQuery: enquiryByQuery,
  //       executiveQuery: executiveQuery,
  //       fromDate: fromDate,
  //       toDate: toDate,
  //     );
  //
  //     final snap = await query.get();
  //
  //     if (snap.docs.isNotEmpty) {
  //       enquiryPages.add(snap.docs);
  //       enquiryLastDocument = snap.docs.last;
  //
  //       if (enquiryCurrentPageIndex == enquiryPages.length - 1) {
  //         _processFetchedEnquiries(snap.docs);
  //       }
  //     }
  //   } catch (e) {
  //     debugPrint("fetchNextEnquiries error: $e");
  //   }
  //
  //   notifyListeners();
  // }

  // Future<void> fetchEnquiriesAtPage(
  //   int pageIndex, {
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? statusQuery,
  //   String? enquiryByQuery,
  //   String? executiveQuery,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  // }) async {
  //   if (pageIndex < 0 ||
  //       pageIndex >= (enquiryDocCount / enquiryPageSize).ceil()) return;
  //
  //   isLoadingEnquiries = true;
  //   notifyListeners();
  //
  //   try {
  //     if (pageIndex < enquiryPages.length) {
  //       enquiryCurrentPageIndex = pageIndex;
  //       _processFetchedEnquiries(enquiryPages[pageIndex]);
  //       return;
  //     }
  //
  //     for (int i = enquiryPages.length; i <= pageIndex; i++) {
  //       await fetchNextEnquiries(
  //         queryText: queryText,
  //         regionQuery: regionQuery,
  //         routeQuery: routeQuery,
  //         statusQuery: statusQuery,
  //         enquiryByQuery: enquiryByQuery,
  //         executiveQuery: executiveQuery,
  //         fromDate: fromDate,
  //         toDate: toDate,
  //       );
  //     }
  //
  //     enquiryCurrentPageIndex = pageIndex;
  //     _processFetchedEnquiries(enquiryPages[pageIndex]);
  //   } catch (e) {
  //     debugPrint("fetchEnquiriesAtPage error: $e");
  //   } finally {
  //     isLoadingEnquiries = false;
  //     notifyListeners();
  //   }
  // }

  void _processFetchedEnquiries(List<DocumentSnapshot> docs) {
    enquiryList.clear();
    filterEnquiryList.clear();

    int startSl = enquiryCurrentPageIndex * enquiryPageSize + 1;

    for (int i = 0; i < docs.length; i++) {
      try {
        final data = docs[i].data();
        if (data == null || data is! Map<String, dynamic>) continue;

        final model = CustomerModel.fromJson(data);

        enquiryList.add(model);
      } catch (e) {
        debugPrint(
          "Error parsing enquiry ${docs[i].id} : $e",
        );
      }
    }

    filterEnquiryList = List.from(enquiryList);
    notifyListeners();
  }

  Future<void> createExcelSameCustomersReport(
    List<CustomerModel> sameCustomers,
  ) async {
    if (sameCustomers.isEmpty) {
      debugPrint("❌ No data to export");
      return;
    }

    debugPrint("📤 Exporting ${sameCustomers.length} Same Customers");

    final xlsio.Workbook workbook = xlsio.Workbook();
    final xlsio.Worksheet sheet = workbook.worksheets[0];

    /// 🔹 HEADERS
    final List<Object> headers = [
      'Sl',
      'Date',
      'New Customer Name',
      'New Phone',
      'New Region',
      'New Route',
      'New Building Name',
      'New Building No',
      'New Floor',
      'New Room',
      'Added By',
      'Status',
    ];

    const int headerRow = 1;
    const int firstColumn = 1;
    const bool isVertical = false;

    sheet.importList(headers, headerRow, firstColumn, isVertical);

    /// 🔹 DATA
    int rowIndex = headerRow;
    int sl = 0;

    for (final customer in sameCustomers) {
      rowIndex++;
      sl++;

      final List<Object> row = [
        sl,
        DateFormat('dd/MM/yyyy').format(customer.enquiryDate.toDate()),
        customer.customerName,
        customer.customerPhone,
        customer.region,
        customer.routeNumber,
        customer.buildingName,
        customer.buildingNumber,
        customer.floor,
        customer.roomNumber,
        customer.addedByName,
        customer.enquiryStatus,
      ];

      sheet.importList(row, rowIndex, firstColumn, isVertical);
    }

    /// 🔹 COLUMN WIDTH
    for (int col = 1; col <= headers.length; col++) {
      sheet.getRangeByIndex(1, col).columnWidth = 20;
    }

    /// 🔹 AUTO FIT
    sheet.getRangeByIndex(1, 1, rowIndex, headers.length).autoFitColumns();

    /// 🔹 EXTRA WIDTH FOR DATE
    sheet.getRangeByIndex(1, 2).columnWidth = 22;

    /// 🔹 SAVE (WEB)
    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();

    final blob = web_file.Blob(
      [bytes],
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      'native',
    );

    web_file.AnchorElement(
      href: web_file.Url.createObjectUrlFromBlob(blob).toString(),
    )
      ..setAttribute("download", "Same_Customers_Report.xlsx")
      ..click();

    debugPrint("✅ Same Customers Excel downloaded");
  }

  Future<void> updateSameCustomerStatus({
    required BuildContext context,
    required String sameCustomerDocId,
    required String enquiryId,
    required bool isApproved,
    required String actionByName,
  }) async {
    try {
      final now = Timestamp.now();

      final sameCustomerRef =
          db.collection('SAME_CUSTOMERS').doc(sameCustomerDocId);

      final enquiryRef = db.collection('ENQUIRIES').doc(enquiryId);

      final batch = FirebaseFirestore.instance.batch();

      batch.set(
        sameCustomerRef,
        {
          'SAME_CUSTOMER_STATUS': isApproved ? 'APPROVED' : 'REJECTED',
          isApproved ? 'APPROVED_BY' : 'REJECTED_BY': actionByName,
          isApproved ? 'APPROVED_DATE' : 'REJECTED_DATE': now,
          'ACTION_TYPE': isApproved ? 'APPROVE' : 'REJECT',
        },
        SetOptions(merge: true),
      );

      batch.set(
        enquiryRef,
        {
          'SAME_CUSTOMER_STATUS': isApproved ? 'APPROVED' : 'REJECTED',
          'sameCustomerUpdatedAt': now,
        },
        SetOptions(merge: true),
      );

      await batch.commit();
      fetchSameCustomersPage();
      // fetchInitialSameCustomers();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isApproved
                ? 'Customer approved successfully'
                : 'Customer rejected successfully',
          ),
          backgroundColor:
              isApproved ? const Color(0xff34C759) : const Color(0xffFF3B30),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong'),
          backgroundColor: Colors.red,
        ),
      );
      rethrow;
    }
  }

  ///coupon issue report
  int couponIssueReportPageSize = 60;

  int couponIssueReportCurrentPageIndex = 0;
  int couponIssueReportTotalPages = 0;
  int couponIssueReportDocCount = 0;

  bool isLoadingCouponIssueReport = false;

  TextEditingController couponIssueReportSearchQuery = TextEditingController();

  List<CouponIssueReportModel> couponIssueReportList = [];
  List<CouponIssueReportModel> filterCouponIssueReportList = [];

  void assignSerialNumbersCouponIssueReport(
    List<CouponIssueReportModel> list, {
    int start = 1,
  }) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  void _processFetchedDataForCouponIssueReport(
      List<CouponIssueReportModel> results) {
    couponIssueReportList = results;

    filterCouponIssueReportList = List<CouponIssueReportModel>.from(results);

    notifyListeners();
  }

  static final SearchClient _couponIssueClient = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: '3852d20cc44049dec712715245540108',
  );

  Future<List<CouponIssueReportModel>> searchCouponIssueReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? staffQuery,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      List<String> filtersList = [];

      /// ✅ 🔥 Mandatory Filters (Always Apply)
      filtersList.add('TRANSFER_STATUS:"Approved"');
      filtersList.add('TRANSFER_TYPE:"COUPON_TRANSFER"');

      /// 🔹 Optional Filters
      final filterableFields = {
        'REGION_NAME': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'TRANSFER_TO_STAFF_ROUTE':
            (routeQuery == null || routeQuery == "Route") ? null : routeQuery,
        'TRANSFER_TO_STAFF_NAME':
            (staffQuery == null || staffQuery == "Staff") ? null : staffQuery,
        'TRANSFER_TO_STAFF_TYPE':
            (staffType == null || staffType == "Staff Type") ? null : staffType,
      };

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      /// 🔹 Date Filter
      if (fromDate != null && toDate != null) {
        filtersList.add(
          'ADDED_DATE >= ${fromDate.millisecondsSinceEpoch} AND '
          'ADDED_DATE <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      /// 🔹 Final Filters String
      final filters = filtersList.join(' AND ');

      print("Filters Sent: $filters");

      /// 🔍 Algolia Search
      final searchParams = SearchForHits(
        indexName: 'stock transfer',
        query: queryText?.trim() ?? "",
        hitsPerPage: couponIssueReportPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _couponIssueClient.search(
        searchMethodParams: SearchMethodParams(
          requests: [searchParams],
        ),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      /// 📊 Pagination Data
      couponIssueReportDocCount = result['nbHits'] ?? hits.length;
      couponIssueReportTotalPages = result['nbPages'] ?? 1;
      couponIssueReportCurrentPageIndex = result['page'] ?? 0;

      List<CouponIssueReportModel> results = [];

      /// 🔄 Mapping Data
      for (var hit in hits) {
        final data = Map<String, dynamic>.from(hit as Map);

        final model = CouponIssueReportModel.fromMap(data);

        /// ❌ Skip empty coupon transfers
        if (model.totalQuantity == 0) continue;

        results.add(model);
      }

      return results;
    } catch (e, st) {
      print("Error in Coupon Issue Search: $e\n$st");
      return [];
    }
  }

  Future<void> fetchInitialCouponIssueReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? staffQuery,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingCouponIssueReport = true;
    notifyListeners();

    try {
      couponIssueReportCurrentPageIndex = 0;

      final results = await searchCouponIssueReport(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        staffQuery: staffQuery,
        staffType: staffType,
        fromDate: fromDate,
        toDate: toDate,
        page: 0,
      );

      assignSerialNumbersCouponIssueReport(results, start: 1);

      _processFetchedDataForCouponIssueReport(results);
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoadingCouponIssueReport = false;
      notifyListeners();
    }
  }

  Future<void> fetchCouponIssueReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? staffQuery,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (pageIndex < 0 || pageIndex >= couponIssueReportTotalPages) return;

    isLoadingCouponIssueReport = true;
    notifyListeners();

    try {
      final results = await searchCouponIssueReport(
        page: pageIndex,
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        staffQuery: staffQuery,
        staffType: staffType,
        fromDate: fromDate,
        toDate: toDate,
      );

      assignSerialNumbersCouponIssueReport(
        results,
        start: pageIndex * couponIssueReportPageSize + 1,
      );

      couponIssueReportCurrentPageIndex = pageIndex;

      _processFetchedDataForCouponIssueReport(results);
    } catch (e) {
      print("Pagination error: $e");
    } finally {
      isLoadingCouponIssueReport = false;
      notifyListeners();
    }
  }

// // Spare Service Request - dedicated variables
//   bool isLoadingSpareRequests = false;
//   int spareRequestDocCount = 0;
//   int spareRequestCurrentPageIndex = 0;
//   int spareRequestPageSize = 20;
//   List<List<QueryDocumentSnapshot>> spareRequestPages = [];
//   // List<dynamic> spareRequestList = [];
//   // List<dynamic> filterSpareRequestList = [];
//   DocumentSnapshot? spareRequestLastDocument;

//   String? selectedSpareStatus;
//   String? selectedSpareRegion;
//   String? selectedSpareRoute;
//   TextEditingController searchSpareRequestController = TextEditingController();
// //   int sparePendingCount = 0;
// // int spareApprovedCount = 0;
// // int spareRejectedCount = 0;

// // ─── Spare Request Status Variables ───
// // String selectedSpareStatus = 'Pending';
//   int sparePendingCount = 0;
//   int spareApprovedCount = 0;
//   int spareRejectedCount = 0;
//   List<SpareServiceRequestModel> spareRequestList = [];
//   List<SpareServiceRequestModel> filterSpareRequestList = [];

// // ─── Setter ───
//   void setSelectedSpareStatus(String status) {
//     selectedSpareStatus = status;
//     // fetchInitialSpareServiceRequests(spareStatusQuery: status);
//     fetchInitialSpareServiceRequests();
//     notifyListeners();
//   }

//   // Future<void> fetchInitialSpareServiceRequests({
//   //   String? queryText,
//   //   String? regionQuery,
//   //   String? routeQuery,
//   //   String? spareStatusQuery,
//   //   DateTime? fromDate,
//   //   DateTime? toDate,
//   // }) async {
//   //   isLoadingSpareRequests = true;
//   //   notifyListeners();

//   //   debugPrint("🚀 fetchInitialSpareServiceRequests START");

//   //   try {
//   //     /// 🔹 BASE QUERY (ONLY DOCS WITH VALID SPARE_STATUS)
//   //     Query<Map<String, dynamic>> baseQuery = FirebaseFirestore.instance
//   //         .collection("SERVICE_REQUEST")
//   //         .where("SPARE_STATUS", whereIn: ["Pending", "Approved", "Rejected"]);

//   //     Query<Map<String, dynamic>> countQuery = FirebaseFirestore.instance
//   //         .collection("SERVICE_REQUEST")
//   //         .where("SPARE_STATUS", whereIn: ["Pending", "Approved", "Rejected"]);

//   //     /// 🔹 SPECIFIC SPARE STATUS FILTER
//   //     if (spareStatusQuery != null && spareStatusQuery.isNotEmpty) {
//   //       debugPrint("🔧 SPARE_STATUS filter → $spareStatusQuery");

//   //       baseQuery =
//   //           baseQuery.where("SPARE_STATUS", isEqualTo: spareStatusQuery);

//   //       countQuery =
//   //           countQuery.where("SPARE_STATUS", isEqualTo: spareStatusQuery);
//   //     }

//   //     /// 🔹 REGION
//   //     if (regionQuery != null && regionQuery.trim().isNotEmpty) {
//   //       debugPrint("🌍 REGION filter → '$regionQuery'");

//   //       baseQuery = baseQuery.where("REGION", isEqualTo: regionQuery.trim());

//   //       countQuery = countQuery.where("REGION", isEqualTo: regionQuery.trim());
//   //     }

//   //     /// 🔹 ROUTE
//   //     if (routeQuery != null &&
//   //         routeQuery.isNotEmpty &&
//   //         routeQuery != 'Route') {
//   //       debugPrint("🛣️ ROUTE filter → $routeQuery");

//   //       baseQuery = baseQuery.where("ROUTE_NUMBER", isEqualTo: routeQuery);

//   //       countQuery = countQuery.where("ROUTE_NUMBER", isEqualTo: routeQuery);
//   //     }

//   //     /// 🔹 DATE RANGE
//   //     if (fromDate != null && toDate != null) {
//   //       debugPrint(
//   //           "📅 DATE RANGE → ${fromDate.toIso8601String()} to ${toDate.toIso8601String()}");

//   //       final start = Timestamp.fromDate(fromDate);
//   //       final end = Timestamp.fromDate(
//   //         DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59),
//   //       );

//   //       baseQuery = baseQuery
//   //           .where("STATUS_DATE", isGreaterThanOrEqualTo: start)
//   //           .where("STATUS_DATE", isLessThanOrEqualTo: end);

//   //       countQuery = countQuery
//   //           .where("STATUS_DATE", isGreaterThanOrEqualTo: start)
//   //           .where("STATUS_DATE", isLessThanOrEqualTo: end);
//   //     }

//   //     /// 🔹 SEARCH
//   //     if (queryText != null && queryText.trim().isNotEmpty) {
//   //       final text = queryText.trim().toLowerCase();
//   //       debugPrint("🔍 SEARCH → '$text'");

//   //       baseQuery = baseQuery.where("SEARCHABLE_FIELD", arrayContains: text);

//   //       countQuery = countQuery.where("SEARCHABLE_FIELD", arrayContains: text);
//   //     }

//   //     /// 🔹 ORDER
//   //     baseQuery = baseQuery.orderBy("STATUS_DATE", descending: true);

//   //     /// 🔹 COUNT
//   //     final countSnap =
//   //         await countQuery.count().get(source: AggregateSource.server);

//   //     spareRequestDocCount = countSnap.count ?? 0;
//   //     debugPrint("📊 TOTAL COUNT → $spareRequestDocCount");

//   //     /// 🔹 FETCH FIRST PAGE
//   //     final snap = await baseQuery.limit(spareRequestPageSize).get();
//   //     debugPrint("📦 DOCS FETCHED → ${snap.docs.length}");

//   //     spareRequestPages.clear();
//   //     spareRequestList.clear();
//   //     filterSpareRequestList.clear();

//   //     if (snap.docs.isNotEmpty) {
//   //       spareRequestPages.add(snap.docs);
//   //       spareRequestLastDocument = snap.docs.last;
//   //       spareRequestCurrentPageIndex = 0;

//   //       _processSpareRequests(snap.docs);
//   //     } else {
//   //       debugPrint("⚠️ NO DOCUMENTS FOUND");
//   //     }
//   //   } catch (e, s) {
//   //     debugPrint("❌ ERROR → $e");
//   //     debugPrintStack(stackTrace: s);
//   //   } finally {
//   //     isLoadingSpareRequests = false;
//   //     notifyListeners();
//   //     debugPrint("✅ fetchInitialSpareServiceRequests END");
//   //   }
//   // }

//   Future<void> fetchInitialSpareServiceRequests() async {
//     isLoadingSpareRequests = true;
//     notifyListeners();

//     try {
//      /// 🔹 BASE QUERY (ONLY VALID SPARE_STATUS DOCS)
//       Query<Map<String, dynamic>> baseQuery = FirebaseFirestore.instance
//           .collection("SERVICE_REQUEST")
//           .where("SPARE_STATUS", whereIn: [
//         "Pending",
//         "Approved",
//         "Rejected"
//       ]).orderBy("STATUS_DATE", descending: true);

//       Query<Map<String, dynamic>> countQuery = FirebaseFirestore.instance
//           .collection("SERVICE_REQUEST")
//           .where("SPARE_STATUS", whereIn: ["Pending", "Approved", "Rejected"]);

//       /// 🔹 COUNT
//       final countSnap =
//           await countQuery.count().get(source: AggregateSource.server);

//       spareRequestDocCount = countSnap.count ?? 0;
//       debugPrint("📊 TOTAL COUNT → $spareRequestDocCount");

//       /// 🔹 FETCH FIRST PAGE
//       final snap = await baseQuery.limit(spareRequestPageSize).get();
//       debugPrint("📦 DOCS FETCHED → ${snap.docs.length}");

//       spareRequestPages.clear();
//       spareRequestList.clear();
//       filterSpareRequestList.clear();

//       if (snap.docs.isNotEmpty) {
//         spareRequestPages.add(snap.docs);
//         spareRequestLastDocument = snap.docs.last;
//         spareRequestCurrentPageIndex = 0;

//         _processSpareRequests(snap.docs);
//       } else {
//         debugPrint("⚠️ NO DOCUMENTS FOUND");
//       }
//     } catch (e, s) {
//       debugPrint("❌ ERROR → $e");
//       debugPrintStack(stackTrace: s);
//     } finally {
//       isLoadingSpareRequests = false;
//       notifyListeners();
//       debugPrint("✅ fetchInitialSpareServiceRequests END");
//     }
//   }

//   void _processSpareRequests(List<QueryDocumentSnapshot> docs) {
//     sparePendingCount = 0;
//     spareApprovedCount = 0;
//     spareRejectedCount = 0;

//     for (var doc in docs) {
//       final data = doc.data() as Map<String, dynamic>;
//       final model = SpareServiceRequestModel.fromMap(data, doc.id);

//       spareRequestList.add(model);

//       if (model.spareStatus == 'Pending')
//         sparePendingCount++;
//       else if (model.spareStatus == 'Approved')
//         spareApprovedCount++;
//       else if (model.spareStatus == 'Rejected') spareRejectedCount++;
//     }

//     filterSpareRequestList = List.from(spareRequestList);
//     notifyListeners();
//   }

// ─────────────────────────────────────────────
//  SERVICE REQUEST REPORT — Algolia-based fetch
// ─────────────────────────────────────────────

// ─── Page / Loading Variables ───
  int serviceRequestReportPageSize = 30;
  int serviceRequestReportCurrentPageIndex = 0;
  int serviceRequestReportTotalPages = 0;
  int serviceRequestReportDocCount = 0;
  List<SpareServiceRequestModel> serviceRequestSpareReportList = [];

  bool isLoadingServiceRequestReport = false;
  bool isUsingAlgoliaForServiceRequestReport = false;

  TextEditingController serviceRequestReportSearchQuery =
      TextEditingController();
  TextEditingController serviceRequestBuildingNameController = TextEditingController();
  TextEditingController serviceRequestBuildingNumberController = TextEditingController();
  TextEditingController serviceRequestProductController = TextEditingController();
  List<SpareServiceRequestModel> filterServiceRequestReportList = [];

  List<String> serviceRequestBuildingNameList = [];
  List<String> serviceRequestBuildingNumberList = [];
  List<String> serviceRequestProductList = [];

// ─── Filter Variables ───
  String? selectedServiceRequestStatus;

  String? selectedServiceRequestRegion;
  String? selectedServiceRequestRoute;
  String? selectedServiceRequestCategory;
  String? selectedServiceRequestSaleType;
  String? selectedServiceRequestBuildingName;
  String? selectedServiceRequestBuildingNumber;
  String? selectedServiceRequestProduct;

  DateTime? fromServiceRequestDate;
  DateTime? toServiceRequestDate;

// ─── Setters ───
  void setSelectedServiceRequestStatus(String value) {
    selectedServiceRequestStatus = value;
    _triggerInitialReportFetch();
  }

  void setSelectedServiceRequestRegion(String value) {
    selectedServiceRequestRegion = value;

    // ✅ Reset lists immediately so user sees a clean state/loader
    serviceRequestSpareReportList = [];
    filterServiceRequestReportList = [];

    // Clear route since it changes per region
    selectedServiceRequestRoute = null;

    // Clear building & product selection when region changes
    selectedServiceRequestBuildingName = null;
    selectedServiceRequestBuildingNumber = null;
    selectedServiceRequestProduct = null;
    serviceRequestBuildingNameController.clear();
    serviceRequestBuildingNumberController.clear();
    serviceRequestProductController.clear();

    notifyListeners(); // Refresh UI to show loading/empty state
    _triggerInitialReportFetch();
  }

  void setSelectedServiceRequestRoute(String value) {
    selectedServiceRequestRoute = value;

    // Clear building & product selection when route changes
    selectedServiceRequestBuildingName = null;
    selectedServiceRequestBuildingNumber = null;
    selectedServiceRequestProduct = null;
    serviceRequestBuildingNameController.clear();
    serviceRequestBuildingNumberController.clear();
    serviceRequestProductController.clear();

    _triggerInitialReportFetch();
  }

  void setSelectedServiceRequestBuildingName(String? value) {
    selectedServiceRequestBuildingName = value;
    if (value == null || value.isEmpty) {
      serviceRequestBuildingNameController.clear();
    } else {
      serviceRequestBuildingNameController.text = value;
    }
    _triggerInitialReportFetch();
  }

  void setSelectedServiceRequestBuildingNumber(String? value) {
    selectedServiceRequestBuildingNumber = value;
    if (value == null || value.isEmpty) {
      serviceRequestBuildingNumberController.clear();
    } else {
      serviceRequestBuildingNumberController.text = value;
    }
    _triggerInitialReportFetch();
  }

  void setSelectedServiceRequestProduct(String? value) {
    selectedServiceRequestProduct = value;
    if (value == null || value.isEmpty) {
      serviceRequestProductController.clear();
    } else {
      serviceRequestProductController.text = value;
    }
    _triggerInitialReportFetch();
  }

// Helper to trigger fetch with current state
  void _triggerInitialReportFetch() {
    fetchInitialServiceRequestReport(
      queryText: serviceRequestReportSearchQuery.text,
      statusQuery: selectedServiceRequestStatus,
      regionQuery: selectedServiceRequestRegion,
      routeQuery: selectedServiceRequestRoute,
      buildingNameQuery: selectedServiceRequestBuildingName,
      buildingNumberQuery: selectedServiceRequestBuildingNumber,
      productQuery: selectedServiceRequestProduct,
      customerTypeQuery: selectedServiceRequestCategory,
      saleTypeQuery: selectedServiceRequestSaleType,
      fromDate: fromServiceRequestDate,
      toDate: toServiceRequestDate,
    );
    fetchServiceRequestBuildingSuggestions();
    notifyListeners();
  }

  Future<void> fetchServiceRequestBuildingSuggestions() async {
    try {
      final isRegionSelected = selectedServiceRequestRegion != null &&
          selectedServiceRequestRegion!.isNotEmpty &&
          selectedServiceRequestRegion != 'Region' &&
          selectedServiceRequestRegion != 'All';
      final isRouteSelected = selectedServiceRequestRoute != null &&
          selectedServiceRequestRoute!.isNotEmpty &&
          selectedServiceRequestRoute != 'Route' &&
          selectedServiceRequestRoute != 'All';

      String? regionId;
      if (isRegionSelected) {
        for (final region in regionModelList) {
          if (region.regionName.trim().toLowerCase() == selectedServiceRequestRegion!.trim().toLowerCase()) {
            regionId = region.regionId;
            break;
          }
        }
      }

      Query query = db.collection('BUILDINGS');
      if (isRegionSelected) {
        if (regionId != null) {
          query = query.where('REGION_ID', isEqualTo: regionId);
        } else {
          query = query.where('REGION', isEqualTo: selectedServiceRequestRegion!.trim());
        }
      }
      if (isRouteSelected) {
        query = query.where('ROUTE_NUMBER', isEqualTo: selectedServiceRequestRoute!.trim());
      }

      final querySnapshot = await query.get();
      final List<String> names = [];
      final List<String> numbers = [];

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final String name = data['BUILDING_NAME']?.toString() ?? '';
        final String number = data['BUILDING_NUMBER']?.toString() ??
            data['BUILDING_NO']?.toString() ??
            '';
        if (name.isNotEmpty) {
          names.add(name);
        }
        if (number.isNotEmpty) {
          numbers.add(number);
        }
      }

      serviceRequestBuildingNameList = names.toSet().toList()..sort();
      serviceRequestBuildingNumberList = numbers.toSet().toList()..sort();
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Error fetching service request building suggestions: $e');
    }
  }

// ─── Process Fetched Data ───
  void _processFetchedDataForServiceRequestReport(
      List<SpareServiceRequestModel> results) {
    // Ensure we create fresh strongly-typed lists to avoid "LegacyJavaScriptObject" errors
    serviceRequestSpareReportList =
        List<SpareServiceRequestModel>.from(results);

    // Apply client-side product filter fallback if selected
    if (selectedServiceRequestProduct != null &&
        selectedServiceRequestProduct!.isNotEmpty) {
      filterServiceRequestReportList = results
          .where((model) => model.sparePartsList.any((part) =>
              (part['PRODUCT_NAME']?.toString() ?? '')
                  .trim()
                  .toLowerCase() ==
              selectedServiceRequestProduct!.trim().toLowerCase()))
          .toList();
    } else {
      filterServiceRequestReportList =
          List<SpareServiceRequestModel>.from(results);
    }

    // Extract unique building names and numbers for filtering
    if (selectedServiceRequestBuildingName == null ||
        selectedServiceRequestBuildingName!.isEmpty) {
      if (serviceRequestBuildingNameList.isEmpty) {
        serviceRequestBuildingNameList = results
            .map((e) => e.buildingName)
            .where((name) => name.isNotEmpty)
            .toSet()
            .toList();
        serviceRequestBuildingNameList.sort();
      }
    }

    if (selectedServiceRequestBuildingNumber == null ||
        selectedServiceRequestBuildingNumber!.isEmpty) {
      if (serviceRequestBuildingNumberList.isEmpty) {
        serviceRequestBuildingNumberList = results
            .map((e) => e.buildingNumber)
            .where((num) => num.isNotEmpty)
            .toSet()
            .toList();
        serviceRequestBuildingNumberList.sort();
      }
    }

    // Extract unique products (spare part names) for filtering
    if (selectedServiceRequestProduct == null ||
        selectedServiceRequestProduct!.isEmpty) {
      if (serviceRequestProductList.isEmpty) {
        final List<String> products = [];
        for (final model in results) {
          for (final part in model.sparePartsList) {
            final String productName = part['PRODUCT_NAME']?.toString() ?? '';
            if (productName.isNotEmpty) {
              products.add(productName);
            }
          }
        }
        serviceRequestProductList = products.toSet().toList()..sort();
      }
    }

    notifyListeners();
  }

// ─── Fetch Initial (Page 0) ───
  Future<void> fetchInitialServiceRequestReport({
    String? queryText,
    String? statusQuery,
    String? regionQuery,
    String? routeQuery,
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? productQuery,
    String? customerTypeQuery,
    String? saleTypeQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    fromServiceRequestDate = fromDate;
    toServiceRequestDate = toDate;
    isLoadingServiceRequestReport = true;
    notifyListeners();

    try {
      isUsingAlgoliaForServiceRequestReport = true;
      serviceRequestReportCurrentPageIndex = 0;

      final results = await searchAllServiceRequestReport(
        queryText: queryText,
        statusQuery: statusQuery,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        buildingNameQuery: buildingNameQuery,
        buildingNumberQuery: buildingNumberQuery,
        productQuery: productQuery,
        customerTypeQuery: customerTypeQuery,
        saleTypeQuery: saleTypeQuery,
        fromDate: fromDate,
        toDate: toDate,
        page: 0,
      );

      // Assign Serial Numbers
      for (int i = 0; i < results.length; i++) {
        // Replace the object at index [i] with a copy that has the new serialNumber
        results[i] = results[i].copyWith(
          serialNumber: (i + 1).toString(),
        );
      }

      _processFetchedDataForServiceRequestReport(results);
    } catch (e) {
      debugPrint('❌ [fetchInitialServiceRequestReport] Error: $e');
    } finally {
      isLoadingServiceRequestReport = false;
      notifyListeners();
    }
  }

  Future<void> fetchServiceRequestReportAtPage(int pageIndex) async {
    if (pageIndex < 0 ||
        (serviceRequestReportTotalPages > 0 &&
            pageIndex >= serviceRequestReportTotalPages)) {
      return;
    }

    isLoadingServiceRequestReport = true;
    serviceRequestReportCurrentPageIndex = pageIndex;
    notifyListeners();

    try {
      final results = await searchAllServiceRequestReport(
        queryText: serviceRequestReportSearchQuery.text,
        statusQuery: selectedServiceRequestStatus,
        regionQuery: selectedServiceRequestRegion,
        routeQuery: selectedServiceRequestRoute,
        buildingNameQuery: selectedServiceRequestBuildingName,
        buildingNumberQuery: selectedServiceRequestBuildingNumber,
        productQuery: selectedServiceRequestProduct,
        customerTypeQuery: selectedServiceRequestCategory,
        saleTypeQuery: selectedServiceRequestSaleType,
        fromDate: fromServiceRequestDate,
        toDate: toServiceRequestDate,
        page: pageIndex, // ✅ Passing the requested page
      );
      int startSerial = (pageIndex * serviceRequestReportPageSize) + 1;

      for (int i = 0; i < results.length; i++) {
        results[i] = results[i].copyWith(
          serialNumber: (startSerial + i).toString(),
        );
      }

      _processFetchedDataForServiceRequestReport(results);
    } catch (e) {
      debugPrint('❌ [fetchAtPage] Error: $e');
    } finally {
      isLoadingServiceRequestReport = false;
      notifyListeners();
    }
  }

  SearchClient get _serviceRequestReport => SearchClient(
        appId: 'Z1LKBOALVV',
        apiKey: '3d7358ed57299cedff2a2771150d11ef',
      );

  Future<List<SpareServiceRequestModel>> searchAllServiceRequestReport({
    String? queryText,
    String? statusQuery,
    String? regionQuery,
    String? routeQuery,
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? productQuery,
    String? customerTypeQuery,
    String? saleTypeQuery,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      List<String> filtersList = [];

      bool isRealValue(String? val) {
        if (val == null) return false;
        String v = val.trim().toLowerCase();

        // ✅ Only ignore the EXACT placeholder words, not strings CONTAINING them
        if (v == "all" ||
            v == "null" ||
            v == "" ||
            v == "region" ||
            v == "status" ||
            v == "route" ||
            v == "product") {
          return false;
        }
        return true;
      }

      // 1. SPARE STATUS (The "Only Spare" Filter)
      if (isRealValue(statusQuery)) {
        // If a specific status is picked (e.g., Pending)
        filtersList.add('SPARE_STATUS:"${statusQuery!.trim()}"');
      } else {
        filtersList.add(
            '(SPARE_STATUS:"Pending" OR SPARE_STATUS:"Approved" OR SPARE_STATUS:"Rejected")');
      }

      if (isRealValue(regionQuery)) {
        String r = regionQuery!.trim();
        // Using quotes around the value is vital for multi-word regions like "spine test region"
        filtersList.add('(REGION:"$r" OR CUSTOMER_REGION:"$r")');
        debugPrint('🌍 Adding Region to Algolia: $r');
      }
      // 3. ROUTE_NUMBER
      if (isRealValue(routeQuery)) {
        filtersList.add('ROUTE_NUMBER:"${routeQuery!.trim()}"');
      }

      // BUILDING_NAME
      if (isRealValue(buildingNameQuery)) {
        filtersList.add('BUILDING_NAME:"${buildingNameQuery!.trim()}"');
      }

      // BUILDING_NUMBER
      if (isRealValue(buildingNumberQuery)) {
        filtersList.add('BUILDING_NUMBER:"${buildingNumberQuery!.trim()}"');
      }

      // PRODUCT (Spare Part)
      if (isRealValue(productQuery)) {
        filtersList.add('SPARE_PARTS_LIST.PRODUCT_NAME:"${productQuery!.trim()}"');
      }

      // 4. CUSTOMER_CATEGORY
      if (isRealValue(customerTypeQuery)) {
        filtersList.add('CUSTOMER_CATEGORY:"${customerTypeQuery!.trim()}"');
      }

      // 5. DATE RANGE
      if (fromDate != null && toDate != null) {
        final start = DateTime(fromDate.year, fromDate.month, fromDate.day)
            .millisecondsSinceEpoch;
        final end = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59)
            .millisecondsSinceEpoch;
        filtersList.add(
            'CREATED_DATE_MILLIS >= $start AND CREATED_DATE_MILLIS <= $end');
      }

      final String finalFilter = filtersList.join(' AND ');
      debugPrint('📡 [Algolia Filter] $finalFilter');

      final searchParams = SearchForHits(
        indexName: 'service request',
        query: queryText?.trim() ?? "",
        hitsPerPage: serviceRequestReportPageSize,
        page: page,
        filters: finalFilter,
      );

      SearchResponses response = await _serviceRequestReport.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final List hits = result['hits'] ?? [];

      serviceRequestReportDocCount = result['nbHits'] ?? 0;
      serviceRequestReportTotalPages = result['nbPages'] ?? 0;
      serviceRequestReportCurrentPageIndex = result['page'] ?? 0;

      return hits.map((hit) {
        final data = Map<String, dynamic>.from(hit as Map);
        return SpareServiceRequestModel.fromMap(data, data['objectID'] ?? '');
      }).toList();
    } catch (e) {
      debugPrint('❌ Algolia Error: $e');
      return [];
    }
  }

  void clearServiceRequestFilters() {
    // Reset selection variables
    selectedServiceRequestStatus = null;
    selectedServiceRequestRegion = null;
    selectedServiceRequestRoute = null;
    selectedServiceRequestBuildingName = null;
    selectedServiceRequestBuildingNumber = null;
    selectedServiceRequestProduct = null;
    selectedServiceRequestCategory = null;
    selectedServiceRequestSaleType = null;

    // Reset dates
    fromServiceRequestDate = null;
    toServiceRequestDate = null;

    // Reset search text
    serviceRequestReportSearchQuery.clear();
    serviceRequestBuildingNameController.clear();
    serviceRequestBuildingNumberController.clear();
    serviceRequestProductController.clear();

    serviceRequestBuildingNameList = [];
    serviceRequestBuildingNumberList = [];
    serviceRequestProductList = [];

    // Reset pagination
    serviceRequestReportCurrentPageIndex = 0;

    notifyListeners();

    // Trigger a fresh fetch with empty filters
    _triggerInitialReportFetch();

    debugPrint('🧹 [Filters] All filters cleared.');
  }

  bool isUpdatingSpareStatus = false;

  // ── Helper: overall SPARE_STATUS calculate ──
  String _calculateOverallSpareStatus(List<dynamic> updatedList) {
    final statuses = updatedList
        .map((item) =>
            (item as Map<String, dynamic>)['SPARE_STATUS'] as String? ?? '')
        .toList();

    // If any one is Rejected → whole status is Rejected
    if (statuses.any((s) => s == 'Rejected')) return 'Rejected';

    // If all are Approved → whole status is Approved
    if (statuses.every((s) => s == 'Approved')) return 'Approved';

    // If all are Used → whole status is Used
    if (statuses.every((s) => s == 'Used')) return 'Used';

    return 'Pending';
  }

  Future<void> approveSpareRequest({
    required BuildContext context,
    required String serviceRequestId,
  }) async {
    isUpdatingSpareStatus = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final adminName = prefs.getString('adminName') ?? '';
      final adminId = prefs.getString('adminId') ?? '';

      // ── SPARE_PARTS_LIST fetch ──
      final docSnap =
          await db.collection("SERVICE_REQUEST").doc(serviceRequestId).get();
      final existingList =
          docSnap.data()?['SPARE_PARTS_LIST'] as List<dynamic>? ?? [];

      final updatedList = existingList.map((item) {
        final map = Map<String, dynamic>.from(item as Map);
        if (map['SPARE_STATUS'] == 'Pending') {
          map['SPARE_STATUS'] = 'Approved';
        }
        return map;
      }).toList();

      final overallStatus = _calculateOverallSpareStatus(updatedList);

      await db.collection("SERVICE_REQUEST").doc(serviceRequestId).update({
        'SPARE_STATUS': overallStatus,
        'SPARE_APPROVED_BY': adminName,
        'SPARE_APPROVED_BY_ID': adminId,
        'SPARE_APPROVED_DATE': FieldValue.serverTimestamp(),
        'SPARE_PARTS_LIST': updatedList,
      });

      serviceRequestSpareReportList
          .removeWhere((e) => e.serviceRequestId == serviceRequestId);
      filterServiceRequestReportList = List.from(serviceRequestSpareReportList);
      notifyListeners();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Spare request approved successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      isUpdatingSpareStatus = false;
      notifyListeners();
    }
  }

  Future<void> rejectSpareRequest({
    required BuildContext context,
    required String serviceRequestId,
  }) async {
    isUpdatingSpareStatus = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final adminName = prefs.getString('adminName') ?? '';
      final adminId = prefs.getString('adminId') ?? '';

      final docSnap =
          await db.collection("SERVICE_REQUEST").doc(serviceRequestId).get();
      final existingList =
          docSnap.data()?['SPARE_PARTS_LIST'] as List<dynamic>? ?? [];

      final updatedList = existingList.map((item) {
        final map = Map<String, dynamic>.from(item as Map);
        if (map['SPARE_STATUS'] == 'Pending') {
          map['SPARE_STATUS'] = 'Rejected';
        }
        return map;
      }).toList();

      final overallStatus = _calculateOverallSpareStatus(updatedList);

      await db.collection("SERVICE_REQUEST").doc(serviceRequestId).update({
        'SPARE_STATUS': overallStatus,
        'SPARE_REJECTED_BY': adminName,
        'SPARE_REJECTED_BY_ID': adminId,
        'SPARE_REJECTED_DATE': FieldValue.serverTimestamp(),
        'SPARE_PARTS_LIST': updatedList,
      });

      serviceRequestSpareReportList
          .removeWhere((e) => e.serviceRequestId == serviceRequestId);
      filterServiceRequestReportList = List.from(serviceRequestSpareReportList);
      notifyListeners();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Spare request rejected'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      isUpdatingSpareStatus = false;
      notifyListeners();
    }
  }

  void refreshCouponIssueReport() {
    _selectedRouteNoForReport = '';
    selectedRegionForCustomerReport = '';

    _selectedCity = '';

    selectedCustomerTypeForReport = '';
    selectedStaffTypeReport = 'Staff Type';
    selectedValueforreport = '';
    selectedExecutive = '';
    fromCustomerReportDate = null;
    toCustomerReportDate = null;
    couponIssueReportSearchQuery.clear();
    couponIssueReportList.clear();
    filterCouponIssueReportList.clear();
    couponIssueReportCurrentPageIndex = 0;
    couponIssueReportTotalPages = 0;
    couponIssueReportDocCount = 0;
    isLoadingCouponIssueReport = false;
    notifyListeners();
  }

  // ─── Excel Download Variables ───
  bool _isDownloadingAdminServiceRequestReport = false;
  bool get isDownloadingAdminServiceRequestReport =>
      _isDownloadingAdminServiceRequestReport;

  Future<void> downloadAdminServiceRequestReportAsExcel() async {
    try {
      _isDownloadingAdminServiceRequestReport = true;
      notifyListeners();

      // 1. ---- Fetch ALL data from Algolia ----
      List<SpareServiceRequestModel> allData = [];
      int totalPages = 1;
      int currentPage = 0;

      do {
        final results = await searchAllServiceRequestReport(
          queryText: serviceRequestReportSearchQuery.text,
          statusQuery: selectedServiceRequestStatus,
          regionQuery: selectedServiceRequestRegion,
          routeQuery: selectedServiceRequestRoute,
          buildingNameQuery: selectedServiceRequestBuildingName,
          buildingNumberQuery: selectedServiceRequestBuildingNumber,
          customerTypeQuery: selectedServiceRequestCategory,
          saleTypeQuery: selectedServiceRequestSaleType,
          fromDate: fromServiceRequestDate,
          toDate: toServiceRequestDate,
          page: currentPage,
        );

        allData.addAll(results);
        totalPages = serviceRequestReportTotalPages;
        currentPage++;
      } while (currentPage < totalPages);

      if (allData.isEmpty) {
        print('⚠️ No data to export');
        return;
      }

      // 2. ---- Initialize Excel ----
      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
      final Sheet sheet = excel[sheetName];
      final fmt = DateFormat('dd/MM/yyyy');

      // 3. ---- Define Styles ----
      final CellStyle headerStyle = CellStyle(
        bold: true,
        fontSize: 11,
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
      );

      final CellStyle boldStyle = CellStyle(bold: true);

      int currentRow = 0;

      // 4. ---- Write Status/Filter Info above the Header ----
      void writeInfoRow(String label, String? value) {
        if (value != null &&
            value.isNotEmpty &&
            value != 'Region' &&
            value != 'Route') {
          var cell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: currentRow));
          cell.value = '$label: $value';
          cell.cellStyle = boldStyle;
          currentRow++;
        }
      }

      // Title
      var titleCell = sheet.cell(
          CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: currentRow));
      // titleCell.value = 'ADMIN SERVICE REQUEST REPORT';
      titleCell.cellStyle = headerStyle;
      currentRow += 2;

      // Filter Summaries
      writeInfoRow('Status', selectedServiceRequestStatus);
      writeInfoRow('Region', selectedServiceRequestRegion);
      writeInfoRow('Route', selectedServiceRequestRoute);
      if (fromServiceRequestDate != null && toServiceRequestDate != null) {
        writeInfoRow('Date Range',
            '${fmt.format(fromServiceRequestDate!)} - ${fmt.format(toServiceRequestDate!)}');
      }

      // 5. ---- Headers ----
      // final headers = [
      //   'Sl',
      //   'Customer Name',
      //   'Customer ID',
      //   'Phone',
      //   'Category',
      //   'Building',
      //   'Floor',
      //   'Room',
      //   'Region',
      //   'Route',
      //   'Sale Type',
      //   'Serial Number',
      //   'Complaint Title',
      //   'Brief',
      //   'Main Issue',
      //   'Requested By',
      //   'Spare Req Date',
      //   'Created Date',
      //   'Service Amount', // Added
      //   'Amount Description',
      //   'Spare Status',
      // ];

      final headers = [
        'Date',
        'id',
        'code',
        'customer type',
        'name',
        'phone',
        'region',
        'route',
        'building name',
        'building number',
        'service added date',
        'requested technician name',
        'spare parts',
        'spare part qty',
        'amount',
      ];
      for (int col = 0; col < headers.length; col++) {
        var cell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: col, rowIndex: currentRow));
        cell.value = headers[col].toUpperCase();
        cell.cellStyle = headerStyle;
      }
      currentRow++;

      // 6. ---- Rows ----
      for (int i = 0; i < allData.length; i++) {
        final req = allData[i];

        final rowData = [
          req.spareRequestDate != null ? fmt.format(req.spareRequestDate!) : '',
          req.serviceRequestId,
          req.customerCode,
          req.customerCategory,
          req.customerName,
          req.customerPhone,
          req.region,
          req.routeNumber,
          req.buildingName,
          req.buildingNumber,
          req.createdDate != null ? fmt.format(req.createdDate!) : '',
          req.spareRequestedBy,
          // Spare part names
          req.sparePartsList.map((part) {
            return part['PRODUCT_NAME'] ?? '';
          }).join(', '),

// Spare part quantities
          req.sparePartsList.map((part) {
            return (part['REQUESTED_QUANTITY'] ?? 0).toString();
          }).join(', '),

          req.serviceAmount,
        ];

        for (int col = 0; col < rowData.length; col++) {
          var cell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: col, rowIndex: currentRow));
          cell.value = rowData[col]?.toString() ?? '';
        }
        currentRow++;
      }

      // 7. ---- Download ----
      if (kIsWeb) {
        final bytes = excel.encode();
        if (bytes == null) return;

        final blob = html.Blob([
          Uint8List.fromList(bytes)
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);

        final fileName =
            'admin_service_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx';
        final anchor = html.AnchorElement(href: url)
          ..setAttribute('download', fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }
    } catch (e, stack) {
      print('❌ Excel Error: $e');
    } finally {
      _isDownloadingAdminServiceRequestReport = false;
      notifyListeners();
    }
  }

  /// loop code

  final FirebaseDatabase mRootReference = FirebaseDatabase.instance;

  Future<void> deleteRoutesByRegion(String regionId) async {
    try {
      final firestore = FirebaseFirestore.instance;

      print("🚀 Deleting routes + stocks by REGION...");

      // 1️⃣ Get routes by region
      final routeQuery = await firestore
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionId)
          .get();

      WriteBatch batch = firestore.batch();

      int operationCount = 0;
      int deleteCount = 0;

      for (var routeDoc in routeQuery.docs) {
        // ✅ Use field OR doc.id (both same in your case)
        final routeId = routeDoc.data()['ROUTE_ID'] ?? routeDoc.id;

        if (routeId == null) continue;

        print("👉 ROUTE_ID: $routeId");

        // 2️⃣ Find STOCKS using TYPE_ID
        final stockQuery = await firestore
            .collection("STOCKS")
            .where("TYPE_ID", isEqualTo: routeId)
            .get();

        for (var stockDoc in stockQuery.docs) {
          // 🔹 Delete PRODUCTS
          final products =
              await stockDoc.reference.collection("PRODUCTS").get();

          for (var product in products.docs) {
            batch.delete(product.reference);
            operationCount++;
          }

          // 🔹 Delete STOCK doc
          batch.delete(stockDoc.reference);
          operationCount++;
        }

        // 🔹 Delete ROUTE doc
        batch.delete(routeDoc.reference);
        operationCount++;

        deleteCount++;

        // ⚠️ Batch safety
        if (operationCount >= 450) {
          print("⚡ Committing batch...");

          await batch.commit();
          batch = firestore.batch();
          operationCount = 0;
        }
      }

      // Final commit
      if (operationCount > 0) {
        await batch.commit();
      }

      print("🎉 Route cleanup completed: $deleteCount deleted");
    } catch (e) {
      print("❌ Error deleting routes: $e");
    }
  }

  List<ServiceRequestModel> _allFilteredServiceRequests = [];
  bool _isDownloadingServiceReport = false;

  bool get isDownloadingServiceReport => _isDownloadingServiceReport;

  Future<void> fetchAllFilteredServiceRequestsForExcel() async {
    try {
      _isDownloadingServiceReport = true;
      notifyListeners();

      Query query = FirebaseFirestore.instance.collection('SERVICE_REQUEST');

      // ---- Apply same filters ----
      if (fromCustomerReportDate != null) {
        final from = Timestamp.fromDate(fromCustomerReportDate!);
        final to = Timestamp.fromDate(
          toCustomerReportDate!.add(const Duration(days: 1)),
        );
        query = query
            .where('PICKED_UP_TIMESTAMP', isGreaterThanOrEqualTo: from)
            .where('PICKED_UP_TIMESTAMP', isLessThan: to);
      }

      if (selectedRegionForCustomerReport != null &&
          selectedRegionForCustomerReport!.isNotEmpty &&
          selectedRegionForCustomerReport != 'Region') {
        query =
            query.where('REGION', isEqualTo: selectedRegionForCustomerReport);
      }

      if (selectedRouteNoForReport != null &&
          selectedRouteNoForReport!.isNotEmpty &&
          selectedRouteNoForReport != 'Route') {
        query =
            query.where('ROUTE_NUMBER', isEqualTo: selectedRouteNoForReport);
      }

      if (selectedCustomerTypeForReport != null &&
          selectedCustomerTypeForReport!.isNotEmpty &&
          selectedCustomerTypeForReport != 'Customer Type') {
        query = query.where('CUSTOMER_CATEGORY',
            isEqualTo: selectedCustomerTypeForReport);
      }

      if (selectedComplaintTypeForReport != null &&
          selectedComplaintTypeForReport!.isNotEmpty &&
          selectedComplaintTypeForReport != 'Complaint Type') {
        query = query.where('MAIN_ISSUE',
            isEqualTo: selectedComplaintTypeForReport);
      }

      final queryText = serviceRequestSearchQuery.text.trim().toLowerCase();

      final snapshot = await query.get();

      _allFilteredServiceRequests = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return ServiceRequestModel.fromMap(data);
      }).where((req) {
        if (queryText.isEmpty) return true;
        return req.customerName.toLowerCase().contains(queryText) ||
            req.customerId.toLowerCase().contains(queryText);
      }).toList();
    } catch (e) {
      print('Error fetching all filtered service requests: $e');
      _allFilteredServiceRequests = [];
    } finally {
      _isDownloadingServiceReport = false;
      notifyListeners();
    }
  }

  Future<void> downloadFilteredServiceReportAsExceladmin() async {
    try {
      _isDownloadingServiceReport = true;
      notifyListeners();

      // 1. ---- Fetch Filtered Data ----
      Query query = db
          .collection("SERVICE_REQUEST")
          .orderBy("CREATED_AT", descending: true);

      if (selectedRegionForCustomerReport != null &&
          selectedRegionForCustomerReport != "Region") {
        query =
            query.where("REGION", isEqualTo: selectedRegionForCustomerReport);
      }
      if (selectedRouteNoForReport != null &&
          selectedRouteNoForReport != "Route") {
        query =
            query.where("ROUTE_NUMBER", isEqualTo: selectedRouteNoForReport);
      }
      if (selectedCustomerTypeForReport != null &&
          selectedCustomerTypeForReport.isNotEmpty &&
          selectedCustomerTypeForReport != "Customer Type") {
        query = query.where("CUSTOMER_CATEGORY",
            isEqualTo: selectedCustomerTypeForReport);
      }
      if (selectedComplaintTypeForReport != null &&
          selectedComplaintTypeForReport!.isNotEmpty) {
        query = query.where("MAIN_ISSUE",
            isEqualTo: selectedComplaintTypeForReport);
      }
      if (fromCustomerReportDate != null && toCustomerReportDate != null) {
        query = query
            .where("CREATED_AT",
                isGreaterThanOrEqualTo:
                    Timestamp.fromDate(fromCustomerReportDate!))
            .where("CREATED_AT",
                isLessThanOrEqualTo: Timestamp.fromDate(toCustomerReportDate!));
      }
      if (serviceRequestSearchQuery.text.isNotEmpty) {
        final keyword = serviceRequestSearchQuery.text.toLowerCase();
        query = query.where('SEARCHABLE_FIELD', arrayContains: keyword);
      }

      final snapshot = await query.get();
      print('✅ Total docs fetched for Excel: ${snapshot.docs.length}');

      _allFilteredServiceRequests = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return ServiceRequestModel.fromMap(data);
      }).toList();

      if (_allFilteredServiceRequests.isEmpty) {
        print('⚠️ No data to export');
        return;
      }

      // 2. ---- Initialize Excel ----
      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet() ?? 'Sheet1';
      final Sheet sheet = excel[sheetName];
      final fmt = DateFormat('dd/MM/yyyy');

      // 3. ---- Header Style (Bold only) ----
      final CellStyle headerStyle = CellStyle(
        bold: true,
        fontSize: 11,
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
      );

      // Normal Style for Data
      final CellStyle dataStyle = CellStyle(
        fontSize: 10,
      );

      int currentRow = 0;

      // 4. ---- Header Names ----
      final headers = [
        'Sl',
        'Product',
        'Serial No',
        'Product Type',
        'Complaint',
        'Complaint Brief',
        'Customer Name',
        'Customer ID',
        'Region',
        'Route',
        'Salesman',
        'Technician',
        'Pickup Date',
        'Pending Date',
        'Postponed Date',
        'Returned Date',
        'Serviced Date',
        'Damage Date',
        'Damage Reason',
        'Spare Parts',
        'Service Amount'
      ];

      // 5. ---- Write Header Row with Bold Style ----
      for (int col = 0; col < headers.length; col++) {
        var cell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: col, rowIndex: currentRow));
        cell.value = headers[col].toUpperCase(); // Capitalize for better look
        cell.cellStyle = headerStyle;
      }
      currentRow++;

      // 6. ---- Write Data Rows ----
      for (int i = 0; i < _allFilteredServiceRequests.length; i++) {
        final req = _allFilteredServiceRequests[i];

        final spareParts = req.spareParts.isEmpty
            ? '-'
            : req.spareParts
                .map((p) => '${p.productName} x${p.requestedQuantity}')
                .join(' | ');

        final rowData = [
          (i + 1).toString(),
          req.products['PRODUCT_NAME'] ?? '',
          req.productSerialNumber ?? '',
          req.products['SALE_TYPE'] ?? '',
          req.complaint,
          req.complaintBrief,
          req.customerName,
          req.customerId,
          req.region,
          req.route,
          req.salesMan,
          req.technicianName ?? '',
          req.pickupDate != null ? fmt.format(req.pickupDate!) : '',
          req.pendingDate != null ? fmt.format(req.pendingDate!) : '',
          req.postponedDate != null ? fmt.format(req.postponedDate!) : '',
          req.returnedDate != null ? fmt.format(req.returnedDate!) : '',
          req.servicedDate != null ? fmt.format(req.servicedDate!) : '',
          req.damageDate != null ? fmt.format(req.damageDate!) : '',
          req.damageReason ?? '',
          spareParts,
          req.serviceAmount?.toString() ?? '0',
        ];

        for (int col = 0; col < rowData.length; col++) {
          var cell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: col, rowIndex: currentRow));
          cell.value = rowData[col];
          cell.cellStyle = dataStyle; // Normal font for data
        }
        currentRow++;
      }

      // 7. ---- Download for Web ----
      if (kIsWeb) {
        final bytes = excel.encode();
        if (bytes == null) return;

        final blob = html.Blob([
          Uint8List.fromList(bytes)
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);

        final fileName =
            'service_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx';
        final anchor = html.AnchorElement(href: url)
          ..setAttribute('download', fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
        print('✅ Excel download triggered: $fileName');
      }
    } catch (e, stack) {
      print('❌ Excel Error: $e');
    } finally {
      _isDownloadingServiceReport = false;
      notifyListeners();
    }
  }

  Future<void> addOrUpdateComposition(
      {required BuildContext context, String? docId}) async {
    if (addCompositionLoader ||
        compositionNameArabicController.text.isEmpty ||
        compositionValueController.text.isEmpty ||
        compositionNameEnglishController.text.isEmpty) return;

    try {
      addCompositionLoader = true;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString("adminId") ?? "unknown";

      final now = DateTime.now();
      final id = docId ?? now.millisecondsSinceEpoch.toString();
      final en = compositionNameEnglishController.text.trim();
      final ar = compositionNameArabicController.text.trim();
      final value = compositionValueController.text.trim();
      Map<String, dynamic> data = {
        "COMPOSITION_ENGLISH": en,
        "COMPOSITION_ARABIC": ar,
        "COMPOSITION_VALUE": value,
        "UPDATED_DATE": now,
        "ADDED_BY": userId,
      };

      // 👉 ONLY for new document
      if (docId == null) {
        data["ADDED_DATE"] = now;
      }

      await FirebaseFirestore.instance
          .collection("COMPOSITIONS")
          .doc(id)
          .set(data, SetOptions(merge: true));
      if (docId == null) {
        // ➕ ADD locally (top of list)
        compositions.insert(
          0,
          CompositionModel(
            id: id,
            en: en,
            ar: ar,
            value: value,
          ),
        );
      } else {
        // ✏️ UPDATE locally
        final index = compositions.indexWhere((e) => e.id == id);
        if (index != -1) {
          compositions[index] = CompositionModel(
            id: id,
            en: en,
            ar: ar,
            value: value,
          );
        }
      }
      finish(context);
      // Clear fields
      compositionNameArabicController.clear();
      compositionNameEnglishController.clear();
      compositionValueController.clear();

      print(docId == null ? "✅ Composition added" : "✏️ Composition updated");
    } catch (e) {
      print("❌ Error: $e");
    } finally {
      addCompositionLoader = false;
      notifyListeners();
    }
  }

  List<CompositionModel> compositions = [];
  bool isLoadingComposition = false;

  Future<void> fetchCompositions() async {
    try {
      isLoadingComposition = true;
      notifyListeners();

      final snapshot = await FirebaseFirestore.instance
          .collection("COMPOSITIONS")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      compositions = snapshot.docs
          .map((docId) => CompositionModel.fromDoc(docId))
          .toList();
    } catch (e) {
      print("❌ Fetch error: $e");
    } finally {
      isLoadingComposition = false;
      notifyListeners();
    }
  }

  void setEditCompositionCtrls({
    required String englishComposition,
    required String arabicComposition,
    required String valueComposition,
  }) {
    compositionNameEnglishController.text = englishComposition;
    compositionNameArabicController.text = arabicComposition;
    compositionValueController.text = valueComposition;
    notifyListeners();
  }

  Future<void> deleteComposition(String docId, BuildContext context) async {
    try {
      addCompositionLoader = true;
      notifyListeners();

      await FirebaseFirestore.instance
          .collection("COMPOSITIONS")
          .doc(docId)
          .delete();

      // 🔥 Remove from local list (instant UI update)
      compositions.removeWhere((item) => item.id == docId);
      finish(context);
      print("🗑 Composition deleted");
    } catch (e) {
      print("❌ Delete error: $e");
    } finally {
      addCompositionLoader = false;
      notifyListeners();
    }
  }

  void clearCompositionCntrl() {
    compositionNameEnglishController.clear();
    compositionNameArabicController.clear();
    compositionValueController.clear();
    notifyListeners();
  }

  final focusArabic = FocusNode();
  final focusEnglish = FocusNode();
  final focusValue = FocusNode();
  bool isEnableSelection = false;
  void enableSelectionDsr() {
    isEnableSelection = !isEnableSelection;
    notifyListeners();
  }

  List<Map<String, dynamic>> selectedDsrListIndex = [];
  void addDsrSelectedIndex(String docId, String customerId) {
    final exists = selectedDsrListIndex.any(
      (e) => e['docId'] == docId && e['customerId'] == customerId,
    );

    if (exists) {
      selectedDsrListIndex.removeWhere(
        (e) => e['docId'] == docId && e['customerId'] == customerId,
      );
    } else {
      selectedDsrListIndex.add({
        'docId': docId,
        'customerId': customerId,
      });
    }

    notifyListeners();
  }

  Set<String> _uniqueKeys = {};

  Future<void> selectAllIndex() async {
    selectedDsrListIndex.clear();
    _uniqueKeys.clear();

    final int totalPages = (dsrClearanceDocCount / dsrClearancePageSize).ceil();

    isLoadingDsrClearance = true;
    notifyListeners();

    await _fetchAllPages(totalPages: totalPages);

    isLoadingDsrClearance = false;
    notifyListeners();
  }

  // void selectAllIndex() {
  //   selectedDsrListIndex = List.generate(
  //     filterDsrClearanceRequestsListAdmin.length,
  //     (index) => index,
  //   );

  //   await _fetchAllPages(totalPages: totalPages);

  //   isLoadingDsrClearance = false;
  //   notifyListeners();
  // }
  Future<void> _fetchAllPages({
    required int totalPages,
  }) async {
    for (int page = 0; page < totalPages; page++) {
      await fetchDsrClearanceAtPage(
        page,
        queryText: dsrClearanceSearchQuery.text,
        regionQuery:
            selectedRegionForDSR == "All" ? null : selectedRegionForDSR,
        statusQuery: selectedDsrStatus,
        fromDate: fromDate,
        toDate: toDate,
        // important
      );

      _addItemsToSelection(
        filterDsrClearanceRequestsListAdmin,
        _uniqueKeys, // will define below
      );
    }
    fetchDsrClearanceAtPage(
      0,
      queryText: dsrClearanceSearchQuery.text,
      regionQuery: selectedRegionForDSR == "All" ? null : selectedRegionForDSR,
      statusQuery: selectedDsrStatus,
      fromDate: fromDate,
      toDate: toDate,
      // important
    );
  }

  void _addItemsToSelection(
    List<dynamic> items,
    Set<String> uniqueKeys,
  ) {
    for (var item in items) {
      final key = _getKey(item.docId, item.customerId);

      if (uniqueKeys.add(key)) {
        selectedDsrListIndex.add({
          'docId': item.docId,
          'customerId': item.customerId,
        });
      }
    }
  }

  String _getKey(String docId, String customerId) {
    return "${docId}_$customerId";
  }

  void removeAllIndex() {
    selectedDsrListIndex.clear();
    notifyListeners();
  }

  Future<void> clearAllClearence(BuildContext context) async {
    for (var item in selectedDsrListIndex) {
      await sendDsrClearanceRequestFromAdmin(
        context,
        item['docId'],
        item['customerId'],
      );
    }
    isEnableSelection = false;
    selectedDsrListIndex.clear(); // optional
    notifyListeners();
  }

  Future<void> fetchStaffForPhoneOrderFilter({String? regionId}) async {
    const allowedRoles = [
      'Driver',
      'Salesman',
      'Sales Executive',
      'Customer Care',
    ];

    log("🔄 fetchStaffForPhoneOrderFilter called with regionId: $regionId");

    isStaffLoading = true;
    notifyListeners();

    try {
      // ✅ whereIn mathram — orderBy illaa (index issue avoid cheyyaan)
      Query query = db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", whereIn: allowedRoles)
          .where("STATUS", isEqualTo: "ACTIVE");

      // Region filter
      if (regionId != null && regionId.isNotEmpty && regionId != 'All') {
        query = query.where("STAFF_REGION", isEqualTo: regionId);
        log("🔍 Applying region filter: $regionId");
      }

      log("📡 Executing Firestore query...");
      final snapshot = await query.get();

      phoneOrderStaffList = snapshot.docs
          .map((doc) =>
              StaffDetailsClass.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      log("✅ Staff fetched: ${phoneOrderStaffList.length}");
      if (phoneOrderStaffList.isNotEmpty) {
        log("📋 First 3 staff names: ${phoneOrderStaffList.take(3).map((s) => s.staffName).toList()}");
      }
    } catch (e) {
      log("❌ Error fetching staff: $e");
      phoneOrderStaffList = [];
    } finally {
      isStaffLoading = false;
      notifyListeners();
      log("🏁 fetchStaffForPhoneOrderFilter completed");
    }
  }

  /// Fetch all service agreements for admin dashboard navigation
  Future<List<ServiceAgreementModelForSalesmanager>>
      fetchAllServiceAgreementsForAdmin(
    String regionId,
    String routeNumber,
    DateTime startDate,
    DateTime endDate,
  ) async {
    print("Fetching all service agreements for admin route: $routeNumber");
    try {
      final billQuerySnapshot = await FirebaseFirestore.instance
          .collection("SERVICE_AGREEMENTS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      List<ServiceAgreementModelForSalesmanager> serviceAgreements = [];

      if (billQuerySnapshot.docs.isNotEmpty) {
        for (var doc in billQuerySnapshot.docs) {
          final map = doc.data();

          // Parse products (only 'Accessories' category)
          final Map<String, ProductsModel> products = {};
          if (map['PRODUCTS'] != null &&
              map['PRODUCTS'] is Map<String, dynamic>) {
            final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
            for (var entry in productsMap.entries) {
              final value = entry.value;
              if (value is Map<String, dynamic> &&
                  value["CATEGORY"] == 'Accessories') {
                products[entry.key] = ProductsModel.fromMap(value);
              }
            }
          }

          // Parse five gallon bottle info
          FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
            deposit: 0,
            facility: 0,
            totalPrice: 0,
            totalCount: 0,
            depositPrice: 0,
            facilityPrice: 0,
          );

          if (map['FIVE_GALLON_BOTTLE'] != null &&
              map['FIVE_GALLON_BOTTLE'] is Map<String, dynamic>) {
            final fiveGallonMap =
                map['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>;
            fiveGallonBottle = FiveGallonBottleModel.fromMap(fiveGallonMap);
          }

          serviceAgreements.add(ServiceAgreementModelForSalesmanager(
            billId: doc.id,
            agreementId: doc.id,
            customerId: map["CUSTOMER_ID"] ?? '',
            customerName: map["CUSTOMER_NAME"] ?? '',
            customerPhone: map["CUSTOMER_PHONE"] ?? '',
            agreementType: map["AGREEMENT_TYPE"] ?? '',
            buildingName: map["BUILDING_NAME"] ?? '',
            buildingNumber: map["BUILDING_NUMBER"] ?? '',
            buildingId: map["BUILDING_ID"] ?? '',
            region: map["REGION"] ?? '',
            landMark: map["LANDMARK"] ?? "",
            roomNumber: map["ROOM_NUMBER"] ?? '',
            route: map["ROUTE_NUMBER"] ?? '',
            floor: map["FLOOR"] ?? '',
            addedDate: map["ADDED_BY_DATE"] is Timestamp
                ? (map["ADDED_BY_DATE"] as Timestamp).toDate()
                : DateTime.parse(map["ADDED_BY_DATE"].toString()),
            fiveGallonBottle: fiveGallonBottle,
            products: products,
            isExpanded: false,
            totalPrice: map["TOTAL_PRICE"] ?? 0,
            serviceDay: map["DELIVERY_DAY"] is List
                ? List<dynamic>.from(map["DELIVERY_DAY"])
                : (map["DELIVERY_DAY"] != null
                    ? [map["DELIVERY_DAY"].toString()]
                    : []),
            email: map["EMAIL_ID"] ?? '',
            addedByName: map['ADDED_BY_NAME'] ?? '',
            addedBy: map['ADDED_ADMIN_TYPE'] ?? '',
            regionId: map["REGION_ID"] ?? '',
            trn: map['TRN_NUMBER'] ?? '',
            focBottles: map["FOC_BOTTLES"] ?? 0,
            addedById: map['ADDED_BY_ID'] ?? '',
          ));
        }

        print(
            "Total service agreements fetched for admin: ${serviceAgreements.length}");
      } else {
        print(
            "No service agreements found for region: $regionId, route: $routeNumber");
      }

      return serviceAgreements;
    } catch (e) {
      print("Error fetching all service agreements for admin: $e");
      return [];
    }
  }

  String? editingAmountRequestId;
  final Map<String, TextEditingController> _amountControllers = {};

  TextEditingController getAmountController(
      String requestId, String currentAmount) {
    if (!_amountControllers.containsKey(requestId)) {
      _amountControllers[requestId] =
          TextEditingController(text: currentAmount);
    }
    return _amountControllers[requestId]!;
  }

  void startEditAmount(String requestId) {
    editingAmountRequestId = requestId;
    notifyListeners();
  }

  void cancelEditAmount() {
    editingAmountRequestId = null;
    notifyListeners();
  }

  bool isUpdatingAmount = false;

  Future<void> updateServiceAmount({
    required BuildContext context,
    required String serviceRequestId,
    required String newAmount,
  }) async {
    if (newAmount.isEmpty) {
      showToast('Please enter a valid amount');
      return;
    }
    try {
      isUpdatingAmount = true;
      notifyListeners();

      await FirebaseFirestore.instance
          .collection('SERVICE_REQUEST')
          .doc(serviceRequestId)
          .update({'SERVICE_AMOUNT': newAmount});

      final index = filterServiceRequestReportList
          .indexWhere((e) => e.serviceRequestId == serviceRequestId);
      if (index != -1) {
        filterServiceRequestReportList[index] =
            filterServiceRequestReportList[index]
                .copyWith(serviceAmount: newAmount);
      }

      editingAmountRequestId = null;
      _amountControllers.remove(serviceRequestId);
      showToast('Amount updated successfully');
    } catch (e) {
      showToast('Failed to update amount');
    } finally {
      isUpdatingAmount = false;
      notifyListeners();
    }
  }

  bool isFocFilterClicked = false;
  bool isMFocFilterClicked = false;

  void toggleFocFilter() {
    isFocFilterClicked = !isFocFilterClicked;

    selectedFocForReport = isFocFilterClicked ? 'FOC' : 'All';
    notifyListeners();
  }

  void toggleMFocFilter() {
    isMFocFilterClicked = !isMFocFilterClicked;
    selectedMFocForReport = isMFocFilterClicked ? 'MFOC' : 'All';
    notifyListeners();
  }

  bool isEnableFoc = false;
  bool isEnableMFoc = false;
  void toggleFocButton() {
    isEnableFoc = !isEnableFoc;
    selectedFocForReport = isEnableFoc ? "FOC" : "All";
    notifyListeners();
  }

  void toggleMFocButton() {
    isEnableMFoc = !isEnableMFoc;
    selectedMFocForReport = isEnableMFoc ? "MFOC" : "All";
    notifyListeners();
  }

  String? get selectedStaffNameForFilter {
    if (selectedStaffForPhoneOrder == null) return null;
    try {
      return phoneOrderStaffList
          .firstWhere((s) => s.staffId == selectedStaffForPhoneOrder)
          .staffName;
    } catch (_) {
      return null;
    }
  }

  void toggleServiceAgreement(int index) {
    serviceAgreementsByAdmin[index].isExpanded =
        !serviceAgreementsByAdmin[index].isExpanded;
    notifyListeners();
  }
  TextEditingController bulkFromPriceCtlr=TextEditingController();
  TextEditingController bulkToPriceCtlr=TextEditingController();
}
