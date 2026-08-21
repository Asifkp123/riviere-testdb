import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';

import '../models/bulk_customer_change_model.dart';
import '../services/bulk_customer_change_service.dart';

class BulkCustomerChangeNewProvider with ChangeNotifier {
  final BulkCustomerChangeService _service = BulkCustomerChangeService();

  // Landing screen state
  String selectedRegionFilter = 'All';
  List<BulkChangeNewModel> bulkChangeHistoryList = [];
  bool isLoadingHistory = false;
  bool isLoadingMoreHistory = false;
  bool hasMoreHistory = true;
  DocumentSnapshot? lastHistoryDoc;
  int totalHistoryCount = 0;

  final ScrollController historyScrollController = ScrollController();
  bool isDownloadingExcel = false;
  bool _isLandingInitialized = false;
  bool _isFetchingRegions = false;

  BulkCustomerChangeNewProvider() {
    historyScrollController.addListener(_onHistoryScroll);
  }

  void _onHistoryScroll() {
    if (historyScrollController.hasClients &&
        historyScrollController.position.pixels >=
            historyScrollController.position.maxScrollExtent - 200) {
      if (hasMoreHistory && !isLoadingMoreHistory) {
        fetchMoreHistory();
      }
    }
  }

  /// One-time initialization of landing screen data without duplicate calls
  void initLandingScreen(AdminProvider adminProvider) {
    if (adminProvider.allRegionsList.isEmpty && !_isFetchingRegions) {
      _isFetchingRegions = true;
      adminProvider.fetchAllRegions().whenComplete(() {
        _isFetchingRegions = false;
      });
    }

    if (!_isLandingInitialized) {
      _isLandingInitialized = true;
      if (bulkChangeHistoryList.isEmpty && !isLoadingHistory) {
        fetchHistory(selectedRegionFilter);
      }
    }
  }

  /// One-time initialization of change screen dependencies
  void initChangeScreen(AdminProvider adminProvider) {
    if (adminProvider.allRegionsList.isEmpty && !_isFetchingRegions) {
      _isFetchingRegions = true;
      adminProvider.fetchAllRegions().whenComplete(() {
        _isFetchingRegions = false;
      });
    }
  }

  /// Handles Excel download with loading state
  Future<void> downloadReportExcel(AdminProvider adminProvider) async {
    if (isDownloadingExcel) return;
    isDownloadingExcel = true;
    notifyListeners();
    try {
      await adminProvider.downloadBulkChangeReportAsExcelApi(
        region: selectedRegionFilter,
      );
    } finally {
      isDownloadingExcel = false;
      notifyListeners();
    }
  }

  // Change screen search/filter state (FROM)
  String selectedFromRegion = 'Region';
  String selectedFromRoute = 'Route';
  String selectedFromLocation = 'Location';
  String selectedFromBuilding = 'Building Name';
  String selectedFromBuildingNumber = 'Building Number';
  String selectedFromServiceDay = 'Service Day';
  String selectedFromStatus = 'Customer Status';
  String selectedFromCategory = 'Customer Category';
  String selectedFromCustomerType = 'Customer Type';
  String selectedFromVatCategory = 'VAT Category';
  String selectedFromSection = 'Section';

  Map<String, dynamic>? selectedFromSalesExecutiveMap;
  Map<String, dynamic>? selectedFromSalesManMap;

  String get selectedFromSalesExecutive =>
      selectedFromSalesExecutiveMap?['name'] ?? 'Sales Executive';
  String get selectedFromSalesMan =>
      selectedFromSalesManMap?['name'] ?? 'Salesman';

  final TextEditingController bulkFromPriceCtlr = TextEditingController();
  final TextEditingController bulkFromFocCtlr = TextEditingController();
  final TextEditingController bulkFromMfocCtlr = TextEditingController();
  final TextEditingController bulkSearchController = TextEditingController();

  // Change screen target state (TO) - Region is FIXED to FROM Region
  String selectedToRegion = 'Region';
  String selectedToRoute = 'Route';
  String selectedToLocation = 'Location';
  String selectedToBuilding = 'Building Name';
  String selectedToBuildingNumber = 'Building Number';
  String selectedToServiceDay = 'Service Day';
  String selectedToStatus = 'Customer Status';
  String selectedToCategory = 'Customer Category';
  String selectedToCustomerType = 'Customer Type';
  String selectedToVatCategory = 'VAT Category';
  String selectedToSection = 'Section';

  Map<String, dynamic>? selectedToSalesExecutiveMap;
  Map<String, dynamic>? selectedToSalesManMap;

  String get selectedToSalesExecutive =>
      selectedToSalesExecutiveMap?['name'] ?? 'Sales Executive';
  String get selectedToSalesMan => selectedToSalesManMap?['name'] ?? 'Salesman';

  final TextEditingController bulkToPriceCtlr = TextEditingController();
  final TextEditingController bulkToFocCtlr = TextEditingController();
  final TextEditingController bulkToMfocCtlr = TextEditingController();

  // Selected customers & progress
  List<CustomerReportModel> searchResultsList = [];
  Set<String> selectedCustomerIds = {};
  Map<String, CustomerReportModel> selectedCustomersCache = {};
  int currentPageIndex = 0;
  bool isLoadingCustomers = false;
  bool isSelectAllChecked = false;
  bool isSelectingAll = false;

  BulkChangeProgressModel progressState = BulkChangeProgressModel();

  // --- GETTERS & DYNAMIC VALIDATION ---

