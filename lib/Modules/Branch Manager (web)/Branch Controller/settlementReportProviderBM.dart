import 'dart:async';
import 'package:algoliasearch/algoliasearch.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/model/modelClass.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../../Cashier(Web)/models/cashSettleMentModel.dart';

 
class SettlementReportProviderBM extends ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final CollectionReference _settlementReports =
      FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');

  // --- Region & Filter State ---
  List<RegionModelForFc> regionsListForFM = [];
  List<String> regionListForRepost = [];
  bool isRegionsLoading = false;
  String selectedRegionTab = 'All';

  String selectedStaffTypeForSettlement = 'All';
  String selectedRegionForSettlement = 'All';
  String? selectedRouteNo;
  List<String> routeByRegionList = [];
  final List<Map<String, dynamic>> _routes = [];
  List<Map<String, dynamic>> get routes => _routes;

  // --- Staff Filter State ---
  List<String> staffList = [];
  String? selectedStaff;
  bool isStaffLoading = false;

  final TextEditingController searchController = TextEditingController();
  Timer? _debounceTimer;
  String _searchQuery = '';
  String get searchQuery => _searchQuery;
  String? _filterDate;
  String? _filterCashier;

  String settlementFromDate = '';
  String settlementToDate = '';
  String selectedsettlementdate = '';
  DateTime? startSettlementDate;
  DateTime? endSettlementDate;

  // --- Firestore Pagination State ---
  var outputDateFormat = DateFormat('dd-MM-yyyy');
  String loadingArrowDirection = '';
  final List<CashierSettlement> _settlements = [];
  List<CashierSettlement> get settlements => _settlements;
  final List<List<DocumentSnapshot>> _settlementPages = [];
  DocumentSnapshot? _lastDocument;

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool val) => _isLoading = val;

  bool _hasMoreData = true;
  bool get hasMoreData => _hasMoreData;

  final int _pageSize = 50;
  int get pageSize => _pageSize;
  int _currentPageIndex = 1;
  int get currentPageIndex => _currentPageIndex;
  int _totalDocs = 0;
  int get totalDocs => _totalDocs;

  // --- Algolia State ---
  List<CashierSettlement> settlementReportList = [];
  List<CashierSettlement> filterSettlementReportList = [];
  int settlementsPageSize = 10;
  int settlementsCurrentPageIndex = 0;
  int settlementsTotalPages = 0;
  int settlementsDocCount = 0;
  bool isUsingAlgoliaForSettlements = false;

  static final SearchClient _settlementClient = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: '1324b961eba13b8808b7cc90d93d7961',
  );
  static const String _settlementIndexName = 'cashierSettlementFilters';

  // --- Initialization & Reset ---

  Future<void> resetAndFetchPendingTaskProvider({String? userRegion}) async {
    resetPendingFilters();
    String region = userRegion ?? '';
    if (region.isEmpty || region == 'All' || region == 'Region') {
      final prefs = await SharedPreferences.getInstance();
      region = prefs.getString('regionId') ?? '';
    }
    await setToRouteList(region);
    await fetchStaffListByRegion(region);
    await fetchSettlements(isRefresh: true, regionId: region);
  }

  void selectRegionTab(String tab) {
    selectedRegionTab = tab;
    notifyListeners();
  }

  void setSelectedStaffTypeForSettlement(String type) {
    selectedStaffTypeForSettlement = type;
    notifyListeners();
  }

  void setSelectedStaff(String? staff) {
    if (staff == null ||
        staff.isEmpty ||
        staff == 'Staff' ||
        staff == 'Select Staff' ||
        staff == 'All') {
      selectedStaff = null;
    } else {
      selectedStaff = staff;
    }
    notifyListeners();
  }

  void setSelectedRegionForSettlement(String region) async {
    selectedRegionForSettlement = region;
    selectedRouteNo = null;
    selectedStaff = null;
    if (region != 'Region' && region != 'All' && region.isNotEmpty) {
      String? matchedRegionId;
      for (var r in regionsListForFM) {
        if (r.regionName == region) {
          matchedRegionId = r.regionId;
          break;
        }
      }
      await setToRouteList(matchedRegionId ?? region);
      await fetchStaffListByRegion(matchedRegionId ?? region);
    } else {
      await setToRouteList();
      await fetchStaffListByRegion('');
    }
    notifyListeners();
  }

  void resetPendingFilters() {
    _searchQuery = '';
    _filterDate = null;
    _filterCashier = null;
    _lastDocument = null;
    _hasMoreData = true;
    _currentPageIndex = 1;
    searchController.clear();
    startSettlementDate = null;
    endSettlementDate = null;
    _settlements.clear();
    _settlementPages.clear();
    selectedRouteNo = null;
    selectedStaff = null;
    selectedStaffTypeForSettlement = 'Staff Type';
    selectedRegionForSettlement = 'Region';
    filterSettlementReportList.clear();
    settlementReportList.clear();
    settlementFromDate = '';
    settlementToDate = '';
    notifyListeners();
  }

  void setSelectedRouteNo(String? routeNo) {
    if (routeNo == null ||
        routeNo.isEmpty ||
        routeNo == 'Route' ||
        routeNo == 'Select Route' ||
        routeNo == 'All') {
      selectedRouteNo = null;
    } else {
      selectedRouteNo = routeNo;
    }
    notifyListeners();
  }

  Future<void> setToRouteList([String? regionId]) async {
    String userRegion;
    if (regionId != null &&
        regionId.isNotEmpty &&
        regionId != "Region" &&
        regionId != "All") {
      userRegion = regionId;
    } else {
      final prefs = await SharedPreferences.getInstance();
      userRegion = prefs.getString('regionId') ?? '';
    }
    routeByRegionList = await getRouteNumbersByRegion(userRegion);
    notifyListeners();
  }

  Future<List<String>> getRouteNumbersByRegion(String regionName) async {
    try {
      QuerySnapshot querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionName)
          .get();

      if (querySnapshot.docs.isEmpty) {
        querySnapshot = await db
            .collection("ROUTES")
            .where("REGION_NAME", isEqualTo: regionName)
            .get();
      }

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        String routeNo = doc['ROUTE_NO'] ?? "";
        if (routeNo.isNotEmpty && !routes.contains(routeNo)) {
          routes.add(routeNo);
        }
      }
      routes.sort();
      return routes;
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    }
  }

  Future<void> fetchStaffListByRegion(String regionId) async {
    try {
      isStaffLoading = true;
      notifyListeners();

      String userRegion = regionId;
      String regionNameFallback = '';
      if (userRegion.isEmpty || userRegion == 'All' || userRegion == 'Region') {
        final prefs = await SharedPreferences.getInstance();
        userRegion = prefs.getString('regionId') ?? '';
      }

      Set<String> uniqueStaff = {};

      // 1. Fetch from STAFF_DETAILS collection
      Query staffQuery = db.collection("STAFF_DETAILS");
      if (userRegion.isNotEmpty && userRegion != 'All' && userRegion != 'Region') {
        staffQuery = staffQuery.where("STAFF_REGION_ID", isEqualTo: userRegion);
      }
      QuerySnapshot staffSnapshot = await staffQuery.get();

      // If empty by ID, fallback to searching by Region Name
      if (staffSnapshot.docs.isEmpty && userRegion.isNotEmpty && userRegion != 'All' && userRegion != 'Region') {
        staffSnapshot = await db
            .collection("STAFF_DETAILS")
            .where("STAFF_REGION", isEqualTo: userRegion)
            .get();
      }

      if (staffSnapshot.docs.isEmpty && regionNameFallback.isNotEmpty && regionNameFallback != 'All') {
        staffSnapshot = await db
            .collection("STAFF_DETAILS")
            .where("STAFF_REGION", isEqualTo: regionNameFallback)
            .get();
      }

      for (var doc in staffSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        String name = data['STAFF_NAME']?.toString().trim() ?? '';
        if (name.isNotEmpty) {
          uniqueStaff.add(name);
        }
      }

      // 2. Fetch distinct staff names from CASHIER_SETTLEMENT
      try {
        Query settlementQuery = _settlementReports;
        if (userRegion.isNotEmpty && userRegion != 'All' && userRegion != 'Region') {
          settlementQuery = settlementQuery.where('REGION_ID', isEqualTo: userRegion);
        }
        QuerySnapshot settlementSnapshot = await settlementQuery.limit(100).get();
        if (settlementSnapshot.docs.isEmpty && userRegion.isNotEmpty && userRegion != 'All') {
          settlementSnapshot = await _settlementReports.where('REGION', isEqualTo: userRegion).limit(100).get();
        }
        for (var doc in settlementSnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          String name = data['STAFF_NAME']?.toString().trim() ?? '';
          if (name.isNotEmpty) {
            uniqueStaff.add(name);
          }
        }
      } catch (_) {}

      staffList = uniqueStaff.toList()..sort();
    } catch (e) {
      print("Error fetching staff list: $e");
      staffList = [];
    } finally {
      isStaffLoading = false;
      notifyListeners();
    }
  }

  void setFilterFromDate(DateTime? date) {
    startSettlementDate = date;
    settlementFromDate =
        date != null ? DateFormat('dd/MM/yyyy').format(date) : '';
    notifyListeners();
  }

  void setFilterToDate(DateTime? date) {
    endSettlementDate = date;
    settlementToDate =
        date != null ? DateFormat('dd/MM/yyyy').format(date) : '';
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;

    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer!.cancel();
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      fetchSettlements(isRefresh: true);
    });

    notifyListeners();
  }

  void _processFetchedSettlements(List<DocumentSnapshot> docs) {
    _settlements.clear();
    _settlements.addAll(docs.map((doc) {
      return CashierSettlement.fromMap(
          doc.data() as Map<String, dynamic>, doc.id);
    }).toList());
  }

  // --- Firestore Settlement Queries ---

  Future<void> fetchSettlements({
    bool isRefresh = false,
    int? pageNumber,
    String from = "",
    String? regionId,
  }) async {
    if (isLoading) return;
    print(
        "Fetching settlements, isRefresh: $isRefresh, pageNumber: $pageNumber");

    isLoading = true;
    notifyListeners();

    if (isRefresh) {
      print("Refreshing: Clearing settlements and resetting pagination");
      _settlements.clear();
      _settlementPages.clear();
      _lastDocument = null;
      _hasMoreData = true;
      _currentPageIndex = 1;
    }

    if (pageNumber != null && pageNumber <= _settlementPages.length) {
      print("Using cached page: $pageNumber");
      _currentPageIndex = pageNumber;
      _lastDocument = _settlementPages[pageNumber - 1].isNotEmpty
          ? _settlementPages[pageNumber - 1].last
          : null;
      _hasMoreData = pageNumber < (totalDocs / pageSize).ceil();
      _processFetchedSettlements(_settlementPages[pageNumber - 1]);
      isLoading = false;
      notifyListeners();
      return;
    }

    try {
      Query query = _settlementReports;

      // 1. Region Filter
      String? effectiveRegionId = regionId;
      if (effectiveRegionId == null || effectiveRegionId.isEmpty) {
        if (selectedRegionForSettlement != 'Region' &&
            selectedRegionForSettlement != 'All' &&
            selectedRegionForSettlement.isNotEmpty) {
          for (var r in regionsListForFM) {
            if (r.regionName == selectedRegionForSettlement) {
              effectiveRegionId = r.regionId;
              break;
            }
          }
          effectiveRegionId ??= selectedRegionForSettlement;
        }
      }

      if (effectiveRegionId != null &&
          effectiveRegionId.isNotEmpty &&
          effectiveRegionId != 'All' &&
          effectiveRegionId != 'Region') {
        query = query.where('REGION_ID', isEqualTo: effectiveRegionId);
      } else {
        final prefs = await SharedPreferences.getInstance();
        final region = prefs.getString('regionId') ?? '';
        if (region.isNotEmpty && region != 'All' && region != 'Region') {
          query = query.where('REGION_ID', isEqualTo: region);
        }
      }

      // 2. Route Filter
      if (selectedRouteNo != null &&
          selectedRouteNo!.isNotEmpty &&
          selectedRouteNo != 'Route' &&
          selectedRouteNo != 'Select Route' &&
          selectedRouteNo != 'All') {
        print("Search Query Filter Route Working....$selectedRouteNo....");
        query = query.where('ROUTE_NUMBER', arrayContains: selectedRouteNo);
      }

      // 3. Staff Name Filter
      if (selectedStaff != null &&
          selectedStaff!.isNotEmpty &&
          selectedStaff != 'Staff' &&
          selectedStaff != 'Select Staff' &&
          selectedStaff != 'All') {
      
        query = query.where('STAFF_NAME', isEqualTo: selectedStaff);
      }

      // 4. Staff Type Filter (if applicable)
      if (selectedStaffTypeForSettlement.isNotEmpty &&
          selectedStaffTypeForSettlement != 'Staff Type' &&
          selectedStaffTypeForSettlement != 'All') {
        print(
            "Search Query Filter Staff Type Working....$selectedStaffTypeForSettlement....");
        query = query.where('STAFF_JOB_ROLE',
            isEqualTo: selectedStaffTypeForSettlement);
      }

      // Filter Checks
      bool hasSearchQuery = _searchQuery.trim().isNotEmpty;
      bool hasDateFilter =
          startSettlementDate != null || endSettlementDate != null;

      // Search Query Filter
      if (hasSearchQuery) {
        print("Search Query Working........");
        String searchQuery = _searchQuery.trim();
        query = query
            .orderBy('CASHIER')
            .where('CASHIER', isGreaterThanOrEqualTo: searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$searchQuery\uf8ff');
      } // Date Filter
      else if (hasDateFilter) {
    
        if (startSettlementDate != null && endSettlementDate != null) {
          DateTime startDate = DateTime(
            startSettlementDate!.year,
            startSettlementDate!.month,
            startSettlementDate!.day,
          );

          DateTime endDate = DateTime(
            endSettlementDate!.year,
            endSettlementDate!.month,
            endSettlementDate!.day,
            23,
            59,
            59,
            999,
          );

          query = query
              .where('ADDED_DATE',
                  isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
              .where('ADDED_DATE',
                  isLessThanOrEqualTo: Timestamp.fromDate(endDate));
        } else if (startSettlementDate != null) {
          DateTime startDate = DateTime(
            startSettlementDate!.year,
            startSettlementDate!.month,
            startSettlementDate!.day,
          );
          query = query.where('ADDED_DATE',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startDate));
        } else if (endSettlementDate != null) {
          DateTime endDate = DateTime(
            endSettlementDate!.year,
            endSettlementDate!.month,
            endSettlementDate!.day,
            23,
            59,
            59,
            999,
          );
          query = query.where('ADDED_DATE',
              isLessThanOrEqualTo: Timestamp.fromDate(endDate));
        }
      }

      // Default Ordering & Count
      if (!hasSearchQuery) {
        query = query.orderBy('ADDED_DATE', descending: true);
        if (isRefresh) {
          AggregateQuerySnapshot snapshotCount = await query.count().get();
          _totalDocs = snapshotCount.count ?? 0;
        }
      } else {
        if (isRefresh) {
          _totalDocs = 0;
        }
      }

      if (!hasSearchQuery) {
        query = query.limit(_pageSize);
      }
      if (_lastDocument != null &&
          (pageNumber == null || pageNumber > _settlementPages.length)) {
        query = query.startAfterDocument(_lastDocument!);
      }

      print("Executing query...");
      QuerySnapshot snapshot = await query.get();
      print("Documents fetched: ${snapshot.docs.length}");

      if (snapshot.docs.isEmpty) {
        print("No documents found");
        _hasMoreData = false;
      } else {
        _lastDocument = snapshot.docs.last;

        if (pageNumber == null || pageNumber > _settlementPages.length) {
          _settlementPages.add(snapshot.docs);
          _currentPageIndex = _settlementPages.length;
        }

        _processFetchedSettlements(snapshot.docs);
        _hasMoreData = snapshot.docs.length == _pageSize &&
            _currentPageIndex < (totalDocs / pageSize).ceil();

        print("Current page: $_currentPageIndex, Has more: $_hasMoreData");
      }
    } catch (e) {
      print("Error fetching settlements: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNextPage() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchNextPage',
    );
    if (_isLoading || !_hasMoreData) return;
    print("Next page fetch started");

    loadingArrowDirection = 'next';
    _isLoading = true;
    notifyListeners();

    try {
      Query query = _settlementReports;

      if (_filterDate != null && _filterDate!.isNotEmpty) {
        try {
          List<String> dateParts = _filterDate!.split('/');
          if (dateParts.length == 3) {
            int day = int.parse(dateParts[0]);
            int month = int.parse(dateParts[1]);
            int year = int.parse(dateParts[2]);
            DateTime startDate = DateTime(year, month, day);
            DateTime endDate = DateTime(year, month, day, 23, 59, 59, 999);
            Timestamp startTimestamp = Timestamp.fromDate(startDate);
            Timestamp endTimestamp = Timestamp.fromDate(endDate);
            query = query.orderBy('ADDED_DATE');
            query = query
                .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
                .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
          }
        } catch (e) {
          print("Error parsing filterDate: $e");
        }
      }

      if (_searchQuery.isNotEmpty) {
        query = query.orderBy('CASHIER');
        query = query
            .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
      } else if (_filterDate == null || _filterDate!.isEmpty) {
        query = query.orderBy(FieldPath.documentId, descending: true);
      }

      query = query.startAfterDocument(_lastDocument!).limit(_pageSize);

      final snapshot = await query.get();
      session.trackRead('QUERY', 'query', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        _settlementPages.add(snapshot.docs);
        _lastDocument = snapshot.docs.last;
        _currentPageIndex++;
        _processFetchedSettlements(snapshot.docs);
        _hasMoreData = snapshot.docs.length == _pageSize &&
            _currentPageIndex < (totalDocs / pageSize).ceil();
        print(
            "Fetched ${snapshot.docs.length} documents for page $_currentPageIndex");
      } else {
        _hasMoreData = false;
        print("No more documents to load");
      }
    } catch (error) {
      print("Failed to fetch next page: $error");
    } finally {
      _isLoading = false;
      loadingArrowDirection = '';
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchPreviousPage() async {
    if (_currentPageIndex <= 1 || _isLoading) return;
    print("Previous page fetch started");

    loadingArrowDirection = 'previous';
    _isLoading = true;
    notifyListeners();

    try {
      _currentPageIndex--;
      _lastDocument = _settlementPages[_currentPageIndex - 1].isNotEmpty
          ? _settlementPages[_currentPageIndex - 1].last
          : null;
      _processFetchedSettlements(_settlementPages[_currentPageIndex - 1]);
      _hasMoreData = _currentPageIndex < (totalDocs / pageSize).ceil();
    } catch (error) {
      print("Failed to fetch previous page: $error");
    } finally {
      _isLoading = false;
      loadingArrowDirection = '';
      notifyListeners();
    }
  }

  Future<void> fetchTotalDocCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTotalDocCount',
    );
    Query query = _settlementReports;
    final prefs = await SharedPreferences.getInstance();
    final region = prefs.getString('regionId') ?? '';

    if (region.isNotEmpty && region != 'All' && region != 'Region') {
      query = query.where('REGION_ID', isEqualTo: region);
    }
    if (_filterDate != null && _filterDate!.isNotEmpty) {
      try {
        List<String> dateParts = _filterDate!.split('/');
        if (dateParts.length == 3) {
          int day = int.parse(dateParts[0]);
          int month = int.parse(dateParts[1]);
          int year = int.parse(dateParts[2]);
          DateTime startDate = DateTime(year, month, day);
          DateTime endDate = DateTime(year, month, day, 23, 59, 59, 999);
          Timestamp startTimestamp = Timestamp.fromDate(startDate);
          Timestamp endTimestamp = Timestamp.fromDate(endDate);
          query = query
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
              .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
        }
      } catch (e) {
        print("Error parsing filterDate: $e");
      }
    }

    if (_searchQuery.isNotEmpty) {
      query = query
          .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
          .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
    }
    if (selectedRouteNo != null &&
        selectedRouteNo != "Route" &&
        selectedRouteNo != "Select Route") {
      query = query.where('ROUTE_NUMBER', arrayContains: selectedRouteNo);
    }

    AggregateQuerySnapshot snapshot = await query.count().get();
    session.trackRead('QUERY', 'query', 1);
    _totalDocs = snapshot.count ?? 0;
    notifyListeners();
    session.end();
  }

  // --- Algolia Methods ---

  void assignSerialNumbersForSettlements(List<CashierSettlement> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      try {} catch (_) {}
    }
  }

  bool hasActiveSettlementFilters({
    String? cashierQuery,
    String? regionId,
    String? routeNumber,
    String? fromWhere,
    String? fromDate,
    String? toDate,
  }) {
    return [
      cashierQuery,
      regionId,
      routeNumber,
      fromWhere,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  void _processFetchedDataForSettlements(List<CashierSettlement> results) {
    settlementReportList = results;
    filterSettlementReportList = List<CashierSettlement>.from(results);
    notifyListeners();
  }

  Future<void> fetchInitialSettlementsReport({
    String? cashierQuery,
    String? regionId,
    String? routeNumber,
    String? fromDate,
    String? toDate,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveSettlementFilters(
        cashierQuery: cashierQuery,
        regionId: regionId,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingAlgoliaForSettlements = false;
        settlementReportList.clear();
        filterSettlementReportList.clear();
        settlementsCurrentPageIndex = 0;
        settlementsTotalPages = 0;
        settlementsDocCount = 0;
      } else {
        isUsingAlgoliaForSettlements = true;
        settlementsCurrentPageIndex = 0;

        final results = await searchAllSettlements(
          cashierQuery: cashierQuery,
          regionId: regionId,
          routeNumber: routeNumber,
          fromDate: fromDate,
          toDate: toDate,
          page: 0,
        );

        assignSerialNumbersForSettlements(results,
            start: settlementsCurrentPageIndex * settlementsPageSize + 1);
        _processFetchedDataForSettlements(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialSettlementsReport: $e\n$st");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchSettlementsAtPage(
    int pageIndex, {
    String? cashierQuery,
    String? regionId,
    String? routeNumber,
    String? settlementRef,
    String? status,
    String? fromDate,
    String? toDate,
  }) async {
    if (!isUsingAlgoliaForSettlements) return;
    if (pageIndex < 0 || pageIndex >= settlementsTotalPages) return;

    isLoading = true;
    notifyListeners();

    try {
      final results = await searchAllSettlements(
        page: pageIndex,
        cashierQuery: cashierQuery,
        routeNumber: routeNumber,
        regionId: regionId,
        settlementRef: settlementRef,
        status: status,
        fromDate: fromDate,
        toDate: toDate,
      );

      assignSerialNumbersForSettlements(results,
          start: pageIndex * settlementsPageSize + 1);
      settlementsCurrentPageIndex = pageIndex;
      _processFetchedDataForSettlements(results);
    } catch (e) {
      print("Error fetching Algolia settlements page $pageIndex: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<List<CashierSettlement>> searchAllSettlements({
    String? fromWhere,
    String? cashierQuery,
    String? regionId,
    String? routeNumber,
    String? settlementRef,
    String? status,
    String? fromDate,
    String? toDate,
    int page = 0,
  }) async {
    try {
      final Map<String, dynamic> filterableFields = {
        'REGION_ID': regionId,
        'ROUTE_NUMBER': (routeNumber == null ||
                routeNumber == "Route" ||
                routeNumber == "Select Route")
            ? null
            : routeNumber,
        'STATUS': (status == null || status == "Status") ? null : status,
      };

      List<String> filtersList = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null &&
          toDate != null &&
          fromDate.isNotEmpty &&
          toDate.isNotEmpty) {
        final int startTs = _convertToTimestamp(fromDate.trim());
        final int endTs = _convertToTimestamp(toDate.trim(), endOfDay: true);
        filtersList.add('ADDED_DATE >= $startTs AND ADDED_DATE <= $endTs');
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      if (filters == null && (cashierQuery == null || cashierQuery.isEmpty)) {
        print("⚠ No filters — skipping Algolia request");
        return [];
      }

      print("📌 Final Filters: $filters");

      final searchParams = SearchForHits(
        indexName: _settlementIndexName,
        query: cashierQuery ?? "",
        hitsPerPage: settlementsPageSize,
        page: page,
        filters: filters,
      );

      final response = await _settlementClient.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      settlementsDocCount = result['nbHits'] ?? hits.length;
      settlementsTotalPages = result['nbPages'] ?? 1;
      settlementsCurrentPageIndex = result['page'] ?? 0;

      final List<CashierSettlement> mapped = hits.map((hit) {
        final map = Map<String, dynamic>.from(hit as Map);
        return CashierSettlement.fromMap(map, map['objectID'] ?? '');
      }).toList();

      return mapped;
    } catch (e, st) {
      print("Algolia search error: $e\n$st");
      return [];
    }
  }

  int _convertToTimestamp(String date, {bool endOfDay = false}) {
    final parts = date.split('/');
    final day = int.parse(parts[0]);
    final month = int.parse(parts[1]);
    final year = int.parse(parts[2]);

    final dt = endOfDay
        ? DateTime(year, month, day, 23, 59, 59, 999)
        : DateTime(year, month, day, 0, 0, 0, 0);

    return dt.millisecondsSinceEpoch;
  }

  // --- Date Filtering Setters ---

  void setDateFilter(String? date) {
    _filterDate = date;
    fetchTotalDocCount();
  }

  void selectSettlementDate(String date) {
    selectedsettlementdate = date;
    notifyListeners();
  }

  Future<void> setSettlementFromDate(String date) async {
    settlementFromDate = date;
    notifyListeners();
  }

  void setSettlementToDate(String date) {
    settlementToDate = date;
    notifyListeners();
  }

  // --- Excel Export ---

  Future<void> generateExcel() async {
    if (_settlements.isEmpty) {
      print("No settlements data to export");
      return;
    }
    await _fetchAllSettlementsForExport();
    final excel = Excel.createExcel();
    final sheet = excel['Settlements'];

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
        'Cashier Settlements Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    final headers = [
      'Doc ID',
      'Credit Limit',
      'Route Number',
      'Region',
      'Region ID',
      'Search Type',
      'Added Date',
      'Added Time',
      'Cashier',
      'Cashier ID',
      'Cashier Phone',
      'Salesman',
      'Penalty',
      'Company Adjustment',
      'Cash Received',
      'Receivable Amount',
      'Credit',
      'Sales by Credit',
      'Sales by Offline Coupon',
      'Sales by Online Coupon',
      'Sales by Cash',
      'Sales by Card',
      'Document ID',
    ];

    for (var i = 0; i < headers.length; i++) {
      final cell =
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 2));
      cell.value = headers[i];
      cell.cellStyle =
          CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    int row = 3;
    for (var settlement in _settlements) {
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.docId;
      sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.creditLimit)} AED';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.routeNumber.join(', ');
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.region;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.regionId;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.searchType;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = DateFormat('dd/MM/yyyy').format(settlement.addedDate);
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.addedTime;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.cashier;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.cashierId;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = '+${settlement.cashierPhone}';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = settlement.salesman;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = '${NumberFormat("#,##0.00").format(settlement.penalty)} AED';
      sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.companyAdjustment)} AED';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
          .value =
          '${NumberFormat("#,##0.00").format(settlement.cashReceived)} AED';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
          .value =
          '${NumberFormat("#,##0.00").format(settlement.totalSalesAmount)} AED';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
          .value = '${NumberFormat("#,##0.00").format(settlement.credit)} AED';
      sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.salesByCredit)} AED';
      sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 18, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.salesByOfflineCoupon)} AED';
      sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 19, rowIndex: row))
              .value =
          '${NumberFormat("#,##0.00").format(settlement.salesByOnlineCoupon)} AED';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 20, rowIndex: row))
          .value =
          '${NumberFormat("#,##0.00").format(settlement.salesByCash)} AED';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 21, rowIndex: row))
          .value =
          '${NumberFormat("#,##0.00").format(settlement.salesByCard)} AED';
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 22, rowIndex: row))
          .value = settlement.documentId;

      row++;
    }

    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      if (bytes != null) {}
    } catch (e) {
      print('Error downloading Excel: $e');
    }
  }

  Future<void> _fetchAllSettlementsForExport() async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchAllSettlementsForExport',
    );
    print("Fetching all settlements for export...");

    try {
      Query query = _settlementReports;
      final prefs = await SharedPreferences.getInstance();
      final region = prefs.getString('regionId') ?? '';
      print("Export - Region ID: $region");

      String? effectiveRegionId;
      if (selectedRegionForSettlement != 'Region' &&
          selectedRegionForSettlement != 'All' &&
          selectedRegionForSettlement.isNotEmpty) {
        for (var r in regionsListForFM) {
          if (r.regionName == selectedRegionForSettlement) {
            effectiveRegionId = r.regionId;
            break;
          }
        }
        effectiveRegionId ??= selectedRegionForSettlement;
      }

      if (effectiveRegionId != null &&
          effectiveRegionId.isNotEmpty &&
          effectiveRegionId != 'All' &&
          effectiveRegionId != 'Region') {
        query = query.where('REGION_ID', isEqualTo: effectiveRegionId);
      } else if (region.isNotEmpty && region != 'All' && region != 'Region') {
        query = query.where('REGION_ID', isEqualTo: region);
      }

      if (selectedRouteNo != null &&
          selectedRouteNo!.isNotEmpty &&
          selectedRouteNo != 'Route' &&
          selectedRouteNo != "Select Route" &&
          selectedRouteNo != 'All') {
        query = query.where('ROUTE_NUMBER', arrayContains: selectedRouteNo);
      }

      if (selectedStaff != null &&
          selectedStaff!.isNotEmpty &&
          selectedStaff != 'Staff' &&
          selectedStaff != 'Select Staff' &&
          selectedStaff != 'All') {
        query = query.where('STAFF_NAME', isEqualTo: selectedStaff);
      }

      if (selectedStaffTypeForSettlement.isNotEmpty &&
          selectedStaffTypeForSettlement != 'Staff Type' &&
          selectedStaffTypeForSettlement != 'All') {
        query = query.where('STAFF_JOB_ROLE',
            isEqualTo: selectedStaffTypeForSettlement);
      }

      if (startSettlementDate != null && endSettlementDate != null) {
        DateTime startDate = DateTime(
          startSettlementDate!.year,
          startSettlementDate!.month,
          startSettlementDate!.day,
        );
        DateTime endDate = DateTime(
          endSettlementDate!.year,
          endSettlementDate!.month,
          endSettlementDate!.day,
          23,
          59,
          59,
          999,
        );
        query = query
            .where('ADDED_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
            .where('ADDED_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(endDate));
      } else if (_filterDate != null && _filterDate!.isNotEmpty) {
        try {
          List<String> dateParts = _filterDate!.split('/');
          if (dateParts.length == 3) {
            int day = int.parse(dateParts[0]);
            int month = int.parse(dateParts[1]);
            int year = int.parse(dateParts[2]);
            DateTime startDate = DateTime(year, month, day);
            DateTime endDate = DateTime(year, month, day, 23, 59, 59, 999);
            Timestamp startTimestamp = Timestamp.fromDate(startDate);
            Timestamp endTimestamp = Timestamp.fromDate(endDate);
            query = query
                .where('ADDED_DATE',
                    isGreaterThanOrEqualTo: startTimestamp)
                .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
          }
        } catch (e) {
          print("Error parsing filterDate: $e");
        }
      }

      if (_searchQuery.isNotEmpty) {
        query = query.orderBy('CASHIER');
        query = query
            .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
      } else if (_filterDate == null || _filterDate!.isEmpty) {
        query = query.orderBy(FieldPath.documentId, descending: true);
      }

      QuerySnapshot snapshot = await query.get();
      session.trackRead('QUERY', 'query', snapshot.docs.length);

      _settlements.clear();
      _processFetchedSettlements(snapshot.docs);

      print("Fetched ${snapshot.docs.length} documents for export");
    } catch (e) {
      print("Error fetching all settlements for export: $e");
    } finally {
      session.end();
    }
  }
}
