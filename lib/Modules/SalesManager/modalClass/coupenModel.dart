class CouponModel {
  final String couponId;
  final String name;
  final double price;
  final String symbol;
  final double offerPrice;
  final double offer;
  final String region;
  final String offerPercentage;
   bool? isSelected;

  CouponModel({
    required this.couponId,
    required this.name,
    required this.price,
    required this.symbol,
    required this.offerPrice,
    required this.offer,
    required this.region,
    required this.offerPercentage,
     this.isSelected,
  });

  factory CouponModel.fromJson(Map<String, dynamic> json) {
    return CouponModel(
      couponId: json['COUPON_ID']??"-",
      name: json['NAME']??"-",
      price: (json['PRICE']??0).toDouble(),
      symbol: json['SYMBOL']??"-",
      offerPrice: (json['OFFER_PRICE']??0).toDouble(),
      offer: (json['OFFER']??0).toDouble(),
      region: json['REGION']??"-",
      offerPercentage: json['OFFER_PERCENTAGE']?.toString() ?? "-",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'COUPON_ID': couponId,
      'NAME': name,
      'PRICE': price,
      'SYMBOL': symbol,
      'OFFER_PRICE': offerPrice,
      'OFFER': offer,
      'REGION': region,

    };
  }
}
