import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

class PhoneOrderModelAdmin {
  int serialNo;
  String phoneOrderId;
  String orderNumber;
  String customerId;
  String customerCode;
  String customerName;
  String customerPhone;
  String customerPhoneNumbers;
  String customerWhatsapp;
  String customerEmail;
  String customerCategory;
  String customerStatus;
  String dndStatus;
  int dsr;
  double customerPrice;
  dynamic deliveryDay;

  // Location / Address
  String region;
  String regionId;
  String route;
  String assignedRoute;
  String buildingName;
  String buildingNumber;
  String floor;
  String roomNumber;
  String customerLocation;
  String customerStreet;
  String customerMainRoad;
  String landMark;

  // Order Info
  int fiveGallonBottle;
  Map<String, dynamic> products;
  List<dynamic> productIds;
  double grandTotal;
  bool urgentOrder;
  String customerMessage;
  String paymentType;
  String referenceCode;
  String phoneOrderPaymentStatus;
  int bankTransferAmount;
  String bankTransferStatus;
  int paymentLinkAmount;
  String paymentLinkStatus;
  Uint8List? transactionImage;
  String selectedChannel;

  // Assignment
  String assignedTo;
  List<String> assignedStaffName;
  List<String> assignedStaffId;

  // Added By / Creator Details
  String fromWhere;
  String addedAdminType;
  String addedBy;
  String orderByName;
  String orderByDesignation;
  String orderById;
  String orderByPhone;
  DateTime orderByDate;
  DateTime dateTime; // Added date / Created at

  // Delivery & Acknowledgment Status
  String phoneOrderStatus;
  DateTime? deliveryDate;
  String deliveryTime;
  String acknowledgmentStatus;
  String acknowledgedBy;
  String acknowledgedAt;
  String acknowledgedStaffName;
  String rejectedBy;
  String rejectedAt;
  String rejectedStaffName;
  String rejectionRemark;
  String completedBy;
  String completedByName;
  String completedByDesignation;
  DateTime? completedByDate;

  // Cancelled Status Details
  String cancelReason;
  String cancelType;
  String cancelledByName;
  String cancelledByDesignation;
  DateTime? cancelledDate;

