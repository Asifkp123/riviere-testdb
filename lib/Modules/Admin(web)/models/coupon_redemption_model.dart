import 'package:cloud_firestore/cloud_firestore.dart';

class CouponRedemptionReportModel {

  int? serialNumber;

  String billId;
  String region;
  String route;

  String customerName;
  String customerPhone;
  String customerId;
  String customerCategory;

  DateTime? saleDate;

  int totalCouponCount;
  double totalCouponAmount;

  String redeemedLeafNumber;
  List<CouponRedemptionDetailModel> coupons;

  CouponRedemptionReportModel({
    this.serialNumber,
    required this.billId,
    required this.region,
    required this.route,
    required this.customerName,
    required this.customerPhone,
    required this.customerId,
    required this.customerCategory,
    required this.saleDate,
    required this.totalCouponCount,
    required this.totalCouponAmount,
    this.redeemedLeafNumber = '',
    required this.coupons,
  });

  factory CouponRedemptionReportModel.fromMap(Map<String, dynamic> map) {

    DateTime? getDate(dynamic ts) {
      if (ts == null) return null;
      if (ts is Timestamp) return ts.toDate();
      if (ts is num) {
        final ms = ts < 10000000000 ? ts * 1000 : ts;
        return DateTime.fromMillisecondsSinceEpoch(ms.toInt());
      }
      if (ts is DateTime) return ts;
      if (ts is Map) {
        final sec = ts['_seconds'] ?? ts['seconds'];
        if (sec != null) {
          final ms = sec is int ? sec * 1000 : (double.tryParse(sec.toString()) ?? 0.0).toInt() * 1000;
          return DateTime.fromMillisecondsSinceEpoch(ms);
        }
      }
      if (ts is String) {
        final parsed = DateTime.tryParse(ts);
        if (parsed != null) return parsed;
        final p = int.tryParse(ts) ?? double.tryParse(ts)?.toInt();
        if (p != null) {
          final ms = p < 10000000000 ? p * 1000 : p;
          return DateTime.fromMillisecondsSinceEpoch(ms);
        }
      }
      return null;
    }

    /// Extract COUPON_DETAILS
    List<CouponRedemptionDetailModel> couponList = [];

    final dynamic rawCoupons = map["COUPON_DETAILS"] ?? map["coupons"];
    if (rawCoupons is List) {
      for (var item in rawCoupons) {
        couponList.add(
          CouponRedemptionDetailModel.fromMap(
            Map<String, dynamic>.from(item),
          ),
        );
      }
    }

    int totalQty = 0;
    double totalAmount = 0;

    for (var c in couponList) {
      totalQty += c.redeemedCount;
      totalAmount += c.totalAmount;
    }

    String extractLeafNumber(dynamic raw) {
      if (raw == null) return '';
      if (raw is List) {
        final filtered = raw
            .map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty && e != '-')
            .toList();
        return filtered.join(', ');
      }
      final s = raw.toString().trim();
      return s == '-' ? '' : s;
    }

    final billLeafNumber = extractLeafNumber(
      map["redeemedLeafNumber"] ??
          map["REDEEMED_LEAF_NUMBER"] ??
          map["REDEEMED_LEAF_NUMBERS"] ??
          map["LEAF_NUMBERS"],
    );

    return CouponRedemptionReportModel(
      serialNumber: map["serialNumber"] != null ? (map["serialNumber"] as num).toInt() : null,
      billId: map["BILL_ID"] ?? map["billId"] ?? "",
      region: map["REGION"] ?? map["region"] ?? "",
      route: map["ROUTE_NUMBER"] is List
          ? (map["ROUTE_NUMBER"] as List).join(", ")
          : (map["ROUTE_NUMBER"] ?? map["route"] ?? ""),
      customerName: map["CUSTOMER_NAME"] ?? map["customerName"] ?? "",
      customerId: map["CUSTOMER_ID"] ?? map["customerId"] ?? "",
      customerCategory: map["CUSTOMER_CATEGORY"] ?? map["customerCategory"] ?? "",
      customerPhone: map["CUSTOMER_PHONE"] ?? map["customerPhone"] ?? "",
      saleDate: getDate(map["ADDED_BY_DATE"] ?? map["saleDate"] ?? map["ADDED_BY_DATE_MILLIS"]),
      totalCouponCount: (map["totalCouponCount"] as num?)?.toInt() ?? totalQty,
      totalCouponAmount: (map["totalCouponAmount"] as num?)?.toDouble() ?? totalAmount,
      redeemedLeafNumber: billLeafNumber,
      coupons: couponList,
    );
  }
}
class CouponRedemptionDetailModel {