  /// Rule 1: Mandatory FROM Region Check
  bool get isFromRegionSelected {
    return isActualSelection(selectedFromRegion, 'All') &&
        isActualSelection(selectedFromRegion, 'Region') &&
        isActualSelection(selectedFromRegion, 'Select Region');
  }

  bool isActualSelection(String value, String defaultValue) =>
      value != defaultValue && value.isNotEmpty;

  /// Rule 10: Can perform search only if region selected and not loading
  bool get canSearch => isFromRegionSelected && !isLoadingCustomers;

  /// Rule 7 & 14: Dynamic check if AT LEAST ONE actual TO change is specified AND different from FROM
  bool get hasActualToChanges {
    // 1. Route
    if (isActualSelection(selectedToRoute, 'Route')) {
      if (selectedToRoute != selectedFromRoute) return true;
    }
    // 2. Location
    if (isActualSelection(selectedToLocation, 'Location')) {
      if (selectedToLocation != selectedFromLocation) return true;
    }
    // 3. Building
    if (isActualSelection(selectedToBuilding, 'Building Name')) {
      if (selectedToBuilding != selectedFromBuilding) return true;
    }
    // 4. Building Number
    if (isActualSelection(selectedToBuildingNumber, 'Building Number')) {
      if (selectedToBuildingNumber != selectedFromBuildingNumber) return true;
    }
    // 5. Service Day
    if (isActualSelection(selectedToServiceDay, 'Service Day')) {
      if (selectedToServiceDay != selectedFromServiceDay) return true;
    }
    // 6. Customer Status
    if (isActualSelection(selectedToStatus, 'Customer Status')) {
      if (selectedToStatus != selectedFromStatus) return true;
    }
    // 7. Price
    if (bulkToPriceCtlr.text.trim().isNotEmpty) {
      if (bulkToPriceCtlr.text.trim() != bulkFromPriceCtlr.text.trim()) {
        return true;
      }
    }
    // 8. FOC
    if (bulkToFocCtlr.text.trim().isNotEmpty) {
      if (bulkToFocCtlr.text.trim() != bulkFromFocCtlr.text.trim()) {
        return true;
      }
    }
    // 9. MFOC
    if (bulkToMfocCtlr.text.trim().isNotEmpty) {
      if (bulkToMfocCtlr.text.trim() != bulkFromMfocCtlr.text.trim()) {
        return true;
      }
    }
    // 10. Customer Category
    if (isActualSelection(selectedToCategory, 'Customer Category')) {
      if (selectedToCategory != selectedFromCategory) return true;
    }
    // 11. Customer Type
    if (isActualSelection(selectedToCustomerType, 'Customer Type')) {
      if (selectedToCustomerType != selectedFromCustomerType) return true;
    }
    // 12. VAT Category
    if (isActualSelection(selectedToVatCategory, 'VAT Category')) {
      if (selectedToVatCategory != selectedFromVatCategory) return true;
    }
    // 13. Section
    if (isActualSelection(selectedToSection, 'Section')) {
      if (selectedToSection != selectedFromSection) return true;
    }
    // 14. Sales Executive
    if (selectedToSalesExecutiveMap != null) {
      if (selectedToSalesExecutive != selectedFromSalesExecutive) return true;
    }
    // 15. Salesman
    if (selectedToSalesManMap != null) {
      if (selectedToSalesMan != selectedFromSalesMan) return true;
    }

    return false;
  }

  /// Rule 17: Validates that selected customer count matches active search results
  bool get isAllSelected =>
      searchResultsList.isNotEmpty &&
      searchResultsList
          .every((c) => selectedCustomerIds.contains(c.customerId));

  /// Rule 7: Dynamic check if Change button should be enabled
  bool get isChangeButtonEnabled {
    return isFromRegionSelected &&
        selectedCustomerIds.isNotEmpty &&
        hasActualToChanges &&
        !progressState.isUpdating;
  }

  int _searchRequestId = 0;

  // --- SETTERS WITH AUTOMATIC DEPENDENCY MIRRORING ---

  void setFromRegion(String region, AdminProvider adminPro) {
    _searchRequestId++; // Invalidate any active in-flight searches
    selectedFromRegion = region;
    // Rule 1: Reset route, location, building if region changes
    selectedFromRoute = 'Route';
    selectedFromLocation = 'Location';
    selectedFromBuilding = 'Building Name';
    selectedFromBuildingNumber = 'Building Number';

    // Synchronize AdminProvider's selected region for customer reports
    adminPro.selectValue('regionFrom', region);
    adminPro.selectValue('regionTo', region);

    // Rule 15: Fix TO region to FROM region automatically
    selectedToRegion = region;
    selectedToRoute = 'Route';
    selectedToLocation = 'Location';
    selectedToBuilding = 'Building Name';
    selectedToBuildingNumber = 'Building Number';

    searchResultsList.clear();
    selectedCustomerIds.clear();
    selectedCustomersCache.clear();
    currentPageIndex = 0;
    isSelectAllChecked = false;
    isLoadingCustomers = false;

    notifyListeners();
  }

