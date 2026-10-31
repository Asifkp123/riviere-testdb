import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart' hide Border;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:universal_html/html.dart' as html;

import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/utils/api_urls.dart';

/// ============================================================================
/// SERIALIZED COUPON ISSUE DETAIL MODEL (BIGQUERY & FIRESTORE HYBRID)
/// ============================================================================
class SerializedCouponItem {
  final String couponName;
  final int quantity;
  final String? seriesName;
  final int? startBook;
  final int? endBook;
  final String? firstLeaf;
  final String? lastLeaf;

  SerializedCouponItem({
    required this.couponName,
    required this.quantity,
    this.seriesName,
    this.startBook,
    this.endBook,
    this.firstLeaf,
    this.lastLeaf,
  });

  bool get isSerialized =>
      (seriesName != null && seriesName!.isNotEmpty) ||
      startBook != null ||
      firstLeaf != null;

  String get bookRangeDisplay {
    if (startBook != null && endBook != null) {
      final prefix = (seriesName != null && seriesName!.isNotEmpty)
          ? '$seriesName '
          : '';
      return '$prefix#$startBook - #$endBook';
    }
    if (seriesName != null && seriesName!.isNotEmpty) {
      return seriesName!;
    }
    return '-';
  }

  String get leafRangeDisplay {
    if (firstLeaf != null &&
        firstLeaf!.isNotEmpty &&
        lastLeaf != null &&
        lastLeaf!.isNotEmpty) {
      return '$firstLeaf - $lastLeaf';
    }
    return '-';
  }

  String get countWithRange {
    final sBook = startBook?.toString().trim();
    final eBook = endBook?.toString().trim();
    final fLeaf = firstLeaf?.trim();
    final lLeaf = lastLeaf?.trim();
    final sName = (seriesName != null && seriesName!.trim().isNotEmpty)
        ? "${seriesName!.trim()} "
        : "";

    if (sBook != null && eBook != null && sBook.isNotEmpty && eBook.isNotEmpty) {
      final startStr = (sName.isNotEmpty &&
              !sBook.toUpperCase().startsWith(sName.trim().toUpperCase()))
          ? "$sName$sBook"
          : sBook;
      final endStr = (sName.isNotEmpty &&
              !eBook.toUpperCase().startsWith(sName.trim().toUpperCase()))
          ? "$sName$eBook"
          : eBook;
      return "$quantity ($startStr - $endStr)";
    } else if (fLeaf != null &&
        lLeaf != null &&
        fLeaf.isNotEmpty &&
        lLeaf.isNotEmpty) {
      return "$quantity ($fLeaf - $lLeaf)";
    } else if (sBook != null && sBook.isNotEmpty) {
      final startStr = (sName.isNotEmpty &&
              !sBook.toUpperCase().startsWith(sName.trim().toUpperCase()))
          ? "$sName$sBook"
          : sBook;
      return "$quantity ($startStr)";
    }
    return quantity.toString();
  }


  factory SerializedCouponItem.fromMap(Map<String, dynamic> map) {
    int? parseInt(dynamic v) {
      if (v == null) return null;
      if (v is int) return v;
      if (v is num) return v.toInt();
      return int.tryParse(v.toString());
    }

    return SerializedCouponItem(
      couponName: map['couponName'] ?? map['NAME'] ?? '',
      quantity: parseInt(map['quantity'] ?? map['QUANTITY']) ?? 0,
      seriesName: map['SERIES_NAME'] ??
          map['seriesName'] ??
          map['serialNumber'] ??
          map['SERIAL_NUMBER'],
      startBook: parseInt(map['START_BOOK'] ?? map['startBookNumber']),
      endBook: parseInt(map['END_BOOK'] ?? map['endBookNumber']),
      firstLeaf: map['FIRST_LEAF']?.toString(),
      lastLeaf: map['LAST_LEAF']?.toString(),
    );
  }
}

/// ============================================================================
/// BIGQUERY COUPON ISSUE REPORT ROW MODEL
/// ============================================================================
class CouponIssueBigQueryModel {
  int? serialNumber;
  final String transferId;
  final String regionName;
  final String route;
  final String issuedToStaffName;
  final String issuedToStaffType;
  final String issuedToStaffId;
  final DateTime? transferDate;
  final String issuedByStaffName;
  final String issuedByStaffType;
  final List<SerializedCouponItem> coupons;
  final int totalQuantity;

