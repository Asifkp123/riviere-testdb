import 'package:cloud_firestore/cloud_firestore.dart';

class RouteClassBm {
  String addedBy;
  Timestamp? addedDate;
  String closingStatus;
  Timestamp? closingTime;
  String dailyClosing;
  String regionId;
  String regionName;
  String routeDescription;
  String routeId;
  String routeNo;

  RouteClassBm({
    required this.addedBy,
    this.addedDate,
    required this.closingStatus,
    this.closingTime,
    required this.dailyClosing,
    required this.regionId,
    required this.regionName,
    required this.routeDescription,
    required this.routeId,
    required this.routeNo,
  });

  factory RouteClassBm.fromJson(Map<String, dynamic> json) {
    return RouteClassBm(
      addedBy: json['ADDED_BY'] ?? '',
      addedDate: json['ADDED_DATE'] as Timestamp?,
      closingStatus: json['CLOSING_STATUS'] ?? 'Pending',
      closingTime: json['CLOSING_TIME'] as Timestamp?,
      dailyClosing: json['DAILY_CLOSING'] ?? 'NO',
      regionId: json['REGION_ID'] ?? '',
      regionName: json['REGION_NAME'] ?? '',
      routeDescription: json['ROUTE_DESCRIPTION'] ?? '',
      routeId: json['ROUTE_ID'] ?? '',
      routeNo: json['ROUTE_NO'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ADDED_BY': addedBy,
      'ADDED_DATE': addedDate,
      'CLOSING_STATUS': closingStatus,
      'CLOSING_TIME': closingTime,
      'DAILY_CLOSING': dailyClosing,
      'REGION_ID': regionId,
      'REGION_NAME': regionName,
      'ROUTE_DESCRIPTION': routeDescription,
      'ROUTE_ID': routeId,
      'ROUTE_NO': routeNo,
    };
  }

}


class HeadCashierData {
  final String cashierId;
  final String cashierRegionId;
  final String cashierName;
  final String cashierPhone;
  final double totalCashReceived;
  final List<Map<String, dynamic>> transactions;

  HeadCashierData({
    required this.cashierId,
    required this.cashierRegionId,
    required this.cashierName,
    required this.cashierPhone,
    required this.totalCashReceived,
    required this.transactions,
  });

  @override
  String toString() {
    return 'CashierData(cashierId: $cashierId, cashierName: $cashierName, totalCashReceived: $totalCashReceived)';
  }
}