  void selectValue(String field, String value, AdminProvider adminPro) {
    // Invalidate any active in-flight searches when source filter criteria change
    if (field.endsWith('From') || field.startsWith('from')) {
      _searchRequestId++;
      isLoadingCustomers = false;
      searchResultsList.clear();
      selectedCustomerIds.clear();
      selectedCustomersCache.clear();
      currentPageIndex = 0;
      isSelectAllChecked = false;
    }

    switch (field) {
      case 'routeFrom':
        selectedFromRoute = value;
        selectedFromLocation = 'Location';
        selectedFromBuilding = 'Building Name';
        selectedFromBuildingNumber = 'Building Number';
        adminPro.selectValue('routeFrom', value);
        break;
      case 'locationFrom':
        selectedFromLocation = value;
        selectedFromBuilding = 'Building Name';
        selectedFromBuildingNumber = 'Building Number';
        adminPro.selectValue('locationFrom', value);
        break;
      case 'buildingFrom':
        selectedFromBuilding = value;
        adminPro.selectValue('buildingFrom', value);
        _autoFillBuildingNumberFrom(value, adminPro);
        break;
      case 'buildingNumberFrom':
        selectedFromBuildingNumber = value;
        adminPro.selectValue('buildingNumberFrom', value);
        _autoFillBuildingNameFrom(value, adminPro);
        break;
      case 'serviceDayFrom':
        selectedFromServiceDay = value;
        adminPro.selectValue('serviceDayFrom', value);
        break;
      case 'customerStatusFrom':
      case 'fromCustomerStatus':
        selectedFromStatus = value;
        adminPro.selectValue('fromCustomerStatus', value);
        break;
      case 'customerCategoryFrom':
      case 'fromCustomerCategory':
        selectedFromCategory = value;
        adminPro.selectValue('fromCustomerCategory', value);
        break;
      case 'customerTypeFrom':
      case 'fromCustomerType':
        selectedFromCustomerType = value;
        adminPro.selectValue('fromCustomerType', value);
        break;
      case 'vatCategoryFrom':
      case 'fromVatCategory':
        selectedFromVatCategory = value;
        adminPro.selectValue('fromVatCategory', value);
        break;
      case 'sectionFrom':
        selectedFromSection = value;
        adminPro.selectValue('sectionFrom', value);
        break;
      case 'routeTo':
        selectedToRoute = value;
        selectedToLocation = 'Location';
        selectedToBuilding = 'Building Name';
        selectedToBuildingNumber = 'Building Number';
        adminPro.selectValue('routeTo', value);
        break;
      case 'locationTo':
        selectedToLocation = value;
        selectedToBuilding = 'Building Name';
        selectedToBuildingNumber = 'Building Number';
        adminPro.selectValue('locationTo', value);
        break;
      case 'buildingTo':
        selectedToBuilding = value;
        adminPro.selectValue('buildingTo', value);
        _autoFillBuildingNumberTo(value, adminPro);
        break;
      case 'buildingNumberTo':
        selectedToBuildingNumber = value;
        adminPro.selectValue('buildingNumberTo', value);
        _autoFillBuildingNameTo(value, adminPro);
        break;
      case 'serviceDayTo':
        selectedToServiceDay = value;
        adminPro.selectValue('serviceDayTo', value);
        break;
      case 'customerStatusTo':
      case 'toCustomerStatus':
        selectedToStatus = value;
        adminPro.selectValue('customerStatusTo', value);
        break;
      case 'customerCategoryTo':
      case 'toCustomerCategory':
        selectedToCategory = value;
        adminPro.selectValue('customerCategoryTo', value);
        break;
      case 'customerTypeTo':
      case 'toCustomerType':
        selectedToCustomerType = value;
        adminPro.selectValue('customerTypeTo', value);
        break;
      case 'vatCategoryTo':
      case 'toVatCategory':
        selectedToVatCategory = value;
        adminPro.selectValue('vatCategoryTo', value);
        break;
      case 'sectionTo':
        selectedToSection = value;
        adminPro.selectValue('sectionTo', value);
        break;
    }
    notifyListeners();
  }

  /// Generates the list of "BuildingName BuildingNumber" for dropdown items
  List<String> getBuildingDropdownList(AdminProvider adminPro,
      {bool isTo = false}) {
    final bool useTo = isTo &&
        isActualSelection(selectedToRoute, 'Route') &&
        adminPro.buildingListTo.isNotEmpty;

    final names = useTo ? adminPro.buildingListTo : adminPro.buildingList;
    final numbers =
        useTo ? adminPro.buildingNumberListTo : adminPro.buildingNumberList;

    List<String> items = [];
    for (int i = 0; i < names.length; i++) {
      final name = names[i].trim();
      if (name.isEmpty || name == 'Building Name') continue;
      final number = i < numbers.length ? numbers[i].trim() : '';
      if (number.isNotEmpty && number != 'Building Number') {
        items.add("$name $number");
      } else {
        items.add(name);
      }
    }
    return items;
  }

  /// Extracts the pure building name from a combined "BuildingName BuildingNumber" string
  String getPureBuildingName(String combinedValue, AdminProvider adminPro,
      {bool isTo = false}) {
    if (combinedValue.isEmpty || combinedValue == 'Building Name')
      return combinedValue;
    final bool useTo = isTo &&
        isActualSelection(selectedToRoute, 'Route') &&
        adminPro.buildingListTo.isNotEmpty;

    final names = useTo ? adminPro.buildingListTo : adminPro.buildingList;
    final numbers =
        useTo ? adminPro.buildingNumberListTo : adminPro.buildingNumberList;

    // 1. Direct match in buildingList
    if (names.contains(combinedValue)) return combinedValue;

    // 2. Check if combinedValue was formatted as "$name $number"
    for (int i = 0; i < names.length; i++) {
      final name = names[i].trim();
      final number = i < numbers.length ? numbers[i].trim() : '';
      if (number.isNotEmpty && number != 'Building Number') {
        if (combinedValue == "$name $number") {
          return name;
        }
      }
    }

    // 3. Check fallback in other list
    final otherNames = useTo ? adminPro.buildingList : adminPro.buildingListTo;
    final otherNumbers =
        useTo ? adminPro.buildingNumberList : adminPro.buildingNumberListTo;
    for (int i = 0; i < otherNames.length; i++) {
      final name = otherNames[i].trim();
      final number = i < otherNumbers.length ? otherNumbers[i].trim() : '';
      if (number.isNotEmpty && number != 'Building Number') {
        if (combinedValue == "$name $number") {
          return name;
        }
      }
    }

    // 4. Fallback: if ends with building number, strip it
    final toNum = isTo ? selectedToBuildingNumber : selectedFromBuildingNumber;
    if (isActualSelection(toNum, 'Building Number') &&
        combinedValue.endsWith(" $toNum")) {
      return combinedValue
          .substring(0, combinedValue.length - (toNum.length + 1))
          .trim();
    }

    return combinedValue;
  }

