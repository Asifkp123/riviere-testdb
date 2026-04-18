import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Updated SelectedProduct class
class SelectedProduct {
  String productID;
  String productName;
  String productCategory;
  String price;
  double quantity;
  String? productPlan;
  String? couponId;
  String? offer;
  String? offerPercentage;
  String? offerPrice;
  TextEditingController proQuantity;

  double get productPrice =>
      double.tryParse(price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0.0;

  double get totalPrice => productPrice * quantity;

  String get displayPrice =>
      "${totalPrice.toStringAsFixed(2)} AED / $productCategory";

  double get priceForFirebase => totalPrice;

  SelectedProduct._internal({
    required this.productID,
    required this.productName,
    required this.productCategory,
    required this.price,
    required this.quantity,
    this.productPlan,
    this.couponId,
    this.offer,
    this.offerPercentage,
    this.offerPrice,
    required this.proQuantity,
  });

  factory SelectedProduct({
    required String productID,
    required String productName,
    required String productCategory,
    required String price,
    double quantity = 1.0,
    String? productPlan,
    String? couponId,
    String? offer,
    String? offerPercentage,
    String? offerPrice,
  }) {
    return SelectedProduct._internal(
      productID: productID,
      productName: productName,
      productCategory: productCategory,
      price: price,
      quantity: quantity,
      productPlan: productPlan,
      couponId: couponId,
      offer: offer,
      offerPercentage: offerPercentage,
      offerPrice: offerPrice,
      proQuantity: TextEditingController(text: quantity.toString()),
    );
  }

  factory SelectedProduct.fromMap(String productID, Map<String, dynamic> map) {
    double parseQuantity(dynamic value) {
      if (value == null) return 1.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 1.0;
      return 1.0;
    }

    return SelectedProduct(
      productID: productID,
      productName: map['NAME'] ?? '',
      productCategory: map['CATEGORY'] ?? '',
      price: (map['PRICE'] ?? '0').toString(),
      quantity: parseQuantity(map['QUANTITY']),
      productPlan: map['PLAN'],
      couponId: map['COUPON_ID'],
      offer: map['OFFER'],
      offerPercentage: map['OFFER_PERCENTAGE'],
      offerPrice: map['OFFER_PRICE']?.toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "NAME": productName,
      "CATEGORY": productCategory,
      "PRICE": price,
      "QUANTITY": quantity,
      "TOTAL_PRICE": totalPrice,
      "PLAN": productPlan,
      "COUPON_ID": couponId,
      "OFFER": offer,
      "OFFER_PERCENTAGE": offerPercentage,
      "OFFER_PRICE": offerPrice,
    };
  }

  void dispose() {
    proQuantity.dispose();
  }

  @override
  String toString() {
    return 'SelectedProduct('
        'productID: $productID, '
        'productName: $productName, '
        'productCategory: $productCategory, '
        'price: $price, '
        'quantity: $quantity, '
        'productPlan: $productPlan, '
        'couponId: $couponId, '
        'offer: $offer, '
        'offerPercentage: $offerPercentage, '
        'offerPrice: $offerPrice, '
        'totalPrice: ${totalPrice.toStringAsFixed(2)}, '
        'displayPrice: $displayPrice'
        ')';
  }
}

class PhoneOrderDetailsClass {
  final String productName;
  final String productPrice;
  final String quantity;
  final String orderTime;
  PhoneOrderDetailsClass(
    this.productName,
    this.productPrice,
    this.quantity,
    this.orderTime,
  );
}

class ServiceAgreementModel {
  int serialNumber;
  final String? roomNumber;
  final String? floorNumber;
  final String agreementId;
  final String agreementType;
  final String customerId;
  final String customerCode;
  final String customerName;
  final String customerPhone;
  final String customerType;
  final String route;
  final String region;
  final String buildingName;
  final String buildingNumber;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedByType;
  final double totalPrice;
  final int dsrBottle;
  final int filledFiveGallonBottle;
  final int requiredBottle;
  final int addedByDateMillis;
  final Map<String, dynamic>? products;
  final Map<String, dynamic>? fiveGallonBottle;
  final String remark;
  final String serviceDay;
  final String streetName;
  final int extraDeposit;
  final int extraFacility;
  final String totalAmountOFFiveGallonFacility;
  final int focBottles;

