

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // for Clipboard
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
// =========================================================================
// SIMPLE DATA MODELS
// =========================================================================

class RegionItem {
  final String id;
  final String name;
  RegionItem({required this.id, required this.name});
}

class RouteItem {
  final String id;
  final String routeNo;
  RouteItem({required this.id, required this.routeNo});
}

class StaffItem {
  final String id; // STAFF_ID -> used as userId in queries
  final String name;
  StaffItem({required this.id, required this.name});
}

/// One row in the "Stock transfer" table (Loaded / Unloaded / Sent).
/// A single "product name -> quantity" pair, shown as its own line in the
/// stock transfer card (instead of being squeezed into one long string).
class ProductQty {
  final String name;
  final int qty;
  ProductQty(this.name, this.qty);
}

class StockTransferRow {
  final String docId;
  final String type; // Loaded / Unloaded / Sent
  final String addedDate; // raw "yyyy-MM-dd HH:mm:ss"
  final String addedByName;
  final String addedByType;
  final String toName;
  final List<ProductQty> products; // each product on its own line in UI

  StockTransferRow({
    required this.docId,
    required this.type,
    required this.addedDate,
    required this.addedByName,
    required this.addedByType,
    this.toName = '',
    required this.products,
  });
}
String _resolveSentToName(Map<String, dynamic> data) {
  final execName = (data['SALES_EXECUTIVE_NAME'] ?? '').toString();
  if (execName.isNotEmpty) return execName;

  final routeNum = (data['TRANSFER_TO_ROUTE_NUMBER'] ?? '').toString();
  if (routeNum.isNotEmpty) return 'Route $routeNum';

  return '';
}

/// One row in the "Damage" table.
class DamageRow {
  final String addedDate;
  final int filledDamaged;
  final int emptyDamaged;

  DamageRow({
    required this.addedDate,
    required this.filledDamaged,
    required this.emptyDamaged,
  });
}

/// One row in the "Final stock calculation" table.
class FinalStockRow {
  final String productName;
  final int loaded;
  final int sold;
  final int unloaded;
  final int sent;
  final int damaged;
  int get finalStock => loaded - sold - unloaded - sent - damaged;

  FinalStockRow({
    required this.productName,
    required this.loaded,
    required this.sold,
    required this.unloaded,
    required this.sent,
    required this.damaged,
  });
}

// =========================================================================
// DATE / TIME HELPERS
// =========================================================================

/// UAE current time (UTC+4), same logic already used elsewhere in the app.
DateTime getUaeNow() {
  final now = DateTime.now().toUtc();
  return now.add(const Duration(hours: 4));
}

/// Returns start/end of the given UAE date as "yyyy-MM-dd HH:mm:ss" strings,
/// matching the ADDED_DATE string format stored in Firestore, so we can do
/// simple string range queries (isGreaterThanOrEqualTo / isLessThanOrEqualTo).
String _twoDigits(int n) => n.toString().padLeft(2, '0');

/// "yyyy-MM-dd 00:00:00" for the start of the given date (used as the
/// range start for ADDED_DATE / ADDED_BY_DATE string queries).
String formatRangeStart(DateTime d) =>
    "${d.year}-${_twoDigits(d.month)}-${_twoDigits(d.day)} 00:00:00";

/// "yyyy-MM-dd 23:59:59" for the end of the given date (range end).
String formatRangeEnd(DateTime d) =>
    "${d.year}-${_twoDigits(d.month)}-${_twoDigits(d.day)} 23:59:59";

/// Builds the "yyyy-MM-dd HH:mm:ss" start/end strings for a From date ->
/// To date filter (both inclusive, whole days). Same date filter is used
/// for the stock queries (ADDED_DATE) and the sales queries
/// (ADDED_BY_DATE) — only the field name differs, the value range is
/// the same for both.
Map<String, String> getDateFilterRange(DateTime fromDate, DateTime toDate) {
  return {
    'start': formatRangeStart(fromDate),
    'end': formatRangeEnd(toDate),
  };
}

/// Splits "yyyy-MM-dd HH:mm:ss" into a display date "dd-MM-yyyy" and a
/// 12-hour time like "1:34 pm" (no leading zero on the hour, as requested).
class SplitDateTime {
  final String date;
  final String time;
  SplitDateTime(this.date, this.time);
}

SplitDateTime formatAddedDate(String addedDate) {
  try {
    final parts = addedDate.split(' ');
    final datePart = parts[0]; // yyyy-MM-dd
    final timePart = parts.length > 1 ? parts[1] : '00:00:00';

    final dateSegments = datePart.split('-');
    final displayDate =
        "${dateSegments[2]}-${dateSegments[1]}-${dateSegments[0]}"; // dd-MM-yyyy

    final timeSegments = timePart.split(':');
    int hour = int.tryParse(timeSegments[0]) ?? 0;
    final minute = timeSegments.length > 1 ? timeSegments[1] : '00';
    final period = hour >= 12 ? 'pm' : 'am';
    hour = hour % 12;
    if (hour == 0) hour = 12; // 0 -> 12
    final displayTime = "$hour:$minute $period";

    return SplitDateTime(displayDate, displayTime);
  } catch (e) {
    // Fallback: if the string is not in the expected format, show as-is.
    return SplitDateTime(addedDate, '');
  }
}

// =========================================================================
// MAIN PAGE
// =========================================================================

class StockSalesReportPage extends StatefulWidget {
  const StockSalesReportPage({super.key});

  @override
  State<StockSalesReportPage> createState() => _StockSalesReportPageState();
}

class _StockSalesReportPageState extends State<StockSalesReportPage> {
  final _firestore = FirebaseFirestore.instance;

  // ---- Tab: 'route' or 'executive' -------------------------------------
  String _selectedTab = 'route';

  // ---- Dropdown data ------------------------------------------------
  List<RegionItem> _regions = [];
  RegionItem? _selectedRegion;

  List<RouteItem> _routes = [];
  RouteItem? _selectedRoute;

  List<StaffItem> _executives = [];
  StaffItem? _selectedExecutive;

  // ---- Date filter (defaults to today -> today, UAE) --------------------
  // This is the filter applied to ADDED_DATE (stock/damage) and
  // ADDED_BY_DATE (sales) queries. Same From/To range is used for both.
  DateTime _fromDate = getUaeNow();
  DateTime _toDate = getUaeNow();

  // ---- Loading flags --------------------------------------------------
  bool _loadingRegions = false;
  bool _loadingSecondDropdown = false; // routes OR executives
  bool _loadingReport = false;
  String? _errorMessage;

  // ---- Report result data ---------------------------------------------
  List<StockTransferRow> _stockRows = [];

