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
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;

import '../../Cashier(Web)/models/cashSettleMentModel.dart';

 
class SettlementReportProviderBM extends ChangeNotifier {
  SettlementReportProviderBM() {
    setDefaultTodayDate();
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;
  final CollectionReference _settlementReports =
      FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');

  void setDefaultTodayDate() {
    final today = DateTime.now();
    startSettlementDate = DateTime(today.year, today.month, today.day);
    endSettlementDate = DateTime(today.year, today.month, today.day);
    settlementFromDate = DateFormat('dd/MM/yyyy').format(startSettlementDate!);
    settlementToDate = DateFormat('dd/MM/yyyy').format(endSettlementDate!);
    notifyListeners();
  }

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
  List<CashierSettlement> _settlements = [];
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

  Future<void> resetAndFetchPendingTaskProvider({String? userRegion, String? userRegionId}) async {
    resetPendingFilters();
    setDefaultTodayDate();
    String region = userRegion ?? '';
    if (region.isEmpty || region == 'All' || region == 'Region') {
      final prefs = await SharedPreferences.getInstance();
      region = prefs.getString('region') ?? '';
    }
    await setToRouteList(userRegionId ?? region, region);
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
    _allSettlements.clear();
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

  Future<void> setToRouteList([String? regionId, String? regionName]) async {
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
    routeByRegionList = await getRouteNumbersByRegion(userRegion, regionName);
    notifyListeners();
  }

  Future<List<String>> getRouteNumbersByRegion(String regionIdentifier, [String? regionName]) async {
    try {
      QuerySnapshot querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionIdentifier)
          .get();

      if (querySnapshot.docs.isEmpty) {
        querySnapshot = await db
            .collection("ROUTES")
            .where("REGION_NAME", isEqualTo: regionIdentifier)
            .get();
      }

      if (querySnapshot.docs.isEmpty && regionName != null && regionName.isNotEmpty && regionName != regionIdentifier) {
        querySnapshot = await db
            .collection("ROUTES")
            .where("REGION_NAME", isEqualTo: regionName)
            .get();
      }

      if (querySnapshot.docs.isEmpty && regionName != null && regionName.isNotEmpty && regionName != regionIdentifier) {
        querySnapshot = await db
            .collection("ROUTES")
            .where("REGION_ID", isEqualTo: regionName)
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

  List<CashierSettlement> _allSettlements = [];

  void _processFetchedSettlements(List<DocumentSnapshot> docs) {
    _settlements.clear();
    _settlements.addAll(docs.map((doc) {
      return CashierSettlement.fromMap(
          doc.data() as Map<String, dynamic>, doc.id);
    }).toList());
    _allSettlements = List.from(_settlements);
  }

  void _applyClientSideSearch(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return;

    final source =
        _allSettlements.isNotEmpty ? _allSettlements : List<CashierSettlement>.from(_settlements);
    final filtered = source.where((s) {
      return s.cashier.toLowerCase().contains(q) ||
          s.salesman.toLowerCase().contains(q) ||
          s.staffName.toLowerCase().contains(q);
    }).toList();
    _settlements.clear();
    _settlements.addAll(filtered);
  }

  void applySearchFromController() {
    final q = searchController.text.trim();
    _searchQuery = q;
    if (_allSettlements.isNotEmpty) {
      _applyClientSideSearch(q);
      notifyListeners();
    } else {
      fetchSettlements(isRefresh: true);
    }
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

      final prefs = await SharedPreferences.getInstance();
      final savedRegion = prefs.getString('region') ?? '';
      final savedRegionId = prefs.getString('regionId') ?? '';

      // 1. Region Filter
      String? effectiveRegion = regionId;
      if (effectiveRegion == null || effectiveRegion.isEmpty) {
        if (selectedRegionForSettlement != 'Region' &&
            selectedRegionForSettlement != 'All' &&
            selectedRegionForSettlement.isNotEmpty) {
          effectiveRegion = selectedRegionForSettlement;
        }
      }

      // If effectiveRegion was passed as regionId matching savedRegionId, map it to region name
      if (effectiveRegion != null &&
          savedRegionId.isNotEmpty &&
          effectiveRegion == savedRegionId &&
          savedRegion.isNotEmpty) {
        effectiveRegion = savedRegion;
      }

      // Also check if effectiveRegion matches an id in bmRegionIds from SharedPreferences
      if (effectiveRegion != null && effectiveRegion.isNotEmpty) {
        final bmIds = prefs.getStringList('bmRegionIds') ?? [];
        final bmNames = prefs.getStringList('bmRegionNames') ?? [];
        int idx = bmIds.indexOf(effectiveRegion);
        if (idx != -1 && idx < bmNames.length && bmNames[idx].isNotEmpty) {
          effectiveRegion = bmNames[idx];
        }
      }

      if (effectiveRegion != null &&
          effectiveRegion.isNotEmpty &&
          effectiveRegion != 'All' &&
          effectiveRegion != 'Region') {
        query = query.where('REGION', isEqualTo: effectiveRegion);
      } else {
        if (savedRegion.isNotEmpty && savedRegion != 'All' && savedRegion != 'Region') {
          query = query.where('REGION', isEqualTo: savedRegion);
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
        String jobRole;
        if (lower == "executive" || lower == "sales executive") {
          jobRole = "Sales Executive";
        } else if (lower == "salesman" || lower == "sales man") {
          jobRole = "Salesman";
        } else if (lower == "driver") {
          jobRole = "Driver";
        } else if (lower == "cashier") {
          jobRole = "Cashier";
        } else {
          jobRole = selectedStaffType!;
        }
        query = query.where('STAFF_JOB_ROLE', isEqualTo: jobRole);
      }

      // 5. Date Filter (using 'yyyy-MM-dd HH:mm:ss' String format matching Firestore ADDED_DATE)
      bool hasDateFilter =
          startSettlementDate != null || endSettlementDate != null;

      if (hasDateFilter) {
        final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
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
                  isGreaterThanOrEqualTo: formatter.format(startDate))
              .where('ADDED_DATE',
                  isLessThanOrEqualTo: formatter.format(endDate));
        } else if (startSettlementDate != null) {
          DateTime startDate = DateTime(
            startSettlementDate!.year,
            startSettlementDate!.month,
            startSettlementDate!.day,
          );
          query = query.where('ADDED_DATE',
              isGreaterThanOrEqualTo: formatter.format(startDate));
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
              isLessThanOrEqualTo: formatter.format(endDate));
        }
      }

      // 6. Ordering & Pagination
      String currentSearch = searchController.text.trim().isNotEmpty
          ? searchController.text.trim()
          : _searchQuery.trim();
      bool isSearching = currentSearch.isNotEmpty;

      query = query.orderBy('ADDED_DATE', descending: true);
      if (isRefresh) {
        try {
          AggregateQuerySnapshot snapshotCount = await query.count().get();
          _totalDocs = snapshotCount.count ?? 0;
        } catch (e) {
          print("Error counting total docs: $e");
          _totalDocs = 0;
        }
      }

      if (!isSearching) {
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
        if (isSearching) {
          _settlements.clear();
        }
      } else {
        _lastDocument = snapshot.docs.last;

        if (!isSearching) {
          if (pageNumber == null || pageNumber > _settlementPages.length) {
            _settlementPages.add(snapshot.docs);
            _currentPageIndex = _settlementPages.length;
          }
        }

        _processFetchedSettlements(snapshot.docs);

        if (isSearching) {
          _applyClientSideSearch(currentSearch);
          _hasMoreData = false;
        } else {
          _hasMoreData = snapshot.docs.length == _pageSize &&
              _currentPageIndex < (totalDocs / pageSize).ceil();
        }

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

  // --- Excel Export (Backend API Streamed Download with Local Fallback) ---

  Future<void> exportSettlementsToExcel(
    List<CashierSettlement> list, {
    BuildContext? context,
    String? reportTitle,
  }) async {
    try {
      final xlsio.Workbook workbook = xlsio.Workbook();
      final xlsio.Worksheet sheet = workbook.worksheets[0];
      sheet.name = "Settlement Report";

      // ------------------ STYLES ------------------
      final xlsio.Style titleStyle = workbook.styles.add('bmTitleStyle');
      titleStyle.bold = true;
      titleStyle.fontSize = 16;
      titleStyle.fontColor = '#1F4E79';
      titleStyle.hAlign = xlsio.HAlignType.center;
      titleStyle.vAlign = xlsio.VAlignType.center;

      final xlsio.Style subTitleStyle = workbook.styles.add('bmSubTitleStyle');
      subTitleStyle.italic = true;
      subTitleStyle.bold = true;
      subTitleStyle.fontSize = 10;
      subTitleStyle.hAlign = xlsio.HAlignType.left;

      final xlsio.Style sectionHeaderStyle =
          workbook.styles.add('bmSectionHeaderStyle');
      sectionHeaderStyle.bold = true;
      sectionHeaderStyle.fontSize = 12;
      sectionHeaderStyle.backColor = '#D3D3D3';
      sectionHeaderStyle.hAlign = xlsio.HAlignType.left;
      sectionHeaderStyle.vAlign = xlsio.VAlignType.center;

      final xlsio.Style summaryHeaderStyle =
          workbook.styles.add('bmSummaryHeaderStyle');
      summaryHeaderStyle.bold = true;
      summaryHeaderStyle.fontSize = 11;
      summaryHeaderStyle.backColor = '#E6E6E6';
      summaryHeaderStyle.hAlign = xlsio.HAlignType.center;
      summaryHeaderStyle.vAlign = xlsio.VAlignType.center;

      final xlsio.Style tableHeaderStyle =
          workbook.styles.add('bmTableHeaderStyle');
      tableHeaderStyle.bold = true;
      tableHeaderStyle.fontSize = 11;
      tableHeaderStyle.backColor = '#D9E1F2';
      tableHeaderStyle.fontColor = '#1F4E79';
      tableHeaderStyle.hAlign = xlsio.HAlignType.center;
      tableHeaderStyle.vAlign = xlsio.VAlignType.center;
      tableHeaderStyle.wrapText = true;
      tableHeaderStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

      final xlsio.Style dataStyle = workbook.styles.add('bmDataStyle');
      dataStyle.fontSize = 10;
      dataStyle.hAlign = xlsio.HAlignType.center;
      dataStyle.vAlign = xlsio.VAlignType.center;
      dataStyle.borders.all.lineStyle = xlsio.LineStyle.thin;
      dataStyle.wrapText = true;

      final xlsio.Style dataLeftStyle = workbook.styles.add('bmDataLeftStyle');
      dataLeftStyle.fontSize = 10;
      dataLeftStyle.hAlign = xlsio.HAlignType.left;
      dataLeftStyle.vAlign = xlsio.VAlignType.center;
      dataLeftStyle.borders.all.lineStyle = xlsio.LineStyle.thin;
      dataLeftStyle.wrapText = true;

      final xlsio.Style dataRightStyle =
          workbook.styles.add('bmDataRightStyle');
      dataRightStyle.fontSize = 10;
      dataRightStyle.hAlign = xlsio.HAlignType.right;
      dataRightStyle.vAlign = xlsio.VAlignType.center;
      dataRightStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

      final xlsio.Style totalStyle = workbook.styles.add('bmTotalStyle');
      totalStyle.bold = true;
      totalStyle.fontSize = 11;
      totalStyle.backColor = '#D9E1F2';
      totalStyle.fontColor = '#1F4E79';
      totalStyle.hAlign = xlsio.HAlignType.center;
      totalStyle.vAlign = xlsio.VAlignType.center;
      totalStyle.borders.all.lineStyle = xlsio.LineStyle.thin;

      // ------------------ TITLE ------------------
      sheet.getRangeByIndex(1, 1, 1, 23).merge();
      sheet.getRangeByIndex(1, 1).setText(reportTitle ?? 'Cashier Settlement Report');
      sheet.getRangeByIndex(1, 1).cellStyle = titleStyle;
      sheet.setRowHeightInPixels(1, 35);

      final now = DateTime.now();
      sheet.getRangeByIndex(2, 1, 2, 23).merge();
      sheet.getRangeByIndex(2, 1).setText(
          'Generated Date: ${DateFormat('dd-MM-yyyy hh:mm a').format(now)}');
      sheet.getRangeByIndex(2, 1).cellStyle = subTitleStyle;
      sheet.setRowHeightInPixels(2, 22);

      // ------------------ SUMMARY SECTION ------------------
      sheet.getRangeByIndex(4, 1, 4, 2).merge();
      sheet.getRangeByIndex(4, 1).setText('SUMMARY');
      sheet.getRangeByIndex(4, 1).cellStyle = sectionHeaderStyle;

      sheet.getRangeByIndex(5, 1).setText('Description');
      sheet.getRangeByIndex(5, 1).cellStyle = summaryHeaderStyle;
      sheet.getRangeByIndex(5, 2).setText('Amount (AED)');
      sheet.getRangeByIndex(5, 2).cellStyle = summaryHeaderStyle;

      double totalSalesByCard = 0.0;
      double totalCorporateCustomer = 0.0;
      double totalSalesByCash = 0.0;
      double totalSalesAmount = 0.0;
      double totalReceivedAmount = 0.0;
      double totalSalesByCoupon = 0.0;
      double totalCredit = 0.0;
      double totalExcess = 0.0;
      double totalDepositReturned = 0.0;
      double totalShortage = 0.0;

      for (var item in list) {
        totalSalesByCard += item.salesByCard;
        totalCorporateCustomer += item.salesByCredit;
        totalSalesByCash += item.salesByCash;
        totalSalesAmount += item.totalSalesAmount;
        totalReceivedAmount += item.cashReceived;
        totalSalesByCoupon += (item.salesByCouponAmount?.toDouble() ?? 0.0);
        totalCredit += item.credit;
        totalExcess += item.excessAmount;
        totalDepositReturned += (item.depositReturnedAmount?.toDouble() ?? 0.0);
        totalShortage += (item.shortageAmount?.toDouble() ?? 0.0);
      }

      final summaryData = [
        ['Total Sales by Card', totalSalesByCard],
        ['Total Corporate Customer', totalCorporateCustomer],
        ['Total Sales by Cash', totalSalesByCash],
        ['Total Sales Amount', totalSalesAmount],
        ['Total Received Amount', totalReceivedAmount],
        ['Total Sales by Coupon', totalSalesByCoupon],
        ['Credit Amount', totalCredit],
        ['Excess Amount', totalExcess],
        ['Total Deposit Returned', totalDepositReturned],
        ['Total Shortage', totalShortage],
      ];

      int curRow = 6;
      for (var row in summaryData) {
        sheet.getRangeByIndex(curRow, 1).setText(row[0] as String);
        sheet.getRangeByIndex(curRow, 1).cellStyle = dataLeftStyle;
        sheet.getRangeByIndex(curRow, 2).setNumber((row[1] as num).toDouble());
        sheet.getRangeByIndex(curRow, 2).numberFormat = '#,##0.00';
        sheet.getRangeByIndex(curRow, 2).cellStyle = dataRightStyle;
        curRow++;
      }

      curRow += 2; // Spacing

      // ------------------ DETAILED RECORDS HEADER ------------------
      sheet.getRangeByIndex(curRow, 1, curRow, 23).merge();
      sheet.getRangeByIndex(curRow, 1).setText('DETAILED RECORDS');
      sheet.getRangeByIndex(curRow, 1).cellStyle = sectionHeaderStyle;
      sheet.setRowHeightInPixels(curRow, 28);
      curRow++;

      final headers = [
        'Sl No',
        'Date',
        'Time',
        'Route',
        'Cashier',
        'Staff',
        'Sales by Card',
        'Corporate Customer',
        'Sales by Cash',
        'Total Sales Amount',
        'Total Received Amount',
        'Sales by Coupon',
        'Sales By Credit',
        'Bottle Loss',
        'Deposit Return',
        'Coupon Book Sale',
        'Shortage',
        'Credit',
        'Credit Party',
        'Excess Amount',
        'Excess Deducted',
        'Total Online',
        'Total Online Amount',
      ];

      for (int i = 0; i < headers.length; i++) {
        sheet.getRangeByIndex(curRow, i + 1).setText(headers[i]);
        sheet.getRangeByIndex(curRow, i + 1).cellStyle = tableHeaderStyle;
      }
      sheet.setRowHeightInPixels(curRow, 30);
      curRow++;

      int slNo = 1;
      for (var item in list) {
        sheet.getRangeByIndex(curRow, 1).setNumber(slNo.toDouble());
        sheet.getRangeByIndex(curRow, 1).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 2).setText(DateFormat('dd-MM-yyyy').format(item.addedDate));
        sheet.getRangeByIndex(curRow, 2).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 3).setText(item.addedTime);
        sheet.getRangeByIndex(curRow, 3).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 4).setText(item.routeNumber.join(', '));
        sheet.getRangeByIndex(curRow, 4).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 5).setText(item.cashier);
        sheet.getRangeByIndex(curRow, 5).cellStyle = dataLeftStyle;

        sheet.getRangeByIndex(curRow, 6).setText(item.salesman.isNotEmpty ? item.salesman : item.staffName);
        sheet.getRangeByIndex(curRow, 6).cellStyle = dataLeftStyle;

        sheet.getRangeByIndex(curRow, 7).setText('${item.salesByCard.toStringAsFixed(2)} (${item.salesByCardCount.toInt()})');
        sheet.getRangeByIndex(curRow, 7).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 8).setText('${item.salesByCredit.toStringAsFixed(2)} (${item.salesByCreditCount.toInt()})');
        sheet.getRangeByIndex(curRow, 8).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 9).setText('${item.salesByCash.toStringAsFixed(2)} (${item.salesByCashCount.toInt()})');
        sheet.getRangeByIndex(curRow, 9).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 10).setNumber(item.totalSalesAmount);
        sheet.getRangeByIndex(curRow, 10).numberFormat = '#,##0.00';
        sheet.getRangeByIndex(curRow, 10).cellStyle = dataRightStyle;

