
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class VacationCustomerReportModel {
  int? serialNo;
  String docId;
  String customerCategory;
  String buildingName;
  String customerName;
  String customerPhone;
  String customerId;
  String route;
  String vacationStatus;
  String roomNumber;
  String floor;
  DateTime vacationFrom;
  DateTime vacationTo;
  String whatsappNumber;
  List<dynamic> serviceDay;
  String addedType;
  String region;

  VacationCustomerReportModel(
      this.docId,
      this.customerCategory,
      this.buildingName,
      this.customerName,
      this.customerPhone,
      this.customerId,
      this.route,
      this.vacationStatus,
      this.roomNumber,
      this.floor,
      this.vacationFrom,
      this.vacationTo,
      this.whatsappNumber,
      this.serviceDay,
      this.addedType,
      this.region, {
        this.serialNo,
      });

  factory VacationCustomerReportModel.fromMap(Map<String, dynamic> map) {
    try {
      return VacationCustomerReportModel(
        _parseString(map["DOC_ID"]),
        _parseString(map["CUSTOMER_CATEGORY"]),
        _parseString(map["BUILDING_NAME"]),
        _parseString(map["CUSTOMER_NAME"]),
        _parseString(map["CUSTOMER_PHONE"]),
        _parseString(map["CUSTOMER_ID"]),
        _parseString(map["ROUTE_NUMBER"]),
        _parseString(map["VACATION_STATUS"]),
        _parseString(map["ROOM_NUMBER"]),
        _parseString(map["FLOOR"]),
        _parseDate(map["VACATION_FROM"]),
        _parseDate(map["VACATION_TO"]),
        _parseString(map["WHATSAPP_NUMBER"]),
        _parseList(map["DELIVERY_DAY"]),
        _parseString(map["ADDED_TYPE"]),
        _parseString(map["REGION"]),
        serialNo: _parseInt(map["SERIAL_NO"]),
      );
    } catch (e, st) {
      debugPrint('CustomerReportModel.fromMap error: $e\n$st');
      return VacationCustomerReportModel(
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        DateTime.now(),
        DateTime.now(),
        '',
        [],
        '',
        '',
        serialNo: 0,
      );
    }
  }

  Map<String, dynamic> toMap() {
    return {
      "DOC_ID": docId,
      "CUSTOMER_CATEGORY": customerCategory,
      "BUILDING_NAME": buildingName,
      "CUSTOMER_NAME": customerName,
      "CUSTOMER_PHONE": customerPhone,
      "CUSTOMER_ID": customerId,
      "ROUTE": route,
      "VACATION_STATUS": vacationStatus,
      "ROOM_NUMBER": roomNumber,
      "FLOOR": floor,
      "VACATION_FROM": vacationFrom,
      "VACATION_TO": vacationTo,
      "WHATSAPP_NUMBER": whatsappNumber,
      "DELIVERY_DAY": serviceDay,
      "ADDED_TYPE": addedType,
      "REGION": region,
      "SERIAL_NO": serialNo,
    };
  }

  // helpers
  static List<dynamic> _parseList(dynamic value) {
    if (value == null) return [];
    if (value is List) return value;
    if (value is String) {
      return value.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    }
    return [];
  }

  static String _parseString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    return value.toString();
  }

  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is Timestamp) return value.toDate();
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    if (value is String) {
      return DateTime.tryParse(value) ??
          DateTime.fromMillisecondsSinceEpoch(int.tryParse(value) ?? 0);
    }
    return DateTime.now();
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}