  /// Converts pure building name to combined display value ("name number")
  String getCombinedBuildingDisplay(String pureName, String number) {
    final trimmedName = pureName.trim();
    final trimmedNum = number.trim();
    if (trimmedName.isEmpty || trimmedName == 'Building Name')
      return 'Building Name';
    if (trimmedNum.isNotEmpty && trimmedNum != 'Building Number') {
      return "$trimmedName $trimmedNum";
    }
    return trimmedName;
  }

  /// Automatically fills the matching building number when building name is selected (FROM)
  Future<void> _autoFillBuildingNumberFrom(
      String buildingDisplay, AdminProvider adminPro) async {
    if (buildingDisplay.isEmpty || buildingDisplay == 'Building Name') {
      selectedFromBuildingNumber = 'Building Number';
      adminPro.selectValue('buildingNumberFrom', '');
      notifyListeners();
      return;
    }

    final pureBuildingName =
        getPureBuildingName(buildingDisplay, adminPro, isTo: false);

    // 1. Fast index lookup from adminPro building lists
    final idx = adminPro.buildingList.indexOf(pureBuildingName);
    if (idx != -1 && idx < adminPro.buildingNumberList.length) {
      final num = adminPro.buildingNumberList[idx].trim();
      if (num.isNotEmpty && num != 'Building Number') {
        selectedFromBuildingNumber = num;
        adminPro.selectValue('buildingNumberFrom', num);
        notifyListeners();
        return;
      }
    }

    // 2. Query Firestore BUILDINGS for exact match in this route/region
    try {
      Query query = FirebaseFirestore.instance
          .collection('BUILDINGS')
          .where('BUILDING_NAME', isEqualTo: pureBuildingName.trim());

      if (isActualSelection(selectedFromRoute, 'Route')) {
        query =
            query.where('ROUTE_NUMBER', isEqualTo: selectedFromRoute.trim());
      }

      final snap = await query.limit(1).get();
      if (selectedFromBuilding == buildingDisplay && snap.docs.isNotEmpty) {
        final data = snap.docs.first.data() as Map<String, dynamic>;
        final num = (data['BUILDING_NUMBER'] ?? '').toString().trim();
        if (num.isNotEmpty && selectedFromBuilding == buildingDisplay) {
          selectedFromBuildingNumber = num;
          adminPro.selectValue('buildingNumberFrom', num);
          notifyListeners();
        }
      }
    } catch (e) {
      debugPrint("Error auto-filling building number FROM: $e");
    }
  }

  /// Automatically fills the matching building name when building number is selected (FROM)
  Future<void> _autoFillBuildingNameFrom(
      String buildingNumber, AdminProvider adminPro) async {
    if (buildingNumber.isEmpty || buildingNumber == 'Building Number') return;

    final idx = adminPro.buildingNumberList.indexOf(buildingNumber);
    if (idx != -1 && idx < adminPro.buildingList.length) {
      final name = adminPro.buildingList[idx].trim();
      if (name.isNotEmpty && name != 'Building Name') {
        final combined = getCombinedBuildingDisplay(name, buildingNumber);
        selectedFromBuilding = combined;
        adminPro.selectValue('buildingFrom', name);
        notifyListeners();
        return;
      }
    }

    try {
      Query query = FirebaseFirestore.instance
          .collection('BUILDINGS')
          .where('BUILDING_NUMBER', isEqualTo: buildingNumber.trim());

      if (isActualSelection(selectedFromRoute, 'Route')) {
        query =
            query.where('ROUTE_NUMBER', isEqualTo: selectedFromRoute.trim());
      }

      final snap = await query.limit(1).get();
      if (selectedFromBuildingNumber == buildingNumber && snap.docs.isNotEmpty) {
        final data = snap.docs.first.data() as Map<String, dynamic>;
        final name = (data['BUILDING_NAME'] ?? '').toString().trim();
        if (name.isNotEmpty && selectedFromBuildingNumber == buildingNumber) {
          final combined = getCombinedBuildingDisplay(name, buildingNumber);
          selectedFromBuilding = combined;
          adminPro.selectValue('buildingFrom', name);
          notifyListeners();
        }
      }
    } catch (e) {
      debugPrint("Error auto-filling building name FROM: $e");
    }
  }

