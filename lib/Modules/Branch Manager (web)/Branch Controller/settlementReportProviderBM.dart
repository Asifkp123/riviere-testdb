import 'dart:async';
import 'package:algoliasearch/algoliasearch.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/model/modelClass.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:riviere/utils/api_urls.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/html.dart' as html;

import '../../Cashier(Web)/models/cashSettleMentModel.dart';

 
class SettlementReportProviderBM extends ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final CollectionReference _settlementReports =
      FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');

  // --- Excel Download State ---
  bool _isDownloadingSettlementExcel = false;
  bool get isDownloadingSettlementExcel => _isDownloadingSettlementExcel;
  double _settlementExcelProgress = 0.0;
  double get settlementExcelProgress => _settlementExcelProgress;

  // --- Region & Filter State ---
  List<RegionModelForFc> regionsListForFM = [];
  List<String> regionListForRepost = [];
  bool isRegionsLoading = false;
  String selectedRegionTab = 'All';

  final List<String> staffTypeList = [
    'Salesman',
    'Executive',
    'Driver',
    'Cashier',
  ];

  String? selectedStaffType;
  String? get selectedStaffTypeForSettlement => selectedStaffType;
  set selectedStaffTypeForSettlement(String? val) => selectedStaffType = val;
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
      region = prefs.getString('region') ?? '';
    }
    await setToRouteList(region);
    if (selectedStaffType != null && selectedStaffType!.isNotEmpty) {
      await fetchStaffList(region: region, staffJobRole: selectedStaffType);
    }
    await fetchSettlements(isRefresh: true, regionId: region);
  }

  void selectRegionTab(String tab) {
    selectedRegionTab = tab;
    notifyListeners();
  }

  Future<void> setSelectedStaffType(String? type, {String? regionId}) async {
    if (type == null ||
        type.isEmpty ||
        type == 'Staff Type' ||
        type == 'Select Staff Type' ||
        type == 'All') {
      selectedStaffType = null;
      selectedStaff = null;
      staffList.clear();
      notifyListeners();
      return;
    } else {
      selectedStaffType = type;
    }
    selectedStaff = null;
    notifyListeners();

    String region = regionId ?? '';
    if (region.isEmpty || region == 'All' || region == 'Region') {
      final prefs = await SharedPreferences.getInstance();
      region = prefs.getString('region') ?? '';
    }
    await fetchStaffList(region: region, staffJobRole: selectedStaffType);
  }

  Future<void> setSelectedStaffTypeForSettlement(String? type, {String? regionId}) async {
    await setSelectedStaffType(type, regionId: regionId);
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
      if (selectedStaffType != null && selectedStaffType!.isNotEmpty) {
        await fetchStaffList(region: matchedRegionId ?? region, staffJobRole: selectedStaffType);
      }
    } else {
      await setToRouteList();
      if (selectedStaffType != null && selectedStaffType!.isNotEmpty) {
        await fetchStaffList(region: '', staffJobRole: selectedStaffType);
      }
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
    selectedStaffType = null;
    staffList.clear();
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
      userRegion = prefs.getString('region')?? '';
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

  Future<void> fetchStaffList({String? region, String? staffJobRole}) async {
    try {
      String? effectiveRole = (staffJobRole != null &&
              staffJobRole.isNotEmpty &&
              staffJobRole != 'Staff Type' &&
              staffJobRole != 'Select Staff Type' &&
              staffJobRole != 'All')
          ? staffJobRole
          : selectedStaffType;

      if (effectiveRole == null ||
          effectiveRole.isEmpty ||
          effectiveRole == 'Staff Type' ||
          effectiveRole == 'Select Staff Type' ||
          effectiveRole == 'All') {
        staffList = [];
        notifyListeners();
        return;
      }

      isStaffLoading = true;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      String savedRegion = prefs.getString('region') ??  '';


      String effectiveRegion = (region != null && region.isNotEmpty && region != 'All' && region != 'Region')
          ? region
          : (savedRegion);


      Set<String> uniqueStaff = {};

      final roleLower = effectiveRole.toLowerCase().trim();
      List<String> roleKeywords = [];
      if (roleLower == 'salesman' || roleLower == 'sales man') {
        roleKeywords = ['salesman', 'sales man'];
      } else if (roleLower == 'executive' || roleLower == 'sales executive') {
        roleKeywords = ['sales executive', 'executive'];
      } else if (roleLower == 'driver') {
        roleKeywords = ['driver'];
      } else if (roleLower == 'cashier') {
        roleKeywords = ['cashier'];
      } else {
        roleKeywords = [roleLower];
      }

      bool isRoleMatch(String docRole) {
        final r = docRole.toLowerCase().trim();
        if (r.isEmpty) return false;
        if (roleLower == 'cashier') {
          return (r == 'cashier' || r.contains('cashier')) &&
              !r.contains('head') &&
              !r.contains('head cashier');
        } else if (roleLower == 'salesman' || roleLower == 'sales man') {
          return (r == 'salesman' || r == 'sales man') &&
              !r.contains('manager');
        } else if (roleLower == 'executive' || roleLower == 'sales executive') {
          return (r == 'executive' || r == 'sales executive') &&
              !r.contains('manager');
        } else if (roleLower == 'driver') {
          return r == 'driver' || r.contains('driver');
        }
        return roleKeywords.any((k) => r == k || r.contains(k));
      }

      // 1. Fetch from STAFF_DETAILS collection
      List<DocumentSnapshot> staffDocs = [];

      // Query A: try by STAFF_REGION
      if (savedRegion.isNotEmpty && savedRegion != 'All' && savedRegion != 'Region') {
        try {
          Query q = db.collection("STAFF_DETAILS").where("STAFF_REGION", isEqualTo: savedRegion);
          final snap = await q.get();
          staffDocs.addAll(snap.docs);
        } catch (e) {
          debugPrint("Query STAFF_DETAILS by STAFF_REGION ($savedRegion) error: $e");
        }
      }

      // Query B: try by effectiveRegion if different
      if (staffDocs.isEmpty && effectiveRegion.isNotEmpty && effectiveRegion != 'All' && effectiveRegion != 'Region' && effectiveRegion != savedRegion) {
        try {
          Query q = db.collection("STAFF_DETAILS").where("STAFF_REGION", isEqualTo: effectiveRegion);
          final snap = await q.get();
          staffDocs.addAll(snap.docs);
        } catch (e) {
          debugPrint("Query STAFF_DETAILS by STAFF_REGION ($effectiveRegion) error: $e");
        }
      }

      // Query C: try by STAFF_REGION_ID
      if (staffDocs.isEmpty && savedRegion.isNotEmpty && savedRegion != 'All' && savedRegion != 'Region') {
        try {
          Query q = db.collection("STAFF_DETAILS").where("STAFF_REGION", isEqualTo: savedRegion);
          final snap = await q.get();
          staffDocs.addAll(snap.docs);
        } catch (e) {
          debugPrint("Query STAFF_DETAILS by STAFF_REGION ($savedRegion) error: $e");
        }
      }

      if (staffDocs.isEmpty && effectiveRegion.isNotEmpty && effectiveRegion != 'All' && effectiveRegion != 'Region' && effectiveRegion != savedRegion) {
        try {
          Query q = db.collection("STAFF_DETAILS").where("STAFF_REGION_ID", isEqualTo: effectiveRegion);
          final snap = await q.get();
          staffDocs.addAll(snap.docs);
        } catch (e) {
          debugPrint("Query STAFF_DETAILS by STAFF_REGION_ID ($effectiveRegion) error: $e");
        }
      }

      for (var doc in staffDocs) {
        final data = doc.data() as Map<String, dynamic>;
        String name = (data['STAFF_NAME'] ?? data['NAME'] ?? '').toString().trim();
        String role = (data['STAFF_JOB_ROLE'] ?? data['JOB_ROLE'] ?? '').toString().trim();

        if (name.isNotEmpty && isRoleMatch(role)) {
          uniqueStaff.add(name);
        }
      }

      // 2. Fetch distinct staff names from CASHIER_SETTLEMENT
      try {
        Query settlementQuery = _settlementReports;
        if (savedRegion.isNotEmpty && savedRegion != 'All' && savedRegion != 'Region') {
          settlementQuery = settlementQuery.where('STAFF_REGION', isEqualTo: savedRegion);
        } else if (effectiveRegion.isNotEmpty && effectiveRegion != 'All' && effectiveRegion != 'Region') {
          settlementQuery = settlementQuery.where('STAFF_REGION', isEqualTo: effectiveRegion);
        }
        QuerySnapshot settlementSnapshot = await settlementQuery.limit(100).get();
        if (settlementSnapshot.docs.isEmpty) {
          if (savedRegion.isNotEmpty && savedRegion != 'All' && savedRegion != 'Region') {
            settlementSnapshot = await _settlementReports.where('STAFF_REGION', isEqualTo: savedRegion).limit(100).get();
          } else if (effectiveRegion.isNotEmpty && effectiveRegion != 'All' && effectiveRegion != 'Region') {
            settlementSnapshot = await _settlementReports.where('STAFF_REGION', isEqualTo: effectiveRegion).limit(100).get();
          }
        }
        for (var doc in settlementSnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          String name = data['STAFF_NAME']?.toString().trim() ?? '';
          String role = (data['STAFF_JOB_ROLE'] ?? '').toString().trim();

          if (name.isNotEmpty && isRoleMatch(role)) {
            uniqueStaff.add(name);
          }
        }
      } catch (_) {}

      staffList = uniqueStaff.toList()..sort();
      debugPrint("👥 [BM Settlement Report] Fetched ${staffList.length} staff members for region '$effectiveRegion' (role: '$effectiveRole'): $staffList");
    } catch (e) {
      debugPrint("❌ [BM Settlement Report] Error fetching staff list: $e");
      staffList = [];
    } finally {
      isStaffLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchStaffListByRegion(String regionId, [String? staffType]) async {
    await fetchStaffList(region: regionId, staffJobRole: staffType);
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
      String? effectiveRegion = regionId;
      if (effectiveRegion == null || effectiveRegion.isEmpty) {
        if (selectedRegionForSettlement != 'Region' &&
            selectedRegionForSettlement != 'All' &&
            selectedRegionForSettlement.isNotEmpty) {
          effectiveRegion = selectedRegionForSettlement;
        }
      }

      if (effectiveRegion != null &&
          effectiveRegion.isNotEmpty &&
          effectiveRegion != 'All' &&
          effectiveRegion != 'Region') {
        query = query.where('REGION', isEqualTo: effectiveRegion);
      } else {
        final prefs = await SharedPreferences.getInstance();
        final region = prefs.getString('region') ??  '';
        if (region.isNotEmpty && region != 'All' && region != 'Region') {
          query = query.where('REGION', isEqualTo: region);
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
      if (selectedStaffType != null &&
          selectedStaffType!.isNotEmpty &&
          selectedStaffType != 'Staff Type' &&
          selectedStaffType != 'Select Staff Type' &&
          selectedStaffType != 'All') {
        print(
            "Search Query Filter Staff Type Working....$selectedStaffType....");
        final lower = selectedStaffType!.toLowerCase().trim();
        if (lower == "executive" || lower == "sales executive") {
          query = query.where('STAFF_JOB_ROLE',
              whereIn: ['Sales Executive', 'Executive', 'sales executive', 'executive']);
        } else if (lower == "salesman" || lower == "sales man") {
          query = query.where('STAFF_JOB_ROLE',
              whereIn: ['Salesman', 'Sales Man', 'salesman', 'sales man']);
        } else if (lower == "driver") {
          query = query.where('STAFF_JOB_ROLE',
              whereIn: ['Driver', 'driver']);
        } else if (lower == "cashier") {
          query = query.where('STAFF_JOB_ROLE',
              whereIn: ['Cashier', 'cashier']);
        } else {
          query = query.where('STAFF_JOB_ROLE',
              isEqualTo: selectedStaffType);
        }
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
    final region = prefs.getString('region') ??  '';

    if (region.isNotEmpty && region != 'All' && region != 'Region') {
      query = query.where('REGION', isEqualTo: region);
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

  // --- Excel Export (Backend API Streamed Download) ---

  Future<void> downloadSettlementReportExcel([
    BuildContext? context,
    String? regionId,
  ]) async {
    if (_isDownloadingSettlementExcel) return;
    _isDownloadingSettlementExcel = true;
    _settlementExcelProgress = 0.0;
    notifyListeners();

    try {
      final Map<String, String> queryParams = {};

      void addIfPresent(String key, String? value,
          {List<String> placeholders = const []}) {
        if (value != null &&
            value.trim().isNotEmpty &&
            !placeholders.contains(value.trim())) {
          queryParams[key] = value.trim();
        }
      }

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

      if (effectiveRegionId == null ||
          effectiveRegionId.isEmpty ||
          effectiveRegionId == 'All' ||
          effectiveRegionId == 'Region') {
        final prefs = await SharedPreferences.getInstance();
        effectiveRegionId = prefs.getString('region') ?? '';
      }

      addIfPresent('region', effectiveRegionId,
          placeholders: ['All', 'Region']);
      addIfPresent('routeNo', selectedRouteNo,
          placeholders: ['All', 'Select Route', 'Route', 'Select Routes']);
      addIfPresent('staffJobRole', selectedStaffTypeForSettlement,
          placeholders: ['All', 'Staff Type']);
      addIfPresent('staffName', selectedStaff,
          placeholders: ['All', 'Staff', 'Select Staff']);

      if (startSettlementDate != null && endSettlementDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(startSettlementDate!);
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(endSettlementDate!);
      } else if (startSettlementDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(startSettlementDate!);
      } else if (endSettlementDate != null) {
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(endSettlementDate!);
      } else if (settlementFromDate.isNotEmpty && settlementToDate.isNotEmpty) {
        try {
          final fD = DateFormat('dd/MM/yyyy').parse(settlementFromDate);
          final tD = DateFormat('dd/MM/yyyy').parse(settlementToDate);
          queryParams['fromDate'] = DateFormat('yyyy-MM-dd').format(fD);
          queryParams['toDate'] = DateFormat('yyyy-MM-dd').format(tD);
        } catch (_) {
          queryParams['fromDate'] = settlementFromDate;
          queryParams['toDate'] = settlementToDate;
        }
      } else if (_filterDate != null && _filterDate!.isNotEmpty) {
        try {
          List<String> parts = _filterDate!.split('/');
          if (parts.length == 3) {
            final d = DateTime(
                int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
            queryParams['singleDate'] = DateFormat('yyyy-MM-dd').format(d);
          }
        } catch (_) {}
      }

      final querySearch = searchController.text.trim().isNotEmpty
          ? searchController.text.trim()
          : _searchQuery.trim();
      if (querySearch.isNotEmpty) {
        queryParams['searchText'] = querySearch;
      }

      queryParams['reportTitle'] = 'Cashier Settlement Report';

      final uri = Uri.parse(
              '$backendUrl/api/branch-manager/settlement-report/excel-direct')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for BM Settlement Report Excel: $uri");

      final client = http.Client();
      final request = http.Request('GET', uri);
      final streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        final errMsg =
            'BM Settlement Report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Excel download failed. Server unavailable"),
              backgroundColor: Colors.red,
            ),
          );
        }
        client.close();
        return;
      }

      final totalBytes = streamedResponse.contentLength ?? 0;
      final bytesList = <int>[];
      int receivedBytes = 0;

      await for (final chunk in streamedResponse.stream) {
        bytesList.addAll(chunk);
        receivedBytes += chunk.length;
        if (totalBytes > 0) {
          _settlementExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _settlementExcelProgress =
              (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      if (kIsWeb) {
        String fileName =
            "settlement_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

        final contentDisposition =
            streamedResponse.headers['content-disposition'];
        if (contentDisposition != null) {
          final match =
              RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
          if (match != null && match.group(1) != null) {
            fileName = match.group(1)!;
          }
        }

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);

        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content:
                  Text("Settlement Report Excel successfully downloaded!"),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      debugPrint('downloadSettlementReportExcel error: $e');
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isDownloadingSettlementExcel = false;
      notifyListeners();
    }
  }

  Future<void> generateExcel([BuildContext? context]) async {
    await downloadSettlementReportExcel(context);
  }
}
