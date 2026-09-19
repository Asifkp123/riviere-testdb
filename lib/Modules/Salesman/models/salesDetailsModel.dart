import 'package:cloud_firestore/cloud_firestore.dart';

import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../SalesManager/modalClass/coupenModel.dart';

class CancelledModel {
  final String cancelReason;
  final String cancelType;
  final DateTime cancelDate;
  final String status;

  CancelledModel({
    required this.cancelReason,
    required this.cancelType,
    required this.cancelDate,
    required this.status,
  });

  factory CancelledModel.fromMap(Map<String, dynamic> data, String id) {
    return CancelledModel(
      cancelReason: data['REASON'] ?? 'Unknown',
      cancelType: data['CANCELLATION_TYPE'] ?? 'Unknown',
      cancelDate: data['ADDED_BY_DATE'] is String
          ? DateTime.parse(data['ADDED_BY_DATE'])
          : data['ADDED_BY_DATE']?.toDate() ?? DateTime.now(),
      status: data['STATUS'] ?? 'Pending',
    );
  }
}


class SummaryDetailsModel {
  String billId;
  String agreementId;
  String agreementType;
  int dsrBottles;
  int returnBottles;
  double grandTotal;
  double customerPrice;
  double agreementPrice;
  DateTime addedDate;
  List<dynamic>paymentsTypes;
  final FiveGallonBottleModel fiveGallonBottle;
  final Map<String, dynamic> products;
  final Map<String, dynamic> couponDataList;
  int filledfivegallonbottle;
  int couponCount;
  int focBottles;
  int mFocBottles;
  double totalLostAmount;
  double totalBillAmount;
  double totalVatAmount;
  Map<String, dynamic>? lostProductsNotGiven;
  Map<String, dynamic> petBottleProducts;
  final String productStatus;
  final List<Map<String, dynamic>> couponDetails;
  SummaryDetailsModel({
    required this.billId,
    required this.agreementId,
    required this.agreementType,
    required this.dsrBottles,
    required this.returnBottles,
    required this.grandTotal,
    required this.customerPrice,
    required this.agreementPrice,
    FiveGallonBottleModel? fiveGallonBottle,
    required this.products,
    required this.addedDate,
    required this.paymentsTypes,
    required this.filledfivegallonbottle,
    required this.couponDataList,
    required this.couponCount,
    required this.focBottles,
    required this.mFocBottles,
    required this.totalLostAmount,
    required this.totalBillAmount,
    required this.totalVatAmount,
    this.lostProductsNotGiven,
    this.petBottleProducts = const {},
    this.productStatus = "Stand By",
    this.couponDetails = const [],

  }) : fiveGallonBottle = fiveGallonBottle ?? FiveGallonBottleModel(
    deposit: 0,
    facility: 0,
    totalPrice: 0,
    totalCount: 0,
    depositPrice: 0,
    facilityPrice: 0,
  ); // Default value assigned
  factory SummaryDetailsModel.fromMap(Map<String, dynamic> map, String id) {
    List<Map<String, dynamic>> couponDetails = [];
    if (map['COUPON_DETAILS'] != null) {
      try {
        final list = map['COUPON_DETAILS'] as List<dynamic>;
        couponDetails = list.map((e) => e as Map<String, dynamic>).toList();
      } catch (e) {
        print('Error parsing COUPON_DETAILS: $e');
      }
    }
    int safeInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      return int.tryParse(value.toString()) ?? 0;
    }

