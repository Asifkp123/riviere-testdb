class CouponModel {
  final String couponId;
  final String name;
  final String description;
  final String serialNumber;
  final int couponPrice;
  final int leafCount;
  final int bottleCount;
  final String couponImage;
  final String regionId;
  final String region;
  final String symbol;
  final String itemCode;

  CouponModel({
    required this.couponId,
    required this.name,
    required this.description,
    required this.serialNumber,
    required this.couponPrice,
    required this.leafCount,
    required this.bottleCount,
    required this.couponImage,
    required this.regionId,
    required this.region,
    required this.symbol,
    this.itemCode = '',
  });

  factory CouponModel.fromJson(Map<String, dynamic> json) {
    return CouponModel(
      couponId: json['COUPON_ID'] ?? '',
      name: json['NAME'] ?? '',
      description: json['DESCRIPTION'] ?? '',
      serialNumber: json['SERIAL_NUMBER'] ?? '',
      couponPrice: (json['COUPON_PRICE'] ?? 0).toInt(),
      leafCount: json['LEAF_COUNT'] ?? 0,
      bottleCount: json['BOTTLE_COUNT'] ?? 0,
      couponImage: json['COUPON_IMAGE'] ?? '',
      regionId: json['REGION_ID'] ?? '',
      region: json['REGION'] ?? '',
      symbol: json['SYMBOL'] ?? '',
      itemCode: json['ITEM_CODE'] ?? '',
    );
  }
}


class CashierModel {
  final String staffId;
  final String staffName;
  final String staffPhoneNumber;
  final String staffRegionId;
  final String staffRegion;
  final String staffJobRole;

  CashierModel({
    required this.staffId,
    required this.staffName,
    required this.staffPhoneNumber,
    required this.staffRegionId,
    required this.staffRegion,
    required this.staffJobRole,
  });

  factory CashierModel.fromJson(Map<String, dynamic> json) {
    return CashierModel(
      staffId: json['STAFF_ID'] ?? '',
      staffName: json['STAFF_NAME'] ?? '',
      staffPhoneNumber: json['STAFF_PHONE_NUMBER'] ?? '',
      staffRegionId: json['STAFF_REGION_ID'] ?? '',
      staffRegion: json['STAFF_REGION'] ?? '',
      staffJobRole: json['STAFF_JOB_ROLE'] ?? '',
    );
  }
}
