import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// MODELS  (unchanged)
// ═══════════════════════════════════════════════════════════════════════════════
class _SummaryTableRow {
  final String name;
  final int loaded, unloaded, sold, damaged;
  final int foc;
  const _SummaryTableRow({
    required this.name,
    required this.loaded,
    required this.unloaded,
    required this.sold,
    required this.damaged,
    this.foc = 0,
  });
}
class TransferDocRow {
  final String productName;
  final String fromName;      // ADDED_BY_NAME
  final int quantity;
  final String addedDate;     // for time display
  final String transferType;  // LOADED or UNLOADED

  TransferDocRow({
    required this.productName,
    required this.fromName,
    required this.quantity,
    required this.addedDate,
    required this.transferType,
  });
}
String _format12Hour(String? dateStr) {
  if (dateStr == null || dateStr.isEmpty) return '';
  try {
    final dt = DateTime.parse(dateStr.replaceAll(' ', 'T'));
    return DateFormat('hh:mm a').format(dt);   // ← 07:44 PM
  } catch (e) {
    return dateStr;
  }
}
String _formatDate(String? dateStr) {
  if (dateStr == null || dateStr.isEmpty) return '';
  try {
    final dt = DateTime.parse(dateStr.replaceAll(' ', 'T'));
    return DateFormat('dd MMM yy').format(dt); // 25 May 26
  } catch (e) {
    return dateStr;
  }
}
class ProductSummaryRow {
  final String productName;
  final int loaded;
  final int unloaded;
  final int sold;
  final int damaged;
  final int foc;
  ProductSummaryRow({
    required this.productName,
    required this.loaded,
    required this.unloaded,
    required this.sold,
    required this.damaged,
    this.foc = 0,
  });
}
class TransferProductRow {
  final String productName;
  final String transferTo;
  final String routeOrExecutive;
  int loadedQty;
  int unloadedQty;
  final String transferId;
  final String status;
  final String addedDate;
  int get balance => loadedQty - unloadedQty;
  TransferProductRow({
    required this.productName,
    required this.transferTo,
    required this.routeOrExecutive,
    required this.loadedQty,
    required this.unloadedQty,
    required this.transferId,
    required this.status,
    this.addedDate = '',
  });
}

class StaffModel {
  final String id;
  final String name;
  final String jobRole;
  final String routeNumber;
  StaffModel({
    required this.id,
    required this.name,
    required this.jobRole,
    required this.routeNumber,
  });
  String get displayLabel =>
      routeNumber.isNotEmpty ? '$routeNumber – $name' : name;
}

class SalesProductRow {
  final String productName;
  final String category;
  int quantity;
  SalesProductRow({
    required this.productName,
    required this.category,
    required this.quantity,
  });
}

class CouponRow {
  final String couponName;
  int redeemedCount;
  CouponRow({required this.couponName, required this.redeemedCount});
}
class CouponBookRow {
  final String couponName;
  int quantity;
  CouponBookRow({required this.couponName, required this.quantity});
}
class SalesSummary {
  int filledFiveGallon;
  int returnBottles;
  int loadedFiveGallon;
  int unloadedFiveGallon;
  int couponRedeemedTotal;        // ← ADD THIS
  int mFocBottles;      // ← NEW
  int focBottles;
  List<ProductSummaryRow> productSummaryRows;
  List<CouponRow> coupons;
  List<CouponBookRow> couponBooks; // ← ADD THIS
  int damagedFilled;
  int damagedEmpty;
  SalesSummary({
    this.filledFiveGallon = 0,
    this.returnBottles = 0,
    this.loadedFiveGallon = 0,
    this.unloadedFiveGallon = 0,
    this.couponRedeemedTotal = 0,        // ← ADD THIS
    this.mFocBottles = 0,           // ← NEW
    this.focBottles = 0,
    List<ProductSummaryRow>? productSummaryRows,
    List<CouponRow>? coupons,
    List<CouponBookRow>? couponBooks,    // ← ADD THIS
    this.damagedFilled = 0,
    this.damagedEmpty = 0,
  })  : productSummaryRows = productSummaryRows ?? [],
        coupons = coupons ?? [],
        couponBooks = couponBooks ?? [];  // ← ADD THIS
}

// ═══════════════════════════════════════════════════════════════════════════════
// PAGE
// ═══════════════════════════════════════════════════════════════════════════════

class StockTransferReportPage extends StatefulWidget {
  const StockTransferReportPage({super.key});
  @override
  State<StockTransferReportPage> createState() =>
      _StockTransferReportPageState();
}

class _StockTransferReportPageState extends State<StockTransferReportPage> {
  // ── shared ────────────────────────────────────────────────────────────────
  DateTime _selectedDate = DateTime.now();
  List<Map<String, dynamic>> _regions = [];

  // ── transfer ──────────────────────────────────────────────────────────────
  String? _selectedRegionId;
  String? _selectedRegionName;
  String _searchMode = 'route';
  final TextEditingController _searchCtrl = TextEditingController();
  bool _isLoadingTransfer = false;
  bool _hasSearchedTransfer = false;
  List<TransferDocRow> _loadedRows = [];    // ← REPLACE _rows
  List<TransferDocRow> _unloadedRows = [];
  List<TransferProductRow> _rows = [];
  int get _totalLoaded => _rows.fold(0, (s, r) => s + r.loadedQty);
  int get _totalUnloaded => _rows.fold(0, (s, r) => s + r.unloadedQty);
  int get _totalBalance => _totalLoaded - _totalUnloaded;

  // ── sales ─────────────────────────────────────────────────────────────────
  String _salesTab = 'staff'; // staff or route
  bool _isLoadingSales = false;
  bool _hasSearchedSales = false;
  SalesSummary? _salesSummary;
  List<StaffModel> _staffList = [];
  List<StaffModel> _filteredStaffList = [];
  StaffModel? _selectedStaff;
  final TextEditingController _staffSearchCtrl = TextEditingController();
  bool _isLoadingStaff = false;
  bool _showStaffDropdown = false;

  // route sales
  String? _selectedSalesRegionId;
  String? _selectedSalesRegionName;
  final TextEditingController _routeSearchCtrl = TextEditingController();

  // ── summary overlay ───────────────────────────────────────────────────────
  bool _showSummaryOverlay = false;

  @override
  void initState() {
    super.initState();
    _fetchRegions();
    _fetchStaff();
    _staffSearchCtrl.addListener(_onStaffSearchChanged);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _staffSearchCtrl.dispose();
    _routeSearchCtrl.dispose();
    super.dispose();
  }

  // ── fetch regions ─────────────────────────────────────────────────────────
  Future<void> _fetchRegions() async {
    try {
      final snap =
      await FirebaseFirestore.instance.collection('REGIONS').get();
      setState(() {
        _regions = snap.docs.map((d) {
          final data = d.data();
          return {
            'id': (data['REGION_ID'] ?? d.id) as String,
            'name': (data['REGION_NAME'] ?? '') as String,
          };
        }).toList();
      });
    } catch (e) {
      debugPrint('Region fetch error: $e');
    }
  }