  // Rescheduled Status Details
  String phoneOrderRescheduledRemark;
  DateTime? phoneOrderRescheduledDate;
  String rescheduledByName;
  String rescheduledByDesignation;
  DateTime? rescheduledDate;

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
    this.customerLocation,
    this.customerStreet,
    this.customerMainRoad,
    this.addedBy,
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
    this.customerCode, {
    this.orderNumber = '',
    this.customerPhoneNumbers = '',
    this.customerWhatsapp = '',
    this.customerEmail = '',
    this.deliveryDay = const [],
    this.assignedRoute = '',
    this.landMark = '',
    this.products = const {},
    this.productIds = const [],
    this.grandTotal = 0.0,
    this.urgentOrder = false,
    this.customerMessage = '',
    this.paymentType = '',
    this.referenceCode = '',
    this.phoneOrderPaymentStatus = 'PENDING',
    this.bankTransferAmount = 0,
    this.bankTransferStatus = '',
    this.paymentLinkAmount = 0,
    this.paymentLinkStatus = '',
    this.transactionImage,
    this.selectedChannel = '',
    this.assignedTo = '',
    this.assignedStaffName = const [],
    this.assignedStaffId = const [],
    this.fromWhere = '',
    this.addedAdminType = '',
    this.orderById = '',
    this.orderByPhone = '',
    this.deliveryDate,
    this.rejectionRemark = '',
    this.completedBy = '',
    this.completedByName = '',
    this.completedByDesignation = '',
    this.completedByDate,
    this.cancelledByName = '',
    this.cancelledByDesignation = '',
    this.cancelledDate,
    this.phoneOrderRescheduledRemark = '',
    this.phoneOrderRescheduledDate,
    this.rescheduledByName = '',
    this.rescheduledByDesignation = '',
    this.rescheduledDate,
  });

  /// Creator Source Identification
  String get creatorSource {
    final from = fromWhere.trim().toUpperCase();
    final adminType = addedAdminType.trim().toUpperCase();
    final desig = orderByDesignation.trim().toUpperCase();
    final name = orderByName.trim().toUpperCase();

    if (from == 'CUSTOMER' ||
        from == 'CUSTOMER_APP' ||
        from == 'APP' ||
        adminType == 'CUSTOMER' ||
        adminType == 'APP' ||
        name == 'CUSTOMER') {
      return 'Customer App';
    }
    if (from == 'CUSTOMER_CARE' ||
        adminType == 'CUSTOMER CARE' ||
        desig == 'CUSTOMER CARE') {
      return 'Customer Care';
    }
    if (from == 'SALESMAN' || desig == 'SALESMAN' || desig == 'SALES MAN') {
      return 'Salesman';
    }
    if (from == 'DRIVER' || desig == 'DRIVER') {
      return 'Driver';
    }
    if (from == 'SALES EXECUTIVE' ||
        from == 'SALES_EXECUTIVE' ||
        desig == 'SALES EXECUTIVE') {
      return 'Sales Executive';
    }
    if (orderByDesignation.isNotEmpty && orderByDesignation != '-') {
      return orderByDesignation;
    }
    if (addedAdminType.isNotEmpty && addedAdminType != '-') {
      return addedAdminType;
    }
    if (fromWhere.isNotEmpty && fromWhere != '-') {
      return fromWhere;
    }
    return 'Customer Care';
  }

  String get creatorDisplay {
    final source = creatorSource;
    final name = orderByName.isNotEmpty ? orderByName : addedBy;
    if (name.isNotEmpty &&
        name != '-' &&
        name.toLowerCase() != source.toLowerCase()) {
      return '$source ($name)';
    }
    return source;
  }

  /// Returns Customer Code if available, otherwise falls back to Customer ID
  String get displayCustomerCodeOrId {
    final code = customerCode.trim();
    if (code.isNotEmpty && code != '-' && code.toLowerCase() != 'null') {
      return code;
    }
    final id = customerId.trim();
    if (id.isNotEmpty && id != '-' && id.toLowerCase() != 'null') {
      return id;
    }
    return '-';
  }

  /// Label for the displayed code/ID
  String get customerCodeOrIdLabel => 'Customer ID';

  /// Formatted delivery time with AM/PM
  String get formattedDeliveryTime => formatTimeString(deliveryTime);

  /// Helper to format any time string into 12-hour AM/PM format
  static String formatTimeString(String timeStr) {
    if (timeStr.isEmpty || timeStr == '-') return '-';
    final trimmed = timeStr.trim();
    if (trimmed.toUpperCase().contains('AM') || trimmed.toUpperCase().contains('PM')) {
      return trimmed;
    }
    for (final fmt in ['HH:mm:ss', 'HH:mm', 'H:mm']) {
      try {
        final parsed = DateFormat(fmt).parse(trimmed);
        return DateFormat('hh:mm a').format(parsed);
      } catch (_) {}
    }
    return trimmed;
  }

  /// ✅ From Firestore Map → Model
  factory PhoneOrderModelAdmin.fromMap(Map<String, dynamic> map,
      {int serialNo = 0}) {
    try {
      final DateTime orderDate = _parseDate(map['ORDER_BY_DATE'] ?? map['ADDED_DATE']);
      final DateTime dateTime = _parseDate(map['ADDED_DATE'] ?? map['CREATED_AT']);
      final double customerPrice = _parseDouble(map['CUSTOMER_PRICE'] ?? map['PRICE']);
      final double grandTotal = _parseDouble(map['GRAND_TOTAL']);
      final int dsr = _parseInt(map['DSR_BOTTLES'] ?? map['DSR_BOTTLE'] ?? map['DSR']);
      final int fiveGallon = _parseInt(map['FIVE_GALLON_BOTTLE'] ?? map['FIVE_GALLON_BOTTLES'] ?? map['QUANTITY']);

      // Parse Transaction Image
      Uint8List? transImg;
      final rawImg = map["TRANSACTION_IMAGE"] ??
          map["DOCUMENT_IMAGE"] ??
          map["photo"] ??
          map["image"];
      if (rawImg != null) {
        try {
          if (rawImg is Blob) {
            transImg = rawImg.bytes;
          } else if (rawImg is Uint8List) {
            transImg = rawImg;
          } else if (rawImg is List) {
            transImg = Uint8List.fromList(List<int>.from(rawImg));
          }
        } catch (e) {
          debugPrint("Error handling TRANSACTION_IMAGE in PhoneOrderModelAdmin: $e");
        }
      }

      // Parse assigned staff names
      List<String> assignedNames = [];
      if (map['ASSIGNED_STAFF_NAME'] is List) {
        assignedNames = (map['ASSIGNED_STAFF_NAME'] as List)
            .map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (map['STAFF_NAME'] != null) {
        assignedNames = [map['STAFF_NAME'].toString()];
      }

      // Parse assigned staff IDs
      List<String> assignedIds = [];
      if (map['ASSIGNED_STAFF_ID'] is List) {
        assignedIds = (map['ASSIGNED_STAFF_ID'] as List)
            .map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .toList();
      }

      // Parse products map
      Map<String, dynamic> productsMap = {};
      if (map['PRODUCTS'] is Map) {
        productsMap = Map<String, dynamic>.from(map['PRODUCTS'] as Map);
      }

      // Parse payment type
      String payType = '';
      if (map['PAYMENT_TYPE'] is List) {
        payType = (map['PAYMENT_TYPE'] as List).join(', ');
      } else {
        payType = map['PAYMENT_TYPE']?.toString() ??
            map['PAYMENT_MODE']?.toString() ??
            '';
      }

      return PhoneOrderModelAdmin(
        serialNo,
        (map["PHONE_ORDER_ID"] ?? map["ID"] ?? map["DOC_ID"] ?? "").toString(),
        (map["CUSTOMER_ID"] ?? "").toString(),
        (map["CUSTOMER_NAME"] ?? "").toString(),
        (map["CUSTOMER_CATEGORY"] ?? map["CUSTOMER_TYPE"] ?? "").toString(),
        (map["CUSTOMER_PHONE"] ?? map["PHONE"] ?? "").toString(),
        (map["PHONE_ORDER_STATUS"] ?? "PENDING").toString(),
        (map["REGION"] ?? "").toString(),
        (map["REGION_ID"] ?? "").toString(),
        (map["BUILDING_NAME"] ?? "").toString(),
        (map["BUILDING_NUMBER"] ?? "").toString(),
        (map["ROOM_NUMBER"] ?? "").toString(),
        (map["ROUTE_NUMBER"] ?? map["ROUTE"] ?? "").toString(),
        (map["FLOOR"] ?? "").toString(),
        (map["DELIVERY_TIME"] ?? "").toString(),
        (map["CUSTOMER_STATUS"] ?? "").toString(),
        (map["DND_STATUS"] ?? "").toString(),
        orderDate,
        fiveGallon,
        customerPrice,
        (map["CANCEL_REASON"] ?? map["REASON"] ?? "").toString(),
        (map["CANCELLATION_TYPE"] ?? "").toString(),
        dateTime,
        (map["LOCATION"] ?? "").toString(),
        (map["STREET_NAME"] ?? "").toString(),
        (map["MAIN_ROAD"] ?? "").toString(),
        (map["ADDED_BY_NAME"] ?? "").toString(),
        (map["ORDER_BY_NAME"] ?? map["ADDED_BY_NAME"] ?? "").toString(),
        (map["ORDER_BY_DESIGNATION"] ?? map["ADDED_ADMIN_TYPE"] ?? map["FROM_WHERE"] ?? "").toString(),
        dsr,
        (map["ACKNOWLEDGED_BY"] ?? "").toString(),
        _parseString(map["ACKNOWLEDGED_AT"]),
        (map["REJECTED_BY"] ?? "").toString(),
        _parseString(map["REJECTED_AT"]),
        (map["ACKNOWLEDGED_STAFF_NAME"] ?? "").toString(),
        (map["REJECTED_STAFF_NAME"] ?? "").toString(),
        (map["ACKNOWLEDGMENT_STATUS"] ?? "").toString(),
        (map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"] ?? "").toString(),
        orderNumber: (map["ORDER_NUMBER"] ?? map["PHONE_ORDER_ID"] ?? map["ID"] ?? "").toString(),
        customerPhoneNumbers: (map["CUSTOMER_PHONE_NUMBERS"] ?? map["PHONE_NUMBERS"] ?? "").toString(),
        customerWhatsapp: (map["WHATSAPP_NUMBER"] ?? map["CUSTOMER_WHATSAP"] ?? map["WHATSAPP"] ?? "").toString(),
        customerEmail: (map["EMAIL_ID"] ?? map["EMAIL"] ?? "").toString(),
        deliveryDay: map["DELIVERY_DAY"] ?? map["SERVICE_DAY"] ?? [],
        assignedRoute: (map["ASSIGNED_ROUTE"] ?? "").toString(),
        landMark: (map["LAND_MARK"] ?? "").toString(),
        products: productsMap,
        productIds: map["PRODUCTS_IDS"] is List ? List<dynamic>.from(map["PRODUCTS_IDS"]) : [],
        grandTotal: grandTotal,
        urgentOrder: map["URGENT_ORDER"] == "Yes" || map["URGENT_ORDER"] == true,
        customerMessage: (map["CUSTOMER_MESSAGE"] ?? map["remark"] ?? map["REMARKS"] ?? "").toString(),
        paymentType: payType,
        referenceCode: (map["REFERENCE_CODE"] ?? "").toString(),
        phoneOrderPaymentStatus: (map["PHONE_ORDER_PAYMENT_STATUS"] ?? map["PAYMENT_STATUS"] ?? "PENDING").toString(),
        bankTransferAmount: _parseInt(map["BANK_TRANSFER_AMOUNT"]),
        bankTransferStatus: (map["BANK_TRANSFER_STATUS"] ?? "").toString(),
        paymentLinkAmount: _parseInt(map["PAYMENT_LINK_AMOUNT"]),
        paymentLinkStatus: (map["PAYMENT_LINK_STATUS"] ?? "").toString(),
        transactionImage: transImg,
        selectedChannel: (map["SELECTED_CHANNEL"] ?? "").toString(),
        assignedTo: (map["ASSIGNED_TO"] ?? "").toString(),
        assignedStaffName: assignedNames,
        assignedStaffId: assignedIds,
        fromWhere: (map["FROM_WHERE"] ?? "").toString(),
        addedAdminType: (map["ADDED_ADMIN_TYPE"] ?? "").toString(),
        orderById: (map["ORDER_BY_ID"] ?? map["FORWARDED_BY_ID"] ?? "").toString(),
        orderByPhone: (map["ORDER_BY_PHONE"] ?? "").toString(),
        deliveryDate: _parseNullableDate(map["PHONE_ORDER_DELIVERY_DATE"] ?? map["DELIVERY_DATE"] ?? map["EFFECTIVE_DATE"]),
        rejectionRemark: (map["REJECTION_REMARK"] ?? "").toString(),
        completedBy: (map["COMPLETED_BY"] ?? "").toString(),
        completedByName: (map["COMPLETED_BY_NAME"] ?? map["COMPLETED_BY"] ?? "").toString(),
        completedByDesignation: (map["COMPLETED_BY_DESIGNATION"] ?? "").toString(),
        completedByDate: _parseNullableDate(map["COMPLETED_BY_DATE"]),
        cancelledByName: (map["CANCELLED_BY_NAME"] ?? map["CANCELLED_BY"] ?? "").toString(),
        cancelledByDesignation: (map["CANCELLED_BY_DESIGNATION"] ?? "").toString(),
        cancelledDate: _parseNullableDate(map["CANCELLED_DATE"]),
        phoneOrderRescheduledRemark: (map["PHONE_ORDER_RESCHEDULED_REMARK"] ?? map["RESCHEDULE_REMARK"] ?? "").toString(),
        phoneOrderRescheduledDate: _parseNullableDate(map["PHONE_ORDER_SCHEDULED_DATE"] ?? map["PHONE_ORDER_RESCHEDULED_DATE_TIME"] ?? map["RESCHEDULED_DATE"]),
        rescheduledByName: (map["RESCHEDULED_BY_NAME"] ?? map["RESCHEDULED_BY"] ?? "").toString(),
        rescheduledByDesignation: (map["RESCHEDULED_BY_DESIGNATION"] ?? "").toString(),
        rescheduledDate: _parseNullableDate(map["RESCHEDULED_DATE"] ?? map["RESCHEDULED_BY_DATE"]),
      );
    } catch (e, st) {
      debugPrint('Error parsing PhoneOrderModelAdmin: $e\n$st');
      return PhoneOrderModelAdmin(
        serialNo,
        '',
        '',
        '',
        '',
        '',
        'PENDING',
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
        '',
      );
    }
  }

  /// ✅ To Map (Model → Firestore)
  Map<String, dynamic> toMap() {
    return {
      "PHONE_ORDER_ID": phoneOrderId,
      "ORDER_NUMBER": orderNumber,
      "CUSTOMER_ID": customerId,
      "CUSTOMER_NAME": customerName,
      "CUSTOMER_CATEGORY": customerCategory,
      "CUSTOMER_PHONE": customerPhone,
      "CUSTOMER_PHONE_NUMBERS": customerPhoneNumbers,
      "WHATSAPP_NUMBER": customerWhatsapp,
      "EMAIL_ID": customerEmail,
      "PHONE_ORDER_STATUS": phoneOrderStatus,
      "REGION": region,
      "REGION_ID": regionId,
      "BUILDING_NAME": buildingName,
      "BUILDING_NUMBER": buildingNumber,
      "ROOM_NUMBER": roomNumber,
      "ROUTE_NUMBER": route,
      "ASSIGNED_ROUTE": assignedRoute,
      "FLOOR": floor,
      "DELIVERY_TIME": deliveryTime,
      "CUSTOMER_STATUS": customerStatus,
      "DND_STATUS": dndStatus,
      "ORDER_BY_DATE": Timestamp.fromDate(orderByDate),
      "FIVE_GALLON_BOTTLE": fiveGallonBottle,
      "CUSTOMER_PRICE": customerPrice,
      "REASON": cancelReason,
      "CANCEL_REASON": cancelReason,
      "CANCELLATION_TYPE": cancelType,
      "ADDED_DATE": Timestamp.fromDate(dateTime),
      "LOCATION": customerLocation,
      "STREET_NAME": customerStreet,
      "MAIN_ROAD": customerMainRoad,
      "LAND_MARK": landMark,
      "ADDED_BY_NAME": addedBy,
      "ORDER_BY_NAME": orderByName,
      "ORDER_BY_DESIGNATION": orderByDesignation,
      "DSR_BOTTLE": dsr,
      "DSR_BOTTLES": dsr,
      "ACKNOWLEDGED_BY": acknowledgedBy,
      "ACKNOWLEDGED_AT": acknowledgedAt,
      "REJECTED_BY": rejectedBy,
      "REJECTED_AT": rejectedAt,
      "ACKNOWLEDGED_STAFF_NAME": acknowledgedStaffName,
      "REJECTED_STAFF_NAME": rejectedStaffName,
      "ACKNOWLEDGMENT_STATUS": acknowledgmentStatus,
      "CUSTOMER_CODE": customerCode,
      "FROM_WHERE": fromWhere,
      "ADDED_ADMIN_TYPE": addedAdminType,
      "PAYMENT_TYPE": paymentType,
      "REFERENCE_CODE": referenceCode,
      "PHONE_ORDER_PAYMENT_STATUS": phoneOrderPaymentStatus,
      "URGENT_ORDER": urgentOrder ? "Yes" : "No",
      "CUSTOMER_MESSAGE": customerMessage,
    };
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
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
    if (value is DateTime) return value;
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty || trimmed == '-' || trimmed.toLowerCase() == 'null') {
        return DateTime.now();
      }
      final dt = DateTime.tryParse(trimmed);
      if (dt != null) return dt;
      for (final fmt in [
        'dd-MM-yyyy hh:mm a',
        'dd/MM/yyyy hh:mm a',
        'dd-MM-yyyy h:mm a',
        'dd/MM/yyyy h:mm a',
        'dd-MM-yyyy HH:mm:ss',
        'dd/MM/yyyy HH:mm:ss',
        'dd-MM-yyyy',
        'dd/MM/yyyy',
        'yyyy-MM-dd HH:mm:ss',
        'yyyy-MM-dd',
      ]) {
        try {
          return DateFormat(fmt).parse(trimmed);
        } catch (_) {}
      }
      final intVal = int.tryParse(trimmed);
      if (intVal != null) return DateTime.fromMillisecondsSinceEpoch(intVal);
    }
    return DateTime.now();
  }

  static DateTime? _parseNullableDate(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty || trimmed == '-' || trimmed.toLowerCase() == 'null') {
        return null;
      }
      final dt = DateTime.tryParse(trimmed);
      if (dt != null) return dt;
      for (final fmt in [
        'dd-MM-yyyy hh:mm a',
        'dd/MM/yyyy hh:mm a',
        'dd-MM-yyyy h:mm a',
        'dd/MM/yyyy h:mm a',
        'dd-MM-yyyy HH:mm:ss',
        'dd/MM/yyyy HH:mm:ss',
        'dd-MM-yyyy',
        'dd/MM/yyyy',
        'yyyy-MM-dd HH:mm:ss',
        'yyyy-MM-dd',
      ]) {
        try {
          return DateFormat(fmt).parse(trimmed);
        } catch (_) {}
      }
      final intVal = int.tryParse(trimmed);
      if (intVal != null) return DateTime.fromMillisecondsSinceEpoch(intVal);
    }
    return null;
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
