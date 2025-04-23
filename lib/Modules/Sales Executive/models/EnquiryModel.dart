import 'package:cloud_firestore/cloud_firestore.dart';

import '../../SalesManager/modalClass/cancelledDSRModelForSalemanager.dart';
import '../../SalesManager/modalClass/modalClass.dart';
import '../../Salesman/models/SalesManPhoneOrderModel.dart';

class EnquiryModel {
  String enquiryId;
  String customerCategory;
  String buildingName;
  String buildingId;
  String customerName;
  String customerPhone;
  String customerId;
  String route;
  String buildingNumber;
  String dndStatus;
  String recentlyAdded;
  String vacationStatus;
  String enquiryStatus;
  String followUpStatus;
  String roomNumber;
  String floor;
  int requiredBottles;
  int dsrBottles;
  double customerPrice;
  DateTime enquiryDate;
  DateTime followUpDate;



  EnquiryModel(
      this.enquiryId,
      this.customerCategory,
      this.buildingName,
      this.buildingId,
      this.customerName,
      this.customerPhone,
      this.customerId,
      this.route,
      this.buildingNumber,
      this.dndStatus,
      this.recentlyAdded,
      this.vacationStatus,
      this.enquiryStatus,
      this.followUpStatus,
      this.roomNumber,
      this.floor,
      this.requiredBottles,
      this.dsrBottles,
      this.customerPrice,
      this.enquiryDate,
      this.followUpDate,
      );

  // Dummy Data Constructor
  factory EnquiryModel.dummy() {
    return EnquiryModel(
      "12345",
      "Residence Customer",
      "1234567890",
      "Dummy Building",
      "John Doe",
      "1234567890",
      "CT1740056145380",
      "188",
      "101",
      "NO",
      "NO",
      "NO",
      "SAVED",
      "NOT_VIEWED",
      "201",
      "2",
      5,
      5,
      10.0,
      DateTime.now(),
      DateTime.now().add(const Duration(days: 7)),
    );
  }
  factory EnquiryModel.fromSalesManPhoneOrder(SalesManPhoneOrderModel order) {
    return EnquiryModel(
      order.phoneOrderId,           // enquiryId
      order.customerCategory,       // customerCategory
      order.buildingName,           // buildingName
      order.buildingId,           // buildingName
      order.customerName,           // customerName
      order.customerPhone,          // customerPhone
      order.customerId,             // customerId
      order.route,                  // route
      order.buildingNumber,         // buildingNumber
      order.dndStatus,              // dndStatus
      "NO",                         // recentlyAdded (default)
      order.customerStatus,             // vacationStatus (default)
      "",                      // enquiryStatus (default)
      "",                 // followUpStatus (default)
      order.roomNumber,             // roomNumber
      order.floor,                  // floor
      order.fiveGallonBottle,       // requiredBottles
      order.fiveGallonBottle,       // requiredBottles
      order.customerPrice,                          // customerPrice (default, adjust if needed)
      order.orderByDate,            // enquiryDate
      order.orderByDate.add(const Duration(days: 7)), // followUpDate
    );
  }
  factory EnquiryModel.fromSalesManagerCancelledDsr(CancelledDsrModelForSalesManager order) {
    return EnquiryModel(
      '',           // enquiryId
      order.customerCategory,       // customerCategory
      order.buildingName,           // buildingName
      order.buildingId,           // buildingName
      order.customerName,           // customerName
      order.customerPhone,          // customerPhone
      order.customerId,             // customerId
      order.routeNumber,                  // route
      order.buildingNumber,         // buildingNumber
      '',              // dndStatus
      "NO",                         // recentlyAdded (default)
      '',             // vacationStatus (default)
      "",                      // enquiryStatus (default)
      "",                 // followUpStatus (default)
      order.roomNumber,             // roomNumber
      order.floor,                  // floor
     order.dsrBottle.toInt(),       // requiredBottles
     order.dsrBottle.toInt(),       // requiredBottles
      order.customerPrice,                          // customerPrice (default, adjust if needed)
      order.addedDate,            // enquiryDate
    DateTime.now().add(const Duration(days: 7)), // followUpDate
    );
  }
  factory EnquiryModel.convertToEnquiryModel(CustomerDetailsSalesManager order) {
    return EnquiryModel(
      '',                         // enquiryId (if not available, leave as empty string)
      order.customerCategoryName ?? '',  // customerCategory
      order.customerBuildingName ?? '',  // buildingName
      order.customerId ?? '',          // buildingId (assuming customerId maps to buildingId)
      order.customerName ?? '',        // customerName
      order.customerMobileNumber ?? '', // customerPhone
      order.customerId ?? '',          // customerId
      order.customerRoute ?? '',       // routeNumber
      order.customerBuildingNumber ?? '', // buildingNumber
      '',                            // dndStatus
      "NO",                          // recentlyAdded (default)
      '',                            // vacationStatus (default)
      "",                            // enquiryStatus (default)
      "",                            // followUpStatus (default)
      order.customerRoomNumber ?? '',   // roomNumber
      order.customerFloorNumber ?? '',  // floor
      0,                             // requiredBottles (default, adjust if needed)
      0,                             // requiredBottles (default, adjust if needed)
      0.0,                           // customerPrice (default, adjust if needed)
      DateTime.now(),                 // enquiryDate (default to current date)
      DateTime.now().add(const Duration(days: 7)), // followUpDate (default to 7 days later)
    );
  }


  // Factory Constructor to create an object from a Map
  factory EnquiryModel.fromMap(Map<String, dynamic> map) {
    print("jdnchdcnusdybufv "+map["CUSTOMER_ID"] ?? "",);
    return EnquiryModel(
      map["ENQUIRY_ID"] ?? "",
      map["CUSTOMER_CATEGORY"] ?? "",
      map["BUILDING_NAME"] ?? "",
      map["BUILDING_ID"] ?? "",
      map["CUSTOMER_NAME"] ?? "",
      map["CUSTOMER_PHONE"] ?? "",
      map["CUSTOMER_ID"] ?? "",
      map["ROUTE_NUMBER"] ?? "",
      map["BUILDING_NUMBER"] ?? "",
      map["DND_STATUS"] ?? "",
      map["RECENTLY_ADDED"] ?? "",
      map["VACATION_STATUS"] ?? "",
      map["ENQUIRY_STATUS"] ?? "",
      map["FOLLOWUP_STATUS"] ?? "",
      map["ROOM_NUMBER"] ?? "",
      map["FLOOR"] ?? "",
      (map["REQUIRED_BOTTLES"] ?? 0).toInt(),
      (map["DSR_BOTTLES"] ?? 0).toInt(),
      (map["CUSTOMER_PRICE"] ?? 0.0).toDouble(),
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
      "BUILDING_ID": buildingId,
      "CUSTOMER_NAME": customerName,
      "CUSTOMER_PHONE": customerPhone,
      "CUSTOMER_ID": customerId,
      "ROUTE_NUMBER": route,
      "BUILDING_NUMBER": buildingNumber,
      "DND_STATUS": dndStatus,
      "RECENTLY_ADDED": recentlyAdded,
      "VACATION_STATUS": vacationStatus,
      "ENQUIRY_STATUS": enquiryStatus,
      "FOLLOWUP_STATUS": followUpStatus,
      "ROOM_NUMBER": roomNumber,
      "FLOOR": floor,
      "REQUIRED_BOTTLES": requiredBottles,
      "DSR_BOTTLES": dsrBottles,
      "CUSTOMER_PRICE": customerPrice,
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