  /// Automatically fills the matching building number when building name is selected (TO)
  Future<void> _autoFillBuildingNumberTo(
      String buildingDisplay, AdminProvider adminPro) async {
    if (buildingDisplay.isEmpty || buildingDisplay == 'Building Name') {
      selectedToBuildingNumber = 'Building Number';
      adminPro.selectValue('buildingNumberTo', '');
      notifyListeners();
      return;
    }

    final pureBuildingName =
        getPureBuildingName(buildingDisplay, adminPro, isTo: true);

    final bool useTo = isActualSelection(selectedToRoute, 'Route') &&
        adminPro.buildingListTo.isNotEmpty;
    final names = useTo ? adminPro.buildingListTo : adminPro.buildingList;
    final numbers =
        useTo ? adminPro.buildingNumberListTo : adminPro.buildingNumberList;

    // 1. Fast index lookup from building lists
    final idx = names.indexOf(pureBuildingName);
    if (idx != -1 && idx < numbers.length) {
      final num = numbers[idx].trim();
      if (num.isNotEmpty && num != 'Building Number') {
        selectedToBuildingNumber = num;
        adminPro.selectValue('buildingNumberTo', num);
        notifyListeners();
        return;
      }
    }

    // 2. Query Firestore BUILDINGS for exact match in this route/region
    try {
      Query query = FirebaseFirestore.instance
          .collection('BUILDINGS')
          .where('BUILDING_NAME', isEqualTo: pureBuildingName.trim());

      final effectiveRoute = isActualSelection(selectedToRoute, 'Route')
          ? selectedToRoute
          : (isActualSelection(selectedFromRoute, 'Route')
              ? selectedFromRoute
              : null);

      if (effectiveRoute != null) {
        query = query.where('ROUTE_NUMBER', isEqualTo: effectiveRoute.trim());
      }

      final snap = await query.limit(1).get();
      if (selectedToBuilding == buildingDisplay && snap.docs.isNotEmpty) {
        final data = snap.docs.first.data() as Map<String, dynamic>;
        final num = (data['BUILDING_NUMBER'] ?? '').toString().trim();
        if (num.isNotEmpty && selectedToBuilding == buildingDisplay) {
          selectedToBuildingNumber = num;
          adminPro.selectValue('buildingNumberTo', num);
          notifyListeners();
        }
      }
    } catch (e) {
      debugPrint("Error auto-filling building number TO: $e");
    }
  }

  /// Automatically fills the matching building name when building number is selected (TO)
  Future<void> _autoFillBuildingNameTo(
      String buildingNumber, AdminProvider adminPro) async {
    if (buildingNumber.isEmpty || buildingNumber == 'Building Number') return;

    final bool useTo = isActualSelection(selectedToRoute, 'Route') &&
        adminPro.buildingNumberListTo.isNotEmpty;
    final names = useTo ? adminPro.buildingListTo : adminPro.buildingList;
    final numbers =
        useTo ? adminPro.buildingNumberListTo : adminPro.buildingNumberList;

    final idx = numbers.indexOf(buildingNumber);
    if (idx != -1 && idx < names.length) {
      final name = names[idx].trim();
      if (name.isNotEmpty && name != 'Building Name') {
        final combined = getCombinedBuildingDisplay(name, buildingNumber);
        selectedToBuilding = combined;
        adminPro.selectValue('buildingTo', name);
        notifyListeners();
        return;
      }
    }

    try {
      Query query = FirebaseFirestore.instance
          .collection('BUILDINGS')
          .where('BUILDING_NUMBER', isEqualTo: buildingNumber.trim());

      final effectiveRoute = isActualSelection(selectedToRoute, 'Route')
          ? selectedToRoute
          : (isActualSelection(selectedFromRoute, 'Route')
              ? selectedFromRoute
              : null);

      if (effectiveRoute != null) {
        query = query.where('ROUTE_NUMBER', isEqualTo: effectiveRoute.trim());
      }

      final snap = await query.limit(1).get();
      if (selectedToBuildingNumber == buildingNumber && snap.docs.isNotEmpty) {
        final data = snap.docs.first.data() as Map<String, dynamic>;
        final name = (data['BUILDING_NAME'] ?? '').toString().trim();
        if (name.isNotEmpty && selectedToBuildingNumber == buildingNumber) {
          final combined = getCombinedBuildingDisplay(name, buildingNumber);
          selectedToBuilding = combined;
          adminPro.selectValue('buildingTo', name);
          notifyListeners();
        }
      }
    } catch (e) {
      debugPrint("Error auto-filling building name TO: $e");
    }
  }

  void setFromSalesExecutive(Map<String, dynamic>? exec) {
    _searchRequestId++;
    isLoadingCustomers = false;
    searchResultsList.clear();
    selectedCustomerIds.clear();
    selectedCustomersCache.clear();
    currentPageIndex = 0;
    isSelectAllChecked = false;
    selectedFromSalesExecutiveMap = exec;
    notifyListeners();
  }

  void setFromSalesMan(Map<String, dynamic>? man) {
    _searchRequestId++;
    isLoadingCustomers = false;
    searchResultsList.clear();
    selectedCustomerIds.clear();
    selectedCustomersCache.clear();
    currentPageIndex = 0;
    isSelectAllChecked = false;
    selectedFromSalesManMap = man;
    notifyListeners();
  }

  void setToSalesExecutive(Map<String, dynamic>? exec) {
    selectedToSalesExecutiveMap = exec;
    notifyListeners();
  }

  void setToSalesMan(Map<String, dynamic>? man) {
    selectedToSalesManMap = man;
    notifyListeners();
  }

  // --- ACTIONS ---