  CouponIssueBigQueryModel({
    this.serialNumber,
    required this.transferId,
    required this.regionName,
    required this.route,
    required this.issuedToStaffName,
    required this.issuedToStaffType,
    required this.issuedToStaffId,
    required this.transferDate,
    required this.issuedByStaffName,
    required this.issuedByStaffType,
    required this.coupons,
    required this.totalQuantity,
  });

  bool get hasSerializedCoupons => coupons.any((c) => c.isSerialized);

  factory CouponIssueBigQueryModel.fromMap(Map<String, dynamic> map) {
    DateTime? parseDate(dynamic d) {
      if (d == null) return null;
      if (d is DateTime) return d;
      if (d is Timestamp) return d.toDate();
      if (d is num) return DateTime.fromMillisecondsSinceEpoch(d.toInt());
      if (d is String) {
        final parsed = DateTime.tryParse(d);
        if (parsed != null) return parsed;
        final millis = int.tryParse(d);
        if (millis != null) {
          return DateTime.fromMillisecondsSinceEpoch(millis);
        }
      }
      return null;
    }

    List<SerializedCouponItem> couponItems = [];
    if (map['COUPONS'] != null && map['COUPONS'] is List) {
      for (var c in map['COUPONS']) {
        if (c is Map) {
          couponItems.add(
            SerializedCouponItem.fromMap(Map<String, dynamic>.from(c)),
          );
        }
      }
    }

    int totalQty = 0;
    for (var c in couponItems) {
      totalQty += c.quantity;
    }

    String staffName = map['TRANSFER_TO_STAFF_NAME'] ??
        map['TRANSFER_TO_CASHIER_NAME'] ??
        '';
    String staffType = map['TRANSFER_TO_STAFF_TYPE'] ?? '';
    if (staffType.isEmpty &&
        (map['TRANSFER_TO_CASHIER_NAME'] != null ||
            map['TRANSFER_TO_CASHIER_ID'] != null)) {
      staffType = 'Cashier';
    }

    String routeStr = '';
    if (map['TRANSFER_TO_STAFF_ROUTE'] is List) {
      routeStr = (map['TRANSFER_TO_STAFF_ROUTE'] as List).join(', ');
    } else if (map['TRANSFER_TO_STAFF_ROUTE'] != null) {
      routeStr = map['TRANSFER_TO_STAFF_ROUTE'].toString();
    } else if (map['ROUTE_NUMBER'] != null) {
      routeStr = map['ROUTE_NUMBER'].toString();
    }

    return CouponIssueBigQueryModel(
      transferId: map['ID'] ?? map['document_id'] ?? '',
      regionName: map['REGION_NAME'] ?? '',
      route: routeStr,
      issuedToStaffName: staffName,
      issuedToStaffType: staffType,
      issuedToStaffId: map['TRANSFER_TO_STAFF_ID'] ??
          map['TRANSFER_TO_CASHIER_ID'] ??
          '',
      transferDate: parseDate(map['ADDED_DATE'] ?? map['timestamp']),
      issuedByStaffName: map['ADDED_BY_NAME'] ?? '',
      issuedByStaffType: map['ADDED_BY_TYPE'] ?? '',
      coupons: couponItems,
      totalQuantity: totalQty,
    );
  }
}

