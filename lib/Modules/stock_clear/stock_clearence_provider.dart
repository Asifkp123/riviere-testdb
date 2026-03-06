import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Modules/stock_clear/stock_clearence_service.dart';

class StockClearProvider with ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  DateTime _selectedDate = DateTime.now();
  String? _selectedRegionId;
  String? _selectedRouteId;
  String? _selectedExecutiveId;
  String? _selectedRouteName;
  String? _selectedExecutiveName;

  List<Map<String, dynamic>> _regionsList = [];
  List<Map<String, dynamic>> _routesList = [];
  List<Map<String, dynamic>> _executivesList = [];

  bool _isLoading = false;

  StockClearProvider() {
    fetchRegions();
  }


  DateTime get selectedDate => _selectedDate;
  String? get selectedRegionId => _selectedRegionId;
  String? get selectedRouteId => _selectedRouteId;
  String? get selectedRouteName => _selectedRouteName;
  String? get selectedExecutiveName => _selectedExecutiveName;
  String? get selectedExecutiveId => _selectedExecutiveId;
  List<Map<String, dynamic>> get regionsList => _regionsList;
  List<Map<String, dynamic>> get routesList => _routesList;
  List<Map<String, dynamic>> get executivesList => _executivesList;
  bool get isLoading => _isLoading;


  Future<void> fetchRegions() async {
    try {
      var snap = await _db.collection('REGIONS').get();
      _regionsList = snap.docs
          .map((doc) => {
                'id': doc['REGION_ID'],
                'name': doc['REGION_NAME'],
              })
          .toList();
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching regions: $e");
    }
  }

  void setRegion(String? regionId) {
    _selectedRegionId = regionId;
    _selectedRouteId = null;
    _selectedExecutiveId = null;
    _routesList = [];
    _executivesList = [];

    if (regionId != null) {
      fetchRoutesAndExecutives(regionId);
    }
    notifyListeners();
  }

  Future<void> fetchRoutesAndExecutives(String regionId) async {
    try {
      var rSnap = await _db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      _routesList = rSnap.docs
          .map((d) => {'id': d['ROUTE_ID'], 'name': d['ROUTE_NO']})
          .toList();

      // Fetch Executives
      var eSnap = await _db
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE', isEqualTo: "Sales Executive")
          .get();
      _executivesList = eSnap.docs
          .map((d) => {'id': d['STAFF_ID'], 'name': d['STAFF_NAME']})
          .toList();

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching regional data: $e");
    }
  }


  void setDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  // Inside StockClearProvider class

  void setRoute(String? id) {
    _selectedRouteId = id;
    _selectedExecutiveId = null;
    _selectedExecutiveName = null;

    if (id != null) {
      // Find the name (Route No) corresponding to the selected ID
      final route = _routesList.firstWhere((e) => e['id'].toString() == id);
      _selectedRouteName = route['name'].toString();
    } else {
      _selectedRouteName = null;
    }
    notifyListeners();
  }

  void setExecutive(String? id) {
    _selectedExecutiveId = id;
    _selectedRouteId = null;
    _selectedRouteName = null;

    if (id != null) {
      // Find the name corresponding to the selected ID
      final exec = _executivesList.firstWhere((e) => e['id'].toString() == id);
      _selectedExecutiveName = exec['name'].toString();
    } else {
      _selectedExecutiveName = null;
    }
    notifyListeners();
  }

  Future<void> executeClearance(BuildContext context, int tabIndex) async {
    String? targetId = _selectedRouteId ?? _selectedExecutiveId;
    if (targetId == null || _selectedRegionId == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Missing selection")));
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      await MasterClearanceService().runClearance(
        type: tabIndex == 0 ? ClearanceType.stock : ClearanceType.sale,
        isRouteMode: _selectedRouteId != null,
        targetId: targetId,
        regionId: _selectedRegionId!,
        selectedDate: _selectedDate, routeNumber:_selectedRouteId??'',
      );
      print(_selectedRegionId);
      print("_selectedRegionId");
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Clearance Successful")));
      setRegion(_selectedRegionId);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
