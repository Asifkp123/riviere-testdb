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
    required this.coupons,
  });

  factory CouponRedemptionReportModel.fromMap(Map<String, dynamic> map) {

    DateTime? getDate(dynamic ts) {
      if (ts == null) return null;
      if (ts is Timestamp) return ts.toDate();
      if (ts is int) return DateTime.fromMillisecondsSinceEpoch(ts);
      if (ts is DateTime) return ts;
      return null;
    }

    /// Extract COUPON_DETAILS
    List<CouponRedemptionDetailModel> couponList = [];

    if (map["COUPON_DETAILS"] != null) {

      List list = map["COUPON_DETAILS"];

      for (var item in list) {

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

    return CouponRedemptionReportModel(

      billId: map["BILL_ID"] ?? "",

      region: map["REGION"] ?? "",

      route: map["ROUTE_NUMBER"] is List
          ? (map["ROUTE_NUMBER"] as List).join(", ")
          : map["ROUTE_NUMBER"] ?? "",

      customerName: map["CUSTOMER_NAME"] ?? "",
      customerId: map["CUSTOMER_ID"] ?? "",
      customerCategory: map["CUSTOMER_CATEGORY"] ?? "",

      customerPhone: map["CUSTOMER_PHONE"] ?? "",

      saleDate: getDate(map["ADDED_BY_DATE"]),

      totalCouponCount: totalQty,

      totalCouponAmount: totalAmount,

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

  CouponRedemptionDetailModel({
    required this.couponId,
    required this.couponName,
    required this.redeemedCount,
    required this.unitPrice,
    required this.totalAmount,
  });

  factory CouponRedemptionDetailModel.fromMap(Map<String, dynamic> map) {

    return CouponRedemptionDetailModel(

      couponId: map["coupon_id"] ?? "",

      couponName: map["coupon_name"] ?? "",

      redeemedCount: (map["redeemed_count"] ?? 0).toInt(),

      unitPrice: (map["leaf_price"] ?? 0).toDouble(),

      totalAmount: (map["total_amount"] ?? 0).toDouble(),
    );
  }
}