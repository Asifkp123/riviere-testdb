import 'package:cloud_firestore/cloud_firestore.dart';

class RegionModel {
  String regionId;
  String regionName;
  bool isSelected;

  RegionModel(this.regionId, this.regionName, this.isSelected);


  factory RegionModel.fromMap(Map<String, dynamic> map) {
    return RegionModel(
      map['regionId'] ?? '',
      map['regionName'] ?? '',
      map['isSelected'] ?? false,
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'regionId': regionId,
      'regionName': regionName,
      'isSelected': isSelected,
    };
  }
}


class BuildingsDetails {
  String buildingId;
  String buldingRegion;
  String buldingRegionId;
  String buildingName;
  String buildingNumber;
  double buildingLatitude;
  double buildingLongitude;
  String buildingStreetName;
  String route;
  String location;
  String section;

  BuildingsDetails(
    this.buildingId,
    this.buldingRegion,
    this.buldingRegionId,
    this.buildingName,
    this.buildingNumber,
    this.buildingLatitude,
    this.buildingLongitude,
    this.buildingStreetName,
    this.route ,
    this.location,
    this.section,

  );
}

class StaffDetailsClass {
  String transferToRouteNumber;
  String section;
  String transferToRouteId;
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
  String stafflatitude;
  String stafflongitude;
  List<String> staffRoute;
  List<String> staffRouteId;
  String activeCustomer;
  String vacationCustomer;
  String addedDate;
  String vacationFrom;
  String vacationTo;
  bool isDeactivated = false;
  double creditLimit;



  StaffDetailsClass(
      this.transferToRouteNumber,
      this.section,
      this.transferToRouteId,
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
      this.stafflatitude,
      this.stafflongitude,
      this.staffRoute,
      this.staffRouteId,
      this.activeCustomer,
      this.vacationCustomer,
      this.addedDate,
      this.vacationFrom,
      this.vacationTo,
  this.creditLimit,
      {this.isDeactivated = false});
}
class RouteDetails {
  String routeId;
  String routeNo;
  String region;
  final String regionId;
  String routeName;
  String addedBy;
  DateTime addedDate;

  RouteDetails(
    this.routeId,
    this.routeNo,
    this.region,
      this.regionId,
      this.routeName,
    this.addedBy,
    this.addedDate,
  );
}

class CustomerTypeModel {
  String custId;
  String custName;
  CustomerTypeModel(this.custId, this.custName);
}

class SupplierModel {
  String supplierId;
  String SupplierName;
  SupplierModel(this.supplierId, this.SupplierName);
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
  final String productId;
  final String productName;
  final String productCategoryName;
  final String productCategoryId;
  final String productImage;
  final String productDescription;
  final String productAddedBy;
  final String productAddedByName;
  final DateTime addedTime;
  final Map<String, RegionPrice> regionalPrices;

  ProductClass(
      this.productId,
      this.productName,
      this.productCategoryName,
      this.productCategoryId,
      this.productImage,
      this.productDescription,
      this.productAddedBy,
      this.productAddedByName,
      this.addedTime,
      this.regionalPrices,
      );

  factory ProductClass.fromFirestore(Map<String, dynamic> data) {
    Map<String, dynamic> regionsMap = data["PRODUCTS"] ?? {};
    Map<String, RegionPrice> regionalPrices = {};

    for (String regionName in regionsMap.keys) {
      var regionData = regionsMap[regionName];
      if (regionData is Map) {
        regionalPrices[regionName] = RegionPrice(
          price: _extractDouble(regionData, "PRICE"),
          offerPrice: _extractDouble(regionData, "OFFER_PRICE"),
          offPrice: _extractDouble(regionData, "OFF_PRICE"),
        );
      }
    }

    return ProductClass(
      data["PRODUCT_ID"] ?? "",
      data["PRODUCT_NAME"] ?? "",
      data["PRODUCT_CATEGORY_NAME"] ?? "",
      data["PRODUCT_CATEGORY_ID"] ?? "",
      data["PRODUCT_IMAGE"] ?? "",
      data["PRODUCT_DESCRIPTION"] ?? "",
      data["ADDED_BY"] ?? "",
      data["ADDED_BY_NAME"] ?? "",
      data["ADDED_TIME"] != null
          ? (data["ADDED_TIME"] as Timestamp).toDate()
          : DateTime.now(),
      regionalPrices,
    );
  }

  RegionPrice? getPriceForRegion(String regionName) {
    return regionalPrices[regionName];
  }

  static double _extractDouble(Map<dynamic, dynamic> data, String key) {
    var value = data[key];
    if (value is double) {
      return value;
    } else if (value is num) {
      return value.toDouble();
    } else if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }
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

class LocationsModel {
  String locationId;
  String locationName;
  String regionName;

