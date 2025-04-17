class StockTransferModel {
  String transferId;
  String addedByType;
  String region;
  String regionId;
  List<dynamic> routeNumber;
  String transferStatus;
  String transferType;
  String transferTo;
  int emptyFiveGallonBottle;
  int filledFiveGallonBottle;
  DateTime addedDate;
  DateTime approvedDate;
  List<OtherProductModel>otherProductsList;
  StockTransferModel(
      this.transferId,
      this.addedByType,
      this.region,
      this.regionId,
      this.routeNumber,
      this.transferStatus,
      this.transferType,
      this.transferTo,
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