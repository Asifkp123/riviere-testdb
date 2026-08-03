class CouponDetailsModel {
  String couponId;
  String couponImage;
  String couponName;
  String symbol;
  String region;
  String regionId;
  String description;
  bool isSelected;
  num couponPrice;
  num couponOfferPrice;
  num numberOfBottles;
  num leafCount;
  int stock;
  num couponLeafCalculationPrice;
  String serialNumber;
  Map<String, dynamic> couponProducts;
  int selectedQuantity;
  int index;

  CouponDetailsModel(
      this.couponId,
      this.couponImage,
      this.couponName,
      this.symbol,
      this.region,
      this.regionId,
      this.description,
      this.isSelected,
      this.couponPrice,
      this.couponOfferPrice,
      this.numberOfBottles,
      this.leafCount,
      this.stock,
      this.couponLeafCalculationPrice,
      this.serialNumber,
      {this.selectedQuantity = 0,
      this.couponProducts = const {},
      this.index = 999}
      );

  CouponDetailsModel copyWith({
    String? couponId,
    String? couponImage,
    String? couponName,
    String? symbol,
    String? region,
    String? regionId,
    String? description,
    bool? isSelected,
    num? couponPrice,
    num? couponOfferPrice,
    num? numberOfBottles,
    num? leafCount,
    int? stock,
    num? couponLeafCalculationPrice,
    String? serialNumber,
    int? selectedQuantity,
    Map<String, dynamic>? couponProducts,
    int? index,
  }) {
    return CouponDetailsModel(
      couponId ?? this.couponId,
      couponImage ?? this.couponImage,
      couponName ?? this.couponName,
      symbol ?? this.symbol,
      region ?? this.region,
      regionId ?? this.regionId,
      description ?? this.description,
      isSelected ?? this.isSelected,
      couponPrice ?? this.couponPrice,
      couponOfferPrice ?? this.couponOfferPrice,
      numberOfBottles ?? this.numberOfBottles,
      leafCount ?? this.leafCount,
      stock ?? this.stock,
      couponLeafCalculationPrice ?? this.couponLeafCalculationPrice,
      serialNumber ?? this.serialNumber,
      selectedQuantity: selectedQuantity ?? this.selectedQuantity,
      couponProducts: couponProducts ?? this.couponProducts,
      index: index ?? this.index,
    );
  }
}
class CouponDetailsModelNew {
  final String productName;
  final String productId;
  final String imageUrl;
  final int count;
  final double productTotal;


  CouponDetailsModelNew({
    required this.productName,
    required this.productId,
    required this.imageUrl,
    required this.count,
    required this.productTotal,
  });

  CouponDetailsModelNew copyWith({
    String? productName,
    String? productId,
    String? imageUrl,
    int? count,
    double? productTotal,
  }) {
    return CouponDetailsModelNew(
      productName: productName ?? this.productName,
      productId: productId ?? this.productId,
      imageUrl: imageUrl ?? this.imageUrl,
      count: count ?? this.count,
      productTotal: productTotal ?? this.productTotal,
    );
  }
}
