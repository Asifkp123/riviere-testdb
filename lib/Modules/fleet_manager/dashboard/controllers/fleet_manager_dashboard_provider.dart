import 'package:flutter/material.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/services/fleet_manager_dashboard_service.dart';

/// Provider managing Fleet Manager dashboard state, assigned regions,
/// active region filters, and date filters.
class FleetManagerDashboardProvider with ChangeNotifier {
  final FleetManagerDashboardService _service;

  FleetManagerDashboardProvider({FleetManagerDashboardService? service})
      : _service = service ?? FleetManagerDashboardService() {
    loadAssignedRegions();
  }

  List<String> _assignedRegions = [];
  String? _selectedRegion;
  DateTime? _selectedDate;
  bool _isLoadingRegions = false;

  List<String> get assignedRegions => _assignedRegions;
  String? get selectedRegion => _selectedRegion;
  DateTime? get selectedDate => _selectedDate;
  bool get isLoadingRegions => _isLoadingRegions;

  /// Updates the active region filter. Pass null or "All" to reset.
  void setSelectedRegion(String? region) {
    if (region == null || region == "All" || region.trim().isEmpty) {
      _selectedRegion = null;
    } else {
      _selectedRegion = region.trim();
    }
    notifyListeners();
  }

  /// Updates the active date filter
  void setSelectedDate(DateTime? date) {
    _selectedDate = date;
    notifyListeners();
  }

  /// Clears the active date filter
  void clearSelectedDate() {
    _selectedDate = null;
    notifyListeners();
  }

  /// Fetches assigned regions from STAFF_DETAILS via FleetManagerDashboardService
  Future<void> loadAssignedRegions() async {
    _isLoadingRegions = true;
    notifyListeners();

    try {
      final regions = await _service.fetchAssignedRegions();
      _assignedRegions = regions;
    } catch (e) {
      debugPrint("Error loading assigned regions in FleetManagerDashboardProvider: $e");
    } finally {
      _isLoadingRegions = false;
      notifyListeners();
    }
  }
}

