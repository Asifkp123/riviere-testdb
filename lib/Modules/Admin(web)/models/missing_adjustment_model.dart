import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MissingAdjustmentModel {
  // int? serialNo;
  String missingAdjustmentId;
  String regionName;
  String regionId;
  List<String> routeIds;
  List<String> routeNumbers;
  String addedByName;
  String addedById;
  String addedByType;
  DateTime addedDate;
  String remark;
  String status;
  List<OtherProduct> otherProducts;
  int serialNo = 0;

  bool isFirstForMissingAdjust = true;
  MissingAdjustmentModel({
    required this.missingAdjustmentId,
    required this.regionName,
    required this.regionId,
    required this.routeIds,
    required this.routeNumbers,
    required this.addedByName,
    required this.addedById,
    required this.addedByType,
    required this.addedDate,
    required this.remark,
    required this.status,
    required this.otherProducts,
    // this.serialNo,
  });

  factory MissingAdjustmentModel.fromMap(Map<String, dynamic> map) {
    try {
      return MissingAdjustmentModel(
        missingAdjustmentId: _parseString(map["ID"]),
        regionName: _parseString(map["REGION_NAME"]),
        regionId: _parseString(map["REGION_ID"]),
        routeIds: _parseStringList(map["ROUTE_ID"]),
        routeNumbers: _parseStringList(map["ROUTE_NUMBER"]),
        addedByName: _parseString(map["ADDED_BY_NAME"]),
        addedById: _parseString(map["ADDED_BY"]),
        addedByType: _parseString(map["ADDED_BY_TYPE"]),
        addedDate: _parseDate(map["ADDED_DATE"]),
        status: _parseString(map["APPROVAL_STATUS"]),
        remark: _parseString(map["REMARK"]),
        otherProducts: _parseOtherProducts(map["OTHER_PRODUCTS"]),
      );
    } catch (e, st) {
      debugPrint('MissingAdjustmentModel.fromMap error: $e\n$st');
      return MissingAdjustmentModel(
        regionName: '',
        regionId: '',
        routeIds: [],
        routeNumbers: [],
        addedByName: '',
        addedById: '',
        addedByType: '',
        addedDate: DateTime.now(),
        remark: '',
        status: '',
        otherProducts: [], missingAdjustmentId: '',
      );
    }
  }

  static String _parseString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    return value.toString();
  }

  static List<String> _parseStringList(dynamic value) {
    if (value == null) return [];
    if (value is List) {
      return value.map((e) => e?.toString() ?? '').where((e) => e.isNotEmpty).toList();
    }
    if (value is String) return [value];
    return [];
  }

  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is Timestamp) return value.toDate();
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    if (value is String) {
      return DateTime.tryParse(value) ??
          DateTime.fromMillisecondsSinceEpoch(int.tryParse(value) ?? 0);
    }
    return DateTime.now();
  }

  static List<OtherProduct> _parseOtherProducts(dynamic value) {
    if (value == null) return [];
    if (value is List) {
      return value.map((e) {
        if (e is Map<String, dynamic>) return OtherProduct.fromMap(e);
        return OtherProduct.empty();
      }).toList();
    }
    return [];
  }

  Map<String, dynamic> toMap() {
    return {
      'ID': missingAdjustmentId,
      'REGION_NAME': regionName,
      'REGION_ID': regionId,
      'ROUTE_ID': routeIds,
      'ROUTE_NUMBER': routeNumbers,
      'ADDED_BY_NAME': addedByName,
      'ADDED_BY': addedById,
      'ADDED_BY_TYPE': addedByType,
      'ADDED_DATE': addedDate.millisecondsSinceEpoch,
      'REMARK': remark,
      'APPROVAL_STATUS': status,
      'OTHER_PRODUCTS': otherProducts.map((e) => e.toMap()).toList(),
    };
  }
}


class OtherProduct {
  double price;
  String productCategory;
  String productId;
  String productName;
  int quantity;

  OtherProduct({
    required this.price,
    required this.productCategory,
    required this.productId,
    required this.productName,
    required this.quantity,
  });

  factory OtherProduct.fromMap(Map<String, dynamic> map) {
    return OtherProduct(
      price: _parseDouble(map["PRICE"]),
      productCategory: _parseString(map["productCategory"]),
      productId: _parseString(map["productId"]),
      productName: _parseString(map["productName"]),
      quantity: _parseInt(map["quantity"]),
    );
  }

  static String _parseString(dynamic value) =>
      value == null ? '' : value.toString();

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  Map<String, dynamic> toMap() => {
    "PRICE": price,
    "productCategory": productCategory,
    "productId": productId,
    "productName": productName,
    "quantity": quantity,
  };

  factory OtherProduct.empty() =>
      OtherProduct(price: 0.0, productCategory: '', productId: '', productName: '', quantity: 0);
}