  String routeNo;
  LocationsModel(
      this.locationId, this.locationName, this.regionName, this.routeNo);
}

class ComplaintModel {
  String complaintId;
  String complaintName;
  bool selected;
  ComplaintModel(this.complaintId, this.complaintName,this.selected);
}

class OfferModel {
  String offerId;
  String regionName;
  String offerImage;
  OfferModel(this.offerId, this.regionName, this.offerImage);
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

class CustomerDetails {
  final String customerId;
  final String customerName;
  final String region;
  final String routeNumber;
  final String location;
  final String streetName;
  final String mainRoad;
  final String mobileNumber;
  final String whatsappNumber;
  final String buildingName;
  final String buildingNumber;
  final String floor;
  final String roomNumber;
  final String email;
  final String currentSupplier;
  final int weeklyConsumption;
  final int currentWeeklyConsumption;
  final double bottlePrice;
  final int numberOfDispensers;
  final String landMark;
  final String remark;
  final bool isBachelor;
  final bool isExistingCustomer;
  final bool doNotDisturb;
  final DateTime addedDate;
  final String buildingLocation;
  final String customerType;
  final String status;
  final String addedAdminType; // Add this property

  CustomerDetails({
    required this.customerId,
    required this.customerName,
    required this.region,
    required this.routeNumber,
    required this.location,
    required this.streetName,
    required this.mainRoad,
    required this.mobileNumber,
    required this.whatsappNumber,
    required this.buildingName,
    required this.buildingNumber,
    required this.floor,
    required this.roomNumber,
    required this.email,
    required this.currentSupplier,
    required this.weeklyConsumption,
    required this.currentWeeklyConsumption,
    required this.bottlePrice,
    required this.numberOfDispensers,
    required this.landMark,
    required this.remark,
    required this.isBachelor,
    required this.isExistingCustomer,
    required this.doNotDisturb,
    required this.addedDate,
    required this.buildingLocation,
    required this.customerType,
    required this.status,
    required this.addedAdminType,
  });
}
class DriverAssignmentDetails {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String routeNumber;
  final String region;
  final String regionId;
  final String buildingId;
  final String buildingName;
  final String addedDate;
  final int addedDateMilli;

  DriverAssignmentDetails({
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.routeNumber,
    required this.region,
    required this.regionId,
    required this.buildingId,
    required this.buildingName,
    required this.addedDate,
    required this.addedDateMilli,
  });
}

// class ProductClassss {
//   final String productId;
//   final String productName;
//   final String productCategoryName;
//   final String productCategoryId;
//   final String productImage;
//   final String productDescription;
//   final String productAddedBy;
//   final String productAddedByName;
//   final DateTime addedTime;
//   final Map<String, RegionPrice> regionalPrices;
//
//   ProductClassss({
//     required this.productId,
//     required this.productName,
//     required this.productCategoryName,
//     required this.productCategoryId,
//     required this.productImage,
//     required this.productDescription,
//     required this.productAddedBy,
//     required this.productAddedByName,
//     required this.addedTime,
//     required this.regionalPrices,
//   });
//
//   factory ProductClassss.fromFirestore(Map<String, dynamic> data) {
//     // Extract product data
//     Map<String, dynamic> regionsMap = data["PRODUCTS"] ?? {};
//     Map<String, RegionPrice> regionalPrices = {};
//
//     // Create regional prices map
//     for (String regionName in regionsMap.keys) {
//       var regionData = regionsMap[regionName];
//       if (regionData is Map) {
//         regionalPrices[regionName] = RegionPrice(
//           price: _extractDouble(regionData, "PRICE"),
//           offerPrice: _extractDouble(regionData, "OFFER_PRICE"),
//           offPrice: _extractDouble(regionData, "OFF_PRICE"),
//         );
//       }
//     }
//
//     return ProductClassss(
//       productId: data["PRODUCT_ID"] ?? "",
//       productName: data["PRODUCT_NAME"] ?? "",
//       productCategoryName: data["PRODUCT_CATEGORY_NAME"] ?? "",
//       productCategoryId: data["PRODUCT_CATEGORY_ID"] ?? "",
//       productImage: data["PRODUCT_IMAGE"] ?? "",
//       productDescription: data["PRODUCT_DESCRIPTION"] ?? "",
//       productAddedBy: data["ADDED_BY"] ?? "",
//       productAddedByName: data["ADDED_BY_NAME"] ?? "",
//       addedTime: data["ADDED_TIME"] != null
//           ? (data["ADDED_TIME"] as Timestamp).toDate()
//           : DateTime.now(),
//       regionalPrices: regionalPrices,
//     );
//   }
//
//   // Helper method to get price for a specific region
//   RegionPrice? getPriceForRegion(String regionName) {
//     return regionalPrices[regionName];
//   }
//
//   // Helper method to safely convert various types to double
//   static double _extractDouble(Map<dynamic, dynamic> data, String key) {
//     var value = data[key];
//     if (value is double) {
//       return value;
//     } else if (value is num) {
//       return value.toDouble();
//     } else if (value is String) {
//       return double.tryParse(value) ?? 0.0;
//     }
//     return 0.0;
//   }
// }

class RegionPrice {
  final double price;
  final double offerPrice;
  final double offPrice;

