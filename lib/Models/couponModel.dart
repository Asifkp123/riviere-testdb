class CouponDetailsModel {
  String couponId;
  String couponImage;
  String couponName;
  String symbol;
  String region;
  String regionId;
  bool isSelected;
  num couponPrice;
  num couponOfferPrice;
  num numberOfBottles;
  num leafCount;

  CouponDetailsModel(
      this.couponId,
      this.couponImage,
      this.couponName,
      this.symbol,
      this.region,
      this.regionId,
      this.isSelected,
      this.couponPrice,
      this.couponOfferPrice,
      this.numberOfBottles,
      this.leafCount,
      );
}