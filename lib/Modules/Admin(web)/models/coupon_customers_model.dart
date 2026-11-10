import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class CouponCustomersModel {
  String billId;
  DateTime addedDate;

  String regionId;
  String regionName;
  String route;
  String customerId;
  String customerName;
  String customerPhone;
  String customerCategory;
  List<dynamic> deliveryDay;
  int dsrBottles;
  int totalCouponBooks;
  String couponId;
  String couponName;
  String couponNumber;

  // Display helpers
  int serialNo = 0;
  bool isFirstForCustomer = true;

  CouponCustomersModel({
    required this.billId,
    required this.addedDate,
    required this.regionId,
    required this.regionName,
    required this.route,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerCategory,
    required this.deliveryDay,
    required this.dsrBottles,
    required this.totalCouponBooks,
    required this.couponId,
    required this.couponName,
    this.couponNumber = '-',
  });

  /// Convert Firestore/Algolia map into multiple CouponCustomersModel objects
  static List<CouponCustomersModel> fromMap(Map<String, dynamic> map) {
    List<CouponCustomersModel> couponList = [];
    try {
      final couponData = map['COUPON_DATA'];

      // Shared fields
      final String billId = _parseString(map['billId'] ?? map['BILL_ID']);
      final dynamic rawAddedDate =
          map['addedDate'] ?? map['ADDED_BY_DATE'] ?? map['ADDED_BY_DATE_MILLIS'];
      DateTime addedDate = DateTime.now();
      if (rawAddedDate != null) {
        if (rawAddedDate is num) {
          final ms = rawAddedDate < 10000000000 ? rawAddedDate * 1000 : rawAddedDate;
          addedDate = DateTime.fromMillisecondsSinceEpoch(ms.toInt());
        } else if (rawAddedDate is Timestamp) {
          addedDate = rawAddedDate.toDate();
        } else if (rawAddedDate is Map) {
          final sec = rawAddedDate['_seconds'] ?? rawAddedDate['seconds'];
          if (sec != null) {
            final ms = sec is int ? sec * 1000 : (double.tryParse(sec.toString()) ?? 0.0).toInt() * 1000;
            addedDate = DateTime.fromMillisecondsSinceEpoch(ms);
          }
        } else if (rawAddedDate is String) {
          final p = int.tryParse(rawAddedDate) ?? double.tryParse(rawAddedDate)?.toInt();
          if (p != null) {
            final ms = p < 10000000000 ? p * 1000 : p;
            addedDate = DateTime.fromMillisecondsSinceEpoch(ms);
          } else {
            final parsed = DateTime.tryParse(rawAddedDate);
            if (parsed != null) {
              addedDate = parsed;
            }
          }
        }
      }
      final String regionId = _parseString(map['regionId'] ?? map['REGION_ID']);
      final String regionName = _parseString(map['regionName'] ?? map['REGION']);
      final String route = _parseString(map['route'] ?? map['ROUTE_NUMBER']);
      final String customerId = _parseString(map['customerId'] ?? map['CUSTOMER_ID']);
      final String customerName = _parseString(map['customerName'] ?? map['CUSTOMER_NAME']);
      final String customerPhone = _parseString(map['customerPhone'] ?? map['CUSTOMER_PHONE']);
      final String customerCategory = _parseString(map['customerCategory'] ?? map['CUSTOMER_CATEGORY']);
      final List<dynamic> deliveryDay = _parseList(map['deliveryDay'] ?? map['DELIVERY_DAY']);
      final int dsrBottles = _parseInt(map['dsrBottles'] ?? map['DSR_BOTTLES']);

      // Pre-expanded single model from BigQuery / backend API
      if (map.containsKey('couponName') || map.containsKey('COUPON_NAME')) {
        final couponId = _parseString(map['couponId'] ?? map['COUPON_ID']);
        final couponName = _parseString(map['couponName'] ?? map['COUPON_NAME']);
        final couponNumber = _parseString(
          map['couponNumber'] ??
              map['COUPON_NUMBER'] ??
              map['bookNumber'] ??
              map['BOOK_NUMBER'] ??
              map['serialNumber'] ??
              map['SERIAL_NUMBER'] ??
              map['bookId'] ??
              map['BOOK_ID'],
        );
        final totalCouponBooks = _parseInt(map['totalCouponBooks'] ?? map['TOTAL_COUPON_BOOKS']);
        final serialNo = _parseInt(map['serialNo'] ?? map['SERIAL_NO']);
        final isFirstForCustomer = (map['isFirstForCustomer'] ?? map['IS_FIRST_FOR_CUSTOMER']) is bool
            ? (map['isFirstForCustomer'] ?? map['IS_FIRST_FOR_CUSTOMER']) as bool
            : true;

        final model = CouponCustomersModel(
          billId: billId,
          addedDate: addedDate,
          regionId: regionId,
          regionName: regionName,
          route: route,
          customerId: customerId,
          customerName: customerName,
          customerPhone: customerPhone,
          customerCategory: customerCategory,
          deliveryDay: deliveryDay,
          dsrBottles: dsrBottles,
          totalCouponBooks: totalCouponBooks,
          couponId: couponId,
          couponName: couponName,
          couponNumber: couponNumber,
        );
        model.serialNo = serialNo;
        model.isFirstForCustomer = isFirstForCustomer;
        couponList.add(model);
        return couponList;
      }

      if (couponData is Map && couponData.isNotEmpty) {
        couponData.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            final couponNumber = _parseString(
              value['COUPON_NUMBER'] ??
                  value['couponNumber'] ??
                  value['BOOK_NUMBER'] ??
                  value['bookNumber'] ??
                  value['SERIAL_NUMBER'] ??
                  value['serialNumber'] ??
                  value['BOOK_ID'] ??
                  value['bookId'] ??
                  map['COUPON_NUMBER'] ??
                  map['SERIAL_NUMBER'],
            );
            couponList.add(
              CouponCustomersModel(
                billId: billId,
                addedDate: addedDate,
                regionId: regionId,
                regionName: regionName,
                route: route,
                customerId: customerId,
                customerName: customerName,
                customerPhone: customerPhone,
                customerCategory: customerCategory,
                deliveryDay: deliveryDay,
                dsrBottles: dsrBottles,
                totalCouponBooks: 0,
                // totalCouponBooks: couponData.length,
                couponId: _parseString(value['COUPON_ID']),
                couponName: _parseString(value['NAME']),
                couponNumber: couponNumber,
              ),
            );
          }
        });
      }
    } catch (e, st) {
      debugPrint("❌ Error in CouponCustomersModel.fromMap: $e\n$st");
    }
    return couponList;
  }

  static String _parseString(dynamic v) {
    if (v == null) return '-';
    if (v is String) return v;
    return v.toString();
  }

  static List<dynamic> _parseList(dynamic v) {
    if (v == null) return [];
    if (v is List) return v;
    if (v is String) {
      if (v.isEmpty) return [];
      return v.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    }
    return [v.toString()];
  }

  static int _parseInt(dynamic v) {
    if (v == null) return 0;
    if (v is int) return v;
    if (v is double) return v.toInt();
    if (v is String) return int.tryParse(v) ?? 0;
    return 0;
  }
}
