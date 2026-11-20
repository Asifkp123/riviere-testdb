import 'package:flutter/material.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/services/fleet_manager_dashboard_service.dart';

/// Provider managing Fleet Manager dashboard state, assigned regions, and filters.
class FleetManagerDashboardProvider with ChangeNotifier {
  final FleetManagerDashboardService _service;

  FleetManagerDashboardProvider({FleetManagerDashboardService? service})
      : _service = service ?? FleetManagerDashboardService() {
    loadAssignedRegions();
  }

  // --- Region State ---
  List<String> _assignedRegions = [];
  String? _selectedRegion;
  DateTime? _selectedDate;
  bool _isLoadingRegions = false;

  // --- Getters ---
  List<String> get assignedRegions => _assignedRegions;
  String? get selectedRegion => _selectedRegion;
  DateTime? get selectedDate => _selectedDate;
  bool get isLoadingRegions => _isLoadingRegions;

  // --- Filter Updates ---
  void setSelectedRegion(String? region) {
    _selectedRegion = region;
    notifyListeners();
  }

  void setSelectedDate(DateTime? date) {
    _selectedDate = date;
    notifyListeners();
  }

  /// region fillter  list region 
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
}

