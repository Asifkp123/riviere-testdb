  class CorporateCustomerModel {
  String id;
  String customerName;
  String customerPhone;
  String customerCategory;
  String buildingName;
  String buildingNumber;
  DateTime addedTime;
  List<FiveGallonBottleModel> fiveGallonBottle;

  CorporateCustomerModel(
      this.id,
      this.customerName,
      this.customerPhone,
      this.customerCategory,
      this.buildingName,
      this.buildingNumber,
      this.addedTime,
      this.fiveGallonBottle,
      );
}

class FiveGallonBottleModel {
  double deposit;
  double depositPrice;
  double facility;
  double facilityPrice;
  double totalCount;
  double totalPrice;

  FiveGallonBottleModel(
      this.deposit,
      this.depositPrice,
      this.facility,
      this.facilityPrice,
      this.totalCount,
      this.totalPrice,
      );
}