  Future<void> fetchHistory(String region, {bool isRefresh = true}) async {
    selectedRegionFilter = region;

    if (isRefresh) {
      isLoadingHistory = true;
      isLoadingMoreHistory = false;
      hasMoreHistory = true;
      lastHistoryDoc = null;
      bulkChangeHistoryList.clear();
      totalHistoryCount = 0;
      notifyListeners();

      // Fetch complete total document count asynchronously without downloading full payloads
      _service.fetchBulkChangesCount(region: region).then((totalDocs) {
        totalHistoryCount = totalDocs;
        notifyListeners();
      });
    } else {
      if (!hasMoreHistory || isLoadingMoreHistory || isLoadingHistory) return;
      isLoadingMoreHistory = true;
      notifyListeners();
    }

    final result = await _service.fetchBulkChangesPaged(
      region: region,
      lastDoc: isRefresh ? null : lastHistoryDoc,
      limit: 15,
    );

    final List<BulkChangeNewModel> fetchedItems =
        (result['items'] as List<dynamic>?)?.cast<BulkChangeNewModel>() ?? [];

    if (isRefresh) {
      bulkChangeHistoryList = fetchedItems;
    } else {
      bulkChangeHistoryList.addAll(fetchedItems);
    }

    lastHistoryDoc = result['lastDoc'] as DocumentSnapshot?;
    hasMoreHistory = result['hasMore'] as bool? ?? false;
    isLoadingHistory = false;
    isLoadingMoreHistory = false;

    notifyListeners();
  }

  Future<void> fetchMoreHistory() async {
    await fetchHistory(selectedRegionFilter, isRefresh: false);
  }

  void clearAllFilters([AdminProvider? adminPro]) {
    selectedFromRegion = 'Region';
    selectedFromRoute = 'Route';
    selectedFromLocation = 'Location';
    selectedFromBuilding = 'Building Name';
    selectedFromBuildingNumber = 'Building Number';
    selectedFromServiceDay = 'Service Day';
    selectedFromStatus = 'Customer Status';
    selectedFromCategory = 'Customer Category';
    selectedFromCustomerType = 'Customer Type';
    selectedFromVatCategory = 'VAT Category';
    selectedFromSection = 'Section';
    selectedFromSalesExecutiveMap = null;
    selectedFromSalesManMap = null;

    bulkFromPriceCtlr.clear();
    bulkFromFocCtlr.clear();
    bulkFromMfocCtlr.clear();
    bulkSearchController.clear();

    selectedToRegion = 'Region';
    selectedToRoute = 'Route';
    selectedToLocation = 'Location';
    selectedToBuilding = 'Building Name';
    selectedToBuildingNumber = 'Building Number';
    selectedToServiceDay = 'Service Day';
    selectedToStatus = 'Customer Status';
    selectedToCategory = 'Customer Category';
    selectedToCustomerType = 'Customer Type';
    selectedToVatCategory = 'VAT Category';
    selectedToSection = 'Section';
    selectedToSalesExecutiveMap = null;
    selectedToSalesManMap = null;

    bulkToPriceCtlr.clear();
    bulkToFocCtlr.clear();
    bulkToMfocCtlr.clear();

    searchResultsList.clear();
    selectedCustomerIds.clear();
    selectedCustomersCache.clear();
    currentPageIndex = 0;
    isSelectAllChecked = false;
    progressState = BulkChangeProgressModel();

    adminPro?.clearAllChangeScreenFilters();

    notifyListeners();
  }

  void toggleCustomerSelection(CustomerReportModel customer) {
    final customerId = customer.customerId;
    if (selectedCustomerIds.contains(customerId)) {
      selectedCustomerIds.remove(customerId);
      selectedCustomersCache.remove(customerId);
    } else {
      selectedCustomerIds.add(customerId);
      selectedCustomersCache[customerId] = customer;
    }
    _updateSelectAllState();
    notifyListeners();
  }

