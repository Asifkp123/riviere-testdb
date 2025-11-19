
class MergedProductModel {
  String productId;
  String productImage;
  String productName;
  double price;
  int salesCount;
  bool isSelected;
  String plans;
  String productCategory;
  double offerPrice;
  double offerPercentage;
  String region;
  String? returnProductId;

  MergedProductModel(
      this.productId,
      this.productImage,
      this.productName,
      this.price,
      this.salesCount,
      this.isSelected,
      this.plans,
      this.productCategory,
      this.offerPrice,
      this.offerPercentage,
      this.region,
      this.returnProductId,
      );
}