  // Sales summary
  int _salesFilledSold = 0;
  int _salesReturnBottles = 0;
  int _salesFocBottles = 0;
  int _salesFocOnly = 0;
  int _salesMFocOnly = 0;
  Map<String, int> _salesProductQty = {}; // productName -> net sold qty
  Map<String, int> _salesProductFocQty = {};
  Map<String, int> _couponRedeemedCount = {}; // couponName -> redeemed count

  // Damage
  List<DamageRow> _damageRows = [];
  int _totalDamagedFilled = 0;
  int _totalDamagedEmpty = 0;

  // Final stock
  List<FinalStockRow> _finalStockRows = [];

  @override
  void initState() {
    super.initState();
    _loadRegions();
  }

  // =======================================================================
  // FETCH: REGIONS
  // =======================================================================
  Future<void> _loadRegions() async {
    setState(() {
      _loadingRegions = true;
      _errorMessage = null;
    });
    try {
      final snap = await _firestore
          .collection('REGIONS')

          .get();

      _regions = snap.docs.map((d) {
        final data = d.data();
        return RegionItem(
          id: (data['REGION_ID'] ?? d.id).toString(),
          name: (data['REGION_NAME'] ?? '').toString(),
        );
      }).toList();

      debugPrint('[REPORT] Loaded ${_regions.length} regions');
    } catch (e) {
      debugPrint('[REPORT] Error loading regions: $e');
      _errorMessage = 'Regions load error.';
    } finally {
      setState(() => _loadingRegions = false);
    }
  }

  // =======================================================================
  // ON REGION SELECTED -> fetch routes (route tab) OR executives (exec tab)
  // =======================================================================
  Future<void> _onRegionSelected(RegionItem region) async {
    setState(() {
      _selectedRegion = region;
      _selectedRoute = null;
      _selectedExecutive = null;
      _routes = [];
      _executives = [];
      _clearReport();
      _loadingSecondDropdown = true;
    });

    try {
      if (_selectedTab == 'route') {
        // Region select cheythaal, ee region-ile routes fetch cheyyunnu.
        final snap = await _firestore
            .collection('ROUTES')
            .where('REGION_ID', isEqualTo: region.id)
            .get();

        _routes = snap.docs.map((d) {
          final data = d.data();
          return RouteItem(
            id: (data['ROUTE_ID'] ?? d.id).toString(),
            routeNo: (data['ROUTE_NO'] ?? '').toString(),
          );
        }).toList();

        debugPrint(
            '[REPORT] Region ${region.name}: found ${_routes.length} routes');
      } else {
        // Executive tab: region select cheythaal, ee region-ile
        // "Sales Executive" role ulla staff fetch cheyyunnu.
        final snap = await _firestore
            .collection('STAFF_DETAILS')
            .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
            .where('STAFF_REGION', isEqualTo: region.name)
            .get();

        _executives = snap.docs.map((d) {
          final data = d.data();
          return StaffItem(
            id: (data['STAFF_ID'] ?? d.id).toString(),
            name: (data['STAFF_NAME'] ?? '').toString(),
          );
        }).toList();

        debugPrint(
            '[REPORT] Region ${region.name}: found ${_executives.length} executives');
      }
    } catch (e) {
      debugPrint('[REPORT] Error loading second dropdown: $e');
      _errorMessage = 'Routes/Executives load error.';
    } finally {
      setState(() => _loadingSecondDropdown = false);
    }
  }

  // =======================================================================
  // ON ROUTE SELECTED -> find the Driver staff assigned to this route,
  // then load the full report.
  // =======================================================================
  Future<void> _onRouteSelected(RouteItem route) async {
    setState(() {
      _selectedRoute = route;
      _clearReport();
      _loadingReport = true;
    });

    try {
      // Route number select cheythaal, ee route-il assign cheytha
      // Driver-ne STAFF_DETAILS-il ninnu fetch cheyyunnu.
      final staffSnap = await _firestore
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
          .where('STAFF_ROUTE_ID', arrayContains: route.id)
          .limit(1)
          .get();

      if (staffSnap.docs.isEmpty) {
        debugPrint('[REPORT] No driver found for route ${route.id}');
        setState(() {
          _errorMessage = 'No driver has been assigned to this route.';
          _loadingReport = false;
        });
        return;
      }

      final staffData = staffSnap.docs.first.data();
      final userId = (staffData['STAFF_ID'] ?? '').toString();
      debugPrint('[REPORT] Route ${route.routeNo} -> driver userId=$userId');

      await _loadReportData(
        mode: 'route',
        userId: userId,
        routeId: route.id,
        routeNumber: route.routeNo,
        regionId: _selectedRegion?.id ?? '',
      );
    } catch (e) {
      debugPrint('[REPORT] Error resolving driver for route: $e');
      setState(() {
        _errorMessage = 'Failed to fetch driver data: $e';
        _loadingReport = false;
      });
    }
  }

  // =======================================================================
  // ON EXECUTIVE SELECTED -> directly load the report using STAFF_ID.
  // =======================================================================
  Future<void> _onExecutiveSelected(StaffItem executive) async {
    setState(() {
      _selectedExecutive = executive;
      _clearReport();
      _loadingReport = true;
    });

    await _loadReportData(
      mode: 'executive',
      userId: executive.id,
      routeId: '',
      routeNumber: '',
      regionId: _selectedRegion?.id ?? '',
    );
  }

  /// Re-runs the report fetch for the currently selected route/executive,
  /// using the current _fromDate/_toDate. Called after the date filter
  /// changes, and by pull-to-refresh.
  Future<void> _reloadCurrentSelection() async {
    if (_selectedTab == 'route' && _selectedRoute != null) {
      await _onRouteSelected(_selectedRoute!);
    } else if (_selectedTab == 'executive' && _selectedExecutive != null) {
      await _onExecutiveSelected(_selectedExecutive!);
    }
  }

