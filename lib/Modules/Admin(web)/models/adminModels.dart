class RegionModel{
  String regionId;
  String regionName;
  RegionModel(this.regionId,this.regionName);
}

class BuildingsDetails{
  String buildingId;
  String buldingRegion;
  String buldingRegionId;
  String buildingName;
  String buildingNumber;
  double buildingLatitude;
  double buildingLongitude;
  String buildingStreetName;
  BuildingsDetails(
      this.buildingId,
      this.buldingRegion,
      this.buldingRegionId,
      this.buildingName,
      this.buildingNumber,
      this.buildingLatitude,
      this.buildingLongitude,
      this.buildingStreetName,
      );
}

class StaffDetailsClass {
   String staffJobRole;
   String staffId;
   String staffRegion;
   String staffRegionId;
   String staffEmployeeId;
   String staffEmiratesId;
   String staffName;
   String staffImage;
   String staffPhoneNumber;
   String staffWhatsappNumber;
   List<String> staffRoute;
   List<String> staffRouteId;
   String activeCustomer;
   bool isDeactivated = false;

  // Constructor
  StaffDetailsClass(
     this.staffJobRole,
     this.staffId,
     this.staffRegion,
     this.staffRegionId,
     this.staffEmployeeId,
     this.staffEmiratesId,
     this.staffName,
     this.staffImage,
     this.staffPhoneNumber,
     this.staffWhatsappNumber,
     this.staffRoute,
     this.staffRouteId,
     this.activeCustomer,
      {this.isDeactivated = false}

  );
  }


class RouteDetails {
  String routeId;
  String routeNo;
  String region;
  String routeName;
  String addedBy;
  DateTime addedDate;

  RouteDetails(
    this.routeId,
    this.routeNo,
    this.region,
    this.routeName,
    this.addedBy,
    this.addedDate,
  );
}

class CustomerTypeModel {
  String custId;
  String custName;
  CustomerTypeModel(this.custId,this.custName);
}

class SupplierModel {
  String supplierId;
  String SupplierName;
  SupplierModel(this.supplierId,this.SupplierName);
}
// Product categories class.....
class ProductCategoriesClass {
  String productCategoryId;
  String productCategoryName;

  ProductCategoriesClass(
      this.productCategoryId,
      this.productCategoryName,
      );
}

// product get Class
class ProductClass {
  String productId;
  String productName;
  String productCategoryName;
  String productCategoryId;
  String productImage;
  String productDescription;
  String productAddedBy;
  final dynamic addedTime;
  String productAddedByName;

  ProductClass(
      this.productId,
      this.productName,
      this.productCategoryName,
      this.productCategoryId,
      this.productImage,
      this.productDescription,
      this.productAddedBy,
      this.addedTime,
      this.productAddedByName,

      );
}

// location vase product Price Class

class LocationPrice {
  String offPrice;
  String price;
  String offerPrice;

  LocationPrice(this.offPrice, this.price, this.offerPrice);
}
class LocationPrices {
  final LocationPrice dubai;
  final LocationPrice abuDhabi;
  final LocationPrice alAin;
  final LocationPrice sharjah;
  final LocationPrice ajman;

  LocationPrices({
    required this.dubai,
    required this.abuDhabi,
    required this.alAin,
    required this.sharjah,
    required this.ajman,
  });
}
class JobRollModel {
  String jobRollId;
  String jobRollTitle;
  JobRollModel(this.jobRollId, this.jobRollTitle);
}

class LocationsModel{
  String locationId;
  String locationName;
  String regionName;
  String routeNo;
  LocationsModel(this.locationId,this.locationName,this.regionName,this.routeNo);
}

class ComplaintModel{
  String complaintId;
  String complaintName;
  ComplaintModel(this.complaintId,this.complaintName);
}
class OfferModel{
  String offerId;
  String regionName;
  String offerImage;
  OfferModel(this.offerId,this.regionName,this.offerImage);
}

// notification class
class NotificationClass {
  String notificationId;
  String notificationTitle;
  String notificationDescription;
  String notificationAddedBy;
  String notificationAddedTime;
  String notificationJobRole;
  List<String> notificationRegionId;
  List<String> notificationRegionName;
  List<String> notificationRouteId;
  List<String> notificationRouteName;

  // Constructor
  NotificationClass(
      this.notificationId,
      this.notificationTitle,
      this.notificationDescription,
      this.notificationAddedBy,
      this.notificationAddedTime,
      this.notificationJobRole,
      this.notificationRegionId,
      this.notificationRegionName,
      this.notificationRouteId,
      this.notificationRouteName,
      );
}

