import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class CancelDeliveryModel {
  String billId;
  String customerCategory;
  String buildingName;
  String buildingId;
  String customerName;
  String customerPhone;
  String customerId;
  String customerStatus;
  String route;
  String buildingNumber;
  String buildingLocation;
  String roomNumber;
  String floor;
  int dsrBottles;
  double customerPrice;
  String whatsappNumber;
  List<dynamic> serviceDay;
  String email;
  String location;
  String streetName;
  String mainRoad;
  String region;
  String landmark;
  String addedBy;
  String section;
  String cancelledReason;
  String responseStatus;
  String customerResponse;

  CancelDeliveryModel(
      this.billId,
      this.customerCategory,
      this.buildingName,
      this.buildingId,
      this.customerName,
      this.customerPhone,
      this.customerId,
      this.customerStatus,
      this.route,
      this.buildingNumber,
      this.buildingLocation,
      this.roomNumber,
      this.floor,
      this.dsrBottles,
      this.customerPrice,
      this.whatsappNumber,
      this.serviceDay,
      this.email,
      this.location,
      this.streetName,
      this.mainRoad,
      this.region,
      this.landmark,
      this.addedBy,
      this.section,
      this.cancelledReason,
      this.responseStatus,
      this.customerResponse,
      );


  factory CancelDeliveryModel.fromMap(Map<String, dynamic> map) {
    try {
      return CancelDeliveryModel(
        _parseString(map["BILL_ID"]),
        _parseString(map["CUSTOMER_CATEGORY"]),
        _parseString(map["BUILDING_NAME"]),
        _parseString(map["BUILDING_ID"]),
        _parseString(map["CUSTOMER_NAME"]),
        _parseString(map["CUSTOMER_PHONE"]),
        _parseString(map["CUSTOMER_ID"]),
        _parseString(map["CUSTOMER_STATUS"]),
        _parseString(map["ROUTE_NUMBER"]),
        _parseString(map["BUILDING_NUMBER"]),
        _parseString(map["BUILDING_LOCATION"]),
        _parseString(map["ROOM_NUMBER"]),
        _parseString(map["FLOOR"]),
        _parseInt(map["DSR_BOTTLES"]),
        _parseDouble(map["CUSTOMER_PRICE"]),
        _parseString(map["WHATSAPP_NUMBER"]),
        _parseList(map["DELIVERY_DAY"]),
        _parseString(map["EMAIL_ID"]),
        _parseString(map["LOCATION"]),
        _parseString(map["STREET_NAME"]),
        _parseString(map["MAIN_ROAD"]),
        _parseString(map["REGION"]),
        _parseString(map["LAND_MARK"]),
        _parseString(map["ADDED_BY_NAME"]),
        _parseString(map["SECTION"]),
        _parseString(map["REASON"]),
        _parseString(map["RESPONSE_STATUS"]),
        _parseString(map["CUSTOMER_RESPONSE"]),
      );
    } catch (e, st) {
      debugPrint('map["CUSTOMER_ID"]: ${map["CUSTOMER_ID"]}');
      debugPrint('CancelDeliveryModel.fromMap error: $e\n$st');

      // Return an empty/default instance
      return CancelDeliveryModel(
        '',   '', '', '', '', '', '', '', '', '', '', '', '',0, 0.0, '', [], '', '', '', '', '', '', '', '', '','', '',
      );
    }
  }


  static String _parseString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is int || value is double) return value.toString();
    return value.toString(); // Fallback for other types
  }

  static List<dynamic> _parseList(dynamic value) {
    if (value == null) return [];
    if (value is List) return value;
    if (value is String) {
      if (value.isEmpty) return [];
      return value.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    }
    return [value.toString()];
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

}
