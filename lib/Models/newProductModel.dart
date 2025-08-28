import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

// Model class for Product
class NewProduct {
  String productId;
  String productName;
  String productCategoryName;
  String productCategoryId;
  String productImage;
  String productDescription;
  String addedBy;
  String addedByName;
  DateTime addedTime;
  Map<String, ProductPrice> productPrices;

  NewProduct({
    required this.productId,
    required this.productName,
    required this.productCategoryName,
    required this.productCategoryId,
    required this.productImage,
    required this.productDescription,
    required this.addedBy,
    required this.addedByName,
    required this.addedTime,
    required this.productPrices,
  });

  // Factory constructor to create Product from Firestore document
  factory NewProduct.fromFirestore(Map<String, dynamic> data, String id) {
    return NewProduct(
      productId: id,
      productName: data['PRODUCT_NAME'] ?? '',
      productCategoryName: data['PRODUCT_CATEGORY_NAME'] ?? '',
      productCategoryId: data['PRODUCT_CATEGORY_ID'] ?? '',
      productImage: data['PRODUCT_IMAGE'] ?? '',
      productDescription: data['PRODUCT_DESCRIPTION'] ?? '',
      addedBy: data['ADDED_BY'] ?? '',
      addedByName: data['ADDED_BY_NAME'] ?? '',
      addedTime: (data['ADDED_TIME'] as Timestamp?)?.toDate() ?? DateTime.now(),
      productPrices: (data['PRODUCT_PRICE'] as Map<String, dynamic>?)?.map(
            (key, value) => MapEntry(
          key,
          ProductPrice.fromMap(value as Map<String, dynamic>),
        ),
      ) ??
          {},
    );
  }




  // Convert Product to Firestore-compatible map
  Map<String, dynamic> toFirestore() {
    return {
      'PRODUCT_ID': productId,
      'PRODUCT_NAME': productName,
      'PRODUCT_CATEGORY_NAME': productCategoryName,
      'PRODUCT_CATEGORY_ID': productCategoryId,
      'PRODUCT_IMAGE': productImage,
      'PRODUCT_DESCRIPTION': productDescription,
      'ADDED_BY': addedBy,
      'ADDED_BY_NAME': addedByName,
      'ADDED_TIME': Timestamp.fromDate(addedTime),
      'PRODUCT_PRICE': productPrices.map((key, value) => MapEntry(key, value.toMap())),
    };
  }
  @override
  String toString() {
    return 'NewProduct{productId: $productId, productName: $productName, productCategoryName: $productCategoryName, productCategoryId: $productCategoryId, productImage: $productImage, productDescription: $productDescription, addedBy: $addedBy, addedByName: $addedByName, addedTime: $addedTime, productPrices: $productPrices}';
  }
}

// Model class for region-based product pricing
class ProductPrice {
  double offPrice;
  double price;
  double offerPrice;

  ProductPrice({
    required this.offPrice,
    required this.price,
    required this.offerPrice,
  });

  factory ProductPrice.fromMap(Map<String, dynamic> data) {
    return ProductPrice(
      offPrice: (data['OFF_PRICE'] as num?)?.toDouble() ?? 0.0,
      price: (data['PRICE'] as num?)?.toDouble() ?? 0.0,
      offerPrice: (data['OFFER_PRICE'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'OFF_PRICE': offPrice,
      'PRICE': price,
      'OFFER_PRICE': offerPrice,
    };
  }
}


    class ProductSelection {
       String productId;
       String productName;

      ProductSelection({
        required this.productId,
        required this.productName,
      });
    }



class CouponModelNew {
  final String couponId;
  final String couponImage;
  final double couponOfferPrice; // changed to double
  final double couponPrice;      // changed to double
  final String description;
  final String name;
  final String region;
  final String regionId;
  final String symbol;
  final String documentId;

  CouponModelNew({
    required this.couponId,
    required this.couponImage,
    required this.couponOfferPrice,
    required this.couponPrice,
    required this.description,
    required this.name,
    required this.region,
    required this.regionId,
    required this.symbol,
    required this.documentId,
  });

  factory CouponModelNew.fromFirestore(Map<String, dynamic> data, String docId) {
    return CouponModelNew(
      couponId: data['COUPON_ID'] ?? '',
      couponImage: data['COUPON_IMAGE'] ?? '',
      couponOfferPrice: data['COUPON_OFFER_PRICE'] ?? 0,
      couponPrice: data['COUPON_PRICE'] ?? 0,
      description: data['DESCRIPTION'] ?? '',
      name: data['NAME'] ?? '',
      region: data['REGION'] ?? '',
      regionId: data['REGION_ID'] ?? '',
      symbol: data['SYMBOL'] ?? '',
      documentId: docId,
    );
  }
}

class CouponSelection {
  final CouponModelNew coupon;
  final TextEditingController countController = TextEditingController();

  CouponSelection(this.coupon);
}
