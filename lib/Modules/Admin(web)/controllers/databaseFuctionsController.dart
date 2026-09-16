

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../../utils/api_urls.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Salesman/controllers/salesManProvider.dart';


class SaleItem {
  final String billId;
  final String customerName;
  final String customerPhone;
  final String routeNumber;
  final String regionName;
  final String regionId;
  final String addedByName;
  final String addedById;
  final String addedByDesignation;
  final String agreementType;
  final DateTime addedByDate;
  final String source;
  final String agreementId;

  SaleItem({
    required this.billId,
    required this.customerName,
    required this.customerPhone,
    required this.routeNumber,
    required this.regionName,
    required this.regionId,
    required this.addedByName,
    required this.addedById,
    required this.addedByDesignation,
    required this.agreementType,
    required this.addedByDate,
    required this.source,
    required this.agreementId,
  });

  factory SaleItem.fromFirestore(DocumentSnapshot doc, String source) {
    final data = doc.data() as Map<String, dynamic>;
    DateTime date = DateTime.now();

    try {
      if (data['ADDED_BY_DATE'] != null) {
        date = DateTime.tryParse(data['ADDED_BY_DATE'].toString()) ?? DateTime.now();
      }
    } catch (_) {}
    return SaleItem(
      billId: data['BILL_ID'] ?? doc.id,
      customerName: data['CUSTOMER_NAME'] ?? '',
      customerPhone: data['CUSTOMER_PHONE'] ?? '',
      routeNumber: data['ROUTE_NUMBER']?.toString() ?? '',
      regionName: data['REGION'] ?? '',
      regionId: data['REGION_ID'] ?? '',
      addedByName: data['ADDED_BY_NAME'] ?? '',
      addedById: data['ADDED_BY_ID'] ?? '',
      addedByDesignation: data['ADDED_BY_DESIGNATION'] ?? '',
      agreementType: data['AGREEMENT_TYPE'] ?? '',
      addedByDate: date,
      source: source,
      agreementId: data['AGREEMENT_ID'] ?? '',
    );
  }

  factory SaleItem.fromMap(Map<String, dynamic> map) {
    return SaleItem(
      billId: map['billId'] ?? '',
      customerName: map['customerName'] ?? '',
      customerPhone: map['customerPhone'] ?? '',
      routeNumber: map['routeNumber']?.toString() ?? '',
      regionName: map['regionName'] ?? '',
      regionId: map['regionId'] ?? '',
      addedByName: map['addedByName'] ?? '',
      addedById: map['addedById'] ?? '',
      addedByDesignation: map['addedByDesignation'] ?? '',
      agreementType: map['agreementType'] ?? '',
      addedByDate: map['addedByDate'] != null
          ? DateTime.tryParse(map['addedByDate'].toString()) ?? DateTime.now()
          : DateTime.now(),
      source: map['source'] ?? 'BILLS',
      agreementId: map['agreementId'] ?? '',
    );
  }


  bool matchesQuery(String query) {
    if (query.isEmpty) return true;
    final bool routeMatch = routeNumber == query;
    final bool nameMatch = customerName.toLowerCase().contains(query);
    final bool phoneMatch = customerPhone.contains(query);
    final bool billMatch = billId.toLowerCase().contains(query);
    final bool salesmanMatch = addedByName.toLowerCase().contains(query);
    return routeMatch || nameMatch || phoneMatch || billMatch || salesmanMatch;
  }
}

class DeletedEntryItem {
  final String docId;
  final String billId;
  final String customerName;
  final String customerPhone;
  final String routeNumber;
  final String regionName;
  final String addedByName;
  final String deletedByName;
  final DateTime addedByDate;
  final DateTime deletedAt;

  DeletedEntryItem({
    required this.docId,
    required this.billId,
    required this.customerName,
    required this.customerPhone,
    required this.routeNumber,
    required this.regionName,
    required this.addedByName,
    required this.deletedByName,
    required this.addedByDate,
    required this.deletedAt,
  });

  factory DeletedEntryItem.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    DateTime parseTs(dynamic v) {
      if (v is Timestamp) return v.toDate();
      if (v != null) return DateTime.tryParse(v.toString()) ?? DateTime.now();
      return DateTime.now();
    }

