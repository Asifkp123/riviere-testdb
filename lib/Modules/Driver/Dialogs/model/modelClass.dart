class SpecialOrderModelClass {
  final String id;
  final List<String> routeNumber;
  final List<String> routeId;
  final String regionName;
  final String regionId;
  final List<ProductModel> otherProducts;
  final String addedBy;
  final String addedByType;
  final DateTime addedDate;
  final int filledFiveGallonBottle;
  final int totalDamagedCount;
  final String type;

  SpecialOrderModelClass({
    required this.id,
    required this.routeNumber,
    required this.routeId,
    required this.regionName,
    required this.regionId,
    required this.otherProducts,
    required this.addedBy,
    required this.addedByType,
    required this.addedDate,
    required this.filledFiveGallonBottle,
    this.totalDamagedCount = 0,
    required this.type,
  });

  factory SpecialOrderModelClass.fromFirestore(String docId, Map<String, dynamic> data) {
    List<ProductModel> products = [];
    if (data['OTHER_PRODUCTS'] != null) {
      for (var product in data['OTHER_PRODUCTS']) {
        products.add(ProductModel.fromMap(product));
      }
    }

    int filledDamage = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
    int emptyDamage = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
    int totalDamage = filledDamage + emptyDamage;

    return SpecialOrderModelClass(
      id: docId,
      routeNumber: List<String>.from(data['ROUTE_NUMBER'] ?? []),
      routeId: List<String>.from(data['ROUTE_ID'] ?? []),
      regionName: data['REGION_NAME'] ?? '',
      regionId: data['REGION_ID'] ?? '',
      otherProducts: products,
      addedBy: data['ADDED_BY'] ?? '',
      addedByType: data['ADDED_BY_TYPE'] ?? '',
      addedDate: data['ADDED_DATE']?.toDate() ?? DateTime.now(),
      filledFiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
      totalDamagedCount: totalDamage,
      type: data['TYPE'] ?? '',

    );
  }
}


class ProductModel {
  final String productName;
  final String productCategory;
  final String productId;
  final int quantity;
  final String transferId;

  ProductModel({
    required this.productName,
    required this.productCategory,
    required this.productId,
    required this.quantity,
    required this.transferId,
  });

  factory ProductModel.fromMap(Map<String, dynamic> data) {
    return ProductModel(
      productName: data['productName'] ?? '',
      productCategory: data['productCategory'] ?? '',
      productId: data['productId'] ?? '',
      quantity: data['quantity'] ?? 0,
      transferId: data['transferId'] ?? '',
    );
  }
}

class DamagedBottlesClass {
  final int damageCount;
  final String routeNumber;
  final String? addedBy;
  final String? addedByType;
  final String? addedDate;

  DamagedBottlesClass({
    required this.damageCount,
    required this.routeNumber,
    this.addedBy,
    this.addedByType,
    this.addedDate,
  });
}



class ShortageExcessAmountModel {
  final String productName;
  final int quantity;
  final double price;
  final String type;
  final double totalAmount;

  ShortageExcessAmountModel({
    required this.productName,
    required this.quantity,
    required this.price,
    required this.type,
    required this.totalAmount,
  });

  factory ShortageExcessAmountModel.fromMap(Map<String, dynamic> map, String type) {
    double price = (map['PRICE'] ?? 0).toDouble();
    int quantity = map['quantity'] ?? 0;
    double totalAmount = price * quantity;

    return ShortageExcessAmountModel(
      productName: map['productName'] ?? '',
      quantity: quantity,
      price: price,
      type: type,
      totalAmount: totalAmount,
    );
  }
}


class DamageModel {
  final String id;
  final int filledCount;
  final int emptyCount;

  DamageModel({
    required this.id,
    required this.filledCount,
    required this.emptyCount,
  });

  factory DamageModel.fromMap(Map<String, dynamic> map) {
    return DamageModel(
      id: map["ID"] ?? "",
      filledCount: map["FILLED_FIVE_GALLON_BOTTLE"] ?? 0,
      emptyCount: map["EMPTY_FIVE_GALLON_BOTTLE"] ?? 0,
    );
  }
}
