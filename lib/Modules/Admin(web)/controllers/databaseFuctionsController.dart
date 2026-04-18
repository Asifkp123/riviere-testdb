import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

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
      date = (data['ADDED_BY_DATE'] as Timestamp).toDate();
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

  // ← Search match logic — ഇവിടെ centralize ചെയ്തു
  bool matchesQuery(String query) {
    if (query.isEmpty) return true;

    // Route number — exact match മാത്രം
    final bool routeMatch = routeNumber == query;

    // ബാക്കി fields — contains
    final bool nameMatch =
    customerName.toLowerCase().contains(query);
    final bool phoneMatch = customerPhone.contains(query);
    final bool billMatch =
    billId.toLowerCase().contains(query);
    final bool salesmanMatch =
    addedByName.toLowerCase().contains(query);

    return routeMatch || nameMatch || phoneMatch ||
        billMatch || salesmanMatch;
  }
}

class DatabaseFunctionProviders with ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  int _todayTotalCount = 0;
  int get todayTotalCount => _todayTotalCount;

  List<SaleItem> _sales = [];
  List<SaleItem> _filteredSales = [];

  bool _isLoading = false;
  bool _isSearching = false;
  bool _isFetchingMore = false;
  bool _hasMore = true;

  DocumentSnapshot? _lastBillsDoc;
  bool _billsDone = false;

  DocumentSnapshot? _lastSearchDoc;
  bool _searchDone = false;

  String _searchQuery = '';
  String? _activeSearchToken;
  static const int _pageSize = 20;

  List<SaleItem> get sales => _filteredSales;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  bool get isFetchingMore => _isFetchingMore;
  bool get hasMore => _hasMore;
  bool get isSearchActive => _searchQuery.isNotEmpty;

  Timestamp get _todayStart {
    final now = DateTime.now();
    return Timestamp.fromDate(
        DateTime(now.year, now.month, now.day, 0, 0, 0));
  }

  Timestamp get _todayEnd {
    final now = DateTime.now();
    return Timestamp.fromDate(
        DateTime(now.year, now.month, now.day, 23, 59, 59));
  }

  // ─── Initial Fetch ──────────────────────────────────────────
  Future<void> fetchInitial() async {
    _isLoading = true;
    _sales = [];
    _filteredSales = [];
    _lastBillsDoc = null;
    _lastSearchDoc = null;
    _billsDone = false;
    _searchDone = false;
    _hasMore = true;
    _searchQuery = '';
    _activeSearchToken = null;
    notifyListeners();

    final countSnap = await _db
        .collection('BILLS')
        .where('ADDED_BY_DATE',
        isGreaterThanOrEqualTo: _todayStart)
        .where('ADDED_BY_DATE',
        isLessThanOrEqualTo: _todayEnd)
        .count()
        .get();
    _todayTotalCount = countSnap.count ?? 0;

    await _fetchNextBatch();

    _isLoading = false;
    notifyListeners();
  }

  // ─── Load More ──────────────────────────────────────────────
  Future<void> fetchMore() async {
    if (_isFetchingMore || !_hasMore) return;
    _isFetchingMore = true;
    notifyListeners();

    if (isSearchActive) {
      await _fetchNextSearchBatch(_activeSearchToken);
    } else {
      await _fetchNextBatch();
    }

    _isFetchingMore = false;
    notifyListeners();
  }

  // ─── Normal Fetch Batch ─────────────────────────────────────
  Future<void> _fetchNextBatch() async {
    if (_billsDone) return;

    Query billsQuery = _db
        .collection('BILLS')
        .where('ADDED_BY_DATE',
        isGreaterThanOrEqualTo: _todayStart)
        .where('ADDED_BY_DATE',
        isLessThanOrEqualTo: _todayEnd)
        .orderBy('ADDED_BY_DATE', descending: true)
        .limit(_pageSize);

    if (_lastBillsDoc != null) {
      billsQuery =
          billsQuery.startAfterDocument(_lastBillsDoc!);
    }

    final snap = await billsQuery.get();
    if (snap.docs.length < _pageSize) _billsDone = true;
    if (snap.docs.isNotEmpty) _lastBillsDoc = snap.docs.last;

    final batch = snap.docs
        .map((doc) => SaleItem.fromFirestore(doc, 'BILLS'))
        .toList();

    batch.sort(
            (a, b) => b.addedByDate.compareTo(a.addedByDate));
    _sales.addAll(batch);
    _filteredSales = List.from(_sales);
    _hasMore = !_billsDone;
  }

  // ─── Search ─────────────────────────────────────────────────
  Future<void> search(String query) async {
    final trimmed = query.trim().toLowerCase();
    if (trimmed == _searchQuery) return;
    _searchQuery = trimmed;

    if (_searchQuery.isEmpty) {
      _activeSearchToken = null;
      _filteredSales = List.from(_sales);
      _hasMore = !_billsDone;
      notifyListeners();
      return;
    }

    final token =
    DateTime.now().millisecondsSinceEpoch.toString();
    _activeSearchToken = token;

    _isSearching = true;
    _filteredSales = [];
    _lastSearchDoc = null;
    _searchDone = false;
    _hasMore = false;
    notifyListeners();

    await _fetchNextSearchBatch(token);

    if (_activeSearchToken != token) return;
    _isSearching = false;
    notifyListeners();
  }

  // ─── Search Fetch Batch ─────────────────────────────────────
  Future<void> _fetchNextSearchBatch(String? token) async {
    if (_searchDone) return;

    while (!_searchDone) {
      if (_activeSearchToken != token) return;

      Query searchQuery = _db
          .collection('BILLS')
          .where('ADDED_BY_DATE',
          isGreaterThanOrEqualTo: _todayStart)
          .where('ADDED_BY_DATE',
          isLessThanOrEqualTo: _todayEnd)
          .orderBy('ADDED_BY_DATE', descending: true)
          .limit(_pageSize);

      if (_lastSearchDoc != null) {
        searchQuery =
            searchQuery.startAfterDocument(_lastSearchDoc!);
      }

      final snap = await searchQuery.get();
      if (snap.docs.length < _pageSize) _searchDone = true;
      if (snap.docs.isNotEmpty)
        _lastSearchDoc = snap.docs.last;

      _hasMore = !_searchDone;

      final currentQuery = _searchQuery;
      final matched = snap.docs
          .map((doc) => SaleItem.fromFirestore(doc, 'BILLS'))
          .where((s) => s.matchesQuery(currentQuery))
          .toList();

      if (matched.isNotEmpty) {
        final existingIds =
        _filteredSales.map((e) => e.billId).toSet();
        final unique = matched
            .where((s) => !existingIds.contains(s.billId))
            .toList();
        _filteredSales.addAll(unique);
        notifyListeners();
        break;
      }

      if (_searchDone) break;
    }
  }

  // ─── Delete ─────────────────────────────────────────────────
  Future<void> deleteSale(SaleItem item) async {
    // STEP 1: BILLS
    final billRef = _db.collection('BILLS').doc(item.billId);
    await _deleteBatchSubcollection(billRef, 'STOCK_TRANSFER');
    await billRef.delete();

    // STEP 2: SERVICE_AGREEMENTS
    if (item.agreementType.isNotEmpty && item.agreementId.isNotEmpty) {
      final agRef = _db
          .collection('SERVICE_AGREEMENTS')
          .doc(item.agreementId);
      final agSnap = await agRef.get();
      if (agSnap.exists) {
        await _deleteBatchSubcollection(agRef, 'STOCK_TRANSFER');
        await agRef.delete();
      }
    }

    // STEP 3: STOCKS main collection
    final stocksSnap = item.addedByDesignation == 'SALES EXECUTIVE'
        ? await _db
        .collection('STOCKS')
        .where('TYPE_ID', isEqualTo: item.addedById)
        .get()
        : await _db
        .collection('STOCKS')
        .where('TYPE_NAME', isEqualTo: item.routeNumber)
        .where('REGION_ID', isEqualTo: item.regionId)
        .get();

    for (final stockDoc in stocksSnap.docs) {
      await stockDoc.reference
          .collection('STOCK_TRANSFER')
          .doc(item.billId)
          .delete();
    }

    // STEP 4: Main STOCK_TRANSFER
    final mainStRef = _db
        .collection('STOCK_TRANSFER')
        .doc(item.billId);
    final mainStSnap = await mainStRef.get();
    if (mainStSnap.exists) {
      await mainStRef.delete();
    }

    _sales.removeWhere((s) => s.billId == item.billId);
    _filteredSales.removeWhere((s) => s.billId == item.billId);
    notifyListeners();
  }

  Future<void> _deleteBatchSubcollection(
      DocumentReference parentRef,
      String subCollectionName) async {
    const int batchLimit = 400;
    QuerySnapshot snap;
    final Query query =
    parentRef.collection(subCollectionName).limit(batchLimit);
    do {
      snap = await query.get();
      if (snap.docs.isEmpty) break;
      final batch = _db.batch();
      for (final doc in snap.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    } while (snap.docs.length == batchLimit);
  }

  Future<void> _deleteBatchDocs(
      List<DocumentReference> refs) async {
    if (refs.isEmpty) return;
    const int batchLimit = 400;
    for (int i = 0; i < refs.length; i += batchLimit) {
      final chunk = refs.sublist(
          i,
          (i + batchLimit) > refs.length
              ? refs.length
              : i + batchLimit);
      final batch = _db.batch();
      for (final ref in chunk) {
        batch.delete(ref);
      }
      await batch.commit();
    }
  }
}