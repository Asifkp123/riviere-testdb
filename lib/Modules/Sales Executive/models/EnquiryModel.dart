import 'package:cloud_firestore/cloud_firestore.dart';

class EnquiryModel {
  String enquiryId;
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

  // Dummy Data Constructor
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

  // Factory Constructor to create an object from a Map
  factory EnquiryModel.fromMap(Map<String, dynamic> map) {
    return EnquiryModel(
      map["ENQUIRY_ID"] ?? "",
      map["CUSTOMER_CATEGORY"] ?? "",
      map["BUILDING_NAME"] ?? "",
      map["NAME"] ?? "",
      map["PHONE"] ?? "",
      map["CUSTOMER_ID"] ?? "",
      map["ROUTE"] ?? "",
      map["BUILDING_NUMBER"] ?? "",
      map["DND_STATUS"] ?? "",
      map["ENQUIRY_STATUS"] ?? "",
      map["FOLLOWUP_STATUS"] ?? "",
      map["ROOM_NUMBER"] ?? "",
      map["FLOOR"] ?? "",
      (map["REQUIRED_BOTTLES"] ?? 0).toInt(),
      (map["BOTTLE_PRIZE"] ?? 0.0).toDouble(),
      (map["ENQUIRY_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
      (map["FOLLOWUP_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // Convert the model to a Map (for Firestore)
  Map<String, dynamic> toMap() {
    return {
      "ENQUIRY_ID": enquiryId,
      "CUSTOMER_CATEGORY": customerCategory,
      "BUILDING_NAME": buildingName,
      "NAME": customerName,
      "PHONE": customerPhone,
      "CUSTOMER_ID": customerId,
      "ROUTE": route,
      "BUILDING_NUMBER": buildingNumber,
      "DND_STATUS": dndStatus,
      "ENQUIRY_STATUS": enquiryStatus,
      "FOLLOWUP_STATUS": followUpStatus,
      "ROOM_NUMBER": roomNumber,
      "FLOOR": floor,
      "REQUIRED_BOTTLES": requiredBottles,
      "BOTTLE_PRIZE": bottlePrize,
      "ENQUIRY_DATE": enquiryDate,
      "FOLLOWUP_DATE": followUpDate,
    };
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