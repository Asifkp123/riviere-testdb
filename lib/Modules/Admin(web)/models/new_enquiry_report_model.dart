import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class NewEnquiryReportModel {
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
  final List<dynamic> serviceDay;
  final int dsrBottles;
  final int foc;
  final int mFoc;
  final String address;
  final String buildingName;
  final String buildingNumber;
  final String floor;
  final String roomNumber;
  final String location;
  final String enquiryStatus;
  final String oneTimeCustomer;
  final String petBottleCustomer;
  final int petBottleFoc;

  NewEnquiryReportModel({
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
    required this.foc,
    required this.mFoc,
    required this.address,
    required this.buildingName,
    required this.buildingNumber,
    required this.floor,
    required this.roomNumber,
    this.serialNo,
    required this.location,
    this.enquiryStatus = '',
    this.oneTimeCustomer = 'No',
    this.petBottleCustomer = 'No',
    this.petBottleFoc = 0,
  });

  /// Factory to create model from Firestore/Map
  factory NewEnquiryReportModel.fromMap(Map<String, dynamic> map) {
    try {
      return NewEnquiryReportModel(
        region: _parseString(map["REGION"]),
        route: _parseString(map["ROUTE_NUMBER"] ?? map["ROUTE"]),
        dateTime: _parseDate(map["ENQUIRY_DATE"] ?? map["CREATED_AT"]),
        staff: _parseString(map["ADDED_ADMIN_TYPE"]),
        salesExecutive: _parseString(map["ADDED_BY_NAME"]),
        customerType: _parseString(map["CUSTOMER_CATEGORY"]),
        customerName: _parseString(map["CUSTOMER_NAME"]),
        customerId: _parseString(map["CUSTOMER_ID"] ?? map["ENQUIRY_ID"]),
        phoneNumber: _parseString(map["CUSTOMER_PHONE"]),
        serviceDay: _parseList(map["DELIVERY_DAY"]),
        dsrBottles: _parseInt(map["DSR_BOTTLES"]),
        foc: _parseInt(map["EXTRA_APPROVED_FOC_COUNT"]),
        mFoc: _parseInt(map["NUMBER_OF_MARKETING_FOC_BOTTLES"]),
        address: _parseString(map["BUILDING_LOCATION"]),
        buildingName: _parseString(map["BUILDING_NAME"]),
        buildingNumber: _parseString(map["BUILDING_NUMBER"]),
        floor: _parseString(map["FLOOR"]),
        roomNumber: _parseString(map["ROOM_NUMBER"]),
        location: _parseString(map["LOCATION"]),
        enquiryStatus: _parseString(map["ENQUIRY_STATUS"]),
        oneTimeCustomer: _parseYesNo(map["ONE_TIME_CUSTOMER"]),
        petBottleCustomer: _parseYesNo(map["PET_BOTTLE_CUSTOMER"]),
        petBottleFoc: _parsePetBottleFoc(map),
      );
    } catch (e, st) {
      debugPrint('NewEnquiryReportModel.fromMap error: $e\n$st');
      return NewEnquiryReportModel(
        region: "",
        route: "",
        dateTime: DateTime.now(),
        staff: "",
        salesExecutive: "",
        customerType: "",
        customerName: "",
        customerId: "",
        phoneNumber: "",
        serviceDay: [],
        dsrBottles: 0,
        foc: 0,
        mFoc: 0,
        address: "",
        buildingName: "",
        buildingNumber: "",
        floor: "",
        roomNumber: "",
        location: '',
        enquiryStatus: '',
        oneTimeCustomer: 'No',
        petBottleCustomer: 'No',
        petBottleFoc: 0,
      );
    }
  }

  /// Convert model back to Map for Firestore/Export
  Map<String, dynamic> toMap() {
    return {
      "REGION": region,
      "ROUTE_NUMBER": route,
      "ENQUIRY_DATE": dateTime,
      "ADDED_ADMIN_TYPE": staff,
      "ADDED_BY_NAME": salesExecutive,
      "CUSTOMER_CATEGORY": customerType,
      "CUSTOMER_NAME": customerName,
      "CUSTOMER_ID": customerId,
      "CUSTOMER_PHONE": phoneNumber,
      "DELIVERY_DAY": serviceDay,
      "DSR_BOTTLES": dsrBottles,
      "EXTRA_APPROVED_FOC_COUNT": foc,
      "NUMBER_OF_MARKETING_FOC_BOTTLES": mFoc,
      "BUILDING_LOCATION": address,
      "BUILDING_NAME": buildingName,
      "BUILDING_NUMBER": buildingNumber,
      "FLOOR": floor,
      "ROOM_NUMBER": roomNumber,
      'LOCATION': location,
      'ENQUIRY_STATUS': enquiryStatus,
      'ONE_TIME_CUSTOMER': oneTimeCustomer,
      'PET_BOTTLE_CUSTOMER': petBottleCustomer,
      'PET_BOTTLE_FOC_COUNT': petBottleFoc,
    };
  }

  // ---------- Parsing Helpers ----------
  static String _parseString(dynamic value) {
    if (value == null) return '-';
    if (value is String) return value;
    return value.toString();
  }

  static String _parseYesNo(dynamic value) {
    if (value == null) return 'No';
    final s = value.toString().trim().toUpperCase();
    if (s == 'YES' || s == 'TRUE' || s == '1') return 'Yes';
    return 'No';
  }

  static int _parsePetBottleFoc(Map<String, dynamic> map) {
    if (map["PET_BOTTLE_FOC_COUNT"] != null) {
      int count = _parseInt(map["PET_BOTTLE_FOC_COUNT"]);
      if (count > 0) return count;
    }
    final products = map["PRODUCTS"];
    if (products is Map) {
      int total = 0;
      products.forEach((k, v) {
        if (v is Map) {
          final cat = v["CATEGORY"]?.toString().toLowerCase() ?? '';
          if (cat.contains("pet bottle")) {
            final qty = _parseInt(v["FOC_QUANTITY"]);
            final foc = _parseInt(v["FOC"]);
            total += (qty > 0 ? qty : foc);
          }
        }
      });
      return total;
    } else if (products is List) {
      int total = 0;
      for (var v in products) {
        if (v is Map) {
          final cat = v["CATEGORY"]?.toString().toLowerCase() ?? '';
          if (cat.contains("pet bottle")) {
            final qty = _parseInt(v["FOC_QUANTITY"]);
            final foc = _parseInt(v["FOC"]);
            total += (qty > 0 ? qty : foc);
          }
        }
      }
      return total;
    }
    return 0;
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
