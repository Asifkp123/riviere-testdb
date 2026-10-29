import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:riviere/utils/api_urls.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/html.dart' as html;

import '../../Cashier(Web)/models/credit_settlement_model.dart';

class CreditSettlementProviderBM with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  List<CreditSettlementModel> creditSettlements = [];
  List<CreditSettlementModel> filteredSettlements = [];
  bool isLoadingSettlements = false;
  bool _isDownloadingCreditSettlementExcel = false;
  bool get isDownloadingCreditSettlementExcel =>
      _isDownloadingCreditSettlementExcel;
  double _creditSettlementExcelProgress = 0.0;
  double get creditSettlementExcelProgress => _creditSettlementExcelProgress;

  final TextEditingController creditSearchController = TextEditingController();
  DateTime? filterStartDate;
  DateTime? filterEndDate;

  String selectedRouteNo = "";
  List<String> routeByRegionList = [];

  final List<String> staffTypeList = [
    'Salesman',
    'Executive',
    'Driver',
    'Cashier',
  ];
  String? selectedStaffType;

  // Staff Filter State
  List<String> staffList = [];
  String? selectedStaff;
  bool isStaffLoading = false;

  // Card Totals
  double totalCreditAmount = 0.0;
  double totalReceivedAmount = 0.0;
  double totalPendingAmount = 0.0;
  double todayCreditAmountOneDayBack = 0.0;
  double totalCreditAmountForStaff = 0.0;
  double excessAmountSub = 0.0;
  double dbExcessAmount = 0.0;

  // Pagination State
  final int _pageSize = 50;
  int _currentPage = 1;
  int _totalDocs = 0;
  bool _hasMoreData = true;
  final List<List<DocumentSnapshot>> _settlementPages = [];
  DocumentSnapshot? _lastDocument;

  int get currentPage => _currentPage;
  int get pageSize => _pageSize;
  int get itemsPerPage => _pageSize;
  int get totalDocs => _totalDocs;
  bool get hasMoreData => _hasMoreData;
  int get totalPages {
    if (_totalDocs <= 0) return 1;
    return (_totalDocs / _pageSize).ceil();
  }

  List<CreditSettlementModel> get paginatedSettlements => filteredSettlements;

  bool _isMatchingStaffType(String actualRole, String filterType) {
    final actual = actualRole.toLowerCase().trim();
    final target = filterType.toLowerCase().trim();
    if (target == 'salesman' || target == 'sales man') {
      return (actual == 'salesman' || actual == 'sales man') && !actual.contains('manager');
    } else if (target == 'executive' || target == 'sales executive') {
      return (actual == 'executive' || actual == 'sales executive') && !actual.contains('manager');
    } else if (target == 'driver') {
      return actual == 'driver' || actual.contains('driver');
    } else if (target == 'cashier') {
      return actual == 'cashier' && !actual.contains('head');
    }
    return actual == target;
  }

  void filterSettlements() {
    final searchText = creditSearchController.text.toLowerCase().trim();

    filteredSettlements = creditSettlements.where((e) {
      final cashierName = e.addedByName.toLowerCase();
      final salesmanName = e.salesmanName.toLowerCase();
      final routeNo = e.salesmanRoute.toLowerCase();
      final salesmanId = e.salesmanId.toLowerCase();

      final matchesName = searchText.isEmpty ||
          cashierName.contains(searchText) ||
          salesmanName.contains(searchText) ||
          routeNo.contains(searchText) ||
          salesmanId.contains(searchText);

      final matchesRoute = selectedRouteNo == "" ||
          selectedRouteNo.isEmpty ||
          selectedRouteNo == "Route" ||
          selectedRouteNo == "Select Route" ||
          selectedRouteNo == "All" ||
          e.salesmanRoute == selectedRouteNo;

      final matchesStaff = selectedStaff == null ||
          selectedStaff!.isEmpty ||
          selectedStaff == 'Staff' ||
          selectedStaff == 'Select Staff' ||
          selectedStaff == 'All' ||
          e.salesmanName.toLowerCase() == selectedStaff!.toLowerCase();

      final matchesStaffType = selectedStaffType == null ||
          selectedStaffType!.isEmpty ||
          selectedStaffType == 'Staff Type' ||
          selectedStaffType == 'Select Staff Type' ||
          selectedStaffType == 'All' ||
          _isMatchingStaffType(e.staffType, selectedStaffType!);

      DateTime dateOnly = DateTime(
        e.addedByDate.year,
        e.addedByDate.month,
        e.addedByDate.day,
      );

      DateTime? startDate = filterStartDate != null
          ? DateTime(filterStartDate!.year, filterStartDate!.month,
              filterStartDate!.day)
          : null;

      DateTime? endDate = filterEndDate != null
          ? DateTime(
              filterEndDate!.year, filterEndDate!.month, filterEndDate!.day)
          : null;

      bool matchesDateRange =
          (startDate == null || !dateOnly.isBefore(startDate)) &&
              (endDate == null || !dateOnly.isAfter(endDate));

      return matchesName && matchesRoute && matchesStaff && matchesStaffType && matchesDateRange;
    }).toList();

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
      filterSettlements();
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
    filterSettlements();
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
    filterSettlements();
    notifyListeners();
  }

  void setFilterFromDate(DateTime? date) {
    filterStartDate = date;
    filterSettlements();
    notifyListeners();
  }

  void setFilterToDate(DateTime? date) {
    filterEndDate = date;
    filterSettlements();
    notifyListeners();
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
      String savedRegion = prefs.getString('region') ?? '';

      String effectiveRegion = (region != null && region.isNotEmpty && region != 'All' && region != 'Region')
          ? region
          : savedRegion;

      debugPrint("🔍 [BM Credit Settlement] fetchStaffList called -> Region: '$effectiveRegion' (savedRegion: '$savedRegion'), JobRole: '$effectiveRole'");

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

      // 2. Fetch distinct staff names from CREDIT_SETTLEMENT
      try {
        Query settlementQuery = db.collection('CREDIT_SETTLEMENT');
        if (savedRegion.isNotEmpty && savedRegion != 'All' && savedRegion != 'Region') {
          settlementQuery = settlementQuery.where('STAFF_REGION', isEqualTo: savedRegion);
        } else if (effectiveRegion.isNotEmpty && effectiveRegion != 'All' && effectiveRegion != 'Region') {
          settlementQuery = settlementQuery.where('STAFF_REGION', isEqualTo: effectiveRegion);
        }
        QuerySnapshot settlementSnapshot = await settlementQuery.limit(100).get();
        if (settlementSnapshot.docs.isEmpty) {
          if (savedRegion.isNotEmpty && savedRegion != 'All' && savedRegion != 'Region') {
            settlementSnapshot = await db.collection('CREDIT_SETTLEMENT').where('STAFF_REGION', isEqualTo: savedRegion).limit(100).get();
          } else if (effectiveRegion.isNotEmpty && effectiveRegion != 'All' && effectiveRegion != 'Region') {
            settlementSnapshot = await db.collection('CREDIT_SETTLEMENT').where('STAFF_REGION', isEqualTo: effectiveRegion).limit(100).get();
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
      debugPrint("👥 [BM Credit Settlement] Fetched ${staffList.length} staff members for region '$effectiveRegion' (role: '$effectiveRole'): $staffList");
    } catch (e) {
      debugPrint("❌ [BM Credit Settlement] Error fetching staff list: $e");
      staffList = [];
    } finally {
      isStaffLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchStaffListByRegion(String regionId, [String? staffType]) async {
    await fetchStaffList(region: regionId, staffJobRole: staffType);
  }

  Future<void> resetAndFetchPendingTaskProvider({String? userRegion}) async {
    creditSearchController.clear();
    filterStartDate = null;
    filterEndDate = null;
    selectedRouteNo = "";
    selectedStaffType = null;
    selectedStaff = null;
    staffList.clear();
    _currentPage = 1;
    creditSettlements.clear();
    filteredSettlements.clear();
    notifyListeners();

    String region = userRegion ?? '';
    if (region.isEmpty || region == 'All' || region == 'Region') {
      final prefs = await SharedPreferences.getInstance();
      region = prefs.getString('region') ?? '';
    }
    await setToRouteList(regionId: region);
    if (selectedStaffType != null && selectedStaffType!.isNotEmpty) {
      await fetchStaffList(region: region, staffJobRole: selectedStaffType);
    }
    await getCreditSettlementReport(region, role: 'BM');
  }
 
  void filterSettlementsForCredit() {
    final searchTerm = creditSearchController.text.toLowerCase().trim();

    if (searchTerm.isEmpty && filterStartDate == null) {
      filteredSettlements = List.from(creditSettlements);
    } else {
      filteredSettlements = creditSettlements.where((settlement) {
        bool matchesSearch = searchTerm.isEmpty ||
            settlement.salesmanName.toLowerCase().contains(searchTerm) ||
            settlement.salesmanRoute.toLowerCase().contains(searchTerm) ||
            settlement.salesmanId.toLowerCase().contains(searchTerm) ||
            settlement.addedByName.toLowerCase().contains(searchTerm);

        DateTime dateOnly = DateTime(
          settlement.addedByDate.year,
          settlement.addedByDate.month,
          settlement.addedByDate.day,
        );

        DateTime? startDate = filterStartDate != null
            ? DateTime(filterStartDate!.year, filterStartDate!.month,
                filterStartDate!.day)
            : null;

        DateTime? endDate = filterEndDate != null
            ? DateTime(
                filterEndDate!.year, filterEndDate!.month, filterEndDate!.day)
            : null;

        bool matchesDateRange =
            (startDate == null || !dateOnly.isBefore(startDate)) &&
                (endDate == null || !dateOnly.isAfter(endDate));

        return matchesSearch && matchesDateRange;
      }).toList();
    }

    _currentPage = 1;
    getCreditSettlementCardTotals();
    notifyListeners();
  }

  void setDateFilter(DateTime? start, DateTime? end) async {
    final prefs = await SharedPreferences.getInstance();
    final region = prefs.getString('region') ?? '';
    filterStartDate = start;
    filterEndDate = end;
    getCreditSettlementReport(region);
    filterSettlements();
  }

  void setDateFilterBM(DateTime? start, DateTime? end) async {
    final prefs = await SharedPreferences.getInstance();
    final region = prefs.getString('region') ?? '';
    filterStartDate = start;
    filterEndDate = end;
    getCreditSettlementReport(region, role: 'BM');
    filterSettlements();
  }

  void setDefaultTodayDateCredit() {
    final today = DateTime.now();
    filterStartDate = DateTime(today.year, today.month, today.day);
    filterEndDate = DateTime(today.year, today.month, today.day);
    notifyListeners();
  }

  void clearFilters() {
    creditSearchController.clear();
    filterStartDate = null;
    filterEndDate = null;
    selectedRouteNo = "";
    selectedStaffType = null;
    selectedStaff = null;
    staffList.clear();
    filterSettlements();
    getCreditSettlementCardTotals(
      fromDate: null,
      toDate: null,
    );
  }

  void clearFiltersBM([String? regionId]) async {
    creditSearchController.clear();
    filterStartDate = null;
    filterEndDate = null;
    selectedRouteNo = "";
    selectedStaffType = null;
    selectedStaff = null;
    staffList.clear();
    _currentPage = 1;
    final prefs = await SharedPreferences.getInstance();
    final region = (regionId != null && regionId.isNotEmpty && regionId != "Region" && regionId != "All")
        ? regionId
        : (prefs.getString('region') ?? '');
    await getCreditSettlementReport(region, role: 'BM');
    await getCreditSettlementCardTotalsBM(
      fromDate: null,
      toDate: null,
      regionId: region,
    );
    notifyListeners();
  }

  void clearFiltersForCredit() {
    creditSearchController.clear();
    filterStartDate = null;
    filterEndDate = null;
    selectedRouteNo = "";
    selectedStaffType = null;
    selectedStaff = null;
    staffList.clear();
    filteredSettlements = List.from(creditSettlements);
    _currentPage = 1;
    getCreditSettlementCardTotals(
      fromDate: null,
      toDate: null,
    );
    notifyListeners();
  }

  void clearFiltersForCreditBM([String? regionId]) async {
    creditSearchController.clear();
    filterStartDate = null;
    filterEndDate = null;
    selectedRouteNo = "";
    selectedStaffType = null;
    selectedStaff = null;
    staffList.clear();
    filteredSettlements = List.from(creditSettlements);
    _currentPage = 1;
    final prefs = await SharedPreferences.getInstance();
    final region = (regionId != null && regionId.isNotEmpty && regionId != "Region" && regionId != "All")
        ? regionId
        : (prefs.getString('region') ?? prefs.getString('regionId') ?? '');
    getCreditSettlementCardTotalsBM(
      fromDate: null,
      toDate: null,
      regionId: region,
    );
    notifyListeners();
  }

  void setSelectedRouteNo(String? routeNo, {String? regionId, bool fetchBaseData = false}) {
    if (routeNo == null ||
        routeNo.isEmpty ||
        routeNo == 'Route' ||
        routeNo == 'Select Route' ||
        routeNo == 'All') {
      selectedRouteNo = "";
    } else {
      selectedRouteNo = routeNo;
    }
    filterSettlements();
    notifyListeners();
    if (fetchBaseData) {
      fetchSettlements(isRefresh: true, regionId: regionId);
    }
  }

  Future<void> setToRouteList({String? regionId, String? regionNameFallback}) async {
    String userRegion = regionId ?? '';
    String regionName = regionNameFallback ?? '';
    if (userRegion.isEmpty || userRegion == 'All' || userRegion == 'Region') {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      userRegion = prefs.getString('region') ?? '';
      regionName = userRegion;
    }
    routeByRegionList = await getRouteNumbersByRegion(userRegion, regionNameFallback: regionName);
    notifyListeners();
  }

  Future<List<String>> getRouteNumbersByRegion(String regionId, {String? regionNameFallback}) async {
    try {
      Set<String> routes = {};
      if (regionId.isNotEmpty && regionId != 'All' && regionId != 'Region') {
        final QuerySnapshot querySnapshot = await db
            .collection("ROUTES")
            .where("REGION_ID", isEqualTo: regionId)
            .get();

        for (var doc in querySnapshot.docs) {
          String routeNo = doc['ROUTE_NO']?.toString() ?? "";
          if (routeNo.isNotEmpty) routes.add(routeNo);
        }
      }

      if (routes.isEmpty && (regionId.isNotEmpty || (regionNameFallback != null && regionNameFallback.isNotEmpty))) {
        String targetName = (regionNameFallback != null && regionNameFallback.isNotEmpty) ? regionNameFallback : regionId;
        final QuerySnapshot querySnapshot = await db
            .collection("ROUTES")
            .where("REGION", isEqualTo: targetName)
            .get();

        for (var doc in querySnapshot.docs) {
          String routeNo = doc['ROUTE_NO']?.toString() ?? "";
          if (routeNo.isNotEmpty) routes.add(routeNo);
        }
      }

      return routes.toList()..sort();
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    }
  }

  CreditSettlementModel _parseDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

    DateTime parsedAddedByDate;
    final rawDate = data['ADDED_BY_DATE'] ?? data['ADDED_DATE'];
    if (rawDate is Timestamp) {
      parsedAddedByDate = rawDate.toDate();
    } else if (rawDate is String && rawDate.isNotEmpty) {
      try {
        parsedAddedByDate = formatter.parse(rawDate);
      } catch (_) {
        parsedAddedByDate = DateTime.now();
      }
    } else {
      parsedAddedByDate = DateTime.now();
    }

    return CreditSettlementModel(
      id: doc.id,
      salesmanId: data['STAFF_ID'] ?? '',
      settlementDate: data['SETTLEMENT_DATE'] != null
          ? (data['SETTLEMENT_DATE'] is Timestamp
              ? (data['SETTLEMENT_DATE'] as Timestamp).toDate()
              : DateTime.tryParse(data['SETTLEMENT_DATE'].toString()) ?? DateTime.now())
          : DateTime.now(),
      totalCredit: (data['TOTAL_CREDIT'] ?? data['CREDIT_AMOUNT'] ?? 0.0).toDouble(),
      receivedAmount: (data['RECEIVED_AMOUNT'] ?? 0.0).toDouble(),
      pendingAmount: (data['PENDING_AMOUNT'] ?? 0.0).toDouble(),
      addedByDate: parsedAddedByDate,
      addedByName: data['ADDED_BY_NAME'] ?? data['CASHIER'] ?? '',
      employeeId: data['EMPLOYEE_ID'] ?? '',
      cashierId: data['CASHIER_ID'] ?? '',
      cashierPhone: data['CASHIER_PHONE'] ?? '',
      region: data['REGION'] ?? '',
      regionId: data['REGION_ID'] ?? '',
      salesmanName: data['STAFF_NAME'] ?? '',
      salesmanRoute: data['STAFF_ROUTE'] ?? data['ROUTE_NUMBER'] ?? '',
      staffType: data['STAFF_JOB_ROLE'] ?? '',
      excessAmount: (data['EXCESS_AMOUNT'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Query _buildBaseQuery({
    String? regionId,
    String? regionField,
    String? routeField,
  }) {
    Query query = db.collection('CREDIT_SETTLEMENT').where('TYPE', isEqualTo: "SETTLED");

    // 1. Region Filter
    if (regionId != null &&
        regionId.isNotEmpty &&
        regionId != 'All' &&
        regionId != 'Region') {
      final String field = regionField ?? ((int.tryParse(regionId) != null) ? 'REGION_ID' : 'REGION');
      query = query.where(field, isEqualTo: regionId);
    }

    // 2. Route Filter
    if (selectedRouteNo.isNotEmpty &&
        selectedRouteNo != 'Route' &&
        selectedRouteNo != 'Select Route' &&
        selectedRouteNo != 'All') {
      final String rField = routeField ?? 'ROUTE_NUMBER';
      query = query.where(rField, isEqualTo: selectedRouteNo);
    }

    // 3. Staff Filter
    if (selectedStaff != null &&
        selectedStaff!.isNotEmpty &&
        selectedStaff != 'Staff' &&
        selectedStaff != 'Select Staff' &&
        selectedStaff != 'All') {
      query = query.where('STAFF_NAME', isEqualTo: selectedStaff);
    }

    // 4. Staff Type Filter
    if (selectedStaffType != null &&
        selectedStaffType!.isNotEmpty &&
        selectedStaffType != 'Staff Type' &&
        selectedStaffType != 'Select Staff Type' &&
        selectedStaffType != 'All') {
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
        query = query.where('STAFF_JOB_ROLE', isEqualTo: selectedStaffType);
      }
    }

    // 5. Date Filter
    if (filterStartDate != null && filterEndDate != null) {
      DateTime start = DateTime(
        filterStartDate!.year,
        filterStartDate!.month,
        filterStartDate!.day,
      );
      DateTime end = DateTime(
        filterEndDate!.year,
        filterEndDate!.month,
        filterEndDate!.day,
        23,
        59,
        59,
        999,
      );
      query = query
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(end));
    } else if (filterStartDate != null) {
      DateTime start = DateTime(
        filterStartDate!.year,
        filterStartDate!.month,
        filterStartDate!.day,
      );
      query = query.where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(start));
    } else if (filterEndDate != null) {
      DateTime end = DateTime(
        filterEndDate!.year,
        filterEndDate!.month,
        filterEndDate!.day,
        23,
        59,
        59,
        999,
      );
      query = query.where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(end));
    }

    return query;
  }

  Future<void> fetchSettlements({
    bool isRefresh = false,
    int? pageNumber,
    String? regionId,
    String? role = 'BM',
  }) async {
    if (isLoadingSettlements) return;
    isLoadingSettlements = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      String regionName = prefs.getString('region') ?? '';
      String effectiveRegion = (regionId != null && regionId.isNotEmpty && regionId != 'All' && regionId != 'Region')
          ? regionId
          : (regionName.isNotEmpty ? regionName : '');

      if (effectiveRegion.isEmpty || effectiveRegion == 'All' || effectiveRegion == 'Region') {
        effectiveRegion = regionName;
      }

      if (isRefresh) {
        _currentPage = 1;
        _settlementPages.clear();
        _lastDocument = null;
        _hasMoreData = true;
      }

      // 1. Check if page is already cached
      if (pageNumber != null && pageNumber <= _settlementPages.length && pageNumber >= 1) {
        _currentPage = pageNumber;
        final pageDocs = _settlementPages[pageNumber - 1];
        _lastDocument = pageDocs.isNotEmpty ? pageDocs.last : null;
        _hasMoreData = pageNumber < totalPages;
        _processFetchedDocs(pageDocs);
        isLoadingSettlements = false;
        notifyListeners();
        return;
      }

      // 2. Build Base Query with primary REGION / REGION_ID
      final String primaryRegionField = (int.tryParse(effectiveRegion) != null) ? 'REGION_ID' : 'REGION';
      Query baseQuery = _buildBaseQuery(regionId: effectiveRegion, regionField: primaryRegionField);

      // 3. On refresh, fetch total count via Firestore count() aggregation
      if (isRefresh) {
        try {
          AggregateQuerySnapshot countSnap = await baseQuery.count().get();
          _totalDocs = countSnap.count ?? 0;

          // If 0 documents found with REGION_ID, try fallback with REGION (name/id)
          if (_totalDocs == 0 && effectiveRegion.isNotEmpty && effectiveRegion != 'All') {
            String fallbackRegion = regionName.isNotEmpty ? regionName : effectiveRegion;
            Query fallbackQuery = _buildBaseQuery(regionId: fallbackRegion, regionField: 'REGION');
            AggregateQuerySnapshot fbCount = await fallbackQuery.count().get();
            if ((fbCount.count ?? 0) > 0) {
              _totalDocs = fbCount.count ?? 0;
              baseQuery = fallbackQuery;
            }
          }

          // If 0 documents found and route is selected, try fallback with ROUTE_NUMBER field
          if (_totalDocs == 0 &&
              selectedRouteNo.isNotEmpty &&
              selectedRouteNo != 'Route' &&
              selectedRouteNo != 'Select Route' &&
              selectedRouteNo != 'All') {
            Query routeFallbackQuery = _buildBaseQuery(
              regionId: effectiveRegion,
              regionField: 'REGION_ID',
              routeField: 'ROUTE_NUMBER',
            );
            AggregateQuerySnapshot rfCount = await routeFallbackQuery.count().get();
            if ((rfCount.count ?? 0) > 0) {
              _totalDocs = rfCount.count ?? 0;
              baseQuery = routeFallbackQuery;
            }
          }
        } catch (e) {
          print("Error counting credit settlements: $e");
          _totalDocs = 0;
        }
      }

      // 4. Determine target page
      int targetPage = pageNumber ?? (_settlementPages.length + 1);

      // 5. Fetch required pages incrementally
      while (_settlementPages.length < targetPage && _hasMoreData) {
        Query pageQuery = baseQuery.orderBy('ADDED_BY_DATE', descending: true).limit(_pageSize);
        if (_lastDocument != null) {
          pageQuery = pageQuery.startAfterDocument(_lastDocument!);
        }

        QuerySnapshot snap = await pageQuery.get();

        // If empty on first attempt of first page, try fallback with REGION field or ROUTE_NUMBER field
        if (snap.docs.isEmpty && _settlementPages.isEmpty) {
          if (effectiveRegion.isNotEmpty && effectiveRegion != 'All') {
            String fallbackRegion = regionName.isNotEmpty ? regionName : effectiveRegion;
            Query fallbackBaseQuery = _buildBaseQuery(regionId: fallbackRegion, regionField: 'REGION');
            Query fallbackPageQuery = fallbackBaseQuery.orderBy('ADDED_BY_DATE', descending: true).limit(_pageSize);
            QuerySnapshot fallbackSnap = await fallbackPageQuery.get();
            if (fallbackSnap.docs.isNotEmpty) {
              baseQuery = fallbackBaseQuery;
              snap = fallbackSnap;
              try {
                AggregateQuerySnapshot countSnap = await fallbackBaseQuery.count().get();
                _totalDocs = countSnap.count ?? 0;
              } catch (_) {}
            }
          }

          if (snap.docs.isEmpty &&
              selectedRouteNo.isNotEmpty &&
              selectedRouteNo != 'Route' &&
              selectedRouteNo != 'Select Route' &&
              selectedRouteNo != 'All') {
            Query routeFallbackBaseQuery = _buildBaseQuery(
              regionId: effectiveRegion,
              regionField: 'REGION_ID',
              routeField: 'ROUTE_NUMBER',
            );
            Query routeFallbackPageQuery = routeFallbackBaseQuery.orderBy('ADDED_BY_DATE', descending: true).limit(_pageSize);
            QuerySnapshot routeFallbackSnap = await routeFallbackPageQuery.get();
            if (routeFallbackSnap.docs.isNotEmpty) {
              baseQuery = routeFallbackBaseQuery;
              snap = routeFallbackSnap;
              try {
                AggregateQuerySnapshot countSnap = await routeFallbackBaseQuery.count().get();
                _totalDocs = countSnap.count ?? 0;
              } catch (_) {}
            }
          }
        }

        if (snap.docs.isEmpty) {
          _hasMoreData = false;
          break;
        }

        _lastDocument = snap.docs.last;
        _settlementPages.add(snap.docs);
        if (snap.docs.length < _pageSize) {
          _hasMoreData = false;
        }
      }

      if (_settlementPages.isEmpty) {
        creditSettlements = [];
        filteredSettlements = [];
        _currentPage = 1;
        _hasMoreData = false;
      } else {
        _currentPage = min(targetPage, _settlementPages.length);
        final currentDocs = _settlementPages[_currentPage - 1];
        _processFetchedDocs(currentDocs);
        _hasMoreData = _currentPage < totalPages;
      }

      // Calculate totals
      if (role == "BM") {
        await getCreditSettlementCardTotalsBM(
          fromDate: filterStartDate,
          toDate: filterEndDate,
          regionId: effectiveRegion,
        );
      } else {
        await getCreditSettlementCardTotals(
          fromDate: filterStartDate,
          toDate: filterEndDate,
        );
      }
    } catch (e, stack) {
      print('Error in fetchSettlements: $e');
      print('Stack: $stack');
      creditSettlements = [];
      filteredSettlements = [];
    } finally {
      isLoadingSettlements = false;
      notifyListeners();
    }
  }

  void _processFetchedDocs(List<DocumentSnapshot> docs) {
    creditSettlements = docs.map((doc) => _parseDocument(doc)).toList();
    filterSettlements();
  }

  Future<void> setPage(int page, {String? regionId}) async {
    if (page < 1 || page > totalPages || page == _currentPage || isLoadingSettlements) return;
    await fetchSettlements(pageNumber: page, regionId: regionId);
  }

  Future<void> nextPage({String? regionId}) async {
    if (_currentPage < totalPages && !isLoadingSettlements) {
      await setPage(_currentPage + 1, regionId: regionId);
    }
  }

  Future<void> prevPage({String? regionId}) async {
    if (_currentPage > 1 && !isLoadingSettlements) {
      await setPage(_currentPage - 1, regionId: regionId);
    }
  }

  Future<void> getCreditSettlementReport(String regionId, {String? role}) async {
    await fetchSettlements(isRefresh: true, regionId: regionId, role: role);
  }

  Future<void> getSelectedStaffCreditSettlementReport(String staffId) async {
    try {
      isLoadingSettlements = true;
      notifyListeners();

      final snapshot = await db
          .collection('CREDIT_SETTLEMENT')
          .where('STAFF_ID', isEqualTo: staffId)
          .where('TYPE', isEqualTo: "SETTLED")
          .orderBy('ADDED_BY_DATE', descending: true)
          .limit(50)
          .get();

      creditSettlements = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return CreditSettlementModel(
          id: doc.id,
          salesmanId: data['STAFF_ID'] ?? staffId,
          settlementDate: data['SETTLEMENT_DATE'] != null
              ? (data['SETTLEMENT_DATE'] as Timestamp).toDate()
              : DateTime.now(),
          totalCredit: (data['TOTAL_CREDIT'] ?? 0.0).toDouble(),
          receivedAmount: (data['RECEIVED_AMOUNT'] ?? 0.0).toDouble(),
          pendingAmount: (data['PENDING_AMOUNT'] ?? 0.0).toDouble(),
          addedByDate: data['ADDED_BY_DATE'] != null
              ? (data['ADDED_BY_DATE'] is Timestamp
                  ? (data['ADDED_BY_DATE'] as Timestamp).toDate()
                  : DateTime.tryParse(data['ADDED_BY_DATE'].toString()) ??
                      DateTime.now())
              : DateTime.now(),
          addedByName: data['ADDED_BY_NAME'] ?? '',
          employeeId: data['EMPLOYEE_ID'] ?? '',
          cashierId: data['CASHIER_ID'] ?? '',
          cashierPhone: data['CASHIER_PHONE'] ?? '',
          region: data['REGION'] ?? '',
          regionId: data['REGION_ID'] ?? '',
          salesmanName: data['STAFF_NAME'] ?? '',
          salesmanRoute: data['STAFF_ROUTE'] ?? '',
          staffType: data['STAFF_JOB_ROLE'] ?? '',
          excessAmount: (data['EXCESS_AMOUNT'] as num?)?.toDouble() ?? 0.0,
        );
      }).toList();

      filteredSettlements = List.from(creditSettlements);
      await getCreditSettlementCardTotals();

      notifyListeners();
    } catch (e) {
      print('Error fetching credit settlements: $e');
      creditSettlements = [];
      filteredSettlements = [];
    } finally {
      isLoadingSettlements = false;
      notifyListeners();
    }
  }

  void calculateTotals() {
    totalCreditAmount = 0.0;
    totalReceivedAmount = 0.0;
    totalPendingAmount = 0.0;

    for (var settlement in filteredSettlements) {
      totalCreditAmount += settlement.totalCredit;
      totalReceivedAmount += settlement.receivedAmount;
      totalPendingAmount += settlement.pendingAmount;
    }
    notifyListeners();
  }

  Future<void> getCreditSettlementCardTotals({
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cashierId = prefs.getString('userId') ?? "Unknown";

      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      // Card 1 & Today Credit
      Query creditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      // Card 2 (Amount Paid)
      Query settledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      // Today Credit — one day before selected start date
      Query todayCreditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      Query cashierSettlementQuery = db
          .collection("CASHIER_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      // Card 3 Balance
      Query balanceCreditQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      Query balanceSettledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      Query balanceCashierQuery = db
          .collection("CASHIER_SETTLEMENT")
          .where('CASHIER_ID', isEqualTo: cashierId);

      if (selectedRouteNo.isNotEmpty &&
          selectedRouteNo != 'Route' &&
          selectedRouteNo != 'Select Route' &&
          selectedRouteNo != 'All') {
        creditQuery = creditQuery.where('STAFF_ROUTE', isEqualTo: selectedRouteNo);
        settledQuery = settledQuery.where('STAFF_ROUTE', isEqualTo: selectedRouteNo);
        todayCreditQuery =
            todayCreditQuery.where('STAFF_ROUTE', isEqualTo: selectedRouteNo);
        balanceCreditQuery =
            balanceCreditQuery.where('STAFF_ROUTE', isEqualTo: selectedRouteNo);
        balanceSettledQuery =
            balanceSettledQuery.where('STAFF_ROUTE', isEqualTo: selectedRouteNo);
      }

      if (selectedStaff != null &&
          selectedStaff!.isNotEmpty &&
          selectedStaff != 'Staff' &&
          selectedStaff != 'Select Staff' &&
          selectedStaff != 'All') {
        creditQuery = creditQuery.where('STAFF_NAME', isEqualTo: selectedStaff);
        settledQuery = settledQuery.where('STAFF_NAME', isEqualTo: selectedStaff);
        todayCreditQuery =
            todayCreditQuery.where('STAFF_NAME', isEqualTo: selectedStaff);
        balanceCreditQuery =
            balanceCreditQuery.where('STAFF_NAME', isEqualTo: selectedStaff);
        balanceSettledQuery =
            balanceSettledQuery.where('STAFF_NAME', isEqualTo: selectedStaff);
      }

      if (fromDate != null && toDate != null) {
        DateTime start = DateTime(fromDate.year, fromDate.month, fromDate.day);
        DateTime end =
            DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);

        DateTime prevDayEnd =
            DateTime(start.year, start.month, start.day - 1, 23, 59, 59);
        String prevDayEndStr = formatter.format(prevDayEnd);

        String startStr = formatter.format(start);
        String endStr = formatter.format(end);

        creditQuery = creditQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        settledQuery = settledQuery
            .where('ADDED_BY_DATE',
                isGreaterThanOrEqualTo: Timestamp.fromDate(start))
            .where('ADDED_BY_DATE',
                isLessThanOrEqualTo: Timestamp.fromDate(end));

        todayCreditQuery = todayCreditQuery
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: prevDayEndStr);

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

        String uaeTodayDateStr =
            "${uaeDate.year}-${uaeDate.month.toString().padLeft(2, '0')}-${uaeDate.day.toString().padLeft(2, '0')}";

        String startDateStr =
            "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')}";

        final isToday = startDateStr == uaeTodayDateStr;

        if (isToday) {
          balanceCreditQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('CASHIER_ID', isEqualTo: cashierId);

          balanceSettledQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('CASHIER_ID', isEqualTo: cashierId)
              .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

          balanceCashierQuery = db
              .collection("CASHIER_SETTLEMENT")
              .where('CASHIER_ID', isEqualTo: cashierId);
        } else {
          balanceCreditQuery = balanceCreditQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

          balanceSettledQuery = balanceSettledQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

          balanceCashierQuery = balanceCashierQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);
        }
      }

      final results = await Future.wait([
        creditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        settledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(),
        todayCreditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        cashierSettlementQuery.aggregate(sum('CREDIT_SETTLEMENT_AMOUNT')).get(),
        balanceCreditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        balanceSettledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(),
        balanceCashierQuery.aggregate(sum('CREDIT_SETTLEMENT_AMOUNT')).get(),
      ]);

      final totalCreditQuerySnap = results[0] as AggregateQuerySnapshot;
      final totalCashQuerySnap = results[1] as AggregateQuerySnapshot;
      final totalTodayCreditQuerySnap = results[2] as AggregateQuerySnapshot;
      final totalCashierSettlementQuerySnap =
          results[3] as AggregateQuerySnapshot;

      final balanceCreditResult = results[4] as AggregateQuerySnapshot;
      final balanceSettledResult = results[5] as AggregateQuerySnapshot;
      final balanceCashierResult = results[6] as AggregateQuerySnapshot;

      double fetchedCreditAmt =
          totalCreditQuerySnap.getSum('CREDIT_AMOUNT') ?? 0;
      double totalSettleAmount =
          totalCashQuerySnap.getSum('RECEIVED_AMOUNT') ?? 0;
      double fetchedTodayCredit =
          totalTodayCreditQuerySnap.getSum('CREDIT_AMOUNT') ?? 0;
      double cashierSettlementAmt =
          totalCashierSettlementQuerySnap.getSum('CREDIT_SETTLEMENT_AMOUNT') ??
              0;

      double balanceCreditAmt =
          balanceCreditResult.getSum('CREDIT_AMOUNT') ?? 0;
      double balanceSettledAmt =
          balanceSettledResult.getSum('RECEIVED_AMOUNT') ?? 0;
      double balanceCashierAmt =
          balanceCashierResult.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0;

      totalCreditAmount = fetchedCreditAmt;
      totalReceivedAmount = totalSettleAmount + cashierSettlementAmt;
      totalPendingAmount = (balanceCreditAmt -
              balanceSettledAmt -
              balanceCashierAmt)
          .clamp(0, double.infinity);

      todayCreditAmountOneDayBack = fetchedTodayCredit;

      notifyListeners();
    } catch (e, stack) {
      print('Error in getCreditSettlementCardTotals: $e');
      print('STACK: $stack');
      totalCreditAmount = 0.0;
      totalReceivedAmount = 0.0;
      totalPendingAmount = 0.0;
      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;
      todayCreditAmountOneDayBack = 0;
      dbExcessAmount = 0;
      notifyListeners();
    }
  }

    Future<void> getCreditSettlementCardTotalsBM({
    DateTime? fromDate,
    DateTime? toDate,
    String? regionId,
  }) async {
    try {
      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;

      final prefs = await SharedPreferences.getInstance();
      final region = (regionId != null && regionId.isNotEmpty && regionId != "Region" && regionId != "All")
          ? regionId
          : (prefs.getString('regionId') ?? prefs.getString('region') ?? '');

      final bool isId = int.tryParse(region) != null;
      List<String> bmIds = prefs.getStringList('bmRegionIds') ?? [];
      List<String> bmNames = prefs.getStringList('bmRegionNames') ?? [];
      String resolvedRegionId = isId ? region : '';
      String resolvedRegionName = !isId ? region : '';
      if (isId) {
        int idx = bmIds.indexOf(region);
        if (idx != -1 && idx < bmNames.length) {
          resolvedRegionName = bmNames[idx];
        }
      } else {
        int idx = bmNames.indexOf(region);
        if (idx != -1 && idx < bmIds.length) {
          resolvedRegionId = bmIds[idx];
        }
      }

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      Query creditQuery = db.collection("CREDIT_SETTLEMENT");
      Query settledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('TYPE', isEqualTo: "SETTLED");
      Query todayCreditQuery = db.collection("CREDIT_SETTLEMENT");
      Query cashierSettlementQuery = db.collection("CASHIER_SETTLEMENT");
      Query balanceCreditQuery = db.collection("CREDIT_SETTLEMENT");
      Query balanceSettledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('TYPE', isEqualTo: "SETTLED");
      Query balanceCashierQuery = db.collection("CASHIER_SETTLEMENT");

      // Region Filter
      if (resolvedRegionId.isNotEmpty) {
        creditQuery = creditQuery.where('REGION_ID', isEqualTo: resolvedRegionId);
        settledQuery = settledQuery.where('REGION_ID', isEqualTo: resolvedRegionId);
        todayCreditQuery = todayCreditQuery.where('REGION_ID', isEqualTo: resolvedRegionId);
        cashierSettlementQuery = cashierSettlementQuery.where('REGION_ID', isEqualTo: resolvedRegionId);
        balanceCreditQuery = balanceCreditQuery.where('REGION_ID', isEqualTo: resolvedRegionId);
        balanceSettledQuery = balanceSettledQuery.where('REGION_ID', isEqualTo: resolvedRegionId);
        balanceCashierQuery = balanceCashierQuery.where('REGION_ID', isEqualTo: resolvedRegionId);
      } else if (resolvedRegionName.isNotEmpty) {
        creditQuery = creditQuery.where('REGION', isEqualTo: resolvedRegionName);
        settledQuery = settledQuery.where('REGION', isEqualTo: resolvedRegionName);
        todayCreditQuery = todayCreditQuery.where('REGION', isEqualTo: resolvedRegionName);
        cashierSettlementQuery = cashierSettlementQuery.where('REGION', isEqualTo: resolvedRegionName);
        balanceCreditQuery = balanceCreditQuery.where('REGION', isEqualTo: resolvedRegionName);
        balanceSettledQuery = balanceSettledQuery.where('REGION', isEqualTo: resolvedRegionName);
        balanceCashierQuery = balanceCashierQuery.where('REGION', isEqualTo: resolvedRegionName);
      }

      // Route Filter (using ROUTE_NUMBER which exists on 100% of docs)
      if (selectedRouteNo.isNotEmpty &&
          selectedRouteNo != 'Route' &&
          selectedRouteNo != 'Select Route' &&
          selectedRouteNo != 'All') {
        creditQuery = creditQuery.where('ROUTE_NUMBER', isEqualTo: selectedRouteNo);
        settledQuery = settledQuery.where('ROUTE_NUMBER', isEqualTo: selectedRouteNo);
        todayCreditQuery = todayCreditQuery.where('ROUTE_NUMBER', isEqualTo: selectedRouteNo);
        cashierSettlementQuery = cashierSettlementQuery.where('ROUTE_NUMBER', isEqualTo: selectedRouteNo);
        balanceCreditQuery = balanceCreditQuery.where('ROUTE_NUMBER', isEqualTo: selectedRouteNo);
        balanceSettledQuery = balanceSettledQuery.where('ROUTE_NUMBER', isEqualTo: selectedRouteNo);
        balanceCashierQuery = balanceCashierQuery.where('ROUTE_NUMBER', isEqualTo: selectedRouteNo);
      }

      // Staff Filter
      if (selectedStaff != null &&
          selectedStaff!.isNotEmpty &&
          selectedStaff != 'Staff' &&
          selectedStaff != 'Select Staff' &&
          selectedStaff != 'All') {
        creditQuery = creditQuery.where('STAFF_NAME', isEqualTo: selectedStaff);
        settledQuery = settledQuery.where('STAFF_NAME', isEqualTo: selectedStaff);
        todayCreditQuery = todayCreditQuery.where('STAFF_NAME', isEqualTo: selectedStaff);
        balanceCreditQuery = balanceCreditQuery.where('STAFF_NAME', isEqualTo: selectedStaff);
        balanceSettledQuery = balanceSettledQuery.where('STAFF_NAME', isEqualTo: selectedStaff);
      }

      // Staff Type Filter
      if (selectedStaffType != null &&
          selectedStaffType!.isNotEmpty &&
          selectedStaffType != 'Staff Type' &&
          selectedStaffType != 'Select Staff Type' &&
          selectedStaffType != 'All') {
        final lower = selectedStaffType!.toLowerCase().trim();
        List<String> roles;
        if (lower == "executive" || lower == "sales executive") {
          roles = ['Sales Executive', 'Executive', 'sales executive', 'executive'];
        } else if (lower == "salesman" || lower == "sales man") {
          roles = ['Salesman', 'Sales Man', 'salesman', 'sales man'];
        } else if (lower == "driver") {
          roles = ['Driver', 'driver'];
        } else if (lower == "cashier") {
          roles = ['Cashier', 'cashier'];
        } else {
          roles = [selectedStaffType!];
        }
        creditQuery = creditQuery.where('STAFF_JOB_ROLE', whereIn: roles);
        settledQuery = settledQuery.where('STAFF_JOB_ROLE', whereIn: roles);
        todayCreditQuery = todayCreditQuery.where('STAFF_JOB_ROLE', whereIn: roles);
        balanceCreditQuery = balanceCreditQuery.where('STAFF_JOB_ROLE', whereIn: roles);
        balanceSettledQuery = balanceSettledQuery.where('STAFF_JOB_ROLE', whereIn: roles);
      }

      double fetchedCreditAmt = 0.0;
      double totalSettleAmount = 0.0;
      double fetchedTodayCredit = 0.0;
      double cashierSettlementAmt = 0.0;
      double balanceCreditAmt = 0.0;
      double balanceSettledAmt = 0.0;
      double balanceCashierAmt = 0.0;

      if (fromDate != null && toDate != null) {
        DateTime start = DateTime(fromDate.year, fromDate.month, fromDate.day);
        DateTime end = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999);
        DateTime prevDayEnd = DateTime(start.year, start.month, start.day - 1, 23, 59, 59, 999);

        String startStr = formatter.format(start);
        String endStr = formatter.format(end);
        String prevDayEndStr = formatter.format(prevDayEnd);

        // 1. Credit during range across both Timestamp and String documents
        final creditTsSnap = await creditQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(end))
            .aggregate(sum('CREDIT_AMOUNT'))
            .get()
            .then((s) => s.getSum('CREDIT_AMOUNT') ?? 0.0)
            .catchError((_) => 0.0);
        final creditStrSnap = await creditQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr)
            .aggregate(sum('CREDIT_AMOUNT'))
            .get()
            .then((s) => s.getSum('CREDIT_AMOUNT') ?? 0.0)
            .catchError((_) => 0.0);
        fetchedCreditAmt = creditTsSnap + creditStrSnap;

        // 2. Settled received amount during range
        totalSettleAmount = await _sumSettledReceivedAmount(settledQuery, start: start, end: end);

        // 3. Cashier settlement during range
        cashierSettlementAmt = await cashierSettlementQuery
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_DATE', isLessThanOrEqualTo: endStr)
            .aggregate(sum('CREDIT_SETTLEMENT_AMOUNT'))
            .get()
            .then((s) => s.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0.0)
            .catchError((_) => 0.0);

        // 4. Today Credit: credit prior to start (opening balance)
        final tcTs = await todayCreditQuery
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(prevDayEnd))
            .aggregate(sum('CREDIT_AMOUNT'))
            .get()
            .then((s) => s.getSum('CREDIT_AMOUNT') ?? 0.0)
            .catchError((_) => 0.0);
        final tcStr = await todayCreditQuery
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: prevDayEndStr)
            .aggregate(sum('CREDIT_AMOUNT'))
            .get()
            .then((s) => s.getSum('CREDIT_AMOUNT') ?? 0.0)
            .catchError((_) => 0.0);
        fetchedTodayCredit = tcTs + tcStr;

        // 5. Balance queries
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
          return Timestamp.fromMillisecondsSinceEpoch(uaeTime.millisecondsSinceEpoch);
        }

        Timestamp ts = getUAETimestamp();
        DateTime uaeDate = ts.toDate();
        String uaeTodayDateStr =
            "${uaeDate.year}-${uaeDate.month.toString().padLeft(2, '0')}-${uaeDate.day.toString().padLeft(2, '0')}";
        String startDateStr =
            "${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')}";

        final isToday = startDateStr == uaeTodayDateStr;

        if (isToday) {
          // Current outstanding balance (all-time)
          balanceCreditAmt = await balanceCreditQuery
              .aggregate(sum('CREDIT_AMOUNT'))
              .get()
              .then((s) => s.getSum('CREDIT_AMOUNT') ?? 0.0)
              .catchError((_) => 0.0);
          balanceSettledAmt = await _sumSettledReceivedAmount(balanceSettledQuery);
          balanceCashierAmt = await balanceCashierQuery
              .aggregate(sum('CREDIT_SETTLEMENT_AMOUNT'))
              .get()
              .then((s) => s.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0.0)
              .catchError((_) => 0.0);
        } else {
          balanceCreditAmt = fetchedCreditAmt;
          balanceSettledAmt = totalSettleAmount;
          balanceCashierAmt = cashierSettlementAmt;
        }
      } else {
        // No date filter - all-time totals
        fetchedCreditAmt = await creditQuery
            .aggregate(sum('CREDIT_AMOUNT'))
            .get()
            .then((s) => s.getSum('CREDIT_AMOUNT') ?? 0.0)
            .catchError((_) => 0.0);
        fetchedTodayCredit = fetchedCreditAmt;

        totalSettleAmount = await _sumSettledReceivedAmount(settledQuery);

        cashierSettlementAmt = await cashierSettlementQuery
            .aggregate(sum('CREDIT_SETTLEMENT_AMOUNT'))
            .get()
            .then((s) => s.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0.0)
            .catchError((_) => 0.0);

        balanceCreditAmt = fetchedCreditAmt;
        balanceSettledAmt = totalSettleAmount;
        balanceCashierAmt = cashierSettlementAmt;
      }

      totalCreditAmount = fetchedCreditAmt;
      totalReceivedAmount = totalSettleAmount + cashierSettlementAmt;
      totalPendingAmount = (balanceCreditAmt - balanceSettledAmt - balanceCashierAmt)
          .clamp(0, double.infinity);
      todayCreditAmountOneDayBack = fetchedTodayCredit;

      notifyListeners();
    } catch (e, stack) {
      print('Error in getCreditSettlementCardTotalsBM: $e');
      print('STACK: $stack');
      totalCreditAmount = 0.0;
      totalReceivedAmount = 0.0;
      totalPendingAmount = 0.0;
      totalCreditAmountForStaff = 0;
      excessAmountSub = 0;
      todayCreditAmountOneDayBack = 0;
      dbExcessAmount = 0;
      notifyListeners();
    }
  }

  Future<double> _sumSettledReceivedAmount(Query baseQuery, {DateTime? start, DateTime? end}) async {
    try {
      double total = 0.0;
      if (start != null && end != null) {
        final qTs = baseQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(end));
        final qStr = baseQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: DateFormat('yyyy-MM-dd HH:mm:ss').format(start))
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: DateFormat('yyyy-MM-dd HH:mm:ss').format(end));
        final snaps = await Future.wait([
          qTs.get().then<List<QueryDocumentSnapshot>>((s) => s.docs).catchError((_) => <QueryDocumentSnapshot>[]),
          qStr.get().then<List<QueryDocumentSnapshot>>((s) => s.docs).catchError((_) => <QueryDocumentSnapshot>[]),
        ]);
        final seen = <String>{};
        for (var doc in snaps[0]) {
          seen.add(doc.id);
          final data = doc.data() as Map<String, dynamic>;
          total += (data['RECEIVED_AMOUNT'] as num?)?.toDouble() ?? 0.0;
        }
        for (var doc in snaps[1]) {
          if (!seen.contains(doc.id)) {
            seen.add(doc.id);
            final data = doc.data() as Map<String, dynamic>;
            total += (data['RECEIVED_AMOUNT'] as num?)?.toDouble() ?? 0.0;
          }
        }
      } else {
        final snap = await baseQuery.get();
        for (var doc in snap.docs) {
          final data = doc.data() as Map<String, dynamic>;
          total += (data['RECEIVED_AMOUNT'] as num?)?.toDouble() ?? 0.0;
        }
      }
      return total;
    } catch (e) {
      debugPrint("Error summing settled received amount: $e");
      return 0.0;
    }
  }

  Future<void> downloadFilteredSettlementsAsPDF() async {
    final pdf = pw.Document();

    pdf.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4.landscape,
      build: (context) {
        return pw.Column(children: [
          pw.Text(
            'Credit Settlement Report',
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Text(
              filterStartDate != null
                  ? '${DateFormat('dd/MM/yyyy').format(filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(filterEndDate!)}'
                  : 'All Dates',
              style: const pw.TextStyle(fontSize: 12)),
          pw.SizedBox(height: 15),
          pw.Table(
            border: pw.TableBorder.all(),
            columnWidths: {
              0: const pw.FlexColumnWidth(0.8), // Sl No
              1: const pw.FlexColumnWidth(1.5), // Date
              2: const pw.FlexColumnWidth(1.2), // Time
              3: const pw.FlexColumnWidth(1.5), // Cashier
              4: const pw.FlexColumnWidth(0.8), // Route
              5: const pw.FlexColumnWidth(1.5), // Salesman
              6: const pw.FlexColumnWidth(1.2), // Staff Type
              7: const pw.FlexColumnWidth(1.8), // Credit Amount
              8: const pw.FlexColumnWidth(1.8), // Amount Paid
              9: const pw.FlexColumnWidth(1.8), // Credit Balance
            },
            children: [
              pw.TableRow(
                children: [
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Sl No',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Date',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Time',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Cashier',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Route',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Salesman',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Staff Type',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Credit Amount',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Amount Paid',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                  pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('Credit Balance',
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 8))),
                ],
              ),
              ...filteredSettlements.asMap().entries.map((entry) {
                int index = entry.key;
                var settlement = entry.value;
                return pw.TableRow(
                  children: [
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text('${index + 1}',
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(
                          DateFormat('dd/MM/yyyy')
                              .format(settlement.settlementDate),
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(
                          DateFormat('hh:mm a')
                              .format(settlement.settlementDate),
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.addedByName,
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.salesmanRoute,
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.salesmanName,
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(settlement.staffType,
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.totalCredit)} AED',
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.receivedAmount)} AED',
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                    pw.Container(
                      padding: const pw.EdgeInsets.all(2),
                      child: pw.Text(
                          '${NumberFormat("#,##0.00").format(settlement.pendingAmount)} AED',
                          style: const pw.TextStyle(fontSize: 7)),
                    ),
                  ],
                );
              }).toList(),
            ],
          ),
        ]);
      },
    ));

    try {
      final bytes = await pdf.save();
      if (kIsWeb) {
        final blob = html.Blob([bytes], 'application/pdf');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download",
              "CreditSettlement_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf")
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        await Printing.sharePdf(
            bytes: bytes, filename: 'CreditSettlement.pdf');
      }
    } catch (e) {
      print('Error generating PDF: $e');
    }
  }

  Future<void> downloadCreditSettlementReportExcel([
    BuildContext? context,
    String? regionId,
  ]) async {
    if (_isDownloadingCreditSettlementExcel) return;

    _isDownloadingCreditSettlementExcel = true;
    _creditSettlementExcelProgress = 0.0;
    notifyListeners();

    http.Client? client;

    try {
      final queryParams = <String, String>{};

      String effectiveRegion = (regionId != null &&
              regionId.isNotEmpty &&
              regionId != 'All' &&
              regionId != 'Region')
          ? regionId
          : '';

      if (effectiveRegion.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        effectiveRegion = prefs.getString('region') ?? '';
      }

      if (effectiveRegion.isNotEmpty &&
          effectiveRegion != 'All' &&
          effectiveRegion != 'Region') {
        queryParams['region'] = effectiveRegion;
        queryParams['regionId'] = effectiveRegion;
      }

      if (selectedRouteNo.isNotEmpty &&
          selectedRouteNo != 'All' &&
          selectedRouteNo != 'Route' &&
          selectedRouteNo != 'Select Route' &&
          selectedRouteNo != 'Select Routes') {
        queryParams['routeNo'] = selectedRouteNo;
      }

      if (selectedStaff != null &&
          selectedStaff!.isNotEmpty &&
          selectedStaff != 'All' &&
          selectedStaff != 'Staff' &&
          selectedStaff != 'Select Staff') {
        queryParams['staffName'] = selectedStaff!;
      }

      if (selectedStaffType != null &&
          selectedStaffType!.isNotEmpty &&
          selectedStaffType != 'All' &&
          selectedStaffType != 'Staff Type' &&
          selectedStaffType != 'Select Staff Type') {
        queryParams['staffJobRole'] = selectedStaffType!;
      }

      if (filterStartDate != null && filterEndDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(filterStartDate!);
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(filterEndDate!);
      } else if (filterStartDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(filterStartDate!);
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(filterStartDate!);
      } else if (filterEndDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(filterEndDate!);
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(filterEndDate!);
      }

      if (creditSearchController.text.trim().isNotEmpty) {
        queryParams['searchText'] = creditSearchController.text.trim();
      }

      queryParams['reportTitle'] = 'Credit Settlement Report';

      final uri = Uri.parse(
              '$backendUrl/api/branch-manager/credit-settlement-report/excel-direct')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for BM Credit Settlement Report Excel: $uri");

      client = http.Client();
      final request = http.Request('GET', uri);
      final streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        final errMsg =
            'BM Credit Settlement Report excel download failed: ${streamedResponse.statusCode}';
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
          _creditSettlementExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _creditSettlementExcelProgress =
              (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }

      final bytes = Uint8List.fromList(bytesList);
      if (kIsWeb) {
        String fileName =
            "credit_settlement_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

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
                  Text("Credit Settlement Report Excel successfully downloaded!"),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      debugPrint('downloadCreditSettlementReportExcel error: $e');
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      client?.close();
      _isDownloadingCreditSettlementExcel = false;
      notifyListeners();
    }
  }

  Future<void> downloadFilteredSettlementsAsExcel([
    BuildContext? context,
    String? regionId,
  ]) async {
    await downloadCreditSettlementReportExcel(context, regionId);
  }
}

typedef CreditSettlementProvider = CreditSettlementProviderBM;
