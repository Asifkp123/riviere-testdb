class CouponReportModelNew {
  final String billId;
  final String couponId;
  final String couponName;
  final double unitPrice;
  final int couponCount;
  final double totalPrice;
  final DateTime saleDate;

  CouponReportModelNew({
    required this.billId,
    required this.couponId,
    required this.couponName,
    required this.unitPrice,
    required this.couponCount,
    required this.totalPrice,
    required this.saleDate,
  });

  CouponReportModelNew copyWith({
    String? billId,
    String? couponId,
    String? couponName,
    double? unitPrice,
    int? couponCount,
    double? totalPrice,
    DateTime? saleDate,
  }) {
    return CouponReportModelNew(
      billId: billId ?? this.billId,
      couponId: couponId ?? this.couponId,
      couponName: couponName ?? this.couponName,
      unitPrice: unitPrice ?? this.unitPrice,
      couponCount: couponCount ?? this.couponCount,
      totalPrice: totalPrice ?? this.totalPrice,
      saleDate: saleDate ?? this.saleDate,
    );
  }
}
