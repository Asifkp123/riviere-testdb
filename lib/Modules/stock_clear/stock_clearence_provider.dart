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
  double _clearanceProgress = 0.0;
  String _clearanceStatus = "";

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
  double get clearanceProgress => _clearanceProgress;
  String get clearanceStatus => _clearanceStatus;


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

    /// ✅ CUSTOMER CLEAR (ONLY ROUTE)
    if (tabIndex == 2) {
      if (_selectedRouteId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select route")),
        );
        return;
      }

      _isLoading = true;
      _clearanceProgress = 0.0;
      _clearanceStatus = "Preparing clearance...";
      notifyListeners();

      try {
        final routeName = _selectedRouteName ?? '';
        final regionId = _selectedRegionId ?? '';

        _clearanceStatus = "Querying Customers list...";
        notifyListeners();
        final customersQuery = _db
            .collection("CUSTOMERS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeName);

        _clearanceStatus = "Querying Service Agreements list...";
        notifyListeners();
        final saQuery = _db
            .collection("SERVICE_AGREEMENTS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeName);

        _clearanceStatus = "Querying Buildings list...";
        notifyListeners();
        final buildingsQuery = _db
            .collection("BUILDINGS")
            .where("REGION_ID", isEqualTo: regionId)
            .where("ROUTE_NUMBER", isEqualTo: routeName);

        _clearanceStatus = "Querying Locations list...";
        notifyListeners();
        final locationsQuery = _db
            .collection("LOCATIONS")
            .where("LOCATION_ROUTE", isEqualTo: routeName);

        final customersSnap = await customersQuery.get();
        final saSnap = await saQuery.get();
        final buildingsSnap = await buildingsQuery.get();
        final locationsSnap = await locationsQuery.get();

        int totalDocs = customersSnap.docs.length +
            saSnap.docs.length +
            buildingsSnap.docs.length +
            locationsSnap.docs.length;

        if (totalDocs == 0) {
          _clearanceProgress = 1.0;
          _clearanceStatus = "No records found to delete.";
          notifyListeners();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("No records found to clear")),
            );
          }
          return;
        }

        int totalDeleted = 0;

        Future<void> deleteSnap(String collectionLabel, QuerySnapshot snap) async {
          if (snap.docs.isEmpty) return;

          WriteBatch batch = _db.batch();
          int count = 0;

          for (var doc in snap.docs) {
            batch.delete(doc.reference);
            count++;
            totalDeleted++;

            _clearanceProgress = totalDeleted / totalDocs;
            _clearanceStatus = "Deleting $collectionLabel...\n($totalDeleted / $totalDocs)";
            notifyListeners();

            if (count == 250) {
              await batch.commit();
              await Future.delayed(const Duration(milliseconds: 300));
              batch = _db.batch();
              count = 0;
            }
          }

          if (count > 0) {
            await batch.commit();
          }
        }

        await deleteSnap("Customers", customersSnap);
        await deleteSnap("Service Agreements", saSnap);
        await deleteSnap("Buildings", buildingsSnap);
        await deleteSnap("Locations", locationsSnap);

        _clearanceProgress = 1.0;
        _clearanceStatus = "Customer Clearance Completed Successfully!";
        notifyListeners();

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Customer Clearance Successful")),
          );
        }

      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Error: $e")),
          );
        }
      } finally {
        _isLoading = false;
        notifyListeners();
      }

      return; /// ✅ VERY IMPORTANT (stop further execution)
    }

    /// ✅ EXISTING STOCK & SALE LOGIC
    String? targetId = _selectedRouteId ?? _selectedExecutiveId;

    if (targetId == null || _selectedRegionId == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Missing selection")));
      return;
    }

    _isLoading = true;
    _clearanceProgress = 0.0;
    _clearanceStatus = "Initializing clearance...";
    notifyListeners();

    try {
      await MasterClearanceService().runClearance(
        type: tabIndex == 0 ? ClearanceType.stock : ClearanceType.sale,
        isRouteMode: _selectedRouteId != null,
        targetId: targetId,
        regionId: _selectedRegionId!,
        selectedDate: _selectedDate,
        routeNumber: _selectedRouteId ?? '',
        onProgress: (status, progress) {
          _clearanceStatus = status;
          _clearanceProgress = progress;
          notifyListeners();
        },
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Clearance Successful")));
      }

      setRegion(_selectedRegionId);

    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> deleteByRoute({
    required String collectionName,
    required String routeNumber,
    required String regionId,
  }) async {
    print("🔥 Deleting from $collectionName...");
    print("🔥 Deleting region id $regionId...");

    if (routeNumber.isEmpty || regionId.isEmpty) {
      print("❌ Invalid input: routeNumber or regionId is empty");
      return;
    }

    final db = FirebaseFirestore.instance;

    final Query query;
    if (collectionName == "LOCATIONS") {
      query = db
          .collection(collectionName)
          // .where("LOCATION_REGION_ID", isEqualTo: regionId)
          .where("LOCATION_ROUTE", isEqualTo: routeNumber);
    } else {
      query = db
          .collection(collectionName)
          .where("REGION_ID", isEqualTo: regionId)
          .where("ROUTE_NUMBER", isEqualTo: routeNumber);
    }

    final snap = await query.get();

    print("Total docs found in $collectionName: ${snap.docs.length}");

    WriteBatch batch = db.batch();
    int count = 0;
    int totalDeleted = 0;

    for (var doc in snap.docs) {
      /// ✅ Print each document details
      print("🗑 Deleting Doc ID: ${doc.id}");
      print("   Data: ${doc.data()}");

      batch.delete(doc.reference);
      count++;
      totalDeleted++;

      /// 🔥 Commit every 250 operations
      if (count == 250) {
        print("⚡ Committing batch of 250...");
        await batch.commit();

        await Future.delayed(const Duration(milliseconds: 300));

        batch = db.batch();
        count = 0;
      }
    }

    /// Commit remaining
    if (count > 0) {
      print("⚡ Committing final batch of $count...");
      await batch.commit();
    }

    print("✅ Deleted from $collectionName: $totalDeleted");
  }

}
