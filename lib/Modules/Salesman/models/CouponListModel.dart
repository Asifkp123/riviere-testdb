class CouponPurchaseModel {
  final String id;          // <-- Firestore document ID
  final String couponId;
  final String couponName;
  final double price;
  final int leafCount;
  final double leafCalculationPrice;
  CouponPurchaseModel({
    required this.id,       // <-- added
    required this.couponId,
    required this.couponName,
    required this.price,
    required this.leafCount,
    required this.leafCalculationPrice,
  });

  factory CouponPurchaseModel.fromDoc(
      String docId, Map<String, dynamic> json) {
    return CouponPurchaseModel(
      id: docId,                                 // <-- assigning doc.id
      couponId: json['COUPON_ID'] ?? '',
      couponName: json['NAME'] ?? '',
      price: (json['COUPON_PRICE'] ?? 0).toDouble(),
        leafCount: (json['LEAF_COUNT'] ?? 0).toInt(),
      leafCalculationPrice: (json['COUPON_LEAF_CALCULATION_PRICE'] ?? json['COUPON_PRICE'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'COUPON_ID': couponId,
      'NAME': couponName,
      'COUPON_PRICE': price,
    };
  }
}
