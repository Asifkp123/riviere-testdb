import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/html.dart' as html;

import '../../../Services/firestore_logger.dart';
import '../../../utils/api_urls.dart';
import '../../Head Cashier/model/StaffNameModel.dart';
import '../models/cashSettleMentModel.dart';

class CashierSettlementProvider with ChangeNotifier {
  CashierSettlementProvider() {
    setDefaultTodayDate();
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;
  final CollectionReference _settlementReports =
      FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');
  var outputDateFormat = DateFormat('dd-MM-yyyy');
  var outputMonthFormat = DateFormat('MMMM yyyy');

  String loadingArrowDirection = '';

  // --- Region Filter State ---
  String? selectedRegionId;
  String? selectedRegionName;

  // --- Excel Download State ---
  bool _isDownloadingSettlementExcel = false;
  bool get isDownloadingSettlementExcel => _isDownloadingSettlementExcel;
  double _settlementExcelProgress = 0.0;
  double get settlementExcelProgress => _settlementExcelProgress;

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

  // Aggregated totals across entire dataset (matching current filters)
  double _totalSalesByCard = 0.0;
  double _totalSalesByCash = 0.0;
  double _totalCashReceived = 0.0;
  double _totalCreditAmount = 0.0;
  double _totalExcessAmount = 0.0;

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

  double get totalSalesByCard {
    if (isSearchActive) {
      return _settlements.fold(0.0, (sum, item) => sum + item.salesByCard);
    }
    if (_totalSalesByCard != 0.0) {
      return _totalSalesByCard;
    }
    return _settlements.fold(0.0, (sum, item) => sum + item.salesByCard);
  }

  double get totalSalesByCash {
    if (isSearchActive) {
      return _settlements.fold(0.0, (sum, item) => sum + item.salesByCash);
    }
    if (_totalSalesByCash != 0.0) {
      return _totalSalesByCash;
    }
    return _settlements.fold(0.0, (sum, item) => sum + item.salesByCash);
  }

  double get totalCashReceived {
    if (isSearchActive) {
      return _settlements.fold(0.0, (sum, item) => sum + item.cashReceived);
    }
    if (_totalCashReceived != 0.0) {
      return _totalCashReceived;
    }
    return _settlements.fold(0.0, (sum, item) => sum + item.cashReceived);
  }

  double get totalCreditAmount {
    if (isSearchActive) {
      return _settlements.fold(0.0, (sum, item) => sum + item.credit);
    }
    if (_totalCreditAmount != 0.0) {
      return _totalCreditAmount;
    }
    return _settlements.fold(0.0, (sum, item) => sum + item.credit);
  }

  double get totalCredit => totalCreditAmount;

  double get totalExcessAmount {
    if (isSearchActive) {
      return _settlements.fold(0.0, (sum, item) => sum + item.excessAmount);
    }
    if (_totalExcessAmount != 0.0) {
      return _totalExcessAmount;
    }
    return _settlements.fold(0.0, (sum, item) => sum + item.excessAmount);
  }

  // ---------------------------------------------------------------------------
  // Total doc count (for pagination display)
  // ---------------------------------------------------------------------------
  Future<void> fetchTotalDocCount({required String from}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTotalDocCount',
      customTag: from,
    );
    print("🔥 [HC Telemetry] fetchTotalDocCount started (from=$from)");
    try {
      Query query = _settlementReports;
      String? userRegionId = selectedRegionId;
      if (userRegionId == null || userRegionId.isEmpty) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        if (from == "head") {
          userRegionId = prefs.getString('staffRegionId');
        } else {
          userRegionId = prefs.getString('regionId');
        }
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
          String jobRole = (filterSelectedStaffType == "Sales Executive")
              ? "Sales Executive"
              : filterSelectedStaffType!;
          query = query.where('STAFF_JOB_ROLE', isEqualTo: jobRole);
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

      session.trackQuery('CASHIER_SETTLEMENT', 'countAndTotalsQuery, regionId: $userRegionId');
      final snapshot = await query.get();
      _totalDocs = snapshot.docs.length;

      double card = 0.0;
      double cash = 0.0;
      double received = 0.0;
      double creditAmt = 0.0;
      double excess = 0.0;

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        card += (data['SALES_BY_CARD'] as num?)?.toDouble() ?? 0.0;
        cash += (data['SALES_BY_CASH'] as num?)?.toDouble() ?? 0.0;
        received += (data['CASH_RECEIVED'] as num?)?.toDouble() ?? 0.0;
        creditAmt += (data['PENDING_AMOUNT'] as num?)?.toDouble() ?? 0.0;
        excess += (data['EXCESS_AMOUNT'] as num?)?.toDouble() ?? 0.0;
      }

      _totalSalesByCard = card;
      _totalSalesByCash = cash;
      _totalCashReceived = received;
      _totalCreditAmount = creditAmt;
      _totalExcessAmount = excess;

      print("✅ [HC Telemetry] fetchTotalDocCount completed: $_totalDocs docs, card=$_totalSalesByCard, cash=$_totalSalesByCash, received=$_totalCashReceived, credit=$_totalCreditAmount, excess=$_totalExcessAmount");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error in fetchTotalDocCount: $e");
    } finally {
      session.end();
    }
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
    tempStartSettlementDate = startSettlementDate;
    tempEndSettlementDate = endSettlementDate;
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

