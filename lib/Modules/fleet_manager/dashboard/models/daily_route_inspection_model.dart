import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/views/widgets/fleet_manager_route_table.dart';
import 'daily_fleet_check_item_model.dart';

export 'daily_fleet_check_item_model.dart';
export 'fleet_route_master_model.dart';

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
  final int fixedCount;
  final List<DailyFleetCheckItem> fleetCheckItems;
  final Timestamp? submittedTime;
  final String driverNote;
  final String extraComments;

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
    this.fixedCount = 0,
    this.fleetCheckItems = const [],
    this.submittedTime,
    this.driverNote = '',
    this.extraComments = '',
  });

  bool get hasExtraComments =>
      extraComments.trim().isNotEmpty && extraComments.trim() != '-';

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
      if (fixedCount > 0) 'FIXED_COUNT': fixedCount,
      'FLEET_CHECKLIST_ITEMS': fleetCheckItems.map((e) => e.toMap()).toList(),
      if (submittedTime != null) 'SUBMITTED_TIME': submittedTime,
      if (driverNote.isNotEmpty) 'DRIVER_NOTE': driverNote,
      if (extraComments.isNotEmpty) 'EXTRA_COMMENTS': extraComments,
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
        map['FLEET_CHECKLIST_ITEMS'] ?? map['FLEET_CHECK_ITEMS'];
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

    final String parsedExtraComments = (map['EXTRA_COMMENTS'] ?? '')
        .toString()
        .trim();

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
          .where((i) =>
              i.driverNote.trim().isNotEmpty && i.driverNote.trim() != '-')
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

    final model = DailyRouteInspectionModel(
      id: map['ID']?.toString().isNotEmpty == true
          ? map['ID'].toString()
          : docId,
      createdAt: parseTimestamp(map['CREATED_AT']),
      updatedAt: parseTimestamp(map['UPDATED_AT']),
      day: map['DAY']?.toString() ?? '',
      inspectionDate: map['INSPECTION_DATE']?.toString(),
      route: map['ROUTE']?.toString() ?? '',
      routeId: map['ROUTE_ID']?.toString() ?? '',
      staffId: (map['STAFF_ID'] ?? map['STAFFID'] ?? map['DRIVER_ID'] ?? '')
          .toString()
          .trim(),
      staffName: (map['STAFF_NAME'] ??
              map['STAFFNAME'] ??
              map['DRIVER_NAME'] ??
              '')
          .toString()
          .trim(),
      vehicleNumber: map['VEHICLE_NUMBER']?.toString() ?? '',
      region: map['REGION']?.toString() ?? '',
      status: map['STATUS']?.toString().trim().isNotEmpty == true
          ? map['STATUS'].toString().trim()
          : 'Pending',
      passedCount: (map['PASSED_COUNT'] as num?)?.toInt() ??
          int.tryParse(map['PASSED_COUNT']?.toString().trim() ?? '') ??
          0,
      failedCount: (map['FAILED_COUNT'] as num?)?.toInt() ??
          int.tryParse(map['FAILED_COUNT']?.toString().trim() ?? '') ??
          0,
      fixedCount: (map['FIXED_COUNT'] as num?)?.toInt() ??
          int.tryParse(map['FIXED_COUNT']?.toString().trim() ?? '') ??
          items.where((c) => c.isFixed).length,
      fleetCheckItems: items,
      submittedTime: parsedSubmittedTime,
      driverNote: parsedDriverNote,
      extraComments: parsedExtraComments,
    );
    if (model.id.isNotEmpty) {
      _cacheById[model.id] = model;
    }
    return model;
  }

  /// In-memory lookup map by document ID for Excel exports and detail resolution
  static final Map<String, DailyRouteInspectionModel> _cacheById = {};

  static DailyRouteInspectionModel? getById(String? id) {
    if (id == null || id.isEmpty) return null;
    return _cacheById[id];
  }

  static void cacheModel(DailyRouteInspectionModel model) {
    if (model.id.isNotEmpty) {
      _cacheById[model.id] = model;
    }
  }

  factory DailyRouteInspectionModel.fromSnapshot(DocumentSnapshot doc) {
    final data = (doc.data() as Map<String, dynamic>?) ?? {};
    return DailyRouteInspectionModel.fromMap(data, doc.id);
  }

  /// Converts this Firestore record to the UI view model RouteChecklistItem
  RouteChecklistItem toRouteChecklistItem(int slNo) {
    if (id.isNotEmpty) {
      _cacheById[id] = this;
    }

    // Determine formatted date representation
    String formattedDate = inspectionDate ?? '';
    if (formattedDate.trim().isEmpty && createdAt != null) {
      try {
        formattedDate = DateFormat('dd/MM/yyyy').format(createdAt!.toDate());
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
        itemId: check.itemId,
        title: check.title.isNotEmpty ? check.title : 'Checklist Item $index',
        note: noteText,
        time: timeStr,
        secondaryStatus: check.status,
        isPass: isPass,
        photoAsset: check.photo.isNotEmpty
            ? check.photo
            : (effectivePhotoList.isNotEmpty ? effectivePhotoList.first : null),
        photos: effectivePhotoList,
        isFixed: check.isFixed,
        fixedRemark: check.fixedRemark,
        inspectionFrequency: check.inspectionFrequency,
      );
    }).toList();

    final int effectivePassed = passedCount;
    final int effectiveFailed = failedCount;
    final int effectiveFixed = fixedCount > 0
        ? fixedCount
        : mappedInspections.where((i) => i.isFixed).length;

    String effectiveSubmittedTime = '-';
    final bool isCompleted = status.trim().toLowerCase() == 'completed' ||
        status.trim().toLowerCase() == 'fixed';
    if (isCompleted) {
      final rawSubmitted = submittedTime ?? createdAt;
      if (rawSubmitted != null) {
        try {
          effectiveSubmittedTime =
              DateFormat('hh:mm a').format(rawSubmitted.toDate());
        } catch (_) {}
      }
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
      fixedCount: effectiveFixed,
      rawDate: createdAt?.toDate(),
      inspectionItems: mappedInspections.isNotEmpty ? mappedInspections : null,
      submittedTime: effectiveSubmittedTime,
      driverNote: driverNote.isNotEmpty ? driverNote : "-",
      extraComments: extraComments.isNotEmpty ? extraComments : null,
    );
  }
}
