import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerComplaintModelForCA {
  final String complaintId;
  final String complaintType;
  final String callTypeStatus;
  final String customerName;
  final String complaintDetails;
  final DateTime addedDate;
  final String imageUrl;

  CustomerComplaintModelForCA({
    required this.complaintId,
    required this.complaintType,
    required this.callTypeStatus,
    required this.customerName,
    required this.complaintDetails,
    required this.addedDate,
    required this.imageUrl,
  });

  factory CustomerComplaintModelForCA.fromMap(Map<String, dynamic> map) {
    return CustomerComplaintModelForCA(
      complaintId: map['COMPLAINT_ID'] ?? '',
      complaintType: map['COMPLAINT_TYPES'] ?? '',
      callTypeStatus: map['CALL_TYPE_STATUS'] ?? '',
      customerName: map['CUSTOMER_NAME'] ?? '',
      complaintDetails: map['COMPLAINT_DETAILS'] ?? '',
      addedDate: _parseDate(map['ADDED_DATE']),
      imageUrl: map['COMPLAINT_IMAGE'] ?? '',
    );
  }

  static DateTime _parseDate(dynamic value) {
    if (value is Timestamp) {
      return value.toDate();
    } else if (value is DateTime) {
      return value;
    } else {
      return DateTime.now();
    }
  }
}

