import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/views/widgets/fleet_manager_route_table.dart';

/// Sub-item model for individual checklist inspection results
class DailyFleetCheckItem {
  final String itemId;
  final String title;
  final String status; // 'Pass', 'Fail'
  final String photo;
  final List<String> photos;
  final Timestamp? submittedTime;
  final String driverNote;

  DailyFleetCheckItem({
    required this.itemId,
    required this.title,
    required this.status,
    this.photo = '',
    this.photos = const [],
    this.submittedTime,
    this.driverNote = '',
  });

  List<String> get effectivePhotos {
    if (photos.isNotEmpty) return photos;
    if (photo.trim().isNotEmpty) return [photo.trim()];
    return const [];
  }

  Map<String, dynamic> toMap() {
    return {
      'ITEM_ID': itemId,
      'TITLE': title,
      'STATUS': status,
      'PHOTO': photo,
      'PHOTOS': photos,
      if (submittedTime != null) 'SUBMITTED_TIME': submittedTime,
      'DRIVER_NOTE': driverNote,
    };
  }

  factory DailyFleetCheckItem.fromMap(Map<String, dynamic> map) {
    Timestamp? parsedTime;
    final rawTime = map['SUBMITTED_TIME'];
    if (rawTime is Timestamp) {
      parsedTime = rawTime;
    } else if (rawTime is DateTime) {
      parsedTime = Timestamp.fromDate(rawTime);
    }

    final rawPhoto = map['PHOTO'] ?? map['PHOTO_URL'] ?? map['IMAGE_URL'] ?? map['IMAGE'];
    final rawPhotos = map['PHOTOS'] ?? map['IMAGES'] ?? map['PHOTO_URLS'];
    final List<String> parsedPhotos = [];
    if (rawPhotos is List) {
      for (final p in rawPhotos) {
        if (p != null && p.toString().trim().isNotEmpty) {
          parsedPhotos.add(p.toString().trim());
        }
      }
    }
    if (parsedPhotos.isEmpty && rawPhoto != null && rawPhoto.toString().trim().isNotEmpty) {
      parsedPhotos.add(rawPhoto.toString().trim());
    }

    return DailyFleetCheckItem(
      itemId: map['ITEM_ID']?.toString() ?? '',
      title: map['TITLE']?.toString() ?? '',
      status: map['STATUS']?.toString() ?? 'Pass',
      photo: rawPhoto?.toString() ?? (parsedPhotos.isNotEmpty ? parsedPhotos.first : ''),
      photos: parsedPhotos,
      submittedTime: parsedTime,
      driverNote: map['DRIVER_NOTE']?.toString() ?? '',
    );
  }
}

/// Model representing a record from DAILY_ROUTE_INSPECTION collection in Firestore
class DailyRouteInspectionModel {
  final String id;
  final Timestamp? createdAt;
  final Timestamp? updatedAt;
  final String day;
  final String? inspectionDate; // e.g. "16/11/2026"
  final String route;
  final String routeId;
  final String staffId;
  final String staffName;
  final String vehicleNumber;
  final String region;
  final String status; // 'Pending', 'Completed'
  final int passedCount;
  final int failedCount;
  final List<DailyFleetCheckItem> fleetCheckItems;
  final Timestamp? submittedTime;
  final String driverNote;

  DailyRouteInspectionModel({
    required this.id,
    this.createdAt,
    this.updatedAt,
    required this.day,
    this.inspectionDate,
    required this.route,
    required this.routeId,
    required this.staffId,
    required this.staffName,
    required this.vehicleNumber,
    required this.region,
    this.status = 'Pending',
    this.passedCount = 0,
    this.failedCount = 0,
    this.fleetCheckItems = const [],
    this.submittedTime,
    this.driverNote = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'ID': id,
      if (createdAt != null) 'CREATED_AT': createdAt,
      if (updatedAt != null) 'UPDATED_AT': updatedAt,
      'DAY': day,
      if (inspectionDate != null) 'INSPECTION_DATE': inspectionDate,
      'ROUTE': route,
      'ROUTE_ID': routeId,
      'STAFF_ID': staffId,
      'STAFF_NAME': staffName,
      'VEHICLE_NUMBER': vehicleNumber,
      'REGION': region,
      'STATUS': status,
      'PASSED_COUNT': passedCount,
      'FAILED_COUNT': failedCount,
      'FLEET_CHECK_ITEMS': fleetCheckItems.map((e) => e.toMap()).toList(),
      if (submittedTime != null) 'SUBMITTED_TIME': submittedTime,
      if (driverNote.isNotEmpty) 'DRIVER_NOTE': driverNote,
    };
  }

