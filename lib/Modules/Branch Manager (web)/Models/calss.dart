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



class ExecutiveClassBm {
  final String staffId;
  final String staffName;
  final String staffNameLowercase;
  final String staffPhoneNumber;
  final String staffWhatsappNumber;
  final String staffEmiratesId;
  final String staffEmployeeId;
  final String staffJobRole;
  final String staffJobRoleId;
  final String staffRegion;
  final String staffRegionId;
  final String staffRegionUppercase;
  final List<String> staffRoute;
  final List<String> staffRouteId;
  final List<String> staffRouteLowercase;
  final String status;
  final String dailyClosing;
  final String closingStatus;
  final String activeCustomer;
  final String addedBy;
  final DateTime? addedTime;
  final DateTime? closingTime;
  final double staffLatitude;
  final double staffLongitude;
  final int creditLimit;

  ExecutiveClassBm({
    required this.staffId,
    required this.staffName,
    required this.staffNameLowercase,
    required this.staffPhoneNumber,
    required this.staffWhatsappNumber,
    required this.staffEmiratesId,
    required this.staffEmployeeId,
    required this.staffJobRole,
    required this.staffJobRoleId,
    required this.staffRegion,
    required this.staffRegionId,
    required this.staffRegionUppercase,
    required this.staffRoute,
    required this.staffRouteId,
    required this.staffRouteLowercase,
    required this.status,
    required this.dailyClosing,
    required this.closingStatus,
    required this.activeCustomer,
    required this.addedBy,
    this.addedTime,
    this.closingTime,
    required this.staffLatitude,
    required this.staffLongitude,
    required this.creditLimit,
  });

  factory ExecutiveClassBm.fromJson(Map<String, dynamic> json) {
    return ExecutiveClassBm(
      staffId: json['STAFF_ID'] ?? '',
      staffName: json['STAFF_NAME'] ?? '',
      staffNameLowercase: json['STAFF_NAME_LOWERCASE'] ?? '',
      staffPhoneNumber: json['STAFF_PHONE_NUMBER'] ?? '',
      staffWhatsappNumber: json['STAFF_WHATSAPP_NUMBER'] ?? '',
      staffEmiratesId: json['STAFF_EMIRATES_ID'] ?? '',
      staffEmployeeId: json['STAFF_EMPLOYEE_ID'] ?? '',
      staffJobRole: json['STAFF_JOB_ROLE'] ?? '',
      staffJobRoleId: json['STAFF_JOB_ROLE_ID'] ?? '',
      staffRegion: json['STAFF_REGION'] ?? '',
      staffRegionId: json['STAFF_REGION_ID'] ?? '',
      staffRegionUppercase: json['STAFF_REGION_UPPERCASE'] ?? '',
      staffRoute: List<String>.from(json['STAFF_ROUTE'] ?? []),
      staffRouteId: List<String>.from(json['STAFF_ROUTE_ID'] ?? []),
      staffRouteLowercase: List<String>.from(json['STAFF_ROUTE_LOWERCASE'] ?? []),
      status: json['STATUS'] ?? '',
      dailyClosing: json['DAILY_CLOSING'] ?? 'NO',
      closingStatus: json['CLOSING_STATUS'] ?? '',
      activeCustomer: json['ACTIVE_CUSTOMER'] ?? '',
      addedBy: json['ADDED_BY'] ?? '',
      addedTime: json['ADDED_TIME']?.toDate(),
      closingTime: json['CLOSING_TIME']?.toDate(),
      staffLatitude: (json['STAFF_LATITUDE'] ?? 0).toDouble(),
      staffLongitude: (json['STAFF_LONGITUDE'] ?? 0).toDouble(),
      creditLimit: json['CREDIT_LIMIT'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'STAFF_ID': staffId,
      'STAFF_NAME': staffName,
      'STAFF_NAME_LOWERCASE': staffNameLowercase,
      'STAFF_PHONE_NUMBER': staffPhoneNumber,
      'STAFF_WHATSAPP_NUMBER': staffWhatsappNumber,
      'STAFF_EMIRATES_ID': staffEmiratesId,
      'STAFF_EMPLOYEE_ID': staffEmployeeId,
      'STAFF_JOB_ROLE': staffJobRole,
      'STAFF_JOB_ROLE_ID': staffJobRoleId,
      'STAFF_REGION': staffRegion,
      'STAFF_REGION_ID': staffRegionId,
      'STAFF_REGION_UPPERCASE': staffRegionUppercase,
      'STAFF_ROUTE': staffRoute,
      'STAFF_ROUTE_ID': staffRouteId,
      'STAFF_ROUTE_LOWERCASE': staffRouteLowercase,
      'STATUS': status,
      'DAILY_CLOSING': dailyClosing,
      'CLOSING_STATUS': closingStatus,
      'ACTIVE_CUSTOMER': activeCustomer,
      'ADDED_BY': addedBy,
      'ADDED_TIME': addedTime,
      'CLOSING_TIME': closingTime,
      'STAFF_LATITUDE': staffLatitude,
      'STAFF_LONGITUDE': staffLongitude,
      'CREDIT_LIMIT': creditLimit,
    };
  }
}