  Future<void> _pickFromDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _fromDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() {
      _fromDate = picked;
      // Keep the range valid: To date can't be before From date.
      if (_toDate.isBefore(_fromDate)) _toDate = _fromDate;
    });
    debugPrint('[REPORT] From date changed -> $_fromDate');
    await _reloadCurrentSelection();
  }

  Future<void> _pickToDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _toDate,
      firstDate: _fromDate,
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() => _toDate = picked);
    debugPrint('[REPORT] To date changed -> $_toDate');
    await _reloadCurrentSelection();
  }

  void _clearReport() {
    _stockRows = [];
    _salesFilledSold = 0;
    _salesReturnBottles = 0;
    _salesFocBottles = 0;
    _salesProductQty = {};
    _couponRedeemedCount = {};
    _damageRows = [];
    _totalDamagedFilled = 0;
    _totalDamagedEmpty = 0;
    _finalStockRows = [];
    _errorMessage = null;
  }

  // =======================================================================
  // MAIN DATA LOAD: finds the STOCKS parent doc, then runs all queries in
  // parallel (loaded / unloaded / sent / sales / damage), then builds the
  // 4 tables.
  // =======================================================================
  Future<void> _loadReportData({
    required String mode, // 'route' or 'executive'
    required String userId,
    required String routeId,
    required String routeNumber,
    required String regionId,
  }) async {
    debugPrint('════════════════════════════════════════════════════');
    debugPrint('[REPORT] Loading report | mode=$mode userId=$userId '
        'routeId=$routeId routeNumber=$routeNumber regionId=$regionId');

    final range = getDateFilterRange(_fromDate, _toDate);
    final startDate = range['start']!;
    final endDate = range['end']!;
    debugPrint('[REPORT] Date filter applied: $startDate  ->  $endDate '
        '(stock uses ADDED_DATE, sales uses ADDED_BY_DATE)');

    try {
      // ---- 1. Find the STOCKS parent document ---------------------------
      // Backend logic (incrementReceiverStockDriver / incrementInStockExecutive)
      // route mode: TYPE_ID == routeId
      // executive mode: TYPE_ID == userId (executive's own STAFF_ID)
      final typeIdToMatch = mode == 'route' ? routeId : userId;

      final stockDocSnap = await _firestore
          .collection('STOCKS')
          .where('TYPE_ID', isEqualTo: typeIdToMatch)
          .limit(1)
          .get();

      debugPrint('[REPORT] Looking up STOCKS doc for TYPE_ID=$typeIdToMatch mode=$mode');

      if (stockDocSnap.docs.isEmpty) {
        debugPrint('[REPORT] No STOCKS doc found for TYPE_ID=$typeIdToMatch mode=$mode');
        setState(() {
          _errorMessage = 'No stock document found for this route/executive.';
          _loadingReport = false;
        });
        return;
      }

      final stockDocId = stockDocSnap.docs.first.id;
      final stockRef = _firestore.collection('STOCKS').doc(stockDocId);
      debugPrint('[REPORT] stockDocId=$stockDocId');

      // ---- 2. Build queries -----------------------------------------------
      // Backend-exact logic: LOADED/UNLOADED/SENT ella koodi stockRef-inte
      // swantham STOCK_TRANSFER subcollection-il ninnu matram fetch
      // cheyyunnu (collectionGroup alla). Route/Executive destination ID
      // extra filter aayi add cheyyunnu (safety check, backend cheyyunna
      // pole thanne).
      Query<Map<String, dynamic>> loadedQuery = stockRef
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'LOADED')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      Query<Map<String, dynamic>> unloadedQuery = stockRef
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('TRANSFER_TYPE', isEqualTo: 'UNLOADED')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      if (mode == 'route') {
        loadedQuery =
            loadedQuery.where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId);
        unloadedQuery =
            unloadedQuery.where('TRANSFER_TO_ROUTE_ID', isEqualTo: routeId);
      } else {
        loadedQuery = loadedQuery.where('TRANSFER_TO_EXECUTIVE_ID',
            isEqualTo: userId);
        unloadedQuery = unloadedQuery.where('TRANSFER_TO_EXECUTIVE_ID',
            isEqualTo: userId);
      }

      // SENT: same for both route & executive — stockRef-inte swantham
      // ledger-il ADDED_BY == userId (driver/executive staff id).
      final sentQuery = stockRef
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_BY', isEqualTo: userId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      // SALES: differs between route and executive (backend-exact).
      Query<Map<String, dynamic>> salesQuery;
      if (mode == 'route') {
        salesQuery = stockRef
            .collection('STOCK_TRANSFER')
            .where('ADDED_BY_DESIGNATION', whereIn: ['SALESMAN', 'DRIVER'])
            .where('ROUTE_NUMBER', isEqualTo: routeNumber)
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate);
      } else {
        salesQuery = stockRef
            .collection('STOCK_TRANSFER')
            .where('ADDED_BY_ID', isEqualTo: userId)
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDate);
      }

      // DAMAGE: differs between route and executive (backend-exact).
      Query<Map<String, dynamic>> damageQuery;
      if (mode == 'route') {
        damageQuery = _firestore
            .collection('MARK_DAMAGE')
            .where('ROUTE_ID', arrayContains: routeId)
            .where('ADDED_BY_TYPE', isEqualTo: 'Driver')
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate);
      } else {
        damageQuery = _firestore
            .collection('MARK_DAMAGE')
            .where('ADDED_BY', isEqualTo: userId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate);
      }

      // ---- 3. Fire all queries in parallel --------------------------------
      debugPrint('[REPORT] Firing 5 parallel queries '
          '(loaded / unloaded / sent / sales / damage)...');

      final results = await Future.wait([
        loadedQuery.get(),
        unloadedQuery.get(),
        sentQuery.get(),
        salesQuery.get(),
        damageQuery.get(),
      ]);

      final loadedSnap = results[0];
      final unloadedSnap = results[1];
      final sentSnap = results[2];
      final salesSnap = results[3];
      final damageSnap = results[4];

      debugPrint('[REPORT] Results -> loaded=${loadedSnap.docs.length} '
          'unloaded=${unloadedSnap.docs.length} sent=${sentSnap.docs.length} '
          'sales=${salesSnap.docs.length} damage=${damageSnap.docs.length}');

      // ---- 4. Build TABLE 1: stock transfer rows --------------------------
      final Map<String, int> loadedQty = {};
      final Map<String, int> unloadedQty = {};
      final Map<String, int> sentQty = {};

      final rows = <StockTransferRow>[];
      final Map<String, String> productCategoryMap = {};

      void addTransferGroup(
          QuerySnapshot<Map<String, dynamic>> snap,
          String label,
          Map<String, int> totalsBucket,
          Map<String, String> categoryMap,
          ) {
        final seenTransferIds = <String>{};
        for (final doc in snap.docs) {
          final data = doc.data();
          debugPrint('[REPORT] $label doc.id=${doc.id}  path=${doc.reference.path}  TRANSFER_ID=${data['TRANSFER_ID']}');

          final transferId = (data['TRANSFER_ID'] ?? '').toString();
          if (transferId.isNotEmpty) {
            if (seenTransferIds.contains(transferId)) {
              continue;
            }
            seenTransferIds.add(transferId);
          }

          final products = <ProductQty>[];

          final filledQty = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
          if (filledQty != 0) {
            products.add(ProductQty('Filled 5 Gallon Bottle', filledQty));
            totalsBucket['Filled 5 Gallon Bottle'] =
                (totalsBucket['Filled 5 Gallon Bottle'] ?? 0) + filledQty;
            categoryMap['Filled 5 Gallon Bottle'] = 'Five Gallon Bottle'; // NEW
          }

          final emptyQty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
          if (emptyQty != 0) {
            products.add(ProductQty('Empty 5 Gallon Bottle', emptyQty));
            totalsBucket['Empty 5 Gallon Bottle'] =
                (totalsBucket['Empty 5 Gallon Bottle'] ?? 0) + emptyQty;
            categoryMap['Empty 5 Gallon Bottle'] = 'Five Gallon Bottle'; // NEW
          }

          final otherProducts = data['OTHER_PRODUCTS'] as List<dynamic>?;
          if (otherProducts != null) {
            for (final p in otherProducts) {
              final map = p as Map<String, dynamic>;
              final name = (map['productName'] ?? '').toString();
              final qty = (map['quantity'] ?? 0) as int;
              final category = (map['productCategory'] ?? '').toString();
              if (name.isEmpty) continue;
              products.add(ProductQty(name, qty));
              totalsBucket[name] = (totalsBucket[name] ?? 0) + qty;
              if (category.isNotEmpty) {
                productCategoryMap[name] = category; // NEW
              }
            }
          }

          rows.add(StockTransferRow(
            docId: doc.id,
            type: label,
            addedDate: (data['ADDED_DATE'] ?? '').toString(),
            addedByName: (data['ADDED_BY_NAME'] ?? '').toString(),
            addedByType: (data['ADDED_BY_TYPE'] ?? '').toString(),
            toName: label == 'Sent'
                ? _resolveSentToName(data)
                : '',
            products: products,
          ));
        }
      }

      addTransferGroup(loadedSnap, 'Loaded / Received', loadedQty, productCategoryMap);
      addTransferGroup(unloadedSnap, 'Unloaded', unloadedQty, productCategoryMap);
      addTransferGroup(sentSnap, 'Sent', sentQty, productCategoryMap);

      rows.sort((a, b) => b.addedDate.compareTo(a.addedDate));

      // ---- 5. Build TABLE 2: sales (product wise + coupons) --------------
      int salesFilledSold = 0;
      int salesReturnBottles = 0;
      int salesFocBottles = 0;
      int salesFocOnly = 0;      // NEW
      int salesMFocOnly = 0;
      final Map<String, int> productSoldQty = {};
      final Map<String, int> productFocQty = {};
      final Map<String, int> couponRedeemed = {};

      for (final doc in salesSnap.docs) {
        final data = doc.data();

        salesFilledSold += (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        salesReturnBottles += (data['RETURN_BOTTLES'] ?? 0) as int;
        final foc = (data['FOC_BOTTLES'] ?? 0) as int;
        final mFoc = (data['M_FOC_BOTTLES'] ?? 0) as int;
        salesFocOnly += foc;
        salesMFocOnly += mFoc;
        salesFocBottles += foc + mFoc;

        final products = data['PRODUCTS'] as Map<String, dynamic>?;
        if (products != null) {
          for (final entry in products.entries) {
            final p = entry.value as Map<String, dynamic>;
            final name = (p['NAME'] ?? entry.key).toString();
            final qty = (p['QUANTITY'] ?? 0) as int;
            final foc2 = (p['FOC'] ?? 0) as int;
            final totalQty = qty + foc2;
            final agreement =
            (p['AGREEMENT_TYPE'] ?? '').toString().toUpperCase();

            if (agreement == 'CANCEL' || agreement == 'RETURN') {
              productSoldQty[name] = (productSoldQty[name] ?? 0) - totalQty;
              productFocQty[name] = (productFocQty[name] ?? 0) - foc2;   // NEW
            } else {
              productSoldQty[name] = (productSoldQty[name] ?? 0) + totalQty;
              productFocQty[name] = (productFocQty[name] ?? 0) + foc2;   // NEW
            }
          }
        }

        final couponDetails = data['COUPON_DETAILS'] as List<dynamic>?;
        if (couponDetails != null) {
          for (final c in couponDetails) {
            final map = c as Map<String, dynamic>;
            final couponName = (map['coupon_name'] ?? '').toString();
            final redeemed = (map['redeemed_count'] ?? 0) as int;
            if (couponName.isEmpty) continue;
            couponRedeemed[couponName] =
                (couponRedeemed[couponName] ?? 0) + redeemed;
          }
        }
      }

      debugPrint('[REPORT] Sales -> filledSold=$salesFilledSold '
          'returnBottles=$salesReturnBottles focBottles=$salesFocBottles '
          'products=${productSoldQty.length} coupons=${couponRedeemed.length}');

      // ---- 6. Build TABLE 3: damage --------------------------------------
      final damageRows = <DamageRow>[];
      int totalDamagedFilled = 0;
      int totalDamagedEmpty = 0;

      for (final doc in damageSnap.docs) {
        final data = doc.data();
        final filled = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final empty = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedFilled += filled;
        totalDamagedEmpty += empty;
        damageRows.add(DamageRow(
          addedDate: (data['ADDED_DATE'] ?? '').toString(),
          filledDamaged: filled,
          emptyDamaged: empty,
        ));
      }

      // ---- 7. Build TABLE 4: final stock calculation ----------------------
      final allProductNames = <String>{
        ...loadedQty.keys,
        ...unloadedQty.keys,
        ...sentQty.keys,
        ...productSoldQty.keys,
      }
    ..removeWhere((name) =>
    productCategoryMap[name] == 'Five Gallon Filled Damage Bottle');
      final finalRows = <FinalStockRow>[];
      for (final name in allProductNames) {
        final loaded = loadedQty[name] ?? 0;
        final unloaded = unloadedQty[name] ?? 0;
        final sent = sentQty[name] ?? 0;
        int sold = productSoldQty[name] ?? 0;
        int damaged = 0;

        if (name == 'Filled 5 Gallon Bottle') {
          sold = salesFilledSold + salesFocBottles;
          damaged = totalDamagedFilled;
        }
        if (name == 'Empty 5 Gallon Bottle') {
          sold = -salesReturnBottles;
          damaged = totalDamagedEmpty;
        }

        finalRows.add(FinalStockRow(
          productName: name,
          loaded: loaded,
          sold: sold,
          unloaded: unloaded,
          sent: sent,
          damaged: damaged,
        ));
      }

      const categoryOrder = [
        'Five Gallon Bottle',
        'Accessories',
        'Pet Bottles',
        'Others',
        'Five Gallon Filled Damage Bottle',
      ];

      int categoryRank(String productName) {
        final cat = productCategoryMap[productName] ?? '';
        final idx = categoryOrder.indexOf(cat);
        return idx == -1 ? categoryOrder.length : idx;
      }

      finalRows.sort((a, b) {
        final rankA = categoryRank(a.productName);
        final rankB = categoryRank(b.productName);
        if (rankA != rankB) return rankA.compareTo(rankB);
        return a.productName.compareTo(b.productName);
      });

      // ---- 8. Push everything into state ----------------------------------
      setState(() {
        _stockRows = rows;
        _salesFilledSold = salesFilledSold;
        _salesReturnBottles = salesReturnBottles;
        _salesFocBottles = salesFocBottles;
        _salesFocOnly = salesFocOnly;       // NEW
        _salesMFocOnly = salesMFocOnly;
        _salesProductQty = productSoldQty;
        _salesProductFocQty = productFocQty;
        _couponRedeemedCount = couponRedeemed;
        _damageRows = damageRows;
        _totalDamagedFilled = totalDamagedFilled;
        _totalDamagedEmpty = totalDamagedEmpty;
        _finalStockRows = finalRows;
        _loadingReport = false;
      });

      debugPrint('[REPORT] Report load complete.');
      debugPrint('════════════════════════════════════════════════════');
    } catch (e, st) {
      debugPrint('[REPORT] ERROR loading report: $e');
      debugPrint('$st');
      setState(() {
        _errorMessage = 'Failed to load the report: $e';
        _loadingReport = false;
      });
    }
  }

