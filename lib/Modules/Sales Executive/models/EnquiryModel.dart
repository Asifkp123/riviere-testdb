class EnquiryModel {
  String  enquiryId;
  String customerCategory;
  String buildingName;
  String customerName;
  String customerPhone;
  String route;
  String buildingNumber;
  String dndStatus;
  String enquiryStatus;
  String roomNumber;
  String floor;
  int requiredBottles;
  double bottlePrize;
  DateTime enquiryDate;
  DateTime followUpDate;
  EnquiryModel(
      this.enquiryId,
      this.customerCategory,
      this.buildingName,
      this.customerName,
      this.customerPhone,
      this.route,
      this.buildingNumber,
      this.dndStatus,
      this.enquiryStatus,
      this.roomNumber,
      this.floor,
      this.requiredBottles,
      this.bottlePrize,
      this.enquiryDate,
      this.followUpDate,
      );

}