import 'package:flutter/material.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/models/daily_route_inspection_model.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/services/fleet_manager_dashboard_service.dart';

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
        final note = e.driverNote.trim();
        return note.isNotEmpty && note != "-";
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
}
