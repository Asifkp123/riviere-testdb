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
  static const String routesCollection = 'ROUTES';

  static List<FleetRouteMasterModel>? _cachedMasterRoutes;

  /// Invalidation helper for cached static routes master data
  static void clearRoutesCache() {
    _cachedMasterRoutes = null;
  }

  /// One-shot fetch for routes from the ROUTES collection using .get().
  /// Filters routes by assigned regionNames if provided.
  Future<List<FleetRouteMasterModel>> fetchRoutes({List<String>? regionNames}) async {
    try {
      List<FleetRouteMasterModel> allRoutes;
      if (_cachedMasterRoutes != null) {
        allRoutes = _cachedMasterRoutes!;
      } else {
        final snapshot = await _db.collection(routesCollection).get();
        allRoutes = snapshot.docs
            .map((doc) => FleetRouteMasterModel.fromSnapshot(doc))
            .where((r) => r.routeNo.isNotEmpty)
            .toList();
        allRoutes.sort((a, b) => _naturalCompare(a.routeNo, b.routeNo));
        _cachedMasterRoutes = allRoutes;
      }

      final regionSet = (regionNames ?? [])
          .map((r) => r.trim().toLowerCase())
          .where((r) => r.isNotEmpty)
          .toSet();

      if (regionSet.isEmpty) {
        return List.from(allRoutes);
      }

      return allRoutes.where((route) {
        return regionSet.contains(route.regionName.toLowerCase()) ||
            regionSet.contains(route.regionId.toLowerCase());
      }).toList();
    } catch (e) {
      debugPrint("Error fetching ROUTES records: $e");
      rethrow;
    }
  }

  /// Natural route comparison (e.g. "Route 2" < "Route 10", "8086" < "8087")
  static int _naturalCompare(String a, String b) {
    final reg = RegExp(r'\d+');
    final matchA = reg.firstMatch(a);
    final matchB = reg.firstMatch(b);
    if (matchA != null && matchB != null) {
      final numA = int.tryParse(matchA.group(0)!);
      final numB = int.tryParse(matchB.group(0)!);
      if (numA != null && numB != null && numA != numB) {
        return numA.compareTo(numB);
      }
    }
    return a.compareTo(b);
  }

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

  /// Returns a real-time stream of active driver documents from STAFF_DETAILS for the given regions.
  Stream<List<DocumentSnapshot>> streamActiveDrivers({List<String>? regionNames}) {
    return _db
        .collection('STAFF_DETAILS')
        .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
        .snapshots()
        .map((snapshot) {
      final regionSet = (regionNames ?? [])
          .map((r) => r.trim().toLowerCase())
          .where((r) => r.isNotEmpty)
          .toSet();

      final List<DocumentSnapshot> matches = [];
      for (final doc in snapshot.docs) {
        final data = doc.data();
        final status = (data['STATUS'] ?? '').toString().trim().toUpperCase();
        final isDeactivated = data['IS_DEACTIVATED'] == true;
        final activeCustomer =
            (data['ACTIVE_CUSTOMER'] ?? '').toString().trim().toUpperCase();

        final isActive = (status == 'ACTIVE' || status.isEmpty) &&
            !isDeactivated &&
            activeCustomer != 'NO';

        if (!isActive) continue;

        final regionStr = (data['REGION'] ?? data['STAFF_REGION'] ?? '')
            .toString()
            .trim()
            .toLowerCase();
        final regionIdStr =
            (data['STAFF_REGION_ID'] ?? '').toString().trim().toLowerCase();

        bool matchRegion = regionSet.isEmpty ||
            regionSet.contains(regionStr) ||
            regionSet.contains(regionIdStr);

        if (!matchRegion && data['STAFF_REGION'] is List) {
          final list = (data['STAFF_REGION'] as List)
              .map((e) => e.toString().trim().toLowerCase());
          matchRegion = list.any((e) => regionSet.contains(e));
        }

        if (matchRegion) {
          matches.add(doc);
        }
      }
      return matches;
    });
  }

  /// Fetches active driver documents from STAFF_DETAILS where STAFF_JOB_ROLE == 'Driver',
  /// STATUS == 'ACTIVE', and REGION is within fmRegionNames.
  Future<List<DocumentSnapshot>> fetchActiveDrivers({List<String>? regionNames}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> fmRegionNames = (regionNames != null && regionNames.isNotEmpty)
          ? regionNames
          : (prefs.getStringList('fmRegionNames') ?? []);

      if (fmRegionNames.isEmpty) {
        // Fallback: try fetching assigned regions fresh from STAFF_DETAILS for the current user
        fmRegionNames = await fetchAssignedRegions();
      }

      List<DocumentSnapshot> allDriverDocs = [];

      // Attempt 1: Query with field 'REGION' as requested
      if (fmRegionNames.isNotEmpty) {
        try {
          for (var i = 0; i < fmRegionNames.length; i += 30) {
            final chunk = fmRegionNames.sublist(
              i,
              (i + 30 > fmRegionNames.length) ? fmRegionNames.length : i + 30,
            );
            final snapshot = await _db
                .collection('STAFF_DETAILS')
                .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
                .where('STATUS', isEqualTo: 'ACTIVE')
                .where('REGION', whereIn: chunk)
                .get();

            allDriverDocs.addAll(snapshot.docs);
          }
        } catch (e) {
          debugPrint("Query by REGION failed: $e");
        }
      }

      // Attempt 2: If no docs found, try querying with field 'STAFF_REGION'
      // (which is the standard field name across STAFF_DETAILS in this codebase)
      if (allDriverDocs.isEmpty && fmRegionNames.isNotEmpty) {
        try {
          for (var i = 0; i < fmRegionNames.length; i += 30) {
            final chunk = fmRegionNames.sublist(
              i,
              (i + 30 > fmRegionNames.length) ? fmRegionNames.length : i + 30,
            );
            final snapshot = await _db
                .collection('STAFF_DETAILS')
                .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
                .where('STATUS', isEqualTo: 'ACTIVE')
                .where('STAFF_REGION', whereIn: chunk)
                .get();

            allDriverDocs.addAll(snapshot.docs);
          }
        } catch (e) {
          debugPrint("Query by STAFF_REGION failed: $e");
        }
      }

      // Attempt 3: Robust fallback if composite index is missing or fields differ
      if (allDriverDocs.isEmpty) {
        try {
          final snapshot = await _db
              .collection('STAFF_DETAILS')
              .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
              .get();

          final regionSet = fmRegionNames
              .map((r) => r.trim().toLowerCase())
              .where((r) => r.isNotEmpty)
              .toSet();

          for (final doc in snapshot.docs) {
            final data = doc.data();
            final status = (data['STATUS'] ?? '').toString().trim().toUpperCase();
            final isDeactivated = data['IS_DEACTIVATED'] == true;
            final activeCustomer = (data['ACTIVE_CUSTOMER'] ?? '').toString().trim().toUpperCase();

            final isActive = (status == 'ACTIVE' || status.isEmpty) &&
                !isDeactivated &&
                activeCustomer != 'NO';

            if (!isActive) continue;

            final regionStr = (data['REGION'] ?? data['STAFF_REGION'] ?? '').toString().trim().toLowerCase();
            final regionIdStr = (data['STAFF_REGION_ID'] ?? '').toString().trim().toLowerCase();

            bool matches = regionSet.isEmpty ||
                regionSet.contains(regionStr) ||
                regionSet.contains(regionIdStr);

            if (!matches && data['STAFF_REGION'] is List) {
              final list = (data['STAFF_REGION'] as List)
                  .map((e) => e.toString().trim().toLowerCase());
              matches = list.any((e) => regionSet.contains(e));
            }

            if (matches) {
              allDriverDocs.add(doc);
            }
          }
        } catch (e) {
          debugPrint("Fallback query for drivers failed: $e");
        }
      }

      final totalDrivers = allDriverDocs.length;
      // ignore: avoid_print
      print('Total Active Drivers: $totalDrivers');

      return allDriverDocs;
    } catch (e) {
      debugPrint("Error fetching active drivers from STAFF_DETAILS: $e");
      return [];
    }
  }
}


