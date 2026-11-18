import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/models/daily_route_inspection_model.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/services/fleet_manager_dashboard_service.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/views/widgets/fleet_manager_route_table.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider managing Fleet Manager dashboard state, live DAILY_ROUTE_INSPECTION stream,
/// assigned regions real-time stream, active drivers real-time stream,
/// search queries, status tabs, and date filters.
class FleetManagerDashboardProvider with ChangeNotifier {
  final FleetManagerDashboardService _service;
  StreamSubscription<List<DailyRouteInspectionModel>>? _inspectionSubscription;
  StreamSubscription<List<String>>? _regionsSubscription;
  StreamSubscription<List<DocumentSnapshot>>? _driversSubscription;

  FleetManagerDashboardProvider({FleetManagerDashboardService? service})
      : _service = service ?? FleetManagerDashboardService() {
    listenToAssignedRegions();
    listenToDailyInspections();
  }

  // --- Region State ---
  List<String> _assignedRegions = [];
  String? _selectedRegion;
  DateTime? _selectedDate;
  bool _isLoadingRegions = false;

  // --- Active Drivers State ---
  List<DocumentSnapshot> _activeDriverDocs = [];
  int _totalActiveDriversCount = 0;
  bool _isLoadingDrivers = false;

  // --- Inspection State ---
  List<DailyRouteInspectionModel> _allInspections = [];
  bool _isLoadingInspections = true;
  String? _inspectionsError;
  String _selectedStatusTab = "All";
  String _searchQuery = "";

  // --- Getters ---
  List<String> get assignedRegions => _assignedRegions;
  String? get selectedRegion => _selectedRegion;
  DateTime? get selectedDate => _selectedDate;
  bool get isLoadingRegions => _isLoadingRegions;
  bool get isLoadingDrivers => _isLoadingDrivers;

  List<DailyRouteInspectionModel> get allInspections => _allInspections;
  bool get isLoading => _isLoadingInspections;
  bool get isLoadingInspections => _isLoadingInspections;
  String? get inspectionsError => _inspectionsError;
  String get selectedStatusTab => _selectedStatusTab;
  String get searchQuery => _searchQuery;

  // --- Live Stream Subscription ---
  /// Listens to real-time updates from DAILY_ROUTE_INSPECTION in Firestore
  void listenToDailyInspections() {
    _isLoadingInspections = true;
    notifyListeners();

    _inspectionSubscription?.cancel();
    _inspectionSubscription = _service.streamDailyRouteInspections().listen(
      (inspections) {
        _allInspections = inspections;
        _isLoadingInspections = false;
        _inspectionsError = null;
        notifyListeners();
      },
      onError: (error) {
        debugPrint("Error listening to DAILY_ROUTE_INSPECTION: $error");
        _isLoadingInspections = false;
        _inspectionsError = error.toString();
        notifyListeners();
      },
    );
  }

  /// Re-triggers real-time streams for assigned regions, active drivers, and inspections
  Future<void> refresh() async {
    await listenToAssignedRegions();
    listenToDailyInspections();
  }

