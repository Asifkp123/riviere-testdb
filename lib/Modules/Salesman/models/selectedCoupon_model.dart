class SelectedCouponModel {
  String couponId;
  String couponName;
  int leafCount;
  double leafPrice;
  int redeemedCount;
  bool isCustomerCoupon;
  int currentStock;
  int totalLeaf;
  List<String> leafNumbers;

  SelectedCouponModel({
    required this.couponId,
    required this.couponName,
    required this.leafCount,
    required this.leafPrice,
    required this.redeemedCount,
    this.isCustomerCoupon = false,
    required this.currentStock,
    required this.totalLeaf,
    this.leafNumbers = const [],
  });

  Map<String, dynamic> toMap() => {
        "COUPON_ID": couponId,
        "COUPON_NAME": couponName,
        "LEAF_COUNT": leafCount,
        "LEAF_PRICE": leafPrice,
        "REDEEMED_COUNT": redeemedCount,
        "TOTAL_AMOUNT": leafPrice * redeemedCount,
      };
}