  // ── fetch staff (SALESMAN AND DRIVER ONLY) ─────────────────────────────────
  Future<void> _fetchStaff() async {
    setState(() => _isLoadingStaff = true);
    try {
      final snap = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver', 'Sales Executive'])
          .where('STATUS', isEqualTo: 'ACTIVE')
          .get();
      final list = snap.docs.map((d) {
        final data = d.data();
        return StaffModel(
          id: (data['STAFF_ID'] ?? '') as String,
          name: (data['STAFF_NAME'] ?? '') as String,
          jobRole: (data['STAFF_JOB_ROLE'] ?? '') as String,
          routeNumber: (data['ROUTE_NUMBER'] ?? data['STAFF_PHONE_NUMBER'] ?? '') as String,
        );
      }).toList();
      list.sort((a, b) {
        final order = {'Salesman': 0, 'Driver': 1};
        return (order[a.jobRole] ?? 9).compareTo(order[b.jobRole] ?? 9);
      });
      setState(() {
        _staffList = list;
        _filteredStaffList = list;
        _isLoadingStaff = false;
      });
    } catch (e) {
      debugPrint('Staff fetch error: $e');
      setState(() => _isLoadingStaff = false);
    }
  }
// ── NEW: fetch current stock for the summary overlay ─────────────────────
  Map<String, List<Map<String, dynamic>>> _currentStock = {};
  bool _isLoadingStock = false;
// ── NEW: Fetch Daily Closing Status ─────────────────────────────────────
  bool _isLoadingClosing = false;
  String? _closingStatus = null;
  String? _closingAddedBy = null;
  String? _closingDateTime = null;
  Future<void> _fetchDailyClosing() async {
    setState(() {
      _isLoadingClosing = true;
      _closingStatus = null;
      _closingAddedBy = null;
      _closingDateTime = null;
    });

    try {
      final dateStr = _dayStr(_selectedDate, '').split(' ')[0]; // YYYY-MM-DD

      Query<Map<String, dynamic>> query = FirebaseFirestore.instance
          .collection('DAILY_CLOSING')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: dateStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: '$dateStr\uf8ff');

      // Route Mode
      if (_searchMode == 'route' && _searchCtrl.text.trim().isNotEmpty) {
        query = query.where('ADDED_ROUTE_NUMBER', isEqualTo: _searchCtrl.text.trim());
      }
      // Executive Mode
      else if (_searchMode == 'exec' && _searchCtrl.text.trim().isNotEmpty) {
        query = query.where('ADDED_EXECUTIVE_NAME', isEqualTo: _searchCtrl.text.trim());
      }

      final snap = await query.get();

      if (snap.docs.isNotEmpty) {
        final data = snap.docs.first.data();
        setState(() {
          _closingStatus = (data['STATUS'] ?? 'Unknown') as String;
          _closingAddedBy = (data['ADDED_NAME'] ?? 'N/A') as String;
          _closingDateTime = (data['ADDED_DATE'] ?? '') as String;
        });
      } else {
        setState(() {
          _closingStatus = 'Not Closed';
        });
      }
    } catch (e) {
      debugPrint('Daily Closing fetch error: $e');
      setState(() => _closingStatus = 'Error');
    } finally {
      setState(() => _isLoadingClosing = false);
    }
  }
  Future<void> _fetchCurrentStock() async {
    setState(() {
      _isLoadingStock = true;
      _currentStock = {};
    });

    try {
      Query<Map<String, dynamic>> stockQuery =
      FirebaseFirestore.instance.collection('STOCKS');

      if (_salesTab == 'staff' && _selectedStaff != null) {
        stockQuery = stockQuery.where('TYPE_ID', isEqualTo: _selectedStaff!.id);
      } else if (_salesTab == 'route') {
        final routeVal = _routeSearchCtrl.text.trim();
        stockQuery = stockQuery.where('TYPE', isEqualTo: 'Route');
        if (routeVal.isNotEmpty) {
          stockQuery = stockQuery.where('TYPE_NAME', isEqualTo: routeVal);
        }
      }

      final stockSnap = await stockQuery.get();
      final Map<String, List<Map<String, dynamic>>> grouped = {};

      const skipCategories = {
        'Spare Parts',
        'Empty Gallon Damage Bottle',
        'Five Gallon Filled Damage Bottle',
      };

      for (final doc in stockSnap.docs) {
        final prodSnap = await FirebaseFirestore.instance
            .collection('STOCKS')
            .doc(doc.id)
            .collection('PRODUCTS')
            .get();

        for (final pDoc in prodSnap.docs) {
          final pData = pDoc.data();

          final category = (pData['PRODUCT_CATEGORY_NAME'] ?? 'Others') as String;
          if (skipCategories.contains(category)) continue;

          final name = (pData['PRODUCT_NAME'] ?? pData['NAME'] ?? '') as String;
          final stockVal = (pData['STOCK'] ?? 0) as int;
          if (name.isEmpty) continue;

          grouped[category] ??= [];
          final existing = grouped[category]!.indexWhere((e) => e['name'] == name);
          if (existing >= 0) {
            grouped[category]![existing]['stock'] =
                grouped[category]![existing]['stock'] + stockVal;
          } else {
            grouped[category]!.add({'name': name, 'stock': stockVal});
          }
        }
      }

      setState(() {
        _currentStock = grouped;
        _isLoadingStock = false;
      });
    } catch (e) {
      debugPrint('Stock fetch error: $e');
      setState(() => _isLoadingStock = false);
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Stock error: $e')));
      }
    }
  }
  void _onStaffSearchChanged() {
    final q = _staffSearchCtrl.text.toLowerCase();
    setState(() {
      _filteredStaffList = _staffList.where((s) {
        return s.name.toLowerCase().contains(q) ||
            s.routeNumber.toLowerCase().contains(q);
      }).toList();
    });
  }

  // ── date picker ───────────────────────────────────────────────────────────
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  // ── generate transfer (unchanged) ────────────────────────────────────────
  Future<void> _generateTransfer() async {
    if (_selectedRegionId == null) {
      _snack('Please select a region first');
      return;
    }
    setState(() {
      _isLoadingTransfer = true;
      _hasSearchedTransfer = false;
      _loadedRows = [];
      _unloadedRows = [];
    });
    try {
      final start = _dayStr(_selectedDate, '00:00:00');
      final end   = _dayStr(_selectedDate, '23:59:59');

      Query<Map<String, dynamic>> query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('REGION_ID', isEqualTo: _selectedRegionId)
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: start)
          .where('ADDED_DATE', isLessThanOrEqualTo: end);

      final searchVal = _searchCtrl.text.trim();
      if (searchVal.isNotEmpty) {
        query = _searchMode == 'route'
            ? query.where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: searchVal)
            : query.where('SALES_EXECUTIVE_NAME', isEqualTo: searchVal);
      }

      final snap = await query.get();

      final List<TransferDocRow> loaded   = [];
      final List<TransferDocRow> unloaded = [];

      for (final doc in snap.docs) {
        final data      = doc.data();
        final tType     = (data['TRANSFER_TYPE'] ?? '') as String;
        final fromName  = (data['ADDED_BY_NAME'] ?? 'Unknown') as String;
        final addedDate = (data['ADDED_DATE'] ?? '') as String;
        final isL = tType == 'LOADED';
        final isU = tType == 'UNLOADED';

        void addRow(String productName, int qty, List<TransferDocRow> target) {
          if (qty <= 0 || productName.isEmpty) return;
          target.add(TransferDocRow(
            productName:  productName,
            fromName:     fromName,
            quantity:     qty,
            addedDate:    addedDate,
            transferType: tType,
          ));
        }

        final target = isL ? loaded : isU ? unloaded : null;
        if (target == null) continue;

        final f5 = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        addRow('Filled 5 Gallon Bottle', f5, target);

        final e5 = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        addRow('Empty 5 Gallon Bottle', e5, target);

        for (final item in (data['OTHER_PRODUCTS'] as List<dynamic>? ?? [])) {
          final p    = item as Map<String, dynamic>;
          final qty  = (p['quantity'] ?? 0) as int;
          final name = (p['productName'] ?? '') as String;
          addRow(name, qty, target);
        }
      }

      setState(() {
        _loadedRows        = loaded;
        _unloadedRows      = unloaded;
        _isLoadingTransfer = false;
        _hasSearchedTransfer = true;
      });

      await _fetchDailyClosing();
    } catch (e) {
      setState(() => _isLoadingTransfer = false);
      _snack('Error: $e');
    }
  }

  void _accumulate({
    required Map<String, TransferProductRow> map,
    required String productName,
    required String transferTo,
    required String routeOrExec,
    required int loaded,
    required int unloaded,
    required String transferId,
    required String status,
    required String addedDate,
  }) {
    final key = '$productName||$transferTo||$routeOrExec';
    if (map.containsKey(key)) {
      map[key]!.loadedQty += loaded;
      map[key]!.unloadedQty += unloaded;
    } else {
      map[key] = TransferProductRow(
        productName: productName,
        transferTo: transferTo,
        routeOrExecutive: routeOrExec,
        loadedQty: loaded,
        unloadedQty: unloaded,
        transferId: transferId,
        status: status,
        addedDate: addedDate,
      );
    }
  }
  DataRow _buildDocRow(TransferDocRow r) {
    return DataRow(cells: [
      DataCell(SizedBox(
        width: 140,
        child: Text(r.productName,
            style: const TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis),
      )),
      DataCell(SizedBox(
        width: 110,
        child: Text(r.fromName,
            style: const TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis),
      )),
      DataCell(Text(
        '${r.quantity}',
        style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1D4ED8)),
      )),
      DataCell(Text(
        _format12Hour(r.addedDate),
        style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
      )),
    ]);
  }
  // ── generate sales ────────────────────────────────────────────────────────
  Future<void> _generateSales() async {
    setState(() {
      _isLoadingSales = true;
      _hasSearchedSales = false;
      _salesSummary = null;
    });
    try {
      final startStr = _dayStr(_selectedDate, '00:00:00');
      final endStr   = _dayStr(_selectedDate, '23:59:59');

      // ── BILLS query (unchanged logic) ─────────────────────────────────
      final billsQuery = FirebaseFirestore.instance.collection('BILLS')
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr)
          .where('STATUS', isEqualTo: 'COMPLETED');

      Query<Map<String, dynamic>> query = billsQuery;
      if (_salesTab == 'staff') {
        if (_selectedStaff == null) {
          _snack('Please select a staff member');
          setState(() => _isLoadingSales = false);
          return;
        }
        query = query.where('ADDED_BY_ID', isEqualTo: _selectedStaff!.id);
      } else {
        if (_selectedSalesRegionId == null) {
          _snack('Please select a region first');
          setState(() => _isLoadingSales = false);
          return;
        }
        query = query.where('REGION_ID', isEqualTo: _selectedSalesRegionId);
        final routeVal = _routeSearchCtrl.text.trim();
        if (routeVal.isNotEmpty) {
          query = query.where('ROUTE_NUMBER', isEqualTo: routeVal);
        }
      }

      final billsSnap = await query.get();

      int filledFiveGallonSold = 0;
      int returnBottles        = 0;
      int mFocBottlesTotal = 0;     // ← NEW
      int focBottlesTotal = 0;
      final Map<String, int>        billsProductSold  = {}; // productName → sold qty
      final Map<String, CouponRow>  couponMap         = {};
      int totalCouponRedeemed = 0;
      final Map<String, CouponBookRow> couponBookMap = {};
      for (final doc in billsSnap.docs) {
        final data = doc.data();
        filledFiveGallonSold += (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        returnBottles        += (data['RETURN_BOTTLES'] ?? 0) as int;
        mFocBottlesTotal += (data['M_FOC_BOTTLES'] ?? 0) as int;
        focBottlesTotal += (data['FOC_BOTTLES'] ?? 0) as int;
        // coupons
        for (final c in (data['COUPON_DETAILS'] as List<dynamic>? ?? [])) {
          final cm    = c as Map<String, dynamic>;
          final cName = (cm['coupon_name']    ?? '') as String;
          final cCnt  = (cm['redeemed_count'] ?? 0)  as int;
          if (cName.isNotEmpty && cCnt > 0) {
            couponMap.containsKey(cName)
                ? couponMap[cName]!.redeemedCount += cCnt
                : couponMap[cName] = CouponRow(couponName: cName, redeemedCount: cCnt);
            totalCouponRedeemed += cCnt; // ← sum for five gallon row
          }
        }

        // COUPON_DATA map → Coupon Book Sale
        final couponData = (data['COUPON_DATA'] as Map<String, dynamic>? ?? {});
        for (final entry in couponData.entries) {
          final cb   = entry.value as Map<String, dynamic>;
          final name = (cb['NAME']     ?? '') as String;
          final qty  = (cb['QUANTITY'] ?? 0)  as int;
          if (name.isNotEmpty && qty > 0) {
            couponBookMap.containsKey(name)
                ? couponBookMap[name]!.quantity += qty
                : couponBookMap[name] = CouponBookRow(couponName: name, quantity: qty);
          }
        }

        // products sold
        final productsMap = (data['PRODUCTS'] as Map<String, dynamic>? ?? {});
        for (final entry in productsMap.entries) {
          final p     = entry.value as Map<String, dynamic>;
          final pName = (p['NAME'] ?? entry.key) as String;
          final pQty  = (p['QUANTITY'] ?? 0) as int;
          final pFoc  = (p['FOC'] ?? p['FOC_QUANTITY'] ?? 0) as int;
          if (pQty > 0 && pName.isNotEmpty) {
            billsProductSold[pName] = (billsProductSold[pName] ?? 0) + pQty;
          }
        }
      }

      // ── STOCK TRANSFER fetch (same date, same region/staff) ───────────
      // Fetch loaded & unloaded transfers for the day
      Query<Map<String, dynamic>> transferQuery = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endStr);

      if (_salesTab == 'staff' && _selectedStaff != null) {
        if (_selectedStaff!.jobRole == 'Sales Executive') {
          // Executive: TRANSFER_TO_EXECUTIVE_ID filter
          transferQuery = transferQuery.where(
              'TRANSFER_TO_EXECUTIVE_ID', isEqualTo: _selectedStaff!.id);
        } else {
          // Salesman / Driver: route number filter
          if (_selectedStaff!.routeNumber.isNotEmpty) {
            transferQuery = transferQuery.where(
                'TRANSFER_TO_ROUTE_NUMBER', isEqualTo: _selectedStaff!.routeNumber);
          }
        }
      } else if (_salesTab == 'route' && _selectedSalesRegionId != null) {
        transferQuery = transferQuery.where(
            'REGION_ID', isEqualTo: _selectedSalesRegionId);
        final routeVal = _routeSearchCtrl.text.trim();
        if (routeVal.isNotEmpty) {
          transferQuery = transferQuery.where(
              'TRANSFER_TO_ROUTE_NUMBER', isEqualTo: routeVal);
        }
      }

      final transferSnap = await transferQuery.get();

      // productName → {loaded, unloaded}
      final Map<String, Map<String, int>> transferMap = {};

      int loadedFiveGallon   = 0;
      int unloadedFiveGallon = 0;

      for (final doc in transferSnap.docs) {
        final data  = doc.data();
        final tType = (data['TRANSFER_TYPE'] ?? '') as String;
        final isL   = tType == 'LOADED';
        final isU   = tType == 'UNLOADED';

        // Five gallon
        final f5 = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        if (f5 > 0) {
          if (isL) loadedFiveGallon   += f5;
          if (isU) unloadedFiveGallon += f5;
        }

        // Other products
        for (final item in (data['OTHER_PRODUCTS'] as List<dynamic>? ?? [])) {
          final p    = item as Map<String, dynamic>;
          final qty  = (p['quantity']    ?? 0) as int;
          final name = (p['productName'] ?? '') as String;
          if (qty <= 0 || name.isEmpty) continue;
          transferMap[name] ??= {'loaded': 0, 'unloaded': 0};
          if (isL) transferMap[name]!['loaded']   = transferMap[name]!['loaded']!   + qty;
          if (isU) transferMap[name]!['unloaded'] = transferMap[name]!['unloaded']! + qty;
        }
      }

      // ── DAMAGE fetch (FIXED for String ADDED_DATE) ─────────────────────
      int damagedFilled = 0;
      int damagedEmpty = 0;

      print('🔍 DAMAGE DEBUG START - Tab: $_salesTab | Date: ${_selectedDate.toIso8601String().split('T')[0]}');

      Query damageQuery = FirebaseFirestore.instance.collection('MARK_DAMAGE');

      // String-based date filtering (YYYY-MM-DD)
      final dateStr = '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}';

      print('📅 Searching for date string: $dateStr');

      if (_salesTab == 'staff' && _selectedStaff != null) {
        print('👤 Staff Mode - ADDED_BY: ${_selectedStaff!.id}');
        damageQuery = damageQuery.where('ADDED_BY', isEqualTo: _selectedStaff!.id);
      }
      else if (_salesTab == 'route' && _selectedSalesRegionId != null) {
        print('🛣️ Route Mode - Region: $_selectedSalesRegionId');
        damageQuery = damageQuery.where('REGION_ID', isEqualTo: _selectedSalesRegionId);

        final routeVal = _routeSearchCtrl.text.trim();
        if (routeVal.isNotEmpty) {
          print('🔢 Route Number: $routeVal');
          damageQuery = damageQuery.where('ROUTE_NUMBER', arrayContains: routeVal);
        }

        // Optional: Filter by Driver only
        // damageQuery = damageQuery.where('ADDED_BY_TYPE', isEqualTo: 'Driver');
      }

      // String date filter using prefix match
      damageQuery = damageQuery.where('ADDED_DATE', isGreaterThanOrEqualTo: dateStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: '$dateStr\uf8ff');

      print('🚀 Executing Firestore Query...');
      final damageSnap = await damageQuery.get();

      print('📊 Documents fetched: ${damageSnap.docs.length}');

      for (final doc in damageSnap.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final docId = doc.id;

        final filled = (data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final empty  = (data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        final addedDate = data['ADDED_DATE'] ?? 'N/A';
        final addedByType = data['ADDED_BY_TYPE'] ?? 'N/A';

        damagedFilled += filled;
        damagedEmpty += empty;

        print('✅ Doc $docId | Date: $addedDate | Filled: $filled | Empty: $empty | Type: $addedByType');
      }

      print('🎯 FINAL DAMAGE - Filled: $damagedFilled | Empty: $damagedEmpty');
      // ── BUILD ProductSummaryRows ──────────────────────────────────────
      // All product names from transfer + bills combined
      final allProductNames = <String>{
        ...transferMap.keys,
        ...billsProductSold.keys,
      };

      final productSummaryRows = allProductNames.map((name) {
        final tData   = transferMap[name] ?? {'loaded': 0, 'unloaded': 0};
        final sold    = billsProductSold[name] ?? 0;
        return ProductSummaryRow(
          productName: name,
          loaded:   tData['loaded']!,
          unloaded: tData['unloaded']!,
          sold:     sold,
          damaged:  0, // product-level damage not tracked separately
          foc:      tData['foc'] ?? 0,
        );
      }).toList();

      setState(() {
        _salesSummary = SalesSummary(
          filledFiveGallon:    filledFiveGallonSold,
          returnBottles:       returnBottles,
          loadedFiveGallon:    loadedFiveGallon,
          unloadedFiveGallon:  unloadedFiveGallon,
          couponRedeemedTotal: totalCouponRedeemed,          // ← ADD
          mFocBottles: mFocBottlesTotal,      // ← NEW
          focBottles: focBottlesTotal,
          productSummaryRows:  productSummaryRows,
          coupons:             couponMap.values.toList(),
          couponBooks:         couponBookMap.values.toList(), // ← ADD
          damagedFilled:       damagedFilled,
          damagedEmpty:        damagedEmpty,
        );
        _isLoadingSales    = false;
        _hasSearchedSales  = true;
      });
    } catch (e) {
      setState(() => _isLoadingSales = false);
      _snack('Error: $e');
    }
  }

  // ── helpers ───────────────────────────────────────────────────────────────
  String _dayStr(DateTime d, String time) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')} $time';

  void _snack(String msg) {
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // BUILD
  // ═══════════════════════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isWeb = w >= 900;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Stock & Sales Report',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
      ),
      body: Stack(
        children: [
          isWeb
              ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildTransferSection(isWeb: true),
              ),
              Container(
                width: 1.5,
                color: const Color(0xFFE2E8F0),
              ),
              Expanded(
                child: _buildSalesSection(isWeb: true),
              ),
            ],
          )
              : SingleChildScrollView(
            child: Column(
              children: [
                _buildTransferSection(isWeb: false),
                const Divider(
                    thickness: 1.5, color: Color(0xFFE2E8F0)),
                _buildSalesSection(isWeb: false),
              ],
            ),
          ),
          if (_showSummaryOverlay && _salesSummary != null)
            _buildSummaryOverlay(),
        ],
      ),
    );
  }

  // LEFT — STOCK TRANSFER (unchanged)
  Widget _buildTransferSection({required bool isWeb}) {
    return isWeb
        ? Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader(
          icon: Icons.swap_horiz_rounded,
          title: 'Stock Transfer Report',
          color: const Color(0xFF2563EB),
        ),
        _buildTransferFilter(),
        Expanded(
          child: SingleChildScrollView(
            child: _buildTransferBody(),
          ),
        ),
      ],
    )
        : Column(
      children: [
        _sectionHeader(
          icon: Icons.swap_horiz_rounded,
          title: 'Stock Transfer Report',
          color: const Color(0xFF2563EB),
        ),
        _buildTransferFilter(),
        _buildTransferBody(),
      ],
    );
  }

  Widget _buildTransferFilter() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(child: _buildRegionDropdown()),
            const SizedBox(width: 12),
            Expanded(child: _buildDatePicker()),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            _toggleBtn('Route number', 'route'),
            const SizedBox(width: 8),
            _toggleBtn('Executive name', 'exec'),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(
              child: TextField(
                controller: _searchCtrl,
                decoration: InputDecoration(
                  hintText: _searchMode == 'route'
                      ? 'Route number (optional)…'
                      : 'Executive name (optional)…',
                  hintStyle: TextStyle(
                      fontSize: 13, color: Colors.grey.shade400),
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                        color: Colors.grey.shade300, width: 0.8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                        color: Colors.grey.shade300, width: 0.8),
                  ),
                ),
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: _isLoadingTransfer ? null : _generateTransfer,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: _isLoadingTransfer
                  ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: Colors.white))
                  : const Text('Generate',
                  style: TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 14)),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildTransferBody() {
    if (_isLoadingTransfer) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (!_hasSearchedTransfer) {
      return _emptyState(Icons.filter_list_rounded,
          'Select region & date, then tap Generate');
    }
    if (_loadedRows.isEmpty && _unloadedRows.isEmpty) {
      return _emptyState(Icons.inbox_rounded,
          'No approved transfers found for selected filters');
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
          child: Row(children: [
            _metricCard('Total Loaded',
                _loadedRows.fold(0, (s, r) => s + r.quantity),
                const Color(0xFF1D4ED8), const Color(0xFFEFF6FF)),
            const SizedBox(width: 10),
            _metricCard('Total Unloaded',
                _unloadedRows.fold(0, (s, r) => s + r.quantity),
                const Color(0xFF166534), const Color(0xFFF0FDF4)),
            const SizedBox(width: 10),
            _metricCard(
              'Balance',
              _loadedRows.fold(0, (s, r) => s + r.quantity) -
                  _unloadedRows.fold(0, (s, r) => s + r.quantity),
              (_loadedRows.fold(0, (s, r) => s + r.quantity) -
                  _unloadedRows.fold(0, (s, r) => s + r.quantity)) >= 0
                  ? const Color(0xFF1D4ED8)
                  : const Color(0xFF991B1B),
              (_loadedRows.fold(0, (s, r) => s + r.quantity) -
                  _unloadedRows.fold(0, (s, r) => s + r.quantity)) >= 0
                  ? const Color(0xFFEFF6FF)
                  : const Color(0xFFFEF2F2),
            ),
            const SizedBox(width: 10),

            // ==================== FIXED STORE CLOSED CARD ====================
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade200, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.store_outlined,
                            color: Color(0xFF7C3AED), size: 20),
                        const SizedBox(width: 8),
                        const Text(
                          'Store Status',
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: Colors.black87),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (_isLoadingClosing)
                      const Center(
                        child: CircularProgressIndicator(
                            strokeWidth: 2.5, color: Color(0xFF7C3AED)),
                      )
                    else if (_closingStatus != null)
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: (_closingStatus == 'Closed' ||
                                  _closingStatus?.toLowerCase() == 'approved')
                                  ? const Color(0xFFF0FDF4)
                                  : const Color(0xFFFEF2F2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              _closingStatus ?? 'N/A',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: (_closingStatus == 'Closed' ||
                                    _closingStatus?.toLowerCase() == 'approved')
                                    ? const Color(0xFF166534)
                                    : const Color(0xFF991B1B),
                              ),
                            ),
                          ),

                        ],
                      )
                    else
                      const Text(
                        'No closing data found for this date',
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                  ],
                ),
              ),
            ),
            // ==================== END OF STORE CLOSED CARD ====================
          ]),
        ),

        Padding(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
          child: Column(
            children: [
              // ── LOADED TABLE ──────────────────────────
              _buildTransferTable(
                title: 'Loaded',
                color: const Color(0xFF1D4ED8),
                bgColor: const Color(0xFFEFF6FF),
                rows: _loadedRows,
                quantityLabel: 'Loaded',
              ),
              const SizedBox(height: 12),
              // ── UNLOADED TABLE ────────────────────────
              _buildTransferTable(
                title: 'Unloaded',
                color: const Color(0xFF166534),
                bgColor: const Color(0xFFF0FDF4),
                rows: _unloadedRows,
                quantityLabel: 'Unloaded',
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _downloadTransferPdf,
              icon: const Icon(Icons.picture_as_pdf_outlined,
                  size: 18, color: Color(0xFFDC2626)),
              label: const Text('Download Transfer PDF',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFDC2626))),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: const BorderSide(
                    color: Color(0xFFDC2626), width: 1),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                backgroundColor: const Color(0xFFFEF2F2),
              ),
            ),
          ),
        ),
      ],
    );
  }

  DataRow _buildTransferRow(TransferProductRow r) {
    final balColor = r.balance > 0
        ? const Color(0xFF1D4ED8)
        : r.balance < 0
        ? const Color(0xFF991B1B)
        : Colors.grey.shade500;
    return DataRow(cells: [
      DataCell(SizedBox(
        width: 150,
        child: Text(r.productName,
            style: const TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis),
      )),
      DataCell(_badge(
        r.transferTo,
        r.transferTo == 'Route'
            ? const Color(0xFFEFF6FF)
            : const Color(0xFFF0FDF4),
        r.transferTo == 'Route'
            ? const Color(0xFF1D4ED8)
            : const Color(0xFF166534),
      )),
      DataCell(Text(r.routeOrExecutive,
          style: const TextStyle(fontSize: 12))),
      DataCell(Text('${r.loadedQty}',
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1D4ED8)))),
      DataCell(Text('${r.unloadedQty}',
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF166534)))),
      DataCell(Text(
          r.balance >= 0 ? '+${r.balance}' : '${r.balance}',
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: balColor))),
      DataCell(Text(
          _format12Hour(r.addedDate),   // ← Time column
          style: TextStyle(fontSize: 11, color: Colors.grey.shade500))),
    ]);
  }

  // RIGHT — SALES SECTION (modified with tabs)
  Widget _buildSalesSection({required bool isWeb}) {
    return isWeb
        ? Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader(
          icon: Icons.receipt_long_rounded,
          title: 'Sales Report',
          color: const Color(0xFF059669),
        ),
        _buildSalesTabBar(),
        _buildSalesFilter(),
        Expanded(
          child: SingleChildScrollView(
            child: _buildSalesBody(),
          ),
        ),
      ],
    )
        : Column(
      children: [
        _sectionHeader(
          icon: Icons.receipt_long_rounded,
          title: 'Sales Report',
          color: const Color(0xFF059669),
        ),
        _buildSalesTabBar(),
        _buildSalesFilter(),
        _buildSalesBody(),
      ],
    );
  }

  Widget _buildSalesTabBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          _salesTabButton('Staff Sale', 'staff'),
          const SizedBox(width: 8),
          _salesTabButton('Route Sale', 'route'),
        ],
      ),
    );
  }

  Widget _salesTabButton(String label, String tab) {
    final isActive = _salesTab == tab;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _salesTab = tab;
            _hasSearchedSales = false;
            _salesSummary = null;
            if (tab == 'staff') {
              _selectedStaff = null;
            }
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF059669) : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isActive ? Colors.white : Colors.grey.shade700,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSalesFilter() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Text(
                'Date: ${DateFormat('dd MMM yyyy').format(_selectedDate)}',
                style: const TextStyle(fontSize: 13, color: Colors.black87),
              ),
            ),
            TextButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_today_outlined, size: 14),
              label: const Text('Change Date',
                  style: TextStyle(fontSize: 12)),
            ),
          ]),
          const SizedBox(height: 12),

          if (_salesTab == 'staff') ...[
            Row(children: [
              Expanded(child: _buildStaffSearchDropdown()),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: _isLoadingSales ? null : _generateSales,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF059669),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                child: _isLoadingSales
                    ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white))
                    : const Text('Fetch Sales',
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
              ),
            ]),
          ] else ...[
            // Route Sale filters
            Row(children: [
              Expanded(child: _buildSalesRegionDropdown()),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _routeSearchCtrl,
                  decoration: InputDecoration(
                    hintText: 'Route number (optional)',
                    hintStyle:
                    TextStyle(fontSize: 13, color: Colors.grey.shade400),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                          color: Colors.grey.shade300, width: 0.8),
                    ),
                  ),
                ),
              ),
            ]),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoadingSales ? null : _generateSales,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF059669),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: _isLoadingSales
                    ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white))
                    : const Text('Fetch Route Sales',
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSalesRegionDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedSalesRegionId,
      hint: const Text('Select region', style: TextStyle(fontSize: 13)),
      isExpanded: true,
      decoration: InputDecoration(
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 0.8),
        ),
      ),
      items: _regions
          .map((r) => DropdownMenuItem<String>(
        value: r['id'] as String,
        child: Text(r['name'] as String,
            style: const TextStyle(fontSize: 13)),
      ))
          .toList(),
      onChanged: (v) => setState(() {
        _selectedSalesRegionId = v;
        _selectedSalesRegionName =
        _regions.firstWhere((r) => r['id'] == v)['name'] as String;
      }),
    );
  }

  Widget _buildStaffSearchDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => setState(() => _showStaffDropdown = true),
          child: Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(
                  color: _showStaffDropdown
                      ? const Color(0xFF059669)
                      : Colors.grey.shade300,
                  width: _showStaffDropdown ? 1.5 : 0.8),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(children: [
              const Icon(Icons.person_search_outlined,
                  size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Expanded(
                child: _showStaffDropdown
                    ? TextField(
                  controller: _staffSearchCtrl,
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Search staff name or route…',
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: const TextStyle(fontSize: 13),
                )
                    : Text(
                  _selectedStaff != null
                      ? _selectedStaff!.displayLabel
                      : 'Select staff member…',
                  style: TextStyle(
                    fontSize: 13,
                    color: _selectedStaff != null
                        ? Colors.black87
                        : Colors.grey.shade400,
                  ),
                ),
              ),
              if (_selectedStaff != null && !_showStaffDropdown)
                GestureDetector(
                  onTap: () => setState(() {
                    _selectedStaff = null;
                    _staffSearchCtrl.clear();
                  }),
                  child:
                  const Icon(Icons.close, size: 16, color: Colors.grey),
                ),
              if (_showStaffDropdown)
                GestureDetector(
                  onTap: () => setState(() {
                    _showStaffDropdown = false;
                    _staffSearchCtrl.clear();
                    _filteredStaffList = _staffList;
                  }),
                  child: const Icon(Icons.keyboard_arrow_up,
                      size: 18, color: Colors.grey),
                )
              else
                const Icon(Icons.keyboard_arrow_down,
                    size: 18, color: Colors.grey),
            ]),
          ),
        ),
        if (_showStaffDropdown)
          Container(
            constraints: const BoxConstraints(maxHeight: 220),
            margin: const EdgeInsets.only(top: 2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade200),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: _isLoadingStaff
                ? const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()))
                : _filteredStaffList.isEmpty
                ? const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No staff found',
                    style: TextStyle(
                        fontSize: 13, color: Colors.grey)))
                : ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: _filteredStaffList.length,
              itemBuilder: (context, i) {
                final s = _filteredStaffList[i];
                return InkWell(
                  onTap: () => setState(() {
                    _selectedStaff = s;
                    _showStaffDropdown = false;
                    _staffSearchCtrl.clear();
                    _filteredStaffList = _staffList;
                  }),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    child: Row(children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          s.jobRole == 'Driver' ? 'DRV'
                              : s.jobRole == 'Sales Executive' ? 'EXC'
                              : 'SLM',
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF166534),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(s.name,
                                style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500)),
                            if (s.routeNumber.isNotEmpty)
                              Text(s.routeNumber,
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey.shade500)),
                          ],
                        ),
                      ),
                    ]),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildSalesBody() {
    if (_isLoadingSales) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(
            child: CircularProgressIndicator(color: Color(0xFF059669))),
      );
    }
    if (!_hasSearchedSales) {
      return _emptyState(Icons.person_search_outlined,
          _salesTab == 'staff'
              ? 'Select a staff member and tap Fetch Sales'
              : 'Select region & tap Fetch Route Sales');
    }
    if (_salesSummary == null) {
      return _emptyState(Icons.inbox_rounded, 'No sales data found');
    }
    return _buildSalesResults();
  }

  Widget _buildSalesResults() {
    final s = _salesSummary!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              borderRadius: BorderRadius.circular(8),
              border:
              Border.all(color: const Color(0xFF86EFAC), width: 0.8),
            ),
            child: Row(children: [
              const Icon(Icons.person_rounded,
                  size: 16, color: Color(0xFF059669)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _salesTab == 'staff'
                      ? '${_selectedStaff!.displayLabel}  ·  ${DateFormat('dd MMM yyyy').format(_selectedDate)}'
                      : 'Route Sales · ${_selectedSalesRegionName ?? ""} · ${DateFormat('dd MMM yyyy').format(_selectedDate)}',
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF059669)),
                ),
              ),
              if (_hasSearchedSales)
                GestureDetector(
                  onTap: () {
                    setState(() => _showSummaryOverlay = true);


                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      _fetchCurrentStock();
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF059669),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(children: [
                      Icon(Icons.summarize_outlined,
                          size: 13, color: Colors.white),
                      SizedBox(width: 5),
                      Text('Live Data',
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.white)),
                    ]),
                  ),
                ),
            ]),
          ),
          const SizedBox(height: 12),

          Row(children: [
            _metricCard('Filled 5 Gallon', s.filledFiveGallon,
                const Color(0xFF1D4ED8), const Color(0xFFEFF6FF)),
            const SizedBox(width: 8),
            _metricCard('Return Bottles', s.returnBottles,
                const Color(0xFF059669), const Color(0xFFF0FDF4)),
            const SizedBox(width: 8),
            _metricCard('Damaged Filled', s.damagedFilled,
                const Color(0xFF991B1B), const Color(0xFFFEF2F2)),
            const SizedBox(width: 8),
            _metricCard('Damaged Empty', s.damagedEmpty,
                const Color(0xFF92400E), const Color(0xFFFFFBEB)),
            const SizedBox(width: 8),
            _metricCard('M FOC', s.mFocBottles, const Color(0xFF7C3AED), const Color(0xFFF5F3FF)),
            const SizedBox(width: 8),
            _metricCard('FOC', s.focBottles, const Color(0xFFD97706), const Color(0xFFFFFBEB)),
          ]),
          const SizedBox(height: 14),

          if (s.productSummaryRows.isNotEmpty) ...[
            _tableTitle('Product Sales', Icons.inventory_2_outlined,
                const Color(0xFF2563EB)),
            const SizedBox(height: 6),
            _buildSalesTable(
              columns: const ['Product Name', 'Loaded', 'Unloaded', 'Sold', 'FOC'],
              rows: s.productSummaryRows
                  .map((p) => [
                p.productName,
                '${p.loaded}',
                '${p.unloaded}',
                '${p.sold}',
                '${p.foc}',
              ])
                  .toList(),
              colWidths: const [180.0, 70.0, 80.0, 60.0, 60.0],   // ← Updated
              numericCols: const [1, 2, 3, 4],
            ),
            const SizedBox(height: 14),
          ],

          if (s.coupons.isNotEmpty) ...[
            _tableTitle('Coupon Sales', Icons.confirmation_number_outlined,
                const Color(0xFF7C3AED)),
            const SizedBox(height: 6),
            _buildSalesTable(
              columns: const ['Coupon Name', 'Redeemed Count'],
              rows: s.coupons
                  .map((c) => [c.couponName, '${c.redeemedCount}'])
                  .toList(),
              colWidths: const [200.0, 120.0],
              numericCols: const [1],
            ),
            const SizedBox(height: 14),
          ],

          // ── Coupon Book Sale (Main View) ─────────────────────────────
          if (s.couponBooks.isNotEmpty) ...[
            _tableTitle('Coupon Book Sale', Icons.menu_book_outlined,
                const Color(0xFFD97706)),
            const SizedBox(height: 6),
            _buildSalesTable(
              columns: const ['Coupon Book Name', 'Quantity'],
              rows: s.couponBooks
                  .map((cb) => [cb.couponName, '${cb.quantity}'])
                  .toList(),
              colWidths: const [200.0, 100.0],
              numericCols: const [1],
            ),
            const SizedBox(height: 14),
          ],

          if (s.productSummaryRows.isEmpty &&
              s.coupons.isEmpty &&
              s.couponBooks.isEmpty)
            _emptyState(Icons.receipt_long_rounded,
                'No product or coupon sales found'),

          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _downloadSalesPdf,
              icon: const Icon(Icons.picture_as_pdf_outlined,
                  size: 18, color: Color(0xFFDC2626)),
              label: const Text('Download Sales PDF',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFDC2626))),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: const BorderSide(
                    color: Color(0xFFDC2626), width: 1),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                backgroundColor: const Color(0xFFFEF2F2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesTable({
    required List<String> columns,
    required List<List<String>> rows,
    required List<double> colWidths,
    List<int> numericCols = const [],
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200, width: 0.8),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header row ──────────────────────────────────────
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF8F9FB),
                borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
              ),
              child: Row(
                children: columns.asMap().entries.map((e) {
                  final isNum = numericCols.contains(e.key);
                  return SizedBox(
                    width: colWidths[e.key],
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      child: Text(
                        e.value,
                        textAlign: isNum ? TextAlign.center : TextAlign.left,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const Divider(height: 1, thickness: 0.5),

            // ── Data rows ────────────────────────────────────────
            ...rows.asMap().entries.map((rowEntry) {
              final rowIdx = rowEntry.key;
              final row    = rowEntry.value;
              final bg = rowIdx.isOdd
                  ? const Color(0xFFF8F9FB)
                  : Colors.white;
              return Container(
                color: bg,
                child: Row(
                  children: row.asMap().entries.map((e) {
                    final isNum = numericCols.contains(e.key);
                    return SizedBox(
                      width: colWidths[e.key],
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        child: Text(
                          e.value,
                          textAlign: isNum ? TextAlign.center : TextAlign.left,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isNum
                                ? FontWeight.w600
                                : FontWeight.normal,
                            color: isNum
                                ? const Color(0xFF1D4ED8)
                                : Colors.black87,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
  Widget _buildSummaryTable({required List<_SummaryTableRow> rows}) {
    const headerStyle = TextStyle(
        fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF374151));
    const cellStyle   = TextStyle(fontSize: 12);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          // Header row
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: const BoxDecoration(
              color: Color(0xFFF8F9FB),
              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
            ),
            child: Row(children: [
              Expanded(child: Text('Product', style: headerStyle)),
              SizedBox(width: 70, child: Center(child: Text('Loaded',   style: headerStyle))),
              SizedBox(width: 70, child: Center(child: Text('Unloaded', style: headerStyle))),
              SizedBox(width: 55, child: Center(child: Text('Sold',     style: headerStyle))),
              SizedBox(width: 55, child: Center(child: Text('FOC', style: headerStyle))),
              SizedBox(width: 65, child: Center(child: Text('Damaged',  style: headerStyle))),
            ]),
          ),
          const Divider(height: 1, thickness: 0.5),
          // Data rows
          ...rows.asMap().entries.map((entry) {
            final i = entry.key;
            final r = entry.value;
            final bg = i.isOdd ? const Color(0xFFF8F9FB) : Colors.white;
            return Container(
              color: bg,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(children: [
                Expanded(
                  child: Text(r.name,
                      style: cellStyle, overflow: TextOverflow.ellipsis),
                ),
                SizedBox(
                    width: 70,
                    child: Center(
                        child: Text('${r.loaded}',
                            style: cellStyle.copyWith(
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF1D4ED8))))),
                SizedBox(
                    width: 70,
                    child: Center(
                        child: Text('${r.unloaded}',
                            style: cellStyle.copyWith(
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF059669))))),
                SizedBox(
                    width: 55,
                    child: Center(
                        child: Text('${r.sold}',
                            style: cellStyle.copyWith(
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF7C3AED))))),
                SizedBox(width: 55, child: Center(child: Text('${r.foc}',     // ← NEW
                    style: cellStyle.copyWith(fontWeight: FontWeight.w600, color: const Color(0xFFD97706))))),
                SizedBox(
                    width: 65,
                    child: Center(
                        child: Text('${r.damaged}',
                            style: cellStyle.copyWith(
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF991B1B))))),
              ]),
            );
          }),
        ],
      ),
    );
  }
  // Summary Overlay (unchanged)
  Widget _buildSummaryOverlay() {
    final s = _salesSummary!;
    return GestureDetector(
      onTap: () => setState(() => _showSummaryOverlay = false),
      child: Container(
        color: Colors.black54,
        child: Center(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ── Header ──────────────────────────────────────────
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Color(0xFF059669),
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    child: Row(children: [
                      const Icon(Icons.summarize_outlined,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Live Summary',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700)),
                            Text(
                              _salesTab == 'staff'
                                  ? '${_selectedStaff!.name}  ·  ${DateFormat('dd MMM yyyy').format(_selectedDate)}'
                                  : '${_selectedSalesRegionName ?? "Route"} · ${DateFormat('dd MMM yyyy').format(_selectedDate)}',
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                      // Stock refresh button
                      GestureDetector(
                        onTap: () =>
                            setState(() => _showSummaryOverlay = false),
                        child: const Icon(Icons.close,
                            color: Colors.white, size: 18),
                      ),
                    ]),
                  ),

                  // ── Body: Left (summary) + Right (stock) ──────────
                  Flexible(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── LEFT: existing summary ───────────────────
                        Expanded(
                          flex: 5,
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Five Gallon Summary
                                _overlaySection(
                                    'Five Gallon Summary',
                                    const Color(0xFF1D4ED8)),
                                const SizedBox(height: 6),
                                _buildSummaryTable(
                                  rows: [
                                    _SummaryTableRow(
                                      name: 'Filled 5 Gallon Bottle',
                                      loaded: s.loadedFiveGallon,
                                      unloaded: s.unloadedFiveGallon,
                                      sold: s.filledFiveGallon,
                                      damaged: s.damagedFilled,
                                    ),
                                    _SummaryTableRow(
                                      name: 'Return Bottles',
                                      loaded: 0,
                                      unloaded: 0,
                                      sold: s.returnBottles,
                                      damaged: 0,
                                    ),
                                    _SummaryTableRow(name: 'M FOC Bottles', loaded: 0, unloaded: 0, sold: s.mFocBottles, damaged: 0),
                                    _SummaryTableRow(name: 'FOC Bottles', loaded: 0, unloaded: 0, sold: s.focBottles, damaged: 0),
                                    _SummaryTableRow(
                                      name: 'Coupon Sale (Redeemed)',
                                      loaded: 0,
                                      unloaded: 0,
                                      sold: s.couponRedeemedTotal,
                                      damaged: 0,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),

                                // Other Products
                                if (s.productSummaryRows.isNotEmpty) ...[
                                  _overlaySection(
                                      'Products', const Color(0xFF2563EB)),
                                  const SizedBox(height: 6),
                                  _buildSummaryTable(
                                    rows: s.productSummaryRows
                                        .map((p) => _SummaryTableRow(
                                      name: p.productName,
                                      loaded: p.loaded,
                                      unloaded: p.unloaded,
                                      sold: p.sold,
                                      damaged: p.damaged,
                                      foc: p.foc,
                                    ))
                                        .toList(),
                                  ),
                                  const SizedBox(height: 12),
                                ],

                                // Coupons
                                if (s.coupons.isNotEmpty) ...[
                                  _overlaySection('Coupon Sales',
                                      const Color(0xFF7C3AED)),
                                  const SizedBox(height: 6),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                      BorderRadius.circular(8),
                                      border: Border.all(
                                          color: Colors.grey.shade200),
                                    ),
                                    child: Column(
                                      children:
                                      s.coupons.asMap().entries.map((e) {
                                        final c = e.value;
                                        final bg = e.key.isOdd
                                            ? const Color(0xFFF8F9FB)
                                            : Colors.white;
                                        return Container(
                                          color: bg,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 8),
                                          child: Row(children: [
                                            const Icon(
                                                Icons
                                                    .confirmation_number_outlined,
                                                size: 12,
                                                color: Color(0xFF7C3AED)),
                                            const SizedBox(width: 6),
                                            Expanded(
                                              child: Text(c.couponName,
                                                  style: const TextStyle(
                                                      fontSize: 12)),
                                            ),
                                            Container(
                                              padding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 3),
                                              decoration: BoxDecoration(
                                                color:
                                                const Color(0xFFF5F3FF),
                                                borderRadius:
                                                BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                '${c.redeemedCount}',
                                                style: const TextStyle(
                                                    fontSize: 11,
                                                    fontWeight:
                                                    FontWeight.w700,
                                                    color:
                                                    Color(0xFF7C3AED)),
                                              ),
                                            ),
                                          ]),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                ],

                                // Coupon Books
                                if (s.couponBooks.isNotEmpty) ...[
                                  _overlaySection('Coupon Book Sale',
                                      const Color(0xFFD97706)),
                                  const SizedBox(height: 6),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                      BorderRadius.circular(8),
                                      border: Border.all(
                                          color: Colors.grey.shade200),
                                    ),
                                    child: Column(children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 7),
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFF8F9FB),
                                          borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(8)),
                                        ),
                                        child: Row(children: [
                                          Expanded(
                                            child: Text('Name',
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight:
                                                    FontWeight.w700,
                                                    color:
                                                    Colors.grey.shade700)),
                                          ),
                                          Text('Qty',
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w700,
                                                  color:
                                                  Colors.grey.shade700)),
                                        ]),
                                      ),
                                      const Divider(height: 1, thickness: 0.5),
                                      ...s.couponBooks.asMap().entries.map(
                                              (e) {
                                            final cb = e.value;
                                            final bg = e.key.isOdd
                                                ? const Color(0xFFF8F9FB)
                                                : Colors.white;
                                            return Container(
                                              color: bg,
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 12, vertical: 8),
                                              child: Row(children: [
                                                const Icon(
                                                    Icons.menu_book_outlined,
                                                    size: 12,
                                                    color: Color(0xFFD97706)),
                                                const SizedBox(width: 6),
                                                Expanded(
                                                    child: Text(cb.couponName,
                                                        style: const TextStyle(
                                                            fontSize: 12))),
                                                Container(
                                                  padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 3),
                                                  decoration: BoxDecoration(
                                                    color:
                                                    const Color(0xFFFFFBEB),
                                                    borderRadius:
                                                    BorderRadius.circular(6),
                                                  ),
                                                  child: Text('${cb.quantity}',
                                                      style: const TextStyle(
                                                          fontSize: 11,
                                                          fontWeight:
                                                          FontWeight.w700,
                                                          color: Color(
                                                              0xFFD97706))),
                                                ),
                                              ]),
                                            );
                                          }),
                                    ]),
                                  ),
                                  const SizedBox(height: 12),
                                ],

                                // Download button
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      setState(
                                              () => _showSummaryOverlay = false);
                                      _downloadSalesPdf();
                                    },
                                    icon: const Icon(
                                        Icons.picture_as_pdf_outlined,
                                        size: 14),
                                    label: const Text('Download PDF',
                                        style: TextStyle(fontSize: 13)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                      const Color(0xFFDC2626),
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(8)),
                                      elevation: 0,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // ── DIVIDER ──────────────────────────────────
                        Container(
                          width: 1,
                          color: const Color(0xFFE2E8F0),
                        ),

                        // ── RIGHT: Current Stock ──────────────────────
                        Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Stock header
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 10),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFF0FDF4),
                                  border: Border(
                                      bottom: BorderSide(
                                          color: Color(0xFFBBF7D0),
                                          width: 0.8)),
                                ),
                                child: Row(children: [
                                  const Icon(Icons.inventory_2_outlined,
                                      size: 14,
                                      color: Color(0xFF059669)),
                                  const SizedBox(width: 6),
                                  const Expanded(
                                    child: Text('Current Stock',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF059669))),
                                  ),
                                  if (_isLoadingStock)
                                    const SizedBox(
                                      width: 12,
                                      height: 12,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 1.5,
                                          color: Color(0xFF059669)),
                                    )
                                  else
                                    GestureDetector(
                                      onTap: _fetchCurrentStock,
                                      child: const Icon(Icons.refresh,
                                          size: 14,
                                          color: Color(0xFF059669)),
                                    ),
                                ]),
                              ),

                              // Stock content
                              Flexible(
                                child: _currentStock.isEmpty &&
                                    !_isLoadingStock
                                    ? GestureDetector(
                                  onTap: _fetchCurrentStock,
                                  child: Container(
                                    padding: const EdgeInsets.all(20),
                                    child: Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                              Icons
                                                  .inventory_2_outlined,
                                              size: 32,
                                              color:
                                              Colors.grey.shade300),
                                          const SizedBox(height: 8),
                                          Text('Tap to load stock',
                                              style: TextStyle(
                                                  fontSize: 11,
                                                  color: Colors
                                                      .grey.shade400)),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                                    : SingleChildScrollView(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: _buildStockCategoryWidgets(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Stock category widgets ──────────────────────────────────────────────
  List<Widget> _buildStockCategoryWidgets() {
    // Category display order & colors
    final categoryOrder = [
      'Five Gallon Bottle',
      'Pet Bottles',
      'Accessories',
      'Service',
    ];
    final categoryColors = {
      'Five Gallon Bottle': const Color(0xFF1D4ED8),
      'Pet Bottles':        const Color(0xFF059669),
      'Accessories':        const Color(0xFF7C3AED),
      'Service':            const Color(0xFFD97706),
    };
    final categoryBg = {
      'Five Gallon Bottle': const Color(0xFFEFF6FF),
      'Pet Bottles':        const Color(0xFFF0FDF4),
      'Accessories':        const Color(0xFFF5F3FF),
      'Service':            const Color(0xFFFFFBEB),
    };

    final widgets = <Widget>[];

    // Show ordered categories first, then any remaining
    final shown = <String>{};
    final orderedKeys = [
      ...categoryOrder.where(_currentStock.containsKey),
      ..._currentStock.keys.where((k) => !categoryOrder.contains(k)),
    ];

    for (final cat in orderedKeys) {
      if (shown.contains(cat)) continue;
      shown.add(cat);
      final items = _currentStock[cat] ?? [];
      final color = categoryColors[cat] ?? const Color(0xFF374151);
      final bg    = categoryBg[cat]    ?? const Color(0xFFF8F9FB);

      widgets.add(
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(children: [
            // Category header
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8)),
              ),
              child: Row(children: [
                Container(
                    width: 3,
                    height: 11,
                    color: color,
                    margin: const EdgeInsets.only(right: 6)),
                Expanded(
                  child: Text(cat,
                      style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: color)),
                ),
              ]),
            ),
            const Divider(height: 1, thickness: 0.5),
            // Product rows
            ...items.asMap().entries.map((e) {
              final item = e.value;
              final rowBg = e.key.isOdd
                  ? const Color(0xFFF8F9FB)
                  : Colors.white;
              final stock = item['stock'] as int;
              return Container(
                color: rowBg,
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 7),
                child: Row(children: [
                  Expanded(
                    child: Text(item['name'] as String,
                        style: const TextStyle(fontSize: 11),
                        overflow: TextOverflow.ellipsis),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: stock > 0 ? bg : const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      '$stock',
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: stock > 0
                              ? color
                              : const Color(0xFF991B1B)),
                    ),
                  ),
                ]),
              );
            }),
          ]),
        ),
      );
    }

    if (widgets.isEmpty) {
      widgets.add(Center(
        child: Text('No stock data',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade400)),
      ));
    }

    return widgets;
  }

  Widget _summaryRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 13, color: Colors.black87)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(value,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: color)),
        ),
      ],
    );
  }

  Widget _overlaySection(String title, Color color) {
    return Row(children: [
      Container(width: 4, height: 14, color: color,
          margin: const EdgeInsets.only(right: 8)),
      Text(title,
          style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: color)),
    ]);
  }

  // Shared widgets (unchanged)
  Widget _sectionHeader({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 10),
        Text(title,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: color)),
      ]),
    );
  }

  Widget _buildRegionDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedRegionId,
      hint: const Text('Select region', style: TextStyle(fontSize: 13)),
      isExpanded: true,
      decoration: InputDecoration(
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 0.8),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 0.8),
        ),
      ),
      items: _regions
          .map((r) => DropdownMenuItem<String>(
        value: r['id'] as String,
        child: Text(r['name'] as String,
            style: const TextStyle(fontSize: 13)),
      ))
          .toList(),
      onChanged: (v) => setState(() {
        _selectedRegionId = v;
        _selectedRegionName =
        _regions.firstWhere((r) => r['id'] == v)['name'] as String;
      }),
    );
  }

  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: _pickDate,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300, width: 0.8),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(children: [
          const Icon(Icons.calendar_today_outlined,
              size: 16, color: Colors.grey),
          const SizedBox(width: 8),
          Text(DateFormat('dd MMM yyyy').format(_selectedDate),
              style: const TextStyle(fontSize: 13)),
        ]),
      ),
    );
  }

  Widget _toggleBtn(String label, String mode) {
    final active = _searchMode == mode;
    return GestureDetector(
      onTap: () => setState(() {
        _searchMode = mode;
        _searchCtrl.clear();
      }),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF2563EB) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? const Color(0xFF2563EB) : Colors.grey.shade300,
            width: 0.8,
          ),
        ),
        child: Text(label,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: active ? Colors.white : Colors.grey.shade700)),
      ),
    );
  }

  Widget _metricCard(
      String label, int value, Color textColor, Color bgColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        decoration: BoxDecoration(
            color: bgColor, borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: TextStyle(
                    fontSize: 10,
                    color: textColor.withOpacity(0.75),
                    fontWeight: FontWeight.w500)),
            const SizedBox(height: 4),
            Text('$value',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: textColor)),
          ],
        ),
      ),
    );
  }

  Widget _tableTitle(String title, IconData icon, Color color) {
    return Row(children: [
      Icon(icon, size: 14, color: color),
      const SizedBox(width: 6),
      Text(title,
          style: TextStyle(
              fontSize: 13, fontWeight: FontWeight.w700, color: color)),
    ]);
  }

  Widget _badge(String text, Color bg, Color fg) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration:
    BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
    child: Text(text,
        style: TextStyle(
            fontSize: 11, fontWeight: FontWeight.w500, color: fg)),
  );

  Widget _emptyState(IconData icon, String msg) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 28),
    child: Center(
      child: Column(children: [
        Icon(icon, size: 40, color: Colors.grey.shade300),
        const SizedBox(height: 10),
        Text(msg,
            style: TextStyle(
                fontSize: 13, color: Colors.grey.shade400),
            textAlign: TextAlign.center),
      ]),
    ),
  );

  // PDF functions (unchanged)
  Future<void> _downloadTransferPdf() async {
    final pdf = pw.Document();
    final dateStr = DateFormat('dd MMM yyyy').format(_selectedDate);
    final regionStr = _selectedRegionName ?? '';
    final searchVal = _searchCtrl.text.trim();
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('Stock Transfer Report',
                style: pw.TextStyle(
                    fontSize: 16, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 4),
            pw.Text(
              'Date: $dateStr   Region: $regionStr'
                  '${searchVal.isNotEmpty ? '   ${_searchMode == 'route' ? 'Route' : 'Executive'}: $searchVal' : ''}',
              style: const pw.TextStyle(
                  fontSize: 9, color: PdfColors.grey600),
            ),
            pw.SizedBox(height: 4),
            pw.Row(children: [
              _pdfChip('Total Loaded', '$_totalLoaded'),
              pw.SizedBox(width: 16),
              _pdfChip('Total Unloaded', '$_totalUnloaded'),
              pw.SizedBox(width: 16),
              _pdfChip('Balance', '$_totalBalance'),
            ]),
            pw.SizedBox(height: 8),
            pw.Divider(thickness: 0.5),
          ],
        ),
        build: (context) => [
          pw.TableHelper.fromTextArray(
            border: pw.TableBorder.all(
                color: PdfColors.grey300, width: 0.5),
            headerDecoration:
            const pw.BoxDecoration(color: PdfColors.grey200),
            headerStyle: pw.TextStyle(
                fontSize: 9, fontWeight: pw.FontWeight.bold),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headers: [
              'Product',
              'Transfer to',
              'Route / Exec',
              'Loaded',
              'Unloaded',
              'Balance',
              'Transfer ID'
            ],
            data: _rows.map((r) {
              final bal =
              r.balance >= 0 ? '+${r.balance}' : '${r.balance}';
              return [
                r.productName,
                r.transferTo,
                r.routeOrExecutive,
                '${r.loadedQty}',
                '${r.unloadedQty}',
                bal,
                r.transferId,
              ];
            }).toList(),
            oddRowDecoration:
            const pw.BoxDecoration(color: PdfColors.grey50),
          ),
        ],
        footer: (context) => pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              'Generated: ${DateFormat('dd MMM yyyy – HH:mm').format(DateTime.now())}',
              style: const pw.TextStyle(
                  fontSize: 8, color: PdfColors.grey500),
            ),
            pw.Text(
              'Page ${context.pageNumber} of ${context.pagesCount}',
              style: const pw.TextStyle(
                  fontSize: 8, color: PdfColors.grey500),
            ),
          ],
        ),
      ),
    );
    final bytes = await pdf.save();
    await Printing.sharePdf(
      bytes: bytes,
      filename: 'stock_transfer_${DateFormat('yyyyMMdd').format(_selectedDate)}.pdf',
    );
  }

  Future<void> _downloadSalesPdf() async {
    if (_salesSummary == null) return;
    final s = _salesSummary!;
    final pdf = pw.Document();
    final dateStr = DateFormat('dd MMM yyyy').format(_selectedDate);
    String headerText = '';

    if (_salesTab == 'staff' && _selectedStaff != null) {
      headerText = _selectedStaff!.displayLabel;  // e.g. "3706 – sinsar manA"
    } else {
      final routeVal = _routeSearchCtrl.text.trim();
      if (routeVal.isNotEmpty) {
        headerText = 'Route Sales - $routeVal';
      } else {
        headerText = 'Route Sales - ${_selectedSalesRegionName ?? "All Routes"}';
      }
    }
    final regionName = _salesTab == 'staff'
        ? (_selectedStaff != null ? "Region: ${_selectedSalesRegionName ?? 'N/A'}" : '')
        : (_selectedSalesRegionName != null ? " - ${_selectedSalesRegionName}" : '');
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('Sales Report',
                style: pw.TextStyle(
                    fontSize: 18, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 6),
            pw.Text(
              '$headerText$regionName   |   Date: $dateStr',
              style: const pw.TextStyle(fontSize: 11, color: PdfColors.grey700),
            ),
            pw.SizedBox(height: 12),
            pw.Divider(thickness: 1, color: PdfColors.grey300),
            pw.SizedBox(height: 12),
          ],
        ),
        build: (context) {
          final widgets = <pw.Widget>[];

          // ==================== FIVE GALLON SUMMARY ====================
          widgets.add(
            pw.Text('Five Gallon Summary',
                style: pw.TextStyle(
                    fontSize: 13, fontWeight: pw.FontWeight.bold, color: PdfColors.blue800)),
          );
          widgets.add(pw.SizedBox(height: 8));

          widgets.add(
            pw.TableHelper.fromTextArray(
              border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.8),
              headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
              headerStyle: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
              cellStyle: const pw.TextStyle(fontSize: 9.5),
              cellAlignment: pw.Alignment.center,
              headerAlignment: pw.Alignment.center,
              headers: ['Product', 'Loaded', 'Unloaded', 'Sold', 'FOC', 'Damaged'],
              data: [
                // Filled 5 Gallon
                ['Filled 5 Gallon Bottle',
                  '${s.loadedFiveGallon}',
                  '${s.unloadedFiveGallon}',
                  '${s.filledFiveGallon}',
                  '0',
                  '${s.damagedFilled}'],
                // Return Bottles
                ['Return Bottles', '0', '0', '${s.returnBottles}', '0', '0'],
                // M FOC
                ['M FOC Bottles', '0', '0', '${s.mFocBottles}', '0', '0'],
                // FOC
                ['FOC Bottles', '0', '0', '${s.focBottles}', '0', '0'],
                // Coupon
                ['Coupon Sale (Redeemed)', '0', '0', '${s.couponRedeemedTotal}', '0', '0'],
              ],
              oddRowDecoration: const pw.BoxDecoration(color: PdfColors.grey50),
            ),
          );

          widgets.add(pw.SizedBox(height: 20));

          // ==================== PRODUCTS TABLE ====================
          if (s.productSummaryRows.isNotEmpty) {
            widgets.add(
              pw.Text('Products',
                  style: pw.TextStyle(
                      fontSize: 13, fontWeight: pw.FontWeight.bold, color: PdfColors.blue800)),
            );
            widgets.add(pw.SizedBox(height: 8));

            widgets.add(
              pw.TableHelper.fromTextArray(
                border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.8),
                headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
                headerStyle: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                cellStyle: const pw.TextStyle(fontSize: 9.5),
                cellAlignment: pw.Alignment.centerLeft,
                headerAlignment: pw.Alignment.center,
                headers: ['Product', 'Loaded', 'Unloaded', 'Sold', 'FOC', 'Damaged'],
                data: s.productSummaryRows.map((p) => [
                  p.productName,
                  '${p.loaded}',
                  '${p.unloaded}',
                  '${p.sold}',
                  '${p.foc}',
                  '${p.damaged}',
                ]).toList(),
                oddRowDecoration: const pw.BoxDecoration(color: PdfColors.grey50),
              ),
            );
          }

          // Coupons (if any)
          if (s.coupons.isNotEmpty) {
            widgets.add(pw.SizedBox(height: 20));
            widgets.add(
              pw.Text('Coupon Sales',
                  style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
            );
            widgets.add(pw.SizedBox(height: 8));
            widgets.add(
              pw.TableHelper.fromTextArray(
                border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
                headers: ['Coupon Name', 'Redeemed Count'],
                data: s.coupons.map((c) => [c.couponName, '${c.redeemedCount}']).toList(),
              ),
            );
          }

          return widgets;
        },
        footer: (context) => pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              'Generated: ${DateFormat('dd MMM yyyy – HH:mm').format(DateTime.now())}',
              style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey500),
            ),
            pw.Text(
              'Page ${context.pageNumber} of ${context.pagesCount}',
              style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey500),
            ),
          ],
        ),
      ),
    );

    final bytes = await pdf.save();
    await Printing.sharePdf(
      bytes: bytes,
      filename: 'sales_report_${DateFormat('yyyyMMdd').format(_selectedDate)}.pdf',
    );
  }

  pw.Widget _pdfChip(String label, String value) => pw.Container(
    padding:
    const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: pw.BorderRadius.circular(4)),
    child: pw.RichText(
      text: pw.TextSpan(children: [
        pw.TextSpan(
            text: '$label: ',
            style: const pw.TextStyle(
                fontSize: 9, color: PdfColors.grey700)),
        pw.TextSpan(
            text: value,
            style: pw.TextStyle(
                fontSize: 9, fontWeight: pw.FontWeight.bold)),
      ]),
    ),
  );
}
Widget _buildTransferTable({
  required String title,
  required Color color,
  required Color bgColor,
  required List<TransferDocRow> rows,
  required String quantityLabel,
}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.grey.shade200, width: 0.8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(10)),
          ),
          child: Row(children: [
            Icon(
              title == 'Loaded'
                  ? Icons.arrow_downward_rounded
                  : Icons.arrow_upward_rounded,
              size: 15,
              color: color,
            ),
            const SizedBox(width: 6),
            Text(
              '$title  ·  ${rows.length} record(s)',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color),
            ),
          ]),
        ),
        const Divider(height: 1, thickness: 0.5),
        rows.isEmpty
            ? Padding(
          padding: const EdgeInsets.all(16),
          child: Text('No $title records',
              style: TextStyle(
                  fontSize: 12, color: Colors.grey.shade400)),
        )
            : SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowHeight: 36,
            dataRowMinHeight: 38,
            dataRowMaxHeight: 44,
            columnSpacing: 16,
            headingRowColor: WidgetStateProperty.all(
                const Color(0xFFF8F9FB)),
            columns: [
              const DataColumn(label: _TH('Product')),
              const DataColumn(label: _TH('From')),
              DataColumn(
                  label: _TH(quantityLabel), numeric: true),
              const DataColumn(label: _TH('Time')),
              const DataColumn(label: _TH('Date')),
            ],
            rows: rows.map((r) {
              return DataRow(cells: [
                DataCell(SizedBox(
                  width: 140,
                  child: Text(r.productName,
                      style: const TextStyle(fontSize: 12),
                      overflow: TextOverflow.ellipsis),
                )),
                DataCell(SizedBox(
                  width: 110,
                  child: Text(r.fromName,
                      style: const TextStyle(fontSize: 12),
                      overflow: TextOverflow.ellipsis),
                )),
                DataCell(Text(
                  '${r.quantity}',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: color),
                )),
                DataCell(Text(
                  _format12Hour(r.addedDate),
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                )),
                DataCell(Text(                          // ← ADD
                  _formatDate(r.addedDate),
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                )),
              ]);
            }).toList(),
          ),
        ),
      ],
    ),
  );
}
// ── Table heading helper ──────────────────────────────────────────────────────
class _TH extends StatelessWidget {
  final String text;
  const _TH(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          fontSize: 12, fontWeight: FontWeight.w600));
}
