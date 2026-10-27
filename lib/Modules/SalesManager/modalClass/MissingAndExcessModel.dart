class MissingAndExcessModel {
  String addedByName;
  String docId;
  String routeNumber;
  String orderStatus;
  String type;
  String approvalStatus;
  List<ProductsForSalesManagerModel>productsList;
  DateTime addedDate;

  String get id => docId;

  MissingAndExcessModel(
      this.addedByName,
      this.docId,
      this.routeNumber,
      this.orderStatus,
      this.type,
      this.approvalStatus,
      this.productsList,
      this.addedDate,
   );
}
class ProductsForSalesManagerModel {
  String productId;
  String category;
  String productName;
  int quantity;
  double price;

  ProductsForSalesManagerModel(
      this.productId,
      this.category,
      this.productName,
      this.quantity,
      this.price,
      );
}

class RoutesForSalesManagerModel {
  String routeId;
  String routeName;
  String region;
  String regionId;
  RoutesForSalesManagerModel(
      this.routeId,
      this.routeName,
      this.region,
      this.regionId,
      );
}

class RouteOrExecutiveModel {
  final String id;
  final String displayName;
  final String type;
  final String regionId;
  final String? routeId;
  final String? staffId;

  RouteOrExecutiveModel({
    required this.id,
    required this.displayName,
    required this.type,
    required this.regionId,
    this.routeId,
    this.staffId,
  });
}
