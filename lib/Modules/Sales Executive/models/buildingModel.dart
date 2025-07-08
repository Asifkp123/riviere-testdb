import 'package:cloud_firestore/cloud_firestore.dart';

import '../../Admin(web)/models/adminModels.dart';

class BuildingModel {
  String  buildingId;
  String buildingName;
  String buildingNumber;
  String buildingRoute;
  String buildingLocation;
  String deliveryDay;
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
      );

  factory ProductClass.fromFirestore(Map<String, dynamic> data) {
    Map<String, dynamic> regionsMap = data["PRODUCTS"] ?? {};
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
      data["PRODUCT_IMAGE"] ?? "",
      data["PRODUCT_DESCRIPTION"] ?? "",
      data["ADDED_BY"] ?? "",
      data["ADDED_BY_NAME"] ?? "",
      data["ADDED_TIME"] != null
          ? (data["ADDED_TIME"] as Timestamp).toDate()
          : DateTime.now(),
      regionalPrices,
    );
  }

  RegionPrice? getPriceForRegion(String regionName) {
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