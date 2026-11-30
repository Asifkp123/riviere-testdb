import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:universal_html/html.dart' as html;
import 'package:riviere/Modules/fleet_manager/dashboard/models/daily_route_inspection_model.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/services/fleet_manager_dashboard_service.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/views/widgets/fleet_manager_route_table.dart';
import 'package:riviere/utils/api_urls.dart';

/// Provider managing Fleet Manager dashboard state, assigned regions, one-shot inspection fetching, and filters.
class FleetManagerDashboardProvider with ChangeNotifier {
  final FleetManagerDashboardService _service;

  FleetManagerDashboardProvider({FleetManagerDashboardService? service})
      : _service = service ?? FleetManagerDashboardService() {
    initialize();
  }

  // --- State ---
  List<String> _assignedRegions = [];
  String? _selectedRegion;
  DateTime? _selectedDate = DateTime.now();
  bool _isLoadingRegions = false;
  bool _isLoadingInspections = false;

  /// Combined inspections from ALL assigned regions (used for KPI Cards across all regions)
  List<DailyRouteInspectionModel> _allRegionInspections = [];

  /// Inspections filtered by active _selectedRegion (used for table, pagination & search)
  List<DailyRouteInspectionModel> _allInspections = [];

  // --- Getters ---
  List<String> get assignedRegions => _assignedRegions;
  String? get selectedRegion => _selectedRegion;
  DateTime? get selectedDate => _selectedDate;
  bool get isLoadingRegions => _isLoadingRegions;
  bool get isLoadingInspections => _isLoadingInspections;
  bool get isRefreshing => _isLoadingInspections || _isLoadingRegions;

  /// KPI 1: Total Routes across ALL assigned regions (never filtered by selectedRegion)
  int get kpiTotalRoutesCount {
    final routes = _allRegionInspections
        .map((e) =>
            e.route.trim().isNotEmpty ? e.route.trim() : e.routeId.trim())
        .where((r) => r.isNotEmpty && r != "-" && r != "N/A")
        .toSet();
    return routes.isNotEmpty ? routes.length : _allRegionInspections.length;
  }

  /// KPI 2: Pending Today's Checklist across ALL assigned regions
  int get kpiPendingCount => _allRegionInspections
      .where((e) => e.status.trim().toLowerCase() == 'pending')
      .length;

  /// KPI 3: Reported Faults Today across ALL assigned regions
  int get kpiFailedCount => _allRegionInspections.where((e) {
        if (e.failedCount > 0) return true;
        if (e.fleetCheckItems.isNotEmpty) {
          return e.fleetCheckItems
              .any((c) => c.status.trim().toLowerCase() == 'fail');
        }
        return false;
      }).length;

  /// KPI 4: Extra Comments across ALL assigned regions
  int get kpiExtraCommentsCount => _allRegionInspections.where((e) {
        return e.hasExtraComments;
      }).length;

  List<DailyRouteInspectionModel> get allRegionInspections =>
      _allRegionInspections;
  List<DailyRouteInspectionModel> get allInspections => _allInspections;

  Future<void> initialize() async {
    await loadAssignedRegions();
    await fetchDailyInspections();
  }

  /// Full dashboard refresh: reloads assigned regions and inspections.
  Future<void> refreshDashboard() async {
    _isLoadingInspections = true;
    _isLoadingRegions = true;
    notifyListeners();

    try {
      await loadAssignedRegions();
      await fetchDailyInspections();
    } catch (e) {
      debugPrint("Error refreshing fleet manager dashboard: $e");
    } finally {
      _isLoadingInspections = false;
      _isLoadingRegions = false;
      notifyListeners();
    }
  }

  // --- Filter Updates ---

  /// Changing the Region dropdown only filters the table, not KPI cards.
  void setSelectedRegion(String? region) {
    if (region == null || region == "All" || region.trim().isEmpty) {
      _selectedRegion = null;
    } else {
      _selectedRegion = region.trim();
    }
    _applyRegionFilterToInspections();
    notifyListeners();
  }

  void setSelectedDate(DateTime? date) {
    _selectedDate = date;
    notifyListeners();
    fetchDailyInspections();
  }