      String? userRegionId = selectedRegionId;
      if (userRegionId == null || userRegionId.isEmpty) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        if (from == "head") {
          userRegionId = prefs.getString('staffRegionId');
        } else {
          userRegionId = prefs.getString('regionId');
        }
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
          String jobRole = (filterSelectedStaffType == "Sales Executive")
              ? "Sales Executive"
              : filterSelectedStaffType!;
          query = query.where('STAFF_JOB_ROLE', isEqualTo: jobRole);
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
      if (_lastDocument != null &&
          (pageNumber == null || pageNumber > _settlementPages.length)) {
        query = query.startAfterDocument(_lastDocument!);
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
      String? userRegionId = selectedRegionId;
      if (userRegionId == null || userRegionId.isEmpty) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        userRegionId = prefs.getString('regionId') ?? prefs.getString('staffRegionId');
      }
      if (userRegionId != null && userRegionId.isNotEmpty) {
        query = query.where('REGION_ID', isEqualTo: userRegionId);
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
  Future<void> downloadSettlementReportExcel({
    BuildContext? context,
    required String from,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadSettlementReportExcel',
      customTag: from,
    );
    print("🔥 [HC Telemetry] downloadSettlementReportExcel started (from=$from)");
    if (_isDownloadingSettlementExcel) {
      session.end();
      return;
    }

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

      String? userRegionId = selectedRegionId;
      if (userRegionId == null || userRegionId.isEmpty) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        if (from == "head") {
          userRegionId = prefs.getString('staffRegionId');
        } else {
          userRegionId = prefs.getString('regionId');
        }
      }

      addIfPresent('regionId', userRegionId, placeholders: ['All', 'Region']);
      addIfPresent('routeNo', _selectedRouteNo,
          placeholders: ['All', 'Select Route', 'Route', 'Select Routes']);
      addIfPresent(
          'staffJobRole',
          (filterSelectedStaffType == "Sales Executive")
              ? "Sales Executive"
              : filterSelectedStaffType,
          placeholders: ['All', 'Staff Type']);
      addIfPresent('staffId', selectedStaffId,
          placeholders: ['All', 'Staff', 'Select Staff']);
      addIfPresent('staffName', _selectedStaffName,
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
      } else if (_filterDate != null && _filterDate!.isNotEmpty) {
        try {
          List<String> parts = _filterDate!.split('/');
          if (parts.length == 3) {
            final d = DateTime(
                int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
            queryParams['singleDate'] = DateFormat('yyyy-MM-dd').format(d);
          } else {
            queryParams['singleDate'] = _filterDate!;
          }
        } catch (_) {
          queryParams['singleDate'] = _filterDate!;
        }
      } else if (_selectedMonth != null) {
        queryParams['selectedMonth'] =
            DateFormat('yyyy-MM-dd').format(_selectedMonth!);
      }

      final querySearch = searchController.text.trim().isNotEmpty
          ? searchController.text.trim()
          : _searchQuery.trim();
      if (querySearch.isNotEmpty) {
        queryParams['searchText'] = querySearch;
      }

      queryParams['reportTitle'] = from == 'head'
          ? 'Head Cashier Settlement Report'
          : 'Cashier Settlement Report';

      final uri = Uri.parse(
              '$backendUrl/api/head-cashier/settlement-report/excel-direct')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for Settlement Report Excel ($from): $uri");

      final client = http.Client();
      final request = http.Request('GET', uri);
      final streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        final errMsg =
            'Settlement Report excel download failed: ${streamedResponse.statusCode}';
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
        String fileName = from == 'head'
            ? "head_cashier_settlement_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx"
            : "settlement_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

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
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint('❌ [HC Telemetry] downloadSettlementReportExcel error: $e');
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
      _settlementExcelProgress = 0.0;
      notifyListeners();
      session.end();
    }
  }

  Future<void> generateExcel({BuildContext? context, String from = 'head'}) async {
    await downloadSettlementReportExcel(context: context, from: from);
  }

  Future<void> _fetchAllSettlementsForExport({required String from}) async {
    print("Fetching all settlements for export...");
    try {
      Query query = _settlementReports;
      String? userRegionId = selectedRegionId;
      if (userRegionId == null || userRegionId.isEmpty) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        if (from == "head") {
          userRegionId = prefs.getString('staffRegionId');
        } else {
          userRegionId = prefs.getString('regionId');
        }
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
    setDefaultTodayDate();
    resetPendingFilters();
    clearDropdownData();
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
    _totalDocs = 0;
    _totalSalesByCard = 0.0;
    _totalSalesByCash = 0.0;
    _totalCashReceived = 0.0;
    _totalCreditAmount = 0.0;
    _totalExcessAmount = 0.0;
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

  Future<void> setRegionFilter(String regionId, String regionName, {String from = 'head'}) async {
    selectedRegionId = regionId;
    selectedRegionName = regionName;
    _selectedRouteNo = null;
    clearDropdownData();
    await fetchRoutes(regionId);
    await fetchSettlements(isRefresh: true, from: from);
    await fetchTotalDocCount(from: from);
    notifyListeners();
  }

  Future<void> fetchRoutes(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesForSettlement',
    );
    print("🔥 [HC Telemetry] fetchRoutesForSettlement started (regionId=$regionId)");
    try {
      session.trackQuery('ROUTES', 'regionId: $regionId');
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

      print("✅ [HC Telemetry] fetchRoutesForSettlement completed: ${_routes.length} routes");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [HC Telemetry] Error fetching routes: $e");
      _routes = [];
      _selectedRouteNo = null;
      notifyListeners();
    } finally {
      session.end();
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
    String regionID = selectedRegionId ?? '';
    if (regionID.isEmpty) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      regionID = prefs.getString('staffRegionId').toString();
    }

    try {
      _staffList.clear();
      _selectedStaffName = null;
      _tempSelectedStaffName = null;
      notifyListeners();

      String searchType;
      if (from == "Sales Executive") {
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