  // --- Filter Updates ---
  void setSelectedStatusTab(String tab) {
    _selectedStatusTab = tab;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedRegion(String? region) {
    if (region == null || region == "All" || region.trim().isEmpty) {
      _selectedRegion = null;
    } else {
      _selectedRegion = region.trim();
    }
    notifyListeners();
  }

  void setSelectedDate(DateTime? date) {
    _selectedDate = date;
    notifyListeners();
  }

  void clearSelectedDate() {
    _selectedDate = null;
    notifyListeners();
  }

  void resetFilters() {
    _selectedStatusTab = "All";
    _selectedRegion = null;
    _selectedDate = null;
    _searchQuery = "";
    notifyListeners();
  }

  // --- Filter Logic ---
  bool _isDateMatching(DailyRouteInspectionModel item, DateTime targetDate) {
    // 1. Check CREATED_AT timestamp
    if (item.createdAt != null) {
      final dt = item.createdAt!.toDate();
      if (dt.year == targetDate.year &&
          dt.month == targetDate.month &&
          dt.day == targetDate.day) {
        return true;
      }
    }

    // 2. Check INSPECTION_DATE string (e.g. "16/11/2026" or "16-11-2026")
    if (item.inspectionDate != null && item.inspectionDate!.isNotEmpty) {
      final dateStr = item.inspectionDate!.trim();
      final targetFormatted1 = DateFormat('dd/MM/yyyy').format(targetDate);
      final targetFormatted2 = DateFormat('d/M/yyyy').format(targetDate);
      final targetFormatted3 = DateFormat('d MMM').format(targetDate).toLowerCase();

      if (dateStr == targetFormatted1 ||
          dateStr == targetFormatted2 ||
          dateStr.toLowerCase().contains(targetFormatted3)) {
        return true;
      }
    }

    return false;
  }

  /// Returns all inspections belonging to the regions assigned to the logged-in Fleet Manager.
  /// If assignedRegions is empty (or not yet loaded), falls back to all inspections.
  List<DailyRouteInspectionModel> get assignedInspections {
    if (_assignedRegions.isEmpty) return _allInspections;
    final assignedSet = _assignedRegions
        .map((r) => r.trim().toLowerCase())
        .where((r) => r.isNotEmpty)
        .toSet();
    return _allInspections.where((item) {
      return assignedSet.contains(item.region.trim().toLowerCase());
    }).toList();
  }

  /// Base filtered inspections (matching search, region, and date; ignoring status tab).
  /// Used to compute badge count indicators for "All", "Pending", and "Completed" tabs.
  List<DailyRouteInspectionModel> get baseFilteredInspections {
    return _allInspections.where((item) {
      // 1. Search Query
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          item.route.toLowerCase().contains(q) ||
          item.routeId.toLowerCase().contains(q) ||
          item.vehicleNumber.toLowerCase().contains(q) ||
          item.staffName.toLowerCase().contains(q);

      // 2. Region Filter:
      // When a specific region is selected, filter by that region.
      // When "All" is selected (or null), filter to show all regions assigned to the logged-in Fleet Manager.
      bool matchesRegion;
      if (_selectedRegion != null &&
          _selectedRegion != "All" &&
          _selectedRegion!.trim().isNotEmpty) {
        matchesRegion = item.region.trim().toLowerCase() ==
            _selectedRegion!.trim().toLowerCase();
      } else {
        if (_assignedRegions.isNotEmpty) {
          final assignedSet = _assignedRegions
              .map((r) => r.trim().toLowerCase())
              .where((r) => r.isNotEmpty)
              .toSet();
          matchesRegion = assignedSet.contains(item.region.trim().toLowerCase());
        } else {
          matchesRegion = true;
        }
      }

      // 3. Date Filter
      final matchesDate = _selectedDate == null ||
          _isDateMatching(item, _selectedDate!);

      return matchesSearch && matchesRegion && matchesDate;
    }).toList();
  }

  /// Tab Counts for the filter bar
  int get totalCount => baseFilteredInspections.length;

  int get pendingCount => baseFilteredInspections
      .where((e) => e.status.trim().toLowerCase() == "pending")
      .length;

  int get completedCount => baseFilteredInspections
      .where((e) => e.status.trim().toLowerCase() == "completed")
      .length;

  int get failedInspectionsTabCount => baseFilteredInspections
      .where((e) =>
          e.failedCount > 0 ||
          e.fleetCheckItems
              .any((check) => check.status.trim().toLowerCase() == 'fail'))
      .length;

  int get extraCommentsTabCount => baseFilteredInspections
      .where((e) => e.fleetCheckItems
          .any((check) => check.driverNote.trim().isNotEmpty))
      .length;

  /// Fully filtered inspections including the selected status tab
  List<DailyRouteInspectionModel> get filteredInspections {
    return baseFilteredInspections.where((item) {
      if (_selectedStatusTab == "All") return true;
      if (_selectedStatusTab.toLowerCase() == "failed inspections" ||
          _selectedStatusTab.toLowerCase() == "failed") {
        return item.failedCount > 0 ||
            item.fleetCheckItems.any(
                (check) => check.status.trim().toLowerCase() == 'fail');
      }
      if (_selectedStatusTab.toLowerCase() == "extra comments") {
        return item.fleetCheckItems
            .any((check) => check.driverNote.trim().isNotEmpty);
      }
      return item.status.trim().toLowerCase() ==
          _selectedStatusTab.toLowerCase();
    }).toList();
  }

  /// Converts filtered inspections to UI RouteChecklistItem objects
  List<RouteChecklistItem> get filteredRouteChecklistItems {
    final list = filteredInspections;
    return list.asMap().entries.map((entry) {
      return entry.value.toRouteChecklistItem(entry.key + 1);
    }).toList();
  }

  // --- KPI / Metric Card Computed Statistics ---
  /// Total active drivers count from STAFF_DETAILS for all assigned regions.
  /// Kept fixed / unchanged when table region filter is applied.
  int get totalDriversCount =>
      _totalActiveDriversCount > 0 ? _totalActiveDriversCount : _activeDriverDocs.length;

  /// Count of pending inspections for today across all assigned regions
  int get pendingTodayCount {
    final now = DateTime.now();
    final todayInspections = assignedInspections.where((e) => _isDateMatching(e, now));
    return todayInspections
        .where((e) => e.status.trim().toLowerCase() == "pending")
        .length;
  }

  /// Total reported faults (failed checks) for today across all assigned regions
  int get reportedFaultsTodayCount {
    final now = DateTime.now();
    final todayInspections = assignedInspections.where((e) => _isDateMatching(e, now));
    int faults = 0;
    for (final item in todayInspections) {
      faults += item.failedCount;
      // Also count any failed item in fleetCheckItems if failedCount was 0
      if (item.failedCount == 0 && item.fleetCheckItems.isNotEmpty) {
        faults += item.fleetCheckItems
            .where((check) => check.status.trim().toLowerCase() == 'fail')
            .length;
      }
    }
    return faults;
  }

  /// Inspections where driver left additional notes or comments across all assigned regions
  int get extraCommentsCount {
    int count = 0;
    for (final item in assignedInspections) {
      final hasNote = item.fleetCheckItems
          .any((check) => check.driverNote.trim().isNotEmpty);
      if (hasNote) count++;
    }
    return count;
  }

  // --- Real-time Streams for Assigned Regions & Active Drivers ---
  /// Subscribes to real-time assigned regions stream from STAFF_DETAILS for current user
  Future<void> listenToAssignedRegions([List<String>? initialRegions]) async {
    _isLoadingRegions = true;
    notifyListeners();

    if (initialRegions != null && initialRegions.isNotEmpty) {
      _assignedRegions = initialRegions;
      listenToActiveDrivers(initialRegions);
      _isLoadingRegions = false;
      notifyListeners();
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId') ?? '';

      // Instant cached display
      if (_assignedRegions.isEmpty) {
        final cached = prefs.getStringList('fmRegionNames');
        if (cached != null && cached.isNotEmpty) {
          _assignedRegions = cached;
          listenToActiveDrivers(cached);
          _isLoadingRegions = false;
          notifyListeners();
        }
      }

      _regionsSubscription?.cancel();
      _regionsSubscription =
          _service.streamAssignedRegions(userId).listen((regions) {
        if (regions.isNotEmpty) {
          _assignedRegions = regions;
          prefs.setStringList('fmRegionNames', regions);
        }
        _isLoadingRegions = false;
        listenToActiveDrivers(_assignedRegions);
        notifyListeners();
      }, onError: (e) {
        debugPrint("Error in streamAssignedRegions: $e");
        _isLoadingRegions = false;
        notifyListeners();
      });
    } catch (e) {
      debugPrint("Error setting up streamAssignedRegions: $e");
      _isLoadingRegions = false;
      notifyListeners();
    }
  }

  /// Subscribes to real-time active drivers stream from STAFF_DETAILS for assigned regions
  void listenToActiveDrivers([List<String>? regions]) {
    final effectiveRegions = regions ?? _assignedRegions;
    _isLoadingDrivers = true;
    notifyListeners();

    _driversSubscription?.cancel();
    _driversSubscription = _service
        .streamActiveDrivers(regionNames: effectiveRegions)
        .listen((docs) {
      _activeDriverDocs = docs;
      _totalActiveDriversCount = docs.length;
      _isLoadingDrivers = false;
      notifyListeners();
    }, onError: (e) {
      debugPrint("Error in streamActiveDrivers: $e");
      _isLoadingDrivers = false;
      notifyListeners();
    });
  }

  /// Compatibility wrapper for loadAssignedRegions
  Future<void> loadAssignedRegions([List<String>? regions]) async {
    await listenToAssignedRegions(regions);
  }

  /// Compatibility wrapper for fetchTotalActiveDrivers
  Future<void> fetchTotalActiveDrivers([List<String>? regions]) async {
    listenToActiveDrivers(regions);
  }

  @override
  void dispose() {
    _inspectionSubscription?.cancel();
    _regionsSubscription?.cancel();
    _driversSubscription?.cancel();
    super.dispose();
  }
}