  void clearSelectedDate() {
    _selectedDate = null;
    notifyListeners();
    fetchDailyInspections();
  }

  /// Completely resets all dashboard inspection data, driver counts, assigned regions,
  /// and active filters to ensure no residual data persists across user sessions.
  void clearData() {
    _assignedRegions = [];
    _selectedRegion = null;
    _selectedDate = DateTime.now();
    _isLoadingRegions = false;
    _isLoadingInspections = false;
    _allRegionInspections = [];
    _allInspections = [];
    notifyListeners();
  }

  /// Loads assigned regions from STAFF_DETAILS collection via service
  Future<void> loadAssignedRegions() async {
    _isLoadingRegions = true;
    notifyListeners();

    try {
      final loadedRegions = await _service.fetchAssignedRegions();
      _assignedRegions = loadedRegions;
    } catch (e) {
      debugPrint(
          "Error loading assigned regions in FleetManagerDashboardProvider: $e");
    } finally {
      _isLoadingRegions = false;
      notifyListeners();
    }
  }

  /// Fetches inspections across ALL assigned regions, then filters for table view.
  Future<void> fetchDailyInspections() async {
    _isLoadingInspections = true;
    notifyListeners();

    try {
      // Query for ALL assigned regions so KPI cards have combined data.
      final list = await _service.fetchDailyRouteInspections(
        assignedRegions: _assignedRegions,
        selectedDate: _selectedDate,
      );
      _allRegionInspections = list;
      _applyRegionFilterToInspections();
    } catch (e) {
      debugPrint("Error fetching DAILY_ROUTE_INSPECTION in provider: $e");
    } finally {
      _isLoadingInspections = false;
      notifyListeners();
    }
  }

  /// Applies active _selectedRegion filter to _allInspections for the table.
  void _applyRegionFilterToInspections() {
    if (_selectedRegion == null ||
        _selectedRegion == "All" ||
        _selectedRegion!.trim().isEmpty) {
      _allInspections = List.from(_allRegionInspections);
    } else {
      final target = _selectedRegion!.trim().toLowerCase();
      _allInspections = _allRegionInspections
          .where((item) => item.region.trim().toLowerCase() == target)
          .toList();
    }
  }

  /// Marks a failed inspection checklist item as fixed in Firestore via the service,
  /// and automatically synchronizes the daily route inspections in the dashboard.
  Future<bool> markInspectionItemFixed({
    required String docId,
    String? itemId,
    required String title,
    int number = 0,
    required String remark,
  }) async {
    try {
      final success = await _service.updateInspectionItemFixedStatus(
        docId: docId,
        itemId: itemId,
        title: title,
        number: number,
        remark: remark,
      );

      if (success) {
        // Refresh daily inspections in background so KPI cards and table stay in sync
        fetchDailyInspections();
      }
      return success;
    } catch (e) {
      debugPrint("Error marking inspection item as fixed in provider: $e");
      rethrow;
    }
  }

  /// Marks multiple failed inspection checklist items as fixed in Firestore via the service,
  /// and automatically synchronizes the daily route inspections in the dashboard.
  Future<bool> markMultipleInspectionItemsFixed({
    required String docId,
    required List<RouteInspectionItem> items,
    required String remark,
  }) async {
    try {
      final payload = items
          .map((e) => (itemId: e.itemId, title: e.title, number: e.number))
          .toList();
      final success = await _service.updateMultipleInspectionItemsFixedStatus(
        docId: docId,
        items: payload,
        remark: remark,
      );

      if (success) {
        fetchDailyInspections();
      }
      return success;
    } catch (e) {
      debugPrint(
          "Error marking multiple inspection items as fixed in provider: $e");
      rethrow;
    }
  }

  bool _isExporting = false;
  String? _lastExportError;

  bool get isExporting => _isExporting;
  String? get lastExportError => _lastExportError;