        sheet.getRangeByIndex(curRow, 11).setNumber(item.cashReceived);
        sheet.getRangeByIndex(curRow, 11).numberFormat = '#,##0.00';
        sheet.getRangeByIndex(curRow, 11).cellStyle = dataRightStyle;

        sheet.getRangeByIndex(curRow, 12).setText('${(item.salesByCouponAmount?.toDouble() ?? 0.0).toStringAsFixed(2)} (${(item.salesByCouponCount?.toInt() ?? 0)})');
        sheet.getRangeByIndex(curRow, 12).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 13).setText('${item.salesByCredit.toStringAsFixed(2)} (${item.salesByCreditCount.toInt()})');
        sheet.getRangeByIndex(curRow, 13).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 14).setText('${item.penalty.toStringAsFixed(2)} (${item.PenaltyCount.toInt()})');
        sheet.getRangeByIndex(curRow, 14).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 15).setText('${(item.depositReturnedAmount?.toDouble() ?? 0.0).toStringAsFixed(2)} (${(item.depositReturnedCount?.toInt() ?? 0)})');
        sheet.getRangeByIndex(curRow, 15).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 16).setText('${(item.couponBookSaleAmount?.toDouble() ?? 0.0).toStringAsFixed(2)} (${(item.couponBookSaleCount?.toInt() ?? 0)})');
        sheet.getRangeByIndex(curRow, 16).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 17).setText('${(item.shortageAmount?.toDouble() ?? 0.0).toStringAsFixed(2)} (${(item.shortageCount?.toInt() ?? 0)})');
        sheet.getRangeByIndex(curRow, 17).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 18).setNumber(item.credit);
        sheet.getRangeByIndex(curRow, 18).numberFormat = '#,##0.00';
        sheet.getRangeByIndex(curRow, 18).cellStyle = dataRightStyle;

        sheet.getRangeByIndex(curRow, 19).setText(item.cashier);
        sheet.getRangeByIndex(curRow, 19).cellStyle = dataLeftStyle;

        sheet.getRangeByIndex(curRow, 20).setNumber(item.excessAmount);
        sheet.getRangeByIndex(curRow, 20).numberFormat = '#,##0.00';
        sheet.getRangeByIndex(curRow, 20).cellStyle = dataRightStyle;

        sheet.getRangeByIndex(curRow, 21).setNumber(item.shortageTakenFromExcess);
        sheet.getRangeByIndex(curRow, 21).numberFormat = '#,##0.00';
        sheet.getRangeByIndex(curRow, 21).cellStyle = dataRightStyle;

        sheet.getRangeByIndex(curRow, 22).setNumber(item.salesByOnlineCount);
        sheet.getRangeByIndex(curRow, 22).numberFormat = '#,##0';
        sheet.getRangeByIndex(curRow, 22).cellStyle = dataStyle;

        sheet.getRangeByIndex(curRow, 23).setNumber(item.salesByOnline);
        sheet.getRangeByIndex(curRow, 23).numberFormat = '#,##0.00';
        sheet.getRangeByIndex(curRow, 23).cellStyle = dataRightStyle;

        sheet.setRowHeightInPixels(curRow, 24);
        curRow++;
        slNo++;
      }

      // TOTAL ROW
      sheet.getRangeByIndex(curRow, 1, curRow, 6).merge();
      sheet.getRangeByIndex(curRow, 1).setText('TOTAL');
      sheet.getRangeByIndex(curRow, 1).cellStyle = totalStyle;
      for (int c = 1; c <= 6; c++) {
        sheet.getRangeByIndex(curRow, c).cellStyle = totalStyle;
      }

      sheet.getRangeByIndex(curRow, 7).setText('${totalSalesByCard.toStringAsFixed(2)}');
      sheet.getRangeByIndex(curRow, 7).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 8).setText('${totalCorporateCustomer.toStringAsFixed(2)}');
      sheet.getRangeByIndex(curRow, 8).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 9).setText('${totalSalesByCash.toStringAsFixed(2)}');
      sheet.getRangeByIndex(curRow, 9).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 10).setNumber(totalSalesAmount);
      sheet.getRangeByIndex(curRow, 10).numberFormat = '#,##0.00';
      sheet.getRangeByIndex(curRow, 10).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 11).setNumber(totalReceivedAmount);
      sheet.getRangeByIndex(curRow, 11).numberFormat = '#,##0.00';
      sheet.getRangeByIndex(curRow, 11).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 12).setText('${totalSalesByCoupon.toStringAsFixed(2)}');
      sheet.getRangeByIndex(curRow, 12).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 13).setText('${totalCorporateCustomer.toStringAsFixed(2)}');
      sheet.getRangeByIndex(curRow, 13).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 14).setText('');
      sheet.getRangeByIndex(curRow, 14).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 15).setText('${totalDepositReturned.toStringAsFixed(2)}');
      sheet.getRangeByIndex(curRow, 15).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 16).setText('');
      sheet.getRangeByIndex(curRow, 16).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 17).setText('${totalShortage.toStringAsFixed(2)}');
      sheet.getRangeByIndex(curRow, 17).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 18).setNumber(totalCredit);
      sheet.getRangeByIndex(curRow, 18).numberFormat = '#,##0.00';
      sheet.getRangeByIndex(curRow, 18).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 19).setText('');
      sheet.getRangeByIndex(curRow, 19).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 20).setNumber(totalExcess);
      sheet.getRangeByIndex(curRow, 20).numberFormat = '#,##0.00';
      sheet.getRangeByIndex(curRow, 20).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 21).setText('');
      sheet.getRangeByIndex(curRow, 21).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 22).setText('');
      sheet.getRangeByIndex(curRow, 22).cellStyle = totalStyle;

      sheet.getRangeByIndex(curRow, 23).setText('');
      sheet.getRangeByIndex(curRow, 23).cellStyle = totalStyle;

      sheet.setRowHeightInPixels(curRow, 26);

      // Auto-fit columns
      for (int c = 1; c <= 23; c++) {
        sheet.autoFitColumn(c);
      }

      final List<int> bytes = workbook.saveAsStream();
      workbook.dispose();

      String fileName =
          "settlement_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

      if (kIsWeb) {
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
              content: Text("Settlement Report Excel successfully downloaded!"),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      debugPrint("Error exporting local settlement excel: $e");
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error generating Excel: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> downloadSettlementReportExcel([
    BuildContext? context,
    String? regionId,
    String? regionName,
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

      final prefs = await SharedPreferences.getInstance();
      final bmIds = prefs.getStringList('bmRegionIds') ?? [];
      final bmNames = prefs.getStringList('bmRegionNames') ?? [];

      String? effectiveRegionId = regionId;
      String? effectiveRegionName = regionName;

      // 1. If effectiveRegionId was passed as a name, resolve it to an ID
      if (effectiveRegionId != null &&
          effectiveRegionId.isNotEmpty &&
          effectiveRegionId != 'All' &&
          effectiveRegionId != 'Region') {
        int nameIdx = bmNames.indexWhere(
            (n) => n.trim().toLowerCase() == effectiveRegionId!.trim().toLowerCase());
        if (nameIdx != -1 && nameIdx < bmIds.length && bmIds[nameIdx].trim().isNotEmpty) {
          effectiveRegionName ??= bmNames[nameIdx];
          effectiveRegionId = bmIds[nameIdx].trim();
        } else {
          for (var r in regionsListForFM) {
            if (r.regionName.trim().toLowerCase() ==
                effectiveRegionId!.trim().toLowerCase()) {
              effectiveRegionName ??= r.regionName;
              effectiveRegionId = r.regionId.trim();
              break;
            }
          }
        }
      }

      // 2. If effectiveRegionId is empty or placeholder, try to resolve using effectiveRegionName
      if ((effectiveRegionId == null ||
              effectiveRegionId.isEmpty ||
              effectiveRegionId == 'All' ||
              effectiveRegionId == 'Region') &&
          effectiveRegionName != null &&
          effectiveRegionName.isNotEmpty &&
          effectiveRegionName != 'All' &&
          effectiveRegionName != 'Region') {
        int nameIdx = bmNames.indexWhere(
            (n) => n.trim().toLowerCase() == effectiveRegionName!.trim().toLowerCase());
        if (nameIdx != -1 && nameIdx < bmIds.length && bmIds[nameIdx].trim().isNotEmpty) {
          effectiveRegionId = bmIds[nameIdx].trim();
        } else {
          for (var r in regionsListForFM) {
            if (r.regionName.trim().toLowerCase() ==
                effectiveRegionName!.trim().toLowerCase()) {
              effectiveRegionId = r.regionId.trim();
              break;
            }
          }
        }
      }

      // 3. If effectiveRegionId is still empty, check selectedRegionForSettlement
      if (effectiveRegionId == null ||
          effectiveRegionId.isEmpty ||
          effectiveRegionId == 'All' ||
          effectiveRegionId == 'Region') {
        if (selectedRegionForSettlement != 'Region' &&
            selectedRegionForSettlement != 'All' &&
            selectedRegionForSettlement.isNotEmpty) {
          for (var r in regionsListForFM) {
            if (r.regionName.trim().toLowerCase() ==
                selectedRegionForSettlement.trim().toLowerCase()) {
              effectiveRegionId = r.regionId.trim();
              break;
            }
          }
          if (effectiveRegionId == null || effectiveRegionId.isEmpty) {
            int nameIdx = bmNames.indexWhere((n) =>
                n.trim().toLowerCase() == selectedRegionForSettlement.trim().toLowerCase());
            if (nameIdx != -1 && nameIdx < bmIds.length) {
              effectiveRegionId = bmIds[nameIdx].trim();
            }
          }
        }
      }

      // 4. If still empty, check saved regionId in SharedPreferences
      if (effectiveRegionId == null ||
          effectiveRegionId.isEmpty ||
          effectiveRegionId == 'All' ||
          effectiveRegionId == 'Region') {
        final savedId = prefs.getString('regionId') ?? '';
        if (savedId.isNotEmpty && savedId != 'All' && savedId != 'Region') {
          effectiveRegionId = savedId.trim();
        } else if (bmIds.isNotEmpty) {
          effectiveRegionId = bmIds.first.trim();
        }
      }

      // 5. If effectiveRegionId contains non-digits, attempt Firestore REGIONS lookup
      if (effectiveRegionId != null &&
          effectiveRegionId.isNotEmpty &&
          effectiveRegionId != 'All' &&
          effectiveRegionId != 'Region' &&
          int.tryParse(effectiveRegionId) == null) {
        try {
          final regSnap = await db
              .collection('REGIONS')
              .where('REGION_NAME', isEqualTo: effectiveRegionId)
              .limit(1)
              .get();
          if (regSnap.docs.isNotEmpty) {
            effectiveRegionId = regSnap.docs.first.id;
          }
        } catch (_) {}
      }

      addIfPresent('regionId', effectiveRegionId,
          placeholders: ['All', 'Region']);
      addIfPresent('region', effectiveRegionId,
          placeholders: ['All', 'Region']);
      addIfPresent('routeNo', selectedRouteNo,
          placeholders: ['All', 'Select Route', 'Route', 'Select Routes']);

      String? effectiveStaffRole = selectedStaffType;
      if (effectiveStaffRole != null && effectiveStaffRole.isNotEmpty) {
        final lower = effectiveStaffRole.toLowerCase().trim();
        if (lower == "executive" || lower == "sales executive") {
          effectiveStaffRole = "Sales Executive";
        } else if (lower == "salesman" || lower == "sales man") {
          effectiveStaffRole = "Salesman";
        } else if (lower == "driver") {
          effectiveStaffRole = "Driver";
        } else if (lower == "cashier") {
          effectiveStaffRole = "Cashier";
        }
      }
      addIfPresent('staffJobRole', effectiveStaffRole,
          placeholders: ['All', 'Staff Type', 'Select Staff Type']);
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
      bool downloaded = false;

      try {
        final request = http.Request('GET', uri);
        final streamedResponse = await client.send(request);

        if (streamedResponse.statusCode == 200) {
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

          final bytes = Uint8List.fromList(bytesList);
          // If backend returned actual data (more than empty workbook skeleton ~8KB) or local settlements is empty
          if (bytes.length > 8000 || _settlements.isEmpty) {
            if (kIsWeb) {
              String fileName =
                  "settlement_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

              final contentDisposition =
                  streamedResponse.headers['content-disposition'];
              if (contentDisposition != null) {
                final match = RegExp(r'filename="?([^"]+)"?')
                    .firstMatch(contentDisposition);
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
                    content: Text(
                        "Settlement Report Excel successfully downloaded!"),
                    duration: Duration(seconds: 3),
                  ),
                );
              }
              downloaded = true;
            }
          }
        }
      } catch (e) {
        debugPrint("API excel fetch failed, checking fallback: $e");
      } finally {
        client.close();
      }

      // If backend returned an empty skeleton or failed, but we have settlements in the UI, export locally!
      if (!downloaded) {
        if (_settlements.isNotEmpty) {
          debugPrint(
              "Falling back to local Excel generation with ${_settlements.length} visible settlements");
          await exportSettlementsToExcel(_settlements, context: context);
        } else {
          if (context != null && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("No settlement records found for selected filters"),
                duration: Duration(seconds: 3),
              ),
            );
          }
        }
      }
    } catch (e) {
      debugPrint('downloadSettlementReportExcel error: $e');
      if (_settlements.isNotEmpty) {
        await exportSettlementsToExcel(_settlements, context: context);
      } else if (context != null && context.mounted) {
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