  factory DailyRouteInspectionModel.fromMap(
      Map<String, dynamic> map, String docId) {
    Timestamp? parseTimestamp(dynamic val) {
      if (val is Timestamp) return val;
      if (val is DateTime) return Timestamp.fromDate(val);
      return null;
    }

    final rawItems =
        map['FLEET_CHECK_ITEMS'] ?? map['FLEET_CHECKLIST_ITEMS'];
    final List<DailyFleetCheckItem> items = [];
    if (rawItems is List) {
      for (final item in rawItems) {
        if (item is Map<String, dynamic>) {
          items.add(DailyFleetCheckItem.fromMap(item));
        } else if (item is Map) {
          items.add(DailyFleetCheckItem.fromMap(Map<String, dynamic>.from(item)));
        }
      }
    }

    Timestamp? parsedSubmittedTime = parseTimestamp(map['SUBMITTED_TIME']) ??
        parseTimestamp(map['SUBMITTED_AT']);

    String parsedDriverNote = (map['DRIVER_NOTE'] ??
            map['DRIVER_NOTES'] ??
            map['NOTE'] ??
            map['NOTES'] ??
            map['COMMENTS'] ??
            '')
        .toString()
        .trim();

    if (parsedDriverNote.isEmpty && items.isNotEmpty) {
      final itemNotes = items
          .where((i) => i.driverNote.trim().isNotEmpty)
          .map((i) {
            final title = i.title.trim();
            final note = i.driverNote.trim();
            return title.isNotEmpty ? '$title: $note' : note;
          })
          .toList();
      if (itemNotes.isNotEmpty) {
        parsedDriverNote = itemNotes.join('; ');
      }
    }

    if (parsedSubmittedTime == null && items.isNotEmpty) {
      for (final item in items) {
        if (item.submittedTime != null) {
          if (parsedSubmittedTime == null ||
              item.submittedTime!.compareTo(parsedSubmittedTime) > 0) {
            parsedSubmittedTime = item.submittedTime;
          }
        }
      }
    }

    return DailyRouteInspectionModel(
      id: map['ID']?.toString().isNotEmpty == true
          ? map['ID'].toString()
          : docId,
      createdAt: parseTimestamp(map['CREATED_AT']),
      updatedAt: parseTimestamp(map['UPDATED_AT']),
      day: map['DAY']?.toString() ?? '',
      inspectionDate: map['INSPECTION_DATE']?.toString(),
      route: map['ROUTE']?.toString() ?? '',
      routeId: map['ROUTE_ID']?.toString() ?? '',
      staffId: map['STAFF_ID']?.toString() ?? '',
      staffName: map['STAFF_NAME']?.toString() ?? '',
      vehicleNumber: map['VEHICLE_NUMBER']?.toString() ?? '',
      region: map['REGION']?.toString() ?? '',
      status: map['STATUS']?.toString().trim().isNotEmpty == true
          ? map['STATUS'].toString().trim()
          : 'Pending',
      passedCount: (map['PASSED_COUNT'] as num?)?.toInt() ?? 0,
      failedCount: (map['FAILED_COUNT'] as num?)?.toInt() ?? 0,
      fleetCheckItems: items,
      submittedTime: parsedSubmittedTime,
      driverNote: parsedDriverNote,
    );
  }

