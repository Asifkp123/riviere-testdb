import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:excel/excel.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

import '../../../Services/firestore_logger.dart';
import '../../Head Cashier/model/StaffNameModel.dart';
import '../models/cashSettleMentModel.dart';

class CashierSettlementProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final CollectionReference _settlementReports =
      FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');
  var outputDateFormat = DateFormat('dd-MM-yyyy');
  var outputMonthFormat = DateFormat('MMMM yyyy');

  String loadingArrowDirection = '';

  List<CashierSettlement> _settlements = [];

  /// Holds the full unfiltered page for client-side search
  List<CashierSettlement> _allSettlements = [];

  bool _isLoading = false;
  bool _hasMoreData = true;
  DocumentSnapshot? _lastDocument;
  final int _pageSize = 15;
  int _currentPageIndex = 1;
  int _totalDocs = 0;
  String _searchQuery = '';
  String? _filterDate;
  String? _filterCashier;
  List<List<DocumentSnapshot>> _settlementPages = [];

  List<CashierSettlement> get settlements => _settlements;
  bool get isLoading => _isLoading;
  bool get hasMoreData => _hasMoreData;
  int get currentPageIndex => _currentPageIndex;
  int get pageSize => _pageSize;
  int get totalDocs => _totalDocs;

  /// True when the user has typed a search query.
  /// During search: pagination is meaningless — hide it.
  bool get isSearchActive => _searchQuery.trim().isNotEmpty;

  /// Number of results currently shown (useful during search).
  int get filteredCount => _settlements.length;

  // ---------------------------------------------------------------------------
  // Total doc count (for pagination display)
  // ---------------------------------------------------------------------------
  Future<void> fetchTotalDocCount({required String from}) async {
    Query query = _settlementReports;
    String? userRegionId;
    if (from == "head") {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      userRegionId = prefs.getString('staffRegionId');
    } else {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      userRegionId = prefs.getString('regionId');
    }

    if (userRegionId != null && userRegionId.isNotEmpty) {
      query = query.where('REGION_ID', isEqualTo: userRegionId);
    }

    if (filterSelectedStaffType != null && filterSelectedStaffType!.isNotEmpty) {
      if (filterSelectedStaffType == "Cashier") {
        if (selectedStaffId != null && selectedStaffId!.isNotEmpty) {
          query = query.where('CASHIER_ID', isEqualTo: selectedStaffId);
        }
      } else {
        query = query.where('STAFF_JOB_ROLE', isEqualTo: filterSelectedStaffType);
        if (selectedStaffId != null && selectedStaffId!.isNotEmpty) {
          query = query.where('STAFF_ID', isEqualTo: selectedStaffId);
        }
      }
    }

    if (startSettlementDate != null && endSettlementDate != null) {
      try {
        DateTime day = startSettlementDate ?? DateTime.now();
        DateTime end = endSettlementDate ?? DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate =
            DateTime(end.year, end.month, end.day, 23, 59, 59, 999);
        Timestamp startTimestamp = Timestamp.fromDate(firstDate);
        Timestamp endTimestamp = Timestamp.fromDate(endDate);
        final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
        String startStr = formatter.format(firstDate);
        String endStr = formatter.format(endDate);
        query = query
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_DATE', isLessThanOrEqualTo: endStr);
      } catch (e) {
        print("Error parsing filterDate: $e");
      }
    }

    if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
      query = query.where('ROUTE_NUMBER', arrayContains: _selectedRouteNo);
    }

    AggregateQuerySnapshot snapshot = await query.count().get();
    _totalDocs = snapshot.count ?? 0;
    print("Total docs: $_totalDocs");
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Internal helper: map Firestore docs → _settlements list
  // ---------------------------------------------------------------------------
  void _processFetchedSettlements(List<DocumentSnapshot> docs) {
    _settlements.clear();
    _settlements.addAll(docs.map((doc) {
      return CashierSettlement.fromMap(
          doc.data() as Map<String, dynamic>, doc.id);
    }).toList());
  }

  // ---------------------------------------------------------------------------
  // Client-side search filter
  // Filters _allSettlements by cashier name OR salesman name (case-insensitive,
  // partial match). Called after Firestore fetch when _searchQuery is non-empty.
  // ---------------------------------------------------------------------------
  void _applyClientSideSearch() {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return;

    final source =
        _allSettlements.isNotEmpty ? _allSettlements : List<CashierSettlement>.from(_settlements);
    _settlements = source.where((s) {
      return s.cashier.toLowerCase().contains(q) ||
          s.salesman.toLowerCase().contains(q);
    }).toList();
  }
  void setDefaultTodayDate() {
    final today = DateTime.now();
    startSettlementDate = DateTime(today.year, today.month, today.day);
    endSettlementDate = DateTime(today.year, today.month, today.day);
  }
  // ---------------------------------------------------------------------------
  // Main fetch method
  // ---------------------------------------------------------------------------
  Future<void> fetchSettlements(
      {bool isRefresh = false, int? pageNumber, required String from}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSettlements',
      customTag: from,
    );
    if (_isLoading) {
      session.end();
      return;
    }
    print(
        "Fetching settlements, isRefresh: $isRefresh, pageNumber: $pageNumber");

    _isLoading = true;
    notifyListeners();

    if (isRefresh) {
      print("Refreshing: Clearing settlements and resetting pagination");
      _settlements.clear();
      _allSettlements.clear();
      _settlementPages.clear();
      _lastDocument = null;
      _hasMoreData = true;
      _currentPageIndex = 1;
    }

    // Return cached page (only when not searching)
    if (_searchQuery.trim().isEmpty &&
        pageNumber != null &&
        pageNumber <= _settlementPages.length) {
      print("Using cached page: $pageNumber");
      _currentPageIndex = pageNumber;
      _lastDocument = _settlementPages[pageNumber - 1].isNotEmpty
          ? _settlementPages[pageNumber - 1].last
          : null;
      _hasMoreData = pageNumber < (totalDocs / pageSize).ceil();
      _processFetchedSettlements(_settlementPages[pageNumber - 1]);
      _allSettlements = List.from(_settlements);
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      Query query = _settlementReports;

      String? userRegionId;
      if (from == "head") {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        userRegionId = prefs.getString('staffRegionId');
      } else {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        userRegionId = prefs.getString('regionId');
      }

      // 1. Region filter
      if (userRegionId != null && userRegionId.isNotEmpty) {
        query = query.where('REGION_ID', isEqualTo: userRegionId);
      }

      // 2. Route filter
      if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
        query = query.where('ROUTE_NUMBER', arrayContains: _selectedRouteNo);
      }

      // 3. Staff type / ID filter
      if (filterSelectedStaffType != null &&
          filterSelectedStaffType!.isNotEmpty) {
        if (filterSelectedStaffType == "Cashier") {
          if (selectedStaffId != null && selectedStaffId!.isNotEmpty) {
            query = query.where('CASHIER_ID', isEqualTo: selectedStaffId);
          }
        } else {
          query = query.where('STAFF_JOB_ROLE',
              isEqualTo: filterSelectedStaffType);
          if (selectedStaffId != null && selectedStaffId!.isNotEmpty) {
            query = query.where('STAFF_ID', isEqualTo: selectedStaffId);
          }
        }
      }

      // 4. Date filter
      bool hasDateFilter =
          startSettlementDate != null && endSettlementDate != null;
      if (hasDateFilter) {
        DateTime startDate = DateTime(
          startSettlementDate!.year,
          startSettlementDate!.month,
          startSettlementDate!.day,
        );
        DateTime endDate = DateTime(
          endSettlementDate!.year,
          endSettlementDate!.month,
          endSettlementDate!.day,
          23, 59, 59, 999,
        );
        final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
        query = query
            .where('ADDED_DATE', isGreaterThanOrEqualTo: formatter.format(startDate))
            .where('ADDED_DATE', isLessThanOrEqualTo: formatter.format(endDate));
      }

      bool hasSearchQuery = _searchQuery.trim().isNotEmpty;

      // 5. Ordering — only add orderBy when NOT searching.
      //    orderBy('ADDED_DATE') + where('REGION_ID') requires a composite
      //    Firestore index. Skipping it during search avoids that requirement
      //    since we do client-side filtering anyway.
      if (!hasSearchQuery) {
        query = query.orderBy('ADDED_DATE', descending: true);
      }

      // 6. Pagination — skip limit when search is active so we get all docs
      //    to filter client-side.
      if (!hasSearchQuery) {
        query = query.limit(_pageSize);
      }

      print("Executing query... hasSearch=$hasSearchQuery");
      QuerySnapshot snapshot = await query.get();
      print("Documents fetched: ${snapshot.docs.length}");

      if (snapshot.docs.isEmpty) {
        print("No documents found");
        _hasMoreData = false;
        if (hasSearchQuery) {
          _settlements.clear();
        }
      } else {
        _lastDocument = snapshot.docs.last;

        if (!hasSearchQuery) {
          if (pageNumber == null || pageNumber > _settlementPages.length) {
            _settlementPages.add(snapshot.docs);
            _currentPageIndex = _settlementPages.length;
          }
        }

        _processFetchedSettlements(snapshot.docs);
        _allSettlements = List.from(_settlements);

        // Apply client-side search filter
        if (hasSearchQuery) {
          _applyClientSideSearch();
          _hasMoreData = false; // no pagination when searching
          print("After search filter: ${_settlements.length} results");
        } else {
          _hasMoreData = snapshot.docs.length == _pageSize &&
              _currentPageIndex < (totalDocs / pageSize).ceil();
        }

        print("Current page: $_currentPageIndex, Has more: $_hasMoreData");
      }
    } catch (e, stack) {
      session.trackError(e.toString(), stack);
      print("Error fetching settlements: $e");
      print("Stack trace: $stack");
    } finally {
      session.end();
      _isLoading = false;
      notifyListeners();
    }
  }

  // ---------------------------------------------------------------------------
  // Next / Previous page
  // ---------------------------------------------------------------------------
  Future<void> fetchNextPage() async {
    if (_isLoading || !_hasMoreData) return;
    print("Next page fetch started");

    loadingArrowDirection = 'next';
    _isLoading = true;
    notifyListeners();

    try {
      Query query = _settlementReports;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userRegionId = prefs.getString('regionId');
      query = query.where('REGION_ID', isEqualTo: userRegionId);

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
          23, 59, 59, 999,
        );
        final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
        query = query
            .where('ADDED_DATE', isGreaterThanOrEqualTo: formatter.format(startDate))
            .where('ADDED_DATE', isLessThanOrEqualTo: formatter.format(endDate))
            .orderBy('ADDED_DATE', descending: true);
      } else {
        query = query.orderBy('ADDED_DATE', descending: true);
      }

      query = query.limit(_pageSize);
      query = query.startAfterDocument(_lastDocument!);

      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        _settlementPages.add(snapshot.docs);
        _lastDocument = snapshot.docs.last;
        _currentPageIndex++;
        _processFetchedSettlements(snapshot.docs);
        _allSettlements = List.from(_settlements);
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
      _allSettlements = List.from(_settlements);
      _hasMoreData =
          _currentPageIndex < (totalDocs / pageSize).ceil();
    } catch (error) {
      print("Failed to fetch previous page: $error");
    } finally {
      _isLoading = false;
      loadingArrowDirection = '';
      notifyListeners();
    }
  }

  // ---------------------------------------------------------------------------
  // Search query (debounced) — uses client-side filter
  // ---------------------------------------------------------------------------
  Timer? _debounceTimer;
  void setSearchQuery(String query) {
    _searchQuery = query;

    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer!.cancel();
    }

    _debounceTimer = Timer(const Duration(milliseconds: 400), () {
      if (_searchQuery.trim().isEmpty) {
        // Restore normal paginated view
        fetchSettlements(isRefresh: true, from: 'cashier');
        fetchTotalDocCount(from: 'cashier');
      } else {
        // Fetch all (no Firestore search filter) then filter client-side
        fetchSettlements(isRefresh: true, from: 'cashier');
      }
    });

    notifyListeners();
  }

  void setDateFilter(String? date) {
    _filterDate = date;
    fetchSettlements(isRefresh: true, from: 'cashier');
    fetchTotalDocCount(from: 'cashier');
  }

  void setHeadDateFilter(DateTime selectedStart, DateTime selectedEnd) {
    tempStartSettlementDate = selectedStart;
    tempEndSettlementDate = selectedEnd;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _filterDate = null;
    _filterCashier = null;
    fetchSettlements(isRefresh: true, from: 'cashier');
    fetchTotalDocCount(from: 'cashier');
  }

  // ---------------------------------------------------------------------------
  // Excel export
  // ---------------------------------------------------------------------------
  Future<void> generateExcel({required String from}) async {
    if (_settlements.isEmpty) {
      print("No settlements data to export");
      return;
    }
    await _fetchAllSettlementsForExport(from: from);
    final excel = Excel.createExcel();
    final sheet = excel['Settlements'];

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Cashier Settlements Report';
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
          .value =
          '${NumberFormat("#,##0.00").format(settlement.penalty)} AED';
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
          .value =
          '${NumberFormat("#,##0.00").format(settlement.credit)} AED';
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
      if (bytes != null) {
        // File saving logic
      }
    } catch (e) {
      print('Error downloading Excel: $e');
    }
  }

  Future<void> _fetchAllSettlementsForExport({required String from}) async {
    print("Fetching all settlements for export...");
    try {
      Query query = _settlementReports;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userRegionId;
      if (from == "head") {
        userRegionId = prefs.getString('staffRegionId');
      } else {
        userRegionId = prefs.getString('regionId');
      }
      print("Export - Region ID: $userRegionId");

      if (userRegionId != null && userRegionId.isNotEmpty) {
        query = query.where('REGION_ID', isEqualTo: userRegionId);
      }

      if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
        query = query.where('ROUTE_NUMBER', arrayContains: _selectedRouteNo);
      }

      bool hasDateFilter =
          startSettlementDate != null && endSettlementDate != null;
      if (hasDateFilter) {
        DateTime startDate = DateTime(
          startSettlementDate!.year,
          startSettlementDate!.month,
          startSettlementDate!.day,
        );
        DateTime endDate = DateTime(
          endSettlementDate!.year,
          endSettlementDate!.month,
          endSettlementDate!.day,
          23, 59, 59, 999,
        );
        final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
        query = query
            .where('ADDED_DATE', isGreaterThanOrEqualTo: formatter.format(startDate))
            .where('ADDED_DATE', isLessThanOrEqualTo: formatter.format(endDate));
      }

      query = query.orderBy('ADDED_DATE', descending: true);
      QuerySnapshot snapshot = await query.get();

      _settlements.clear();
      _processFetchedSettlements(snapshot.docs);
      print("Fetched ${snapshot.docs.length} documents for export");
    } catch (e) {
      print("Error fetching all settlements for export: $e");
    }
  }

  // ---------------------------------------------------------------------------
  // Reset / reload
  // ---------------------------------------------------------------------------
  void resetAndFetchPendingTaskProvider({required String from}) {
    final savedStart = startSettlementDate;
    final savedEnd = endSettlementDate;

    resetPendingFilters(); // this sets today

    // Restore whatever was set (selected date OR today if null)
    startSettlementDate = savedStart;
    endSettlementDate = savedEnd;
    fetchSettlements(isRefresh: true, from: from);
    fetchTotalDocCount(from: from);
  }

  final TextEditingController searchController = TextEditingController();
  DateTime? startSettlementDate;
  DateTime? endSettlementDate;
  DateTime? tempStartSettlementDate;
  DateTime? tempEndSettlementDate;

  void resetPendingFilters() {
    _searchQuery = '';
    _filterDate = null;
    _filterCashier = null;
    _lastDocument = null;
    _hasMoreData = true;
    searchController.clear();
    _settlements.clear();
    _allSettlements.clear();
    _settlementPages.clear();
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Route filter
  // ---------------------------------------------------------------------------
  String? _selectedRouteNo;
  List<Map<String, dynamic>> _routes = [];

  String? get selectedRouteNo => _selectedRouteNo;
  List<Map<String, dynamic>> get routes => _routes;

  void setSelectedRouteNo(String? routeNo) {
    _selectedRouteNo = routeNo;
    notifyListeners();
  }

  Future<void> fetchRoutes(String regionId) async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      Map<String, Map<String, dynamic>> uniqueRoutes = {};
      for (var doc in snapshot.docs) {
        String routeNo = doc['ROUTE_NO'] as String;
        print("Fetched ROUTE_NO: $routeNo");
        uniqueRoutes[routeNo] = {'ROUTE_NO': routeNo};
      }

      _routes = uniqueRoutes.values.toList();
      if (_selectedRouteNo != null &&
          !uniqueRoutes.containsKey(_selectedRouteNo)) {
        _selectedRouteNo = null;
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching routes: $e");
      _routes = [];
      _selectedRouteNo = null;
      notifyListeners();
    }
  }

  // ---------------------------------------------------------------------------
  // Staff filter
  // ---------------------------------------------------------------------------
  ValueNotifier<String?> selectedStaffType = ValueNotifier<String?>(null);
  String? filterSelectedStaffType;
  String? tempFilterSelectedStaffType;

  TextEditingController staffName = TextEditingController();
  bool _hasSearched = false;
  bool get hasSearched => _hasSearched;

  List<StaffNameModel> _staffList = [];
  List<StaffNameModel> get staffList => _staffList;

  String? _selectedStaffName;
  String? get selectedStaffName => _selectedStaffName;
  String? _tempSelectedStaffName;
  String? get tempSelectedStaffName => _tempSelectedStaffName;

  Future<void> getStaff(String from) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('staffRegionId').toString();

    try {
      _staffList.clear();
      _selectedStaffName = null;
      _tempSelectedStaffName = null;
      notifyListeners();

      String searchType;
      if (from == "Executive") {
        searchType = "Sales Executive";
      } else if (from == "Driver") {
        searchType = "Driver";
      } else if (from == "Cashier") {
        searchType = "Cashier";
      } else {
        searchType = "Salesman";
      }

      final QuerySnapshot adminSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION_ID", isEqualTo: regionID)
          .where("STAFF_JOB_ROLE", isEqualTo: searchType)
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();

      for (var doc in adminSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        StaffNameModel staff = StaffNameModel(
          data["STAFF_ID"] ?? "",
          data["STAFF_NAME"] ?? "",
          data["STAFF_JOB_ROLE"] ?? "",
          data["STAFF_REGION_ID"] ?? "",
          data["STAFF_REGION"] ?? "",
        );
        _staffList.add(staff);
      }

      print(_staffList.length.toString() + ' F RFRFMRKFR ');
      _hasSearched = true;
      notifyListeners();
    } catch (e) {
      print("Error fetching : $e");
      notifyListeners();
    }
  }

  String? selectedStaffId;
  String? tempSelectedStaffId;

  void setSelectedStaff(String name, String id) {
    _selectedStaffName = name;
    tempSelectedStaffId = id;
    notifyListeners();
  }

  void clearDropdownData() {
    _hasSearched = false;
    _staffList = [];
    _selectedStaffName = null;
    _tempSelectedStaffName = null;
    selectedStaffId = null;
    tempSelectedStaffId = null;
    selectedStaffType = ValueNotifier<String?>(null);
    _selectedMonth = null;
    selectedMonth = null;
    _filterDate = null;
    _selectedRouteNo = null;
    filterSelectedStaffType = null;
    tempFilterSelectedStaffType = null;
    selectedStaffId = null;
    tempSelectedStaffId = null;
    _searchQuery = '';
  }

  // ---------------------------------------------------------------------------
  // Month picker
  // ---------------------------------------------------------------------------
  DateTime? _selectedMonth;
  DateTime? get selectedMonthDate => _selectedMonth!;
  String? selectedMonth;

  Future<void> selectMonth(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: _selectedMonth ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedMonth = pickedDate;
      tempStartSettlementDate =
          DateTime(pickedDate.year, pickedDate.month, 1);
      tempEndSettlementDate =
          DateTime(pickedDate.year, pickedDate.month + 1, 0);
      selectedMonth = outputMonthFormat.format(pickedDate);
      notifyListeners();
    }
  }
}