  String couponId;
  String couponName;

  int redeemedCount;
  double unitPrice;
  double totalAmount;
  String redeemedLeafNumber;

  CouponRedemptionDetailModel({
    required this.couponId,
    required this.couponName,
    required this.redeemedCount,
    required this.unitPrice,
    required this.totalAmount,
    this.redeemedLeafNumber = '',
  });

  factory CouponRedemptionDetailModel.fromMap(Map<String, dynamic> map) {
    String extractLeaf(dynamic val) {
      if (val == null) return '';
      if (val is List) {
        final filtered = val
            .map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty && e != '-')
            .toList();
        return filtered.join(', ');
      }
      final s = val.toString().trim();
      return s == '-' ? '' : s;
    }

    final leafStr = extractLeaf(
      map["redeemedLeafNumber"] ??
          map["redeemed_leaf_number"] ??
          map["leaf_number"] ??
          map["leafNumber"] ??
          map["leaf_barcode"] ??
          map["leafBarcode"] ??
          map["leaf_numbers"] ??
          map["leafNumbers"],
    );

    return CouponRedemptionDetailModel(
      couponId: map["coupon_id"] ?? map["couponId"] ?? "",
      couponName: map["coupon_name"] ?? map["couponName"] ?? "",
      redeemedCount: (map["redeemed_count"] ?? map["redeemedCount"] ?? 0).toInt(),
      unitPrice: (map["leaf_price"] ?? map["unitPrice"] ?? 0).toDouble(),
      totalAmount: (map["total_amount"] ?? map["totalAmount"] ?? 0).toDouble(),
      redeemedLeafNumber: leafStr,
    );
  }
}

///coupon issue model
class CouponIssueDetailModel {
  String couponName;
  int quantity;
  String? seriesName;
  dynamic startBook;
  dynamic endBook;
  String? firstLeaf;
  String? lastLeaf;

  CouponIssueDetailModel({
    required this.couponName,
    required this.quantity,
    this.seriesName,
    this.startBook,
    this.endBook,
    this.firstLeaf,
    this.lastLeaf,
  });

  factory CouponIssueDetailModel.fromMap(Map<String, dynamic> map) {
    return CouponIssueDetailModel(
      couponName: map["couponName"] ?? map["NAME"] ?? "",
      quantity: (map["quantity"] ?? map["QUANTITY"] ?? 0).toInt(),
      seriesName: (map["SERIES_NAME"] ??
              map["seriesName"] ??
              map["serialNumber"] ??
              map["SERIAL_NUMBER"])
          ?.toString(),
      startBook:
          map["START_BOOK"] ?? map["startBookNumber"] ?? map["startBook"],
      endBook: map["END_BOOK"] ?? map["endBookNumber"] ?? map["endBook"],
      firstLeaf: (map["FIRST_LEAF"] ?? map["firstLeaf"])?.toString(),
      lastLeaf: (map["LAST_LEAF"] ?? map["lastLeaf"])?.toString(),
    );
  }

