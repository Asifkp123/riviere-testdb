import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

class PetBottleDiscountModel {
  final String docId;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String customerCategory;
  final String buildingName;
  final String buildingNumber;
  final String roomNumber;
  final String floor;
  final num requiredBottles;
  final num customerPrice;
  final String route;
  final String logId;
  final String region;
  final String regionId;
  final String routeNumber;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final DateTime? addedByDate;
  final String approvalStatus;
  final int addedByDateMillis;
  final String approvedRejectedByName;
  final String approvedRejectedRemarks;
  final List<DiscountedProductModel> products;

  PetBottleDiscountModel({
    required this.docId,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerCategory,
    required this.buildingName,
    required this.buildingNumber,
    required this.roomNumber,
    required this.floor,
    required this.requiredBottles,
    required this.customerPrice,
    required this.route,
    required this.logId,
    required this.region,
    required this.regionId,
    required this.routeNumber,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedByDate,
    required this.approvalStatus,
    required this.addedByDateMillis,
    required this.approvedRejectedByName,
    required this.approvedRejectedRemarks,
    required this.products,
  });

  factory PetBottleDiscountModel.fromMap(
      Map<String, dynamic> map,
      String status,
      ) {
    Map<String, dynamic> productsMap =
    Map<String, dynamic>.from(map['PRODUCTS'] ?? {});

    List<DiscountedProductModel> filteredProducts = [];

    productsMap.forEach((key, value) {
      final productData = Map<String, dynamic>.from(value);
      final String dbStatus =
          (productData['APPROVAL_STATUS'] as String? ?? '').toUpperCase();

      if (status.isEmpty || dbStatus == status.toUpperCase()) {
        filteredProducts.add(
          DiscountedProductModel.fromMap(productData),
        );
      }
    });

    return PetBottleDiscountModel(
      docId: map['DOC_ID'] ?? '',
      customerId: map['CUSTOMER_ID'] ?? '',
      customerName: map['CUSTOMER_NAME'] ?? '',
      customerPhone: map['CUSTOMER_PHONE'] ?? '',
      customerCategory: map['CUSTOMER_CATEGORY'] ?? '',
      buildingName: map['BUILDING_NAME'] ?? '',
      buildingNumber: map['BUILDING_NUMBER'] ?? '',
      roomNumber: map['ROOM_NUMBER'] ?? '',
      floor: map['FLOOR'] ?? '',
      requiredBottles: map['REQUIRED_BOTTLES'] ?? 0,
      customerPrice: map['CUSTOMER_PRICE'] ?? 0,
      route: map['ROUTE_NUMBER'] ?? '',
      logId: map['LOG_ID'] ?? '',
      region: map['REGION'] ?? '',
      regionId: map['REGION_ID'] ?? '',
      routeNumber: map['ROUTE_NUMBER'] ?? '',
      addedById: map['ADDED_BY_ID'] ?? '',
      addedByName: map['ADDED_BY_NAME'] ?? '',
      addedByPhone: map['ADDED_BY_PHONE'] ?? '',
      addedByDate: (map['ADDED_BY_DATE'] as Timestamp?)?.toDate(),
      approvalStatus: status,
      addedByDateMillis: map['ADDED_BY_DATE_MILLIS'] ?? 0,
      approvedRejectedByName: map['APPROVED_REJECTED_BY_NAME'] ?? '',
      approvedRejectedRemarks: map['APPROVED_REJECTED_REMARKS'] ?? '',
      products: filteredProducts,
    );
  }}

class DiscountedProductModel {
  final String productId;
  final String productName;
  final double actualPrice;
  double productPrice;
  final double discountAmount;
  final String discountPercentage;
  int count;
  final double totalEditedAmount;
  final double totalActualAmount;
  final String plan;
  final String approvalStatus;

  late TextEditingController priceController;

  DiscountedProductModel({
    required this.productId,
    required this.productName,
    required this.actualPrice,
    required this.productPrice,
    required this.discountAmount,
    required this.discountPercentage,
    required this.count,
    required this.totalEditedAmount,
    required this.totalActualAmount,
    required this.plan,
    required this.approvalStatus,
  }) {
    priceController =
        TextEditingController(text: productPrice.toStringAsFixed(2));
  }

  factory DiscountedProductModel.fromMap(Map<String, dynamic> map) {
    return DiscountedProductModel(
      productId: map['PRODUCT_ID'] ?? '',
      productName: map['PRODUCT_NAME'] ?? '',
      actualPrice: (map['ACTUAL_PRICE'] ?? 0).toDouble(),
      productPrice: (map['PRODUCT_PRICE'] ?? 0).toDouble(),
      discountAmount: (map['DISCOUNT_AMOUNT'] ?? 0).toDouble(),
      discountPercentage: map['DISCOUNT_PERCENTAGE'] ?? '0',
      count: map['COUNT'] ?? 0,
      totalEditedAmount: (map['TOTAL_EDITED_AMOUNT'] ?? 0).toDouble(),
      totalActualAmount: (map['TOTAL_ACTUAL_AMOUNT'] ?? 0).toDouble(),
      plan: map['PLAN'] ?? '',
      approvalStatus: map['APPROVAL_STATUS'] ?? '',
    );
  }

}
