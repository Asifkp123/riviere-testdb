import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/models/daily_route_inspection_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service class handling dashboard data fetching and region retrieval
/// from Firestore for the Fleet Manager module.
class FleetManagerDashboardService {
  final FirebaseFirestore _db;

  FleetManagerDashboardService({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  static const String dailyInspectionCollection = 'DAILY_ROUTE_INSPECTION';

  /// Returns a real-time stream of daily route inspections from DAILY_ROUTE_INSPECTION.
  /// Sorts records by CREATED_AT descending in memory.
  Stream<List<DailyRouteInspectionModel>> streamDailyRouteInspections() {
    return _db.collection(dailyInspectionCollection).snapshots().map((snapshot) {
      final list = snapshot.docs
          .map((doc) => DailyRouteInspectionModel.fromSnapshot(doc))
          .toList();

      list.sort((a, b) {
        final aTime = a.createdAt?.toDate() ?? DateTime(1970);
        final bTime = b.createdAt?.toDate() ?? DateTime(1970);
        return bTime.compareTo(aTime);
      });

      return list;
    });
  }

  /// One-shot fetch for daily route inspections from DAILY_ROUTE_INSPECTION.
  Future<List<DailyRouteInspectionModel>> fetchDailyRouteInspections() async {
    try {
      final snapshot = await _db.collection(dailyInspectionCollection).get();
      final list = snapshot.docs
          .map((doc) => DailyRouteInspectionModel.fromSnapshot(doc))
          .toList();

      list.sort((a, b) {
        final aTime = a.createdAt?.toDate() ?? DateTime(1970);
        final bTime = b.createdAt?.toDate() ?? DateTime(1970);
        return bTime.compareTo(aTime);
      });

      return list;
    } catch (e) {
      debugPrint("Error fetching DAILY_ROUTE_INSPECTION records: $e");
      rethrow;
    }
  }

  /// Fetches assigned regions from STAFF_DETAILS collection for the authenticated staff.
  /// Uses docId from SharedPreferences 'userId' and reads the 'STAFF_REGION' array.
  Future<List<String>> fetchAssignedRegions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String docId = prefs.getString('userId') ?? '';

      // Use cached regions if available for instant return
      final cachedRegions = prefs.getStringList('fmRegionNames');
      if (docId.isEmpty) {
        return cachedRegions ?? [];
      }

      final doc = await _db.collection('STAFF_DETAILS').doc(docId).get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        final dynamic raw = data['STAFF_REGION'];
        List<String> loadedList = [];
        if (raw is List) {
          loadedList = raw
              .map((e) => e.toString().trim())
              .where((e) => e.isNotEmpty)
              .toList();
        } else if (raw != null && raw.toString().trim().isNotEmpty) {
          loadedList = raw
              .toString()
              .split(',')
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toList();
        }

        if (loadedList.isNotEmpty) {
          await prefs.setStringList('fmRegionNames', loadedList);
          return loadedList;
        }
      }

      return cachedRegions ?? [];
    } catch (e) {
      debugPrint("Error fetching assigned regions in FleetManagerDashboardService: $e");
      final prefs = await SharedPreferences.getInstance();
      return prefs.getStringList('fmRegionNames') ?? [];
    }
  }
}