  String get derivedSaleType {
    if (fiveGallonBottle == null && products == null) return "";

    final int deposit = fiveGallonBottle?["DEPOSIT"] ?? 0;
    final int facility = fiveGallonBottle?["FACILITY"] ?? 0;

    if (deposit > 0 && facility > 0) {
      return "DEPOSIT, FACILITY";
    } else if (deposit > 0) {
      return "DEPOSIT";
    } else if (facility > 0) {
      return "FACILITY";
    } else {
      return "";
    }
  }

  ServiceAgreementModel({
    required this.serialNumber,
    required this.floorNumber,
    required this.roomNumber,
    required this.agreementId,
    required this.agreementType,
    required this.customerId,
    required this.customerCode,
    required this.customerName,
    required this.customerPhone,
    required this.customerType,
    required this.route,
    required this.region,
    required this.buildingName,
    required this.buildingNumber,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedByType,
    required this.totalPrice,
    required this.dsrBottle,
    required this.filledFiveGallonBottle,
    required this.requiredBottle,
    required this.addedByDateMillis,
    this.products,
    this.fiveGallonBottle,
    required this.remark,
    required this.serviceDay,
    required this.streetName,
    int? extraDeposit,
    int? extraFacility,
    int? focBottles,
  })  : extraDeposit = extraDeposit ?? fiveGallonBottle?["DEPOSIT"] ?? 0,
        extraFacility = extraFacility ?? fiveGallonBottle?["FACILITY"] ?? 0,
        totalAmountOFFiveGallonFacility =
            _calculateTotalAmountOFFiveGallonFacility(fiveGallonBottle),
        focBottles = focBottles ?? 0;

