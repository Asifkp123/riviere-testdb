import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/models/daily_route_inspection_model.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/services/fleet_manager_dashboard_service.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/views/widgets/fleet_manager_route_table.dart';

/// Provider managing Fleet Manager dashboard state, live ROUTES stream,
/// live DAILY_ROUTE_INSPECTION stream, active drivers real-time stream,
/// assigned regions, search queries, status tabs, and date filters.
class FleetManagerDashboardProvider with ChangeNotifier {
  final FleetManagerDashboardService _service;
  StreamSubscription<List<DailyRouteInspectionModel>>? _inspectionSubscription;
  StreamSubscription<List<DocumentSnapshot>>? _driversSubscription;

  FleetManagerDashboardProvider({FleetManagerDashboardService? service})
      : _service = service ?? FleetManagerDashboardService() {
    loadAssignedRegions();
    fetchRoutes();
    listenToDailyInspections();
  }

  // --- Region State ---
  List<String> _assignedRegions = [];
  String? _selectedRegion;
  DateTime? _selectedDate = DateTime.now();
  bool _isLoadingRegions = false;

  // --- Active Drivers State ---
  List<DocumentSnapshot> _activeDriverDocs = [];
  int _totalActiveDriversCount = 0;
  bool _isLoadingDrivers = false;

  // --- Routes Master State (from ROUTES collection) ---
  List<FleetRouteMasterModel> _allMasterRoutes = [];
  bool _isLoadingRoutes = true;
  String? _routesError;

  // --- Inspection State (from DAILY_ROUTE_INSPECTION collection) ---
  List<DailyRouteInspectionModel> _allInspections = [];
  bool _isLoadingInspections = true;
  String? _inspectionsError;

  // --- UI Filter State ---
  String _selectedStatusTab = "All";
  String _searchQuery = "";

  // --- Getters ---
  List<String> get assignedRegions => _assignedRegions;
  String? get selectedRegion => _selectedRegion;
  DateTime? get selectedDate => _selectedDate;
  bool get isLoadingRegions => _isLoadingRegions;
  bool get isLoadingDrivers => _isLoadingDrivers;

  List<FleetRouteMasterModel> get allMasterRoutes => _allMasterRoutes;
  List<DailyRouteInspectionModel> get allInspections => _allInspections;
  bool get isLoading =>
      (_isLoadingRoutes && _allMasterRoutes.isEmpty) ||
      (_isLoadingInspections && _allInspections.isEmpty);
  bool get isLoadingRoutes => _isLoadingRoutes;
  bool get isLoadingInspections => _isLoadingInspections;
  String? get inspectionsError => _routesError ?? _inspectionsError;
  String get selectedStatusTab => _selectedStatusTab;
  String get searchQuery => _searchQuery;

  // --- Route Fetching & Live Stream Subscriptions ---

  /// Fetches routes from ROUTES collection via .get() one-shot fetch for assigned regions
  Future<void> fetchRoutes([List<String>? regions]) async {
    _isLoadingRoutes = true;
    notifyListeners();

    try {
      final routes = await _service.fetchRoutes(
        regionNames: regions ?? _assignedRegions,
      );
      _allMasterRoutes = routes;
      _isLoadingRoutes = false;
      _routesError = null;
    } catch (error) {
      debugPrint("Error fetching ROUTES: $error");
      _isLoadingRoutes = false;
      _routesError = error.toString();
    } finally {
      notifyListeners();
    }
  }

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

  /// Re-triggers fetching of regions, routes, and live inspection stream
  Future<void> refresh() async {
    await loadAssignedRegions();
    await fetchRoutes();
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
    _selectedDate = DateTime.now();
    _searchQuery = "";
    notifyListeners();
  }

  // --- Matching Helpers ---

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

    // 2. Check UPDATED_AT timestamp
    if (item.updatedAt != null) {
      final dt = item.updatedAt!.toDate();
      if (dt.year == targetDate.year &&
          dt.month == targetDate.month &&
          dt.day == targetDate.day) {
        return true;
      }
    }

