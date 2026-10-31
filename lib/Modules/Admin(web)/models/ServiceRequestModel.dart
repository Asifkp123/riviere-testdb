import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;

class SpareServiceRequestModel {
  final String enquiryId;
  final String customerName;
  final String customerId;
  final String customerPhone;
  final List<String> customerPhoneNumbers;
  final String customerCategory;
  final String customerStatus;
  final String buildingName;
  final String floor;
  final String roomNumber;
  final String region;
  final String regionId;
  final String routeNumber;
  final String route;
  final String complaintTitle;
  final String complaintBrief;
  final String complaintDetails;
  final String mainIssue;
  final String requestStatus;
  final String spareStatus;
  final String spareRequestedBy;
  final String spareRequestedById;
  final String saleType;
  final String serialNumber;
  final String servicePhoto;
  final String serviceRequestId;
  final String image;
  final DateTime? createdAt;
  final DateTime? createdDate;
  final DateTime? spareRequestDate;
  final int createdDateMillis;

  // New Fields Added
  final String serviceAmount;
  final String amountDescription;
  final List<Map<String, dynamic>> sparePartsList;
  final String customerCode;
  final String buildingNumber;
  final String rejectedReason;
  final String rejectedBy;
  final DateTime? rejectedDate;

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
    required this.spareStatus,
    required this.spareRequestedBy,
    required this.spareRequestedById,
    required this.saleType,
    required this.serialNumber,
    required this.servicePhoto,
    required this.serviceRequestId,
    required this.image,
    required this.createdAt,
    required this.createdDate,
    required this.spareRequestDate,
    required this.createdDateMillis,
    required this.serviceAmount, // Added
    required this.amountDescription,
    required this.sparePartsList,
    required this.customerCode,
    required this.buildingNumber,
    this.rejectedReason = '',
    this.rejectedBy = '',
    this.rejectedDate,
  });

  SpareServiceRequestModel copyWith({
    String? spareStatus,
    String? requestStatus,
    String? serialNumber,
    String? serviceAmount,
    String? amountDescription,
    String? customerCode,
    String? buildingNumber,
    String? rejectedReason,
    String? rejectedBy,
    DateTime? rejectedDate,
  }) {
    return SpareServiceRequestModel(
      enquiryId: enquiryId,
      customerName: customerName,
      customerId: customerId,
      customerPhone: customerPhone,
      customerPhoneNumbers: customerPhoneNumbers,
      customerCategory: customerCategory,
      customerStatus: customerStatus,
      buildingName: buildingName,
      floor: floor,
      roomNumber: roomNumber,
      region: region,
      regionId: regionId,
      routeNumber: routeNumber,
      route: route,
      complaintTitle: complaintTitle,
      complaintBrief: complaintBrief,
      complaintDetails: complaintDetails,
      mainIssue: mainIssue,
      requestStatus: requestStatus ?? this.requestStatus,
      spareStatus: spareStatus ?? this.spareStatus,
      spareRequestedBy: spareRequestedBy,
      spareRequestedById: spareRequestedById,
      saleType: saleType,
      serialNumber: serialNumber ?? this.serialNumber,
      servicePhoto: servicePhoto,
      serviceRequestId: serviceRequestId,
      image: image,
      createdAt: createdAt,
      createdDate: createdDate,
      spareRequestDate: spareRequestDate,
      createdDateMillis: createdDateMillis,
      serviceAmount: serviceAmount ?? this.serviceAmount,
      amountDescription: amountDescription ?? this.amountDescription,
      sparePartsList: sparePartsList ?? this.sparePartsList,
      customerCode: customerCode ?? this.customerCode,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      rejectedReason: rejectedReason ?? this.rejectedReason,
      rejectedBy: rejectedBy ?? this.rejectedBy,
      rejectedDate: rejectedDate ?? this.rejectedDate,
    );
  }

  factory SpareServiceRequestModel.fromMap(
      Map<String, dynamic> map, String docId) {
    String toStr(dynamic val) => (val == null) ? '' : val.toString();

    DateTime? toDate(dynamic val) {
      if (val == null) return null;
      if (val is Timestamp) return val.toDate();
      if (val is int) return DateTime.fromMillisecondsSinceEpoch(val);
      if (val is Map && val.containsKey('_seconds')) {
        return DateTime.fromMillisecondsSinceEpoch(val['_seconds'] * 1000);
      }
      return null;
    }

    return SpareServiceRequestModel(
      enquiryId: docId,
      customerName: toStr(map['CUSTOMER_NAME']),
      customerId: toStr(map['CUSTOMER_ID']),
      customerPhone: toStr(map['CUSTOMER_PHONE']),
      customerPhoneNumbers: map['CUSTOMER_PHONE_NUMBERS'] is List
          ? List<String>.from(map['CUSTOMER_PHONE_NUMBERS'])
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
      spareStatus: toStr(map['SPARE_STATUS']).isNotEmpty
          ? toStr(map['SPARE_STATUS'])
          : (map['SPARE_PARTS_LIST'] is List && (map['SPARE_PARTS_LIST'] as List).isNotEmpty
          ? toStr((map['SPARE_PARTS_LIST'] as List).first['SPARE_STATUS'])
          : ''),
      spareRequestedBy: toStr(map['SPARE_REQUESTED_BY']).isNotEmpty
          ? toStr(map['SPARE_REQUESTED_BY'])
          : (map['SPARE_PARTS_LIST'] is List && (map['SPARE_PARTS_LIST'] as List).isNotEmpty
          ? toStr((map['SPARE_PARTS_LIST'] as List).first['SPARE_REQUESTED_BY'])
          : ''),
      spareRequestedById: toStr(map['SPARE_REQUESTED_BY_ID']).isNotEmpty
          ? toStr(map['SPARE_REQUESTED_BY_ID'])
          : (map['SPARE_PARTS_LIST'] is List && (map['SPARE_PARTS_LIST'] as List).isNotEmpty
          ? toStr((map['SPARE_PARTS_LIST'] as List).first['SPARE_REQUESTED_BY_ID'])
          : ''),
      saleType: toStr(map['SALE_TYPE']),
      serialNumber: toStr(map['SERIAL_NUMBER']),
      servicePhoto: toStr(map['SERVICE_PHOTO']),
      serviceRequestId: toStr(map['SERVICE_REQUEST_ID']),
      image: toStr(map['image']),
      createdAt: toDate(map['CREATED_AT']),
      createdDate: toDate(map['CREATED_DATE']),
      spareRequestDate: toDate(map['SPARE_REQUEST_DATE']) ??
          (map['SPARE_PARTS_LIST'] is List && (map['SPARE_PARTS_LIST'] as List).isNotEmpty
              ? toDate((map['SPARE_PARTS_LIST'] as List).first['SPARE_REQUEST_DATE'])
              : null),
      createdDateMillis: map['CREATED_DATE_MILLIS'] ?? 0,
      serviceAmount: toStr(map['SERVICE_AMOUNT']), // Mapping Added
      amountDescription: toStr(map['AMOUNT_DESCRIPTION']), // Mapping Added
      sparePartsList: (map['SPARE_PARTS_LIST'] as List<dynamic>? ?? []) // ✅ ADD
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList(),
      customerCode: toStr(map['CUSTOMER_CODE']),
      buildingNumber: toStr(map['BUILDING_NUMBER'] ?? map['BUILDING_NO'] ?? ''),
      rejectedReason: toStr(map['REJECTED_REASON'] ?? map['SPARE_REJECTED_REASON']),
      rejectedBy: toStr(map['SPARE_REJECTED_BY'] ?? map['REJECTED_BY']),
      rejectedDate: toDate(map['SPARE_REJECTED_DATE'] ?? map['REJECTED_DATE']),
    );
  }
}
