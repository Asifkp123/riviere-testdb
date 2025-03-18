import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerCategoryClass {
  String customerCategoryId;
  String customerCategoryName;
  CustomerCategoryClass(
      this.customerCategoryId,
      this.customerCategoryName,
      );
}


class CustomerDetailsSalesManager {
  String? customerId;
  String? customerCategoryName;
  String? customerCategoryId;
  String? customerRoute;
  String? customerName;
  String? customerBachelor;
  String? existingCustomer;
  String? customerMobileNumber;
  String? customerWhatsappNumber;
  String? customerEmail;
  String? customerLocation;
  String? customerBuildingName;
  String? customerBuildingNumber;
  String? customerDeliveryDate;
  String? customerFloorNumber;
  String? customerRoomNumber;
  String? customerBuildingLocation;
  double? customerLatitude;
  double? customerLongitude;
  String? customerStreetName;
  String? customerMainRoad;
  String? customerLandmark;
  String? companyPhoneNumber;
  String? authorityName;
  String? designation;
  String? shopPhoneNumber;
  String? addedAdminType;
  String? addedBy;
  String? addedByPhoneNumber;
  String? region;
  String? regionId;

  CustomerDetailsSalesManager({
    this.customerId,
    this.customerCategoryName,
    this.customerCategoryId,
    this.customerRoute,
    this.customerName,
    this.customerBachelor,
    this.existingCustomer,
    this.customerMobileNumber,
    this.customerWhatsappNumber,
    this.customerEmail,
    this.customerLocation,
    this.customerBuildingName,
    this.customerBuildingNumber,
    this.customerDeliveryDate,
    this.customerFloorNumber,
    this.customerRoomNumber,
    this.customerBuildingLocation,
    this.customerLatitude,
    this.customerLongitude,
    this.customerStreetName,
    this.customerMainRoad,
    this.customerLandmark,
    this.companyPhoneNumber,
    this.authorityName,
    this.designation,
    this.shopPhoneNumber,
    this.addedAdminType,
    this.addedBy,
    this.addedByPhoneNumber,
    this.region,
    this.regionId,
  });

}

class CustomerComplaintModel {
  final String id;
  final List<String> complaintTypes;
  final String bottleType;
  final int bottleCount;
  final String complaintDetails;
  final String status;
  final String customerId;
  final String customerName;
  final DateTime addedDate;
  final String addedBy;

  CustomerComplaintModel(
      this.id,
      this.complaintTypes,
      this.bottleType,
      this.bottleCount,
      this.complaintDetails,
      this.status,
      this.customerId,
      this.customerName,
      this.addedDate,
      this.addedBy,
      );
  factory CustomerComplaintModel.fromMap(String id, Map<String, dynamic> map) {
    return CustomerComplaintModel(
      id,
      List<String>.from(map['COMPLAINT_TYPES'] ?? []),
      map['BOTTLE_TYPE'] ?? '',
      map['BOTTLE_COUNT'] ?? 0,
      map['COMPLAINT_DETAILS'] ?? '',
      map['STATUS'] ?? '',
      map['CUSTOMER_ID'] ?? '',
      map['CUSTOMER_NAME'] ?? '',
      (map['ADDED_DATE'] as Timestamp).toDate(),
      map['ADDED_BY'] ?? '',
    );
  }
}