  /// Downloads the Route Checklist Excel (.xlsx) report from the backend
  /// using the active dashboard filters.
  Future<bool> exportRouteChecklistToExcel({
    required List<RouteChecklistItem> items,
    List<String>? assignedRegions,
    String? selectedRegion,
    DateTime? selectedDate,
    String? selectedStatusTab,
    String? searchQuery,
  }) async {
    if (items.isEmpty) {
      _lastExportError = 'No records available to export.';
      return false;
    }

    if (_isExporting) {
      debugPrint('Export already in progress. Ignoring duplicate request.');
      return false;
    }

    _isExporting = true;
    _lastExportError = null;
    notifyListeners();

    try {
      final Map<String, String> queryParams = {};

      final effectiveRegion = selectedRegion ?? _selectedRegion;
      if (effectiveRegion != null &&
          effectiveRegion.trim().isNotEmpty &&
          effectiveRegion.trim().toLowerCase() != 'all') {
        queryParams['selectedRegion'] = effectiveRegion.trim();
      }

      final effectiveRegions = assignedRegions ?? _assignedRegions;
      if (effectiveRegions.isNotEmpty) {
        final cleanedRegions = effectiveRegions
            .map((r) => r.trim())
            .where((r) => r.isNotEmpty)
            .toList();
        if (cleanedRegions.isNotEmpty) {
          queryParams['assignedRegions'] = cleanedRegions.join(',');
        }
      }

      final effectiveDate = selectedDate ?? _selectedDate;
      if (effectiveDate != null) {
        final y = effectiveDate.year.toString().padLeft(4, '0');
        final m = effectiveDate.month.toString().padLeft(2, '0');
        final d = effectiveDate.day.toString().padLeft(2, '0');
        queryParams['selectedDate'] = '$y-$m-$d';
      }

      if (selectedStatusTab != null &&
          selectedStatusTab.trim().isNotEmpty &&
          selectedStatusTab.trim().toLowerCase() != 'all') {
        queryParams['selectedStatusTab'] = selectedStatusTab.trim();
      }

      if (searchQuery != null && searchQuery.trim().isNotEmpty) {
        queryParams['searchQuery'] = searchQuery.trim();
      }

      final baseUri = Uri.parse(
        '$backendUrl/api/fleet-manager/route-checklist/excel',
      );
      final url = queryParams.isNotEmpty
          ? baseUri.replace(queryParameters: queryParams)
          : baseUri;

      debugPrint('📡 Calling Fleet Manager Excel API: $url');

      final response = await http.get(
        url,
        headers: {
          'Accept':
              'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        },
      ).timeout(const Duration(seconds: 60));

      final contentType = (response.headers['content-type'] ?? '').toLowerCase();

      if (response.statusCode == 200 &&
          response.bodyBytes.isNotEmpty &&
          !contentType.contains('application/json')) {
        const fileName = 'Fleet Manager - Route Checklist Report.xlsx';

        if (kIsWeb) {
          final blob = html.Blob(
            [response.bodyBytes],
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          );
          final blobUrl = html.Url.createObjectUrlFromBlob(blob);
          final anchor = html.AnchorElement(href: blobUrl)
            ..setAttribute('download', fileName)
            ..style.display = 'none';
          html.document.body?.children.add(anchor);
          anchor.click();
          anchor.remove();
          html.Url.revokeObjectUrl(blobUrl);
        } else {
          final directory = await getApplicationDocumentsDirectory();
          final file = File('${directory.path}/$fileName');
          await file.writeAsBytes(response.bodyBytes);
        }

        return true;
      }

      String errorDetail = 'Server returned status ${response.statusCode}';
      try {
        if (response.body.isNotEmpty) {
          final decoded = jsonDecode(response.body);
          if (decoded is Map && decoded['message'] != null) {
            errorDetail = decoded['message'].toString();
          }
        }
      } catch (_) {}

      _lastExportError = 'Failed to download Excel: $errorDetail';
      debugPrint('❌ Fleet Excel API error: $_lastExportError');
      return false;
    } catch (e) {
      _lastExportError = 'Failed to download Excel: $e';
      debugPrint('❌ Error downloading Route Checklist Excel: $e');
      return false;
    } finally {
      _isExporting = false;
      notifyListeners();
    }
  }
}
