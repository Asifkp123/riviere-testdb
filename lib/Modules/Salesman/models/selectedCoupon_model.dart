class SelectedCouponModel {
  String couponId;
  String couponName;
  int leafCount;
  double leafPrice;
  int redeemedCount;

  SelectedCouponModel({
    required this.couponId,
    required this.couponName,
    required this.leafCount,
    required this.leafPrice,
    required this.redeemedCount,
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

