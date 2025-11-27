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
  double totalLostAmount;
  double totalBillAmount;
  double totalVatAmount;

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
    required this.totalLostAmount,
    required this.totalBillAmount,
    required this.totalVatAmount,

  }) : fiveGallonBottle = fiveGallonBottle ?? FiveGallonBottleModel(
    deposit: 0,
    facility: 0,
    totalPrice: 0,
    totalCount: 0,
    depositPrice: 0,
    facilityPrice: 0,
  ); // Default value assigned
  @override
  String toString() {
    return '''
📄 SummaryDetailsModel:
  BILL_ID: $billId
  AGREEMENT_ID:$agreementId
  AGREEMENT_TYPE: $agreementType
  DSR_BOTTLES: $dsrBottles
  RETURN_BOTTLES: $returnBottles
  GRAND_TOTAL: $grandTotal
  CUSTOMER_PRICE: $customerPrice
  AGREEMENT_PRICE: $agreementPrice
  ADDED_DATE: $addedDate
  PAYMENT_TYPES: $paymentsTypes
  FILLED_FIVE_GALLON_BOTTLE: $filledfivegallonbottle
  TOTAL_LOST_AMOUNT: $totalLostAmount
  TOTAL_BILL_AMOUNT: $totalBillAmount
  FIVE_GALLON_BOTTLE: ${fiveGallonBottle.toMap()}
  PRODUCTS: ${products.map((k, v) => MapEntry(k.toString(), v.toString()))}
  COUPON_DATA_LIST: ${couponDataList.map((k, v) => MapEntry(k, v.toString()))}
''';
  }
  factory SummaryDetailsModel.fromMap(Map<String, dynamic> map, String id) {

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

    return SummaryDetailsModel(
      billId: map['BILL_ID'] ?? '',
      agreementId: map["AGREEMENT_ID"] ?? "${DateTime.now().millisecondsSinceEpoch.toString()}",
      agreementType: map['AGREEMENT_TYPE'] ?? '',
      dsrBottles: safeInt(map['DSR_BOTTLES']),
      returnBottles: safeInt(map['RETURN_BOTTLES']),
      grandTotal: safeDouble(map['GRAND_TOTAL']),
      customerPrice: safeDouble(map['CUSTOMER_PRICE']),
      agreementPrice: safeDouble(map['TOTAL_PRICE']),
      fiveGallonBottle: fiveGallonBottle,
      products: products,
      addedDate: (map['ADDED_BY_DATE'] != null)
          ? map['ADDED_BY_DATE'].toDate()
          : DateTime.now(),
      paymentsTypes: List<String>.from(map['PAYMENT_TYPE'] ?? []),
      filledfivegallonbottle: safeInt(map['FILLED_FIVE_GALLON_BOTTLE']),
      couponDataList: couponsList,
      couponCount: safeInt(map['COUPON_COUNT'] ?? map['NUMBER_OF_COUPONS']),
      focBottles: safeInt(map['FOC_BOTTLES']),
      totalLostAmount: safeDouble(map['LOST_AMOUNT']),
      totalBillAmount: safeDouble(map['TOTAL_BILL_AMOUNT']),
        totalVatAmount:safeDouble(map['VAT_AMOUNT']),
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
