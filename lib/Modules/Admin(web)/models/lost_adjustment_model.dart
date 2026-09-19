import 'package:cloud_firestore/cloud_firestore.dart';

class LostAdjustmentCustomerReportModel {
  int? serialNo;

  final String region;
  final String route;
  final DateTime dateTime;
  final String staff;
  final String salesExecutive;
  final String customerType;
  final String customerName;
  final String customerId;
  final String customerCode;
  final String phoneNumber;
  final List<dynamic> serviceDay;
  final int dsrBottles;
  final String buildingName;
  final String floor;
  final String roomNumber;

  // 🔥 LOST PRODUCTS
  final List<LostProductModel> lostProducts;

  LostAdjustmentCustomerReportModel({
    required this.region,
    required this.route,
    required this.dateTime,
    required this.staff,
    required this.salesExecutive,
    required this.customerType,
    required this.customerName,
    required this.customerId,
    this.customerCode = '',
    required this.phoneNumber,
    required this.serviceDay,
    required this.dsrBottles,
    required this.buildingName,
    required this.floor,
    required this.roomNumber,
    required this.lostProducts,
    this.serialNo,
  });

  String get customerCodeOrId {
    final code = customerCode.trim();
    if (code.isNotEmpty && code != '-') {
      return code;
    }
    final id = customerId.trim();
    if (id.isNotEmpty && id != '-') {
      return id;
    }
    return '-';
  }

  factory LostAdjustmentCustomerReportModel.fromMap(
      Map<String, dynamic> map) {

    final rawMap = map['LOST_PRODUCTS_NOT_GIVEN'];

    List<LostProductModel> lostProducts = [];

    if (rawMap != null && rawMap is Map) {
      final lostProductMap = Map<String, dynamic>.from(rawMap);

      lostProducts = lostProductMap.entries.map((entry) {
        final productId = entry.key; // 🔥 map key is productId
        final productData = Map<String, dynamic>.from(entry.value);

        return LostProductModel.fromMap({
          ...productData,
          'PRODUCT_ID': productId, // ensure id is always set
        });
      }).toList();
    }

    return LostAdjustmentCustomerReportModel(
      region: _str(map['REGION']),
      route: _str(map['ROUTE_NUMBER']),
      dateTime: _date(map['CREATED_AT'] ?? map['CREATED_AT_MILLIS'] ?? map['TIME_MILLIS'] ?? map['DATE']),
      staff: _str(map['ADDED_ADMIN_TYPE']),
      salesExecutive: _str(map['ADDED_BY_NAME']),
      customerType: _str(map['CUSTOMER_CATEGORY']),
      customerName: _str(map['CUSTOMER_NAME']),
      customerId: _str(map['CUSTOMER_ID']),
      customerCode: _str(map['CUSTOMER_CODE'] ?? map['customerCode']),
      phoneNumber: _str(map['CUSTOMER_PHONE']),
      serviceDay: _parseList(map['DELIVERY_DAY']),
      dsrBottles: _int(map['DSR_BOTTLES']),
      buildingName: _str(map['BUILDING_NAME']),
      floor: _str(map['FLOOR']),
      roomNumber: _str(map['ROOM_NUMBER']),
      lostProducts: lostProducts,
    );
  }



  static String _str(dynamic v) => v?.toString() ?? '-';

  static List<dynamic> _parseList(dynamic v) {
    if (v == null) return [];
    if (v is List) return v;
    if (v is String) {
      if (v.isEmpty) return [];
      return v.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    }
    return [v.toString()];
  }

  static int _int(dynamic v) =>
      v is int ? v : int.tryParse(v.toString()) ?? 0;

  static DateTime _date(dynamic v) {
    if (v == null) return DateTime.now();
    if (v is Timestamp) return v.toDate();
    if (v is int) {
      return DateTime.fromMillisecondsSinceEpoch(v > 100000000000 ? v : v * 1000);
    }
    if (v is String) {
      final parsed = DateTime.tryParse(v);
      if (parsed != null) return parsed;
      final asInt = int.tryParse(v);
      if (asInt != null) {
        return DateTime.fromMillisecondsSinceEpoch(asInt > 100000000000 ? asInt : asInt * 1000);
      }
    }
    if (v is Map) {
      if (v['_seconds'] != null) {
        return DateTime.fromMillisecondsSinceEpoch((v['_seconds'] as num).toInt() * 1000);
      }
      if (v['seconds'] != null) {
        return DateTime.fromMillisecondsSinceEpoch((v['seconds'] as num).toInt() * 1000);
      }
    }
    return DateTime.now();
  }
}



class LostProductModel {
  final String productId;
  final String productName;
  final int quantity;
  final int notGivenQuantity;
  final int facilityQuantity;
  final double price;

  LostProductModel({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.notGivenQuantity,
    required this.facilityQuantity,
    required this.price,
  });

  factory LostProductModel.fromMap(Map<String, dynamic> map) {
    return LostProductModel(
      productId: map['PRODUCT_ID']?.toString() ?? '',
      productName: map['PRODUCT_NAME']?.toString() ?? '-',
      quantity: _toInt(map['QUANTITY']),
      notGivenQuantity: _toInt(map['NOT_GIVEN_QUANTITY']),
      facilityQuantity: _toInt(map['FACILITY_QUANTITY']),
      price: _toDouble(map['PRICE']),
    );
  }

  static int _toInt(dynamic v) =>
      v is int ? v : int.tryParse(v.toString()) ?? 0;

  static double _toDouble(dynamic v) =>
      v is double ? v : double.tryParse(v.toString()) ?? 0.0;
}
