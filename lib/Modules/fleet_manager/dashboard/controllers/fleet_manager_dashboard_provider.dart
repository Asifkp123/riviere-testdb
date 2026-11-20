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
  bool _isLoadingTotalDrivers = false;

  int _totalDrivers = 0;
  List<DailyRouteInspectionModel> _allInspections = [];

  // --- Getters ---
  List<String> get assignedRegions => _assignedRegions;
  String? get selectedRegion => _selectedRegion;
  DateTime? get selectedDate => _selectedDate;
  bool get isLoadingRegions => _isLoadingRegions;
  bool get isLoadingInspections => _isLoadingInspections;
  bool get isLoadingTotalDrivers => _isLoadingTotalDrivers;
  int get totalDrivers => _totalDrivers;
  List<DailyRouteInspectionModel> get allInspections => _allInspections;

  Future<void> initialize() async {
    await loadAssignedRegions();
    await Future.wait([
      fetchDailyInspections(),
      fetchTotalDrivers(),
    ]);
  }

  // --- Filter Updates ---
  void setSelectedRegion(String? region) {
    if (region == null || region == "All" || region.trim().isEmpty) {
      _selectedRegion = null;
    } else {
      _selectedRegion = region.trim();
    }
    notifyListeners();
    fetchDailyInspections();
    fetchTotalDrivers();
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

  /// Fetches total driver count from STAFF_DETAILS collection
  Future<void> fetchTotalDrivers() async {
    _isLoadingTotalDrivers = true;
    notifyListeners();

    try {
      final count = await _service.fetchTotalDrivers(
        _assignedRegions,
        selectedRegion: _selectedRegion,
      );
      _totalDrivers = count;
    } catch (e) {
      debugPrint("Error fetching total drivers in provider: $e");
    } finally {
      _isLoadingTotalDrivers = false;
      notifyListeners();
    }
  }

  /// Fetch the home screen Table in daily route inspection
  Future<void> fetchDailyInspections() async {
    _isLoadingInspections = true;
    notifyListeners();

    try {
      final list = await _service.fetchDailyRouteInspections(
        assignedRegions: _assignedRegions,
        selectedRegion: _selectedRegion,
        selectedDate: _selectedDate,
      );
      _allInspections = list;
    } catch (e) {
      debugPrint("Error fetching DAILY_ROUTE_INSPECTION in provider: $e");
    } finally {
      _isLoadingInspections = false;
      notifyListeners();
    }
  }
}
