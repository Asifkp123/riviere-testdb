class CouponReportModelNew {
  final String billId;
  final String couponId;
  final String couponName;
  final double unitPrice;
  final int couponCount;
  final double totalPrice;
  final DateTime saleDate;
  final List<BillDetail> billDetails; // ✅ Added

  CouponReportModelNew({
    required this.billId,
    required this.couponId,
    required this.couponName,
    required this.unitPrice,
    required this.couponCount,
    required this.totalPrice,
    required this.saleDate,
    this.billDetails = const [], // ✅ Added with default empty list
  });

  CouponReportModelNew copyWith({
    String? billId,
    String? couponId,
    String? couponName,
    double? unitPrice,
    int? couponCount,
    double? totalPrice,
    DateTime? saleDate,
    List<BillDetail>? billDetails, // ✅ Added
  }) {
    return CouponReportModelNew(
      billId: billId ?? this.billId,
      couponId: couponId ?? this.couponId,
      couponName: couponName ?? this.couponName,
      unitPrice: unitPrice ?? this.unitPrice,
      couponCount: couponCount ?? this.couponCount,
      totalPrice: totalPrice ?? this.totalPrice,
      saleDate: saleDate ?? this.saleDate,
      billDetails: billDetails ?? this.billDetails, // ✅ Added
    );
  }
}

// ✅ New class for individual bill details
class BillDetail {
  final String customerName;
  final String customerPhone;
  final String customerCode;
  final String customerId;
  final int quantity;
  final double totalPrice;
  final DateTime time;

  BillDetail({
    required this.customerName,
    required this.customerPhone,
    this.customerCode = '',
    this.customerId = '',
    required this.quantity,
    required this.totalPrice,
    required this.time,
  });

  BillDetail copyWith({
    String? customerName,
    String? customerPhone,
    String? customerCode,
    String? customerId,
    int? quantity,
    double? totalPrice,
    DateTime? time,
  }) {
    return BillDetail(
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      customerCode: customerCode ?? this.customerCode,
      customerId: customerId ?? this.customerId,
      quantity: quantity ?? this.quantity,
      totalPrice: totalPrice ?? this.totalPrice,
      time: time ?? this.time,
    );
  }
}