  RegionPrice({
    required this.price,
    required this.offerPrice,
    required this.offPrice,
  });
}

class CustomerComplaintModel {
  final String complaintId;
  final String customerId;
  final String customerName;
  final List<String> complaintTypes;
  final String bottleType;
  final int bottleCount;
  final String complaintDetails;
  final String status;
  final Timestamp addedDate;
  final String addedBy;
  final List<String> waterQualityIssues;
  final List<String> bottleQualityIssues;
  final List<String> deliveryProblems;
  final List<String> salesmanBehavior;
  final List<String> subscriptionIssues;
  final List<String> coolerProblems;
  final List<String> bottleDispenserIssues;

  CustomerComplaintModel({
    required this.complaintId,
    required this.customerId,
    required this.customerName,
    required this.complaintTypes,
    required this.bottleType,
    required this.bottleCount,
    required this.complaintDetails,
    required this.status,
    required this.addedDate,
    required this.addedBy,
    this.waterQualityIssues = const [],
    this.bottleQualityIssues = const [],
    this.deliveryProblems = const [],
    this.salesmanBehavior = const [],
    this.subscriptionIssues = const [],
    this.coolerProblems = const [],
    this.bottleDispenserIssues = const [],
  });
}
class DsrClearanceRequestsModelForAdmin {
  String docId;
  String customerCategory;
  String executiveRemark;
  String managerRemarkStatus;
  String managerRemark;
  String buildingName;
  String buildingId;
  String buildingNumber;
  String floor;
  String roomNumber;
  String region;
  String regionId;
  String routeNumber;
  int dsrBottle;
  double customerPrice;
  String customerId;
  String customerName;
  String customerPhone;
  DateTime addedDate;
  String whatsappNumber;
  String serviceDay;
  String email;
  String location;
  String street;
  String road;
  String status;
  String addedBy;

  DsrClearanceRequestsModelForAdmin(
      this.docId,
      this.customerCategory,
      this.executiveRemark,
      this.managerRemarkStatus,
      this.managerRemark,
      this.buildingName,
      this.buildingId,
      this.buildingNumber,
      this.floor,
      this.roomNumber,
      this.region,
      this.regionId,
      this.routeNumber,
      this.dsrBottle,
      this.customerPrice,
      this.customerId,
      this.customerName,
      this.customerPhone,
      this.addedDate,
      this.whatsappNumber,
      this.serviceDay,
      this.email,
      this.location,
      this.street,
      this.road,
      this.status,
      this.addedBy,

      );
}


class SubCategoryClass {
  final String subCategoryId;
  final String subCategoryName;
  final String mainCategoryId;
  final String mainCategoryName;

  SubCategoryClass({
    required this.subCategoryId,
    required this.subCategoryName,
    required this.mainCategoryId,
    required this.mainCategoryName,
  });

}

class EnquiryModelFetchAdmin {
  // String enquiryId;
  // String customerCategory;
  // String buildingName;
  // String buildingId;
  String customerName;
  // String customerPhone;
  // String customerId;
  // String route;
  // String buildingNumber;
  // String dndStatus;
  // String recentlyAdded;
  // String vacationStatus;
  // String enquiryStatus;
  // String followUpStatus;
  // String roomNumber;
  // String region;
  // String regionId;
  // String floor;
  // // int requiredBottles;
  // // int dsrBottles;
  // double customerPrice;
  // DateTime enquiryDate;
  // DateTime followUpDate;
  // String whatsappNumber;
  // String serviceDay;
  // String email;
  // String location;
  // String street;
  // String road;
  // String salesman;
  // String salesexecutive;
  // double customerLat;
  // double customerLong;
  // String addedType;

  EnquiryModelFetchAdmin(
      // this.enquiryId,
      // this.customerCategory,
      // this.buildingName,
      // this.buildingId,
      this.customerName,
      // this.customerPhone,
      // this.customerId,
      // this.route,
      // this.buildingNumber,
      // this.dndStatus,
      // this.recentlyAdded,
      // this.vacationStatus,
      // this.enquiryStatus,
      // this.followUpStatus,
      // this.roomNumber,
      // this.region,
      // this.regionId,
      // this.floor,
      // // this.requiredBottles,
      // // this.dsrBottles,
      // this.customerPrice,
      // this.enquiryDate,
      // this.followUpDate,
      // this.whatsappNumber,
      // this.serviceDay,
      // this.email,
      // this.location,
      // this.street,
      // this.road,
      // this.salesman,
      // this.salesexecutive,
      // // this.customerLat,
      // // this.customerLong,
      // this.addedType,

      );
  @override
  String toString() {
    return 'EnquiryModelFetchAdmin(customerName: $customerName)';
  }
}



