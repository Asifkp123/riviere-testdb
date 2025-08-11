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
      cancelDate: (data['ADDED_BY_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: data['STATUS'] ?? 'Pending',
    );
  }
}


class SummaryDetailsModel {
  String billId;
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
  double totalLostAmount;
  double totalBillAmount;

  SummaryDetailsModel({
    required this.billId,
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
    required this.totalLostAmount,
    required this.totalBillAmount,

  }) : fiveGallonBottle = fiveGallonBottle ?? FiveGallonBottleModel(
    deposit: 0,
    facility: 0,
    totalPrice: 0,
    totalCount: 0,
    depositPrice: 0,
    facilityPrice: 0,
  ); // Default value assigned

  factory SummaryDetailsModel.fromMap(Map<String, dynamic> map, String id) {
    FiveGallonBottleModel fiveGallonBottle=FiveGallonBottleModel(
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
        print('Error parsing PRODUCTS: $e');
      }
    }
    return SummaryDetailsModel(
      billId: map['BILL_ID'] ?? '',
      agreementType: map['AGREEMENT_TYPE'] ?? '',
      dsrBottles: map['DSR_BOTTLES'] ?? 0,
      returnBottles: map['RETURN_BOTTLES'] ?? 0,
      grandTotal: (map['GRAND_TOTAL'] is String)
          ? double.tryParse(map['GRAND_TOTAL'] ?? '0') ?? 0.0
          : (map['GRAND_TOTAL'] ?? 0.0),
      customerPrice: (map['CUSTOMER_PRICE'] is String)
          ? double.tryParse(map['CUSTOMER_PRICE'] ?? '0') ?? 0.0
          : (map['CUSTOMER_PRICE'] ?? 0.0),
      fiveGallonBottle:fiveGallonBottle,
      products:products,
      agreementPrice: (map['TOTAL_PRICE'] is String)
        ? double.tryParse(map['TOTAL_PRICE'] ?? '0') ?? 0.0
        : (map['TOTAL_PRICE'] ?? 0.0),
      addedDate:map['ADDED_BY_DATE'].toDate() ?? DateTime.now(),
      paymentsTypes: map['PAYMENT_TYPE']??[],
      filledfivegallonbottle: (map['FILLED_FIVE_GALLON_BOTTLE'] is String)
          ? int.tryParse(map['FILLED_FIVE_GALLON_BOTTLE']) ?? 0
          : (map['FILLED_FIVE_GALLON_BOTTLE'] ?? 0),
      couponDataList: couponsList,
      totalLostAmount:(map["LOST_AMOUNT"]?? 0).toDouble(),
        totalBillAmount:(map["TOTAL_BILL_AMOUNT"]?? 0).toDouble()
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'BILL_ID': billId,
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
