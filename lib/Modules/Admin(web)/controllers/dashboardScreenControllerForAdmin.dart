import 'package:riviere/Services/firestore_logger.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Sales Executive/models/EnquiryModel.dart';

import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../SalesManager/modalClass/MissingAndExcessModel.dart';
import '../../SalesManager/modalClass/serviceAgreementModelForSalesManager.dart';
import '../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../Salesman/models/serviceAgreement_model.dart';
import '../models/RoutesModel.dart';
import '../models/adminModels.dart';
import 'admin_controllers.dart';

class DashboardScreenProviderForAdmin with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  int? notificationsCount;
  int? employeeCount;
  int? totalCount;
  int? missingAdjustmentCount;
  int? lostAdjustmentCount;
  int? customersCount;
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;
  bool isReportSidebarVisible = true;

  void toggleReportSidebarVisibility() {
    isReportSidebarVisible = !isReportSidebarVisible;
    notifyListeners();
  }

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  int _selectedReportIndex = 0;

  int get selectedReportIndex => _selectedReportIndex;

  void setSelectedReportIndex(int index) {
    _selectedReportIndex = index;
    notifyListeners();
  }

  String _currentServiceTab = 'New';
  String get currentServiceTab => _currentServiceTab;

  void updateServiceTab(String item) {
    _currentServiceTab = item;
    notifyListeners();
  }

  String _currentCustomerTab = 'Active Customers';
  String get currentCustomerTab => _currentCustomerTab;

  void updateCustomerTab(String item) {
    _currentCustomerTab = item;
    notifyListeners();
  }

  String _selectedEmp = 'All';

  String get selectedEmp => _selectedEmp;

  void setSelectedEmp(String employee) {
    _selectedEmp = employee;
    notifyListeners();
  }

  String _selectedEmployee = 'All';

  String get selectedEmployee => _selectedEmployee;

  void setSelectedEmployee(String employee) {
    _selectedEmployee = employee;
    notifyListeners();
  }

  String _selectedCategory = 'Pending';

  String get selectedCategory => _selectedCategory;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  String _selectedCompanyAdjustmentTabOne = 'Pending';

  String get selectedCompanyAdjustmentTabOne =>
      _selectedCompanyAdjustmentTabOne;

  void setSelectedCompanyAdjustmentTabOne(String category) {
    _selectedCompanyAdjustmentTabOne = category;
    notifyListeners();
  }

  String _selectedCompanyAdjustmentTabTwo = 'Pending';

  String get selectedCompanyAdjustmentTabTwo =>
      _selectedCompanyAdjustmentTabTwo;

  void setSelectedCompanyAdjustmentTabTwo(String category) {
    _selectedCompanyAdjustmentTabTwo = category;
    notifyListeners();
  }

  String _selectedCompanyAdjustmentTab = 'Missing Adjustment';

  String get selectedCompanyAdjustmentTab => _selectedCompanyAdjustmentTab;

  void setSelectedCompanyAdjustmentTab(String category) {
    _selectedCompanyAdjustmentTab = category;
    notifyListeners();
  }

  String _selectedCity = 'All';

  String get selectedCity => _selectedCity;

  void setSelectedCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

  String _selectedAllRegion = 'All';

  String get selectedAllRegion => _selectedAllRegion;

  void setSelectedAllRegion(String city) {
    _selectedAllRegion = city;
    notifyListeners();
  }

  String _selectedSalesman = 'All';
  String _selectedSalesExecutive = 'All';
  String _selectedDriver = 'All';
  String _selectedStoreOperator = 'All';
  String _selectedCCAgent = 'All';
  String _selectedCashier = 'All';
  String _selectedHeadCashier = 'All';
  String _selectedFinanceManager = 'All';
  String _selectedServiceTechnician = 'All';
  String _selectedSalesManager = 'All';
  String _selectedCCManager = 'All';
  String _selectedStoreManager = 'All';
  String _selectedBranchManager = 'All';

  // Getters for each role
  String get selectedSalesman => _selectedSalesman;
  String get selectedSalesExecutive => _selectedSalesExecutive;
  String get selectedDriver => _selectedDriver;
  String get selectedStoreOperator => _selectedStoreOperator;
  String get selectedCCAgent => _selectedCCAgent;
  String get selectedCashier => _selectedCashier;
  String get selectedHeadCashier => _selectedHeadCashier;
  String get selectedFinanceManager => _selectedFinanceManager;
  String get selectedServiceTechnician => _selectedServiceTechnician;
  String get selectedSalesManager => _selectedSalesManager;
  String get selectedCCManager => _selectedCCManager;
  String get selectedStoreManager => _selectedStoreManager;
  String get selectedBranchManager => _selectedBranchManager;

  // Setters for each role
  void setSelectedSalesman(String value) {
    _selectedSalesman = value;
    notifyListeners();
  }

  void setSelectedSalesExecutive(String value) {
    _selectedSalesExecutive = value;
    notifyListeners();
  }

  void setSelectedDriver(String value) {
    _selectedDriver = value;
    notifyListeners();
  }

  void setSelectedStoreOperator(String value) {
    _selectedStoreOperator = value;
    notifyListeners();
  }

  void setSelectedCCAgent(String value) {
    _selectedCCAgent = value;
    notifyListeners();
  }

  void setSelectedCashier(String value) {
    _selectedCashier = value;
    notifyListeners();
  }

  void setSelectedHeadCashier(String value) {
    _selectedHeadCashier = value;
    notifyListeners();
  }

  void setSelectedFinanceManager(String value) {
    _selectedFinanceManager = value;
    notifyListeners();
  }

  void setSelectedServiceTechnician(String value) {
    _selectedServiceTechnician = value;
    notifyListeners();
  }

  void setSelectedSalesManager(String value) {
    _selectedSalesManager = value;
    notifyListeners();
  }

  void setSelectedCCManager(String value) {
    _selectedCCManager = value;
    notifyListeners();
  }

  void setSelectedStoreManager(String value) {
    _selectedStoreManager = value;
    notifyListeners();
  }

  void setSelectedBranchManager(String value) {
    _selectedBranchManager = value;
    notifyListeners();
  }

  String _selectedTab = 'Coupons';

  String get selectedTab => _selectedTab;

  void setSelectedTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  bool? showCustomerDetails;
  bool? showAddProduct;
  bool? ProductDetalPage;
  bool? showAddCoupon;
  AdminEnquiryModel? selectedEnquirysss; // Assuming Enquiry is your model class
  bool _showEnquiryDetail = false;
  AdminEnquiryModel? get selectedEnquiry => selectedEnquirysss;
  bool get showEnquiryDetail => _showEnquiryDetail;

  void setSelectedEnquiry(AdminEnquiryModel enquiry) {
    selectedEnquirysss = enquiry;
    notifyListeners();
  }

  bool? showRouteDetail;
  bool? showCustomerDetail;
  bool? showServiceAgreement;
  bool? showMissingAdjustment;
  bool? showProductSalesReport;
  bool? showBuildSettings;

  void showBuildSettingsScreen() {
    showBuildSettings = true;
    notifyListeners();
  }

  void showProductSalesReportScreen() {
    showProductSalesReport = true;
    notifyListeners();
  }

  String? selectedRouteForAgreements;
  String? selectedRegionForAgreements;
  void showServiceAgreementScreen(String route, String regionId) {
    showServiceAgreement = true;
    selectedRouteForAgreements = route;
    selectedRegionForAgreements = regionId;
    notifyListeners();
  }

  String? selectedRouteForAdjustments;
  String? selectedRegionForAdjustments;
  void showMissingAdjustmentScreen(String route, String region) {
    selectedRouteForAdjustments = route;
    selectedRegionForAdjustments = region;
    showMissingAdjustment = true;
    notifyListeners();
  }

  AdminViewRoutesModel? selectedRoute;
  CustomerReportModel? selectedCustomer;
  void showRouteScreen(AdminViewRoutesModel route) {
    print("showRouteScreen called with route: ${route.routeName}");
    selectedRoute = route;
    showRouteDetail = true;
    _routeSubIndex = 1;
    print(
        "Selected route: ${selectedRoute?.routeName}, showRouteDetail: $showRouteDetail");
    notifyListeners();
  }
  void showCustomerDetailsScreen(CustomerReportModel customer) {
    print("showRouteScreen called with route: ${customer.customerName}");
    selectedCustomer = customer;
    showCustomerDetail = true;
    _customerSubIndex = 1;
    notifyListeners();
  }
  void closeCustomerDetailsScreen() {
    selectedCustomer=null;
    showCustomerDetail = false;
    _customerSubIndex =0;
    notifyListeners();
  }

  void showAddCouponScreen() {
    showAddCoupon = true;
    notifyListeners();
  }

  void showEnquiryDetailScreen() {
    _showEnquiryDetail = true;
    notifyListeners();
  }

  int showCustomerIndex = 0;
  void showCustomerDetailScreen(index) {
    showCustomerIndex = index;
    showCustomerDetails = true;
    notifyListeners();
  }

  void showAddProductScreen() {
    showAddProduct = true;
    notifyListeners();
  }

  void showProductDetailPage() {
    ProductDetalPage = true;
    notifyListeners();
  }

  void backToRoutScreen() {
    showServiceAgreement = false;
    ProductDetalPage = false;
    showMissingAdjustment = false;
    showProductSalesReport = false;
    showBuildSettings = false;
    notifyListeners();
  }

  void backToPreviousScreen() {
    showRouteDetail = false;
    _routeSubIndex = 0;
    _showEnquiryDetail = false;
    selectedEnquirysss = null;
    showAddCoupon = false;
    showAddProduct = false;
    showCustomerDetails = false;
    notifyListeners();
  }

  List<int> _counters = [
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
  ]; // 8 counters

  int getCounter(int index) {
    if (index < 0 || index >= _counters.length) {
      throw RangeError(
          'Index out of range: index should be between 0 and ${_counters.length - 1}');
    }
    return _counters[index];
  }

  void increment(int index) {
    if (index < 0 || index >= _counters.length) {
      throw RangeError(
          'Index out of range: index should be between 0 and ${_counters.length - 1}');
    }
    _counters[index]++;
    notifyListeners();
  }

  void decrement(int index) {
    if (index < 0 || index >= _counters.length) {
      throw RangeError(
          'Index out of range: index should be between 0 and ${_counters.length - 1}');
    }
    if (_counters[index] > 0) {
      _counters[index]--;
      notifyListeners();
    }
  }

  List<String> regionRoutes = ['ALL'];
  String? selectedSRoute;
  Future<List<String>> fetchRoutesForRegion(String addedByRegion) async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('SERVICE_AGREEMENTS')
          .where('REGION', isEqualTo: addedByRegion)
          .get();

      final routes = <String>{};
      for (var doc in querySnapshot.docs) {
        final route = doc.data()['ROUTE_NUMBER'] as String?;
        if (route != null && route.isNotEmpty) {
          routes.add(route);
        }
      }

      final routeList = routes.toList()..sort();
      print('Fetched routes for region $addedByRegion: $routeList');
      return routeList.isNotEmpty ? routeList : ['No Routes Available'];
    } catch (e) {
      print('Error fetching routes for region $addedByRegion: $e');
      return ['Error Fetching Routes'];
    }
  }

  List<ServiceAgreementModelForSalesmanager> serviceAgreementsBySalesManager =
      [];
  List<ServiceAgreementModelForSalesmanager>
      filterserviceAgreementsBySalesManager = [];
  int serviceAgreementsCount = 0;

  Future<void> fetchServiceAgreementsForSalesManager(String addedByRegion,
      String agreementType, DateTime startDate, DateTime endDate) async {
        final session = FirestoreLogger.I.startSession(
          functionName: 'fetchServiceAgreementsForSalesManager',
          moduleName: 'AdminWeb',
          screenName: 'Admin Dashboard Screen',
        );
    try {
      // Fetch routes for the region
      regionRoutes = await fetchRoutesForRegion(addedByRegion);

      notifyListeners();

      // Fetch service agreements
      final billQuerySnapshot = await FirebaseFirestore.instance
          .collection("SERVICE_AGREEMENTS")
          .where("REGION", isEqualTo: addedByRegion)
          .where("AGREEMENT_TYPE", isEqualTo: agreementType)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();
          session.trackRead('SERVICE_AGREEMENTS', 'query', billQuerySnapshot.docs.length);

      if (billQuerySnapshot.docs.isNotEmpty) {
        serviceAgreementsBySalesManager.clear();
        for (var element in billQuerySnapshot.docs) {
          Map<dynamic, dynamic> map = element.data();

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

          serviceAgreementsBySalesManager
              .add(ServiceAgreementModelForSalesmanager(
            agreementId: map["AGREEMENT_ID"] ?? '',
            billId: map["BILL_ID"] ?? '',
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
            addedDate: map["ADDED_BY_DATE"].toDate(),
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
        filterserviceAgreementsBySalesManager = serviceAgreementsBySalesManager;
      } else {
        print(
            "No service agreements found for region: $addedByRegion :$agreementType");
        serviceAgreementsBySalesManager.clear();
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching service agreements: $e");
      serviceAgreementsBySalesManager.clear();
      regionRoutes = ['Error Fetching Routes'];
      selectedRoute = null;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  List<int> totalProgressItems = [];
  List<int> deliveredProgressItems = [];
  List<int> pendingProgressItems = [];
  List<int> cancelledProgressItems = [];
  int totalCancelledBottles = 0;
  int totalBuildings = 0;
  int totalCancelledBuildings = 0;
  int totalDeliveredBuilding = 0;
  int totalPendingBuilding = 0;
  int totalCustomersCount = 0;
  int completedCustomersCount = 0;
  int cancelledCustomersCount = 0;
  double totalBottlesCount = 0;
  double totalCompletedBottlesCount = 0;
  double totalCancelledBottlesCount = 0;
  int totalPhoneOrders = 0;
  int completedPhoneOrders = 0;
  int cancelledPhoneOrders = 0;

  double currentPercent = 0;
  void updatePercentage() {
    currentPercent = 0;
    if (completedCustomersCount > 0) {
      currentPercent = ((completedCustomersCount + cancelledCustomersCount) /
              totalCustomersCount) *
          100;
    } else {
      currentPercent = 0;
    }
    notifyListeners();
  }

  fetchTodayOverView(String route, DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTodayOverView',
      moduleName: 'AdminWeb',
      screenName: 'Admin Dashboard Screen',
    );
    totalCancelledBottles = 0;
    totalBuildings = 0;
    totalCancelledBuildings = 0;
    totalPendingBuilding = 0;
    totalDeliveredBuilding = 0;

    String today = DateFormat('EEEE').format(DateTime.now());
    final results = await Future.wait([
      db
          .collection('CUSTOMERS')
          .where("ROUTE_NUMBER", isEqualTo: route)
          .where("DELIVERY_DAY", arrayContains: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .get(),
      db
          .collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", isEqualTo: route)
          .where("STATUS", isEqualTo: "COMPLETED")
          .get(),
      db
          .collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_NUMBER", isEqualTo: route)
          .where("STATUS", isEqualTo: "CANCELLED")
          .get(),
    ]);

    final customersQuery = results[0];
    final completedBillsQuery = results[1];
    final cancelledBillsQuery = results[2];

    session.trackRead('CUSTOMERS', 'query', customersQuery.docs.length);
    session.trackRead('BILLS', 'query', completedBillsQuery.docs.length);
    session.trackRead('BILLS', 'query', cancelledBillsQuery.docs.length);

    final Set<String> uniqueBuildings = {};

    for (final doc in customersQuery.docs) {
      final bid = doc.data()['BUILDING_ID'] as String?;
      if (bid != null && bid.isNotEmpty) {
        // Only count each building ID once
        if (!uniqueBuildings.contains(bid)) {
          uniqueBuildings.add(bid);
          totalBuildings++;
        }
      }
    }

// Track unique completed building IDs
    final Set<String> uniqueCompletedBuildings = {};

    for (final doc in completedBillsQuery.docs) {
      final data = doc.data();
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final bid = data['BUILDING_ID'] as String?;
      if (bid != null && bid.isNotEmpty) {
        if (!uniqueCompletedBuildings.contains(bid)) {
          uniqueCompletedBuildings.add(bid);
          totalDeliveredBuilding++;
        }
      }
    }
    final Set<String> uniqueCancelledBuildings = {};

    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data();
      final fromWhere = (data['FROM_WHERE'] ?? '').toString().toUpperCase();
      final phoneOrderId = (data['PHONE_ORDER_ID'] ?? '').toString();
      if (fromWhere == "PHONE_ORDER" ||
          fromWhere == "PHONE ORDER" ||
          fromWhere == "PHONEORDER" ||
          phoneOrderId.isNotEmpty) {
        continue;
      }
      final bid = data['BUILDING_ID'] as String?;
      if (bid != null && bid.isNotEmpty) {
        if (!uniqueCancelledBuildings.contains(bid)) {
          uniqueCancelledBuildings.add(bid);
          totalCancelledBuildings++;
        }
      }
    }
    totalDeliveredBuilding = totalDeliveredBuilding + totalCancelledBuildings;
    totalPendingBuilding = totalBuildings - totalDeliveredBuilding;
    totalProgressItems = [
      totalCustomersCount,
      totalBottlesCount.toInt(),
      totalPhoneOrders,
      totalPetBottles
    ];
    cancelledProgressItems = [
      cancelledCustomersCount,
      totalCancelledBottlesCount.toInt(),
      cancelledPhoneOrders,
      0
    ];
    deliveredProgressItems = [
      completedCustomersCount,
      totalCompletedBottlesCount.toInt(),
      completedPhoneOrders,
      0
    ];
    pendingProgressItems = [
      totalCustomersCount - (completedCustomersCount + cancelledCustomersCount),
      (totalBottlesCount -
              (totalCompletedBottlesCount + totalCancelledBottlesCount))
          .toInt(),
      totalPhoneOrders - (completedPhoneOrders + cancelledPhoneOrders),
      0
    ];

    notifyListeners();
    session.end();
  }

  int totalPetBottles = 0;
  fetchPetBottlesOverview(String route) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPetBottlesOverview',
      moduleName: 'AdminWeb',
      screenName: 'Admin Dashboard Screen',
    );
    totalPetBottles = 0;
    final String today = DateFormat('EEEE').format(DateTime.now());
    final querySnap = await db
        .collection('CUSTOMERS')
        .where('ROUTE_NUMBER', isEqualTo: route)
        .where('DELIVERY_DAY', arrayContains: today)
        .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
        .get();
    session.trackRead('CUSTOMERS', 'query', querySnap.docs.length);
    if (querySnap.docs.isEmpty) return 0;
    for (final doc in querySnap.docs) {
      final productsRaw = doc.data()['PRODUCTS'];
      if (productsRaw is! Map) continue;
      final products = Map<String, dynamic>.from(productsRaw);
      totalPetBottles += products.values
          .where((p) =>
              (p['CATEGORY'] as String).trim() == 'Pet Bottles' &&
              (p['PLAN'] as String).trim() == 'Weekly')
          .map((p) => p['QUANTITY'] as num? ?? 0)
          .fold<int>(0, (total, q) => total + q.toInt());
    }

    notifyListeners();
    session.end();
  }

  Future<void> fetchTodayDeliveriesCount(
      String rote, DateTime startDate, DateTime endDate) async {
        final session = FirestoreLogger.I.startSession(
          functionName: 'fetchTodayDeliveriesCount',
          moduleName: 'AdminWeb',
          screenName: 'Admin Dashboard Screen',
        );
    print("DEBUG: Route=$rote, StartDate=$startDate, EndDate=$endDate");

    totalCustomersCount = 0;
    completedCustomersCount = 0;
    cancelledCustomersCount = 0;
    totalBottlesCount = 0;
    totalCompletedBottlesCount = 0;
    totalCancelledBottlesCount = 0;
    totalPhoneOrders = 0;
    completedPhoneOrders = 0;
    cancelledPhoneOrders = 0;
    // notifyListeners();

    String today = DateFormat('EEEE').format(DateTime.now());

    final startDT = DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0);
    final endDT = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999);
    final startDateStr =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    final results = await Future.wait([
      db
          .collection('CUSTOMERS')
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .where("DELIVERY_DAY", arrayContains: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .count()
          .get(),
      db
          .collection('CUSTOMERS')
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .where("DELIVERY_DAY", arrayContains: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .aggregate(sum('DSR_BOTTLES'))
          .get(),

      // Query 3: Get customers for today
      db
          .collection('CUSTOMERS')
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .where("DELIVERY_DAY", arrayContains: today)
          .get(),

      // Query 4: Get bills for date range
      db
          .collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .get(),

      // Query 5: Get completed bottles count
      db
          .collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .aggregate(sum('DSR_BOTTLES'))
          .get(),

      db
          .collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("STATUS", isEqualTo: "CANCELLED")
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .get(),

      // Query 7: Get cancelled bottles count
      db
          .collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("STATUS", isEqualTo: "CANCELLED")
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .aggregate(sum('DSR_BOTTLES'))
          .get(),
      db
          .collection("PHONE_ORDERS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDT)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDT)
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .get(),
      db
          .collection("PHONE_ORDERS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDateStr)
          .where("ROUTE_NUMBER", isEqualTo: rote)
          .get(),
    ]);

    // Extract results with proper casting
    final customersCount = results[0] as AggregateQuerySnapshot;
    final totalBottleQuery = results[1] as AggregateQuerySnapshot;
    final querySnapshot = results[2] as QuerySnapshot;
    final billQuerySnapshot = results[3] as QuerySnapshot;
    final billCompletedBottleQuery = results[4] as AggregateQuerySnapshot;
    final cancelBillQuerySnapshot = results[5] as QuerySnapshot;
    final cancelBillCancelledBottleQuery = results[6] as AggregateQuerySnapshot;
    final phoneSnapTS = results[7] as QuerySnapshot;
    final phoneSnapStr = results[8] as QuerySnapshot;

    session.trackRead('CUSTOMERS', 'query', customersCount.count ?? 0);
    session.trackRead('CUSTOMERS', 'query', totalBottleQuery.count ?? 0 );
    session.trackRead('CUSTOMERS', 'query', querySnapshot.docs.length);
    session.trackRead('CUSTOMERS', 'query', billQuerySnapshot.docs.length);
    session.trackRead('CUSTOMERS', 'query', billCompletedBottleQuery.count ?? 0);
    session.trackRead('CUSTOMERS', 'query', cancelBillQuerySnapshot.docs.length);
    session.trackRead('CUSTOMERS', 'query', cancelBillCancelledBottleQuery.count ?? 0);
    session.trackRead('CUSTOMERS', 'query', phoneSnapTS.docs.length);
    session.trackRead('CUSTOMERS', 'query', phoneSnapStr.docs.length);

    final Map<String, QueryDocumentSnapshot> phoneDocsMap = {};
    for (final doc in phoneSnapTS.docs) {
      phoneDocsMap[doc.id] = doc;
    }
    for (final doc in phoneSnapStr.docs) {
      phoneDocsMap[doc.id] = doc;
    }

    totalPhoneOrders = phoneDocsMap.length;
    completedPhoneOrders = phoneDocsMap.values.where((doc) {
      final data = doc.data() as Map<String, dynamic>?;
      final status = (data?['PHONE_ORDER_STATUS'] ?? data?['STATUS'] ?? '')
          .toString()
          .toUpperCase();
      return status == 'COMPLETED';
    }).length;
    cancelledPhoneOrders = phoneDocsMap.values.where((doc) {
      final data = doc.data() as Map<String, dynamic>?;
      final status = (data?['PHONE_ORDER_STATUS'] ?? data?['STATUS'] ?? '')
          .toString()
          .toUpperCase();
      return status == 'CANCELLED';
    }).length;
    // Process results
    totalCustomersCount = customersCount.count ?? 0;
    totalBottlesCount = totalBottleQuery.getSum('DSR_BOTTLES') ?? 0;

    List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      return data;
    }).toList();

    List<String> billCustomerIds = billQuerySnapshot.docs
        .where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final fromWhere = (data["FROM_WHERE"] ?? "").toString().toUpperCase();
          final phoneOrderId = (data["PHONE_ORDER_ID"] ?? "").toString();
          return fromWhere != "PHONE_ORDER" &&
              fromWhere != "PHONE ORDER" &&
              fromWhere != "PHONEORDER" &&
              phoneOrderId.isEmpty;
        })
        .map((doc) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          return (data["CUSTOMER_ID"] ?? "").toString();
        })
        .where((id) => id.isNotEmpty)
        .toList();

    List<Map<String, dynamic>> filteredCustomers = rawData
        .where((customerData) => billCustomerIds
            .contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    /// cancelled
    List<Map<String, dynamic>> cancelRawData = querySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      return data;
    }).toList();
    List<String> cancelBillCustomerIds = cancelBillQuerySnapshot.docs
        .map((doc) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          return (data["CUSTOMER_ID"] ?? "").toString();
        })
        .where((id) => id.isNotEmpty)
        .toList();
    List<Map<String, dynamic>> cancelFilteredCustomers = cancelRawData
        .where((customerData) => cancelBillCustomerIds
            .contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();
    completedCustomersCount = filteredCustomers.length;
    totalCompletedBottlesCount =
        billCompletedBottleQuery.getSum('DSR_BOTTLES') ?? 0;
    cancelledCustomersCount = cancelFilteredCustomers.length;
    totalCancelledBottlesCount =
        cancelBillCancelledBottleQuery.getSum('DSR_BOTTLES') ?? 0;
    updatePercentage();
    await fetchTodayOverView(rote, startDate, endDate);

    await fetchPetBottlesOverview(rote);

    notifyListeners();
    session.end();
  }

  /// home screen all tabs count

  int taskCount = 0;
  int cancelledDRSCount = 0;
  int serviceAgreementCount = 0;
  int MissingExcessCount = 0;
  int productWiseSalesReportCount = 0;
  int focRequestCount = 0;
  int NewEnquiryCount = 0;
  int NewServiceAgreementCount = 0;
  int dSRClearenceRequestCount = 0;
  double totalProductSales = 0.0;
  Future<void> fetchAllTabsCount(
    // String addedByRegion,String agreementType
    String regionId,
    String routeNumber,
    String addedRegion,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllTabsCount',
      moduleName: 'AdminWeb',
      screenName: 'Admin Dashboard Screen',
    );
    print("jjjjj" + regionId);
    print("jjjxxxxjj" + addedRegion);
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    print(firstDate.toString() + "Ffffffffffffff" + endDate.toString());
    try {
      final aggregateQuery = await db
          .collection("CUSTOMER_CARE_LOGS")
          .where('CALL_TYPE', isEqualTo: 'PHONEORDER')
          .where("ASSIGNED_TO", isEqualTo: "Sales Manager")
          .where("CUSTOMER_STATUS", isNotEqualTo: "ASSIGNED")
          .count()
          .get();
          session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

      taskCount = aggregateQuery.count!;
      print("Phone order task count: $taskCount");

      final aggregateQueryCancel = await db
          .collection('BILLS')
          .where("STATUS", isEqualTo: "CANCELLED")
          .where("REGION_ID", isEqualTo: addedRegion)
          .where("ORDER_TYPE", isEqualTo: "DSR")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .count()
          .get();
          session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

      cancelledDRSCount = aggregateQueryCancel.count!;
      print("bill count: $cancelledDRSCount");

      Query query = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: addedRegion)
          .where("TYPE", isEqualTo: "Shortage")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate);

      if (routeNumber != "All") {
        query = query.where("ROUTE_NUMBER", arrayContains: routeNumber);
      }

      final countSnapshot = await query.count().get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);
      MissingExcessCount = countSnapshot.count ?? 0;

      final aggregateQueryfoc = await db
          .collection('FOC_REQUESTS')
          .where('REGION', isEqualTo: regionId)
          .where('STATUS', isEqualTo: 'PENDING')
          .where("REQUEST_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("REQUEST_DATE", isLessThanOrEqualTo: endDate)
          .count()
          .get();
          session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

      focRequestCount = aggregateQueryfoc.count!;
      print(" foc count: $focRequestCount");

      final aggregateQueryEnquiry = await db
          .collection("ENQUIRIES")
          .where("REGION", isEqualTo: regionId)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED')
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .count()
          .get();
          session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

      NewEnquiryCount = aggregateQueryEnquiry.count!;
      print(" new enquiry count: $NewEnquiryCount");

      final collection = db.collection("DSR_CLEARANCE_REQUESTS");

      Query query2 = collection
          .where('REGION_ID', isEqualTo: addedRegion)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);
      print(
          "Fetching CANCELLED DSRs with: REGION_ID=$addedRegion, ORDER_TYPE=DSR, DATE=$firstDate to $endDate");
      if (routeNumber != "All") {
        query2 = query2.where('ROUTE_NUMBER', isEqualTo: routeNumber);
      }

      final aggregateQuerySnapshot = await query2.count().get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

      dSRClearenceRequestCount = aggregateQuerySnapshot.count ?? 0;

      print(" dsr  count: $dSRClearenceRequestCount");

      final query3 = db
          .collection("SERVICE_AGREEMENTS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where("AGREEMENT_TYPE", isEqualTo: 'NEW')
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate);

      final aggregateSnapshot = await query3.count().get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);

      serviceAgreementCount = aggregateSnapshot.count ?? 0;
      print(" Service Agreement Count: $serviceAgreementCount");

      notifyListeners();
    } catch (e) {
      print("Error fetching phone order task count: $e");
    } finally {
      session.end();
    }
  }

  String missingToDate = "";
  setMissingTodDate(DateTime date) {
    missingToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  int _routeSubIndex = 0;

  int get routeSubIndex => _routeSubIndex;
  int _customerSubIndex = 0;

  int get customerSubIndex => _customerSubIndex;

  void setRouteSubIndex(int index) {
    _routeSubIndex = index;
    notifyListeners();
  }

  // New admin-specific function for route-wise enquiry count
  Future<void> fetchAdminRouteWiseEnquiryCount(
    String regionId,
    String routeNumber,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAdminRouteWiseEnquiryCount',
      moduleName: 'AdminWeb',
      screenName: 'Admin Dashboard Screen',
    );
    try {
      print('Admin Route Wise: regionId: $regionId, routeNumber: $routeNumber');

      final aggregateQueryEnquiry = await db
          .collection("ENQUIRIES")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED')
          .count()
          .get();
          session.trackRead('ENQUIRIES', 'query', 1);

      NewEnquiryCount = aggregateQueryEnquiry.count!;
      print("Admin route wise enquiry count: $NewEnquiryCount");
      // print("Admin query params: REGION_ID=$regionID, ROUTE_NUMBER=$routeNo, ENQUIRY_STATUS=SAVED");

      notifyListeners();
    } catch (e, st) {
      print('Error fetching admin route wise enquiry count: $e\n$st');
    } finally {
      session.end();
    }
  }

  Map<String, dynamic> branchRouteHomeDashBordMap = {
    'NEW CUSTOMER': 0,
    'ENQUIRIES': 0,
    'SERVICE AGREEMENTS': 0,
    'SHORTAGE_OR_EXCESS': 0,
    'TOTAL SALES AMOUNT': 0.0,
  };

  Future<void> getDashBoardCountAdmin(String routeNo, String regionID) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDashBoardCountAdmin',
      moduleName: 'AdminWeb',
      screenName: 'Admin Dashboard Screen',
    );
    try {
      print('ADMIN REGION ID: $regionID');
      print('ADMIN ROUTE NO: $routeNo');
      // final prefs = await SharedPreferences.getInstance();
      // final regionID = prefs.getString('regionId') ?? '';

      if (regionID.isEmpty) {
        print('⚠regionId not found in SharedPreferences');
        return;
      }

      final db = FirebaseFirestore.instance;

      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
      final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
      print('Date range for admin query: $startOfDay to $endOfDay');

      final newCustomerFuture = db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('RECENTLY_ADDED', isEqualTo: 'YES')
          .get();
          session.trackRead('CUSTOMERS', 'query', 1);

      print('ENQUIRY Query - REGION_ID: $regionID, ROUTE_NUMBER: $routeNo');
      print('ENQUIRY Query - Date range: $startOfDay to $endOfDay');

      // Test query completely without date filtering to see if documents exist
      final testEnquiryFuture = db
          .collection('ENQUIRIES')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED')
          .get();
          session.trackRead('CUSTOMERS', 'query', 1);

      final testResult = await testEnquiryFuture;
      print(
          'TEST ENQUIRY Query (no date filter) - Total documents: ${testResult.docs.length}');
      if (testResult.docs.isNotEmpty) {
        print(
            'First TEST ENQUIRY document data: ${testResult.docs.first.data()}');
      }

      // Fix: Use DateTime objects for ENQUIRY_DATE timestamp field
      final enquiryFuture = db
          .collection('ENQUIRIES')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED')
          .where('ENQUIRY_DATE',
              isGreaterThanOrEqualTo:
                  DateTime(now.year, now.month, now.day, 0, 0, 0))
          .where('ENQUIRY_DATE',
              isLessThanOrEqualTo:
                  DateTime(now.year, now.month, now.day, 23, 59, 59))
          .get();
          session.trackRead('CUSTOMERS', 'query', 1);
      // final now = DateTime.now();
      final startOfDayStr =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final endOfDayStr =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

      final serviceAgreementFuture = db
          .collection('SERVICE_AGREEMENTS')
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDayStr)
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .get();
          session.trackRead('CUSTOMERS', 'query', 1);

      final shortageExcessFuture = db
          .collection('SHORTAGE_OR_EXCESS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', arrayContains: routeNo)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_DATE", isLessThanOrEqualTo: endOfDay)
          .where('TYPE', whereIn: ['Shortage', 'Excess']).get();
          session.trackRead('CUSTOMERS', 'query', 1);

      final billsBaseQuery = db
          .collection('BILLS')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDayStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDayStr);
      final billAggregations = await Future.wait([
        billsBaseQuery.aggregate(sum('TOTAL_SALES_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('LOST_AMOUNT')).get(),
        billsBaseQuery.aggregate(sum('DEPOSIT_TOTAL')).get(),
      ]);
        session.trackRead('CUSTOMERS', 'query', 1);
        session.trackRead('CUSTOMERS', 'query', 1);
        session.trackRead('CUSTOMERS', 'query', 1);
      final totalSalesAmount =
          billAggregations[0].getSum('TOTAL_SALES_AMOUNT') ?? 0.0;
      final totalLostAmount = billAggregations[1].getSum('LOST_AMOUNT') ?? 0.0;
      final totalDepositAmount =
          billAggregations[2].getSum('DEPOSIT_TOTAL') ?? 0.0;

      final finalTotalSales =
          totalSalesAmount - totalLostAmount - totalDepositAmount;

      final results = await Future.wait([
        newCustomerFuture,
        enquiryFuture,
        serviceAgreementFuture,
        shortageExcessFuture,
      ]);

      // ✅ Assign to your dashboard map
      branchRouteHomeDashBordMap['NEW CUSTOMER'] = results[0].docs.length;
      print(
          'getDashBoardCountAdmin: NEW CUSTOMER count = ${results[0].docs.length}');

      branchRouteHomeDashBordMap['ENQUIRIES'] = results[1].docs.length;
      NewEnquiryCount = results[1].docs.length;
      print(
          'getDashBoardCountAdmin: ENQUIRIES count = ${results[1].docs.length}');
      print(
          'ENQUIRY Query Results - Total documents found: ${results[1].docs.length}');
      if (results[1].docs.isNotEmpty) {
        print('First ENQUIRY document data: ${results[1].docs.first.data()}');
      }

      branchRouteHomeDashBordMap['SERVICE AGREEMENTS'] = results[2].docs.length;

      NewServiceAgreementCount = results[2].docs.length;
      print(
          'getDashBoardCountAdmin: SERVICE AGREEMENTS count = ${results[2].docs.length}');
      serviceAgreementCount = results[2].docs.length;
      print(
          'getDashBoardCountAdmin: SERVICE AGREEMENTS count = ${results[2].docs.length}');
      branchRouteHomeDashBordMap['SHORTAGE_OR_EXCESS'] = results[3].docs.length;
      MissingExcessCount = results[3].docs.length;
      print(
          'getDashBoardCountAdmin: SHORTAGE_OR_EXCESS count = ${results[3].docs.length}');

      branchRouteHomeDashBordMap['TOTAL SALES AMOUNT'] = finalTotalSales;
      totalProductSales = finalTotalSales;
      print(
          'getDashBoardCountAdmin: TOTAL SALES AMOUNT = ${finalTotalSales} AED');

      notifyListeners();
    } catch (e) {
      print(' Error in getDashBoardCount: $e');
    } finally {
      session.end();
    }
  }
}
