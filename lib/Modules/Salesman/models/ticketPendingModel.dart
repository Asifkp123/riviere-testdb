import 'package:cloud_firestore/cloud_firestore.dart';

class TicketModelSm {
  final String docId;
  final String assignedRoute;
  final String buildingName;
  final String calledStatus;
  final String callType;
  final String callTypeStatus;
  final Timestamp createdAt;
  final String customerCategory;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String mainIssue;
  final String region;
  final String regionId;
  final String roomNumber;
  final String floor;
  final String routeNumber;
  final String subIssue;
  final String subDetailsIssue;
  final int dsrBottles;
  final double customerPrice;
  final String buildingNumber;
  final String complaintBrief;
  final String enquiryId;

  TicketModelSm({
    required this.docId,
    required this.assignedRoute,
    required this.buildingName,
    required this.calledStatus,
    required this.callType,
    required this.callTypeStatus,
    required this.createdAt,
    required this.customerCategory,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.mainIssue,
    required this.region,
    required this.regionId,
    required this.roomNumber,
    required this.floor,
    required this.routeNumber,
    required this.subIssue,
    required this.subDetailsIssue,
    required this.dsrBottles,
    required this.customerPrice,
    required this.buildingNumber,
    required this.complaintBrief,
    required this.enquiryId,
  });

  factory TicketModelSm.fromMap(Map<String, dynamic> map,String docId) {
    return TicketModelSm(
      docId:docId,
      assignedRoute: map['ASSIGNED_ROUTE'] ?? '',
      buildingName: map['BUILDING_NAME'] ?? '',
      calledStatus: map['CALLED_STATUS'] ?? '',
      callType: map['CALL_TYPE'] ?? '',
      callTypeStatus: map['CALL_TYPE_STATUS'] ?? '',
      createdAt: map['CREATED_AT'] ?? Timestamp.now(),
      customerCategory: map['CUSTOMER_CATEGORY'] ?? '',
      customerId: map['CUSTOMER_ID'] ?? '',
      customerName: map['CUSTOMER_NAME'] ?? '',
      customerPhone: map['CUSTOMER_PHONE'] ?? '',
      mainIssue: map['MAIN_ISSUE'] ?? '',
      region: map['REGION'] ?? '',
      regionId: map['REGION_ID'] ?? '',
      roomNumber: map['ROOM_NUMBER'] ?? '',
      floor: map['FLOOR'] ?? '',
      routeNumber: map['ROUTE_NUMBER'] ?? '',
      subIssue: map['SUB_ISSUE'] ?? '',
      subDetailsIssue: map['SUB_DETAILS_ISSUE'] ?? '',
      dsrBottles: map['DSR_BOTTLES'] ??0,
      customerPrice: (map['DSR_BOTTLES'] ??0).toDouble(),
      buildingNumber: map['BUILDING_NUMBER'] ?? '',
      complaintBrief: map['COMPLAINT_BRIEF'] ?? '', enquiryId:map['ENQUIRY_ID'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'DOC_ID': docId,
      'ASSIGNED_ROUTE': assignedRoute,
      'BUILDING_NAME': buildingName,
      'CALLED_STATUS': calledStatus,
      'CALL_TYPE': callType,
      'CALL_TYPE_STATUS': callTypeStatus,
      'CREATED_AT': createdAt,
      'CUSTOMER_CATEGORY': customerCategory,
      'CUSTOMER_ID': customerId,
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_PHONE': customerPhone,
      'MAIN_ISSUE': mainIssue,
      'REGION': region,
      'REGION_ID': regionId,
      'ROOM_NUMBER': roomNumber,
      'FLOOR': floor,
      'ROUTE_NUMBER': routeNumber,
      'SUB_ISSUE': subIssue,
      'SUB_DETAILS_ISSUE': subDetailsIssue,
      'ENQUIRY_ID': enquiryId,
    };
  }
}