  /// ✅ Factory to build from a plain map
  factory ServiceAgreementModel.fromMap(Map<String, dynamic> map, int index) {
    Map<String, dynamic> fiveGallonBottleData = {};
    if (map["FIVE_GALLON_BOTTLE"] is Map) {
      print("yyyyyyyyyyyyyyyyyyyyyyyyyyuuu ${map['FIVE_GALLON_BOTTLE']}");
      final bottleData =
          map["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>? ?? {};
      // Only include fields that exist in the data
      if (bottleData.containsKey("DEPOSIT")) {
        fiveGallonBottleData["DEPOSIT"] = bottleData["DEPOSIT"];
      }
      if (bottleData.containsKey("FACILITY")) {
        fiveGallonBottleData["FACILITY"] = bottleData["FACILITY"];
      }
      if (bottleData.containsKey("TOTAL_PRICE")) {
        fiveGallonBottleData["TOTAL_PRICE"] = bottleData["TOTAL_PRICE"];
      }
      if (bottleData.containsKey("TOTAL_COUNT")) {
        fiveGallonBottleData["TOTAL_COUNT"] = bottleData["TOTAL_COUNT"];
      }
      fiveGallonBottleData["DEPOSIT_PRICE"] = bottleData["DEPOSIT_PRICE"] ?? 0;
      fiveGallonBottleData["FACILITY_PRICE"] =
          bottleData["FACILITY_PRICE"] ?? 0;
    }

    return ServiceAgreementModel(
      serialNumber: map['serialNumber'] ?? (index + 1),
      floorNumber: map['FLOOR']?.toString(),
      roomNumber: map['ROOM_NUMBER']?.toString(),
      agreementId: map['AGREEMENT_ID']?.toString() ?? '',
      agreementType: map['AGREEMENT_TYPE']?.toString() ?? '',
      customerId: map['CUSTOMER_ID']?.toString() ?? '',
      customerCode: map['CUSTOMER_CODE']?.toString() ?? '',
      customerName: map['CUSTOMER_NAME']?.toString() ?? '',
      customerPhone: map['CUSTOMER_PHONE']?.toString() ?? '',
      customerType: map['CUSTOMER_CATEGORY']?.toString() ?? '',
      route: map['ROUTE_NUMBER']?.toString() ?? '',
      region: map['REGION']?.toString() ?? '',
      buildingName: map['BUILDING_NAME']?.toString() ?? '',
      buildingNumber: map['BUILDING_NUMBER']?.toString() ?? '',
      addedById: map['ADDED_BY_ID']?.toString() ?? '',
      addedByName: map['ADDED_BY_NAME']?.toString() ?? '',
      addedByPhone: map['ADDED_BY_PHONE']?.toString() ?? '',
      totalPrice: map['TOTAL_PRICE'] is num
          ? (map['TOTAL_PRICE'] as num).toDouble()
          : double.tryParse(map['TOTAL_PRICE']?.toString() ?? '0.0') ?? 0.0,
      dsrBottle: map['DSR_BOTTLES'] is int
          ? map['DSR_BOTTLES']
          : int.tryParse(map['DSR_BOTTLES']?.toString() ?? '0') ?? 0,
      filledFiveGallonBottle: map['FILLED_FIVE_GALLON_BOTTLE'] is int
          ? map['FILLED_FIVE_GALLON_BOTTLE']
          : int.tryParse(map['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0') ??
              0,
      requiredBottle: map['REQUIRED_BOTTLES'] is int
          ? map['REQUIRED_BOTTLES']
          : int.tryParse(map['REQUIRED_BOTTLES']?.toString() ?? '0') ?? 0,
      addedByDateMillis: map['ADDED_BY_DATE_MILLIS'] is int
          ? map['ADDED_BY_DATE_MILLIS']
          : int.tryParse(map['ADDED_BY_DATE_MILLIS']?.toString() ?? '0') ?? 0,
      products: map['PRODUCTS'] != null
          ? Map<String, dynamic>.from(map['PRODUCTS'])
          : null,
      fiveGallonBottle:
          map['FIVE_GALLON_BOTTLE'] != null ? fiveGallonBottleData : null,
      remark: map['remark']?.toString() ??
          map['CANCELLED_REMARKS']?.toString() ??
          '',
      serviceDay: map['DELIVERY_DAY'] is List
          ? (map['DELIVERY_DAY'] as List).join(', ')
          : (map['DELIVERY_DAY']?.toString() ?? ''),
      streetName:
          map['STREET']?.toString() ?? map['STREET_NAME']?.toString() ?? '',
      addedByType: map["ADDED_ADMIN_TYPE"] ?? '',
      focBottles: map['FOC_BOTTLES'] is int
          ? map['FOC_BOTTLES']
          : int.tryParse(map['FOC_BOTTLES']?.toString() ?? '0') ?? 0,
    );
  }

  static String _calculateTotalAmountOFFiveGallonFacility(
      Map<String, dynamic>? fiveGallonBottle) {
    if (fiveGallonBottle == null) return "0.00 AED";

    final int deposit = fiveGallonBottle["DEPOSIT"] ?? 0;
    final double depositPrice = double.tryParse(
            fiveGallonBottle["DEPOSIT_PRICE"]
                    ?.toString()
                    .replaceAll(RegExp(r'[^\d.]'), '') ??
                "0.0") ??
        0.0;
    final double total = deposit * depositPrice;

    return "${total.toStringAsFixed(2)} AED";
  }

  @override
  String toString() {
    return 'ServiceAgreementModel('
        'customerId: $customerId, '
        'customerCode: $customerCode, '
        'customerName: $customerName, '
        'customerPhone: $customerPhone, '
        'addedByDateMillis: $addedByDateMillis, '
        'totalPrice: $totalPrice, '
        'region: $region, '
        'route: $route, '
        'extraDeposit: $extraDeposit, '
        'extraFacility: $extraFacility, '
        'totalAmountOFFiveGallonFacility: $totalAmountOFFiveGallonFacility)';
  }
}

// class ServiceAgreementModel {
//   final int serialNumber;
//   final String? roomNumber;
//   final String? floorNumber;
//   final String agreementId;
//   final String agreementType;
//   final String customerId;
//   final String customerName;
//   final String customerPhone;
//   final String customerType;
//   final String route;
//   final String region;
//   final String buildingName;
//   final String buildingNumber;
//   final String addedById;
//   final String addedByName;
//   final String addedByPhone;
//   final double totalPrice;
//   final int dsrBottle;
//   final int requiredBottle;
//   final int addedByDateMillis;
//   final Map<String, dynamic>? products;
//   final Map<String, dynamic>? fiveGallonBottle;
//   final String remark;
//   final String serviceDay;
//   final int extraDeposit; // New variable
//   final int extraFacility; // New variable
//   final String totalAmountOFFiveGallonFacility; // New variable
//
//
//   String get derivedSaleType {
//     if (fiveGallonBottle == null && products == null) return "";
//
//     final int deposit = fiveGallonBottle!["DEPOSIT"] ?? 0;
//     final int facility = fiveGallonBottle!["FACILITY"] ?? 0;
//     // final int saleProduct = products!["FACILITY"] ?? 0;
//     // final int facilityProduct = products!["FACILITY"] ?? 0;
//
//     if (deposit > 0 && facility > 0) {
//       return "DEPOSIT, FACILITY";
//     } else if (deposit > 0) {
//       return "DEPOSIT";
//     } else if (facility > 0) {
//       return "FACILITY";
//     } else {
//       return "";
//     }
//   }
//
//   ServiceAgreementModel({
//     required this.serialNumber,
//     required this.floorNumber,
//     required this.roomNumber,
//     required this.agreementId,
//     required this.agreementType,
//     required this.customerId,
//     required this.customerName,
//     required this.customerPhone,
//     required this.customerType,
//     required this.route,
//     required this.region,
//     required this.buildingName,
//     required this.buildingNumber,
//     required this.addedById,
//     required this.addedByName,
//     required this.addedByPhone,
//     required this.totalPrice,
//     required this.dsrBottle,
//     required this.requiredBottle,
//     required this.addedByDateMillis,
//     this.products,
//     this.fiveGallonBottle,
//     required this.remark,
//     required this.serviceDay,
//     int? extraDeposit, // Allow null for initialization
//     int? extraFacility, // Allow null for initialization
//   })  : extraDeposit = extraDeposit ?? fiveGallonBottle?["DEPOSIT"] ?? 0, // Initialize from map or default to 0
//         extraFacility = extraFacility ?? fiveGallonBottle?["FACILITY"] ?? 0, // Initialize from map or default to 0
//         totalAmountOFFiveGallonFacility = _calculateTotalAmountOFFiveGallonFacility(fiveGallonBottle);
//
//   // Static method to calculate totalAmountOFFiveGallonFacility
//   static String _calculateTotalAmountOFFiveGallonFacility(Map<String, dynamic>? fiveGallonBottle) {
//     if (fiveGallonBottle == null) return "0.00 AED";
//
//     final int deposit = fiveGallonBottle["DEPOSIT"] ?? 0;
//     final double depositPrice = double.tryParse(fiveGallonBottle["DEPOSIT_PRICE"]?.toString().replaceAll(RegExp(r'[^\d.]'), '') ?? "0.0") ?? 0.0;
//     final double total = deposit * depositPrice;
//
//     return "${total.toStringAsFixed(2)} AED";
//   }
//
//   @override
//   String toString() {
//     return 'ServiceAgreementModel('
//         'customerId: $customerId, '
//         'customerName: $customerName, '
//         'customerPhone: $customerPhone, '
//         'addedByDateMillis: $addedByDateMillis, '
//         'totalPrice: $totalPrice, '
//         'region: $region, '
//         'route: $route, '
//         'extraDeposit: $extraDeposit, '
//         'extraFacility: $extraFacility, '
//         'totalAmountOFFiveGallonFacility: $totalAmountOFFiveGallonFacility)';
//   }
// }

class SparePartModel {
  final String productId;
  final String productName;
  final int requestedQuantity;
  final String spareStatus;
  final String requestedBy;
  final String requestedById;
  final DateTime? requestDate;

  SparePartModel({
    required this.productId,
    required this.productName,
    required this.requestedQuantity,
    required this.spareStatus,
    required this.requestedBy,
    required this.requestedById,
    this.requestDate,
  });

  factory SparePartModel.fromMap(Map<String, dynamic> map) {
    DateTime? getDate(dynamic ts) {
      if (ts == null) return null;
      if (ts is Timestamp) return ts.toDate();
      if (ts is int) return DateTime.fromMillisecondsSinceEpoch(ts);
      if (ts is DateTime) return ts;
      return null;
    }

    return SparePartModel(
      productId: map['PRODUCT_ID'] ?? '',
      productName: map['PRODUCT_NAME'] ?? '',
      requestedQuantity: map['REQUESTED_QUANTITY'] ?? 0,
      spareStatus: map['SPARE_STATUS'] ?? '',
      requestedBy: map['SPARE_REQUESTED_BY'] ?? '',
      requestedById: map['SPARE_REQUESTED_BY_ID'] ?? '',
      requestDate: getDate(map['SPARE_REQUEST_DATE']),
    );
  }
}

class ServiceRequestModel {
  int? serialNumber;
  final Map<String, dynamic> products;
  final String complaint;
  final String complaintBrief;
  final String customerName;
  final String customerId;
  final String region;
  final String route;
  final String salesMan;
  final String? technicianName; // IN_PROGRESS_USER_NAME or SERVICED_USER_NAME
  final String? technicianId; // IN_PROGRESS_USER_ID or SERVICED_USER_ID
  final String? productSerialNumber; // top-level SERIAL_NUMBER
  final String? damageReason; // DAMAGE_REASON
  final String? serviceAmount; // SERVICE_AMOUNT
  final List<SparePartModel> spareParts; // SPARE_PARTS_LIST
  final DateTime? pickupDate;
  final DateTime? pendingDate;
  final DateTime? postponedDate;
  final DateTime? servicedDate;
  final DateTime? returnedDate;
  final DateTime? damageDate; // DAMAGE_DATE

  ServiceRequestModel({
    this.serialNumber,
    required this.products,
    required this.complaint,
    required this.complaintBrief,
    required this.customerName,
    required this.customerId,
    required this.region,
    required this.route,
    required this.salesMan,
    this.technicianName,
    this.technicianId,
    this.productSerialNumber,
    this.damageReason,
    this.serviceAmount,
    this.spareParts = const [],
    this.pickupDate,
    this.pendingDate,
    this.postponedDate,
    this.servicedDate,
    this.returnedDate,
    this.damageDate,
  });

  factory ServiceRequestModel.fromMap(Map<String, dynamic> map) {
    DateTime? getDate(dynamic ts) {
      if (ts == null) return null;
      if (ts is Timestamp) return ts.toDate();
      if (ts is int) return DateTime.fromMillisecondsSinceEpoch(ts);
      if (ts is DateTime) return ts;
      return null;
    }

    // Technician name: prefer SERVICED_USER_NAME, fallback to IN_PROGRESS_USER_NAME
    final technicianName =
        map['SERVICED_USER_NAME'] ?? map['IN_PROGRESS_USER_NAME'];
    final technicianId = map['SERVICED_USER_ID'] ?? map['IN_PROGRESS_USER_ID'];

    // Parse spare parts list
    final rawSpares = map['SPARE_PARTS_LIST'];
    final List<SparePartModel> spareParts = rawSpares is List
        ? rawSpares
            .whereType<Map<String, dynamic>>()
            .map((e) => SparePartModel.fromMap(e))
            .toList()
        : [];

    return ServiceRequestModel(
      complaint: map['MAIN_ISSUE'] ?? '',
      complaintBrief: map['COMPLAINT_BRIEF'] ?? '',
      customerName: map['CUSTOMER_NAME'] ?? '',
      customerId: map['CUSTOMER_ID'] ?? '',
      region: map['REGION'] ?? '',
      route: map['ROUTE_NUMBER'] ?? '',
      salesMan: map['PICKED_UP_BY'] ?? '',
      technicianName: technicianName,
      technicianId: technicianId,
      productSerialNumber: map['SERIAL_NUMBER'],
      damageReason: map['DAMAGE_REASON'],
      serviceAmount: map['SERVICE_AMOUNT'],
      spareParts: spareParts,
      pickupDate: getDate(map['PICKED_UP_TIMESTAMP']),
      pendingDate: getDate(map['PENDING_TIMESTAMP']),
      postponedDate: getDate(map['POSTPONED_DATE_TIME']),
      servicedDate: getDate(map['SERVICE_TIME']),
      returnedDate: getDate(map['RETURNED_TIME']),
      damageDate: getDate(map['DAMAGE_DATE']),
      products: Map<String, dynamic>.from(map['PRODUCTS'] ?? {}),
    );
  }
}

class ComplaintsReportModel {
  int? serialNumber;
  final String region;
  final String routeNumber;
  final String customerType;
  final String customerName;
  final String customerId;
  final String customerPhone;
  final String complaintCategory;
  final String assignedStaff;
  final String complaintBrief;
  final String status;
  final DateTime? ticketRaisedDate;
  final List<String> assignedToStaffName;

  ComplaintsReportModel({
    this.serialNumber,
    required this.region,
    required this.routeNumber,
    required this.customerType,
    required this.customerName,
    required this.customerId,
    required this.customerPhone,
    required this.complaintCategory,
    required this.assignedStaff,
    required this.complaintBrief,
    required this.status,
    required this.assignedToStaffName,
    this.ticketRaisedDate,
  });

  factory ComplaintsReportModel.fromMap(Map<String, dynamic> map) {
    DateTime? getDate(dynamic ts) {
      if (ts == null) return null;
      if (ts is Timestamp) return ts.toDate();
      if (ts is int) return DateTime.fromMillisecondsSinceEpoch(ts);
      if (ts is DateTime) return ts;
      return null;
    }

    return ComplaintsReportModel(
      region: map["REGION"] ?? "",
      customerId: map["CUSTOMER_ID"] ?? "",
      customerName: map["CUSTOMER_NAME"] ?? "",
      complaintBrief: map["COMPLAINT_BRIEF"] ?? "",
      routeNumber: map["ROUTE_NUMBER"] ?? "",
      assignedStaff: map["ASSIGNED_TO"] ?? "",
      complaintCategory: map["MAIN_ISSUE"] ?? "",
      customerType: map["CUSTOMER_CATEGORY"] ?? "",
      customerPhone: map["CUSTOMER_PHONE"] ?? "",
      status: map["CALL_TYPE_STATUS"] ?? "",
      ticketRaisedDate: getDate(map["CREATED_AT"]),
      assignedToStaffName: (map["ASSIGNED_STAFF_NAME"] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }
}

class DepositReportModel {
  int? serialNumber;
  String region;
  String route;
  String customerType;
  String customerName;
  String customerID;
  String customerPhone;
  String serviceDay;
  int dsrBottles;
  String buildingName;
  String buildingNumber;
  String floor;
  String roomNumber;
  DateTime? activeDate;
  Map<String, dynamic>? fiveGallonBottle;

  DepositReportModel({
    this.serialNumber,
    required this.region,
    required this.route,
    required this.customerType,
    required this.customerName,
    required this.customerID,
    required this.customerPhone,
    required this.serviceDay,
    required this.dsrBottles,
    required this.buildingName,
    required this.buildingNumber,
    required this.floor,
    required this.roomNumber,
    required this.activeDate,
    required this.fiveGallonBottle,
  });

  factory DepositReportModel.fromMap(Map<String, dynamic> map) {
    DateTime? getDate(dynamic ts) {
      if (ts == null) return null;
      if (ts is Timestamp) return ts.toDate();
      if (ts is int) return DateTime.fromMillisecondsSinceEpoch(ts);
      if (ts is DateTime) return ts;
      return null;
    }

    Map<String, dynamic>? safeFiveGallonBottle;
    final data = map['FIVE_GALLON_BOTTLE'];
    if (data is Map) {
      safeFiveGallonBottle = Map<String, dynamic>.from(data);
    }

    return DepositReportModel(
      region: map["REGION"] ?? '',
      route: map["ROUTE_NUMBER"] ?? '',
      customerType: map["CUSTOMER_CATEGORY"] ?? '',
      customerName: map["CUSTOMER_NAME"] ?? '',
      customerID: map["CUSTOMER_ID"] ?? '',
      customerPhone: map["CUSTOMER_PHONE"] ?? '',
      serviceDay: map["DELIVERY_DAY"] is List
          ? (map["DELIVERY_DAY"] as List).join(', ')
          : (map["DELIVERY_DAY"]?.toString() ?? ""),
      dsrBottles: int.tryParse(map["DSR_BOTTLES"]?.toString() ?? '0') ?? 0,
      buildingName: map["BUILDING_NAME"] ?? '',
      buildingNumber: map["BUILDING_NUMBER"] ?? '',
      floor: map["FLOOR"] ?? '',
      roomNumber: map["ROOM_NUMBER"] ?? '',
      activeDate: getDate(map["ADDED_BY_DATE"]),
      fiveGallonBottle: safeFiveGallonBottle,
    );
  }
}

///customer consumption

/// ================= PRODUCT MODEL =================
class ProductModel {
  String name;
  int foc;
  String category;
  String imageUrl;
  int price;
  int quantity;
  String productId;
  int vatAmount;

  ProductModel({
    required this.name,
    required this.foc,
    required this.category,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    required this.productId,
    required this.vatAmount,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      name: map["NAME"] ?? '',
      foc: map["FOC"] ?? 0,
      category: map["CATEGORY"] ?? '',
      imageUrl: map["IMAGE_URL"] ?? '',
      price: (map["PRICE"] ?? 0).toInt(),
      quantity: (map["QUANTITY"] ?? 0).toInt(),
      productId: map["PRODUCT_ID"] ?? '',
      vatAmount: (map["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toInt(),
    );
  }
}

/// ================= COUPON MODEL =================
class CouponModelForCustomerConsumption {
  String couponId;
  String name;
  String imageUrl;
  int price;
  int quantity;
  int numberOfBottles;
  int vatAmount;
  String region;
  String symbol;
  int offer;
  int offerPrice;

  CouponModelForCustomerConsumption({
    required this.couponId,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    required this.numberOfBottles,
    required this.vatAmount,
    required this.region,
    required this.symbol,
    required this.offer,
    required this.offerPrice,
  });

  factory CouponModelForCustomerConsumption.fromMap(Map<String, dynamic> map) {
    return CouponModelForCustomerConsumption(
      couponId: map["COUPON_ID"] ?? '',
      name: map["NAME"] ?? '',
      imageUrl: map["IMAGE_URL"] ?? '',
      price: (map["PRICE"] ?? 0).toInt(),
      quantity: (map["QUANTITY"] ?? 0).toInt(),
      numberOfBottles: (map["NUMBER_OF_BOTTLES"] ?? 0).toInt(),
      vatAmount: (map["COUPON_VAT_AMOUNT_TOTAL"] ?? 0).toInt(),
      region: map["REGION"] ?? '',
      symbol: map["SYMBOL"] ?? '',
      offer: (map["OFFER"] ?? 0).toInt(),
      offerPrice: (map["OFFER_PRICE"] ?? 0).toInt(),
    );
  }
}

/// ================= FIVE GALLON MODEL =================
class FiveGallonBottleModelNew {
  int deposit;
  int depositPrice;
  int facility;
  int facilityPrice;
  int totalCount;
  int totalPrice;

  FiveGallonBottleModelNew({
    required this.deposit,
    required this.depositPrice,
    required this.facility,
    required this.facilityPrice,
    required this.totalCount,
    required this.totalPrice,
  });

  factory FiveGallonBottleModelNew.fromMap(Map<String, dynamic> map) {
    return FiveGallonBottleModelNew(
      deposit: (map["DEPOSIT"] ?? 0).toInt(),
      depositPrice: (map["DEPOSIT_PRICE"] ?? 0).toInt(),
      facility: (map["FACILITY"] ?? 0).toInt(),
      facilityPrice: (map["FACILITY_PRICE"] ?? 0).toInt(),
      totalCount: (map["TOTAL_COUNT"] ?? 0).toInt(),
      totalPrice: (map["TOTAL_PRICE"] ?? 0).toInt(),
    );
  }
}

/// ================= MAIN CUSTOMER MODEL =================
class CustomerConsumptionReportModel {
  int? serialNumber;
  String region;
  String route;
  int totalConsumption;
  String customerType;
  String customerName;
  String customerID;
  String customerPhone;
  String serviceDay;
  int dsrBottles;
  String buildingName;
  String buildingNumber;
  String floor;
  String roomNumber;
  String agreementType;
  DateTime? activeDate;

  int focBottles;
  int mFocBottles;

  // ✅ New fields
  List<String> productCategories;
  int productCount;
  int petBottleFocCount;

  FiveGallonBottleModelNew? fiveGallonBottle;
  List<ProductModel> products;
  List<CouponModelForCustomerConsumption> coupons;

  CustomerConsumptionReportModel({
    this.serialNumber,
    required this.region,
    required this.route,
    required this.totalConsumption,
    required this.customerType,
    required this.customerName,
    required this.customerID,
    required this.customerPhone,
    required this.serviceDay,
    required this.dsrBottles,
    required this.buildingName,
    required this.buildingNumber,
    required this.floor,
    required this.roomNumber,
    required this.agreementType,
    required this.activeDate,
    required this.focBottles,
    required this.mFocBottles,
    required this.productCategories, // ✅
    required this.productCount, // ✅
    required this.petBottleFocCount, // ✅
    required this.fiveGallonBottle,
    required this.products,
    required this.coupons,
  });

  factory CustomerConsumptionReportModel.fromMap(Map<String, dynamic> map) {
    DateTime? getDate(dynamic ts) {
      if (ts == null) return null;
      if (ts is Timestamp) return ts.toDate();
      if (ts is int) return DateTime.fromMillisecondsSinceEpoch(ts);
      if (ts is DateTime) return ts;
      return null;
    }

    /// ===== Extract PRODUCTS =====
    List<ProductModel> productList = [];
    if (map["PRODUCTS"] != null) {
      Map<String, dynamic> productsMap =
          Map<String, dynamic>.from(map["PRODUCTS"]);
      productsMap.forEach((key, value) {
        productList.add(ProductModel.fromMap(Map<String, dynamic>.from(value)));
      });
    }

    /// ===== Extract COUPON_DATA =====
    List<CouponModelForCustomerConsumption> couponList = [];
    if (map["COUPON_DATA"] != null) {
      Map<String, dynamic> couponMap =
          Map<String, dynamic>.from(map["COUPON_DATA"]);
      couponMap.forEach((key, value) {
        couponList.add(CouponModelForCustomerConsumption.fromMap(
            Map<String, dynamic>.from(value)));
      });
    }

    /// ===== Extract FIVE_GALLON_BOTTLE =====
    FiveGallonBottleModelNew? fiveGallon;
    if (map["FIVE_GALLON_BOTTLE"] != null) {
      fiveGallon = FiveGallonBottleModelNew.fromMap(
          Map<String, dynamic>.from(map["FIVE_GALLON_BOTTLE"]));
    }

    return CustomerConsumptionReportModel(
      productCategories: map['PRODUCT_CATEGORIES'] is List
          ? List<String>.from(map['PRODUCT_CATEGORIES'])
          : [],
      agreementType: map["AGREEMENT_TYPE"] ?? '',
      region: map["REGION"] ?? '',
      route: map["ROUTE_NUMBER"] is List
          ? (map["ROUTE_NUMBER"] as List).first.toString()
          : map["ROUTE_NUMBER"] ?? '',
      totalConsumption: (map["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toInt(),
      customerType: map["CUSTOMER_CATEGORY"] ?? '',
      customerName: map["CUSTOMER_NAME"] ?? '',
      customerID: map["CUSTOMER_ID"] ?? '',
      customerPhone: map["CUSTOMER_PHONE"] ?? '',
      serviceDay: map['DELIVERY_DAY'] is List
          ? (map['DELIVERY_DAY'] as List).join(', ')
          : map['DELIVERY_DAY']?.toString() ?? "",
      dsrBottles: (map["DSR_BOTTLES"] ?? 0).toInt(),
      buildingName: map["BUILDING_NAME"] ?? '',
      buildingNumber: map["BUILDING_NUMBER"] is List
          ? (map["BUILDING_NUMBER"] as List).first.toString()
          : map["BUILDING_NUMBER"] ?? '',
      floor: map["FLOOR"] is List
          ? (map["FLOOR"] as List).first.toString()
          : map["FLOOR"] ?? '',
      roomNumber: map["ROOM_NUMBER"] is List
          ? (map["ROOM_NUMBER"] as List).first.toString()
          : map["ROOM_NUMBER"] ?? '',
      activeDate: getDate(map["ADDED_BY_DATE"]),
      focBottles: (map["FOC_BOTTLES"] ?? 0).toInt(),
      mFocBottles: (map["M_FOC_BOTTLES"] ?? 0).toInt(),
      productCount: (map["PRODUCT_COUNT"] ?? 0).toInt(),
      petBottleFocCount: (map["PET_BOTTLE_FOC_COUNT"] ?? 0).toInt(),
      fiveGallonBottle: fiveGallon,
      products: productList,
      coupons: couponList,
    );
  }
}
