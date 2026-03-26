import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;

class SpareServiceRequestModel {
  final String enquiryId;

  // Customer
  final String customerName;
  final String customerId;
  final String customerPhone;
  final List<String> customerPhoneNumbers;
  final String customerCategory;
  final String customerStatus;

  // Location
  final String buildingName;
  final String floor;
  final String roomNumber;
  final String region;
  final String regionId;
  final String routeNumber;
  final String route;

  // Complaint
  final String complaintTitle;
  final String complaintBrief;
  final String complaintDetails;
  final String mainIssue;
  final String requestStatus;

  // Added by
  final String addedAdminId;
  final String addedAdminName;
  final String addedAdminType;

  // Picked up
  final String pickedUpBy;
  final String pickedUpId;
  final String pickedUpPhone;

  // In progress
  final String inProgressUserId;
  final String inProgressUserName;
  final String inProgressUserPhone;

  // Pending
  final String pendingUserId;
  final String pendingUserName;
  final String pendingUserPhone;

  // Spare
  final String spareStatus;
  final String spareRequestedBy;
  final String spareRequestedById;

  // Product / Sale
  final String saleType;
  final String serialNumber;
  final String servicePhoto;
  final String serviceRequestId;
  final String image;

  // Dates
  final DateTime? createdAt;
  final DateTime? createdDate;
  final DateTime? spareRequestDate;
  final DateTime? statusDate;
  final DateTime? estimatedServiceDateTime;
  final DateTime? pickedUpTimestamp;
  final DateTime? inProgressTimestamp;
  final DateTime? pendingTimestamp;

  // Other
  final String date;
  final int createdDateMillis;
  final List<String> deliveryDay;

  SpareServiceRequestModel({
    required this.enquiryId,
    required this.customerName,
    required this.customerId,
    required this.customerPhone,
    required this.customerPhoneNumbers,
    required this.customerCategory,
    required this.customerStatus,
    required this.buildingName,
    required this.floor,
    required this.roomNumber,
    required this.region,
    required this.regionId,
    required this.routeNumber,
    required this.route,
    required this.complaintTitle,
    required this.complaintBrief,
    required this.complaintDetails,
    required this.mainIssue,
    required this.requestStatus,
    required this.addedAdminId,
    required this.addedAdminName,
    required this.addedAdminType,
    required this.pickedUpBy,
    required this.pickedUpId,
    required this.pickedUpPhone,
    required this.inProgressUserId,
    required this.inProgressUserName,
    required this.inProgressUserPhone,
    required this.pendingUserId,
    required this.pendingUserName,
    required this.pendingUserPhone,
    required this.spareStatus,
    required this.spareRequestedBy,
    required this.spareRequestedById,
    required this.saleType,
    required this.serialNumber,
    required this.servicePhoto,
    required this.serviceRequestId,
    required this.image,
    required this.date,
    required this.createdDateMillis,
    required this.deliveryDay,
    this.createdAt,
    this.createdDate,
    this.spareRequestDate,
    this.statusDate,
    this.estimatedServiceDateTime,
    this.pickedUpTimestamp,
    this.inProgressTimestamp,
    this.pendingTimestamp,
  });

  // ─── fromMap ────────────────────────────────────────────────────────────────

