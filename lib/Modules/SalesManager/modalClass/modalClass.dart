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

class ShiftLocationRequestModel {
  final String requestId;
  final String customerId;
  final String region;
  final String regionId;
  final String routeNumber;
  final String location;
  final String streetName;
  final String mainRoad;
  final String buildingName;
  final String buildingNumber;
  final String floor;
  final String roomNumber;
  final String locationRemarks;
  final String requestStatus;
  final DateTime requestedDate;
  final String addedByType;

  ShiftLocationRequestModel({
    required this.requestId,
    required this.customerId,
    required this.region,
    required this.regionId,
    required this.routeNumber,
    required this.location,
    required this.streetName,
    required this.mainRoad,
    required this.buildingName,
    required this.buildingNumber,
    required this.floor,
    required this.roomNumber,
    required this.locationRemarks,
    required this.requestStatus,
    required this.requestedDate,
    required this.addedByType,
  });
}
class CustomerCareTaskModel{
  String docId;
  String customerId;
  String region;
  String route;
  String location;
  String mainRoad;
  String streetName;
  String buildingName;
  String buildingNumber;
  String floor;
  String roomNumber;
  String locationRemarks;
  String date;
  String customerStatus;
  String addedByType;
  CustomerCareTaskModel(
      this.docId,
      this.customerId,
      this.region,
      this.route,
      this.location,
      this.mainRoad,
      this.streetName,
      this.buildingName,
      this.buildingNumber,
      this.floor,
      this.roomNumber,
      this.locationRemarks,
      this.date,
      this.customerStatus,
      this.addedByType,
      );
}