import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/models/daily_route_inspection_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service class handling dashboard data fetching and region retrieval
/// from STAFF_DETAILS and DAILY_ROUTE_INSPECTION collection for the Fleet Manager module.
class FleetManagerDashboardService {
  final FirebaseFirestore _db;

  FleetManagerDashboardService({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  static const String dailyInspectionCollection = 'DAILY_ROUTE_INSPECTION';

  /// Fetches assigned regions from STAFF_DETAILS collection for the authenticated staff.
  /// Uses docId from SharedPreferences 'userId' and reads the 'STAFF_REGION' array.
  Future<List<String>> fetchAssignedRegions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String docId = prefs.getString('userId') ?? '';

      // Check cached region list
      final cachedRegions = prefs.getStringList('fmRegionNames');
      if (docId.isEmpty) {
        if (cachedRegions != null && cachedRegions.isNotEmpty) {
          return cachedRegions;
        }
        final singleRegion = prefs.getString('region') ?? prefs.getString('staffRegion');
        if (singleRegion != null && singleRegion.trim().isNotEmpty) {
          return [singleRegion.trim()];
        }
        return [];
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

      // Fallback to cached regions or single region in prefs
      if (cachedRegions != null && cachedRegions.isNotEmpty) {
        return cachedRegions;
      }
      final singleRegion = prefs.getString('region') ?? prefs.getString('staffRegion');
      if (singleRegion != null && singleRegion.trim().isNotEmpty) {
        return [singleRegion.trim()];
      }
      return [];
    } catch (e) {
      debugPrint("Error fetching assigned regions from STAFF_DETAILS: $e");
      final prefs = await SharedPreferences.getInstance();
      return prefs.getStringList('fmRegionNames') ?? [];
    }
  }

  /// Fetches total driver count in HOME page total drivers 
 
Future<int> fetchTotalDrivers(
  List<String> assignedRegions, {
  String? selectedRegion,
}) async {
  try {
    final effectiveRegion = (selectedRegion != null &&
            selectedRegion != "All" &&
            selectedRegion.trim().isNotEmpty)
        ? selectedRegion.trim()
        : null;

    Query query = _db
        .collection('STAFF_DETAILS')
        .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
        .where('STATUS', isEqualTo: 'ACTIVE');

    if (effectiveRegion != null) {
      query = query.where('STAFF_REGION', isEqualTo: effectiveRegion);
    } else if (assignedRegions.isNotEmpty) {
      if (assignedRegions.length == 1) {
        query = query.where(
          'STAFF_REGION',
          isEqualTo: assignedRegions.first,
        );
      } else {
        query = query.where(
          'STAFF_REGION',
          whereIn: assignedRegions.take(30).toList(),
        );
      }
    } else {
      return 0;
    }

    final countSnapshot = await query.count().get();
    return countSnapshot.count ?? 0;
  } catch (e) {
    debugPrint('Error fetching total drivers: $e');
    return 0;
  }
}


  /// One-shot fetch for DAILY_ROUTE_INSPECTION collection filtered by assigned regions and date.
  /// Uses composite Firestore query with fallback for index-resilience.
  Future<List<DailyRouteInspectionModel>> fetchDailyRouteInspections({
    required List<String> assignedRegions,
    String? selectedRegion,
    DateTime? selectedDate,
  }) async {
    final effectiveRegion = (selectedRegion != null &&
            selectedRegion != "All" &&
            selectedRegion.trim().isNotEmpty)
        ? selectedRegion.trim()
        : null;

    try {
      Query query = _db.collection(dailyInspectionCollection);

      // Filter records where REGION belongs to assignedRegions (or selectedRegion if chosen)
      if (effectiveRegion != null) {
        query = query.where('REGION', isEqualTo: effectiveRegion);
      } else if (assignedRegions.isNotEmpty) {
        if (assignedRegions.length == 1) {
          query = query.where('REGION', isEqualTo: assignedRegions.first);
        } else {
          query = query.where('REGION', whereIn: assignedRegions.take(30).toList());
        }
      }

      // Apply selected date filter using CREATED_AT timestamp
      if (selectedDate != null) {
        final startOfDay =
            DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
        final endOfDay = DateTime(selectedDate.year, selectedDate.month,
            selectedDate.day, 23, 59, 59, 999);
        query = query
            .where(
              'CREATED_AT',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay),
            )
            .where(
              'CREATED_AT',
              isLessThanOrEqualTo: Timestamp.fromDate(endOfDay),
            );
      }

      List<DailyRouteInspectionModel> list = [];
      try {
        final snapshot = await query.get();
        list = snapshot.docs
            .map((doc) => DailyRouteInspectionModel.fromSnapshot(doc))
            .toList();
      } catch (queryError) {
        debugPrint(
            "Primary query failed in DAILY_ROUTE_INSPECTION (composite index may be pending): $queryError");
        // Safe fallback: Query by date only (or collection limit) and filter region in memory
        Query fallbackQuery = _db.collection(dailyInspectionCollection);
        if (selectedDate != null) {
          final startOfDay =
              DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
          final endOfDay = DateTime(selectedDate.year, selectedDate.month,
              selectedDate.day, 23, 59, 59, 999);
          fallbackQuery = fallbackQuery
              .where(
                'CREATED_AT',
                isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay),
              )
              .where(
                'CREATED_AT',
                isLessThanOrEqualTo: Timestamp.fromDate(endOfDay),
              );
        }
        final fallbackSnapshot = await fallbackQuery.get();
        var fallbackList = fallbackSnapshot.docs
            .map((doc) => DailyRouteInspectionModel.fromSnapshot(doc))
            .toList();

        if (effectiveRegion != null) {
          fallbackList = fallbackList
              .where((m) =>
                  m.region.trim().toLowerCase() ==
                  effectiveRegion.toLowerCase())
              .toList();
        } else if (assignedRegions.isNotEmpty) {
          final regionSet =
              assignedRegions.map((r) => r.trim().toLowerCase()).toSet();
          fallbackList = fallbackList
              .where((m) => regionSet.contains(m.region.trim().toLowerCase()))
              .toList();
        }
        list = fallbackList;
      }

      list.sort((a, b) {
        final aTime = a.createdAt?.toDate() ?? DateTime(1970);
        final bTime = b.createdAt?.toDate() ?? DateTime(1970);
        return bTime.compareTo(aTime);
      });

      return list;
    } catch (e) {
      debugPrint("Error fetching DAILY_ROUTE_INSPECTION in service: $e");
      return [];
    }
  }
}
