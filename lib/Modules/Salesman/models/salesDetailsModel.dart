import 'package:cloud_firestore/cloud_firestore.dart';

class CancelledModel {
  final String cancelReason;
  final String cancelType;
  final DateTime cancelDate;
  final String status;

  CancelledModel({
    required this.cancelReason,
    required this.cancelType,
    required this.cancelDate,
    required this.status,
  });

  factory CancelledModel.fromMap(Map<String, dynamic> data, String id) {
    return CancelledModel(
      cancelReason: data['REASON'] ?? 'Unknown',
      cancelType: data['CANCELLATION_TYPE'] ?? 'Unknown',
      cancelDate: (data['ADDED_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: data['STATUS'] ?? 'Pending',
    );
  }
}