    return DeletedEntryItem(
      docId: doc.id,
      billId: d['BILL_ID'] ?? '',
      customerName: d['CUSTOMER_NAME'] ?? '',
      customerPhone: d['CUSTOMER_PHONE'] ?? '',
      routeNumber: (d['ROUTE_NUMBER'] ?? '').toString(),
      regionName: d['REGION'] ?? '',
      addedByName: d['ADDED_BY_NAME'] ?? '',
      deletedByName: d['DELETED_BY_NAME'] ?? '',
      addedByDate: parseTs(d['ADDED_BY_DATE']),
      deletedAt: parseTs(d['DELETED_AT']),
    );
  }
}

class DatabaseFunctionProviders with ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  List<SaleItem> _sales = [];
  List<SaleItem> _filteredSales = [];

  bool _isLoading = false;
  bool _isSearching = false;
  bool _isFetchingMore = false;
  bool _hasMore = true;

  String? _lastDocId;
  String _searchQuery = '';
  String? _activeSearchToken;
  String? _selectedRegion;
  String? _selectedRegionId;
  String? _selectedRoute;

  static const int _pageSize = 20;

  List<SaleItem> get sales => _filteredSales;

  bool get isLoading => _isLoading;

  bool get isSearching => _isSearching;

  bool get isFetchingMore => _isFetchingMore;

  bool get hasMore => _hasMore;

  bool get isSearchActive => _searchQuery.isNotEmpty;

  String? get selectedRegion => _selectedRegion;
  String? get selectedRegionId => _selectedRegionId;
  String? get selectedRoute => _selectedRoute;

  List<SaleItem> _filterSalesList(List<SaleItem> list) {
    return list.where((item) {
      if (_selectedRegion != null &&
          _selectedRegion!.isNotEmpty &&
          _selectedRegion != 'All') {
        final regMatch = item.regionName.toLowerCase() ==
                _selectedRegion!.toLowerCase() ||
            (_selectedRegionId != null &&
                item.regionId == _selectedRegionId);
        if (!regMatch) return false;
      }
      if (_selectedRoute != null &&
          _selectedRoute!.isNotEmpty &&
          _selectedRoute != 'All' &&
          _selectedRoute != 'Route') {
        if (item.routeNumber != _selectedRoute) return false;
      }
      return true;
    }).toList();
  }

  Future<void> applyRegionAndRouteFilter({
    String? region,
    String? regionId,
    String? route,
  }) async {
    _selectedRegion =
        (region == null || region == 'All' || region.isEmpty) ? null : region;
    _selectedRegionId =
        (regionId == null || regionId == 'All' || regionId.isEmpty)
            ? null
            : regionId;
    _selectedRoute =
        (route == null || route == 'All' || route == 'Route' || route.isEmpty)
            ? null
            : route;

    await fetchInitial();
  }

  void clearFilters() {
    _selectedRegion = null;
    _selectedRegionId = null;
    _selectedRoute = null;
    _searchQuery = '';
    fetchInitial();
  }

  // ================== FETCH INITIAL ==================
  Future<void> fetchInitial() async {
    _isLoading = true;
    _sales = [];
    _filteredSales = [];
    _lastDocId = null;
    _hasMore = true;
    _activeSearchToken = null;
    notifyListeners();

    await _fetchNextBatchFromBackend();

    _isLoading = false;
    notifyListeners();
  }

  // ================== FETCH MORE ==================
  Future<void> fetchMore() async {
    if (_isFetchingMore || !_hasMore) return;
    _isFetchingMore = true;
    notifyListeners();
    await _fetchNextBatchFromBackend();

    _isFetchingMore = false;
    notifyListeners();
  }

  Future<void> _fetchNextBatchFromBackend() async {
    try {
      final url = Uri.parse("$backendUrl/api/fetch-sales-clearance");

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "lastDocId": _lastDocId,
          "limit": _pageSize,
          "searchQuery": _searchQuery,
          "region": _selectedRegion,
          "regionId": _selectedRegionId,
          "route": _selectedRoute,
        }),
      ).timeout(const Duration(seconds: 30));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          final List<dynamic> list = data['sales'] ?? [];
          final newItems = list.map((e) => SaleItem.fromMap(e)).toList();
          if (isSearchActive) {
            _filteredSales = _filterSalesList(newItems);
          } else {
            _sales.addAll(newItems);
            _filteredSales = _filterSalesList(_sales);
          }

          _lastDocId = data['lastDocId'];
          _hasMore = data['hasMore'] ?? false;
        }
      }
    } catch (e) {
      print("[FETCH ERROR] $e");
    }
  }

  Timer? _debounceTimer;

  Future<void> search(String query) async {
    _debounceTimer?.cancel();

    if (query.trim().isEmpty) {
      _searchQuery = '';
      _activeSearchToken = null;
      _filteredSales = _filterSalesList(_sales);
      _hasMore = true;
      notifyListeners();
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 600), () async {
      final trimmed = query.trim().toLowerCase();
      if (trimmed == _searchQuery) return;
      _searchQuery = trimmed;

      final token = DateTime.now().millisecondsSinceEpoch.toString();
      _activeSearchToken = token;

      _isSearching = true;
      _filteredSales = [];
      notifyListeners();

      final now = DateTime.now();
      final todayStart =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
      final todayEnd =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";
      final qUpper = trimmed.toUpperCase();

      final futures = await Future.wait([
        _db
            .collection('BILLS')
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: todayStart)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: todayEnd)
            .get(),
      ]);

      if (_activeSearchToken != token) return;

      final seenIds = <String>{};
      final results = <SaleItem>[];

      for (final snap in futures) {
        for (final doc in snap.docs) {
          if (seenIds.contains(doc.id)) continue;

          final data = doc.data() as Map<String, dynamic>;

          // today filter
          final dateTs = data['ADDED_BY_DATE']?.toString() ?? '';
          if (dateTs.isEmpty) continue;
          if (dateTs.compareTo(todayStart) < 0 ||
              dateTs.compareTo(todayEnd) > 0) continue;

          // region & route filter
          final region = (data['REGION'] ?? '').toString();
          final regId = (data['REGION_ID'] ?? '').toString();
          final route = (data['ROUTE_NUMBER'] ?? '').toString();

          if (_selectedRegion != null &&
              _selectedRegion!.isNotEmpty &&
              _selectedRegion != 'All') {
            final regMatch = region.toLowerCase() ==
                    _selectedRegion!.toLowerCase() ||
                (_selectedRegionId != null && regId == _selectedRegionId);
            if (!regMatch) continue;
          }

          if (_selectedRoute != null &&
              _selectedRoute!.isNotEmpty &&
              _selectedRoute != 'All' &&
              _selectedRoute != 'Route') {
            if (route != _selectedRoute) continue;
          }

          final name = (data['CUSTOMER_NAME'] ?? '').toString().toLowerCase();
          final phone = (data['CUSTOMER_PHONE'] ?? '').toString();
          final addedBy =
              (data['ADDED_BY_NAME'] ?? '').toString().toLowerCase();

          final matched = name.contains(trimmed) ||
              phone.contains(trimmed) ||
              addedBy.contains(trimmed) ||
              route == trimmed ||
              route == qUpper;

          if (!matched) continue;

          seenIds.add(doc.id);
          results.add(SaleItem.fromFirestore(doc, 'BILLS'));
        }
      }

      results.sort((a, b) => b.addedByDate.compareTo(a.addedByDate));

      _filteredSales = results;
      _isSearching = false;
      notifyListeners();
    });
  }

  Future<void> deleteSale(BuildContext context, SaleItem item) async {
    debugPrint("🔴 deleteSale STARTED — billId: ${item.billId}");

    DeleteStatusOverlay.show(context);
    await Future.delayed(const Duration(milliseconds: 100));

    try {

      DeleteStatusOverlay.updateStep(0, 1);
      final url = Uri.parse("$backendUrl/api/delete-sale");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "billId": item.billId,
          "agreementId": item.agreementId,
          "agreementType": item.agreementType,
          "addedByDesignation": item.addedByDesignation,
          "addedById": item.addedById,
          "routeNumber": item.routeNumber,
          "regionId": item.regionId,
        }),
      );

      debugPrint("🗑️ delete-sale response: ${response.statusCode} ${response.body}");

      if (response.statusCode != 200) {
        debugPrint("❌ Backend delete failed");
        DeleteStatusOverlay.dispose();
        return;
      }

      DeleteStatusOverlay.updateStep(0, 2);

      DeleteStatusOverlay.updateStep(1, 1);
      _sales.removeWhere((s) => s.billId == item.billId);
      _filteredSales.removeWhere((s) => s.billId == item.billId);
      notifyListeners();
      DeleteStatusOverlay.updateStep(1, 2);

      DeleteStatusOverlay.updateStep(2, 1);
      debugPrint("🔍 Fetching ROUTE_ID from ROUTES...");
      String fetchedRouteId = '';
      List<String> fetchedRouteIdList = [];
      String fetchedRoute = '';
      try {
        final routeSnap = await _db
            .collection('ROUTES')
            .where('ROUTE_NO', isEqualTo: item.routeNumber)
            .where('REGION_ID', isEqualTo: item.regionId)
            .limit(1)
            .get();

        if (routeSnap.docs.isNotEmpty) {
          final routeData = routeSnap.docs.first.data();
          fetchedRouteId = routeData['ROUTE_ID'] ?? '';
          fetchedRoute = routeData['ROUTE_NO']?.toString() ?? item.routeNumber;
          fetchedRouteIdList = [fetchedRouteId];
          debugPrint("✅ fetchedRouteId: $fetchedRouteId");
        }
      } catch (e) {
        debugPrint("❌ ROUTES fetch error: $e");
      }
      DeleteStatusOverlay.updateStep(2, 2);

      DeleteStatusOverlay.updateStep(3, 1);

      if (item.addedByDesignation == 'SALES EXECUTIVE') {
        debugPrint("🔄 updateFiveGallonStock CALLING — userId: ${item.addedById} | billId: ${item.billId}");

        final salesExecutiveProvider = Provider.of<SalesExecutiveProvider>(context, listen: false);

        if (salesExecutiveProvider.freshCoolerProductId.isEmpty) {
          debugPrint("⏳ Waiting for freshCoolerProductId...");
          salesExecutiveProvider.freshCoolerIdInDb();
          await Future.doWhile(() async {
            await Future.delayed(const Duration(milliseconds: 200));
            debugPrint("⏳ freshCoolerProductId: ${salesExecutiveProvider.freshCoolerProductId}");
            return salesExecutiveProvider.freshCoolerProductId.isEmpty;
          });
        }

        final freshCoolerProductId = salesExecutiveProvider.freshCoolerProductId;
        debugPrint("✅ freshCoolerProductId: $freshCoolerProductId");

        await salesExecutiveProvider.updateFiveGallonStockAdmin(
          loginUserId: item.addedById,
          billId: item.billId,
          routeIdList: fetchedRouteIdList,
          route: fetchedRoute,
          loginJobRole: "Sales Executive",
          regionId: item.regionId,
          context: context,
        );

      } else {

        debugPrint("🔄 decrementInStocks CALLING — routeId: $fetchedRouteId");
        final salesManProvider = Provider.of<SalesManProvider>(context, listen: false);
        await salesManProvider.decrementInStocks(
          fetchedRouteId,
          item.regionId,
          item.routeNumber,
          item.billId,
          item.addedById,
          null,
          DateTime.now().toIso8601String(),
        );
        debugPrint("✅ decrementInStocks DONE");
      }

      DeleteStatusOverlay.updateStep(3, 2);

      DeleteStatusOverlay.markCompleted();
      await Future.delayed(const Duration(seconds: 2));
      DeleteStatusOverlay.dispose();

      debugPrint("🟢 deleteSale COMPLETED");

    } catch (e) {
      debugPrint("❌ deleteSale error: $e");
      DeleteStatusOverlay.dispose();
    }
  }




  /// Delete from DeletedEntries...........
  static const int _reportPageSize = 10;
  static const int _reportLargeFetch = 500;

  List<Map<String, String>> allRoutes = [];
  List<Map<String, String>> allRegions = [];
  bool routesLoading = false;
  bool regionsLoading = false;


  String _fRouteNo = '';
  String _fRegionId = '';
  String _fCustomerName = '';
  String _fPhone = '';
  String _fAddedBy = '';
  DateTime? _fDate;

  List<DeletedEntryItem> entries = [];
  bool isReportLoading = false;
  bool isReportFetchingMore = false;
  bool reportHasMore = false;
  DocumentSnapshot? _lastReportDoc;
  String? reportError;
  bool _hasFetchedReportOnce = false;
  bool get hasFetchedReportOnce => _hasFetchedReportOnce;


  bool get _hasTextFilters =>
      _fCustomerName.isNotEmpty ||
          _fPhone.isNotEmpty ||
          _fAddedBy.isNotEmpty;

  Future<void> loadDropdowns() async {
    await Future.wait([_loadRoutes(), _loadRegions()]);
  }

  Future<void> _loadRoutes() async {
    routesLoading = true;
    notifyListeners();
    try {
      final snap = await _db.collection('ROUTES').get();
      allRoutes = snap.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'no': (data['ROUTE_NO'] ?? '').toString(),
          'name': (data['REGION_NAME'] ?? '').toString(),
        };
      }).toList()
        ..sort((a, b) => a['no']!.compareTo(b['no']!));
    } catch (e) {
      debugPrint('loadRoutes error: $e');
    }
    routesLoading = false;
    notifyListeners();
  }

  Future<void> _loadRegions() async {
    regionsLoading = true;
    notifyListeners();
    try {
      final snap = await _db.collection('REGIONS').get();
      allRegions = snap.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'id': (data['REGION_ID'] ?? doc.id).toString(),
          'name': (data['REGION_NAME'] ?? '').toString(),
        };
      }).toList()
        ..sort((a, b) => a['name']!.compareTo(b['name']!));
    } catch (e) {
      debugPrint('loadRegions error: $e');
    }
    regionsLoading = false;
    notifyListeners();
  }

  void applyAndFetch({
    required String routeNo,
    required String regionId,
    required String customerName,
    required String phone,
    required String addedBy,
    required DateTime? date,
  }) {
    _fRouteNo = routeNo.trim();
    _fRegionId = regionId.trim();
    _fCustomerName = customerName.trim().toLowerCase();
    _fPhone = phone.trim();
    _fAddedBy = addedBy.trim().toLowerCase();
    _fDate = date;

    _resetReportState();
    _fetchReportBatch(isInitial: true);
  }

  void _resetReportState() {
    entries = [];
    _lastReportDoc = null;
    reportHasMore = false;
    reportError = null;
  }

  Query _buildReportQuery({required int fetchLimit}) {
    Query q = _db.collection('DELETED_ENTRIES');

    if (_fRouteNo.isNotEmpty) {
      q = q.where('ROUTE_NUMBER', isEqualTo: _fRouteNo);
    }
    if (_fRegionId.isNotEmpty) {
      q = q.where('REGION_ID', isEqualTo: _fRegionId);
    }
    if (_fDate != null) {
      final start = Timestamp.fromDate(
          DateTime(_fDate!.year, _fDate!.month, _fDate!.day, 0, 0, 0));
      final end = Timestamp.fromDate(
          DateTime(_fDate!.year, _fDate!.month, _fDate!.day, 23, 59, 59));
      q = q
          .where('DELETED_AT', isGreaterThanOrEqualTo: start)
          .where('DELETED_AT', isLessThanOrEqualTo: end);
    }

    q = q.orderBy('DELETED_AT', descending: true).limit(fetchLimit);
    return q;
  }

  bool _matchReportClient(DeletedEntryItem item) {
    if (_fCustomerName.isNotEmpty &&
        !item.customerName.toLowerCase().contains(_fCustomerName)) {
      return false;
    }
    if (_fPhone.isNotEmpty && !item.customerPhone.contains(_fPhone)) {
      return false;
    }
    if (_fAddedBy.isNotEmpty &&
        !item.addedByName.toLowerCase().contains(_fAddedBy)) {
      return false;
    }
    return true;
  }

  // ── Fetch batch ───────────────────────────────────────────────
  Future<void> _fetchReportBatch({required bool isInitial}) async {
    if (isInitial) {
      isReportLoading = true;
    } else {
      isReportFetchingMore = true;
    }
    notifyListeners();

    try {
      final limit =
      _hasTextFilters ? _reportLargeFetch : _reportPageSize;

      Query q = _buildReportQuery(fetchLimit: limit);

      if (!isInitial && _lastReportDoc != null) {
        q = q.startAfterDocument(_lastReportDoc!);
      }

      final snap = await q.get();

      final newItems = snap.docs
          .map((d) => DeletedEntryItem.fromFirestore(d))
          .where(_matchReportClient)
          .toList();

      if (isInitial) {
        entries = newItems;
      } else {
        entries.addAll(newItems);
      }

      if (_hasTextFilters) {
        reportHasMore = false;
      } else {
        reportHasMore = snap.docs.length >= _reportPageSize;
      }

      if (snap.docs.isNotEmpty) _lastReportDoc = snap.docs.last;
      _hasFetchedReportOnce = true;
      reportError = null;
    } catch (e) {
      reportError = e.toString();
      debugPrint('fetchReport error: $e');
    }

    isReportLoading = false;
    isReportFetchingMore = false;
    notifyListeners();
  }

  Future<void> fetchMoreReport() async {
    if (isReportFetchingMore || !reportHasMore) return;
    await _fetchReportBatch(isInitial: false);
  }

  void resetReport() {
    _fRouteNo = '';
    _fRegionId = '';
    _fCustomerName = '';
    _fPhone = '';
    _fAddedBy = '';
    _fDate = null;
    _resetReportState();
    _hasFetchedReportOnce = false;
    notifyListeners();
  }
}

