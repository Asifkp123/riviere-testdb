class CouponPurchaseModel {
  final String id; // <-- Firestore document ID
  final String couponId;
  final String couponName;
  final double price;
  final int leafCount;
  final double leafCalculationPrice;
  final int usedLeafCount;
  final bool isCustomerCoupon;
  final int totalLeaf;
  final int currentStock;
  final int selectedQuantity;
  CouponPurchaseModel({
    required this.id,
    required this.couponId,
    required this.couponName,
    required this.price,
    required this.leafCount,
    required this.leafCalculationPrice,
    required this.usedLeafCount,
    this.isCustomerCoupon = false,
    required this.totalLeaf,
    required this.currentStock,
    this.selectedQuantity = 0,
  });

  factory CouponPurchaseModel.fromDoc(
    String docId,
    Map<String, dynamic> json, {
    bool isCustomerCoupon =
        false, // <-- new parameter to indicate if it's a customer coupon
  }) {
    return CouponPurchaseModel(
      id: docId, // <-- assigning doc.id
      couponId: json['COUPON_ID'] ?? '',
      couponName: json['NAME'] ?? '',
      price: (json['COUPON_PRICE'] ?? 0).toDouble(),
      leafCount: (json['LEAF_COUNT'] ?? 0).toInt(),
      leafCalculationPrice:
          (json['COUPON_LEAF_CALCULATION_PRICE'] ?? json['COUPON_PRICE'] ?? 0)
              .toDouble(),
      usedLeafCount: (json['USED_LEAF_COUNT'] ?? 0).toInt(),
      isCustomerCoupon: isCustomerCoupon,
      totalLeaf: (json['TOTAL_LEAF'] ?? 0).toInt(),
      currentStock: (json['CURRENT_STOCK'] ?? 0).toInt(),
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
