import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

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

  final String customerEmail;

  final String customerType;
  final String customerCategory;
  final String petBottleCustomer;
  final String creditCustomer;
  final Map<String, dynamic>? petBottleProducts;

  String get customerCodeOrId =>
      customerCode.trim().isNotEmpty ? customerCode.trim() : customerId;

  String get determinedCustomerType {
    final pet = petBottleCustomer.trim().toUpperCase();
    final credit = creditCustomer.trim().toUpperCase();
    if (pet == 'YES') {
      return 'Pet Customer';
    } else if (credit == 'YES') {
      return 'Credit Customer';
    } else if ((pet == 'NO' || pet.isEmpty) && (credit == 'NO' || credit.isEmpty)) {
      if (hasOneTimeProduct) {
        return 'One Time Customer';
      }
    }
    return '';
  }

  bool get hasOneTimeProduct {
    if (products != null) {
      for (var val in products!.values) {
        if (val is Map) {
          final plan = val['PLAN']?.toString().trim().toLowerCase();
          if (plan == 'one time' || plan == 'one-time' || plan == 'one - time') {
            return true;
          }
        }
      }
    }
    if (petBottleProducts != null) {
      for (var val in petBottleProducts!.values) {
        if (val is Map) {
          final plan = val['PLAN']?.toString().trim().toLowerCase();
          if (plan == 'one time' || plan == 'one-time' || plan == 'one - time') {
            return true;
          }
        }
      }
    }
    return false;
  }

  final String route;

  final String region;

  final String buildingName;

  final String buildingNumber;

  final String addedById;

  final String addedByName;

  final String addedByPhone;

  final String addedByType;

  final String referralByName;

  final String referralByStaffType;

  final double totalPrice;

  final double returnAmount;

  final int dsrBottle;

  final int filledFiveGallonBottle;

  final int requiredBottle;

  final int addedByDateMillis;

  final Map<String, dynamic>? products;

  final Map<String, dynamic>? fiveGallonBottle;

  Map<String, dynamic>? inHandProducts;

  final String remark;

  final String serviceDay;

  final String streetName;

  final int extraDeposit;

  final int extraFacility;

  final String totalAmountOFFiveGallonFacility;

  final int focBottles;
  String get derivedSaleType {
    if (fiveGallonBottle == null) return "";

    final List<String> types = [];
    if ((fiveGallonBottle?["DEPOSIT"] ?? 0) > 0) types.add("DEPOSIT");
    if ((fiveGallonBottle?["FACILITY"] ?? 0) > 0) types.add("FACILITY");

    return types.join(", ");
  }
  String get addedByDateString {
    if (addedByDateMillis == 0) return '';
    final dt = DateTime.fromMillisecondsSinceEpoch(addedByDateMillis);
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(dt);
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

    required this.customerEmail,

    required this.customerType,
    String? customerCategory,
    this.petBottleCustomer = '',
    this.creditCustomer = '',
    this.petBottleProducts,

    required this.route,

    required this.region,

    required this.buildingName,

    required this.buildingNumber,

    required this.addedById,

    required this.addedByName,

    required this.addedByPhone,

    required this.addedByType,

    this.referralByName = '',

    this.referralByStaffType = '',

    required this.totalPrice,

    this.returnAmount = 0.0,

    required this.dsrBottle,

    required this.filledFiveGallonBottle,

    required this.requiredBottle,

    required this.addedByDateMillis,

    this.products,

    this.fiveGallonBottle,

    this.inHandProducts,

    required this.remark,

    required this.serviceDay,

    required this.streetName,

    int? extraDeposit,

    int? extraFacility,

    int? focBottles,
})  : customerCategory = (customerCategory != null && customerCategory.isNotEmpty)
          ? customerCategory
          : customerType,
      extraDeposit = extraDeposit ?? fiveGallonBottle?["DEPOSIT"] ?? 0,
      extraFacility = extraFacility ?? fiveGallonBottle?["FACILITY"] ?? 0,
      totalAmountOFFiveGallonFacility = _calculateTotalAmount(fiveGallonBottle),
      focBottles = focBottles ?? 0;