class DeleteStatusOverlay {
  static OverlayEntry? _entry;
  static _DeleteOverlayState? _state;

  static void show(BuildContext context) {
    final key = GlobalKey<_DeleteOverlayState>();
    _entry = OverlayEntry(builder: (_) => _DeleteOverlayWidget(key: key));
    Overlay.of(context).insert(_entry!);
    Future.delayed(Duration.zero, () => _state = key.currentState);
  }

  static void updateStep(int index, int status) => _state?.updateStep(index, status);
  static void markCompleted() => _state?.markCompleted();
  static void dispose() {
    _entry?.remove();
    _entry = null;
    _state = null;
  }
}

class _DeleteOverlayWidget extends StatefulWidget {
  const _DeleteOverlayWidget({super.key});
  @override
  State<_DeleteOverlayWidget> createState() => _DeleteOverlayState();
}

class _DeleteOverlayState extends State<_DeleteOverlayWidget> {
  final List<String> _steps = [
    "Deleting bill & records",
    "Removing stock entries",
    "Fetching route info",
    "Updating stock balance",
  ];
  final List<int> _stepStatus = [0, 0, 0, 0];
  bool _completed = false;

  void updateStep(int index, int status) {
    if (mounted) setState(() => _stepStatus[index] = status);
  }

  void markCompleted() {
    if (mounted) setState(() => _completed = true);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 280),
          margin: const EdgeInsets.symmetric(horizontal: 40),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _completed ? Colors.green.shade50 : Colors.grey.shade100,
                ),
                child: Icon(
                  _completed ? Icons.check_circle : Icons.hourglass_top_rounded,
                  size: 32,
                  color: _completed ? Colors.green : Colors.grey,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _completed ? "Deleted successfully" : "Deleting sale...",
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                _completed ? "Stock has been updated ✅" : "Please wait",
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 20),
              ..._steps.asMap().entries.map((e) {
                final i = e.key;
                final status = _stepStatus[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      status == 2
                          ? const Icon(Icons.check_circle, color: Colors.green, size: 20)
                          : status == 1
                          ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.blue.shade600,
                        ),
                      )
                          : Icon(Icons.circle_outlined, color: Colors.grey.shade400, size: 20),
                      const SizedBox(width: 12),
                      Text(
                        _steps[i],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: status > 0 ? FontWeight.w500 : FontWeight.normal,
                          color: status > 0
                              ? Theme.of(context).colorScheme.onSurface
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}