  String get countDisplay {
    final sBook = startBook?.toString().trim();
    final eBook = endBook?.toString().trim();
    final fLeaf = firstLeaf?.trim();
    final lLeaf = lastLeaf?.trim();
    final sName = (seriesName != null && seriesName!.trim().isNotEmpty)
        ? "${seriesName!.trim()} "
        : "";

    if (sBook != null && eBook != null && sBook.isNotEmpty && eBook.isNotEmpty) {
      final startStr = (sName.isNotEmpty &&
              !sBook.toUpperCase().startsWith(sName.trim().toUpperCase()))
          ? "$sName$sBook"
          : sBook;
      final endStr = (sName.isNotEmpty &&
              !eBook.toUpperCase().startsWith(sName.trim().toUpperCase()))
          ? "$sName$eBook"
          : eBook;
      return "$quantity ($startStr - $endStr)";
    } else if (fLeaf != null &&
        lLeaf != null &&
        fLeaf.isNotEmpty &&
        lLeaf.isNotEmpty) {
      return "$quantity ($fLeaf - $lLeaf)";
    } else if (sBook != null && sBook.isNotEmpty) {
      final startStr = (sName.isNotEmpty &&
              !sBook.toUpperCase().startsWith(sName.trim().toUpperCase()))
          ? "$sName$sBook"
          : sBook;
      return "$quantity ($startStr)";
    }
    return quantity.toString();
  }
}
class CouponIssueReportModel {
  int? serialNumber;

  String transferId;
  String regionName;
  String route;
  String staff;
  String staffType;
  DateTime? transferDate;
  String transferStaffName;
  String transferStaffType;

  List<CouponIssueDetailModel> coupons;

  int totalQuantity;

  CouponIssueReportModel({
    this.serialNumber,
    required this.transferId,
    required this.regionName,
    required this.route,
    required this.staff,
    required this.staffType,
    required this.transferDate,
    required this.transferStaffName,
    required this.transferStaffType,
    required this.coupons,
    required this.totalQuantity,
  });

  factory CouponIssueReportModel.fromMap(Map<String, dynamic> map) {
    DateTime? getDate(dynamic ts) {
      if (ts == null) return null;
      if (ts is Timestamp) return ts.toDate();
      if (ts is num) return DateTime.fromMillisecondsSinceEpoch(ts.toInt());
      if (ts is DateTime) return ts;
      if (ts is String) {
        final parsed = DateTime.tryParse(ts);
        if (parsed != null) return parsed;
        final p = int.tryParse(ts) ?? double.tryParse(ts)?.toInt();
        if (p != null) return DateTime.fromMillisecondsSinceEpoch(p);
      }
      return null;
    }

    List<CouponIssueDetailModel> couponList = [];

    /// 🔥 COUPONS MAP HANDLING
    if (map["COUPONS"] != null && map["COUPONS"] is List) {
      for (var item in map["COUPONS"]) {
        if (item is Map) {
          couponList.add(
            CouponIssueDetailModel.fromMap(
              Map<String, dynamic>.from(item),
            ),
          );
        }
      }
    }

    int totalQty = 0;
    for (var c in couponList) {
      totalQty += c.quantity;
    }

    String staffName = map["TRANSFER_TO_STAFF_NAME"] ?? map["TRANSFER_TO_CASHIER_NAME"] ?? "";
    String staffType = map["TRANSFER_TO_STAFF_TYPE"] ?? "";
    if (staffType.isEmpty && (map["TRANSFER_TO_CASHIER_NAME"] != null || map["TRANSFER_TO_CASHIER_ID"] != null)) {
      staffType = "Cashier";
    }

    return CouponIssueReportModel(
      transferId: map["ID"] ?? "",
      route: map["TRANSFER_TO_STAFF_ROUTE"] is List
          ? (map["TRANSFER_TO_STAFF_ROUTE"] as List).join(", ")
          : map["TRANSFER_TO_STAFF_ROUTE"] ?? "",
      regionName: map["REGION_NAME"] ?? "",
      staffType: staffType,
      staff: staffName,
      transferDate: getDate(map["ADDED_DATE"]),
      transferStaffName: map["ADDED_BY_NAME"] ?? "",
      transferStaffType: map["ADDED_BY_TYPE"] ?? "",
      coupons: couponList,
      totalQuantity: totalQty,
    );
  }
}