// =========================================================================
// PDF EXPORT — FULL REPLACEMENT VERSION (v2)
// This REPLACES all the PDF methods you pasted earlier
// (_downloadPdfReport, _pdfStockTransferTable, _pdfSalesTables,
// _pdfDamageTable, _pdfFinalStockTable, _pdfTable).
//
// WHAT'S NEW vs the last version:
//   - Doc ID now shown for every stock-transfer row (same as on screen:
//     "STORE OPERATOR SHJ-AJN (Store Operator) - 1784040377076")
//   - Colored status badges for Type (green = Loaded/Received,
//     orange = Unloaded, blue = Sent) — same colors as your app UI
//   - Branded header bar + info box (Title, Region, Route/Executive, Dates)
//   - Zebra-striped rows, colored table headers, section color bars
//   - Footer with generated date/time + page number
//   - Direct download via Printing.sharePdf (no print dialog)
//
// HOW TO APPLY:
//   1) In your file, DELETE the old block starting at
//      `Future<void> _downloadPdfReport() async {`
//      and ending at the closing `}` of `_pdfTable(...)`.
//   2) Paste everything below in its place (inside
//      `_StockSalesReportPageState`).
//   3) Imports (top of file) stay the same as before:
//        import 'package:pdf/pdf.dart';
//        import 'package:pdf/widgets.dart' as pw;
//        import 'package:printing/printing.dart';
// =========================================================================

