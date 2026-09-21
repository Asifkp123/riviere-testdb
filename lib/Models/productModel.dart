// class ProductModel {
//   String productImage;
//   String productName;
//   String price;
//   int salesCount;
//   bool isSelected;
//   String plans;
//   String productCategory;
//
//
//   ProductModel(
//       this.productImage,
//       this.productName,
//       this.price,
//       this.salesCount,
//       this.isSelected,
//       this.plans,
//       this.productCategory,
//
//       );
// }

import 'package:flutter/cupertino.dart';

// class ProductModel {
//   String productId;
//   String productImage;
//   String productName;
//   double price;
//   int salesCount;
//   bool isSelected;
//   String plans;
//   String productCategory;
//   double offerPrice;
//   double offPrice;
//   String region;
//   TextEditingController productSaleQuantity;
//   TextEditingController productFacilityQuantity;
//   String? returnProductId;
//   ProductModel(
//       this.productId,
//       this.productImage,
//       this.productName,
//       this.price,
//       this.salesCount,
//       this.isSelected,
//       this.plans,
//       this.productCategory,
//       this.offerPrice,
//       this.offPrice,
//       this.region,
//       this.productSaleQuantity,
//       this.productFacilityQuantity,
//   this.returnProductId,
//       );
//
//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//           other is ProductModel && runtimeType == other.runtimeType && productId == other.productId;
//
//   @override
//   int get hashCode => productId.hashCode;
// }

import 'package:flutter/material.dart';
import 'dart:async';

class ProductModel {
  String productId;
  String productImage;
  String productName;
  double price;
  double editedPrice;
  int salesCount;
  int salesQty;
  int facilityQty;
  bool isSelected;
  String plans;
  String productCategory;
  double offerPrice;
  double offPrice;
  String region;
  TextEditingController productSaleQuantity;
  TextEditingController productFacilityQuantity;
  TextEditingController priceController;
  double? fetchedPrice;
  String? returnProductId;
  String approvalStatus;
  String focApprovalStatus;
  double? vatAmount;
  int focCount = 0;
  String productStatus;
  TextEditingController focController;
  TextEditingController salesCountController;
  Timer? removalDebounce;
  int? piecesCount;
  String taxType;
  ProductModel(
    this.productId,
    this.productImage,
    this.productName,
    this.price,
    this.salesCount,
    this.isSelected,
    this.plans,
    this.productCategory,
    this.offerPrice,
    this.offPrice,
    this.region,
    this.productSaleQuantity,
    this.productFacilityQuantity,
    this.fetchedPrice,
    this.returnProductId,
    this.approvalStatus,
    this.focApprovalStatus,
    this.vatAmount, {
    this.salesQty = 0,
    this.facilityQty = 0,
    this.productStatus = "Stand By",
    this.piecesCount,
        this.taxType = "EXCLUDING",
  })  : editedPrice = price,
        priceController = TextEditingController(text: price.toString()),
        focController = TextEditingController(text: '0'),
        salesCountController = TextEditingController(text: '1');
  ProductModel copyWith({
    String? productId,
    String? productImage,
    String? productName,
    double? price,
    double? editedPrice,
    int? salesCount,
    int? salesQty,
    int? facilityQty,
    bool? isSelected,
    String? plans,
    String? productCategory,
    double? offerPrice,
    double? offPrice,
    double? fetchedPrice,
    String? region,
    TextEditingController? productSaleQuantity,
    TextEditingController? productFacilityQuantity,
    TextEditingController? priceController,
    String? returnProductId,
    String? approvalStatus,
    String? focApprovalStatus,
    String? productStatus,
    int? piecesCount,
    String? taxType,
  }) {
    return ProductModel(
      productId ?? this.productId,
      productImage ?? this.productImage,
      productName ?? this.productName,
      price ?? this.price,
      salesCount ?? this.salesCount,
      isSelected ?? this.isSelected,
      plans ?? this.plans,
      productCategory ?? this.productCategory,
      offerPrice ?? this.offerPrice,
      offPrice ?? this.offPrice,
      region ?? this.region,
      productSaleQuantity ?? this.productSaleQuantity,
      productFacilityQuantity ?? this.productFacilityQuantity,
      fetchedPrice ?? this.fetchedPrice,
      returnProductId ?? this.returnProductId,
      approvalStatus ?? this.approvalStatus,
      focApprovalStatus ?? this.focApprovalStatus,
      vatAmount ?? this.vatAmount,
      salesQty: salesQty ?? this.salesQty,
      facilityQty: facilityQty ?? this.facilityQty,
      productStatus: productStatus ?? this.productStatus,
      piecesCount: piecesCount ?? this.piecesCount,
      taxType: taxType ?? this.taxType,
    )..priceController = priceController ?? this.priceController;
  }
}

class ExistingProductModel {
  String productId;
  String productImage;
  String productName;
  double price;
  int salesCount;
  bool isSelected;
  String plans;
  String productCategory;
  double offerPrice;
  double offPrice;
  String region;
  TextEditingController productSaleQuantity;
  TextEditingController productFacilityQuantity;

  ExistingProductModel(
    this.productId,
    this.productImage,
    this.productName,
    this.price,
    this.salesCount,
    this.isSelected,
    this.plans,
    this.productCategory,
    this.offerPrice,
    this.offPrice,
    this.region,
    this.productSaleQuantity,
    this.productFacilityQuantity,
  );

