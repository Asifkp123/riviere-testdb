import 'package:cloud_firestore/cloud_firestore.dart';

// --- WATER PRICE REQUEST MODEL (UPDATED) ---
class WaterPriceRequestModel {
  final String docId;
  final String customerId;
  final String customerCode;
  final String customerName;
  final String customerPhone;
  final String region;
  final String route;
  final String addedByName;
  final String addedByType;
  final double requestedPrice;
  final double currentPrice;
  final String approvalStatus;
  final DateTime? addedByDate;
  final String approvedByName;
  final double approvedPrice;
  final DateTime? approvedDate;

  String get displayCustomerId =>
      customerCode.trim().isNotEmpty ? customerCode : customerId;

  WaterPriceRequestModel({
    required this.docId,
    required this.customerId,
    this.customerCode = '',
    required this.customerName,
    required this.customerPhone,
    required this.region,
    required this.route,
    required this.addedByName,
    required this.addedByType,
    required this.requestedPrice,
    required this.currentPrice,
    required this.approvalStatus,
    this.addedByDate,
    required this.approvedByName,
    this.approvedPrice = 0.0,
    this.approvedDate,
  });

  factory WaterPriceRequestModel.fromMap(String id, Map<String, dynamic> data) {
    double reqPrice = 0.0;
    if (data['REJECTED_CUSTOMER_PRICE'] != null &&
        (data['REJECTED_CUSTOMER_PRICE'] as num).toDouble() > 0) {
      reqPrice = (data['REJECTED_CUSTOMER_PRICE'] as num).toDouble();
    } else if (data['DISCOUNT_PRICE'] != null &&
        (data['DISCOUNT_PRICE'] as num).toDouble() > 0) {
      reqPrice = (data['DISCOUNT_PRICE'] as num).toDouble();
    } else if (data['REQUESTED_PRICE'] != null &&
        (data['REQUESTED_PRICE'] as num).toDouble() > 0) {
      reqPrice = (data['REQUESTED_PRICE'] as num).toDouble();
    } else if (data['NEW_PRICE'] != null &&
        (data['NEW_PRICE'] as num).toDouble() > 0) {
      reqPrice = (data['NEW_PRICE'] as num).toDouble();
    } else {
      reqPrice = (data['CUSTOMER_PRICE'] as num?)?.toDouble() ?? 0.0;
    }

    final String status =
        (data['APPROVAL_STATUS']?.toString() ?? 'PENDING').toUpperCase();

    double appPrice = 0.0;
    if (data['APPROVED_PRICE'] != null &&
        (data['APPROVED_PRICE'] as num).toDouble() > 0) {
      appPrice = (data['APPROVED_PRICE'] as num).toDouble();
    } else if (data['APPROVED_AMOUNT'] != null &&
        (data['APPROVED_AMOUNT'] as num).toDouble() > 0) {
      appPrice = (data['APPROVED_AMOUNT'] as num).toDouble();
    } else if (status == 'APPROVED') {
      appPrice = reqPrice;
    }

    DateTime? appDate;
    final dateCandidates = [
      data['APPROVED_DATE'],
      data['APPROVED_TIME'],
      data['APPROVED_REJECTED_DATE'],
      data['APPROVED_REJECTED_DATE_MILLIS'],
      data['REJECTED_TIME'],
      data['REJECTED_DATE'],
    ];
    for (var candidate in dateCandidates) {
      appDate = _parseDateTime(candidate);
      if (appDate != null) break;
    }

    final String appByName = _extractFirstNonEmpty([
      data['APPROVED_BY_NAME'],
      data['APPROVED_REJECTED_BY_NAME'],
      data['AUTHORITY_NAME'],
      data['APPROVED_BY'],
      data['REJECTED_BY_NAME'],
      data['REJECTED_BY'],
    ]);

    return WaterPriceRequestModel(
      docId: id,
      customerId: data['CUSTOMER_ID']?.toString() ?? '',
      customerCode: data['CUSTOMER_CODE']?.toString() ?? '',
      customerName: data['CUSTOMER_NAME']?.toString() ?? '',
      customerPhone: data['CUSTOMER_PHONE']?.toString() ?? '',
      region: data['REGION']?.toString() ?? '',

      // ✅ Firestore Key: ROUTE_NUMBER
      route: data['ROUTE_NUMBER']?.toString() ?? data['ROUTE']?.toString() ?? '',

      addedByName: data['ADDED_BY_NAME']?.toString() ?? '',

      // ✅ Firestore Key: DED_ADMIN_TYPE (Staff Type)
      addedByType: data['DED_ADMIN_TYPE']?.toString() ??
          data['STAFF_TYPE']?.toString() ??
          data['ADDED_BY_JOBROLE']?.toString() ??
          '',

      // ✅ Firestore Key: CUSTOMER_PRICE / REJECTED_CUSTOMER_PRICE / DISCOUNT_PRICE (Requested Price)
      requestedPrice: reqPrice,

      currentPrice: (data['CURRENT_PRICE'] as num?)?.toDouble() ??
          (data['ACTUAL_PRICE'] as num?)?.toDouble() ??
          0.0,

      approvalStatus: status,

      addedByDate: _parseDateTime(data['ADDED_BY_DATE'] ??
          data['ADDED_BY_DATE_MILLIS'] ??
          data['ADDED_DATE']),

      approvedByName: appByName,
      approvedPrice: appPrice,
      approvedDate: appDate,
    );
  }