    double safeDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      return double.tryParse(value.toString()) ?? 0.0;
    }


    FiveGallonBottleModel fiveGallonBottle = FiveGallonBottleModel(
      deposit: 0,
      facility: 0,
      totalPrice: 0,
      totalCount: 0,
      depositPrice: 0,
      facilityPrice: 0,
    );

    if (map['FIVE_GALLON_BOTTLE'] != null) {
      try {
        fiveGallonBottle = FiveGallonBottleModel.fromMap(
            map['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>);
      } catch (e) {
        print('Error parsing FIVE_GALLON_BOTTLE: $e');
      }
    }

    // Parse products total if any
    double productsSum = 0.0;
    if (map['PRODUCTS'] != null && map['PRODUCTS'] is Map) {
      try {
        final pMap = map['PRODUCTS'] as Map<String, dynamic>;
        pMap.forEach((k, v) {
          if (v is Map) {
            double price = safeDouble(v['PRICE']);
            int qty = safeInt(v['QUANTITY']);
            productsSum += (price * qty);
          }
        });
      } catch (_) {}
    }

    // Resolve depositPrice inside SummaryDetailsModel based on TOTAL_BILL_AMOUNT or GRAND_TOTAL
    if (fiveGallonBottle.deposit > 0) {
      double resolvedDepPrice = fiveGallonBottle.depositPrice;
      double totalBill = safeDouble(map['TOTAL_BILL_AMOUNT']);
      if (totalBill <= 0) totalBill = safeDouble(map['GRAND_TOTAL']);
      if (totalBill <= 0) totalBill = safeDouble(map['TOTAL_PRICE']);

      int waterQty = safeInt(map['FILLED_FIVE_GALLON_BOTTLE']);
      double custPrice = safeDouble(map['CUSTOMER_PRICE']);
      double waterTotal = waterQty * custPrice;

      if (totalBill > 0 && totalBill > (waterTotal + productsSum)) {
        double calcDepTotal = totalBill - waterTotal - productsSum;
        if (calcDepTotal > 0) {
          resolvedDepPrice = calcDepTotal / fiveGallonBottle.deposit;
        }
      } else if (resolvedDepPrice <= 0 && safeDouble(map['DEPOSIT_PRICE']) > 0) {
        resolvedDepPrice = safeDouble(map['DEPOSIT_PRICE']);
      }

      if (resolvedDepPrice > 0) {
        fiveGallonBottle = FiveGallonBottleModel(
          deposit: fiveGallonBottle.deposit,
          facility: fiveGallonBottle.facility,
          totalPrice: resolvedDepPrice * fiveGallonBottle.deposit,
          totalCount: fiveGallonBottle.totalCount,
          depositPrice: resolvedDepPrice,
          facilityPrice: fiveGallonBottle.facilityPrice,
          lostFiveGallon: fiveGallonBottle.lostFiveGallon,
          focExtra: fiveGallonBottle.focExtra,
          mFocExtra: fiveGallonBottle.mFocExtra,
        );
      }
    }

    Map<String, ProductsModel> products = {};
    if (map['PRODUCTS'] != null) {
      try {
        final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
        productsMap.forEach((key, value) {
          products[key] = ProductsModel.fromMap(value as Map<String, dynamic>);
        });
      } catch (e) {
        print('Error parsing PRODUCTS: $e');
      }
    }

    Map<String, CouponModel> couponsList = {};
    if (map['COUPON_DATA'] != null) {
      try {
        final couponMap = map['COUPON_DATA'] as Map<String, dynamic>;
        couponMap.forEach((key, value) {
          couponsList[key] = CouponModel.fromMap(value as Map<String, dynamic>);
        });
      } catch (e) {
        print('Error parsing COUPON_DATA: $e');
      }
    }

    print( map['AGREEMENT_TYPE']);
    print( map['AGREEMENT_ID']);
    print("sdbndskjfnkj");

    int resolvedDsr = safeInt(map['INITIAL_DSR_BOTTLES']);
    if (resolvedDsr <= 0) {
      int baseDsr = safeInt(map['DSR_BOTTLES']);
      if (baseDsr == 0 && safeInt(map['FILLED_FIVE_GALLON_BOTTLE']) > 0) {
        baseDsr = safeInt(map['FILLED_FIVE_GALLON_BOTTLE']);
      }
      resolvedDsr = baseDsr +
          safeInt(map['RETURN_BOTTLES']) +
          safeInt(map['LOST_BOTTLES']);
    }

    return SummaryDetailsModel(
      billId: map['BILL_ID'] ?? '',
      agreementId: map["AGREEMENT_ID"] ?? "${DateTime.now().millisecondsSinceEpoch.toString()}",
      agreementType: map['AGREEMENT_TYPE'] ?? '',
      dsrBottles: resolvedDsr,
      returnBottles: safeInt(map['RETURN_BOTTLES']),
      grandTotal: safeDouble(map['GRAND_TOTAL']),
      customerPrice: safeDouble(map['CUSTOMER_PRICE']),
      agreementPrice: safeDouble(map['TOTAL_PRICE']),
      fiveGallonBottle: fiveGallonBottle,
      products: products,
      addedDate: (map['ADDED_BY_DATE'] != null)
          ? map['ADDED_BY_DATE'] is String
          ? DateTime.parse(map['ADDED_BY_DATE'])
          : map['ADDED_BY_DATE'].toDate()
          : DateTime.now(),
      paymentsTypes: List<String>.from(map['PAYMENT_TYPE'] ?? []),
      filledfivegallonbottle: safeInt(map['FILLED_FIVE_GALLON_BOTTLE']),
      couponDataList: couponsList,
      couponCount: safeInt(map['COUPON_COUNT'] ?? map['NUMBER_OF_COUPONS']),
      focBottles: safeInt(map['FOC_BOTTLES']),
      mFocBottles: safeInt(map['M_FOC_BOTTLES']),
      totalLostAmount: safeDouble(map['LOST_AMOUNT']),
      totalBillAmount: safeDouble(map['TOTAL_BILL_AMOUNT']),
        totalVatAmount:safeDouble(map['VAT_AMOUNT']),
      lostProductsNotGiven: map['LOST_PRODUCTS_NOT_GIVEN'] as Map<String, dynamic>?,
      petBottleProducts: (map['PET_BOTTLE_PRODUCTS'] as Map<String, dynamic>?) ?? {},
      productStatus:  map['PRODUCT_STATUS'] ?? '',
      couponDetails: couponDetails,
    );
  }



  Map<String, dynamic> toMap() {
    return {
      'BILL_ID': billId,
      'AGREEMENT_ID':agreementId,
      'AGREEMENT_TYPE': agreementType,
      'DSR_BOTTLES': dsrBottles,
      'RETURN_BOTTLES': returnBottles,
      'GRAND_TOTAL': grandTotal,
      'CUSTOMER_PRICE': customerPrice,
      'FIVE_GALLON_BOTTLE': fiveGallonBottle.toMap(),
      'PRODUCTS': products,
      'TOTAL_PRICE': agreementPrice,
      'PAYMENT_TYPE': paymentsTypes,
      'FILLED_FIVE_GALLON_BOTTLE':filledfivegallonbottle,
      'LOST_AMOUNT': totalLostAmount,
      'TOTAL_BILL_AMOUNT': totalBillAmount,
      'PRODUCT_STATUS': productStatus,
    };
  }
}

class ProductDetail {
  final String productName;
  final String productId;
  final String imageUrl;
  final int count;
  final double productTotal;

  ProductDetail({
    required this.productName,
    required this.productId,
    required this.imageUrl,
    required this.count,
    required this.productTotal,
  });

  ProductDetail copyWith({
    String? productName,
    String? productId,
    String? imageUrl,
    int? count,
    double? productTotal,
  }) {
    return ProductDetail(
      productName: productName ?? this.productName,
      productId: productId ?? this.productId,
      imageUrl: imageUrl ?? this.imageUrl,
      count: count ?? this.count,
      productTotal: productTotal ?? this.productTotal,
    );
  }
}