// ---- Brand colors used across the whole PDF ----
  final PdfColor _brandDark = PdfColor.fromInt(0xFF0F4C81);   // deep blue header
  final PdfColor _brandLight = PdfColor.fromInt(0xFFEAF1FB);  // light blue box
  final PdfColor _rowAlt = PdfColor.fromInt(0xFFF5F7FA);      // zebra stripe
  final PdfColor _borderGrey = PdfColor.fromInt(0xFFD0D5DD);

// type -> badge colors (background, text) — matches your app's UI colors
  Map<String, List<PdfColor>> get _typeBadgeColors => {
    'Loaded / Received': [PdfColor.fromInt(0xFFE6F4EA), PdfColor.fromInt(0xFF1E7B34)],
    'Unloaded': [PdfColor.fromInt(0xFFFFF1E0), PdfColor.fromInt(0xFFB25E00)],
    'Sent': [PdfColor.fromInt(0xFFE3F0FF), PdfColor.fromInt(0xFF0B5FCC)],
  };

  Future<void> _downloadPdfReport() async {
    if (!_hasReportData()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No report data to export.')),
      );
      return;
    }

    final pdf = pw.Document();

    String fmt(DateTime d) =>
        "${_twoDigits(d.day)}-${_twoDigits(d.month)}-${d.year}";

    final regionName = _selectedRegion?.name ?? '-';
    final targetLabel = _selectedTab == 'route' ? 'Route' : 'Executive';
    final targetName = _selectedTab == 'route'
        ? (_selectedRoute?.routeNo ?? '-')
        : (_selectedExecutive?.name ?? '-');

    final generatedAt = getUaeNow();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(28, 28, 28, 36),
        header: (context) {
          if (context.pageNumber != 1) return pw.SizedBox();
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // ---- Branded title bar ----
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: pw.BoxDecoration(
                  color: _brandDark,
                  borderRadius: pw.BorderRadius.circular(6),
                ),
                child: pw.Text(
                  'Stock & Sales Report',
                  style: pw.TextStyle(
                    color: PdfColors.white,
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 10),
              // ---- Info box: Region / Route-Executive / Dates ----
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: pw.BoxDecoration(
                  color: _brandLight,
                  borderRadius: pw.BorderRadius.circular(6),
                  border: pw.Border.all(color: _borderGrey, width: 0.6),
                ),
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Expanded(
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          _infoLine('Region', regionName),
                          pw.SizedBox(height: 3),
                          _infoLine(targetLabel, targetName),
                        ],
                      ),
                    ),
                    pw.Expanded(
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          _infoLine('From', fmt(_fromDate)),
                          pw.SizedBox(height: 3),
                          _infoLine('To', fmt(_toDate)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 14),
            ],
          );
        },
        footer: (context) => pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 8),
          child: pw.Text(
            'Generated: ${fmt(generatedAt)} ${formatAddedDate("2000-01-01 ${_twoDigits(generatedAt.hour)}:${_twoDigits(generatedAt.minute)}:00").time}   •   Page ${context.pageNumber} of ${context.pagesCount}',
            style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
          ),
        ),
        build: (context) => [
          _sectionHeader('1. Stock transfer'),
          pw.SizedBox(height: 6),
          _pdfStockTransferTable(),

          pw.SizedBox(height: 18),
          _sectionHeader('2. Sales'),
          pw.SizedBox(height: 6),
          ..._pdfSalesTables(),

          pw.SizedBox(height: 18),
          _sectionHeader('3. Damage'),
          pw.SizedBox(height: 6),
          _pdfDamageTable(),

          pw.SizedBox(height: 18),
          _sectionHeader('4. Final stock calculation'),
          pw.SizedBox(height: 6),
          _pdfFinalStockTable(),
        ],
      ),
    );

    final bytes = await pdf.save();
    await Printing.sharePdf(
      bytes: bytes,
      filename: 'stock_sales_report.pdf',
    );
  }