  @override
  String toString() {
    return '''
ExistingProductModel(
  productId: $productId,
  productImage: $productImage,
  productName: $productName,
  price: $price,
  salesCount: $salesCount,
  isSelected: $isSelected,
  plans: $plans,
  productCategory: $productCategory,
  offerPrice: $offerPrice,
  offPrice: $offPrice,
  region: $region,
  productSaleQuantity: ${productSaleQuantity.text},
  productFacilityQuantity: ${productFacilityQuantity.text}
)''';
  }
}

class SerialNumberModel {
  final String serialNumber;
  final String returnProductId;
  String saleType;
  final String productId;
  final String productName;
  final double productPrice;
  final String productImage;
  final String productCategory;
  final DateTime addedTime;
  final String addedByName;
  final String addedByRegion;
  final String? phoneNumber;
  final String? route;
  final String? routeId;
  final DateTime? saleDate;

  SerialNumberModel({
    required this.serialNumber,
    required this.returnProductId,
    required this.saleType,
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.productImage,
    required this.productCategory,
    required this.addedTime,
    required this.addedByName,
    required this.addedByRegion,
    this.phoneNumber,
    this.route,
    this.routeId,
    this.saleDate,
  });

  Map<String, dynamic> toFirebaseMap(
      String userId, String regionId, String jobRole) {
    String docId = DateTime.now().millisecondsSinceEpoch.toString();
    return {
      'SERIAL_NUMBER': serialNumber,
      'RETURN_PRODUCT_ID': returnProductId,
      'SALE_TYPE': saleType,
      'ADDED_TIME': addedTime,
      'ADDED_BY_ID': userId,
      'ADDED_BY_NAME': addedByName,
      'ADDED_BY_TYPE': jobRole,
      'PRODUCT_ID': productId,
      'PRODUCT_NAME': productName,
      'PRODUCT_PRICE': productPrice,
      'PRODUCT_IMAGE': productImage,
      'PRODUCT_CATEGORY_NAME': productCategory,
      'ADDED_BY_REGION': addedByRegion,
      'ADDED_BY_REGION_ID': regionId,
      'ADDED_BY_PHONE_NUMBER': phoneNumber ?? '',
      'ADDED_BY_ROUTE': route ?? '',
      'ADDED_BY_ROUTE_ID': routeId ?? '',
      'DOC_ID': docId,
      'SALE_DATE': (saleDate ?? DateTime.now()).toIso8601String(),
    };
  }
}

class ProductStockModel {
  String productId;
  String productName;
  String categoryId;
  String categoryName;
  int stockCount;

  ProductStockModel(
    this.productId,
    this.productName,
    this.categoryId,
    this.categoryName,
    this.stockCount,
  );
}

class ServiceProductModel {
  String productId;
  String productName;
  double price;
  String plans;
  String productCategory;
  String region;
  String serialNumber;
  String returnProductId;

  ServiceProductModel(
    this.productId,
    this.productName,
    this.price,
    this.plans,
    this.productCategory,
    this.region,
    this.serialNumber,
    this.returnProductId,
  );

  /// Convert Firestore map → Model
  factory ServiceProductModel.fromMap(Map<String, dynamic> data) {
    return ServiceProductModel(
      data['PRODUCT_ID'] ?? "",
      data['PRODUCT_NAME'] ?? "",
      (data['PRODUCT_PRICE'] as num?)?.toDouble() ?? 0.0,
      data['SALE_TYPE'] ?? "",
      data['PRODUCT_CATEGORY_NAME'] ?? "",
      data['CUSTOMER_REGION'] ?? "",
      data['SERIAL_NUMBER'] ?? "",
      data['RETURN_PRODUCT_ID'] ?? "",
    );
  }

  /// ✅ Convert Model → Firestore map
  Map<String, dynamic> toMap() {
    return {
      'PRODUCT_ID': productId,
      'PRODUCT_NAME': productName,
      'PRODUCT_PRICE': price,
      'SALE_TYPE': plans,
      'PRODUCT_CATEGORY_NAME': productCategory,
      'CUSTOMER_REGION': region,
      'SERIAL_NUMBER': serialNumber,
      'RETURN_PRODUCT_ID': returnProductId,
    };
  }

  /// Empty model
  factory ServiceProductModel.empty() {
    return ServiceProductModel("", "", 0.0, "", "", "", '', '');
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ServiceProductModel &&
          runtimeType == other.runtimeType &&
          productId == other.productId;

  @override
  int get hashCode => productId.hashCode;

  @override
  String toString() {
    return 'ProductsModelServiceRequest(productId: $productId, name: $productName, category: $productCategory, price: $price)';
  }
}

class SalesExecutiveDetailModel {
  String staffId;
  String staffName;
  String staffPhone;

  SalesExecutiveDetailModel(
    this.staffId,
    this.staffName,
    this.staffPhone,
  );
}

class RouteDataModel {
  String id;
  String routeNo;
  String regionName;
  String regionId;

  RouteDataModel(this.id, this.routeNo, this.regionName, this.regionId);
}

class PhoneOrderProductModel {
  final String productId;
  final String productImage;
  final String productName;
  final double price;
  final String productCategory;
  int quantity;

  PhoneOrderProductModel(
    this.productId,
    this.productImage,
    this.productName,
    this.price,
    this.productCategory,
    this.quantity,
  );
}
