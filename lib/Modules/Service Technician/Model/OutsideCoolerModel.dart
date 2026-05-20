import 'package:cloud_firestore/cloud_firestore.dart';

class OutsideCoolerRequestModel {
  final String serviceRequestId;
  final String addedAdminId;
  final String addedAdminName;
  final String addedAdminType;
  final String buildingName;
  final String complaintBrief;
  final String complaintDetails;
  final String complaintTitle;
  final DateTime createdAt;
  final String customerCategory;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String customerStatus;
  final String date;
  final List<String> deliveryDay;
  final String floor;
  final String mainIssue;
  final String outSideCooler;
  final String outSideCoolerStatus;
  final String region;
  final String regionId;
  final String roomNumber;
  final String route;
  final String routeNumber;
  final String servicePhoto;
  final String image;

  OutsideCoolerRequestModel({
    required this.serviceRequestId,
    required this.addedAdminId,
    required this.addedAdminName,
    required this.addedAdminType,
    required this.buildingName,
    required this.complaintBrief,
    required this.complaintDetails,
    required this.complaintTitle,
    required this.createdAt,
    required this.customerCategory,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerStatus,
    required this.date,
    required this.deliveryDay,
    required this.floor,
    required this.mainIssue,
    required this.outSideCooler,
    required this.outSideCoolerStatus,
    required this.region,
    required this.regionId,
    required this.roomNumber,
    required this.route,
    required this.routeNumber,
    required this.servicePhoto,
    required this.image,
  });

  factory OutsideCoolerRequestModel.fromMap(
      Map<String, dynamic> map, String id) {

    String safeString(dynamic value, [String fallback = '']) {
      if (value == null) return fallback;
      if (value is String) return value;
      if (value is Blob) return ''; // or handle Blob differently if needed
      return value.toString();
    }
    return OutsideCoolerRequestModel(
      serviceRequestId: map['SERVICE_REQUEST_ID'] ?? id,
      addedAdminId: map['ADDED_ADMIN_ID'] ?? '',
      addedAdminName: map['ADDED_ADMIN_NAME'] ?? '',
      addedAdminType: map['ADDED_ADMIN_TYPE'] ?? '',
      buildingName: map['BUILDING_NAME'] ?? '',
      complaintBrief: map['COMPLAINT_BRIEF'] ?? '',
      complaintDetails: map['COMPLAINT_DETAILS'] ?? '',
      complaintTitle: map['COMPLAINT_TITLE'] ?? '',
      createdAt: map['CREATED_AT'] != null
          ? (map['CREATED_AT'] as Timestamp).toDate()
          : DateTime.now(),
      customerCategory: map['CUSTOMER_CATEGORY'] ?? '',
      customerId: map['CUSTOMER_ID'] ?? '',
      customerName: map['CUSTOMER_NAME'] ?? '',
      customerPhone: map['CUSTOMER_PHONE'] ?? '',
      customerStatus: map['CUSTOMER_STATUS'] ?? '',
      date: map['DATE'] ?? '',
      deliveryDay: map['DELIVERY_DAY'] != null
          ? List<String>.from(map['DELIVERY_DAY'])
          : [],
      floor: map['FLOOR'] ?? '',
      mainIssue: map['MAIN_ISSUE'] ?? '',
      outSideCooler: map['OUT_SIDE_COOLER'] ?? '',
      outSideCoolerStatus: map['OUT_SIDE_COOLER_STATUS'] ?? '',
      region: map['REGION'] ?? '',
      regionId: map['REGION_ID'] ?? '',
      roomNumber: map['ROOM_NUMBER'] ?? '',
      route: map['ROUTE'] ?? '',
      routeNumber: map['ROUTE_NUMBER'] ?? '',
      servicePhoto: map['SERVICE_PHOTO'] ?? '',
      image: safeString(map['image']),
      // image: map['image'] ?? '',
    );
  }
}