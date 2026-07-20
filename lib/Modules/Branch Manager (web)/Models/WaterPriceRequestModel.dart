import 'package:cloud_firestore/cloud_firestore.dart';

// --- WATER PRICE REQUEST MODEL (UPDATED) ---
class WaterPriceRequestModel {
  final String docId;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String region;
  final String route;
  final String addedByName;
  final String addedByType;
  final double requestedPrice;
  final double currentPrice;
  final String approvalStatus;
  final String remark;
  final DateTime? addedByDate;
  final String approvedByName;

  WaterPriceRequestModel({
    required this.docId,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.region,
    required this.route,
    required this.addedByName,
    required this.addedByType,
    required this.requestedPrice,
    required this.currentPrice,
    required this.approvalStatus,
    required this.remark,
    this.addedByDate,
    required this.approvedByName,
  });

  factory WaterPriceRequestModel.fromMap(String id, Map<String, dynamic> data) {
    return WaterPriceRequestModel(
      docId: id,
      customerId: data['CUSTOMER_ID']?.toString() ?? '',
      customerName: data['CUSTOMER_NAME']?.toString() ?? '',
      customerPhone: data['CUSTOMER_PHONE']?.toString() ?? '',
      region: data['REGION']?.toString() ?? '',

      // ✅ Firestore Key: ROUTE_NUMBER
      route: data['ROUTE_NUMBER']?.toString() ?? '',

      addedByName: data['ADDED_BY_NAME']?.toString() ?? '',

      // ✅ Firestore Key: DED_ADMIN_TYPE (Staff Type)
      addedByType: data['DED_ADMIN_TYPE']?.toString() ?? '',

      // ✅ Firestore Key: CUSTOMER_PRICE (Requested Price)
      requestedPrice: (data['CUSTOMER_PRICE'] as num?)?.toDouble() ?? 0.0,

      currentPrice: (data['CURRENT_PRICE'] as num?)?.toDouble() ?? 0.0,

      approvalStatus:
          (data['APPROVAL_STATUS']?.toString() ?? 'PENDING').toUpperCase(),

      // ✅ Firestore Key: REMARKS
      remark: data['REMARKS']?.toString() ?? '',

      addedByDate: data['ADDED_BY_DATE'] is Timestamp
          ? (data['ADDED_BY_DATE'] as Timestamp).toDate()
          : null,

      // ✅ Firestore Key: AUTHORITY_NAME (Approved By)
      approvedByName: data['AUTHORITY_NAME']?.toString() ?? 'Not Approved',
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
    print('Remark: $remark');
    print('-----------------------------------------');
  }
}

// --- PET BOTTLE PRICE REQUEST MODEL (UPDATED) ---
class PetBottlePriceRequestModel {
  final String docId;
  final String customerId;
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
  final String remark;
  final DateTime? addedByDate;
  final String approvedByName;

  PetBottlePriceRequestModel({
    required this.docId,
    required this.customerId,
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
    required this.remark,
    this.addedByDate,
    required this.approvedByName,
  });

  factory PetBottlePriceRequestModel.fromMap(
      String id, Map<String, dynamic> data, String productKey) {
    // Products മാപ്പ് എടുക്കുമ്പോൾ Uppercase/Lowercase സുരക്ഷയ്ക്കായി
    final productsMap =
        Map<String, dynamic>.from(data['PRODUCTS'] ?? data['products'] ?? {});
    final productData =
        Map<String, dynamic>.from(productsMap[productKey] ?? {});

    return PetBottlePriceRequestModel(
      docId: id,
      customerId: data['CUSTOMER_ID']?.toString() ?? '',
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

      requestedPrice: (productData['REQUESTED_PRICE'] as num?)?.toDouble() ??
          (productData['PRODUCT_PRICE'] as num?)?.toDouble() ??
          (productData['PRICE'] as num?)?.toDouble() ??
          (data['PRODUCT_PRICE'] as num?)?.toDouble() ??
          (data['CUSTOMER_PRICE'] as num?)?.toDouble() ??
          0.0,

      currentPrice: (productData['CURRENT_PRICE'] as num?)?.toDouble() ??
          (productData['ACTUAL_PRICE'] as num?)?.toDouble() ??
          (data['ACTUAL_PRICE'] as num?)?.toDouble() ??
          (data['CURRENT_PRICE'] as num?)?.toDouble() ??
          0.0,

      approvalStatus: (productData['APPROVAL_STATUS']?.toString() ??
              data['APPROVAL_STATUS']?.toString() ??
              'PENDING')
          .toUpperCase(),

      remark: productData['REMARK']?.toString() ??
          productData['REMARKS']?.toString() ??
          data['REMARK']?.toString() ??
          data['REMARKS']?.toString() ??
          '',

      addedByDate: data['ADDED_BY_DATE'] is Timestamp
          ? (data['ADDED_BY_DATE'] as Timestamp).toDate()
          : null,

      approvedByName: productData['APPROVED_BY_NAME']?.toString() ??
          data['AUTHORITY_NAME']?.toString() ??
          'Not Approved',
    );
  }
}