  void printAllDetails() {
    print('-----------------------------------------');
    print('💧 WATER PRICE REQUEST');
    print('Route: $route');
    print('Staff Type: $addedByType');
    print('Customer: $customerName');
    print('Price: Current: $currentPrice | Requested: $requestedPrice');
    print('Status: $approvalStatus');
    print('Approved By: $approvedByName');
    print('-----------------------------------------');
  }
}

// --- PET BOTTLE PRICE REQUEST MODEL (UPDATED) ---
class PetBottlePriceRequestModel {
  final String docId;
  final String customerId;
  final String customerCode;
  final String customerName;
  final String customerPhone;
  final String region;
  final String route;
  final String addedByName;
  final String addedByType;
  final String productName;
  final double requestedPrice;
  final double currentPrice;
  final String approvalStatus;
  final DateTime? addedByDate;
  final String approvedByName;
  final double approvedPrice;
  final DateTime? approvedDate;

  String get displayCustomerId =>
      customerCode.trim().isNotEmpty ? customerCode : customerId;

  PetBottlePriceRequestModel({
    required this.docId,
    required this.customerId,
    this.customerCode = '',
    required this.customerName,
    required this.customerPhone,
    required this.region,
    required this.route,
    required this.addedByName,
    required this.addedByType,
    required this.productName,
    required this.requestedPrice,
    required this.currentPrice,
    required this.approvalStatus,
    this.addedByDate,
    required this.approvedByName,
    this.approvedPrice = 0.0,
    this.approvedDate,
  });

