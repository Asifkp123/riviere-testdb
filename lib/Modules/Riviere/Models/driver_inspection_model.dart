import 'package:cloud_firestore/cloud_firestore.dart';

/// Sub-item model for individual checklist inspection results
class FleetCheckItem {
  final String itemId;
  final String title;
  final String status; // 'Pass' or 'Fail'
  final String photo;
  final Timestamp submittedTime;
  final String driverNote;
  final String inspectionFrequency;

  FleetCheckItem({
    required this.itemId,
    required this.title,
    required this.status,
    this.photo = '',
    required this.submittedTime,
    this.driverNote = '',
    this.inspectionFrequency = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'ITEM_ID': itemId,
      'TITLE': title,
      'STATUS': status,
      'PHOTO': photo,
      'SUBMITTED_TIME': submittedTime,
      'DRIVER_NOTE': driverNote,
      'INSPECTION_FREQUENCY': inspectionFrequency,
    };
  }

  factory FleetCheckItem.fromMap(Map<String, dynamic> map) {
    return FleetCheckItem(
      itemId: map['ITEM_ID']?.toString() ?? '',
      title: map['TITLE']?.toString() ?? '',
      status: map['STATUS']?.toString() ?? 'Pass',
      photo: map['PHOTO']?.toString() ?? '',
      submittedTime: map['SUBMITTED_TIME'] is Timestamp
          ? map['SUBMITTED_TIME'] as Timestamp
          : Timestamp.now(),
      driverNote: map['DRIVER_NOTE']?.toString() ?? '',
      inspectionFrequency: map['INSPECTION_FREQUENCY']?.toString() ?? '',
    );
  }
}

/// Model representing a daily route inspection record
/// Collection: DAILY_ROUTE_INSPECTION
/// Document ID: ID (DateTime.now().millisecondsSinceEpoch.toString())
class DriverInspectionModel {
  final String id;
  final String route;
  final String routeId;
  final String region;
  final String day;
  final String status; // 'Pending', 'Completed', etc.
  final String staffName;
  final String staffId;
  final String vehicleNumber;
  final int passedCount;
  final int failedCount;
  final List<FleetCheckItem> fleetCheckItems;
  final Timestamp createdAt;
  final Timestamp updatedAt;
  final String? inspectionDate;
  final String? extraComments;

  DriverInspectionModel({
    required this.id,
    required this.route,
    required this.routeId,
    required this.region,
    required this.day,
    this.status = 'Pending',
    required this.staffName,
    required this.staffId,
    required this.vehicleNumber,
    required this.passedCount,
    required this.failedCount,
    required this.fleetCheckItems,
    required this.createdAt,
    required this.updatedAt,
    this.inspectionDate,
    this.extraComments,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'ID': id,
      'ROUTE': route,
      'ROUTE_ID': routeId,
      'REGION': region,
      'DAY': day,
      'STATUS': status,
      'STAFF_NAME': staffName,
      'STAFF_ID': staffId,
      'VEHICLE_NUMBER': vehicleNumber,
      'PASSED_COUNT': passedCount,
      'FAILED_COUNT': failedCount,
      'FLEET_CHECKLIST_ITEMS':
          fleetCheckItems.map((item) => item.toMap()).toList(),
      'CREATED_AT': createdAt,
      'UPDATED_AT': updatedAt,
    };
    if (inspectionDate != null && inspectionDate!.isNotEmpty) {
      map['INSPECTION_DATE'] = inspectionDate;
    }
    if (extraComments != null && extraComments!.isNotEmpty) {
      map['EXTRA_COMMENTS'] = extraComments;
    }
    return map;
  }

  factory DriverInspectionModel.fromMap(Map<String, dynamic> map) {
    final rawItems = map['FLEET_CHECKLIST_ITEMS'];
    final List<FleetCheckItem> items = [];
    if (rawItems is List) {
      for (final item in rawItems) {
        if (item is Map<String, dynamic>) {
          items.add(FleetCheckItem.fromMap(item));
        } else if (item is Map) {
          items.add(FleetCheckItem.fromMap(Map<String, dynamic>.from(item)));
        }
      }
    }

    return DriverInspectionModel(
      id: map['ID']?.toString() ?? '',
      route: map['ROUTE']?.toString() ?? '',
      routeId: map['ROUTE_ID']?.toString() ?? '',
      region: map['REGION']?.toString() ?? '',
      day: map['DAY']?.toString() ?? '',
      status: map['STATUS']?.toString() ?? 'Pending',
      staffName: map['STAFF_NAME']?.toString() ?? '',
      staffId: map['STAFF_ID']?.toString() ?? '',
      vehicleNumber: map['VEHICLE_NUMBER']?.toString() ?? '',
      passedCount: (map['PASSED_COUNT'] as num?)?.toInt() ?? 0,
      failedCount: (map['FAILED_COUNT'] as num?)?.toInt() ?? 0,
      fleetCheckItems: items,
      createdAt: map['CREATED_AT'] is Timestamp
          ? map['CREATED_AT'] as Timestamp
          : Timestamp.now(),
      updatedAt: map['UPDATED_AT'] is Timestamp
          ? map['UPDATED_AT'] as Timestamp
          : Timestamp.now(),
      inspectionDate: map['INSPECTION_DATE']?.toString(),
      extraComments: map['EXTRA_COMMENTS']?.toString(),
    );
  }
}