  factory SpareServiceRequestModel.fromMap(
      Map<String, dynamic> map, String docId) {
    String toStr(dynamic val) {
      if (val == null) return '';
      if (val is String) return val;
      return '';
    }

    DateTime? toDate(dynamic val) {
      if (val == null) return null;
      if (val is Timestamp) return val.toDate();
      return null;
    }

    return SpareServiceRequestModel(
      enquiryId: docId,
      customerName: toStr(map['CUSTOMER_NAME']),
      customerId: toStr(map['CUSTOMER_ID']),
      customerPhone: toStr(map['CUSTOMER_PHONE']),
      customerPhoneNumbers: map['CUSTOMER_PHONE_NUMBERS'] is List
          ? List<String>.from(map['CUSTOMER_PHONE_NUMBERS'])
          : map['CUSTOMER_PHONE_NUMBERS'] is String &&
                  (map['CUSTOMER_PHONE_NUMBERS'] as String).isNotEmpty
              ? [(map['CUSTOMER_PHONE_NUMBERS'] as String)]
              : [],
      customerCategory: toStr(map['CUSTOMER_CATEGORY']),
      customerStatus: toStr(map['CUSTOMER_STATUS']),
      buildingName: toStr(map['BUILDING_NAME']),
      floor: toStr(map['FLOOR']),
      roomNumber: toStr(map['ROOM_NUMBER']),
      region: toStr(map['REGION']),
      regionId: toStr(map['REGION_ID']),
      routeNumber: toStr(map['ROUTE_NUMBER']),
      route: toStr(map['ROUTE']),
      complaintTitle: toStr(map['COMPLAINT_TITLE']),
      complaintBrief: toStr(map['COMPLAINT_BRIEF']),
      complaintDetails: toStr(map['COMPLAINT_DETAILS']),
      mainIssue: toStr(map['MAIN_ISSUE']),
      requestStatus: toStr(map['REQUEST_STATUS']),
      addedAdminId: toStr(map['ADDED_ADMIN_ID']),
      addedAdminName: toStr(map['ADDED_ADMIN_NAME']),
      addedAdminType: toStr(map['ADDED_ADMIN_TYPE']),
      pickedUpBy: toStr(map['PICKED_UP_BY']),
      pickedUpId: toStr(map['PICKED_UP_ID']),
      pickedUpPhone: toStr(map['PICKED_UP_PHONE']),
      inProgressUserId: toStr(map['IN_PROGRESS_USER_ID']),
      inProgressUserName: toStr(map['IN_PROGRESS_USER_NAME']),
      inProgressUserPhone: toStr(map['IN_PROGRESS_USER_PHONE']),
      pendingUserId: toStr(map['PENDING_USER_ID']),
      pendingUserName: toStr(map['PENDING_USER_NAME']),
      pendingUserPhone: toStr(map['PENDING_USER_PHONE']),
      spareStatus: toStr(map['SPARE_STATUS']),
      spareRequestedBy: toStr(map['SPARE_REQUESTED_BY']),
      spareRequestedById: toStr(map['SPARE_REQUESTED_BY_ID']),
      saleType: toStr(map['SALE_TYPE']),
      serialNumber: toStr(map['SERIAL_NUMBER']),
      servicePhoto: toStr(map['SERVICE_PHOTO']),
      serviceRequestId: toStr(map['SERVICE_REQUEST_ID']),
      image: toStr(map['image']),
      date: toStr(map['DATE']),
      createdDateMillis: map['CREATED_DATE_MILLIS'] ?? 0,
      deliveryDay: map['DELIVERY_DAY'] is List
          ? List<String>.from(map['DELIVERY_DAY'])
          : map['DELIVERY_DAY'] is String &&
                  (map['DELIVERY_DAY'] as String).isNotEmpty
              ? [(map['DELIVERY_DAY'] as String)]
              : [],
      createdAt: toDate(map['CREATED_AT']),
      createdDate: toDate(map['CREATED_DATE']),
      spareRequestDate: toDate(map['SPARE_REQUEST_DATE']),
      statusDate: toDate(map['STATUS_DATE']),
      estimatedServiceDateTime: toDate(map['ESTIMATED_SERVICE_DATE_TIME']),
      pickedUpTimestamp: toDate(map['PICKED_UP_TIMESTAMP']),
      inProgressTimestamp: toDate(map['INPROGRESS_TIMESTAMP']),
      pendingTimestamp: toDate(map['PENDING_TIMESTAMP']),
    );
  }

  // ─── toMap ──────────────────────────────────────────────────────────────────

  Map<String, dynamic> toMap() {
    Timestamp? toTimestamp(DateTime? dt) =>
        dt != null ? Timestamp.fromDate(dt) : null;

    return {
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_ID': customerId,
      'CUSTOMER_PHONE': customerPhone,
      'CUSTOMER_PHONE_NUMBERS': customerPhoneNumbers,
      'CUSTOMER_CATEGORY': customerCategory,
      'CUSTOMER_STATUS': customerStatus,
      'BUILDING_NAME': buildingName,
      'FLOOR': floor,
      'ROOM_NUMBER': roomNumber,
      'REGION': region,
      'REGION_ID': regionId,
      'ROUTE_NUMBER': routeNumber,
      'ROUTE': route,
      'COMPLAINT_TITLE': complaintTitle,
      'COMPLAINT_BRIEF': complaintBrief,
      'COMPLAINT_DETAILS': complaintDetails,
      'MAIN_ISSUE': mainIssue,
      'REQUEST_STATUS': requestStatus,
      'ADDED_ADMIN_ID': addedAdminId,
      'ADDED_ADMIN_NAME': addedAdminName,
      'ADDED_ADMIN_TYPE': addedAdminType,
      'PICKED_UP_BY': pickedUpBy,
      'PICKED_UP_ID': pickedUpId,
      'PICKED_UP_PHONE': pickedUpPhone,
      'IN_PROGRESS_USER_ID': inProgressUserId,
      'IN_PROGRESS_USER_NAME': inProgressUserName,
      'IN_PROGRESS_USER_PHONE': inProgressUserPhone,
      'PENDING_USER_ID': pendingUserId,
      'PENDING_USER_NAME': pendingUserName,
      'PENDING_USER_PHONE': pendingUserPhone,
      'SPARE_STATUS': spareStatus,
      'SPARE_REQUESTED_BY': spareRequestedBy,
      'SPARE_REQUESTED_BY_ID': spareRequestedById,
      'SALE_TYPE': saleType,
      'SERIAL_NUMBER': serialNumber,
      'SERVICE_PHOTO': servicePhoto,
      'SERVICE_REQUEST_ID': serviceRequestId,
      'image': image,
      'DATE': date,
      'CREATED_DATE_MILLIS': createdDateMillis,
      'DELIVERY_DAY': deliveryDay,
      'CREATED_AT': toTimestamp(createdAt),
      'CREATED_DATE': toTimestamp(createdDate),
      'SPARE_REQUEST_DATE': toTimestamp(spareRequestDate),
      'STATUS_DATE': toTimestamp(statusDate),
      'ESTIMATED_SERVICE_DATE_TIME': toTimestamp(estimatedServiceDateTime),
      'PICKED_UP_TIMESTAMP': toTimestamp(pickedUpTimestamp),
      'INPROGRESS_TIMESTAMP': toTimestamp(inProgressTimestamp),
      'PENDING_TIMESTAMP': toTimestamp(pendingTimestamp),
    };
  }
}
