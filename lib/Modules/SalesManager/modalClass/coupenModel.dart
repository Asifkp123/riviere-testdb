class CouponModel {
  final String couponId;
  final String name;
  final double price;
  final int qty;
  final String symbol;
  final double offerPrice;
  final double offer;
  final String region;
  final String regionId;
  final String offerPercentage;
  final double couponVatAmountTotal;
  final String imageUrl;
  final int leafCount;
  final int usedLeafCount;
  final int totalLeaf;
  final int currentStock;
  bool? isSelected;
  final String itemCode;
  final String serialNumber;
  final int index;

  double get couponPrice => price;

  CouponModel({
    required this.couponId,
    required this.name,
    required this.price,
    required this.qty,
    required this.symbol,
    required this.offerPrice,
    required this.offer,
    required this.region,
    this.regionId = '',
    required this.offerPercentage,
    required this.couponVatAmountTotal,
    this.imageUrl = '',
    this.leafCount = 0,
    this.usedLeafCount = 0,
    this.totalLeaf = 0,
    this.currentStock = 0,
    this.isSelected,
    this.itemCode = '',
    this.serialNumber = '',
    this.index = 999,
  });

  factory CouponModel.fromJson(Map<String, dynamic> json) {
    final rawIndex = json['INDEX'] ?? json['INDEX_NUMBER'] ?? json['SORT_INDEX'];
    final int idxVal = rawIndex is num
        ? rawIndex.toInt()
        : (rawIndex is String ? int.tryParse(rawIndex) ?? 999 : 999);

    return CouponModel(
      couponId: json['COUPON_ID'] ?? "-",
      name: json['NAME'] ?? "-",
      price: (json['PRICE'] ?? 0).toDouble(),
      qty: (json['QUANTITY'] ?? 0).toInt(),
      symbol: json['SYMBOL'] ?? "-",
      offerPrice: (json['OFFER_PRICE'] ?? 0).toDouble(),
      offer: (json['OFFER'] ?? 0).toDouble(),
      region: json['REGION'] ?? "-",
      regionId: json['REGION_ID'] ?? json['REGION'] ?? "-",
      offerPercentage: json['OFFER_PERCENTAGE']?.toString() ?? "-",
      couponVatAmountTotal: (json['COUPON_VAT_AMOUNT_TOTAL'] ?? 0).toDouble(),
      imageUrl: json['IMAGE_URL']?.toString() ?? '',
      leafCount: (json['LEAF_COUNT'] ?? 0) is int
          ? json['LEAF_COUNT'] ?? 0
          : int.tryParse(json['LEAF_COUNT'].toString()) ?? 0,
      usedLeafCount: (json['USED_LEAF_COUNT'] ?? 0) is int
          ? json['USED_LEAF_COUNT'] ?? 0
          : int.tryParse(json['USED_LEAF_COUNT'].toString()) ?? 0,
      totalLeaf: (json['TOTAL_LEAF'] ?? 0) is int
          ? json['TOTAL_LEAF'] ?? 0
          : int.tryParse(json['TOTAL_LEAF'].toString()) ?? 0,
      currentStock: (json['CURRENT_STOCK'] ?? 0) is int
          ? json['CURRENT_STOCK'] ?? 0
          : int.tryParse(json['CURRENT_STOCK'].toString()) ?? 0,
      itemCode: json['ITEM_CODE'] ?? '',
      serialNumber: json['SERIAL_NUMBER']?.toString() ?? '',
      index: idxVal,
    );
  }
  factory CouponModel.fromMap(Map<String, dynamic> map) {
    final rawIndex = map['INDEX'] ?? map['INDEX_NUMBER'] ?? map['SORT_INDEX'];
    final int idxVal = rawIndex is num
        ? rawIndex.toInt()
        : (rawIndex is String ? int.tryParse(rawIndex) ?? 999 : 999);

    return CouponModel(
      couponId: map['COUPON_ID'] as String? ?? '',
      name: map['NAME'] as String? ?? '',
      qty: (map['QUANTITY'] ?? 0).toInt(),
      price: (map['PRICE'] as num? ?? 0).toDouble(),
      symbol: map['SYMBOL'] as String? ?? '',
      offerPrice: (map['OFFER_PRICE'] as num? ?? 0).toDouble(),
      offer: (map['OFFER'] as num? ?? 0).toDouble(),
      region: map['REGION'] as String? ?? '',
      offerPercentage: map['OFFER_PERCENTAGE'] as String? ?? '',
      couponVatAmountTotal: (map['COUPON_VAT_AMOUNT_TOTAL'] ?? 0).toDouble(),
      imageUrl: map['IMAGE_URL']?.toString() ?? '',
      leafCount: (map['LEAF_COUNT'] ?? 0) is int
          ? map['LEAF_COUNT'] ?? 0
          : int.tryParse(map['LEAF_COUNT'].toString()) ?? 0,
      usedLeafCount: (map['USED_LEAF_COUNT'] ?? 0) is int
          ? map['USED_LEAF_COUNT'] ?? 0
          : int.tryParse(map['USED_LEAF_COUNT'].toString()) ?? 0,
      totalLeaf: (map['TOTAL_LEAF'] ?? 0) is int
          ? map['TOTAL_LEAF'] ?? 0
          : int.tryParse(map['TOTAL_LEAF'].toString()) ?? 0,
      currentStock: (map['CURRENT_STOCK'] ?? 0) is int
          ? map['CURRENT_STOCK'] ?? 0
          : int.tryParse(map['CURRENT_STOCK'].toString()) ?? 0,
      itemCode: map['ITEM_CODE'] as String? ?? '',
      serialNumber: map['SERIAL_NUMBER']?.toString() ?? '',
      index: idxVal,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'COUPON_ID': couponId,
      'NAME': name,
      'PRICE': price,
      'QUANTITY': qty,
      'SYMBOL': symbol,
      'OFFER_PRICE': offerPrice,
      'OFFER': offer,
      'REGION': region,
      'ITEM_CODE': itemCode,
      'SERIAL_NUMBER': serialNumber,
      'INDEX': index,
    };
  }

  CouponModel copyWith({
    String? couponId,
    String? name,
    double? price,
    int? qty,
    String? symbol,
    double? offerPrice,
    double? offer,
    String? region,
    String? offerPercentage,
    double? couponVatAmountTotal,
    String? imageUrl,
    int? leafCount,
    int? usedLeafCount,
    int? totalLeaf,
    int? currentStock,
    bool? isSelected,
    String? itemCode,
    String? serialNumber,
    int? index,
  }) {
    return CouponModel(
      couponId: couponId ?? this.couponId,
      name: name ?? this.name,
      price: price ?? this.price,
      qty: qty ?? this.qty,
      symbol: symbol ?? this.symbol,
      offerPrice: offerPrice ?? this.offerPrice,
      offer: offer ?? this.offer,
      region: region ?? this.region,
      offerPercentage: offerPercentage ?? this.offerPercentage,
      couponVatAmountTotal: couponVatAmountTotal ?? this.couponVatAmountTotal,
      imageUrl: imageUrl ?? this.imageUrl,
      leafCount: leafCount ?? this.leafCount,
      usedLeafCount: usedLeafCount ?? this.usedLeafCount,
      totalLeaf: totalLeaf ?? this.totalLeaf,
      currentStock: currentStock ?? this.currentStock,
      isSelected: isSelected ?? this.isSelected,
      itemCode: itemCode ?? this.itemCode,
      serialNumber: serialNumber ?? this.serialNumber,
      index: index ?? this.index,
    );
  }
}

