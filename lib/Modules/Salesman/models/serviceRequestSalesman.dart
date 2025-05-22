import 'package:cloud_firestore/cloud_firestore.dart';

class ServiceRequestSalesMan {
  final String serviceRequestId;
  final String customerId;
  final String requestStatus;
  final Timestamp createdDate;
  final Timestamp pickedupDate;
  final int createdDateMillis;
  final String complaintTitle;
  final String complaintDetails;
  final String servicePhoto;
  final String customerName;
  final String customerPhone;
  final String customerType;
  final String buildingname;
  final String buildingno;
  final String routeno;
  final String floorno;

  ServiceRequestSalesMan({
    required this.serviceRequestId,
    required this.customerId,
    required this.requestStatus,
    required this.createdDate,
    required this.pickedupDate,
    required this.createdDateMillis,
    required this.complaintTitle,
    required this.complaintDetails,
    required this.servicePhoto,
    required this.customerName,
    required this.customerPhone,
    required this.customerType,
    required this.buildingname,
    required this.buildingno,
    required this.routeno,
    required this.floorno,
  });

  // Factory method to create a ServiceRequest from Firestore document
  factory ServiceRequestSalesMan.fromFirestore(Map<String, dynamic> data) {
    return ServiceRequestSalesMan(
      serviceRequestId: data['SERVICE_REQUEST_ID'] ?? '',
      customerId: data['CUSTOMER_ID'] ?? '',
      requestStatus: data['REQUEST_STATUS'] ?? '',
      createdDate: data['CREATED_DATE'] ?? Timestamp.now(),
      pickedupDate: data['PICKED_UP_TIMESTAMP'] ?? Timestamp.now(),
      createdDateMillis: data['CREATED_DATE_MILLIS'] ?? 0,
      complaintTitle: data['COMPLAINT_TITLE'] ?? '',
      complaintDetails: data['COMPLAINT_DETAILS'] ?? '',
      servicePhoto: data['SERVICE_PHOTO'] ?? '',
      customerName: data['CUSTOMER_NAME'] ?? '',
      customerPhone: data['CUSTOMER_PHONE'] ?? '',
      customerType: data['CUSTOMER_TYPE'] ?? '',
      buildingname: data['BUILDING_NAME'] ?? '',
      buildingno: data['ROOM_NUMBER'] ?? '',
      routeno: data['ROUTE'] ?? '',
      floorno: data['FLOOR'] ?? '',
    );
  }

  // Convert ServiceRequest to Map (optional, for saving back to Firestore)
  Map<String, dynamic> toMap() {
    return {
      'SERVICE_REQUEST_ID': serviceRequestId,
      'CUSTOMER_ID': customerId,
      'REQUEST_STATUS': requestStatus,
      'CREATED_DATE': createdDate,
      'PICKED_UP_TIMESTAMP': pickedupDate,
      'CREATED_DATE_MILLIS': createdDateMillis,
      'COMPLAINT_TITLE': complaintTitle,
      'COMPLAINT_DETAILS': complaintDetails,
      'SERVICE_PHOTO': servicePhoto,
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_PHONE': customerPhone,
      'CUSTOMER_TYPE': customerType,
      'BUILDING_NAME': buildingname,
      'ROOM_NUMBER': buildingno,
      'ROUTE': routeno,
      'FLOOR': floorno,
    };
  }
}