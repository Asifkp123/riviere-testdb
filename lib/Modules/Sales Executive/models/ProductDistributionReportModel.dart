import '../../../Models/productModel.dart';

class DistributionReportModel {
  String  docId;
  String  dateTime;
  String salesExecutiveName;
  String salesExecutiveId;
  String salesExecutivePhone;
  List<DistributionProductModel> providedProductList;
  List<DistributionProductModel> returnedProductList;
  DistributionReportModel(
      this.docId,
      this.dateTime,
      this.salesExecutiveName,
      this.salesExecutiveId,
      this.salesExecutivePhone,
      this.providedProductList,
      this.returnedProductList,
      );

}

class DistributionProductModel {
  final String productCategory;
  final String productName;
  final String productId;
  final int quantity;

  DistributionProductModel({
    required this.productCategory,
    required this.productName,
    required this.productId,
    required this.quantity,
  });
}

class AllProductDetailsModel {
  String  productName;
  String  productId;
  String category;
  String categoryId;
  String subCategoryId;
  String subCategory;
  AllProductDetailsModel(
      this.productName,
      this.productId,
      this.category,
      this.categoryId,
      this.subCategoryId,
      this.subCategory,
      );

}

