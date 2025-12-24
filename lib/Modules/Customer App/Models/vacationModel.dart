import 'package:cloud_firestore/cloud_firestore.dart';

class VacationModel {
  final String vacationId;
  final DateTime? startDate;
  final DateTime? endDate;
  final DateTime? nextDeliveryDate;
  final DateTime? addedDate;
  final int vacationDays;
  // final String status;
  final String? remarks;

  VacationModel({
    required this.vacationId,
    required this.startDate,
    required this.endDate,
    required this.nextDeliveryDate,
    required this.addedDate,
    required this.vacationDays,
    // required this.status,
    required this.remarks,
  });

  factory VacationModel.fromMap(
      Map<String, dynamic> map, String docId) {
    return VacationModel(
      vacationId: docId,
      startDate: (map['VACATION_FROM'] as Timestamp?)?.toDate(),
      endDate: (map['VACATION_TO'] as Timestamp?)?.toDate(),
      nextDeliveryDate:
      (map['VACATION_NEXT_DELIVERY_DATE'] as Timestamp?)?.toDate(),
      addedDate: (map['CREATED_AT'] as Timestamp?)?.toDate(),
      vacationDays: map['VACATION_DAYS'] ?? 0,
      // status: map['STATUS'] ?? '',
      remarks: map['VACATION_REMARKS'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'VACATION_FROM': startDate != null ? Timestamp.fromDate(startDate!) : null,
      'VACATION_TO': endDate != null ? Timestamp.fromDate(endDate!) : null,
      'VACATION_NEXT_DELIVERY_DATE': nextDeliveryDate != null ? Timestamp.fromDate(nextDeliveryDate!) : null,
      // 'VACATION_DAYS': vacationDays,
      // 'STATUS': status,
      'VACATION_REMARKS': remarks,
      'CREATED_AT': addedDate != null ? Timestamp.fromDate(addedDate!) : FieldValue.serverTimestamp(),
    };
  }
}
