import 'package:cloud_firestore/cloud_firestore.dart';

class ServiceRequestSalesMan {
  final String serviceRequestId;
  final String customerId;
  final String requestStatus;
  final Timestamp createdDate;
  final Timestamp pickedupDate;
  final Timestamp serviceDate;
  final Timestamp returnDate;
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
  final String addedByName;

  ServiceRequestSalesMan({
    required this.serviceRequestId,
    required this.customerId,
    required this.requestStatus,
    required this.createdDate,
    required this.pickedupDate,
    required this.serviceDate,
    required this.returnDate,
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
    required this.addedByName,
  });

  // Factory method to create a ServiceRequest from Firestore document
  factory ServiceRequestSalesMan.fromFirestore(Map<String, dynamic> data) {
    return ServiceRequestSalesMan(
      serviceRequestId: data['SERVICE_REQUEST_ID'] ?? '',
      customerId: data['CUSTOMER_ID'] ?? '',
      requestStatus: data['REQUEST_STATUS'] ?? '',
      createdDate: data['CREATED_DATE'] ?? Timestamp.now(),
      pickedupDate: data['PICKED_UP_TIMESTAMP'] ?? Timestamp.now(),
      serviceDate: data['ESTIMATED_SERVICE_TIME'] ?? Timestamp.now(),
      returnDate: data['ESTIMATED_RETURN_TIME'] ?? Timestamp.now(),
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
      addedByName: data['ADDED_ADMIN_NAME'] ?? '',
    );
  }

  // Convert ServiceRequest to Map (optional, for saving back to Firestore)
  Map<String, dynamic> toMap() {
    return {
      'SERVICE_REQUEST_ID': serviceRequestId,
      'CUSTOMER_ID': customerId,
      'REQUEST_STATUS': requestStatus,
      'CREATED_DATE': createdDate,
      'ESTIMATED_SERVICE_TIME': serviceDate,
      'ESTIMATED_RETURN_TIME': returnDate,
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
      'ADDED_ADMIN_NAME': addedByName,
    };
  }
}




class ServiceReport {
  final String sl;
  final String serialNumber;
  final String complaint;
  final String complaintBrief;
  final String customer;
  final String customerId;
  final String region;
  final String route;
  final String salesman;
  final String initiationDate;
  final String servicedDate;
  final String returnedDate;

  ServiceReport({
    required this.sl,
    required this.serialNumber,
    required this.complaint,
    required this.complaintBrief,
    required this.customer,
    required this.customerId,
    required this.region,
    required this.route,
    required this.salesman,
    required this.initiationDate,
    required this.servicedDate,
    required this.returnedDate,
  });

  // Factory method to create a ServiceReport from Firestore data
  factory ServiceReport.fromJson(Map<String, dynamic> json) {
    return ServiceReport(
      sl: json['sl'] ?? '',
      serialNumber: json['serialNumber'] ?? '',
      complaint: json['complaint'] ?? '',
      complaintBrief: json['complaintBrief'] ?? '',
      customer: json['customer'] ?? '',
      customerId: json['customerId'] ?? '',
      region: json['region'] ?? '',
      route: json['route'] ?? '',
      salesman: json['salesman'] ?? '',
      initiationDate: json['initiationDate'] ?? '',
      servicedDate: json['servicedDate'] ?? '',
      returnedDate: json['returnedDate'] ?? '',
    );
  }
}