  factory PetBottlePriceRequestModel.fromMap(
      String id, Map<String, dynamic> data, String productKey) {
    final String pKey = productKey.isNotEmpty
        ? productKey
        : (data['productKey']?.toString() ??
            data['PRODUCT_KEY']?.toString() ??
            '');

    // Products മാപ്പ് എടുക്കുമ്പോൾ Uppercase/Lowercase സുരക്ഷയ്ക്കായി
    final productsMap =
        Map<String, dynamic>.from(data['PRODUCTS'] ?? data['products'] ?? {});
    final productData =
        Map<String, dynamic>.from(productsMap[pKey] ?? {});

    final String status = (productData['APPROVAL_STATUS']?.toString() ??
            data['APPROVAL_STATUS']?.toString() ??
            'PENDING')
        .toUpperCase();

    final double reqPrice = (productData['REQUESTED_PRICE'] as num?)?.toDouble() ??
        (productData['PRODUCT_PRICE'] as num?)?.toDouble() ??
        (productData['PRICE'] as num?)?.toDouble() ??
        (data['REQUESTED_PRICE'] as num?)?.toDouble() ??
        (data['PRODUCT_PRICE'] as num?)?.toDouble() ??
        (data['CUSTOMER_PRICE'] as num?)?.toDouble() ??
        0.0;

    double appPrice = 0.0;
    if (productData['APPROVED_PRICE'] != null &&
        (productData['APPROVED_PRICE'] as num).toDouble() > 0) {
      appPrice = (productData['APPROVED_PRICE'] as num).toDouble();
    } else if (data['APPROVED_PRICE'] != null &&
        (data['APPROVED_PRICE'] as num).toDouble() > 0) {
      appPrice = (data['APPROVED_PRICE'] as num).toDouble();
    } else if (status == 'APPROVED') {
      appPrice = reqPrice;
    }

    DateTime? appDate;
    final dateCandidates = [
      productData['APPROVED_DATE'],
      productData['APPROVED_TIME'],
      productData['APPROVED_REJECTED_DATE'],
      productData['APPROVED_REJECTED_DATE_MILLIS'],
      data['APPROVED_DATE'],
      data['APPROVED_TIME'],
      data['APPROVED_REJECTED_DATE'],
      data['APPROVED_REJECTED_DATE_MILLIS'],
      data['REJECTED_TIME'],
      data['REJECTED_DATE'],
    ];
    for (var candidate in dateCandidates) {
      appDate = _parseDateTime(candidate);
      if (appDate != null) break;
    }

    final String appByName = _extractFirstNonEmpty([
      productData['APPROVED_BY_NAME'],
      productData['APPROVED_REJECTED_BY_NAME'],
      productData['APPROVED_BY'],
      productData['AUTHORITY_NAME'],
      data['APPROVED_BY_NAME'],
      data['APPROVED_REJECTED_BY_NAME'],
      data['AUTHORITY_NAME'],
      data['APPROVED_BY'],
      data['REJECTED_BY_NAME'],
      data['REJECTED_BY'],
    ]);

    return PetBottlePriceRequestModel(
      docId: id,
      customerId: data['CUSTOMER_ID']?.toString() ?? '',
      customerCode: data['CUSTOMER_CODE']?.toString() ?? '',
      customerName: data['CUSTOMER_NAME']?.toString() ?? '',
      customerPhone: data['CUSTOMER_PHONE']?.toString() ?? '',
      region: data['REGION']?.toString() ?? '',
      route: data['ROUTE_NUMBER']?.toString() ?? data['ROUTE']?.toString() ?? '',
      addedByName: data['ADDED_BY_NAME']?.toString() ?? '',
      addedByType: data['DED_ADMIN_TYPE']?.toString() ??
          data['STAFF_TYPE']?.toString() ??
          data['ADDED_BY_JOBROLE']?.toString() ??
          '',

      productName: productData['PRODUCT_NAME']?.toString() ??
          productData['NAME']?.toString() ??
          data['PRODUCT_NAME']?.toString() ??
          (productKey.isNotEmpty ? productKey : '—'),

      requestedPrice: reqPrice,

      currentPrice: (productData['CURRENT_PRICE'] as num?)?.toDouble() ??
          (productData['ACTUAL_PRICE'] as num?)?.toDouble() ??
          (data['ACTUAL_PRICE'] as num?)?.toDouble() ??
          (data['CURRENT_PRICE'] as num?)?.toDouble() ??
          0.0,

      approvalStatus: status,

      addedByDate: _parseDateTime(data['ADDED_BY_DATE'] ??
          data['ADDED_BY_DATE_MILLIS'] ??
          data['ADDED_DATE']),

      approvedByName: appByName,
      approvedPrice: appPrice,
      approvedDate: appDate,
    );
  }
}

String _extractFirstNonEmpty(List<dynamic> values) {
  for (var v in values) {
    if (v != null) {
      final str = v.toString().trim();
      if (str.isNotEmpty && str != 'null') {
        return str;
      }
    }
  }
  return '—';
}

DateTime? _parseDateTime(dynamic val) {
  if (val == null) return null;
  if (val is Timestamp) return val.toDate();
  if (val is int) return DateTime.fromMillisecondsSinceEpoch(val);
  if (val is Map && val['_seconds'] != null) {
    return DateTime.fromMillisecondsSinceEpoch((val['_seconds'] as int) * 1000);
  }
  if (val is String && val.isNotEmpty && val != 'null') {
    return DateTime.tryParse(val);
  }
  return null;
}