  Future<void> toggleSelectAll(bool? value, BuildContext context) async {
    if (isSelectingAll) return; // Prevent double taps during active API call

    isSelectAllChecked = value ?? false;
    if (isSelectAllChecked) {
      // 1. Instant optimistic UI selection of visible page items (0ms latency)
      for (final customer in searchResultsList) {
        if (customer.customerId.isNotEmpty) {
          selectedCustomerIds.add(customer.customerId);
          selectedCustomersCache[customer.customerId] = customer;
        }
      }
      isSelectingAll = true;
      notifyListeners(); // Immediate UI update

      try {
        final adminPro = Provider.of<AdminProvider>(context, listen: false);

        // Snapshot parameters synchronously
        final String? regionQuery =
            isFromRegionSelected ? selectedFromRegion.trim() : null;
        final String? routeNumber =
            isActualSelection(selectedFromRoute, 'Route')
                ? selectedFromRoute.trim()
                : null;
        final String? location =
            isActualSelection(selectedFromLocation, 'Location')
                ? selectedFromLocation.trim()
                : null;
        final String? building =
            isActualSelection(selectedFromBuilding, 'Building Name')
                ? getPureBuildingName(selectedFromBuilding, adminPro,
                        isTo: false)
                    .trim()
                : null;
        final String? buildingNumber =
            isActualSelection(selectedFromBuildingNumber, 'Building Number')
                ? selectedFromBuildingNumber.trim()
                : null;
        final String? serviceDayQuery =
            isActualSelection(selectedFromServiceDay, 'Service Day')
                ? selectedFromServiceDay.trim()
                : null;
        final String? salesExecutiveQuery =
            isActualSelection(selectedFromSalesExecutive, 'Sales Executive')
                ? selectedFromSalesExecutive.trim()
                : null;
        final String? salesManQuery =
            isActualSelection(selectedFromSalesMan, 'Salesman')
                ? selectedFromSalesMan.trim()
                : null;
        final String? customerStatus =
            isActualSelection(selectedFromStatus, 'Customer Status')
                ? selectedFromStatus.trim()
                : null;
        final String? customerCategory =
            isActualSelection(selectedFromCategory, 'Customer Category')
                ? selectedFromCategory.trim()
                : null;
        final String? customerType =
            isActualSelection(selectedFromCustomerType, 'Customer Type')
                ? selectedFromCustomerType.trim()
                : null;
        final String? customerVatCategory =
            isActualSelection(selectedFromVatCategory, 'VAT Category')
                ? selectedFromVatCategory.trim()
                : null;
        final String? section = isActualSelection(selectedFromSection, 'Section')
            ? selectedFromSection.trim()
            : null;
        final String? customerPrice =
            bulkFromPriceCtlr.text.trim().isNotEmpty
                ? bulkFromPriceCtlr.text.trim()
                : null;
        final String? foc = bulkFromFocCtlr.text.trim().isNotEmpty
            ? bulkFromFocCtlr.text.trim()
            : null;
        final String? mFoc = bulkFromMfocCtlr.text.trim().isNotEmpty
            ? bulkFromMfocCtlr.text.trim()
            : null;
        final String? queryText =
            bulkSearchController.text.trim().isNotEmpty
                ? bulkSearchController.text.trim()
                : null;

        await adminPro.selectAllCustomersIdApi(
          regionQuery: regionQuery,
          routeNumber: routeNumber,
          location: location,
          building: building,
          buildingNumber: buildingNumber,
          serviceDayQuery: serviceDayQuery,
          salesExecutiveQuery: salesExecutiveQuery,
          salesManQuery: salesManQuery,
          customerStatus: customerStatus,
          customerCategory: customerCategory,
          customerType: customerType,
          customerVatCategory: customerVatCategory,
          section: section,
          customerPrice: customerPrice,
          foc: foc,
          mFoc: mFoc,
          queryText: queryText,
        );

        selectedCustomerIds.clear();
        if (adminPro.selectedBulkCustomerListIndex.isNotEmpty) {
          selectedCustomerIds.addAll(adminPro.selectedBulkCustomerListIndex);
        } else {
          for (final customer in searchResultsList) {
            if (customer.customerId.isNotEmpty) {
              selectedCustomerIds.add(customer.customerId);
            }
          }
        }

        for (final customer in searchResultsList) {
          if (customer.customerId.isNotEmpty) {
            selectedCustomersCache[customer.customerId] = customer;
          }
        }
      } catch (e) {
        debugPrint("❌ Error during selectAllCustomersIdApi: $e");
      } finally {
        isSelectingAll = false;
        _updateSelectAllState();
        notifyListeners();
      }
    } else {
      selectedCustomerIds.clear();
      selectedCustomersCache.clear();
      isSelectingAll = false;
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      adminPro.selectedBulkCustomerListIndex.clear();
      _updateSelectAllState();
      notifyListeners();
    }
  }

  void _updateSelectAllState() {
    if (searchResultsList.isEmpty) {
      isSelectAllChecked = false;
    } else {
      isSelectAllChecked = searchResultsList.every(
        (c) => selectedCustomerIds.contains(c.customerId),
      );
    }
  }

  /// Search matching customers using AdminProvider's existing search engine
  Future<void> performSearch(BuildContext context,
      {int page = 0, bool isNewSearch = false}) async {
    // MANDATORY RULE: FROM Region must be selected
    if (!isFromRegionSelected) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select a Region first."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final int currentSearchId = ++_searchRequestId;
    final bool wasSelectAllChecked = isSelectAllChecked;

    if (isNewSearch) {
      selectedCustomerIds.clear();
      selectedCustomersCache.clear();
      isSelectAllChecked = false;
      currentPageIndex = 0;
    } else {
      currentPageIndex = page;
    }

    isLoadingCustomers = true;
    searchResultsList.clear();
    notifyListeners();

    // 📸 IMMUTABLE SNAPSHOT OF ALL ACTIVE FILTERS BEFORE ASYNC CALL
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);

    final String? queryTextSnapshot =
        bulkSearchController.text.trim().isNotEmpty
            ? bulkSearchController.text.trim()
            : null;
    final String? regionSnapshot =
        isFromRegionSelected ? selectedFromRegion.trim() : null;
    final String? routeSnapshot =
        isActualSelection(selectedFromRoute, 'Route')
            ? selectedFromRoute.trim()
            : null;
    final String? locationSnapshot =
        isActualSelection(selectedFromLocation, 'Location')
            ? selectedFromLocation.trim()
            : null;
    final String? buildingSnapshot =
        isActualSelection(selectedFromBuilding, 'Building Name')
            ? getPureBuildingName(selectedFromBuilding, adminProvider,
                    isTo: false)
                .trim()
            : null;
    final String? buildingNumberSnapshot =
        isActualSelection(selectedFromBuildingNumber, 'Building Number')
            ? selectedFromBuildingNumber.trim()
            : null;
    final String? serviceDaySnapshot =
        isActualSelection(selectedFromServiceDay, 'Service Day')
            ? selectedFromServiceDay.trim()
            : null;
    final String? salesExecutiveSnapshot =
        isActualSelection(selectedFromSalesExecutive, 'Sales Executive')
            ? selectedFromSalesExecutive.trim()
            : null;
    final String? salesManSnapshot =
        isActualSelection(selectedFromSalesMan, 'Salesman')
            ? selectedFromSalesMan.trim()
            : null;
    final String? statusSnapshot =
        isActualSelection(selectedFromStatus, 'Customer Status')
            ? selectedFromStatus.trim()
            : null;
    final String? categorySnapshot =
        isActualSelection(selectedFromCategory, 'Customer Category')
            ? selectedFromCategory.trim()
            : null;
    final String? typeSnapshot =
        isActualSelection(selectedFromCustomerType, 'Customer Type')
            ? selectedFromCustomerType.trim()
            : null;
    final String? vatCategorySnapshot =
        isActualSelection(selectedFromVatCategory, 'VAT Category')
            ? selectedFromVatCategory.trim()
            : null;
    final String? sectionSnapshot =
        isActualSelection(selectedFromSection, 'Section')
            ? selectedFromSection.trim()
            : null;
    final String? priceSnapshot =
        bulkFromPriceCtlr.text.trim().isNotEmpty
            ? bulkFromPriceCtlr.text.trim()
            : null;
    final String? focSnapshot =
        bulkFromFocCtlr.text.trim().isNotEmpty
            ? bulkFromFocCtlr.text.trim()
            : null;
    final String? mFocSnapshot =
        bulkFromMfocCtlr.text.trim().isNotEmpty
            ? bulkFromMfocCtlr.text.trim()
            : null;

