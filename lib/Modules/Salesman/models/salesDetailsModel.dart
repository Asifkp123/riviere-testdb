import 'package:cloud_firestore/cloud_firestore.dart';

import '../../Sales Executive/models/customerDetailsModel.dart';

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
      cancelDate: (data['ADDED_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: data['STATUS'] ?? 'Pending',
    );
  }
}


class SummaryDetailsModel {
  String agreementType;
  int dsrBottles;
  double grandTotal;
  double customerPrice;
  final FiveGallonBottleModel? fiveGallonBottle;
  final Map<String, dynamic> products;

  SummaryDetailsModel(
      this.agreementType,
      this.dsrBottles,
      this.grandTotal,
      this.customerPrice,
      this.fiveGallonBottle,
      this.products,
      );

  factory SummaryDetailsModel.fromMap(Map<String, dynamic> map, String id) {
    FiveGallonBottleModel? fiveGallonBottle;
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

    return SummaryDetailsModel(
      map['AGREEMENT_TYPE'] ?? '',
      map['DSR_BOTTLES'] ?? 0,
      (map['GRAND_TOTAL'] is String)
          ? double.tryParse(map['GRAND_TOTAL'] ?? '0') ?? 0.0
          : (map['GRAND_TOTAL'] ?? 0.0),
      (map['CUSTOMER_PRICE'] is String)
          ? double.tryParse(map['CUSTOMER_PRICE'] ?? '0') ?? 0.0
          : (map['CUSTOMER_PRICE'] ?? 0.0),
      fiveGallonBottle,
      products,
    );
  }

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> productsMap = {};
    products.forEach((key, value) {
      productsMap[key] = value.toMap();
    });

    return {
      'AGREEMENT_TYPE': agreementType,
      'DSR_BOTTLES': dsrBottles,
      'GRAND_TOTAL': grandTotal,
      'FIVE_GALLON_BOTTLE': fiveGallonBottle?.toMap(),
      'PRODUCTS': productsMap,
    };
  }
}