class StockTransferModel {
  String transferId;
  String region;
  String regionId;
  String routeNumber;
  String transferStatus;
  String transferType;
  String transferTo;
  String emptyFiveGallonBottle;
  String loaderFiveGallonBottle;
  DateTime addedDate;
  DateTime approvedDate;
  List<OtherProductModel>otherProductsList;
  StockTransferModel(
      this.transferId,
      this.region,
      this.regionId,
      this.routeNumber,
      this.transferStatus,
      this.transferType,
      this.transferTo,
      this.emptyFiveGallonBottle,
      this.loaderFiveGallonBottle,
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