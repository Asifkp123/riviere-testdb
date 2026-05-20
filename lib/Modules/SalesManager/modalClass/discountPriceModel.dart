import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class DiscountPriceModel {
  String enquiryId;
  String customerCategory;
  String buildingName;
  String buildingId;
  String customerName;
  String customerPhone;
  String customerId;
  String route;
  String buildingNumber;
  String buildingLocation;
  String dndStatus;
  String recentlyAdded;
  String vacationStatus;
  String enquiryStatus;
  String followUpStatus;
  String roomNumber;
  String floor;
  int requiredBottles;
  int dsrBottles;
  double customerPrice;
  DateTime enquiryDate;
  DateTime approvedDate;
  DateTime rejectedDate;
  String whatsappNumber;
  List<dynamic> serviceDay;
  String email;
  String location;
  String street;
  String road;
  double customerLat;
  double customerLong;
  String addedType;
  String region;
  String landmark;
  String addedBy;
  String remark;
  String section;
  String creditLimit;
  String paymentMode;
  String paymentTerm;
  String approvalStatus;
  double discountPrice;
  double approvedPrice;
  double rejectedCustomerPrice;
  String docId;
  String requestType;
  /// ✅ Add a controller for discountPrice
  late TextEditingController discountController;

  DiscountPriceModel(
      this.enquiryId,
      this.customerCategory,
      this.buildingName,
      this.buildingId,
      this.customerName,
      this.customerPhone,
      this.customerId,
      this.route,
      this.buildingNumber,
      this.buildingLocation,
      this.dndStatus,
      this.recentlyAdded,
      this.vacationStatus,
      this.enquiryStatus,
      this.followUpStatus,
      this.roomNumber,
      this.floor,
      this.requiredBottles,
      this.dsrBottles,
      this.customerPrice,
      this.enquiryDate,
      this.approvedDate,
      this.rejectedDate,
      this.whatsappNumber,
      this.serviceDay,
      this.email,
      this.location,
      this.street,
      this.road,
      this.customerLat,
      this.customerLong,
      this.addedType,
      this.region,
      this.landmark,
      this.addedBy,
      this.remark,
      this.section,
      this.creditLimit,
      this.paymentMode,
      this.paymentTerm,
      this.approvalStatus,
      this.discountPrice,
      this.approvedPrice,
      this.rejectedCustomerPrice,
      this.docId,
      this.requestType,
      ) {
    // ✅ Initialize controller with model value
    discountController = TextEditingController(text: discountPrice.toString());
  }

  factory DiscountPriceModel.fromMap(Map<String, dynamic> map) {
    try {
      final model = DiscountPriceModel(
        _parseString(map["ENQUIRY_ID"]),
        _parseString(map["CUSTOMER_CATEGORY"]),
        _parseString(map["BUILDING_NAME"]),
        _parseString(map["BUILDING_ID"]),
        _parseString(map["CUSTOMER_NAME"]),
        _parseString(map["CUSTOMER_PHONE"]),
        _parseString(map["CUSTOMER_ID"]),
        _parseString(map["ROUTE_NUMBER"]),
        _parseString(map["BUILDING_NUMBER"]),
        _parseString(map["BUILDING_LOCATION"]),
        _parseString(map["DND_STATUS"]),
        _parseString(map["RECENTLY_ADDED"]),
        _parseString(map["VACATION_STATUS"]),
        _parseString(map["ENQUIRY_STATUS"]),
        _parseString(map["FOLLOWUP_STATUS"]),
        _parseString(map["ROOM_NUMBER"]),
        _parseString(map["FLOOR"]),
        _parseInt(map["REQUIRED_BOTTLES"]),
        _parseInt(map["DSR_BOTTLES"]),
        _parseDouble(map["CUSTOMER_PRICE"]),
        _parseTimestamp(map["ENQUIRY_DATE"]),
        _parseTimestamp(map["APPROVED_DATE"]),
        _parseTimestamp(map["REJECTED_DATE"]),
        _parseString(map["WHATSAPP_NUMBER"]),
        _parseList(map["DELIVERY_DAY"]),
        _parseString(map["EMAIL_ID"]),
        _parseString(map["LOCATION"]),
        _parseString(map["STREET_NAME"]),
        _parseString(map["MAIN_ROAD"]),
        _parseDouble(map["LATITUDE"]),
        _parseDouble(map["LONGITUDE"]),
        _parseString(map["ADDED_ADMIN_TYPE"]),
        _parseString(map["REGION"]),
        _parseString(map["LAND_MARK"]),
        _parseString(map["ADDED_BY_NAME"]),
        _parseString(map["REMARKS"]),
        _parseString(map["SECTION"]),
        _parseString(map["CREDIT_LIMIT"]),
        _parseString(map["PAYMENT_MODE"]),
        _parseString(map["PAYMENT_TERM"]),
        _parseString(map["APPROVAL_STATUS"]),
        _parseDouble(map["DISCOUNT_PRICE"]),
        _parseDouble(map["APPROVED_PRICE"]),
        _parseDouble(map["REJECTED_CUSTOMER_PRICE"]),
        _parseString(map["DOC_ID"]),
        _parseString(map["REQUEST_TYPE"]),
      );

      // ✅ Initialize controller after creation
      model.discountController =
          TextEditingController(text: model.discountPrice.toString());

      return model;
    } catch (e, st) {
      debugPrint('❌ DiscountPriceModel.fromMap error: $e');
      debugPrint('❌ StackTrace: $st');
      debugPrint('❌ MAP DATA: $map');
      debugPrint('EnquiryModel.fromMap error: $e\n$st');
      final fallback = DiscountPriceModel(
          "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "",
          0, 0, 0.0, DateTime.now(),DateTime.now(),DateTime.now(), "", [], "", "", "", "", 0.0, 0.0, "", "",
          "", "", "", "", "", "", "", "", 0, 0, 0.0,'','');
      fallback.discountController = TextEditingController(text: "0.0");
      return fallback;
    }
  }

  static String _parseString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    return value.toString();
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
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

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }
  static DateTime _parseTimestamp(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is Timestamp) return value.toDate();
    return DateTime.now();
  }

  Map<String, dynamic> toMap() {
    return {
      "ENQUIRY_ID": enquiryId,
      "CUSTOMER_CATEGORY": customerCategory,
      "BUILDING_NAME": buildingName,
      "BUILDING_ID": buildingId,
      "CUSTOMER_NAME": customerName,
      "CUSTOMER_PHONE": customerPhone,
      "CUSTOMER_ID": customerId,
      "ROUTE_NUMBER": route,
      "BUILDING_NUMBER": buildingNumber,
      "BUILDING_LOCATION": buildingLocation,
      "DND_STATUS": dndStatus,
      "RECENTLY_ADDED": recentlyAdded,
      "VACATION_STATUS": vacationStatus,
      "ENQUIRY_STATUS": enquiryStatus,
      "FOLLOWUP_STATUS": followUpStatus,
      "ROOM_NUMBER": roomNumber,
      "FLOOR": floor,
      "REQUIRED_BOTTLES": requiredBottles,
      "DSR_BOTTLES": dsrBottles,
      "CUSTOMER_PRICE": customerPrice,
      "ENQUIRY_DATE": enquiryDate,
      "CREDIT_LIMIT": creditLimit,
      "PAYMENT_MODE": paymentMode,
      "PAYMENT_TERM": paymentTerm,
      "DISCOUNT_PRICE": discountPrice,
      "REJECTED_CUSTOMER_PRICE": rejectedCustomerPrice,
      "DOC_ID": docId,
      "REQUEST_TYPE": requestType,
    };
  }
}
