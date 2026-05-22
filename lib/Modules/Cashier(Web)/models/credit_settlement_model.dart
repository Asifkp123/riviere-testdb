import 'package:cloud_firestore/cloud_firestore.dart';

class CreditSettlementModel {
  final String id;
  final String salesmanId;
  final DateTime settlementDate;
  final double totalCredit;
  final double receivedAmount;
  final double pendingAmount;
  final DateTime addedByDate;
  final String addedByName;
  final String employeeId;
  final String cashierId;
  final String cashierPhone;
  final String region;
  final String regionId;
  final String salesmanName;
  final String salesmanRoute;
  final String staffType;
  double excessAmount;
  CreditSettlementModel({
    required this.id,
    required this.salesmanId,
    required this.settlementDate,
    required this.totalCredit,
    required this.receivedAmount,
    required this.pendingAmount,
    required this.addedByDate,
    required this.addedByName,
    required this.employeeId,
    required this.cashierId,
    required this.cashierPhone,
    required this.region,
    required this.regionId,
    required this.salesmanName,
    required this.salesmanRoute,
    required this.staffType,
    required this.excessAmount,
  });

  factory CreditSettlementModel.fromJson(Map<String, dynamic> json, String id) {
    return CreditSettlementModel(
      id: id,
      salesmanId: json['STAFF_ID'] ?? '',
      settlementDate: (json['SETTLEMENT_DATE']),
      totalCredit: (json['TOTAL_CREDIT'] ?? 0.0).toDouble(),
      receivedAmount: (json['RECEIVED_AMOUNT'] ?? 0.0).toDouble(),
      pendingAmount: (json['PENDING_AMOUNT'] ?? 0.0).toDouble(),
      addedByDate: (json['ADDED_BY_DATE']),
      addedByName: json['ADDED_BY_NAME'] ?? '',
      employeeId: json['EMPLOYEE_ID'] ?? '',
      cashierId: json['CASHIER_ID'] ?? '',
      cashierPhone: json['CASHIER_PHONE'] ?? '',
      region: json['REGION'] ?? '',
      regionId: json['REGION_ID'] ?? '',
      salesmanName: json['STAFF_NAME'] ?? '',
      salesmanRoute: json['STAFF_ROUTE'] ?? '',
      staffType: json['STAFF_JOB_ROLE'] ?? '',
      excessAmount: (json['EXCESS_AMOUNT'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'STAFF_ID': salesmanId,
      'SETTLEMENT_DATE': settlementDate,
      'TOTAL_CREDIT': totalCredit,
      'RECEIVED_AMOUNT': receivedAmount,
      'PENDING_AMOUNT': pendingAmount,
      'ADDED_BY_DATE': addedByDate,
      'ADDED_BY_NAME': addedByName,
      'EMPLOYEE_ID': employeeId,
      'CASHIER_ID': cashierId,
      'CASHIER_PHONE': cashierPhone,
      'REGION': region,
      'REGION_ID': regionId,
      'STAFF_NAME': salesmanName,
      'STAFF_ROUTE': salesmanRoute,
      'TYPE': 'SETTLED',
      'STAFF_JOB_ROLE': staffType,
      'EXCESS_AMOUNT': excessAmount,

    };
  }
}
