import 'package:cloud_firestore/cloud_firestore.dart';

class RouteSettlement {
  final String routeNo;
  final String salesmanName;
  final String regionName;
  final double creditAmount;
  final double cashReceived;
  final String cashierName;
  DateTime addedDate;

  RouteSettlement({
    required this.routeNo,
    required this.salesmanName,
    required this.regionName,
    required this.creditAmount,
    required this.cashReceived,
    required this.cashierName,
    required this.addedDate,
  });
  double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is int) return value.toDouble();
    if (value is double) return value;
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  factory RouteSettlement.fromMap(Map<String, dynamic> map) {
    return RouteSettlement(
      routeNo: map['ROUTE_NO'] ?? '',
      salesmanName: map['STAFF_NAME'] ?? '',
      regionName: map['REGION_NAME'] ?? '',
      creditAmount: (map['PENDING_AMOUNT'] ?? 0).toDouble(),
      cashReceived: (map['CASH_RECEIVED'] ?? 0).toDouble(),
      cashierName: map['CASHIER'] ?? '',
      addedDate: (map['ADDED_DATE'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'ROUTE_NO': routeNo,
      'STAFF_NAME': salesmanName,
      'REGION_NAME': regionName,
      'ADDED_DATE': addedDate,
    };
  }
}
