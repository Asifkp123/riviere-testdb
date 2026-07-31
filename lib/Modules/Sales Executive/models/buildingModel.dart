import 'package:cloud_firestore/cloud_firestore.dart';

import '../../Admin(web)/models/adminModels.dart';

class BuildingModel {
  String  buildingId;
  String buildingName;
  String buildingNumber;
  String buildingRoute;
  String buildingLocation;
  String location;
  List<dynamic> deliveryDay;
  String region;
  String regionId;
  double latitude;
  double longitude;
  String section;
  BuildingModel(
      this.buildingId,
      this.buildingName,
      this.buildingNumber,
      this.buildingRoute,
      this.buildingLocation,
      this.location,
      this.deliveryDay,
      this.region,
      this.regionId,
      this.latitude,
      this.longitude,
      this.section,
      );

}



class ProductClass {
  final String productId;
  final String productName;
  final String productCategoryName;
  final String productCategoryId;
  final String productImage;
  final String productDescription;
  final String productAddedBy;
  final String productAddedByName;
  final DateTime addedTime;
  final Map<String, RegionPrice> regionalPrices;
  final String itemCode;

  ProductClass(
      this.productId,
      this.productName,
      this.productCategoryName,
      this.productCategoryId,
      this.productImage,
      this.productDescription,
      this.productAddedBy,
      this.productAddedByName,
      this.addedTime,
      this.regionalPrices,
      [this.itemCode = '']
      );

  factory ProductClass.fromFirestore(Map<String, dynamic> data) {
    Map<String, dynamic> regionsMap = data["PRODUCT_PRICE"] ?? {}; // <-- FIXED
    Map<String, RegionPrice> regionalPrices = {};

    for (String regionName in regionsMap.keys) {
      var regionData = regionsMap[regionName];
      if (regionData is Map) {
        regionalPrices[regionName] = RegionPrice(
          price: _extractDouble(regionData, "PRICE"),
          offerPrice: _extractDouble(regionData, "OFFER_PRICE"),
          offPrice: _extractDouble(regionData, "OFF_PRICE"),
        );
      }
    }

    return ProductClass(
      data["PRODUCT_ID"] ?? "",
      data["PRODUCT_NAME"] ?? "",
      data["PRODUCT_CATEGORY_NAME"] ?? "",
      data["PRODUCT_CATEGORY_ID"] ?? "",
      data["PRODUCT_IMAGE_BASE64"] ?? "",
      data["PRODUCT_DESCRIPTION"] ?? "",
      data["ADDED_BY"] ?? "",
      data["ADDED_BY_NAME"] ?? "",
      data["ADDED_TIME"] != null
          ? (data["ADDED_TIME"] as Timestamp).toDate()
          : DateTime.now(),
      regionalPrices,
      data["ITEM_CODE"] ?? "",
    );
  }

  RegionPrice? getPriceForRegion(String regionName) {
    print("Available regions: ${regionalPrices.keys}");
    return regionalPrices[regionName];

  }

  static double _extractDouble(Map<dynamic, dynamic> data, String key) {
    var value = data[key];
    if (value is double) {
      return value;
    } else if (value is num) {
      return value.toDouble();
    } else if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }
}


class StaffModelForStock {
  final String staffName;
  final String staffId;
  final String staffRegionId;

  StaffModelForStock({
    required this.staffName,
    required this.staffId,
    required this.staffRegionId,
  });
  factory StaffModelForStock.fromFirestore(Map<String, dynamic> data) {
    return StaffModelForStock(
      staffName: data['STAFF_NAME'] ?? '',
      staffId: data['STAFF_ID'] ?? '',
      staffRegionId: data['STAFF_REGION_ID'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'staffName': staffName,
      'staffId': staffId,
      'staffRegionId': staffRegionId,
    };
  }
}


class SpecialOrderModelClassExe {
  final String id;
  final List<String> routeNumber;
  final List<String> routeId;
  final String regionName;
  final String regionId;
  final List<ProductModelExe> otherProducts;
  final String addedBy;
  final String addedByType;
  final DateTime addedDate;
  final int filledFiveGallonBottle;
  final int totalDamagedCount;
  final String type;

  SpecialOrderModelClassExe({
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

  factory SpecialOrderModelClassExe.fromFirestore(String docId, Map<String, dynamic> data) {
    List<ProductModelExe> products = [];
    if (data['OTHER_PRODUCTS'] != null) {
      for (var product in data['OTHER_PRODUCTS']) {
        products.add(ProductModelExe.fromMap(product));
      }
    }

    int filledDamage = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
    int emptyDamage = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
    int totalDamage = filledDamage + emptyDamage;

    return SpecialOrderModelClassExe(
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


class ProductModelExe {
  final String productName;
  final String productCategory;
  final String productId;
  final int quantity;
  final String transferId;

  ProductModelExe({
    required this.productName,
    required this.productCategory,
    required this.productId,
    required this.quantity,
    required this.transferId,
  });

  factory ProductModelExe.fromMap(Map<String, dynamic> data) {
    return ProductModelExe(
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
class RegionPrice {
  final double price;
  final double offerPrice;
  final double offPrice;

  RegionPrice({
    required this.price,
    required this.offerPrice,
    required this.offPrice,
  });
}