/// ============================================================================
/// BIGQUERY COUPON ISSUE REPORT SCREEN (NEW & FULLY OPTIMIZED)
/// ============================================================================
class CouponIssueReportBigQueryScreen extends StatefulWidget {
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const CouponIssueReportBigQueryScreen({
    super.key,
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<CouponIssueReportBigQueryScreen> createState() =>
      _CouponIssueReportBigQueryScreenState();
}

class _CouponIssueReportBigQueryScreenState
    extends State<CouponIssueReportBigQueryScreen> {
  final TextEditingController _searchController = TextEditingController();

  ReportFilterModel? appliedFilters;
  bool _isLoading = false;
  bool _isDownloadingExcel = false;

  List<CouponIssueBigQueryModel> _reportList = [];
  List<CouponIssueBigQueryModel> _filteredList = [];

  int _currentPage = 0;
  int _totalPages = 1;
  int _totalDocCount = 0;
  final int _pageSize = 50;
  String _dataSourceInfo = 'BigQuery Partitioned & Clustered';

  bool get isBranchManager =>
      widget.userRole == 'Branch Manager' ||
      (widget.branchRegion != null && widget.branchRegion!.isNotEmpty);

  String? get effectiveRegion {
    if (appliedFilters?.region != null && appliedFilters!.region!.isNotEmpty) {
      return appliedFilters!.region;
    }
    if (isBranchManager) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      return widget.branchRegion ??
          (adminPro.bmRegionNames.isNotEmpty
              ? adminPro.bmRegionNames.first
              : null);
    }
    return null;
  }

  static ReportFilterModel _getDefaultFilter() {
    final now = DateTime.now();
    return ReportFilterModel(
      dateRange: DateTimeRange(
        start: DateTime(now.year, now.month, 1),
        end: DateTime(now.year, now.month, now.day, 23, 59, 59, 999),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    appliedFilters = _getDefaultFilter();

    if (isBranchManager &&
        widget.branchRegion != null &&
        widget.branchRegion!.isNotEmpty) {
      appliedFilters = appliedFilters?.copyWith(region: widget.branchRegion) ??
          ReportFilterModel(region: widget.branchRegion);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }
      if (adminPro.allCouponsListForReport.isEmpty) {
        adminPro.fetchCouponNamesForReport();
      }
      if (adminPro.phoneOrderStaffList.isEmpty) {
        adminPro.fetchStaffForPhoneOrderFilter();
      }
      _fetchData(page: 0);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// --------------------------------------------------------------------------
  /// MAIN DATA FETCHER (BIGQUERY WITH AUTOMATIC FALLBACK)
  /// --------------------------------------------------------------------------
  Future<void> _fetchData({int page = 0}) async {
    if (_isLoading) return;
    setState(() {
      _isLoading = true;
    });

    final region = appliedFilters?.region ?? effectiveRegion ?? '';
    final staffType = appliedFilters?.staffType ?? '';
    final staffQuery = appliedFilters?.staff ?? '';
    final couponName = appliedFilters?.product ?? '';
    final searchText = _searchController.text.trim();

    DateTime? startDate;
    DateTime? endDate;
    if (appliedFilters?.dateRange != null) {
      startDate = appliedFilters!.dateRange!.start;
      endDate = appliedFilters!.dateRange!.end;
    }

    try {
      // 1. Try BigQuery API endpoint first
      final queryParams = <String, String>{
        'page': page.toString(),
        'pageSize': _pageSize.toString(),
        if (startDate != null)
          'startDate': DateFormat('yyyy-MM-dd').format(startDate),
        if (endDate != null)
          'endDate': DateFormat('yyyy-MM-dd').format(endDate),
        if (region.isNotEmpty && region != 'Region' && region != 'All')
          'region': region,
        if (staffType.isNotEmpty &&
            staffType != 'Staff Type' &&
            staffType != 'All')
          'staffType': staffType,
        if (staffQuery.isNotEmpty && staffQuery != 'Staff' && staffQuery != 'All')
          'staff': staffQuery,
        if (couponName.isNotEmpty &&
            couponName != 'Coupon Name' &&
            couponName != 'All')
          'couponName': couponName,
        if (searchText.isNotEmpty) 'search': searchText,
      };

      final uri = Uri.parse('$backendUrl/api/admin/coupon-issue-report-bigquery')
          .replace(queryParameters: queryParams);

      debugPrint('🔍 Fetching Coupon Issue Report from BigQuery: $uri');

      http.Response response;
      try {
        response = await http.get(uri).timeout(const Duration(seconds: 12));
      } catch (netErr) {
        debugPrint(
            '⚠️ BigQuery API unreachable ($netErr). Falling back to Firestore.');
        response = http.Response('{"fallback": true}', 503);
      }

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);
        final List<dynamic> items = body['data'] ?? [];
        final int total = body['totalCount'] ?? items.length;

        final List<CouponIssueBigQueryModel> fetched = items
            .map((item) => CouponIssueBigQueryModel.fromMap(
                Map<String, dynamic>.from(item)))
            .toList();

        _assignSerialNumbers(fetched, start: (page * _pageSize) + 1);

        setState(() {
          _currentPage = page;
          _totalDocCount = total;
          _totalPages = (total / _pageSize).ceil().clamp(1, 1 << 31);
          _reportList = fetched;
          final scanned = body['scannedMB'];
          _dataSourceInfo = scanned != null
              ? 'BigQuery (Partitioned Scan: $scanned MB)'
              : 'BigQuery (Partitioned & Clustered Scan)';
          _applyLocalSearchFilter();
        });
      } else {
        // Fallback: Query Firestore STOCK_TRANSFER directly
        await _fetchFromFirestoreDirect(page: page);
      }
    } catch (e) {
      debugPrint('Error in Coupon Issue fetch: $e');
      await _fetchFromFirestoreDirect(page: page);
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  /// --------------------------------------------------------------------------
  /// FALLBACK: DIRECT FIRESTORE CURSOR FETCH (IF BIGQUERY BACKEND OFFLINE)
  /// --------------------------------------------------------------------------
  Future<void> _fetchFromFirestoreDirect({required int page}) async {
    final region = appliedFilters?.region ?? effectiveRegion ?? '';
    final staffType = appliedFilters?.staffType ?? '';
    final staffQuery = appliedFilters?.staff ?? '';

    DateTime? startDate = appliedFilters?.dateRange?.start;
    DateTime? endDate = appliedFilters?.dateRange?.end;

    Query<Map<String, dynamic>> query = FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where('TRANSFER_STATUS', isEqualTo: 'Approved')
        .where('TRANSFER_TYPE', isEqualTo: 'COUPON_TRANSFER');

    if (region.isNotEmpty && region != 'Region' && region != 'All') {
      query = query.where('REGION_NAME', isEqualTo: region);
    }
    if (staffType.isNotEmpty &&
        staffType != 'Staff Type' &&
        staffType != 'All') {
      query = query.where('TRANSFER_TO_STAFF_TYPE', isEqualTo: staffType);
    }
    if (staffQuery.isNotEmpty &&
        staffQuery != 'Staff' &&
        staffQuery != 'All') {
      query = query.where('TRANSFER_TO_STAFF_NAME', isEqualTo: staffQuery);
    }
    if (startDate != null && endDate != null) {
      final startMillis = DateTime(
        startDate.year,
        startDate.month,
        startDate.day,
        0,
        0,
        0,
      ).millisecondsSinceEpoch;
      final endMillis = DateTime(
        endDate.year,
        endDate.month,
        endDate.day,
        23,
        59,
        59,
        999,
      ).millisecondsSinceEpoch;
      query = query
          .where('ADDED_DATE_MILLIS', isGreaterThanOrEqualTo: startMillis)
          .where('ADDED_DATE_MILLIS', isLessThanOrEqualTo: endMillis);
    }

    query = query.orderBy('ADDED_DATE_MILLIS', descending: true);

    final snapshot = await query.limit(_pageSize).get();
    final countSnapshot = await query.count().get();
    final total = countSnapshot.count ?? snapshot.docs.length;

    final fetched = snapshot.docs
        .map((d) => CouponIssueBigQueryModel.fromMap(d.data()))
        .toList();

    _assignSerialNumbers(fetched, start: (page * _pageSize) + 1);

    setState(() {
      _currentPage = page;
      _totalDocCount = total;
      _totalPages = (total / _pageSize).ceil().clamp(1, 1 << 31);
      _reportList = fetched;
      _dataSourceInfo = 'Cloud Firestore Direct (Live Sync)';
      _applyLocalSearchFilter();
    });
  }

  void _assignSerialNumbers(List<CouponIssueBigQueryModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  void _applyLocalSearchFilter() {
    final query = _searchController.text.trim().toLowerCase();
    final selectedCoupon = appliedFilters?.product ?? '';

    List<CouponIssueBigQueryModel> list = List.from(_reportList);

    if (selectedCoupon.isNotEmpty &&
        selectedCoupon != 'Coupon Name' &&
        selectedCoupon != 'All') {
      list = list.where((item) {
        return item.coupons.any((c) =>
            c.couponName.trim().toLowerCase() ==
            selectedCoupon.trim().toLowerCase());
      }).toList();
    }

    if (query.isNotEmpty) {
      list = list.where((item) {
        final matchesTransferId =
            item.transferId.toLowerCase().contains(query);
        final matchesStaff =
            item.issuedToStaffName.toLowerCase().contains(query);
        final matchesIssuer =
            item.issuedByStaffName.toLowerCase().contains(query);
        final matchesRegion = item.regionName.toLowerCase().contains(query);
        final matchesRoute = item.route.toLowerCase().contains(query);
        final matchesCoupon = item.coupons.any((c) =>
            c.couponName.toLowerCase().contains(query) ||
            (c.seriesName?.toLowerCase().contains(query) ?? false) ||
            (c.firstLeaf?.toLowerCase().contains(query) ?? false) ||
            (c.lastLeaf?.toLowerCase().contains(query) ?? false));
        return matchesTransferId ||
            matchesStaff ||
            matchesIssuer ||
            matchesRegion ||
            matchesRoute ||
            matchesCoupon;
      }).toList();
    }

    _filteredList = list;
  }

  /// --------------------------------------------------------------------------
  /// EXCEL EXPORT
  /// --------------------------------------------------------------------------
  Future<void> _exportToExcel() async {
    if (_isDownloadingExcel) return;
    setState(() {
      _isDownloadingExcel = true;
    });

    try {
      final excel = Excel.createExcel();
      const sheetName = 'Coupon Issue Report';
      final sheet = excel[sheetName];
      excel.setDefaultSheet(sheetName);

      if (excel.tables.keys.contains('Sheet1')) {
        try {
          excel.delete('Sheet1');
        } catch (_) {}
      }

      sheet.appendRow([
        'SL',
        'Transfer ID',
        'Date',
        'Region',
        'Route',
        'Issued By (Role)',
        'Issued By (Name)',
        'Issued To (Role)',
        'Issued To (Name)',
        'Coupon Name',
        'Series',
        'Start Book',
        'End Book',
        'First Leaf',
        'Last Leaf',
        'Quantity',
      ]);

      int sl = 1;
      for (var report in _filteredList) {
        final dateStr = report.transferDate != null
            ? DateFormat('dd-MM-yyyy').format(report.transferDate!)
            : '-';

        if (report.coupons.isEmpty) {
          sheet.appendRow([
            sl++,
            report.transferId,
            dateStr,
            report.regionName,
            report.route,
            report.issuedByStaffType,
            report.issuedByStaffName,
            report.issuedToStaffType,
            report.issuedToStaffName,
            '-',
            '-',
            '-',
            '-',
            '-',
            '-',
            0,
          ]);
        } else {
          for (var c in report.coupons) {
            sheet.appendRow([
              sl++,
              report.transferId,
              dateStr,
              report.regionName,
              report.route,
              report.issuedByStaffType,
              report.issuedByStaffName,
              report.issuedToStaffType,
              report.issuedToStaffName,
              c.couponName,
              c.seriesName ?? '-',
              c.startBook?.toString() ?? '-',
              c.endBook?.toString() ?? '-',
              c.firstLeaf ?? '-',
              c.lastLeaf ?? '-',
              c.quantity,
            ]);
          }
        }
      }

      final fileBytes = excel.encode();
      if (fileBytes != null) {
        final blob = html.Blob([fileBytes]);
        final url = html.Url.createObjectUrlFromBlob(blob);
        html.AnchorElement(href: url)
          ..setAttribute(
            'download',
            'Coupon_Issue_Report_BigQuery_${DateFormat('yyyyMMdd_HHmm').format(DateTime.now())}.xlsx',
          )
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      debugPrint('Error generating Excel: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isDownloadingExcel = false;
        });
      }
    }
  }

  /// --------------------------------------------------------------------------
  /// FILTER DIALOG OPENER
  /// --------------------------------------------------------------------------
  void _openFilterDialog() async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    final result = await showDialog<ReportFilterModel>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) {
        return ReportFilterDialog(
          initialFilter: appliedFilters,
          showDate: true,
          showRegion: true,
          showStaffType: true,
          showStaff: true,
          showProduct: true,
          regions: isBranchManager
              ? adminPro.bmRegionNames
              : adminPro.regionListForRepost,
          products: adminPro.uniqueCouponNamesInReport.length > 1
              ? adminPro.uniqueCouponNamesInReport
              : (adminPro.allCouponsListForReport
                  .map((c) => c['NAME']?.toString().trim() ?? '')
                  .where((name) => name.isNotEmpty)
                  .toSet()
                  .toList()),
          staffTypes: const [
            'Salesman',
            'Sales Executive',
            'Driver',
            'Cashier',
            'Store Manager',
          ],
          staffs: adminPro.phoneOrderStaffList
              .map((e) => e.staffName.trim())
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
          onGetStaffsByRegionAndType: (region, staffType) async {
            final reg = isBranchManager
                ? (region ?? effectiveRegion ?? 'Region')
                : (region ?? 'Region');
            if (reg.isEmpty || reg == 'Region' || reg == 'All') {
              if (adminPro.phoneOrderStaffList.isEmpty) {
                await adminPro.fetchStaffForPhoneOrderFilter();
              }
              var list = adminPro.phoneOrderStaffList;
              if (staffType != null &&
                  staffType.isNotEmpty &&
                  staffType != 'Staff Type' &&
                  staffType != 'All') {
                list = list
                    .where((s) =>
                        s.staffJobRole.toLowerCase() ==
                        staffType.toLowerCase())
                    .toList();
              }
              return list.map((e) => e.staffName.trim()).toSet().toList()
                ..sort();
            }
            return adminPro.getStaffsByRegionAndType(reg, staffType);
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });
      _fetchData(page: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final columns = [
      'SL',
      'Added Date',
      'Region',
      'Route',
      'Transfer Staff (From)',
      'Accepted Staff (To)',
      'Coupon Book',
      'Series & Books (Serialized)',
      'Leaf Range',
      'Issued Count',
    ];

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── TOP BAR ──────────────────────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Coupon Issue Report',
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: black1111,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: blue3F9D.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                  color: blue3F9D.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.bolt,
                                    size: 14, color: blue3F9D),
                                const SizedBox(width: 4),
                                Text(
                                  'BigQuery Optimized',
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: blue3F9D,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                  color: Colors.green.withValues(alpha: 0.3)),
                            ),
                            child: Text(
                              'Serialized Aware',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.green[800],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Fast partitioned BigQuery query engine on STOCK_TRANSFER • Data source: $_dataSourceInfo',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: grey5454,
                        ),
                      ),
                    ],
                  ),
                ),
                // Excel download button
                ElevatedButton.icon(
                  onPressed: _isDownloadingExcel ? null : _exportToExcel,
                  icon: _isDownloadingExcel
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.download, size: 18),
                  label: Text(_isDownloadingExcel ? 'Exporting...' : 'Excel'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF34A853),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ─── SEARCH & FILTER CONTROLS ────────────────────────────────
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: whiteE6E6),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: TextField(
                        controller: _searchController,
                        onChanged: (_) {
                          setState(() {
                            _applyLocalSearchFilter();
                          });
                        },
                        onSubmitted: (_) => _fetchData(page: 0),
                        decoration: InputDecoration(
                          hintText:
                              'Search by Transfer ID, Staff, Route, or Serial/Book No...',
                          hintStyle: GoogleFonts.poppins(
                              fontSize: 13, color: const Color(0xFFA3A3A3)),
                          prefixIcon: const Icon(Icons.search,
                              size: 20, color: Color(0xFFA3A3A3)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          filled: true,
                          fillColor: whiteF7F7,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Filter Button
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: _openFilterDialog,
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: blue2C3F,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.tune, color: Colors.white, size: 18),
                          const SizedBox(width: 6),
                          Text(
                            'Filters',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Refresh Button
                  IconButton(
                    tooltip: 'Refresh',
                    onPressed: () => _fetchData(page: _currentPage),
                    icon: const Icon(Icons.refresh, color: blue2C3F),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ─── ACTIVE FILTER CHIPS (IF ANY) ───────────────────────────
            if (appliedFilters != null &&
                (appliedFilters!.region != null ||
                    appliedFilters!.staffType != null ||
                    appliedFilters!.product != null ||
                    appliedFilters!.dateRange != null))
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text('Active Filters:',
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: grey5454)),
                    if (appliedFilters?.dateRange != null)
                      _buildChip(
                        'Date: ${DateFormat('dd MMM').format(appliedFilters!.dateRange!.start)} - ${DateFormat('dd MMM').format(appliedFilters!.dateRange!.end)}',
                      ),
                    if (appliedFilters?.region != null &&
                        appliedFilters!.region!.isNotEmpty)
                      _buildChip('Region: ${appliedFilters!.region}'),
                    if (appliedFilters?.staffType != null &&
                        appliedFilters!.staffType!.isNotEmpty)
                      _buildChip('Role: ${appliedFilters!.staffType}'),
                    if (appliedFilters?.staff != null &&
                        appliedFilters!.staff!.isNotEmpty)
                      _buildChip('Staff: ${appliedFilters!.staff}'),
                    if (appliedFilters?.product != null &&
                        appliedFilters!.product!.isNotEmpty &&
                        appliedFilters!.product != 'Coupon Name')
                      _buildChip('Coupon: ${appliedFilters!.product}'),
                    InkWell(
                      onTap: () {
                        setState(() {
                          appliedFilters = _getDefaultFilter();
                          _searchController.clear();
                        });
                        _fetchData(page: 0);
                      },
                      child: Text(
                        'Clear All',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.red[700],
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // ─── TABLE VIEW ──────────────────────────────────────────────
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: whiteE6E6),
                ),
                child: _isLoading
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(strokeWidth: 3),
                            SizedBox(height: 12),
                            Text('Scanning BigQuery partitioned stock records...'),
                          ],
                        ),
                      )
                    : _filteredList.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.inbox_outlined,
                                    size: 48, color: Color(0xFFA3A3A3)),
                                const SizedBox(height: 8),
                                Text(
                                  'No Coupon Issue Records Found',
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: grey5454,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Try expanding the date range or adjusting the filters.',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: const Color(0xFFA3A3A3),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : _buildTable(columns),
              ),
            ),

            const SizedBox(height: 10),

            // ─── PAGINATION BAR ──────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Showing ${_filteredList.length} of $_totalDocCount records (Page ${_currentPage + 1} of $_totalPages)',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: grey5454,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.first_page),
                      onPressed: _currentPage > 0
                          ? () => _fetchData(page: 0)
                          : null,
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_left),
                      onPressed: _currentPage > 0
                          ? () => _fetchData(page: _currentPage - 1)
                          : null,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${_currentPage + 1}',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right),
                      onPressed: (_currentPage + 1) < _totalPages
                          ? () => _fetchData(page: _currentPage + 1)
                          : null,
                    ),
                    IconButton(
                      icon: const Icon(Icons.last_page),
                      onPressed: (_currentPage + 1) < _totalPages
                          ? () => _fetchData(page: _totalPages - 1)
                          : null,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: whiteF7F7,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: whiteE6E6),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(fontSize: 11, color: black1111),
      ),
    );
  }

  /// --------------------------------------------------------------------------
  /// DATA TABLE BUILDER
  /// --------------------------------------------------------------------------
  Widget _buildTable(List<String> columns) {
    final baseColWidths = <double>[
      40, // SL
      85, // Added Date
      90, // Region
      70, // Route
      120, // Transfer Staff (From)
      120, // Accepted Staff (To)
      110, // Coupon Book
      110, // Series & Books (Serialized)
      110, // Leaf Range
      130, // Issued Count
    ];

    final double baseSum = baseColWidths.fold(0.0, (acc, w) => acc + w);
    final double spacingTotal = columns.length * 16.0;
    final double minTableWidth = baseSum + spacingTotal;

    return LayoutBuilder(builder: (context, constraints) {
      final double availableWidth = constraints.maxWidth;
      final bool shouldExpand = availableWidth > minTableWidth;
      final double tableWidth = shouldExpand ? availableWidth : minTableWidth;

      final double scale = shouldExpand
          ? (availableWidth - spacingTotal) / baseSum
          : 1.0;

      final colWidths = baseColWidths.map((w) => w * scale).toList();

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: tableWidth,
          child: Column(
            children: [
              // Header Row
              Container(
                height: 44,
                decoration: const BoxDecoration(
                  color: blueF3FF,
                  border: Border(bottom: BorderSide(color: whiteE6E6)),
                ),
                child: Row(
                  children: List.generate(columns.length, (i) {
                    return Container(
                      width: colWidths[i] + 16,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      alignment: i == 0 || i == columns.length - 1
                          ? Alignment.center
                          : Alignment.centerLeft,
                      child: Text(
                        columns[i],
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: black1111,
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // Data Rows
              Expanded(
                child: ListView.builder(
                  itemCount: _filteredList.length,
                  itemBuilder: (context, index) {
                    final item = _filteredList[index];
                    final isEven = index.isEven;
                    final rowColor = isEven ? Colors.white : whiteF7F7;

                    final dateStr = item.transferDate != null
                        ? DateFormat('dd-MM-yyyy').format(item.transferDate!)
                        : '-';

                    final couponNames = item.coupons.isEmpty
                        ? '-'
                        : item.coupons.map((c) => c.couponName).join('\n');

                    final bookRanges = item.coupons.isEmpty
                        ? '-'
                        : item.coupons.map((c) => c.bookRangeDisplay).join('\n');

                    final leafRanges = item.coupons.isEmpty
                        ? '-'
                        : item.coupons.map((c) => c.leafRangeDisplay).join('\n');

                    final countStr = item.coupons.isEmpty
                        ? item.totalQuantity.toString()
                        : item.coupons
                            .map((c) => c.countWithRange)
                            .join('\n');

                    return Container(
                      decoration: BoxDecoration(
                        color: rowColor,
                        border: const Border(
                            bottom: BorderSide(color: whiteEBEB, width: 0.8)),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // SL
                          _buildCell(
                              colWidths[0] + 16,
                              Text(
                                item.serialNumber?.toString() ??
                                    (index + 1).toString(),
                                style: GoogleFonts.poppins(fontSize: 12),
                                textAlign: TextAlign.center,
                              )),
                          // Added Date
                          _buildCell(
                              colWidths[1] + 16,
                              Text(dateStr,
                                  style: GoogleFonts.poppins(fontSize: 12))),
                          // Region
                          _buildCell(
                              colWidths[2] + 16,
                              Text(item.regionName,
                                  style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500))),
                          // Route
                          _buildCell(
                              colWidths[3] + 16,
                              Text(item.route.isEmpty ? '-' : item.route,
                                  style: GoogleFonts.poppins(fontSize: 12))),
                          // Transfer Staff (From)
                          _buildCell(
                            colWidths[4] + 16,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item.issuedByStaffName.isEmpty
                                      ? '-'
                                      : item.issuedByStaffName,
                                  style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (item.issuedByStaffType.isNotEmpty)
                                  Text(
                                    item.issuedByStaffType,
                                    style: GoogleFonts.poppins(
                                        fontSize: 10, color: grey5454),
                                  ),
                              ],
                            ),
                          ),
                          // Accepted Staff (To)
                          _buildCell(
                            colWidths[5] + 16,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item.issuedToStaffName.isEmpty
                                      ? '-'
                                      : item.issuedToStaffName,
                                  style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (item.issuedToStaffType.isNotEmpty)
                                  Text(
                                    item.issuedToStaffType,
                                    style: GoogleFonts.poppins(
                                        fontSize: 10, color: grey5454),
                                  ),
                              ],
                            ),
                          ),
                          // Coupon Book
                          _buildCell(
                              colWidths[6] + 16,
                              Text(couponNames,
                                  style: GoogleFonts.poppins(fontSize: 12))),
                          // Series & Books (Serialized)
                          _buildCell(
                            colWidths[7] + 16,
                            item.hasSerializedCoupons
                                ? Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: blue3F9D.withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      bookRanges,
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: blue3F9D,
                                      ),
                                    ),
                                  )
                                : Text(bookRanges,
                                    style: GoogleFonts.poppins(
                                        fontSize: 12, color: grey5454)),
                          ),
                          // Leaf Range
                          _buildCell(
                              colWidths[8] + 16,
                              Text(leafRanges,
                                  style: GoogleFonts.poppins(
                                      fontSize: 11, color: grey5454))),
                          // Issued Count
                          _buildCell(
                            colWidths[9] + 16,
                            Text(
                              countStr,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: blue2C3F,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildCell(double width, Widget child) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }
}
