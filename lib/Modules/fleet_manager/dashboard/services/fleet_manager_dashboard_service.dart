import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service class handling dashboard data fetching and region retrieval
/// from STAFF_DETAILS collection for the Fleet Manager module.
class FleetManagerDashboardService {
  final FirebaseFirestore _db;

  FleetManagerDashboardService({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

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
      debugPrint("Error fetching assigned regions from STAFF_DETAILS: $e");
      final prefs = await SharedPreferences.getInstance();
      return prefs.getStringList('fmRegionNames') ?? [];
    }
  }
}