factory ServiceAgreementModel.fromMap(Map<String, dynamic> map, int index) {
// 1. Process nested data first
final rawBottles = map['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>?;
final bottleData = _parseBottleData(rawBottles);
final cat = map['CUSTOMER_CATEGORY']?.toString() ??
    map['customerCategory']?.toString() ??
    map['CUSTOMER_TYPE']?.toString() ??
    '';
final pet = map['PET_BOTTLE_CUSTOMER']?.toString() ??
    map['petBottleCustomer']?.toString() ??
    '';
final credit = map['CREDIT_CUSTOMER']?.toString() ??
    map['creditCustomer']?.toString() ??
    '';
final petProds = map['PET_BOTTLE_PRODUCTS'] != null
    ? Map<String, dynamic>.from(map['PET_BOTTLE_PRODUCTS'])
    : null;

// 2. Return model using a helper for type-safe parsing
return ServiceAgreementModel(
serialNumber: _toInt(map['serialNumber'], index + 1),
floorNumber: map['FLOOR']?.toString(),
roomNumber: map['ROOM_NUMBER']?.toString(),
agreementId: map['AGREEMENT_ID']?.toString() ?? '',
agreementType: map['AGREEMENT_TYPE']?.toString() ?? '',
customerId: map['CUSTOMER_ID']?.toString() ?? map['customerId']?.toString() ?? '',
customerCode: map['CUSTOMER_CODE']?.toString() ??
    map['customerCode']?.toString() ??
    map['CUST_CODE']?.toString() ??
    map['CUSTOMER_NUMBER']?.toString() ??
    '',
customerName: map['CUSTOMER_NAME']?.toString() ?? '',
customerPhone: map['CUSTOMER_PHONE']?.toString() ?? '',
customerEmail: map['EMAIL_ID']?.toString() ?? '',
customerType: cat,
customerCategory: cat,
petBottleCustomer: pet,
creditCustomer: credit,
petBottleProducts: petProds,
route: map['ROUTE_NUMBER']?.toString() ?? '',
region: map['REGION']?.toString() ?? '',
buildingName: map['BUILDING_NAME']?.toString() ?? '',
buildingNumber: map['BUILDING_NUMBER']?.toString() ?? '',
addedById: map['ADDED_BY_ID']?.toString() ?? '',
addedByName: map['ADDED_BY_NAME']?.toString() ??
    map['addedByName']?.toString() ??
    map['salesManName']?.toString() ??
    '',
addedByPhone: map['ADDED_BY_PHONE']?.toString() ?? '',
totalPrice: _toDouble(map['TOTAL_PRICE']),
returnAmount: _toDouble(map['RETURN_AMOUNT'] ?? map['returnAmount']),
dsrBottle: _toInt(map['DSR_BOTTLES']),
filledFiveGallonBottle: _toInt(map['FILLED_FIVE_GALLON_BOTTLE']),
requiredBottle: _toInt(map['REQUIRED_BOTTLES']),
addedByDateMillis: _parseAddedByDateToMillis(map['ADDED_BY_DATE'], map['ADDED_BY_DATE_MILLIS']),
products: map['PRODUCTS'] != null ? Map<String, dynamic>.from(map['PRODUCTS']) : null,
fiveGallonBottle: bottleData,
remark: map['remark']?.toString() ?? map['CANCELLED_REMARKS']?.toString() ?? '',
serviceDay: _formatServiceDay(map['DELIVERY_DAY']),
streetName: map['STREET']?.toString() ?? map['STREET_NAME']?.toString() ?? '',
addedByType: map["ADDED_ADMIN_TYPE"]?.toString() ??
    map["addedByType"]?.toString() ??
    map["addedAdminType"]?.toString() ??
    map["staffType"]?.toString() ??
    '',
referralByName: _resolveFirstNonEmpty([
  map['REFERAL_BY_NAME'],
  map['referalByName'],
  map['REFERRAL_BY_NAME'],
  map['referralByName'],
  map['ADDED_BY_NAME'],
  map['addedByName'],
  map['salesManName'],
]),
referralByStaffType: _resolveFirstNonEmpty([
  map['REFERAL_BY_STAFF_TYPE'],
  map['referalByStaffType'],
  map['REFERRAL_BY_STAFF_TYPE'],
  map['referralByStaffType'],
  map['ADDED_ADMIN_TYPE'],
  map['addedByType'],
  map['addedAdminType'],
  map['staffType'],
]),
focBottles: _toInt(map['FOC_BOTTLES']),
);
}

// --- Helper Methods to reduce "Stuck" code ---

/// Returns the first non-null, non-empty value (ignoring literal `'null'`), or `''`.
static String _resolveFirstNonEmpty(List<dynamic> candidates) {
  for (final item in candidates) {
    if (item == null) continue;
    final value = item.toString().trim();
    if (value.isNotEmpty && value.toLowerCase() != 'null') {
      return value;
    }
  }
  return '';
}

static Map<String, dynamic>? _parseBottleData(Map<String, dynamic>? data) {
if (data == null) return null;
return {
"DEPOSIT": data["DEPOSIT"] ?? 0,
"FACILITY": data["FACILITY"] ?? 0,
"TOTAL_PRICE": data["TOTAL_PRICE"] ?? 0,
"TOTAL_COUNT": data["TOTAL_COUNT"] ?? 0,
"DEPOSIT_PRICE": data["DEPOSIT_PRICE"] ?? 0,
"FACILITY_PRICE": data["FACILITY_PRICE"] ?? 0,
};
}

static String _formatServiceDay(dynamic day) {
if (day is List) return day.join(', ');
return day?.toString() ?? '';
}

static int _toInt(dynamic val, [int defaultValue = 0]) {
if (val is int) return val;
return int.tryParse(val?.toString() ?? '') ?? defaultValue;
}

static double _toDouble(dynamic val) {
if (val is num) return val.toDouble();
return double.tryParse(val?.toString() ?? '') ?? 0.0;
}

static String _calculateTotalAmount(Map<String, dynamic>? bottles) {
if (bottles == null) return "0.00 AED";
final int dep = _toInt(bottles["DEPOSIT"]);
final double price = _toDouble(bottles["DEPOSIT_PRICE"]);
return "${(dep * price).toStringAsFixed(2)} AED";
}

static int _parseAddedByDateToMillis(dynamic addedByDateVal, dynamic addedByDateMillisVal) {
  int millis = _toInt(addedByDateMillisVal);
  if (millis > 0) {
    return millis;
  }

  if (addedByDateVal == null) return 0;

  if (addedByDateVal is int) {
    return addedByDateVal;
  }
  if (addedByDateVal is Timestamp) {
    return addedByDateVal.millisecondsSinceEpoch;
  }

  final String dateStr = addedByDateVal.toString().trim();
  if (dateStr.isEmpty) return 0;

  // 1. Try standard DateTime.tryParse (handles "2026-06-10 08:39:24", etc.)
  DateTime? parsed = DateTime.tryParse(dateStr);
  if (parsed != null) {
    return parsed.millisecondsSinceEpoch;
  }

  // 2. Try parsing human-readable format like "June 8, 2026 at 8:50:29 PM UTC+5:30"
  try {
    final normalized = dateStr.replaceAll(RegExp(r'\s+'), ' ');
    final match = RegExp(
      r'^([A-Za-z]+)\s+(\d{1,2}),\s+(\d{4})\s+at\s+(\d{1,2}):(\d{2}):(\d{2})\s*([APMapm]{2})',
      caseSensitive: false,
    ).firstMatch(normalized);

    if (match != null) {
      final monthStr = match.group(1)!;
      final day = int.parse(match.group(2)!);
      final year = int.parse(match.group(3)!);
      int hour = int.parse(match.group(4)!);
      final minute = int.parse(match.group(5)!);
      final second = int.parse(match.group(6)!);
      final amPm = match.group(7)!.toUpperCase();

      if (amPm == 'PM' && hour < 12) {
        hour += 12;
      } else if (amPm == 'AM' && hour == 12) {
        hour = 0;
      }

      final monthMap = {
        'january': 1, 'jan': 1,
        'february': 2, 'feb': 2,
        'march': 3, 'mar': 3,
        'april': 4, 'apr': 4,
        'may': 5,
        'june': 6, 'jun': 6,
        'july': 7, 'jul': 7,
        'august': 8, 'aug': 8,
        'september': 9, 'sep': 9, 'sept': 9,
        'october': 10, 'oct': 10,
        'november': 11, 'nov': 11,
        'december': 12, 'dec': 12,
      };

      final month = monthMap[monthStr.toLowerCase()];
      if (month != null) {
        int offsetHours = 0;
        int offsetMinutes = 0;
        bool isUtc = false;

        final tzMatch = RegExp(r'UTC([+-])(\d{1,2}):(\d{2})').firstMatch(normalized);
        if (tzMatch != null) {
          isUtc = true;
          final sign = tzMatch.group(1) == '+' ? 1 : -1;
          offsetHours = sign * int.parse(tzMatch.group(2)!);
          offsetMinutes = sign * int.parse(tzMatch.group(3)!);
        } else if (normalized.toUpperCase().contains('UTC') || normalized.toUpperCase().contains('GMT')) {
          isUtc = true;
        }

        if (isUtc) {
          final utcTime = DateTime.utc(year, month, day, hour, minute, second);
          final adjusted = utcTime.subtract(Duration(hours: offsetHours, minutes: offsetMinutes));
          return adjusted.millisecondsSinceEpoch;
        } else {
          return DateTime(year, month, day, hour, minute, second).millisecondsSinceEpoch;
        }
      }
    }
  } catch (e) {
    print("Error parsing human date string '$dateStr': $e");
  }

  return 0;
}
}