// ---- small helper: "Label: Value" line used in the info box ----
  pw.Widget _infoLine(String label, String value) {
    return pw.RichText(
      text: pw.TextSpan(
        children: [
          pw.TextSpan(
            text: '$label: ',
            style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: _brandDark),
          ),
          pw.TextSpan(
            text: value,
            style: const pw.TextStyle(fontSize: 10, color: PdfColors.black),
          ),
        ],
      ),
    );
  }

// ---- colored section title bar (e.g. "1. Stock transfer") ----
  pw.Widget _sectionHeader(String text) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: pw.BoxDecoration(
        color: _brandDark,
        borderRadius: pw.BorderRadius.circular(4),
      ),
      child: pw.Text(
        text,
        style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
      ),
    );
  }

// ---- colored status badge (Loaded/Received, Unloaded, Sent) ----
  pw.Widget _typeBadge(String type) {
    final colors = _typeBadgeColors[type] ?? [PdfColors.grey200, PdfColors.grey800];
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: pw.BoxDecoration(
        color: colors[0],
        borderRadius: pw.BorderRadius.circular(4),
      ),
      child: pw.Text(
        type,
        style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold, color: colors[1]),
      ),
    );
  }

// ---- PDF TABLE 1: stock transfer ----
// Same card layout as the screen: ONE header line per document
// (Sl, Date • Time, colored Type badge, Added By - DocId / From→To),
// then every product listed below it (name left, qty right) — the
// header is NOT repeated per product.
  pw.Widget _pdfStockTransferTable() {
    if (_stockRows.isEmpty) {
      return _emptyPdfHint('No Stock transfer data.');
    }

    return pw.Column(
      children: List.generate(_stockRows.length, (i) {
        final row = _stockRows[i];
        final dt = formatAddedDate(row.addedDate);
        final addedByLine = (row.type == 'Sent' && row.toName.isNotEmpty)
            ? 'From: ${row.addedByName}  ->  To: ${row.toName}'
            : '${row.addedByName} (${row.addedByType}) - ${row.docId}';

        return pw.Container(
          margin: const pw.EdgeInsets.only(bottom: 8),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: _borderGrey, width: 0.6),
            borderRadius: pw.BorderRadius.circular(4),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // ---- ONE header row for this document ----
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: const pw.BoxDecoration(color: PdfColors.grey100),
                child: pw.Wrap(
                  spacing: 10,
                  runSpacing: 4,
                  crossAxisAlignment: pw.WrapCrossAlignment.center,
                  children: [
                    pw.Text('Sl ${i + 1}',
                        style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
                    pw.Text('${dt.date}  -  ${dt.time}', style: const pw.TextStyle(fontSize: 9)),
                    _typeBadge(row.type),
                    pw.Text(addedByLine,
                        style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
                  ],
                ),
              ),
              // ---- product lines below the single header ----
              if (row.products.isEmpty)
                pw.Padding(
                  padding: const pw.EdgeInsets.all(8),
                  child: pw.Text('No products', style: const pw.TextStyle(fontSize: 8.5, color: PdfColors.grey500)),
                )
              else
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: pw.Column(
                    children: row.products.map((p) {
                      return pw.Padding(
                        padding: const pw.EdgeInsets.symmetric(vertical: 2),
                        child: pw.Row(
                          children: [
                            pw.Expanded(child: pw.Text(p.name, style: const pw.TextStyle(fontSize: 9))),
                            pw.Container(
                              padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: pw.BoxDecoration(
                                color: PdfColors.grey100,
                                borderRadius: pw.BorderRadius.circular(3),
                              ),
                              child: pw.Text('${p.qty}',
                                  style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }

// ---- PDF TABLE 2: sales (summary + product-wise + coupons) ----
  List<pw.Widget> _pdfSalesTables() {
    final widgets = <pw.Widget>[];
    final hasData = _salesProductQty.isNotEmpty ||
        _salesFilledSold != 0 ||
        _salesReturnBottles != 0;

    if (!hasData) {
      widgets.add(_emptyPdfHint('No Sales data.'));
      return widgets;
    }

    final totalCouponRedeemed = _couponRedeemedCount.values.fold(0, (a, b) => a + b);

    widgets.add(_pdfTable(
      ['Product', 'Sold (incl. Redeemed)', 'FOC', 'M-FOC', 'Redeemed', 'Total'],
      [
        [
          'Filled 5 Gallon Bottle',
          '$_salesFilledSold',
          '$_salesFocOnly',
          '$_salesMFocOnly',
          '$totalCouponRedeemed',
          '${_salesFilledSold + _salesFocOnly + _salesMFocOnly}',
        ],
        ['Return Bottle', '$_salesReturnBottles', '-', '-', '-', '$_salesReturnBottles'],
      ],
    ));
    widgets.add(pw.SizedBox(height: 10));

    final sortedProducts = _salesProductQty.keys.toList()..sort();
    widgets.add(_pdfTable(
      ['Product', 'Sold qty - (FOC included)', 'FOC'],
      sortedProducts
          .map((name) => [name, '${_salesProductQty[name]}', '${_salesProductFocQty[name] ?? 0}'])
          .toList(),
    ));

    final sortedCoupons = _couponRedeemedCount.keys.toList()..sort();
    if (sortedCoupons.isNotEmpty) {
      widgets.add(pw.SizedBox(height: 10));
      widgets.add(_pdfTable(
        ['Coupon', 'Redeemed'],
        sortedCoupons.map((name) => [name, '${_couponRedeemedCount[name]}']).toList(),
      ));
    }

    return widgets;
  }

// ---- PDF TABLE 3: damage ----
  pw.Widget _pdfDamageTable() {
    if (_damageRows.isEmpty) {
      return _emptyPdfHint('No Damage data.');
    }
    return _pdfTable(
      ['Date', 'Time', 'Filled damaged', 'Empty damaged'],
      _damageRows.map((row) {
        final dt = formatAddedDate(row.addedDate);
        return [dt.date, dt.time, '${row.filledDamaged}', '${row.emptyDamaged}'];
      }).toList(),
    );
  }

// ---- PDF TABLE 4: final stock calculation ----
  pw.Widget _pdfFinalStockTable() {
    if (_finalStockRows.isEmpty) {
      return _emptyPdfHint('No Stock calculation.');
    }
    return _pdfTable(
      ['Product', 'Loaded', 'Sold', 'Unloaded', 'Sent', 'Damage', 'Final'],
      _finalStockRows
          .map((r) => [
        r.productName,
        '${r.loaded}',
        '${r.sold}',
        '${r.unloaded}',
        '${r.sent}',
        '${r.damaged}',
        '${r.finalStock}',
      ])
          .toList(),
      boldLastColumn: true,
    );
  }

// ---- shared PDF table builder: colored header + zebra rows ----
  pw.Widget _pdfTable(List<String> headers, List<List<String>> rows, {bool boldLastColumn = false}) {
    return pw.Table(
      border: pw.TableBorder.all(color: _borderGrey, width: 0.5),
      children: [
        pw.TableRow(
          decoration: pw.BoxDecoration(color: _brandDark),
          children: headers
              .map((h) => pw.Padding(
            padding: const pw.EdgeInsets.all(5),
            child: pw.Text(h,
                style: pw.TextStyle(
                    fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
          ))
              .toList(),
        ),
        ...List.generate(rows.length, (i) {
          final row = rows[i];
          final bg = i.isEven ? PdfColors.white : _rowAlt;
          return pw.TableRow(
            decoration: pw.BoxDecoration(color: bg),
            children: List.generate(row.length, (j) {
              final isLast = boldLastColumn && j == row.length - 1;
              return pw.Padding(
                padding: const pw.EdgeInsets.all(5),
                child: pw.Text(
                  row[j],
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: isLast ? pw.FontWeight.bold : pw.FontWeight.normal,
                    color: isLast ? _brandDark : PdfColors.black,
                  ),
                ),
              );
            }),
          );
        }),
      ],
    );
  }

  pw.Widget _emptyPdfHint(String text) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 6),
    child: pw.Text(text, style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey600)),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock & sales report'),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: 'Download PDF',
            onPressed: _hasReportData() ? _downloadPdfReport : null,
          ),
        ],
      ),
      // Full page scrollable + responsive (works on phone & tablet widths).
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            if (_selectedTab == 'route' && _selectedRoute != null) {
              await _onRouteSelected(_selectedRoute!);
            } else if (_selectedTab == 'executive' &&
                _selectedExecutive != null) {
              await _onExecutiveSelected(_selectedExecutive!);
            }
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTabToggle(),
                const SizedBox(height: 12),
                _buildDropdownRow(),
                const SizedBox(height: 12),
                _buildDateFilterRow(),
                const SizedBox(height: 16),
                if (_errorMessage != null) _buildErrorBanner(),
                if (_loadingReport) const _CenteredLoader(),
                if (!_loadingReport && _hasReportData()) ...[
                  _sectionTitle('1. Stock transfer'),
                  _buildStockTransferTable(),
                  const SizedBox(height: 20),
                  _sectionTitle('2. Sales'),
                  _buildSalesTable(),
                  const SizedBox(height: 20),
                  _sectionTitle('3. Damage'),
                  _buildDamageTable(),
                  const SizedBox(height: 20),
                  _sectionTitle('4. Final stock calculation'),
                  _buildFinalStockTable(),
                  const SizedBox(height: 20),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool _hasReportData() {
    return _stockRows.isNotEmpty ||
        _salesProductQty.isNotEmpty ||
        _damageRows.isNotEmpty ||
        _finalStockRows.isNotEmpty;
  }

  // ---- UI pieces ---------------------------------------------------------

  Widget _buildErrorBanner() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        border: Border.all(color: Colors.red.shade200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        _errorMessage!,
        style: TextStyle(color: Colors.red.shade700),
      ),
    );
  }

  Widget _sectionTitle(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      text,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    ),
  );

  Widget _buildTabToggle() {
    return Row(
      children: [
        Expanded(
          child: _tabButton('Route', 'route'),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _tabButton('Executive', 'executive'),
        ),
      ],
    );
  }

  Widget _tabButton(String label, String value) {
    final selected = _selectedTab == value;
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: selected ? Colors.blue.shade50 : null,
        side: BorderSide(
          color: selected ? Colors.blue : Colors.grey.shade300,
        ),
      ),
      onPressed: () {
        setState(() {
          _selectedTab = value;
          _selectedRegion = null;
          _selectedRoute = null;
          _selectedExecutive = null;
          _routes = [];
          _executives = [];
          _clearReport();
        });
      },
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.blue.shade800 : Colors.black87,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildDropdownRow() {
    // Responsive: side by side on wide screens, stacked on narrow ones.
    return LayoutBuilder(builder: (context, constraints) {
      final isWide = constraints.maxWidth > 480;
      final regionDropdown = _buildRegionDropdown();
      final secondDropdown = _selectedTab == 'route'
          ? _buildRouteDropdown()
          : _buildExecutiveDropdown();

      if (isWide) {
        return Row(
          children: [
            Expanded(child: regionDropdown),
            const SizedBox(width: 8),
            Expanded(child: secondDropdown),
          ],
        );
      }
      return Column(
        children: [
          regionDropdown,
          const SizedBox(height: 8),
          secondDropdown,
        ],
      );
    });
  }

  Widget _buildDateFilterRow() {
    String fmt(DateTime d) =>
        "${_twoDigits(d.day)}-${_twoDigits(d.month)}-${d.year}";

    Widget dateBox(String label, DateTime date, VoidCallback onTap) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.calendar_today, size: 14, color: Colors.grey.shade600),
              const SizedBox(width: 6),
              Text('$label: ${fmt(date)}',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        dateBox('From', _fromDate, _pickFromDate),
        dateBox('To', _toDate, _pickToDate),
      ],
    );
  }

  Widget _buildRegionDropdown() {
    if (_loadingRegions) {
      return const LinearProgressIndicator();
    }
    return DropdownButtonFormField<RegionItem>(
      isExpanded: true,
      decoration: const InputDecoration(
        labelText: 'Region',
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      value: _selectedRegion,
      items: _regions
          .map((r) => DropdownMenuItem(value: r, child: Text(r.name)))
          .toList(),
      onChanged: (r) {
        if (r != null) _onRegionSelected(r);
      },
    );
  }

  Widget _buildRouteDropdown() {
    if (_loadingSecondDropdown) return const LinearProgressIndicator();
    return DropdownButtonFormField<RouteItem>(
      isExpanded: true,
      decoration: const InputDecoration(
        labelText: 'Route',
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      value: _selectedRoute,
      items: _routes
          .map((r) => DropdownMenuItem(value: r, child: Text(r.routeNo)))
          .toList(),
      onChanged: _selectedRegion == null
          ? null
          : (r) {
        if (r != null) _onRouteSelected(r);
      },
    );
  }

  Widget _buildExecutiveDropdown() {
    if (_loadingSecondDropdown) return const LinearProgressIndicator();
    return DropdownButtonFormField<StaffItem>(
      isExpanded: true,
      decoration: const InputDecoration(
        labelText: 'Executive',
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      value: _selectedExecutive,
      items: _executives
          .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
          .toList(),
      onChanged: _selectedRegion == null
          ? null
          : (e) {
        if (e != null) _onExecutiveSelected(e);
      },
    );
  }

  // ---- TABLE 1: stock transfer -------------------------------------------
  Widget _buildStockTransferTable() {
    if (_stockRows.isEmpty) return _emptyHint('No Stock transfer data .');

    // Each stock transfer doc is its own card: a compact header row
    // (Sl / Date / Time / Type / Added by) followed by every product on
    // its own line (name on the left, quantity on the right) — no more
    // squeezing everything into one long comma-separated line.
    return Column(
      children: List.generate(_stockRows.length, (i) {
        final row = _stockRows[i];
        final dt = formatAddedDate(row.addedDate);
        final typeColor = row.type == 'Sent'
            ? Colors.blue
            : row.type == 'Unloaded'
            ? Colors.orange
            : Colors.green;

        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---- Header row: Sl, Date, Time, Type badge, Added by ----
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
                child: Wrap(
                  spacing: 14,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text('Sl ${i + 1}',
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w600)),
                    Text('${dt.date}  •  ${dt.time}',
                        style: const TextStyle(fontSize: 12)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: typeColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: typeColor.withOpacity(0.4)),
                      ),
                      child: Text(row.type,
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: typeColor.shade700)),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          row.type == 'Sent' && row.toName.isNotEmpty
                              ? 'From: ${row.addedByName}  →  To: ${row.toName}'
                              : '${row.addedByName} (${row.addedByType}) - ${row.docId}',
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                        ),
                        const SizedBox(width: 4),
                        InkWell(
                          onTap: () {
                            Clipboard.setData(ClipboardData(text: row.docId));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Doc ID copy cheythu'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(4),
                          child: Icon(Icons.copy, size: 14, color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // ---- Product lines: name left, qty right, one per row ----
              if (row.products.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text('No products',
                      style:
                      TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                )
              else
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: Column(
                    children: row.products.map((p) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(p.name,
                                  style: const TextStyle(fontSize: 12)),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text('${p.qty}',
                                  style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              const SizedBox(height: 4),
            ],
          ),
        );
      }),
    );
  }

// ---- TABLE 2: sales -----------------------------------------------------
  Widget _buildSalesTable() {
    final hasData = _salesProductQty.isNotEmpty ||
        _salesFilledSold != 0 ||
        _salesReturnBottles != 0;
    if (!hasData) return _emptyHint('No Sales data .');

    final sortedProducts = _salesProductQty.keys.toList()..sort();
    final sortedCoupons = _couponRedeemedCount.keys.toList()..sort();

    final totalCouponRedeemed =
    _couponRedeemedCount.values.fold(0, (a, b) => a + b);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: [
            _tableCard(
              columns: const [
                'Product',
                'Sold (incl. Redeemed)',
                'FOC',
                'M-FOC',
                'Redeemed', // NEW: single column, coupon names illa
                'Total',
              ],
              rows: [
                [
                  'Filled 5 Gallon Bottle',
                  '$_salesFilledSold',
                  '$_salesFocOnly',
                  '$_salesMFocOnly',
                  '$totalCouponRedeemed', // NEW: ella coupons-inteyum sum
                  '${_salesFilledSold + _salesFocOnly + _salesMFocOnly}',
                ],
                [
                  'Return Bottle',
                  '$_salesReturnBottles',
                  '-',
                  '-',
                  '-',
                  '$_salesReturnBottles',
                ],
              ],
            ),
            const SizedBox(height: 10),
            _tableCard(
              columns: const ['Product', 'Sold qty - (FOC included)', 'FOC'],
              rows: sortedProducts
                  .map((name) => [
                name,
                '${_salesProductQty[name]}',
                '${_salesProductFocQty[name] ?? 0}',
              ])
                  .toList(),
            ),
            if (sortedCoupons.isNotEmpty)
              _tableCard(
                columns: const ['Coupon', 'Redeemed'],
                rows: sortedCoupons
                    .map((name) =>
                [name, '${_couponRedeemedCount[name]}'])
                    .toList(),
              ),
          ],
        ),
      ],
    );
  }


  Widget _summaryChip(String label, int value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text('$label: $value',
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12)),
    );
  }

  // ---- TABLE 3: damage ------------------------------------------------------
  Widget _buildDamageTable() {
    if (_damageRows.isEmpty) return _emptyHint('No Damage data .');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        _tableCard(
          columns: const ['Date', 'Time', 'Filled damaged', 'Empty damaged'],
          rows: _damageRows.map((row) {
            final dt = formatAddedDate(row.addedDate);
            return [
              dt.date,
              dt.time,
              '${row.filledDamaged}',
              '${row.emptyDamaged}',
            ];
          }).toList(),
        ),
      ],
    );
  }

  // ---- TABLE 4: final stock calculation --------------------------------
  // ---- TABLE 4: final stock calculation --------------------------------
  Widget _buildFinalStockTable() {
    if (_finalStockRows.isEmpty) return _emptyHint('No Stock calculation .');

    return _tableCard(
      columns: const [
        'Product',
        'Loaded',
        'Sold',
        'Unloaded',
        'Sent',
        'Damage',
        'Final',
        'Calculation',
      ],
      rows: _finalStockRows
          .map((r) => [
        r.productName,
        '${r.loaded}',
        '${r.sold}',
        '${r.unloaded}',
        '${r.sent}',
        '${r.damaged}',
        '${r.finalStock}',
        '${r.loaded} - ${r.sold} - ${r.unloaded} - ${r.sent} - ${r.damaged} = ${r.finalStock}',
      ])
          .toList(),
      boldLastColumn: false,
      boldColumnIndex: 6, // "Final" column bold
    );
  }

  Widget _tableCard({
    required List<String> columns,
    required List<List<String>> rows,
    bool boldLastColumn = false,
    int? boldColumnIndex, // NEW: specific column index bold cheyyaan
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor:
          MaterialStateProperty.all(Colors.grey.shade100),
          columns: columns
              .map((c) => DataColumn(
            label: Text(c,
                style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w600)),
          ))
              .toList(),
          rows: rows.map((row) {
            return DataRow(
              cells: List.generate(row.length, (i) {
                final isLast = boldLastColumn && i == row.length - 1;
                final isBoldIndex = boldColumnIndex != null && i == boldColumnIndex;
                return DataCell(Text(
                  row[i],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: (isLast || isBoldIndex) ? FontWeight.w700 : FontWeight.normal,
                  ),
                ));
              }),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _emptyHint(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(text,
        style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
  );
}

class _CenteredLoader extends StatelessWidget {
  const _CenteredLoader();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 40),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}