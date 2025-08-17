class StockTransferModel {
  String docId;
  String addedById;
  String addedByName;
  String transferId;
  String unitName;
  String addedByType;
  String region;
  String regionId;
  String transferRoute;
  List<dynamic> routeNumber;
  List<dynamic> routeId;
  String transferStatus;
  String transferType;
  String transferTo;
  String transferToExecutiveName;
  String transferToExecutiveId;
  String transferToRouteId;
  String transferToRouteNumber;
  int emptyFiveGallonBottle;
  int filledFiveGallonBottle;
  DateTime addedDate;
  DateTime approvedDate;
  List<OtherProductModel>otherProductsList;
  StockTransferModel(
      this.docId,
      this.addedById,
      this.addedByName,
      this.transferId,
      this.unitName,
      this.addedByType,
      this.region,
      this.regionId,
      this.transferRoute,
      this.routeNumber,
      this.routeId,
      this.transferStatus,
      this.transferType,
      this.transferTo,
      this.transferToExecutiveName,
      this.transferToExecutiveId,
      this.transferToRouteId,
      this.transferToRouteNumber,
      this.emptyFiveGallonBottle,
      this.filledFiveGallonBottle,
      this.addedDate,
      this.approvedDate,
      this.otherProductsList,
      );
}
class OtherProductModel{
  String productId;
  String productName;
  String productCategory;
  int quantity;
  String transferId;
  String transferType;
  OtherProductModel(this.productId,this.productName,this.productCategory,this.quantity,this.transferId,this.transferType);
}


class ProductConstants {
  static const String FILLED_FIVE_GALLON_NAME = "Filled Five Gallon Bottle";
  static const String EMPTY_FIVE_GALLON_NAME = "Empty Five Gallon Bottle";
  static const String FIVE_GALLON_CATEGORY = "Five Gallon Bottle";
}