  factory DailyRouteInspectionModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return DailyRouteInspectionModel.fromMap(data, doc.id);
  }

  /// Converts this Firestore record to the UI view model RouteChecklistItem
  RouteChecklistItem toRouteChecklistItem(int slNo) {
    // Determine formatted date representation
    String formattedDate = inspectionDate ?? '';
    if (createdAt != null) {
      try {
        formattedDate = DateFormat('d MMM, yyyy').format(createdAt!.toDate());
      } catch (_) {}
    }

    // Convert internal checklist items to RouteInspectionItem for detail view
    final mappedInspections = fleetCheckItems.asMap().entries.map((entry) {
      final index = entry.key + 1;
      final check = entry.value;
      String? timeStr;
      if (check.submittedTime != null) {
        try {
          timeStr = DateFormat('hh:mm a').format(check.submittedTime!.toDate());
        } catch (_) {}
      }

      final isPass = check.status.trim().toLowerCase() == 'pass';
      final noteText = check.driverNote.trim().isNotEmpty
          ? check.driverNote.trim()
          : (isPass ? 'Check passed.' : 'Check failed.');

      final effectivePhotoList = check.effectivePhotos;

      return RouteInspectionItem(
        number: index,
        title: check.title.isNotEmpty ? check.title : 'Checklist Item $index',
        note: noteText,
        time: timeStr,
        secondaryStatus: check.status,
        isPass: isPass,
        photoAsset: check.photo.isNotEmpty
            ? check.photo
            : (effectivePhotoList.isNotEmpty ? effectivePhotoList.first : null),
        photos: effectivePhotoList,
      );
    }).toList();

    int effectivePassed = passedCount;
    int effectiveFailed = failedCount;
    if (effectivePassed == 0 && effectiveFailed == 0 && fleetCheckItems.isNotEmpty) {
      effectivePassed = fleetCheckItems
          .where((c) => c.status.trim().toLowerCase() == 'pass')
          .length;
      effectiveFailed = fleetCheckItems
          .where((c) => c.status.trim().toLowerCase() == 'fail')
          .length;
    }

    String effectiveSubmittedTime = '-';
    final rawSubmitted = submittedTime ?? createdAt;
    if (rawSubmitted != null) {
      try {
        effectiveSubmittedTime =
            DateFormat('hh:mm a').format(rawSubmitted.toDate());
      } catch (_) {}
    }

    return RouteChecklistItem(
      slNo: slNo,
      routeNo: route.isNotEmpty ? route : (routeId.isNotEmpty ? routeId : "N/A"),
      day: day.isNotEmpty
          ? day
          : (createdAt != null
              ? DateFormat('EEEE').format(createdAt!.toDate())
              : ''),
      date: formattedDate,
      status: status,
      vehicle: vehicleNumber.isNotEmpty ? vehicleNumber : "-",
      staff: staffName.isNotEmpty ? staffName : "-",
      region: region,
      id: id,
      passedCount: effectivePassed,
      failedCount: effectiveFailed,
      rawDate: createdAt?.toDate(),
      inspectionItems: mappedInspections.isNotEmpty ? mappedInspections : null,
      submittedTime: effectiveSubmittedTime,
      driverNote: driverNote.isNotEmpty ? driverNote : "-",
    );
  }
}

/// Model representing a route record from the ROUTES collection in Firestore
class FleetRouteMasterModel {
  final String id;
  final String routeNo;
  final String routeName;
  final String regionName;
  final String regionId;
  final DateTime? addedDate;

  FleetRouteMasterModel({
    required this.id,
    required this.routeNo,
    this.routeName = '',
    required this.regionName,
    this.regionId = '',
    this.addedDate,
  });

  factory FleetRouteMasterModel.fromSnapshot(DocumentSnapshot doc) {
    final data = (doc.data() as Map<String, dynamic>?) ?? {};
    DateTime? addedDate;
    final rawDate = data['ADDED_DATE'];
    if (rawDate is Timestamp) {
      addedDate = rawDate.toDate();
    } else if (rawDate is DateTime) {
      addedDate = rawDate;
    }

    final rawRouteNo =
        (data['ROUTE_NO'] ?? data['ROUTE'] ?? data['ROUTE_NUMBER'] ?? '')
            .toString()
            .trim();
    final rawRouteName = (data['ROUTE_NAME'] ?? '').toString().trim();
    final rawRegionName =
        (data['REGION_NAME'] ?? data['REGION'] ?? '').toString().trim();
    final rawRegionId = (data['REGION_ID'] ?? '').toString().trim();

    return FleetRouteMasterModel(
      id: (data['ROUTE_ID'] ?? doc.id).toString(),
      routeNo: rawRouteNo,
      routeName: rawRouteName,
      regionName: rawRegionName,
      regionId: rawRegionId,
      addedDate: addedDate,
    );
  }
}

