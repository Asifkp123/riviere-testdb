class EnquiryModel {
  String  enquiryId;
  String customerCategory;
  String buildingName;
  String customerName;
  String customerPhone;
  String customerId;
  String route;
  String buildingNumber;
  String dndStatus;
  String enquiryStatus;
  String followUpStatus;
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
      this.customerId,
      this.route,
      this.buildingNumber,
      this.dndStatus,
      this.enquiryStatus,
      this.followUpStatus,
      this.roomNumber,
      this.floor,
      this.requiredBottles,
      this.bottlePrize,
      this.enquiryDate,
      this.followUpDate,
      );
  factory EnquiryModel.dummy() {
    return EnquiryModel(
       "12345",
      "Residence Customer",
       "Dummy Building",
       "John Doe",
      "1234567890",
      "CT1740056145380",
       "188",
       "101",
      "Active",
      "NOT_VIEWED",
      "New",
      "201",
       "2",
       5,
       10.0,
      DateTime.now(),
       DateTime.now().add(const Duration(days: 7)),
    );
  }

}


class CustomerTypeModel{
  String categoryType;
  String categoryId;
  CustomerTypeModel(
      this.categoryType,
      this.categoryId,
      );
}