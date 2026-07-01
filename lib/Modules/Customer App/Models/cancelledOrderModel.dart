import 'package:cloud_firestore/cloud_firestore.dart';

class CancelledOrderModel {
  final String billId;
  final String status;
  final DateTime cancelledDate;
  final String reason;
  final String customerId;
  final String customerName;
  final String cancelledBy;

  CancelledOrderModel({
    required this.billId,
    required this.status,
    required this.cancelledDate,
    required this.reason,
    required this.customerId,
    required this.customerName,
    required this.cancelledBy,
  });

  factory CancelledOrderModel.fromMap(Map<String, dynamic> map) {
    return CancelledOrderModel(
      billId: map['BILL_ID'] ?? '',
      status: map['STATUS'] ?? '',
      cancelledDate: _parseDate(map['DATE']),
      reason: map['REASON'] ?? '',
      customerId: map['CUSTOMER_ID'] ?? '',
      customerName: map['CUSTOMER_NAME'] ?? '',
      cancelledBy: map['CANCELLED_BY_NAME'] ?? '',
    );
  }

  static DateTime _parseDate(dynamic value) {
    if (value is Timestamp) {
      return value.toDate();
    } else if (value is DateTime) {
      return value;
    } else if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    } else {
      return DateTime.now();
    }
  }
}