class ServiceAgreementSummaryModel {
  int serialNumber;
  final String region;
  final String? addedByStaffId;
  final String addedByStaffType;
  final String addedByStaffName;
  final int newCount;
  final int cancelCount;
  final int newRegisterCancel;

  ServiceAgreementSummaryModel({
    this.serialNumber = 0,
    required this.region,
    this.addedByStaffId,
    required this.addedByStaffType,
    required this.addedByStaffName,
    required this.newCount,
    required this.cancelCount,
    required this.newRegisterCancel,
  });

  factory ServiceAgreementSummaryModel.fromMap(
    Map<String, dynamic> map, [
    int index = 0,
  ]) {
    return ServiceAgreementSummaryModel(
      serialNumber: index + 1,
      region: (map['region'] ?? '-').toString(),
      addedByStaffId: map['addedByStaffId']?.toString(),
      addedByStaffType: (map['addedByStaffType'] ?? '-').toString(),
      addedByStaffName: (map['addedByStaffName'] ?? '-').toString(),
      newCount: (map['newCount'] is num) ? (map['newCount'] as num).toInt() : int.tryParse(map['newCount']?.toString() ?? '0') ?? 0,
      cancelCount: (map['cancelCount'] is num) ? (map['cancelCount'] as num).toInt() : int.tryParse(map['cancelCount']?.toString() ?? '0') ?? 0,
      newRegisterCancel: (map['newRegisterCancel'] is num) ? (map['newRegisterCancel'] as num).toInt() : int.tryParse(map['newRegisterCancel']?.toString() ?? '0') ?? 0,
    );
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
  final String? technicianName;
  final String? technicianId;
  final String? productSerialNumber;
  final String? damageReason;
  final String? serviceAmount;
  final List<SparePartModel> spareParts;
  final DateTime? pickupDate;
  final DateTime? pendingDate;
  final DateTime? postponedDate;
  final DateTime? servicedDate;
  final DateTime? returnedDate;
  final DateTime? damageDate;
  final String? addedBy;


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
    required this.addedBy,
  });

  factory ServiceRequestModel.fromMap(Map<String, dynamic> map) {
    DateTime? getDate(dynamic ts) {
      if (ts == null) return null;
      if (ts is Timestamp) return ts.toDate();
      if (ts is int) {
        return DateTime.fromMillisecondsSinceEpoch(ts > 1e11 ? ts : ts * 1000);
      }
      if (ts is DateTime) return ts;
      if (ts is String) return DateTime.tryParse(ts);
      if (ts is Map && ts['_seconds'] != null) {
        final sec = int.tryParse(ts['_seconds'].toString()) ?? 0;
        final nano = int.tryParse(ts['_nanoseconds']?.toString() ?? '0') ?? 0;
        return DateTime.fromMillisecondsSinceEpoch(sec * 1000 + (nano ~/ 1000000));
      }
      return null;
    }

    // Technician details
    final technicianName =
        map['SERVICED_USER_NAME']?.toString() ??
            map['IN_PROGRESS_USER_NAME']?.toString();

    final technicianId =
        map['SERVICED_USER_ID']?.toString() ??
            map['IN_PROGRESS_USER_ID']?.toString();

    // Spare parts
    final rawSpares = map['SPARE_PARTS_LIST'];
    final List<SparePartModel> spareParts = rawSpares is List
        ? rawSpares
        .whereType<Map<String, dynamic>>()
        .map((e) => SparePartModel.fromMap(e))
        .toList()
        : [];

    return ServiceRequestModel(
      complaint: map['MAIN_ISSUE']?.toString() ?? '',
      complaintBrief: map['COMPLAINT_BRIEF']?.toString() ?? '',
      customerName: map['CUSTOMER_NAME']?.toString() ?? '',
      customerId: map['CUSTOMER_ID']?.toString() ?? '',
      region: map['REGION']?.toString() ?? '',
      route: map['ROUTE_NUMBER']?.toString() ?? '',
      salesMan: map['PICKED_UP_BY']?.toString() ?? '',

      technicianName: technicianName,
      technicianId: technicianId,

      productSerialNumber:
      map['SERIAL_NUMBER']?.toString(),

      damageReason:
      map['DAMAGE_REASON']?.toString(),

      serviceAmount:
      map['SERVICE_AMOUNT']?.toString(),

      spareParts: spareParts,

      pickupDate: getDate(map['PICKED_UP_TIMESTAMP']),
      pendingDate: getDate(map['PENDING_TIMESTAMP']),
      postponedDate: getDate(map['POSTPONED_DATE_TIME']),
      servicedDate: getDate(map['SERVICE_TIME']),
      returnedDate: getDate(map['RETURNED_TIME']),
      damageDate: getDate(map['DAMAGE_DATE']),

      products: Map<String, dynamic>.from(
        map['PRODUCTS'] ?? {},
      ),
      addedBy:   map['ADDED_ADMIN_NAME']?.toString(),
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
      if (ts is int) {
        return DateTime.fromMillisecondsSinceEpoch(ts > 1e11 ? ts : ts * 1000);
      }
      if (ts is DateTime) return ts;
      if (ts is String) return DateTime.tryParse(ts);
      if (ts is Map && ts['_seconds'] != null) {
        final sec = int.tryParse(ts['_seconds'].toString()) ?? 0;
        final nano = int.tryParse(ts['_nanoseconds']?.toString() ?? '0') ?? 0;
        return DateTime.fromMillisecondsSinceEpoch(
            sec * 1000 + (nano ~/ 1000000));
      }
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
      customerID: (map["CUSTOMER_CODE"] != null &&
              map["CUSTOMER_CODE"].toString().trim().isNotEmpty)
          ? map["CUSTOMER_CODE"].toString().trim()
          : (map["customerCode"] != null &&
                  map["customerCode"].toString().trim().isNotEmpty)
              ? map["customerCode"].toString().trim()
              : (map["CUSTOMER_ID"]?.toString().trim() ??
                  map["customerId"]?.toString().trim() ??
                  ''),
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
  double unitPrice;
  int quantity;
  String productId;
  int vatAmount;
  String vatCategory;

  ProductModel({
    required this.name,
    required this.foc,
    required this.category,
    required this.imageUrl,
    required this.price,
    this.unitPrice = 0.0,
    required this.quantity,
    required this.productId,
    required this.vatAmount,
    this.vatCategory = '',
  });

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    final num? rawPrice = map["PRICE"] is num
        ? map["PRICE"] as num
        : num.tryParse(map["PRICE"]?.toString() ?? '');
    return ProductModel(
      name: map["NAME"] ?? '',
      foc: map["FOC"] ?? 0,
      category: map["CATEGORY"] ?? '',
      imageUrl: map["IMAGE_URL"] ?? '',
      price: (rawPrice ?? 0).toInt(),
      unitPrice: (rawPrice ?? 0).toDouble(),
      quantity: (map["QUANTITY"] ?? 0).toInt(),
      productId: map["PRODUCT_ID"] ?? '',
      vatAmount: (map["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toInt(),
      vatCategory: map["PRODUCT_VAT_CATEGORY"]?.toString() ?? '',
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
  String customerCategory;
  String actualCustomerType;
  String customerName;
  String customerID;
  String customerCode;
  String customerPhone;
  String serviceDay;
  double customerPrice;
  int dsrBottles;
  String buildingName;
  String buildingNumber;
  String floor;
  String roomNumber;
  String agreementType;
  String? activeDate;
  String? customerJoinedDate;

  int focBottles;
  int mFocBottles;
  int filledFiveGallonBottle;

  // ✅ New fields
  List<String> productCategories;
  int productCount;
  int petBottleFocCount;

  FiveGallonBottleModelNew? fiveGallonBottle;
  List<ProductModel> products;
  List<CouponModelForCustomerConsumption> coupons;
  String addedByName;
  String addedByDesignation;
  String referralByName;
  String referralByStaffType;
  String taxCategory;

  CustomerConsumptionReportModel({
    this.serialNumber,
    required this.region,
    required this.route,
    required this.totalConsumption,
    required this.customerType,
    this.customerCategory = '',
    this.actualCustomerType = '',
    required this.customerName,
    required this.customerID,
    this.customerCode = '',
    required this.customerPhone,
    required this.serviceDay,
    this.customerPrice = 0.0,
    required this.dsrBottles,
    required this.buildingName,
    required this.buildingNumber,
    required this.floor,
    required this.roomNumber,
    required this.agreementType,
    required this.activeDate,
    this.customerJoinedDate = '',
    required this.focBottles,
    required this.mFocBottles,
    this.filledFiveGallonBottle = 0,
    required this.productCategories, // ✅
    required this.productCount, // ✅
    required this.petBottleFocCount, // ✅
    required this.fiveGallonBottle,
    required this.products,
    required this.coupons,
    this.addedByName = '',
    this.addedByDesignation = '',
    this.referralByName = '',
    this.referralByStaffType = '',
    this.taxCategory = '',
  });

  String get displayCustomerCategory => customerCategory.trim().isNotEmpty
      ? customerCategory.trim()
      : (customerType.trim().isNotEmpty ? customerType.trim() : '-');

  String get displayCustomerType =>
      actualCustomerType.trim().isNotEmpty ? actualCustomerType.trim() : '-';

  factory CustomerConsumptionReportModel.fromMap(Map<String, dynamic> map) {
    String? getDate(dynamic ts) {
      if (ts == null) return null;

      DateTime? date;

      if (ts is Timestamp) {
        date = ts.toDate();
      } else if (ts is int) {
        date = DateTime.fromMillisecondsSinceEpoch(ts);
      } else if (ts is DateTime) {
        date = ts;
      } else if (ts is Map && ts.containsKey('_seconds')) {
        date = DateTime.fromMillisecondsSinceEpoch(
            ((ts['_seconds'] as num).toInt()) * 1000);
      } else if (ts is String) {
        date = DateTime.tryParse(ts);
      }

      if (date == null) return null;

      return DateFormat('dd MMM yyyy, hh:mm a').format(date); // e.g. 02:35 PM
    }

    String? getDateOnly(dynamic ts) {
      if (ts == null) return null;

      DateTime? date;

      if (ts is Timestamp) {
        date = ts.toDate();
      } else if (ts is int) {
        date = DateTime.fromMillisecondsSinceEpoch(ts);
      } else if (ts is DateTime) {
        date = ts;
      } else if (ts is Map && ts.containsKey('_seconds')) {
        date = DateTime.fromMillisecondsSinceEpoch(
            ((ts['_seconds'] as num).toInt()) * 1000);
      } else if (ts is String) {
        date = DateTime.tryParse(ts);
      }

      if (date == null) return null;

      return DateFormat('dd/MM/yyyy').format(date);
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

    int safeInt(dynamic val) {
      if (val == null) return 0;
      if (val is int) return val;
      if (val is double) return val.toInt();
      if (val is num) return val.toInt();
      return int.tryParse(val.toString()) ?? 0;
    }

    final int normalSold = safeInt(map["FILLED_FIVE_GALLON_BOTTLE"]);
    final int focSold = safeInt(map["FOC_BOTTLES"]);
    final int mFocSold = safeInt(map["M_FOC_BOTTLES"]);
    final int calculatedTotal = map["TOTAL_CONSUMPTION"] != null
        ? safeInt(map["TOTAL_CONSUMPTION"])
        : (normalSold + focSold + mFocSold);

    final String billAddedByName =
        (map['ADDED_BY_NAME'] ?? '').toString().trim();
    final String billAddedByDesignation =
        (map['ADDED_BY_DESIGNATION'] ?? '').toString().trim();

    String cleanVal(dynamic val) {
      if (val == null) return '';
      final s = val.toString().trim();
      return (s.toLowerCase() == 'null') ? '' : s;
    }

    String resolveFallbackHierarchy(List<dynamic> firstCandidates,
        List<dynamic> secondCandidates, String thirdLastFallback) {
      for (final item in firstCandidates) {
        final s = cleanVal(item);
        if (s.isNotEmpty) return s;
      }
      for (final item in secondCandidates) {
        final s = cleanVal(item);
        if (s.isNotEmpty) return s;
      }
      return cleanVal(thirdLastFallback);
    }

    // 1st: REFERAL_BY_STAFF_TYPE / REFERAL_BY_NAME
    // 2nd: ADDED_ADMIN_TYPE / ADDED_BY_NAME (from customer)
    // 3rd: At last only from collection BILLS (ADDED_BY_DESIGNATION / ADDED_BY_NAME)
    final String finalReferralByStaffType = resolveFallbackHierarchy(
      [
        map['REFERAL_BY_STAFF_TYPE'],
        map['referalByStaffType'],
        map['REFERRAL_BY_STAFF_TYPE'],
        map['referralByStaffType'],
      ],
      [
        map['CUSTOMER_ADDED_ADMIN_TYPE'],
        map['CUSTOMER_ADDED_TYPE'],
        map['ADDED_ADMIN_TYPE'],
        map['addedAdminType'],
      ],
      billAddedByDesignation.isNotEmpty
          ? billAddedByDesignation
          : cleanVal(map['ADDED_ADMIN_TYPE']),
    );

    final String finalReferralByName = resolveFallbackHierarchy(
      [
        map['REFERAL_BY_NAME'],
        map['referalByName'],
        map['REFERRAL_BY_NAME'],
        map['referralByName'],
      ],
      [
        map['CUSTOMER_ADDED_BY_NAME'],
        map['CUSTOMER_ADDED_NAME'],
        map['CUSTOMER_ADDED_BY'],
        map['customerAddedByName'],
      ],
      billAddedByName,
    );

    return CustomerConsumptionReportModel(
      productCategories: map['PRODUCT_CATEGORIES'] is List
          ? List<String>.from(map['PRODUCT_CATEGORIES'])
          : [],
      agreementType: map["AGREEMENT_TYPE"] ?? '',
      region: map["REGION"] ?? '',
      route: map["ROUTE_NUMBER"] is List
          ? (map["ROUTE_NUMBER"] as List).first.toString()
          : map["ROUTE_NUMBER"] ?? '',
      totalConsumption: calculatedTotal,
      customerType: map["CUSTOMER_TYPE"]?.toString() ??
          map["CUSTOMER_CATEGORY"]?.toString() ??
          '',
      customerCategory: map["CUSTOMER_CATEGORY"]?.toString() ?? '',
      actualCustomerType: map["CUSTOMER_TYPE"]?.toString() ??
          (map["CREDIT_CUSTOMER"] == "YES"
              ? "Credit Customer"
              : (map["ONE_TIME_CUSTOMER"] == "YES"
                  ? "One-time Customer"
                  : (map["PET_BOTTLE_CUSTOMER"] == "YES"
                      ? "Pet Bottle Customer"
                      : ""))),
      customerName: map["CUSTOMER_NAME"] ?? '',
      customerID: map["CUSTOMER_ID"] ?? '',
      customerCode: map["CUSTOMER_CODE"]?.toString() ?? '',
      customerPhone: map["CUSTOMER_PHONE"] ?? '',
      serviceDay: map['DELIVERY_DAY'] is List
          ? (map['DELIVERY_DAY'] as List).join(', ')
          : map['DELIVERY_DAY']?.toString() ?? "",
      customerPrice: (map["CUSTOMER_PRICE"] ?? 0.0).toDouble(),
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
      activeDate: getDate(map["ADDED_BY_DATE"]) ?? '',
      customerJoinedDate: getDateOnly(map["CUSTOMER_JOINED_DATE"] ??
              map["JOINED_DATE"] ??
              map["CUSTOMER_CREATED_DATE"]) ??
          (map["CUSTOMER_JOINED_DATE"]?.toString() ??
              map["JOINED_DATE"]?.toString() ??
              ''),
      focBottles: focSold,
      mFocBottles: mFocSold,
      filledFiveGallonBottle: normalSold,
      productCount: (map["PRODUCT_COUNT"] ?? 0).toInt(),
      petBottleFocCount: (map["PET_BOTTLE_FOC_COUNT"] ?? 0).toInt(),
      fiveGallonBottle: fiveGallon,
      products: productList,
      coupons: couponList,
      addedByName: billAddedByName,
      addedByDesignation: billAddedByDesignation.isNotEmpty
          ? billAddedByDesignation
          : cleanVal(map['ADDED_ADMIN_TYPE']),
      referralByName: finalReferralByName,
      referralByStaffType: finalReferralByStaffType,
      taxCategory: map['TAX_CATEGORY']?.toString() ?? '',
    );
  }
}
