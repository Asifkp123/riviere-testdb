import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/bulk_customer_change_model.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';

class BulkCustomerChangeService {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  /// Fetch existing bulk change history entries for landing screen (legacy full fetch)
  Future<List<BulkChangeNewModel>> fetchBulkChanges(
      {required String region}) async {
    try {
      Query query = db.collection('BULK_CHANGE');

      if (region != 'All' && region.isNotEmpty) {
        query = query.where('from.REGION', isEqualTo: region);
      }

      query = query.orderBy('CHANGED_DATE', descending: true);

      final snapshot = await query.get();

      return snapshot.docs
          .map((doc) =>
              BulkChangeNewModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e, st) {
      debugPrint("❌ Error fetching bulk change history: $e\n$st");
      return [];
    }
  }

  /// Fetch existing bulk change history entries paged for landing screen (Infinite Scroll / Lazy Fetch)
  Future<Map<String, dynamic>> fetchBulkChangesPaged({
    required String region,
    DocumentSnapshot? lastDoc,
    int limit = 15,
  }) async {
    try {
      Query query = db.collection('BULK_CHANGE');

      if (region != 'All' && region.isNotEmpty) {
        query = query.where('from.REGION', isEqualTo: region);
      }

      query = query.orderBy('CHANGED_DATE', descending: true);

      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      query = query.limit(limit);

      final snapshot = await query.get();

      final items = snapshot.docs
          .map((doc) =>
              BulkChangeNewModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      final newLastDoc = snapshot.docs.isNotEmpty ? snapshot.docs.last : null;
      final hasMore = snapshot.docs.length == limit;

      return {
        'items': items,
        'lastDoc': newLastDoc,
        'hasMore': hasMore,
      };
    } catch (e, st) {
      debugPrint("❌ Error fetching bulk change history paged: $e\n$st");
      return {
        'items': <BulkChangeNewModel>[],
        'lastDoc': null,
        'hasMore': false,
      };
    }
  }

  /// Fetch total count of bulk change entries for a region using Firestore aggregate count()
  Future<int> fetchBulkChangesCount({required String region}) async {
    try {
      Query query = db.collection('BULK_CHANGE');

      if (region != 'All' && region.isNotEmpty) {
        query = query.where('from.REGION', isEqualTo: region);
      }

      final countSnap = await query.count().get();
      return countSnap.count ?? 0;
    } catch (e) {
      debugPrint("❌ Error fetching bulk change count: $e");
      return 0;
    }
  }

  /// Ensure Location exists in LOCATIONS master collection for (Region + Route + LocationName).
  /// Matching AdminController.addLocationsForAdmin schema.
  Future<String> ensureLocationExistsInMasterData({
    required String regionName,
    required String regionId,
    required String routeNo,
    required String routeId,
    required String locationName,
    required String addedByName,
  }) async {
    if (!isActualSelection(locationName, 'Location')) {
      return '';
    }

    final String trimmedLoc = locationName.trim();

    // Check if location already exists for this Region + Route
    final locSnap = await db
        .collection('LOCATIONS')
        .where('LOCATION_REGION', isEqualTo: regionName)
        .where('LOCATION_ROUTE', isEqualTo: routeNo)
        .where('LOCATION_NAME', isEqualTo: trimmedLoc)
        .limit(1)
        .get();

    if (locSnap.docs.isNotEmpty) {
      return locSnap.docs.first.id;
    }

    // Auto-create missing location document in LOCATIONS collection (matching AdminController schema)
    final String locId = "L${DateTime.now().microsecondsSinceEpoch}";
    final Map<String, dynamic> addLoc = {
      "LOCATION_ID": locId,
      "LOCATION_NAME": trimmedLoc,
      "LOCATION_REGION": regionName,
      "LOCATION_REGION_ID": regionId,
      "LOCATION_ROUTE": routeNo,
      "LOCATION_ROUTE_ID": routeId,
      "ADDED_BY": addedByName,
      "ADDED_DATE": DateTime.now(),
    };

    await db
        .collection("LOCATIONS")
        .doc(locId)
        .set(addLoc, SetOptions(merge: true));
    debugPrint(
        "✅ Auto-added location '$trimmedLoc' to LOCATIONS collection under Route '$routeNo' (Region: $regionName, ID: $locId)");
    return locId;
  }

  /// Ensure Building exists in BUILDINGS master collection for (Region + Route + Location + BuildingName + BuildingNumber).
  /// Matching Riviere BUILDINGS schema (SalesExecutive / SalesManager).
  Future<String> ensureBuildingExistsInMasterData({
    required String regionName,
    required String regionId,
    required String routeNo,
    required String locationName,
    required String buildingName,
    required String buildingNumber,
    required String section,
    required String addedByName,
  }) async {
    if (!isActualSelection(buildingName, 'Building Name')) {
      return '';
    }

    final String trimmedBuilding = buildingName.trim();
    final String trimmedBuildingNo =
        isActualSelection(buildingNumber, 'Building Number')
            ? buildingNumber.trim()
            : '';

    Query buildingQuery = db
        .collection('BUILDINGS')
        .where('REGION', isEqualTo: regionName)
        .where('ROUTE_NUMBER', isEqualTo: routeNo)
        .where('LOCATION', isEqualTo: locationName)
        .where('BUILDING_NAME', isEqualTo: trimmedBuilding);

    if (trimmedBuildingNo.isNotEmpty) {
      buildingQuery =
          buildingQuery.where('BUILDING_NUMBER', isEqualTo: trimmedBuildingNo);
    }

    final buildingSnap = await buildingQuery.limit(1).get();

    if (buildingSnap.docs.isNotEmpty) {
      return buildingSnap.docs.first.id;
    }

    // Auto-create missing building document in BUILDINGS collection (matching project schema)
    final String key = DateTime.now().microsecondsSinceEpoch.toString();
    final String buildingId = "B$key";

    final Map<String, dynamic> buildingData = {
      "BUILDING_ID": buildingId,
      "BUILDING_NAME": trimmedBuilding,
      "BUILDING_NUMBER": trimmedBuildingNo,
      "REGION": regionName,
      "REGION_ID": regionId,
      "ROUTE_NUMBER": routeNo,
      "LOCATION": locationName,
      "SECTION": isActualSelection(section, 'Section') ? section.trim() : '',
      "ADDED_BY": addedByName,
      "ADDED_BY_NAME": addedByName,
      "ADDED_DATE": DateTime.now(),
      "ADDED_DATE_MILLI": DateTime.now().microsecondsSinceEpoch,
      "LATITUDE": 0.0,
      "LONGITUDE": 0.0,
      "STREET_NAME": "",
      "ROOM_NUMBER": "",
      "FLOOR": "",
    };

    await db
        .collection("BUILDINGS")
        .doc(key)
        .set(buildingData, SetOptions(merge: true));
    debugPrint(
        "✅ Auto-added building '$trimmedBuilding' (No: '$trimmedBuildingNo') to BUILDINGS collection under Route '$routeNo', Location '$locationName' (ID: $buildingId)");
    return buildingId;
  }

  /// Verify existing Region and Route in master data (Regions and Routes MUST already exist).
  /// Ensures target Location and Building exist in LOCATIONS and BUILDINGS collections if specified in TO section.
  Future<Map<String, String>> verifyAndEnsureTargetHierarchy({
    required String regionName,
    required String routeNo,
    required String locationName,
    required String buildingName,
    required String buildingNumber,
    required String section,
    required String addedByName,
  }) async {
    final Map<String, String> resolvedIds = {
      'regionId': '',
      'routeId': '',
      'locationId': '',
      'buildingId': '',
    };

    if (!isActualSelection(regionName, 'Region') &&
        !isActualSelection(regionName, 'All')) {
      return resolvedIds;
    }

    // 1. REGION LOOKUP (MUST EXIST IN MASTER DATA)
    final regionSnap = await db
        .collection('REGIONS')
        .where('REGION_NAME', isEqualTo: regionName)
        .limit(1)
        .get();

    if (regionSnap.docs.isEmpty) {
      throw Exception(
          "Selected region '$regionName' does not exist in master data.");
    }
    final String regionId = regionSnap.docs.first.id;
    resolvedIds['regionId'] = regionId;

    if (!isActualSelection(routeNo, 'Route')) {
      return resolvedIds;
    }

    // 2. ROUTE LOOKUP (MUST EXIST UNDER REGION)
    final routeSnap = await db
        .collection('ROUTES')
        .where('REGION_NAME', isEqualTo: regionName)
        .where('ROUTE_NO', isEqualTo: routeNo)
        .limit(1)
        .get();

    if (routeSnap.docs.isEmpty) {
      throw Exception(
          "Selected route '$routeNo' does not exist under region '$regionName' in master data.");
    }
    final String routeId = routeSnap.docs.first.id;
    resolvedIds['routeId'] = routeId;

    // 3. ENSURE LOCATION IN LOCATIONS COLLECTION (If explicitly selected in TO section)
    if (isActualSelection(locationName, 'Location')) {
      final locId = await ensureLocationExistsInMasterData(
        regionName: regionName,
        regionId: regionId,
        routeNo: routeNo,
        routeId: routeId,
        locationName: locationName,
        addedByName: addedByName,
      );
      resolvedIds['locationId'] = locId;
    }

    // 4. ENSURE BUILDING IN BUILDINGS COLLECTION (If explicitly selected in TO section)
    if (isActualSelection(buildingName, 'Building Name')) {
      final buildingId = await ensureBuildingExistsInMasterData(
        regionName: regionName,
        regionId: regionId,
        routeNo: routeNo,
        locationName: locationName,
        buildingName: buildingName,
        buildingNumber: buildingNumber,
        section: section,
        addedByName: addedByName,
      );
      resolvedIds['buildingId'] = buildingId;
    }

    return resolvedIds;
  }

  /// Main Bulk Change Execution Engine (ID-based with chunked snapshot fetching)
  Future<bool> executeBulkCustomerChange({
    required List<String> selectedCustomerIds,
    Map<String, CustomerReportModel>? cachedCustomersMap,
    // FROM criteria
    required String fromRegion,
    String? fromRoute,
    String? fromLocation,
    String? fromBuilding,
    String? fromBuildingNumber,
    String? fromServiceDay,
    String? fromSalesExecutive,
    String? fromSalesMan,
    String? fromCustomerStatus,
    String? fromCustomerPrice,
    String? fromFoc,
    String? fromMfoc,
    String? fromCustomerCategory,
    String? fromCustomerType,
    String? fromVatCategory,
    String? fromSection,
    // TO criteria
    required String toRegion,
    String? toRoute,
    String? toLocation,
    String? toBuilding,
    String? toBuildingNumber,
    String? toServiceDay,
    String? toSalesExecutive,
    String? toSalesMan,
    String? toCustomerPrice,
    String? toFoc,
    String? toMfoc,
    String? toCustomerStatus,
    String? toCustomerCategory,
    String? toCustomerType,
    String? toVatCategory,
    String? toSection,
    required String addedByName,
    required String addedByPhone,
    required Function(BulkChangeProgressModel) onProgressUpdate,
  }) async {
    if (selectedCustomerIds.isEmpty) {
      onProgressUpdate(BulkChangeProgressModel(
        isUpdating: false,
        status: 'FAILED',
        errorMessage: 'No customers selected for bulk change.',
      ));
      return false;
    }

    // MANDATORY RULE: TO Region must equal FROM Region (Region change is NOT allowed)
    if (toRegion.trim() != fromRegion.trim()) {
      onProgressUpdate(BulkChangeProgressModel(
        isUpdating: false,
        status: 'FAILED',
        errorMessage:
            'Bulk region change is not allowed. TO Region must equal FROM Region.',
      ));
      return false;
    }

    int totalCustomers = selectedCustomerIds.length;
    int processedCustomers = 0;
    int successfulCustomers = 0;
    int failedCustomers = 0;

    onProgressUpdate(BulkChangeProgressModel(
      totalCustomers: totalCustomers,
      processedCustomers: 0,
      currentStep: 'Verifying master data hierarchy...',
      isUpdating: true,
      status: 'PROCESSING',
    ));

    // Local in-memory cache for customer snapshots across batches
    final Map<String, CustomerReportModel> localCacheMap =
        Map<String, CustomerReportModel>.from(cachedCustomersMap ?? {});

    // Helper: Fetch missing customer snapshots from Firestore in chunks of 30 (FieldPath.documentId limit)
    Future<void> fetchMissingCustomers(List<String> missingIds) async {
      if (missingIds.isEmpty) return;
      const int limitWhereIn = 30;
      for (int i = 0; i < missingIds.length; i += limitWhereIn) {
        final chunk = missingIds.sublist(
          i,
          i + limitWhereIn > missingIds.length
              ? missingIds.length
              : i + limitWhereIn,
        );
        try {
          final snap = await db
              .collection('CUSTOMERS')
              .where(FieldPath.documentId, whereIn: chunk)
              .get();
          for (var doc in snap.docs) {
            final data = doc.data();
            if ((data['CUSTOMER_ID'] as String?)?.isEmpty ?? true) {
              data['CUSTOMER_ID'] = doc.id;
            }
            localCacheMap[doc.id] = CustomerReportModel.fromMap(data);
          }
        } catch (e) {
          debugPrint("❌ Error fetching customer snapshot chunk: $e");
        }
      }
    }

    // 1. Verify Region and Route in Master Data & Ensure Target Location/Building
    Map<String, String> resolvedToHierarchy = {};
    try {
      resolvedToHierarchy = await verifyAndEnsureTargetHierarchy(
        regionName: fromRegion,
        routeNo: toRoute ?? '',
        locationName: toLocation ?? '',
        buildingName: toBuilding ?? '',
        buildingNumber: toBuildingNumber ?? '',
        section: toSection ?? '',
        addedByName: addedByName,
      );
    } catch (e) {
      onProgressUpdate(BulkChangeProgressModel(
        totalCustomers: totalCustomers,
        processedCustomers: 0,
        isUpdating: false,
        status: 'FAILED',
        errorMessage: e.toString().replaceAll('Exception: ', ''),
      ));
      return false;
    }

    final String regionId = resolvedToHierarchy['regionId'] ?? '';

    // Cache of Route Numbers to Route IDs to avoid redundant Firestore lookups
    Map<String, String> routeIdMap = {};
    if (isActualSelection(toRoute, 'Route') &&
        resolvedToHierarchy['routeId']!.isNotEmpty) {
      routeIdMap[toRoute!] = resolvedToHierarchy['routeId']!;
    }

    // Helper to get Route ID for any route number
    Future<String> getRouteId(String routeNo) async {
      if (routeIdMap.containsKey(routeNo)) return routeIdMap[routeNo]!;
      final rSnap = await db
          .collection('ROUTES')
          .where('REGION_NAME', isEqualTo: fromRegion)
          .where('ROUTE_NO', isEqualTo: routeNo)
          .limit(1)
          .get();
      final id = rSnap.docs.isNotEmpty ? rSnap.docs.first.id : '';
      routeIdMap[routeNo] = id;
      return id;
    }

    // 2. Prepare Master BULK_CHANGE Document
    final String bulkChangeDocId =
        "BC_${DateTime.now().millisecondsSinceEpoch}";
    final DateTime changeTimestamp = DateTime.now();

    final bulkMasterDocData = {
      'BULK_CHANGE_ID': bulkChangeDocId,
      'ADDED_BY_NAME': addedByName,
      'ADDED_BY_PHONE': addedByPhone,
      'ADDED_TIME': changeTimestamp.millisecondsSinceEpoch,
      'CHANGED_CUSTOMERS': 0,
      'SELECTED_CUSTOMERS': totalCustomers,
      'STATUS': 'PROCESSING',
      'CHANGED_DATE': changeTimestamp.millisecondsSinceEpoch,
      'FROM': 'BULK_CHANGE',
      'from': {
        'REGION': fromRegion,
        'ROUTE': isActualSelection(fromRoute, 'Route') ? fromRoute : '',
        'LOCATION':
            isActualSelection(fromLocation, 'Location') ? fromLocation : '',
        'BUILDING': isActualSelection(fromBuilding, 'Building Name')
            ? fromBuilding
            : '',
        'BUILDING_NUMBER':
            isActualSelection(fromBuildingNumber, 'Building Number')
                ? fromBuildingNumber
                : '',
        'DELIVERY_DAY': isActualSelection(fromServiceDay, 'Service Day')
            ? [fromServiceDay]
            : [],
        'SECTION': isActualSelection(fromSection, 'Section') ? fromSection : '',
        'SALES_EXECUTIVE':
            isActualSelection(fromSalesExecutive, 'Sales Executive')
                ? fromSalesExecutive
                : '',
        'SALES_MAN':
            isActualSelection(fromSalesMan, 'Salesman') ? fromSalesMan : '',
        'CUSTOMER_PRICE': double.tryParse(fromCustomerPrice ?? ''),
        'CUSTOMER_STATUS':
            isActualSelection(fromCustomerStatus, 'Customer Status')
                ? fromCustomerStatus
                : '',
        'CUSTOMER_VAT_CATEGORY':
            isActualSelection(fromVatCategory, 'VAT Category')
                ? fromVatCategory
                : '',
        'CUSTOMER_CATEGORY':
            isActualSelection(fromCustomerCategory, 'Customer Category')
                ? fromCustomerCategory
                : '',
        'CUSTOMER_TYPE': isActualSelection(fromCustomerType, 'Customer Type')
            ? fromCustomerType
            : '',
        'FOC': fromFoc ?? '',
        'MFOC': fromMfoc ?? '',
      },
      'to': {
        'REGION': fromRegion, // Always matches FROM Region
        'ROUTE': isActualSelection(toRoute, 'Route') ? toRoute : '',
        'LOCATION': isActualSelection(toLocation, 'Location') ? toLocation : '',
        'BUILDING':
            isActualSelection(toBuilding, 'Building Name') ? toBuilding : '',
        'BUILDING_NUMBER':
            isActualSelection(toBuildingNumber, 'Building Number')
                ? toBuildingNumber
                : '',
        'DELIVERY_DAY': isActualSelection(toServiceDay, 'Service Day')
            ? [toServiceDay]
            : [],
        'SECTION': isActualSelection(toSection, 'Section') ? toSection : '',
        'SALES_EXECUTIVE':
            isActualSelection(toSalesExecutive, 'Sales Executive')
                ? toSalesExecutive
                : '',
        'SALES_MAN':
            isActualSelection(toSalesMan, 'Salesman') ? toSalesMan : '',
        'CUSTOMER_PRICE': double.tryParse(toCustomerPrice ?? ''),
        'CUSTOMER_STATUS':
            isActualSelection(toCustomerStatus, 'Customer Status')
                ? toCustomerStatus
                : '',
        'CUSTOMER_VAT_CATEGORY':
            isActualSelection(toVatCategory, 'VAT Category')
                ? toVatCategory
                : '',
        'CUSTOMER_CATEGORY':
            isActualSelection(toCustomerCategory, 'Customer Category')
                ? toCustomerCategory
                : '',
        'CUSTOMER_TYPE': isActualSelection(toCustomerType, 'Customer Type')
            ? toCustomerType
            : '',
        'FOC': toFoc ?? '',
        'MFOC': toMfoc ?? '',
      },
    };

    try {
      await db
          .collection('BULK_CHANGE')
          .doc(bulkChangeDocId)
          .set(bulkMasterDocData);
    } catch (e) {
      debugPrint("❌ Failed to create master BULK_CHANGE record: $e");
    }

    // 3. Build Base Customer Update Payload
    Map<String, dynamic> baseCustomerUpdates = {};

    if (isActualSelection(toRoute, 'Route')) {
      baseCustomerUpdates['ROUTE_NUMBER'] = toRoute;
      if (resolvedToHierarchy['routeId']!.isNotEmpty) {
        baseCustomerUpdates['ROUTE_ID'] = resolvedToHierarchy['routeId'];
      }
    }

    if (isActualSelection(toLocation, 'Location')) {
      baseCustomerUpdates['LOCATION'] = toLocation;
      if (resolvedToHierarchy['locationId']!.isNotEmpty) {
        baseCustomerUpdates['LOCATION_ID'] = resolvedToHierarchy['locationId'];
      }
    }

    if (isActualSelection(toBuilding, 'Building Name')) {
      baseCustomerUpdates['BUILDING_NAME'] = toBuilding;
      if (resolvedToHierarchy['buildingId']!.isNotEmpty) {
        baseCustomerUpdates['BUILDING_ID'] = resolvedToHierarchy['buildingId'];
      }
    }

    if (isActualSelection(toBuildingNumber, 'Building Number')) {
      baseCustomerUpdates['BUILDING_NUMBER'] = toBuildingNumber;
    }

    if (isActualSelection(toSection, 'Section')) {
      baseCustomerUpdates['SECTION'] = toSection;
    }

    if (isActualSelection(toServiceDay, 'Service Day')) {
      baseCustomerUpdates['DELIVERY_DAY'] = [toServiceDay];
    }

    if (isActualSelection(toSalesExecutive, 'Sales Executive')) {
      baseCustomerUpdates['ADDED_BY_NAME'] = toSalesExecutive;
    }

    if (isActualSelection(toCustomerStatus, 'Customer Status')) {
      baseCustomerUpdates['CUSTOMER_STATUS'] = toCustomerStatus;
    }

    if (isActualSelection(toCustomerCategory, 'Customer Category')) {
      baseCustomerUpdates['CUSTOMER_CATEGORY'] = toCustomerCategory;
    }

    if (isActualSelection(toVatCategory, 'VAT Category')) {
      baseCustomerUpdates['TAX_CATEGORY'] = toVatCategory;
    }

    if (isActualSelection(toCustomerType, 'Customer Type')) {
      baseCustomerUpdates['ONE_TIME_CUSTOMER'] =
          toCustomerType == 'One Time Customer' ? 'YES' : 'NO';
      baseCustomerUpdates['PET_BOTTLE_CUSTOMER'] =
          toCustomerType == 'Pet Bottle Customer' ? 'YES' : 'NO';
      baseCustomerUpdates['CREDIT_CUSTOMER'] =
          toCustomerType == 'Credit Customer' ? 'YES' : 'NO';
    }

    if (toCustomerPrice != null && toCustomerPrice.trim().isNotEmpty) {
      final doublePrice = double.tryParse(toCustomerPrice.trim());
      if (doublePrice != null) {
        baseCustomerUpdates['CUSTOMER_PRICE'] = doublePrice;
        baseCustomerUpdates['PRICE'] = doublePrice.toString();
      }
    }

    if (toFoc != null && toFoc.trim().isNotEmpty) {
      final focInt = int.tryParse(toFoc.trim());
      if (focInt != null) {
        baseCustomerUpdates['FOC'] = focInt;
      }
    }

    if (toMfoc != null && toMfoc.trim().isNotEmpty) {
      final mfocInt = int.tryParse(toMfoc.trim());
      if (mfocInt != null) {
        baseCustomerUpdates['M_FOC'] = mfocInt;
      }
    }

    if (baseCustomerUpdates.isEmpty) {
      onProgressUpdate(BulkChangeProgressModel(
        isUpdating: false,
        status: 'FAILED',
        errorMessage: 'No valid target changes specified.',
      ));
      return false;
    }

    // 4. Batch Operations (100 customer IDs per batch)
    Map<String, String> locationIdCache =
        {}; // Key: "routeNo|locationName" -> locId
    Map<String, String> buildingIdCache =
        {}; // Key: "routeNo|locationName|buildingName|buildingNo" -> buildingId

    const int batchSize = 100;
    List<List<String>> idBatches = [];
    for (var i = 0; i < selectedCustomerIds.length; i += batchSize) {
      idBatches.add(
        selectedCustomerIds.sublist(
          i,
          i + batchSize > selectedCustomerIds.length
              ? selectedCustomerIds.length
              : i + batchSize,
        ),
      );
    }

    for (int b = 0; b < idBatches.length; b++) {
      final batchIds = idBatches[b];

      onProgressUpdate(BulkChangeProgressModel(
        totalCustomers: totalCustomers,
        processedCustomers: processedCustomers,
        successfulCustomers: successfulCustomers,
        failedCustomers: failedCustomers,
        currentStep: 'Processing batch ${b + 1} of ${idBatches.length}...',
        isUpdating: true,
        status: 'PROCESSING',
      ));

      // Fetch missing customer models for this batch
      final missingIds =
          batchIds.where((id) => !localCacheMap.containsKey(id)).toList();
      await fetchMissingCustomers(missingIds);

      final batchCustomers = batchIds
          .map((id) => localCacheMap[id])
          .whereType<CustomerReportModel>()
          .toList();

      // Pre-check & Auto-create Locations and Buildings in Master Collections for batch customers
      for (var customer in batchCustomers) {
        final String effRoute =
            isActualSelection(toRoute, 'Route') ? toRoute! : customer.route;
        final String effLocation = isActualSelection(toLocation, 'Location')
            ? toLocation!
            : customer.location;
        final String effBuildingName =
            isActualSelection(toBuilding, 'Building Name')
                ? toBuilding!
                : customer.buildingName;
        final String effBuildingNumber =
            isActualSelection(toBuildingNumber, 'Building Number')
                ? toBuildingNumber!
                : customer.buildingNumber;
        final String effSection = isActualSelection(toSection, 'Section')
            ? toSection!
            : customer.section;

        final bool isRouteChanging = customer.route.trim() != effRoute.trim();
        final bool isLocationChanging =
            customer.location.trim() != effLocation.trim();

        if (isRouteChanging ||
            isLocationChanging ||
            isActualSelection(toLocation, 'Location') ||
            isActualSelection(toBuilding, 'Building Name')) {
          final String routeId = await getRouteId(effRoute);

          if (effLocation.isNotEmpty &&
              isActualSelection(effLocation, 'Location')) {
            final String locCacheKey = "$effRoute|$effLocation";
            if (!locationIdCache.containsKey(locCacheKey)) {
              final locId = await ensureLocationExistsInMasterData(
                regionName: fromRegion,
                regionId: regionId,
                routeNo: effRoute,
                routeId: routeId,
                locationName: effLocation,
                addedByName: addedByName,
              );
              if (locId.isNotEmpty) {
                locationIdCache[locCacheKey] = locId;
              }
            }
          }

          if (effBuildingName.isNotEmpty &&
              isActualSelection(effBuildingName, 'Building Name')) {
            final String bldgCacheKey =
                "$effRoute|$effLocation|$effBuildingName|$effBuildingNumber";
            if (!buildingIdCache.containsKey(bldgCacheKey)) {
              final buildingId = await ensureBuildingExistsInMasterData(
                regionName: fromRegion,
                regionId: regionId,
                routeNo: effRoute,
                locationName: effLocation,
                buildingName: effBuildingName,
                buildingNumber: effBuildingNumber,
                section: effSection,
                addedByName: addedByName,
              );
              if (buildingId.isNotEmpty) {
                buildingIdCache[bldgCacheKey] = buildingId;
              }
            }
          }
        }
      }

      bool batchSuccess = await _commitBatchWithRetry(
        bulkChangeDocId: bulkChangeDocId,
        customers: batchCustomers,
        baseUpdates: baseCustomerUpdates,
        toRoute: toRoute,
        toLocation: toLocation,
        toBuilding: toBuilding,
        toBuildingNumber: toBuildingNumber,
        locationIdCache: locationIdCache,
        buildingIdCache: buildingIdCache,
        changeTimestamp: changeTimestamp,
        addedByName: addedByName,
      );

      if (batchSuccess) {
        successfulCustomers += batchCustomers.length;
      } else {
        failedCustomers += batchCustomers.length;
      }

      processedCustomers += batchIds.length;
    }

    final String finalStatus = failedCustomers == 0
        ? 'COMPLETED'
        : successfulCustomers > 0
            ? 'PARTIALLY_FAILED'
            : 'FAILED';

    try {
      await db.collection('BULK_CHANGE').doc(bulkChangeDocId).update({
        'CHANGED_CUSTOMERS': successfulCustomers,
        'STATUS': finalStatus,
      });
    } catch (e) {
      debugPrint("❌ Error updating final master status: $e");
    }

    onProgressUpdate(BulkChangeProgressModel(
      totalCustomers: totalCustomers,
      processedCustomers: processedCustomers,
      successfulCustomers: successfulCustomers,
      failedCustomers: failedCustomers,
      currentStep: finalStatus == 'COMPLETED'
          ? 'Successfully updated $successfulCustomers customer documents.'
          : 'Completed with $failedCustomers failed updates.',
      isUpdating: false,
      status: finalStatus,
      successMessage: finalStatus == 'COMPLETED'
          ? 'Successfully updated $successfulCustomers customer documents.'
          : null,
      errorMessage: finalStatus != 'COMPLETED'
          ? '$failedCustomers customer updates failed during processing.'
          : null,
    ));

    return successfulCustomers > 0;
  }

  /// Batch commit with exponential retry for transient errors
  Future<bool> _commitBatchWithRetry({
    required String bulkChangeDocId,
    required List<CustomerReportModel> customers,
    required Map<String, dynamic> baseUpdates,
    required String? toRoute,
    required String? toLocation,
    required String? toBuilding,
    required String? toBuildingNumber,
    required Map<String, String> locationIdCache,
    required Map<String, String> buildingIdCache,
    required DateTime changeTimestamp,
    required String addedByName,
  }) async {
    int attempts = 0;
    const maxAttempts = 3;

    while (attempts < maxAttempts) {
      attempts++;
      try {
        final batch = db.batch();

        for (var customer in customers) {
          if (customer.customerId.isEmpty) continue;

          Map<String, dynamic> updates = Map<String, dynamic>.from(baseUpdates);

          final String effRoute =
              isActualSelection(toRoute, 'Route') ? toRoute! : customer.route;
          final String effLoc = updates['LOCATION'] ?? customer.location;
          final String effBldgName =
              updates['BUILDING_NAME'] ?? customer.buildingName;
          final String effBldgNo =
              updates['BUILDING_NUMBER'] ?? customer.buildingNumber;

          // Attach LOCATION_ID from cache if not explicitly specified in updates
          final String locCacheKey = "$effRoute|$effLoc";
          if (locationIdCache.containsKey(locCacheKey) &&
              !updates.containsKey('LOCATION_ID')) {
            updates['LOCATION_ID'] = locationIdCache[locCacheKey];
          }

          // Attach BUILDING_ID from cache if not explicitly specified in updates
          final String bldgCacheKey =
              "$effRoute|$effLoc|$effBldgName|$effBldgNo";
          if (buildingIdCache.containsKey(bldgCacheKey) &&
              !updates.containsKey('BUILDING_ID')) {
            updates['BUILDING_ID'] = buildingIdCache[bldgCacheKey];
          }

          final customerRef =
              db.collection('CUSTOMERS').doc(customer.customerId);
          batch.update(customerRef, updates);

          final historyRef = db
              .collection('BULK_CHANGE')
              .doc(bulkChangeDocId)
              .collection('CHANGE_HISTORY')
              .doc();

          batch.set(historyRef, {
            'CUSTOMER_ID': customer.customerId,
            'CUSTOMER_NAME': customer.customerName,
            'PREVIOUS_ROUTE': customer.route,
            'NEW_ROUTE': updates['ROUTE_NUMBER'] ?? customer.route,
            'PREVIOUS_LOCATION': customer.location,
            'NEW_LOCATION': updates['LOCATION'] ?? customer.location,
            'UPDATED_AT': changeTimestamp.millisecondsSinceEpoch,
            'UPDATED_BY': addedByName,
          });
        }

        await batch.commit();
        return true;
      } catch (e) {
        debugPrint("⚠️ Batch update attempt $attempts failed: $e");
        if (attempts < maxAttempts) {
          await Future.delayed(Duration(milliseconds: 500 * attempts));
        }
      }
    }
    return false;
  }
}
