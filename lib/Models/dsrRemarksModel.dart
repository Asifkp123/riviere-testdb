import 'package:cloud_firestore/cloud_firestore.dart';

class DsrRemarksModel {
  String id;
  String remarks;
  String cancelledUserType;
  String cancelledUser;
  String cancelledUserPhone;
  String cancelledUserDesignation;
  DateTime? cancelledDate;
  int cancelledDateMillis;

  DsrRemarksModel({
    required this.id,
    required this.remarks,
    required this.cancelledUserType,
    required this.cancelledUser,
    required this.cancelledUserPhone,
    required this.cancelledUserDesignation,
    this.cancelledDate,
    required this.cancelledDateMillis,
  });

  factory DsrRemarksModel.fromMap(String id, Map<dynamic, dynamic> map) {
    return DsrRemarksModel(
      id: id,
      remarks: map['REMARKS'] ?? '',
      cancelledUserType: map['CANCELLED_USER_TYPE'] ?? '',
      cancelledUser: map['CANCELLED_USER'] ?? '',
      cancelledUserPhone: map['CANCELLED_USER_PHONE'] ?? '',
      cancelledUserDesignation: map['CANCELLED_USER_DESIGNATION'] ?? '',
      cancelledDate: map['CANCELLED_DATE'] != null
          ? (map['CANCELLED_DATE'] as Timestamp).toDate()
          : null,
      cancelledDateMillis: map['CANCELLED_DATE_MILLIS'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'REMARKS': remarks,
      'CANCELLED_USER_TYPE': cancelledUserType,
      'CANCELLED_USER': cancelledUser,
      'CANCELLED_USER_PHONE': cancelledUserPhone,
      'CANCELLED_USER_DESIGNATION': cancelledUserDesignation,
      'CANCELLED_DATE': cancelledDate,
      'CANCELLED_DATE_MILLIS': cancelledDateMillis,
    };
  }
}
