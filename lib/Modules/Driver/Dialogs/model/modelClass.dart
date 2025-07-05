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