    // 3. Check INSPECTION_DATE string formats
    if (item.inspectionDate != null && item.inspectionDate!.isNotEmpty) {
      final dateStr = item.inspectionDate!.trim().toLowerCase();
      final targetFormatted1 = DateFormat('dd/MM/yyyy').format(targetDate).toLowerCase();
      final targetFormatted2 = DateFormat('d/M/yyyy').format(targetDate).toLowerCase();
      final targetFormatted3 = DateFormat('d MMM').format(targetDate).toLowerCase();
      final targetFormatted4 = DateFormat('yyyy-MM-dd').format(targetDate).toLowerCase();
      final targetFormatted5 = DateFormat('dd-MM-yyyy').format(targetDate).toLowerCase();

      if (dateStr == targetFormatted1 ||
          dateStr == targetFormatted2 ||
          dateStr == targetFormatted4 ||
          dateStr == targetFormatted5 ||
          dateStr.contains(targetFormatted3)) {
        return true;
      }
    }

    return false;
  }

  bool _isRouteMatching(
    FleetRouteMasterModel masterRoute,
    DailyRouteInspectionModel inspection,
  ) {
    // Check region match if both have regions specified
    if (masterRoute.regionName.isNotEmpty && inspection.region.isNotEmpty) {
      final rMaster = masterRoute.regionName.trim().toLowerCase();
      final rInsp = inspection.region.trim().toLowerCase();
      if (rMaster != rInsp) return false;
    }

    // 1. Direct ID match
    if (masterRoute.id.isNotEmpty && inspection.routeId.isNotEmpty) {
      if (masterRoute.id.trim().toLowerCase() ==
          inspection.routeId.trim().toLowerCase()) {
        return true;
      }
    }

    // 2. Normalization: strip "route", "#", "-", spaces
    String clean(String s) {
      return s
          .toLowerCase()
          .replaceAll('route', '')
          .replaceAll('#', '')
          .replaceAll('-', '')
          .trim();
    }

    final cleanMaster = clean(masterRoute.routeNo);
    final cleanInspRoute = clean(inspection.route);
    final cleanInspId = clean(inspection.routeId);

    if (cleanMaster.isNotEmpty) {
      if (cleanMaster == cleanInspRoute || cleanMaster == cleanInspId) {
        return true;
      }
    }

    // 3. Direct lowercase match
    final masterLower = masterRoute.routeNo.trim().toLowerCase();
    final inspRouteLower = inspection.route.trim().toLowerCase();
    return masterLower.isNotEmpty && (masterLower == inspRouteLower);
  }

  /// Finds the best matching inspection for a route on the target date.
  /// If any inspection for this route is completed, prioritizes the completed one.
  DailyRouteInspectionModel? _findInspectionForRoute(
    FleetRouteMasterModel masterRoute,
    DateTime? targetDate,
  ) {
    final matching = _allInspections.where((insp) {
      if (!_isRouteMatching(masterRoute, insp)) return false;
      if (targetDate != null && !_isDateMatching(insp, targetDate)) {
        return false;
      }
      return true;
    }).toList();

    if (matching.isEmpty) return null;

    // Prioritize completed inspection
    final completed = matching
        .where((i) => i.status.trim().toLowerCase() == 'completed');
    if (completed.isNotEmpty) {
      return completed.first;
    }

    // Return the first inspection (which will be pending)
    return matching.first;
  }

  /// Looks up active driver for this route from STAFF_DETAILS cache
  DocumentSnapshot? _findDriverForRoute(FleetRouteMasterModel route) {
    final cleanRoute =
        route.routeNo.toLowerCase().replaceAll('route', '').trim();
    for (final doc in _activeDriverDocs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final r = data['STAFF_ROUTE'] ?? data['ROUTE'] ?? data['ROUTES'];
      if (r is List) {
        final matches = r.any((item) {
          final s =
              item.toString().toLowerCase().replaceAll('route', '').trim();
          return s == cleanRoute ||
              item.toString().trim().toLowerCase() ==
                  route.routeNo.trim().toLowerCase();
        });
        if (matches) return doc;
      } else if (r != null) {
        final s = r.toString().toLowerCase().replaceAll('route', '').trim();
        if (s == cleanRoute ||
            r.toString().trim().toLowerCase() ==
                route.routeNo.trim().toLowerCase()) {
          return doc;
        }
      }
    }
    return null;
  }

  /// Builds a UI RouteChecklistItem representing an assigned route and its inspection state
  RouteChecklistItem _buildRouteChecklistItem({
    required int slNo,
    required FleetRouteMasterModel masterRoute,
    required DailyRouteInspectionModel? inspection,
    required DateTime targetDate,
  }) {
    // Status Logic:
    // - No inspection -> Pending
    // - Inspection pending -> Pending
    // - Inspection completed -> Completed
    final isCompleted = inspection != null &&
        inspection.status.trim().toLowerCase() == 'completed';
    final status = isCompleted ? 'Completed' : 'Pending';

    // Format Route No
    String displayRouteNo = masterRoute.routeNo;
    if (!displayRouteNo.toLowerCase().startsWith('route')) {
      displayRouteNo = 'Route $displayRouteNo';
    }

    // Day & Date strings
    String day;
    String date;
    DateTime? rawDate;

    if (inspection != null) {
      day = inspection.day.isNotEmpty
          ? inspection.day
          : (inspection.createdAt != null
              ? DateFormat('EEEE').format(inspection.createdAt!.toDate())
              : DateFormat('EEEE').format(targetDate));

      if (inspection.inspectionDate != null &&
          inspection.inspectionDate!.isNotEmpty) {
        date = inspection.inspectionDate!;
      } else if (inspection.createdAt != null) {
        date = DateFormat('d MMM, yyyy')
            .format(inspection.createdAt!.toDate());
      } else {
        date = DateFormat('d MMM, yyyy').format(targetDate);
      }

      rawDate = inspection.createdAt?.toDate() ?? targetDate;
    } else {
      day = DateFormat('EEEE').format(targetDate);
      date = DateFormat('d MMM, yyyy').format(targetDate);
      rawDate = targetDate;
    }

    // Driver / Staff & Vehicle
    String vehicle = '-';
    String staff = '-';

    if (inspection != null) {
      if (inspection.vehicleNumber.trim().isNotEmpty) {
        vehicle = inspection.vehicleNumber.trim();
      }
      if (inspection.staffName.trim().isNotEmpty) {
        staff = inspection.staffName.trim();
      }
    }

    // Fallback to active driver mapped to this route if empty
    if (vehicle == '-' || staff == '-') {
      final driverDoc = _findDriverForRoute(masterRoute);
      if (driverDoc != null) {
        final dData = driverDoc.data() as Map<String, dynamic>? ?? {};
        if (staff == '-') {
          final dName = (dData['STAFF_NAME'] ?? '').toString().trim();
          if (dName.isNotEmpty) staff = dName;
        }
        if (vehicle == '-') {
          final dVeh = (dData['STAFF_VEHICLE'] ??
                  dData['VEHICLE_NUMBER'] ??
                  dData['VEHICLE'] ??
                  '')
              .toString()
              .trim();
          if (dVeh.isNotEmpty) vehicle = dVeh;
        }
      }
    }

    // Check items / inspection items for details view
    List<RouteInspectionItem>? mappedInspections;
    int passedCount = 0;
    int failedCount = 0;

    if (inspection != null) {
      passedCount = inspection.passedCount;
      failedCount = inspection.failedCount;

      if (passedCount == 0 &&
          failedCount == 0 &&
          inspection.fleetCheckItems.isNotEmpty) {
        passedCount = inspection.fleetCheckItems
            .where((c) => c.status.trim().toLowerCase() == 'pass')
            .length;
        failedCount = inspection.fleetCheckItems
            .where((c) => c.status.trim().toLowerCase() == 'fail')
            .length;
      }

      mappedInspections = inspection.fleetCheckItems.asMap().entries.map((entry) {
        final index = entry.key + 1;
        final check = entry.value;
        String? timeStr;
        if (check.submittedTime != null) {
          try {
            timeStr =
                DateFormat('hh:mm a').format(check.submittedTime!.toDate());
          } catch (_) {}
        }

        final isPass = check.status.trim().toLowerCase() == 'pass';
        final noteText = check.driverNote.trim().isNotEmpty
            ? check.driverNote.trim()
            : (isPass ? 'Check passed.' : 'Check failed.');

        final effectivePhotos = check.effectivePhotos;

        return RouteInspectionItem(
          number: index,
          title: check.title.isNotEmpty ? check.title : 'Checklist Item $index',
          note: noteText,
          time: timeStr,
          secondaryStatus: check.status,
          isPass: isPass,
          photoAsset: check.photo.isNotEmpty
              ? check.photo
              : (effectivePhotos.isNotEmpty ? effectivePhotos.first : null),
          photos: effectivePhotos,
        );
      }).toList();
    }

    String submittedTimeStr = '-';
    String driverNoteStr = '-';

    if (inspection != null) {
      final rawSub = inspection.submittedTime ?? inspection.createdAt;
      if (rawSub != null) {
        try {
          submittedTimeStr = DateFormat('hh:mm a').format(rawSub.toDate());
        } catch (_) {}
      }

      if (inspection.driverNote.trim().isNotEmpty) {
        driverNoteStr = inspection.driverNote.trim();
      }
    }

    return RouteChecklistItem(
      slNo: slNo,
      routeNo: displayRouteNo,
      day: day,
      date: date,
      status: status,
      vehicle: vehicle,
      staff: staff,
      region: masterRoute.regionName.isNotEmpty
          ? masterRoute.regionName
          : (inspection?.region ?? ''),
      id: inspection?.id ?? masterRoute.id,
      passedCount: passedCount,
      failedCount: failedCount,
      rawDate: rawDate,
      inspectionItems:
          mappedInspections != null && mappedInspections.isNotEmpty
              ? mappedInspections
              : null,
      submittedTime: submittedTimeStr,
      driverNote: driverNoteStr,
    );
  }

  // --- Filtering & Route Aggregation ---

  /// All routes from ROUTES belonging to the Fleet Manager's assigned regions.
  List<FleetRouteMasterModel> get assignedRoutes {
    if (_assignedRegions.isEmpty) return _allMasterRoutes;
    final assignedSet = _assignedRegions
        .map((r) => r.trim().toLowerCase())
        .where((r) => r.isNotEmpty)
        .toSet();

    return _allMasterRoutes.where((item) {
      return assignedSet.contains(item.regionName.trim().toLowerCase()) ||
          assignedSet.contains(item.regionId.trim().toLowerCase());
    }).toList();
  }

  /// All inspections belonging to the logged-in Fleet Manager's assigned regions.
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

  /// Base filtered routes mapped to RouteChecklistItem matching selected region, date, and search query.
  /// (Does not apply selectedStatusTab so tab badge counts stay accurate)
  List<RouteChecklistItem> get baseFilteredRouteItems {
    final targetDate = _selectedDate ?? DateTime.now();

    // 1. Filter master routes by region dropdown
    List<FleetRouteMasterModel> routesToProcess;
    if (_selectedRegion != null &&
        _selectedRegion != "All" &&
        _selectedRegion!.trim().isNotEmpty) {
      final regLower = _selectedRegion!.trim().toLowerCase();
      routesToProcess = assignedRoutes.where((r) {
        return r.regionName.trim().toLowerCase() == regLower ||
            r.regionId.trim().toLowerCase() == regLower;
      }).toList();
    } else {
      routesToProcess = assignedRoutes;
    }

    // 2. Map each route to RouteChecklistItem with inspection status
    final allMapped = <RouteChecklistItem>[];
    for (int i = 0; i < routesToProcess.length; i++) {
      final route = routesToProcess[i];
      final inspection = _findInspectionForRoute(route, _selectedDate);
      allMapped.add(_buildRouteChecklistItem(
        slNo: i + 1,
        masterRoute: route,
        inspection: inspection,
        targetDate: targetDate,
      ));
    }

    // 3. Search query filter
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) {
      return allMapped;
    }

    return allMapped.where((item) {
      return item.routeNo.toLowerCase().contains(q) ||
          item.vehicle.toLowerCase().contains(q) ||
          item.staff.toLowerCase().contains(q) ||
          item.region.toLowerCase().contains(q);
    }).toList();
  }

  /// Tab Counts for the filter bar
  int get totalCount => baseFilteredRouteItems.length;

  int get pendingCount => baseFilteredRouteItems
      .where((e) => e.status.trim().toLowerCase() == "pending")
      .length;

  int get completedCount => baseFilteredRouteItems
      .where((e) => e.status.trim().toLowerCase() == "completed")
      .length;

  int get failedInspectionsTabCount =>
      baseFilteredRouteItems.where((e) => e.failedCount > 0).length;

  int get extraCommentsTabCount => baseFilteredRouteItems
      .where((e) =>
          e.inspectionItems?.any((check) => check.note.isNotEmpty) == true)
      .length;

  /// Fully filtered route checklist items including the selected status tab
  List<RouteChecklistItem> get filteredRouteChecklistItems {
    final base = baseFilteredRouteItems;
    List<RouteChecklistItem> filtered;

    if (_selectedStatusTab == "All") {
      filtered = base;
    } else if (_selectedStatusTab.toLowerCase() == "completed") {
      filtered = base
          .where((e) => e.status.trim().toLowerCase() == "completed")
          .toList();
    } else if (_selectedStatusTab.toLowerCase() == "pending") {
      filtered = base
          .where((e) => e.status.trim().toLowerCase() == "pending")
          .toList();
    } else if (_selectedStatusTab.toLowerCase() == "failed inspections" ||
        _selectedStatusTab.toLowerCase() == "failed") {
      filtered = base.where((e) => e.failedCount > 0).toList();
    } else if (_selectedStatusTab.toLowerCase() == "extra comments") {
      filtered = base
          .where((e) =>
              e.inspectionItems?.any((check) => check.note.isNotEmpty) == true)
          .toList();
    } else {
      filtered = base
          .where((e) =>
              e.status.trim().toLowerCase() ==
              _selectedStatusTab.trim().toLowerCase())
          .toList();
    }

    // Re-index slNo sequentially
    return filtered.asMap().entries.map((entry) {
      final item = entry.value;
      return RouteChecklistItem(
        slNo: entry.key + 1,
        routeNo: item.routeNo,
        day: item.day,
        date: item.date,
        status: item.status,
        vehicle: item.vehicle,
        staff: item.staff,
        region: item.region,
        id: item.id,
        passedCount: item.passedCount,
        failedCount: item.failedCount,
        rawDate: item.rawDate,
        inspectionItems: item.inspectionItems,
        submittedTime: item.submittedTime,
        driverNote: item.driverNote,
      );
    }).toList();
  }

  // --- KPI / Metric Card Computed Statistics ---

  /// Total active drivers count from STAFF_DETAILS for all assigned regions.
  int get totalDriversCount => _totalActiveDriversCount > 0
      ? _totalActiveDriversCount
      : _activeDriverDocs.length;

  /// Number of completed route inspections today for assigned regions
  int get completedTodayCount {
    final now = DateTime.now();
    int completed = 0;
    for (final route in assignedRoutes) {
      final hasCompleted = _allInspections.any((insp) =>
          _isRouteMatching(route, insp) &&
          _isDateMatching(insp, now) &&
          insp.status.trim().toLowerCase() == 'completed');
      if (hasCompleted) completed++;
    }
    return completed;
  }

  /// Count of pending route inspections for today across all assigned regions:
  /// Total Assigned Routes - Routes Completed Today
  int get pendingTodayCount {
    final total = assignedRoutes.length;
    final completed = completedTodayCount;
    final pending = total - completed;
    return pending < 0 ? 0 : pending;
  }

  /// Total reported faults (failed checks) for today across all assigned regions
  int get reportedFaultsTodayCount {
    final now = DateTime.now();
    final todayInspections =
        assignedInspections.where((e) => _isDateMatching(e, now));
    int faults = 0;
    for (final item in todayInspections) {
      faults += item.failedCount;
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

  // --- Staff Assigned Regions Fetching & Active Drivers Stream ---

  Future<void> loadAssignedRegions([List<String>? regions]) async {
    _isLoadingRegions = true;
    notifyListeners();

    try {
      final loadedRegions = (regions != null && regions.isNotEmpty)
          ? regions
          : await _service.fetchAssignedRegions();
      _assignedRegions = loadedRegions;
      listenToActiveDrivers(loadedRegions);
      await fetchRoutes(loadedRegions);
    } catch (e) {
      debugPrint(
          "Error loading assigned regions in FleetManagerDashboardProvider: $e");
    } finally {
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

  /// Compatibility wrapper for fetchTotalActiveDrivers
  Future<void> fetchTotalActiveDrivers([List<String>? regions]) async {
    listenToActiveDrivers(regions);
  }

  @override
  void dispose() {
    _inspectionSubscription?.cancel();
    _driversSubscription?.cancel();
    super.dispose();
  }
}