class SimpleCouponModel {
  final int bottleCount;
  final String couponId;
  final String couponImage;
  final double couponPrice;
  final String description;
  final int leafCount;
  final String name;
  final String region;
  final String regionId;
  final String serialNumber;
  final String symbol;
  final int index;

  int quantity;
  final int stock;

  SimpleCouponModel({
    required this.bottleCount,
    required this.couponId,
    required this.couponImage,
    required this.couponPrice,
    required this.description,
    required this.leafCount,
    required this.name,
    required this.region,
    required this.regionId,
    required this.serialNumber,
    required this.symbol,
    this.index = 999,
    this.quantity = 0,
    required this.stock,
  });

  factory SimpleCouponModel.fromMap(Map<String, dynamic> map, {int? indexOverride}) {
    final rawIndex = indexOverride ?? map['INDEX'] ?? map['INDEX_NUMBER'] ?? map['SORT_INDEX'];
    final int idxVal = rawIndex is num
        ? rawIndex.toInt()
        : (rawIndex is String ? int.tryParse(rawIndex) ?? 999 : 999);

    return SimpleCouponModel(
      bottleCount: (map['BOTTLE_COUNT'] as num?)?.toInt() ?? 0,
      couponId: map['COUPON_ID'] ?? '',
      couponImage: map['COUPON_IMAGE'] ?? '',
      couponPrice: (map['COUPON_PRICE'] as num?)?.toDouble() ?? 0,
      description: map['DESCRIPTION'] ?? '',
      leafCount: (map['LEAF_COUNT'] as num?)?.toInt() ?? 0,
      name: map['NAME'] ?? '',
      region: map['REGION'] ?? '',
      regionId: map['REGION_ID'] ?? '',
      serialNumber: map['SERIAL_NUMBER'] ?? '',
      symbol: map['SYMBOL'] ?? '',
      index: idxVal,
      quantity: 0,
      stock: (map['STOCK'] as num?)?.toInt() ?? 0,
    );
  }
}