    try {
      final results = await adminProvider.searchAllCustomers(
        queryText: queryTextSnapshot,
        regionQuery: regionSnapshot,
        routeNumber: routeSnapshot,
        customerLocation: locationSnapshot,
        building: buildingSnapshot,
        buildingNumber: buildingNumberSnapshot,
        serviceDayQuery: serviceDaySnapshot,
        salesExecutiveQuery: salesExecutiveSnapshot,
        salesManQuery: salesManSnapshot,
        customerStatus: statusSnapshot,
        customerCategory: categorySnapshot,
        customerType: typeSnapshot,
        customerVatCategory: vatCategorySnapshot,
        section: sectionSnapshot,
        customerPrice: priceSnapshot,
        foc: focSnapshot,
        mFoc: mFocSnapshot,
        page: page,
      );

      // Check if this search is still the most recent active search
      if (currentSearchId != _searchRequestId) {
        return; // Stale search result discarded
      }

      searchResultsList = results;

      if (!isNewSearch &&
          (wasSelectAllChecked || selectedCustomerIds.isNotEmpty)) {
        for (final customer in searchResultsList) {
          if (customer.customerId.isNotEmpty) {
            if (wasSelectAllChecked ||
                selectedCustomerIds.contains(customer.customerId)) {
              selectedCustomerIds.add(customer.customerId);
              selectedCustomersCache[customer.customerId] = customer;
            }
          }
        }
      }

      _updateSelectAllState();
    } catch (e) {
      debugPrint("❌ Error searching customers for bulk change: $e");
    } finally {
      if (currentSearchId == _searchRequestId) {
        isLoadingCustomers = false;
        notifyListeners();
      }
    }
  }

  /// Rule 11 & 12: Performs the actual bulk update with live batch tracking
  Future<bool> applyBulkChange({
    required String addedByName,
    required String addedByPhone,
    required BuildContext context,
  }) async {
    if (selectedCustomerIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text("Please select at least one customer to apply changes."),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    final success = await _service.executeBulkCustomerChange(
      selectedCustomerIds: selectedCustomerIds.toList(),
      cachedCustomersMap: selectedCustomersCache,
      fromRegion: selectedFromRegion,
      fromRoute: selectedFromRoute,
      fromLocation: selectedFromLocation,
      fromBuilding: isActualSelection(selectedFromBuilding, 'Building Name')
          ? getPureBuildingName(selectedFromBuilding, adminPro, isTo: false)
          : selectedFromBuilding,
      fromBuildingNumber: selectedFromBuildingNumber,
      fromServiceDay: selectedFromServiceDay,
      fromSalesExecutive: selectedFromSalesExecutive,
      fromSalesMan: selectedFromSalesMan,
      fromCustomerStatus: selectedFromStatus,
      fromCustomerPrice: bulkFromPriceCtlr.text.trim(),
      fromFoc: bulkFromFocCtlr.text.trim(),
      fromMfoc: bulkFromMfocCtlr.text.trim(),
      fromCustomerCategory: selectedFromCategory,
      fromCustomerType: selectedFromCustomerType,
      fromVatCategory: selectedFromVatCategory,
      fromSection: selectedFromSection,
      toRegion: selectedFromRegion, // TO Region is fixed to FROM Region
      toRoute: selectedToRoute,
      toLocation: selectedToLocation,
      toBuilding: isActualSelection(selectedToBuilding, 'Building Name')
          ? getPureBuildingName(selectedToBuilding, adminPro, isTo: true)
          : selectedToBuilding,
      toBuildingNumber: selectedToBuildingNumber,
      toServiceDay: selectedToServiceDay,
      toSalesExecutive: selectedToSalesExecutive,
      toSalesMan: selectedToSalesMan,
      toCustomerStatus: selectedToStatus,
      toCustomerCategory: selectedToCategory,
      toCustomerType: selectedToCustomerType,
      toVatCategory: selectedToVatCategory,
      toSection: selectedToSection,
      addedByName: addedByName,
      addedByPhone: addedByPhone,
      onProgressUpdate: (progress) {
        progressState = progress;
        notifyListeners();
      },
    );

    if (success) {
      await fetchHistory(selectedRegionFilter);
      clearAllFilters();
    }

    return success;
  }

  @override
  void dispose() {
    historyScrollController.removeListener(_onHistoryScroll);
    historyScrollController.dispose();

    bulkFromPriceCtlr.dispose();
    bulkFromFocCtlr.dispose();
    bulkFromMfocCtlr.dispose();
    bulkSearchController.dispose();

    bulkToPriceCtlr.dispose();
    bulkToFocCtlr.dispose();
    bulkToMfocCtlr.dispose();

    super.dispose();
  }
}
