import 'package:cloud_firestore/cloud_firestore.dart';

class ShiftedCustomerReportModel {
  int? serialNo;
  final String region;
  final String route;
  final DateTime dateTime;
  final String staff;
  final String salesExecutive;
  final String customerType;
  final String customerName;
  final String customerId;
  final String phoneNumber;
  final String serviceDay;
  final int dsrBottles;
  final String buildingName;
  final String floor;
  final String roomNumber;

  // shifted fields
  final String shiftedRegion;
  final String shiftedRoute;
  final String shiftedAddress;
  final String shiftedBuildingName;
  final String shiftedBuildingNumber;
  final String shiftedFloor;
  final String shiftedRoomNumber;

  ShiftedCustomerReportModel({
    required this.region,
    required this.route,
    required this.dateTime,
    required this.staff,
    required this.salesExecutive,
    required this.customerType,
    required this.customerName,
    required this.customerId,
    required this.phoneNumber,
    required this.serviceDay,
    required this.dsrBottles,
    required this.buildingName,
    required this.floor,
    required this.roomNumber,
    required this.shiftedRegion,
    required this.shiftedRoute,
    required this.shiftedAddress,
    required this.shiftedBuildingName,
    required this.shiftedBuildingNumber,
    required this.shiftedFloor,
    required this.shiftedRoomNumber,
    this.serialNo,
  });

  factory ShiftedCustomerReportModel.fromMap(Map<String, dynamic> map) {
    return ShiftedCustomerReportModel(
      region: _parseString(map["REGION"]),
      route: _parseString(map["ROUTE"]),
      dateTime: _parseDate(map["CREATED_AT"]),
      staff: _parseString(map["ADDED_ADMIN_TYPE"]),
      salesExecutive: _parseString(map["ADDED_BY_NAME"]),
      customerType: _parseString(map["CUSTOMER_CATEGORY"]),
      customerName: _parseString(map["CUSTOMER_NAME"]),
      customerId: _parseString(map["CUSTOMER_ID"]),
      phoneNumber: _parseString(map["CUSTOMER_PHONE"]),
      serviceDay: _parseString(map["DELIVERY_DAY"]),
      dsrBottles: _parseInt(map["DSR_BOTTLES"]),
      buildingName: _parseString(map["BUILDING_NAME"]),
      floor: _parseString(map["FLOOR"]),
      roomNumber: _parseString(map["ROOM_NUMBER"]),
      shiftedRegion: _parseString(map["SHIFTED_REGION"]),
      shiftedRoute: _parseString(map["SHIFTED_ROUTE"]),
      shiftedAddress: _parseString(map["SHIFTING_LOCATION"]),
      shiftedBuildingName: _parseString(map["SHIFTED_BUILDING_NAME"]),
      shiftedBuildingNumber: _parseString(map["SHIFTED_BUILDING_NUMBER"]),
      shiftedFloor: _parseString(map["SHIFTED_FLOOR"]),
      shiftedRoomNumber: _parseString(map["SHIFTED_ROOM_NUMBER"]),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "REGION": region,
      "ROUTE": route,
      "CREATED_AT": dateTime,
      "ADDED_ADMIN_TYPE": staff,
      "ADDED_BY_NAME": salesExecutive,
      "CUSTOMER_CATEGORY": customerType,
      "CUSTOMER_NAME": customerName,
      "CUSTOMER_ID": customerId,
      "CUSTOMER_PHONE": phoneNumber,
      "DELIVERY_DAY": serviceDay,
      "DSR_BOTTLES": dsrBottles,
      "BUILDING_NAME": buildingName,
      "FLOOR": floor,
      "ROOM_NUMBER": roomNumber,
      "SHIFTED_REGION": shiftedRegion,
      "SHIFTED_ROUTE": shiftedRoute,
      "SHIFTING_LOCATION": shiftedAddress,
      "SHIFTED_BUILDING_NAME": shiftedBuildingName,
      "SHIFTED_BUILDING_NUMBER": shiftedBuildingNumber,
      "SHIFTED_FLOOR": shiftedFloor,
      "SHIFTED_ROOM_NUMBER": shiftedRoomNumber,
    };
  }

  static String _parseString(dynamic value) =>
      value == null ? '-' : value.toString();

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static dynamic _parseDate(dynamic value) {
    if (value == null || (value is String && value.isEmpty)) return "-";

    if (value is Timestamp) return value.toDate();

    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);

    if (value is String) {
      final parsedInt = int.tryParse(value);
      final parsedDate = DateTime.tryParse(value);
      if (parsedDate != null) return parsedDate;
      if (parsedInt != null) return DateTime.fromMillisecondsSinceEpoch(parsedInt);
      return "-";
    }

    return "-";
  }

}

