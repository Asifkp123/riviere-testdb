// class ProductModel {
//   String productImage;
//   String productName;
//   String price;
//   int salesCount;
//   bool isSelected;
//   String plans;
//   String productCategory;
//
//
//   ProductModel(
//       this.productImage,
//       this.productName,
//       this.price,
//       this.salesCount,
//       this.isSelected,
//       this.plans,
//       this.productCategory,
//
//       );
// }

import 'package:flutter/cupertino.dart';

class ProductModel {
  String productId;
  String productImage;
  String productName;
  double price;
  int salesCount;
  bool isSelected;
  String plans;
  String productCategory;
  double offerPrice;
  double offPrice;
  String region;

  ProductModel(
      this.productId,
      this.productImage,
      this.productName,
      this.price,
      this.salesCount,
      this.isSelected,
      this.plans,
      this.productCategory,
      this.offerPrice,
      this.offPrice,
      this.region,
      );
}

class ExistingProductModel {
  String productId;
  String productImage;
  String productName;
  double price;
  int salesCount;
  bool isSelected;
  String plans;
  String productCategory;
  double offerPrice;
  double offPrice;
  String region;
  TextEditingController productSaleQuantity;
  TextEditingController productFacilityQuantity;
  ExistingProductModel(
      this.productId,
      this.productImage,
      this.productName,
      this.price,
      this.salesCount,
      this.isSelected,
      this.plans,
      this.productCategory,
      this.offerPrice,
      this.offPrice,
      this.region,
      this.productSaleQuantity,
      this.productFacilityQuantity,
      );
}
