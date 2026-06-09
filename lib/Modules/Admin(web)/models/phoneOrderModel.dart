import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class PhoneOrderModelAdmin {
  int serialNo;
  String phoneOrderId;
  String customerId;
  String customerName;
  String customerPhone;
  String customerCategory;
  String phoneOrderStatus;
  String region;
  String regionId;
  String buildingName;
  String buildingNumber;
  // String buildingId;
  String roomNumber;
  String route;
  String floor;
  String deliveryTime;
  String customerStatus;
  String dndStatus;
  DateTime orderByDate;
  int fiveGallonBottle;
  double customerPrice;
  String cancelReason;
  String cancelType;
  DateTime dateTime;
  // String customerWhatsapp;
  String customerLocation;
  String customerStreet;
  // String customerEmail;
  String customerMainRoad;
  String addedBy;
  // String customerLat;
  // String customerLong;
  String orderByName;
  String orderByDesignation;
  int dsr;
  String acknowledgedBy;
  String acknowledgedAt;
  String rejectedBy;
  String rejectedAt;
  String acknowledgedStaffName;
  String rejectedStaffName;
  String acknowledgmentStatus;
  String customerCode;

  PhoneOrderModelAdmin(
    this.serialNo,
    this.phoneOrderId,
    this.customerId,
    this.customerName,
    this.customerCategory,
    this.customerPhone,
    this.phoneOrderStatus,
    this.region,
    this.regionId,
    this.buildingName,
    this.buildingNumber,
    // this.buildingId,
    this.roomNumber,
    this.route,
    this.floor,
    this.deliveryTime,
    this.customerStatus,
    this.dndStatus,
    this.orderByDate,
    this.fiveGallonBottle,
    this.customerPrice,
    this.cancelReason,
    this.cancelType,
    this.dateTime,
    // this.customerWhatsapp,
    this.customerLocation,
    this.customerStreet,
    // this.customerEmail,
    this.customerMainRoad,
    this.addedBy,
    // this.customerLat,
    // this.customerLong,
    this.orderByName,
    this.orderByDesignation,
    this.dsr,
    this.acknowledgedBy,
    this.acknowledgedAt,
    this.rejectedBy,
    this.rejectedAt,
    this.acknowledgedStaffName,
    this.rejectedStaffName,
    this.acknowledgmentStatus,
    this.customerCode,
  );

  /// ✅ From Firestore Map → Model
  factory PhoneOrderModelAdmin.fromMap(Map<String, dynamic> map,
      {int serialNo = 0}) {
    try {
      final DateTime orderDate = _parseDate(map['ORDER_BY_DATE']);
      final DateTime dateTime = _parseDate(map['ADDED_DATE']);
      final double customerPrice = _parseDouble(map['CUSTOMER_PRICE']);

      return PhoneOrderModelAdmin(
        serialNo,
        map["PHONE_ORDER_ID"] ?? "",
        map["CUSTOMER_ID"] ?? "",
        map["CUSTOMER_NAME"] ?? "",
        map["CUSTOMER_CATEGORY"] ?? "",
        map["CUSTOMER_PHONE"] ?? "",
        map["PHONE_ORDER_STATUS"] ?? "",
        map["REGION"] ?? "",
        map["REGION_ID"] ?? "",
        map["BUILDING_NAME"] ?? "",
        map["BUILDING_NUMBER"] ?? "",
        // map["BUILDING_ID"] ?? "",
        map["ROOM_NUMBER"] ?? "",
        map["ROUTE_NUMBER"] ?? "",
        map["FLOOR"] ?? "",
        map["DELIVERY_TIME"] ?? "",
        map["CUSTOMER_STATUS"] ?? "",
        map["DND_STATUS"] ?? "",
        orderDate,
        map['FIVE_GALLON_BOTTLE'] ?? 0,
        customerPrice,
        map["REASON"] ?? '',
        map["CANCELLATION_TYPE"] ?? '',
        dateTime,
        // map["WHATSAPP"] ?? '',
        map["LOCATION"] ?? '',
        map["STREET_NAME"] ?? '',
        // map["EMAIL"] ?? '',
        map["MAIN_ROAD"] ?? '',
        map["ADDED_BY_NAME"] ?? '',
        // map["LATITUDE"]?.toString() ?? '',
        // map["LONGITUDE"]?.toString() ?? '',
        map["ORDER_BY_NAME"]?.toString() ?? '',
        map["ORDER_BY_DESIGNATION"]?.toString() ?? '',
        map["DSR_BOTTLE"] ?? 0,
        map["ACKNOWLEDGED_BY"] ?? '',
        _parseString(map["ACKNOWLEDGED_AT"]),
        map["REJECTED_BY"] ?? '',
        _parseString(map["REJECTED_AT"]),
        map["ACKNOWLEDGED_STAFF_NAME"] ?? '',
        map["REJECTED_STAFF_NAME"] ?? '',
        map["ACKNOWLEDGMENT_STATUS"] ?? '',
        map["CUSTOMER_CODE"] ?? '',
      );
    } catch (e, st) {
      debugPrint('Error parsing PhoneOrderModelAdmin: $e\n$st');
      return PhoneOrderModelAdmin(
          0,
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
          '',
          '',
          '',
          '',
          '',
          '',
          DateTime.now(),
          0,
          0.0,
          '',
          '',
          DateTime.now(),
          '',
          '',
          '',
          '',
          '',
          '',
          0,
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          '');
    }
  }

  /// ✅ To Map (Model → Firestore)
  Map<String, dynamic> toMap() {
    return {
      "PHONE_ORDER_ID": phoneOrderId,
      "CUSTOMER_ID": customerId,
      "CUSTOMER_NAME": customerName,
      "CUSTOMER_CATEGORY": customerCategory,
      "CUSTOMER_PHONE": customerPhone,
      "PHONE_ORDER_STATUS": phoneOrderStatus,
      "REGION": region,
      "REGION_ID": regionId,
      "BUILDING_NAME": buildingName,
      "BUILDING_NUMBER": buildingNumber,
      // "BUILDING_ID": buildingId,
      "ROOM_NUMBER": roomNumber,
      "ROUTE_NUMBER": route,
      "FLOOR": floor,
      "DELIVERY_TIME": deliveryTime,
      "CUSTOMER_STATUS": customerStatus,
      "DND_STATUS": dndStatus,
      "ORDER_BY_DATE": Timestamp.fromDate(orderByDate),
      "FIVE_GALLON_BOTTLE": fiveGallonBottle,
      "CUSTOMER_PRICE": customerPrice,
      "REASON": cancelReason,
      "CANCELLATION_TYPE": cancelType,
      "ADDED_DATE": Timestamp.fromDate(dateTime),
      // "WHATSAPP": customerWhatsapp,
      "LOCATION": customerLocation,
      "STREET_NAME": customerStreet,
      // "EMAIL": customerEmail,
      "MAIN_ROAD": customerMainRoad,
      "ADDED_BY_NAME": addedBy,
      // "LATITUDE": customerLat,
      // "LONGITUDE": customerLong,
      "ORDER_BY_NAME": orderByName,
      "ORDER_BY_DESIGNATION": orderByDesignation,
      "DSR_BOTTLE": dsr,
      "ACKNOWLEDGED_BY": acknowledgedBy,
      "ACKNOWLEDGED_AT": acknowledgedAt,
      "REJECTED_BY": rejectedBy,
      "REJECTED_AT": rejectedAt,
      "ACKNOWLEDGED_STAFF_NAME": acknowledgedStaffName,
      "REJECTED_STAFF_NAME": rejectedStaffName,
      "ACKNOWLEDGMENT_STATUS": acknowledgmentStatus,
      "CUSTOMER_CODE": customerCode,
    };
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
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
}

String _parseString(dynamic value) {
  if (value == null) return '';
  if (value is Timestamp) return value.toDate().toIso8601String();
  return value.toString();
}

class FOCCModelAdmin {
  final String? id;
  final String? addedByName;
  final String? addedByPhone;
  final int? numberOfBottles;
  final String? region;
  final String? regionId;
  final String? remarks;
  final DateTime? requestDate;
  final String? routeNumber;
  final String? customerId;
  final String? status;
  final String? buildingName;
  final String? roomNumber;
  final String? customerName;
  final String? customerPhone;
  final String? price;
  final String? floorNumber;
  final String? customerCategory;
  final String? buildingNumber;
  final String? customerLat;
  final String? customerLong;
  final String? focStatus;
  final int? requestDateMilli;
  FOCCModelAdmin({
    this.id,
    this.addedByName,
    this.addedByPhone,
    this.numberOfBottles,
    this.region,
    this.regionId,
    this.remarks,
    this.requestDate,
    this.routeNumber,
    this.customerId,
    this.status,
    this.buildingName,
    this.roomNumber,
    this.customerName,
    this.customerPhone,
    this.price,
    this.floorNumber,
    this.customerCategory,
    this.buildingNumber,
    this.customerLat,
    this.customerLong,
    this.focStatus,
    this.requestDateMilli,
  });

  factory FOCCModelAdmin.fromData({
    required String id,
    required Map<String, dynamic> focData,
    required Map<String, dynamic>? enquiryData,
  }) {
    return FOCCModelAdmin(
      id: id,
      addedByName: focData['ADDED_BY_NAME'] as String?,
      addedByPhone: focData['ADDED_BY_PHONE'] as String?,
      numberOfBottles: focData['NUMBER_OF_BOTTLES'] is int
          ? focData['NUMBER_OF_BOTTLES'] as int?
          : (focData['NUMBER_OF_BOTTLES'] as num?)?.toInt(),
      region: focData['REGION'] as String?,
      regionId: focData['REGION_ID'] as String?,
      remarks: focData['REMARKS'] as String?,
      requestDate: (focData['REQUEST_DATE'] is Timestamp)
          ? (focData['REQUEST_DATE'] as Timestamp).toDate()
          : null,
      routeNumber: focData['ROUTE_NUMBER'] as String?,
      customerId: focData['CUSTOMER_ID'] as String?,
      status: focData['STATUS'] as String?,
      buildingName: enquiryData?['BUILDING_NAME'] as String?,
      roomNumber: enquiryData?['ROOM_NUMBER'] as String?,
      customerName: enquiryData?['CUSTOMER_NAME'] as String?,
      customerPhone: enquiryData?['WHATSAPP_NUMBER'] as String?,
      price: enquiryData?['CUSTOMER_PRICE']?.toString(),
      floorNumber: enquiryData?['FLOOR']?.toString(),
      customerCategory: enquiryData?['CUSTOMER_CATEGORY']?.toString(),
      buildingNumber: enquiryData?['BUILDING_NUMBER']?.toString(),
      customerLat: enquiryData?['LATITUDE']?.toString(),
      customerLong: enquiryData?['LONGITUDE']?.toString(),
      focStatus: enquiryData?['STATUS']?.toString(),
      requestDateMilli: enquiryData?['REQUEST_DATE_MILLI'] ?? 0,
    );
  }

  String? get formattedRequestDate {
    if (requestDate == null) return null;
    return '${requestDate!.day.toString().padLeft(2, '0')}/'
        '${requestDate!.month.toString().padLeft(2, '0')}/'
        '${requestDate!.year}';
  }
}
