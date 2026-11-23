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

  /// Updates a failed inspection checklist item inside DAILY_ROUTE_INSPECTION
  /// to mark it as fixed with IS_FIXED = true and FIXED_REMARK = remark.
  /// Updates existing document using docId without creating a new document.
  Future<bool> updateInspectionItemFixedStatus({
    required String docId,
    String? itemId,
    required String title,
    int number = 0,
    required String remark,
  }) async {
    final trimmedRemark = remark.trim();
    final cleanDocId = docId.trim();
    if (cleanDocId.isEmpty) {
      throw Exception("Document ID cannot be empty.");
    }

    final docRef = _db.collection(dailyInspectionCollection).doc(cleanDocId);
    final docSnap = await docRef.get();
    if (!docSnap.exists) {
      throw Exception(
          "Document with ID '$cleanDocId' was not found in $dailyInspectionCollection.");
    }

    final docData = docSnap.data() as Map<String, dynamic>;
    bool updatedInChecklist = false;

    List<dynamic> updateItemsArray(dynamic rawList) {
      if (rawList is! List) return [];
      final list = List<dynamic>.from(rawList);

      int targetIndex = -1;

      // 1. Match by ITEM_ID where STATUS == 'Fail'
      if (itemId != null && itemId.trim().isNotEmpty) {
        targetIndex = list.indexWhere((e) =>
            e is Map &&
            (e['ITEM_ID']?.toString() == itemId ||
                e['itemId']?.toString() == itemId) &&
            e['STATUS']?.toString().trim().toLowerCase() == 'fail');
      }

      // 2. Match by TITLE where STATUS == 'Fail'
      if (targetIndex == -1) {
        targetIndex = list.indexWhere((e) =>
            e is Map &&
            e['TITLE']?.toString().trim().toLowerCase() ==
                title.trim().toLowerCase() &&
            e['STATUS']?.toString().trim().toLowerCase() == 'fail');
      }

      // 3. Fallback to 1-based number index if valid and STATUS == 'Fail'
      if (targetIndex == -1 && number > 0 && number <= list.length) {
        final candidate = list[number - 1];
        if (candidate is Map &&
            candidate['STATUS']?.toString().trim().toLowerCase() == 'fail') {
          targetIndex = number - 1;
        }
      }

      if (targetIndex != -1) {
        final targetMap = Map<String, dynamic>.from(list[targetIndex] as Map);
        targetMap['IS_FIXED'] = true;
        targetMap['FIXED_REMARK'] = trimmedRemark;
        list[targetIndex] = targetMap;
        updatedInChecklist = true;
      }

      return list;
    }

    final rawChecklist =
        docData['FLEET_CHECKLIST_ITEMS'] ?? docData['FLEET_CHECKLIST_ITEMS'];
    final updatedChecklist = updateItemsArray(rawChecklist);

    if (!updatedInChecklist) {
      throw Exception(
          "Could not find the corresponding item with STATUS == 'Fail' to update.");
    }

    final Map<String, dynamic> updatePayload = {
      'FLEET_CHECKLIST_ITEMS': updatedChecklist,
      if (docData.containsKey('FLEET_CHECKLIST_ITEMS'))
        'FLEET_CHECKLIST_ITEMS': updateItemsArray(docData['FLEET_CHECKLIST_ITEMS']),
      'UPDATED_AT': FieldValue.serverTimestamp(),
    };

    // Update existing document using its docId (never create a new doc)
    await docRef.update(updatePayload);
    return true;
  }
}
