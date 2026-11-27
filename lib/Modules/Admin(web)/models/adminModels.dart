import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'dart:typed_data';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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

class Executive {
  final String name;
  final String id;

  Executive({required this.name, required this.id});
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
    this.route,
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
  String staffImage; // Base64 string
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
  bool isDeactivated;
  double creditLimit;
  MemoryImage? settingsimage;
  String firstName;
  String lastName;
  String userName;
  String password;
  bool isSpareStaff;
  String spareStaffStatus;

  static bool isSpareStaffEligibleRole(String? role) {
    if (role == null) return false;
    final r = role.trim().toLowerCase();
    return r == 'driver' || r == 'salesman' || r == 'sales executive';
  }

  static bool computeIsSpareStaff({
    required String? role,
    required String? status,
    required bool isDeactivated,
    required dynamic staffRoute,
  }) {
    if (!isSpareStaffEligibleRole(role)) return false;
    if (isDeactivated) return false;
    if (status == null || status.trim().toUpperCase() != 'ACTIVE') return false;

    if (staffRoute == null) return true;
    if (staffRoute is List) {
      final nonBlank = staffRoute
          .where((r) => r != null && r.toString().trim().isNotEmpty)
          .toList();
      return nonBlank.isEmpty;
    }
    if (staffRoute is String) {
      return staffRoute.trim().isEmpty;
    }
    return false;
  }

  static String computeSpareStaffStatus({
    required String? role,
    required String? status,
    required bool isDeactivated,
    required dynamic staffRoute,
  }) {
    return computeIsSpareStaff(
      role: role,
      status: status,
      isDeactivated: isDeactivated,
      staffRoute: staffRoute,
    )
        ? "Spare Staff"
        : "Not Spare Staff";
  }

  bool matchesRegion(String targetRegion) {
    final target = targetRegion.trim().toLowerCase();
    if (target.isEmpty || target == 'all' || target == 'region') return true;

    final regions = staffRegion
        .split(',')
        .map((e) => e.trim().toLowerCase())
        .where((e) => e.isNotEmpty);
    if (regions.contains(target)) return true;

    final regionIds = staffRegionId
        .split(',')
        .map((e) => e.trim().toLowerCase())
        .where((e) => e.isNotEmpty);
    if (regionIds.contains(target)) return true;

    return staffRegion.trim().toLowerCase() == target ||
        staffRegionId.trim().toLowerCase() == target;
  }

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
    this.creditLimit, {
    this.isDeactivated = false,
    this.firstName = '',
    this.lastName = '',
    this.userName = '',
    this.password = '',
    this.isSpareStaff = false,
    this.spareStaffStatus = 'Not Spare Staff',
  }) {
    DateTime? parseRobust(String dateStr) {
      final cleanStr = dateStr.trim();
      if (cleanStr.isEmpty) return null;
      try {
        final parsed = DateTime.tryParse(cleanStr);
        if (parsed != null) return DateTime(parsed.year, parsed.month, parsed.day);
        
        final datePart = cleanStr.split(' ')[0];
        final separators = ['-', '/'];
        for (var sep in separators) {
          if (datePart.contains(sep)) {
            final parts = datePart.split(sep);
            if (parts.length == 3) {
              final year = int.tryParse(parts[0].length == 4 ? parts[0] : parts[2]);
              final month = int.tryParse(parts[1]);
              final day = int.tryParse(parts[0].length == 4 ? parts[2] : parts[0]);
              if (year != null && month != null && day != null) {
                return DateTime(year, month, day);
              }
            }
          }
        }
      } catch (_) {}
      return null;
    }

    if (vacationFrom.isNotEmpty && vacationTo.isNotEmpty) {
      try {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final fromDate = parseRobust(vacationFrom);
        final toDate = parseRobust(vacationTo);

        if (fromDate != null && toDate != null) {
          if ((today.isAfter(fromDate) || today.isAtSameMomentAs(fromDate)) &&
              (today.isBefore(toDate) || today.isAtSameMomentAs(toDate))) {
            this.vacationCustomer = 'On Vacation';
          } else {
            this.vacationCustomer = 'Available';
          }
        } else if (this.vacationCustomer != 'On Vacation' && this.vacationCustomer != 'VACATION') {
          this.vacationCustomer = 'Available';
        }
      } catch (e) {
        if (this.vacationCustomer != 'On Vacation' && this.vacationCustomer != 'VACATION') {
          this.vacationCustomer = 'Available';
        }
      }
    } else if (this.vacationCustomer != 'On Vacation' && this.vacationCustomer != 'VACATION') {
      this.vacationCustomer = 'Available';
    }
  }

  // void _generateMemoryImage() {
  //   try {
  //     if (staffImage.isNotEmpty) {
  //       final Uint8List bytes = base64Decode(staffImage);
  //       if (bytes.isNotEmpty) {
  //         settingsimage = MemoryImage(bytes);
  //       } else {
  //         settingsimage = null;
  //       }
  //     } else {
  //       settingsimage = null;
  //     }
  //   } catch (e) {
  //     debugPrint('Invalid base64 image for staff $staffName $staffId : $e');
  //     settingsimage = null;
  //   }
  // }

  factory StaffDetailsClass.fromMap(Map<String, dynamic> map) {
    List<String> routes = [];
    List<String> routeIds = [];

    if (map["STAFF_ROUTE"] is List) {
      routes = List<String>.from(map["STAFF_ROUTE"]);
    } else if (map["STAFF_ROUTE"] != null) {
      routes = [map["STAFF_ROUTE"].toString()];
    }

    if (map["STAFF_ROUTE_ID"] is List) {
      routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
    } else if (map["STAFF_ROUTE_ID"] != null) {
      routeIds = [map["STAFF_ROUTE_ID"].toString()];
    }

    String staffRegion = '';
    final rawRegion = map["STAFF_REGION"] ?? map["REGION"];
    if (rawRegion is List) {
      staffRegion = (rawRegion as List)
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .join(", ");
    } else if (rawRegion != null) {
      staffRegion = rawRegion.toString().trim();
    }

    String staffRegionId = '';
    final rawRegionId = map["STAFF_REGION_ID"] ?? map["REGION_ID"];
    if (rawRegionId is List) {
      staffRegionId = (rawRegionId as List)
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .join(", ");
    } else if (rawRegionId != null) {
      staffRegionId = rawRegionId.toString().trim();
    }

    String formatTimestamp(dynamic val) {
      if (val == null) return '';
      if (val is Timestamp) {
        return DateFormat('dd-MM-yyyy').format(val.toDate());
      }
      if (val is Map) {
        final sec = val['_seconds'] ?? val['seconds'];
        if (sec != null) {
          final ms = sec is int ? sec * 1000 : (double.tryParse(sec.toString()) ?? 0.0).toInt() * 1000;
          return DateFormat('dd-MM-yyyy').format(DateTime.fromMillisecondsSinceEpoch(ms));
        }
      }
      if (val is int) {
        final ms = val < 10000000000 ? val * 1000 : val;
        return DateFormat('dd-MM-yyyy').format(DateTime.fromMillisecondsSinceEpoch(ms));
      }
      if (val is double) {
        final ms = val < 10000000000 ? (val * 1000).toInt() : val.toInt();
        return DateFormat('dd-MM-yyyy').format(DateTime.fromMillisecondsSinceEpoch(ms));
      }
      if (val is String) {
        if (val.contains('-')) return val;
        final parsedInt = int.tryParse(val);
        if (parsedInt != null) {
          final ms = parsedInt < 10000000000 ? parsedInt * 1000 : parsedInt;
          return DateFormat('dd-MM-yyyy').format(DateTime.fromMillisecondsSinceEpoch(ms));
        }
        final parsedDate = DateTime.tryParse(val);
        if (parsedDate != null) {
          return DateFormat('dd-MM-yyyy').format(parsedDate);
        }
      }
      return '';
    }

    String addedDate = formatTimestamp(map['ADDED_TIME']);
    String vacationFrom = formatTimestamp(map['VACATION_FROM']);
    String vacationTo = formatTimestamp(map['VACATION_TO']);

    String firstName = map["FIRST_NAME"]?.toString() ?? '';
    String lastName = (map["LAST_NAME"] ?? map["LAST NAME"] ?? '').toString();
    if (firstName.isEmpty && lastName.isEmpty && map["STAFF_NAME"] != null) {
      firstName = map["STAFF_NAME"].toString().trim();
      lastName = '';
    }

    String userName = (map["STAFF_USER_NAME"] ?? '').toString();
    String password = (map["STAFF_PASSWORD"] ?? '').toString();

    String staffPhone = (map["STAFF_PHONE_NUMBER"] ?? '').toString();
    String staffWhatsapp = (map["STAFF_WHATSAPP_NUMBER"] ?? '').toString();
    String staffImage = (map["STAFF_IMAGE_BASE64"] ?? map["STAFF_IMAGE"] ?? '').toString();

    double creditLimit = 0.0;
    if (map['CREDIT_LIMIT'] is num) {
      creditLimit = (map['CREDIT_LIMIT'] as num).toDouble();
    } else if (map['CREDIT_LIMIT'] != null) {
      creditLimit = double.tryParse(map['CREDIT_LIMIT'].toString()) ?? 0.0;
    }

    bool isDeact = map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO" ||
        map["STATUS"]?.toString().toUpperCase() == "INACTIVE" ||
        map["STATUS"]?.toString().toUpperCase() == "DEACTIVATED" ||
        map["IS_DEACTIVATED"] == true ||
        map["IS_DEACTIVATED"]?.toString().toLowerCase() == "true";

    String rawStatus = (map["STATUS"] ?? (isDeact ? "INACTIVE" : "ACTIVE")).toString().toUpperCase();

    String vacCustomer = (map['VACATION_STATUS'] ?? '').toString();
    if (vacationFrom.isNotEmpty && vacationTo.isNotEmpty) {
      try {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        DateTime? parseRobust(String dateStr) {
          final cleanStr = dateStr.trim();
          if (cleanStr.isEmpty) return null;
          try {
            final parsed = DateTime.tryParse(cleanStr);
            if (parsed != null) return DateTime(parsed.year, parsed.month, parsed.day);
            final datePart = cleanStr.split(' ')[0];
            final separators = ['-', '/'];
            for (var sep in separators) {
              if (datePart.contains(sep)) {
                final parts = datePart.split(sep);
                if (parts.length == 3) {
                  final year = int.tryParse(parts[0].length == 4 ? parts[0] : parts[2]);
                  final month = int.tryParse(parts[1]);
                  final day = int.tryParse(parts[0].length == 4 ? parts[2] : parts[0]);
                  if (year != null && month != null && day != null) {
                    return DateTime(year, month, day);
                  }
                }
              }
            }
          } catch (_) {}
          return null;
        }
        final fromDate = parseRobust(vacationFrom);
        final toDate = parseRobust(vacationTo);
        if (fromDate != null && toDate != null) {
          if ((today.isAfter(fromDate) || today.isAtSameMomentAs(fromDate)) &&
              (today.isBefore(toDate) || today.isAtSameMomentAs(toDate))) {
            vacCustomer = 'On Vacation';
          }
        }
      } catch (_) {}
    }

    final String staffRole = (map["STAFF_JOB_ROLE"] ?? '').toString();
    final bool isEligible = isSpareStaffEligibleRole(staffRole);

    bool isSpare = false;
    String spareStatus = "Not Spare Staff";
    final String rawSpareStatus = (map["SPARE_STAFF_STATUS"] ?? '')
        .toString()
        .trim();
    final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
    final bool isSpareBool = rawIsSpare == true ||
        rawIsSpare?.toString().toLowerCase() == "true";

    if (rawSpareStatus == "Spare Staff" || isSpareBool) {
      isSpare = true;
      spareStatus = "Spare Staff";
      if (!isEligible || isDeact || rawStatus != "ACTIVE" || vacCustomer == 'On Vacation' || routes.isNotEmpty) {
        isSpare = false;
        spareStatus = "Not Spare Staff";
      }
    } else {
      isSpare = false;
      spareStatus = "Not Spare Staff";
    }

    return StaffDetailsClass(
      (map['TRANSFER_TO_ROUTE_NUMBER'] ?? '').toString(),
      (map['SECTION'] ?? '').toString(),
      (map['TRANSFER_TO_ROUTE_ID'] ?? '').toString(),
      (map["STAFF_JOB_ROLE"] ?? '').toString(),
      (map["STAFF_ID"] ?? '').toString(),
      staffRegion,
      staffRegionId,
      (map["STAFF_EMPLOYEE_ID"] ?? '').toString(),
      (map["STAFF_EMIRATES_ID"] ?? '').toString(),
      (map["STAFF_NAME"] ?? '').toString(),
      staffImage,
      staffPhone,
      staffWhatsapp,
      (map["STAFF_LATITUDE"] ?? '').toString(),
      (map["STAFF_LONGITUDE"] ?? '').toString(),
      routes,
      routeIds,
      (map["ACTIVE_CUSTOMER"] ?? (map["STATUS"] == "INACTIVE" ? "NO" : "YES")).toString(),
      // map['VACATION_STATUS'] ?? '', // Commented out, kept in DB but calculated locally
      '',
      addedDate,
      vacationFrom,
      vacationTo,
      creditLimit,
      isDeactivated: isDeact,
      firstName: firstName,
      lastName: lastName,
      userName: userName,
      password: password,
      isSpareStaff: isSpare,
      spareStaffStatus: spareStatus,
    );
  }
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
  final String docId;
  final String productName;
  final String productCategoryName;
  final String productCategoryId;
  final String productImage;
  final String productDescription;
  final String productAddedBy;
  final String productAddedByName;
  final DateTime addedTime;
  final Map<String, RegionPrice> regionalPrices;
  final String itemCode;

  ProductClass(
    this.productId,
    this.docId,
    this.productName,
    this.productCategoryName,
    this.productCategoryId,
    this.productImage,
    this.productDescription,
    this.productAddedBy,
    this.productAddedByName,
    this.addedTime,
    this.regionalPrices,
    [this.itemCode = '']
  );

  factory ProductClass.fromFirestore(Map<String, dynamic> data) {
    Map<String, dynamic> regionsMap = data["PRODUCT_PRICE"] ?? {}; // <-- FIXED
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
      data["DOC_ID"] ?? "",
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
      data["ITEM_CODE"] ?? "",
    );
  }

  RegionPrice? getPriceForRegion(String regionName) {
    print("Available regions: ${regionalPrices.keys}");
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

class LocationPrice {
  String offPrice;
  String price;
  String offerPrice;

  LocationPrice(this.offPrice, this.price, this.offerPrice);

  @override
  String toString() =>
      'LocationPrice(offPrice: $offPrice, price: $price, offerPrice: $offerPrice)';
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

  @override
  String toString() =>
      'LocationPrices(dubai: $dubai, abuDhabi: $abuDhabi, alAin: $alAin, sharjah: $sharjah, ajman: $ajman)';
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
  String regionId;
  String routeId;
  String routeNo;
  DateTime? createdDate;

  LocationsModel(
    this.locationId,
    this.locationName,
    this.regionName,
    this.regionId,
    this.routeId,
    this.routeNo,
    this.createdDate,
  );

  factory LocationsModel.fromMap(Map<String, dynamic> map, int serialNumber) {
    DateTime? createdDate;
    if (map["ADDED_DATE"] is Timestamp) {
      createdDate = (map["ADDED_DATE"] as Timestamp).toDate();
    } else if (map["ADDED_DATE"] is String) {
      createdDate = DateTime.tryParse(map["ADDED_DATE"]);
    }

    return LocationsModel(
      map["LOCATION_ID"] ?? "",
      map["LOCATION_NAME"] ?? "",
      map["LOCATION_REGION"] ?? "",
      map["LOCATION_REGION_ID"] ?? "",
      map["LOCATION_ROUTE_ID"] ?? "",
      map["LOCATION_ROUTE"] ?? "",
      createdDate,
    );
  }
}

// class LocationsModel {
//   String locationId;
//   String locationName;
//   String regionName;
//   String regionId;
//   String routeId;
//
//   String routeNo;
//   LocationsModel(
//       this.locationId,
//       this.locationName,
//       this.regionName,
//       this.regionId,
//       this.routeId,
//       this.routeNo
//       );
// }

class ComplaintModel {
  String complaintId;
  String complaintName;
  bool selected;
  ComplaintModel(this.complaintId, this.complaintName, this.selected);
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

  List<String> notificationJobRole;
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
  final int slNO;
  final String customerId;
  final String customerCode;
  final String customerName;
  final String region;
  final String routeNumber;
  final String location;
  final String streetName;
  final String mainRoad;
  final List<dynamic> mobileNumbers;
  final List<dynamic> whatsappNumber;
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
  final List<dynamic> serviceDay; // Add this property
  final String mobilenumber; // Add this property
  final int dsrBottleCount;
  final DateTime followUpDate;
  final DateTime enquiryDate;
  final String customerCategory;
  final String addedByName;
  final String joinedDate;
  final String inactiveDate;

  CustomerDetails({
    required this.slNO,
    required this.customerId,
    required this.customerCode,
    required this.customerName,
    required this.region,
    required this.routeNumber,
    required this.location,
    required this.streetName,
    required this.mainRoad,
    required this.mobileNumbers,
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
    required this.serviceDay,
    required this.mobilenumber,
    required this.dsrBottleCount,
    required this.followUpDate,
    required this.enquiryDate,
    this.customerCategory = '',
    this.addedByName = '',
    this.joinedDate = '',
    this.inactiveDate = '',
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
  final String customerCode;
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
    required this.customerCode,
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
  int? serialNumber;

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
  String customerCode;
  String customerName;
  String customerPhone;
  DateTime addedDate;
  DateTime requestAddedDate;
  DateTime dsrClearedDate;
  String whatsappNumber;
  List<dynamic> serviceDay;
  String email;
  String location;
  String street;
  String road;
  String status;
  String addedBy;

  /// NEW FIELDS
  String foc;
  String mfoc;
  Map<String, dynamic> fiveGallonBottle;
  Map<String, dynamic> products;
  String executiveName;
  String managerName;
  String clearedByName;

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
    this.customerCode,
    this.customerName,
    this.customerPhone,
    this.addedDate,
    this.requestAddedDate,
    this.dsrClearedDate,
    this.whatsappNumber,
    this.serviceDay,
    this.email,
    this.location,
    this.street,
    this.road,
    this.status,
    this.addedBy,

    /// NEW
    this.foc,
    this.mfoc,
    this.fiveGallonBottle,
    this.products,
    this.executiveName,
    this.managerName,
    this.clearedByName,
  );

  factory DsrClearanceRequestsModelForAdmin.fromMap(Map<String, dynamic> map, [String? docId]) {
    DateTime parseDate(dynamic value) {
      if (value == null) return DateTime.now();

      if (value is Timestamp) {
        return value.toDate();
      }

      if (value is int) {
        return DateTime.fromMillisecondsSinceEpoch(value);
      }

      if (value is Map) {
        if (value['_seconds'] != null) {
          return DateTime.fromMillisecondsSinceEpoch(
              ((value['_seconds'] as num) * 1000).toInt());
        }
        if (value['seconds'] != null) {
          return DateTime.fromMillisecondsSinceEpoch(
              ((value['seconds'] as num) * 1000).toInt());
        }
      }

      if (value is String) {
        return DateTime.tryParse(value) ?? DateTime.now();
      }

      return DateTime.now();
    }
    return DsrClearanceRequestsModelForAdmin(
      docId ?? map['objectID'] ?? map['id'] ?? map['DOC_ID'] ?? map['docId'] ?? map['ID'] ?? "",

      map["CUSTOMER_CATEGORY"] ?? "",
      map["SALES_EXECUTIVE_REMARK"] ?? "",
      map["MANAGER_REMARK_ADDED_STATUS"] ?? "",
      map["MANAGER_REMARK"] ?? "",

      map["BUILDING_NAME"] ?? "",
      map["BUILDING_ID"] ?? "",
      map["BUILDING_NUMBER"] ?? "",
      map["FLOOR"] ?? "",
      map["ROOM_NUMBER"] ?? "",

      map["REGION"] ?? "",
      map["REGION_ID"] ?? "",
      map["ROUTE_NUMBER"] ?? "",

      map["DSR_BOTTLES"] ?? 0,
      (map["CUSTOMER_PRICE"] ?? 0).toDouble(),

      map["CUSTOMER_ID"] ?? "",
      map["CUSTOMER_CODE"] ?? "",
      map["CUSTOMER_NAME"] ?? "",
      map["CUSTOMER_PHONE"] ?? "",

      parseDate(map["ADDED_DATE"]),
      parseDate(map["REQUEST_ADDED_DATE"]),
      parseDate(map["DSR_CLEAREDDATE"]),
      map["WHATSAPP_NUMBER"] ?? "",
      List<dynamic>.from(map["DELIVERY_DAY"] ?? []),
      map["EMAIL_ID"] ?? "",
      map["LOCATION"] ?? "",
      map["STREET_NAME"] ?? "",
      map["MAIN_ROAD"] ?? "",
      map["STATUS"] ?? "",
      map["REQUEST_APPROVED_BY_NAME"] ?? "",

      /// NEW DATA FROM DSR_CLEARANCE_REQUESTS
      map["APPROVED_FOC_BOTTLES"]?.toString() ?? "",
      map["APPROVED_MARKETING_FOC_BOTTLES"]?.toString() ?? "",
      Map<String, dynamic>.from(map["FIVE_GALLON_BOTTLE"] ?? {}),
      Map<String, dynamic>.from(map["PRODUCTS"] ?? {}),
      map["SALES_EXECUTIVE_NAME"] ?? "",
      map["SALES_MANAGER_NAME"] ?? "",
      map["DSR_CLEARED_BY_NAME"] ?? map["CLEARED_BY_NAME"] ?? map["DSR_CLEARED_BY"] ?? "",
    );
  }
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

class ProductConstants {
  static const String FILLED_FIVE_GALLON_NAME = "Filled Five Gallon Bottle";
  static const String EMPTY_FIVE_GALLON_NAME = "Empty Five Gallon Bottle";
  static const String FIVE_GALLON_CATEGORY = "Five Gallon Bottle";
}

class ZonesModel {
  String zoneId;
  String zoneName;
  String regionName;

  ZonesModel(
    this.zoneId,
    this.zoneName,
    this.regionName,
  );
}

class CustomerReportModel {
  int? serialNo;
  String enquiryId;
  String customerCategory;
  String buildingName;
  String buildingId;
  String customerName;
  String customerPhone;
  String customerId;
  String customerCode;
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
   double customerPrice;////
  final double vatAmount;

  DateTime enquiryDate;
  final DateTime? followUpDate;
  final DateTime? addedDate;
  String whatsappNumber;
  List<dynamic> serviceDay;
  String email;
  String location;
  String street;
  String road;
  String salesman;
  String salesexecutive;
  double customerLat;
  double customerLong;
  String addedType;
  String region;
  String landmark;
  String addedBy;
  String remark;
  String section;
  String customerStatus;
  String taxCategory;
  String petBottleCustomer;
  String oneTimeCustomer;
  String creditCustomer;
  String buildingLocation;
  String authorityName;
  String designation;
  String authorityPhone;
  String trNumber;
  String creditLimit;
  String paymentMode;
  String paymentTerm;

  final int depositCount;
  final int facilityCount;
  final int hotAndCoolDispenserCount;
  Map<String, dynamic>? products;
  final Map<String, dynamic>? oldProducts;
  Map<String, dynamic>? couponData;
  Map<String, dynamic>? fiveGallonBottle;
  Map<String, dynamic>? inHandProducts;
  final List<String> customerPhoneNumbers;
   String foc;
   String mFoc;
  final DateTime? inactiveDate;
  final DateTime? activeDate;
  final DateTime? joinedDate;
  final String addedByName;
  String existingCustomer;

  bool get isExistingCustomer {
    final upper = existingCustomer.trim().toUpperCase();
    return upper == 'YES' ||
        upper == 'TRUE' ||
        upper == '1' ||
        upper == 'EXISTING CUSTOMER' ||
        upper == 'EXISTING_CUSTOMER';
  }

  CustomerReportModel(
      this.enquiryId,
      this.customerCategory,
      this.buildingName,
      this.buildingId,
      this.customerName,
      this.customerPhone,
      this.customerId,
      this.customerCode,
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
      this.customerPrice,///
      this.vatAmount,
      this.enquiryDate,
      this.followUpDate,
      this.addedDate,
      this.whatsappNumber,
      this.serviceDay,
      this.email,
      this.location,
      this.street,
      this.road,
      this.salesman,
      this.salesexecutive,
      this.customerLat,
      this.customerLong,
      this.addedType,
      this.region,
      this.landmark,
      this.addedBy,
      this.remark,
      this.section,
      this.customerStatus,
      this.taxCategory,
      this.depositCount,
      this.facilityCount,
      this.hotAndCoolDispenserCount,
      this.products,
      this.oldProducts,
      this.couponData,
      this.inHandProducts,
      this.customerPhoneNumbers,
      this.petBottleCustomer,
      this.oneTimeCustomer,
      this.creditCustomer,
      this.foc,
      this.mFoc,
      {this.serialNo,
      this.inactiveDate,
      this.activeDate,
      this.joinedDate,
      this.addedByName = "",
      this.buildingLocation = "",
      this.authorityName = "",
      this.designation = "",
      this.authorityPhone = "",
      this.trNumber = "",
      this.creditLimit = "",
      this.paymentMode = "",
      this.paymentTerm = "",
      this.existingCustomer = "",
      this.fiveGallonBottle});

   CustomerReportModel copyWith({
    String? customerName,
    String? customerPhone,
    List<String>? customerPhoneNumbers,
    double? customerPrice,
    String? taxCategory,
    String? customerStatus,
    String? whatsappNumber,
    String? email,
    String? customerCategory,
    String? dndStatus,
    String? vacationStatus,
    String? route,
    String? region,
    String? section,
    String? buildingName,
    String? buildingNumber,
    String? floor,
    String? roomNumber,
    String? landmark,
    String? street,
    String? road,
    int? requiredBottles,
    int? dsrBottles,
    double? vatAmount,
    int? depositCount,
    int? facilityCount,
    int? hotAndCoolDispenserCount,
    String? remark,
    String? location,
    List<String>? serviceDay,
    DateTime? inactiveDate,
    DateTime? activeDate,
    DateTime? joinedDate,
    String? addedByName,
    String? buildingLocation,
    String? creditCustomer,
    String? foc,
    String? mFoc,
    String? petBottleCustomer,
    String? oneTimeCustomer,
    String? authorityName,
    String? designation,
    String? authorityPhone,
    String? trNumber,
    String? creditLimit,
    String? paymentMode,
    String? paymentTerm,
    String? existingCustomer,
    Map<String, dynamic>? fiveGallonBottle,
  }) {
    return CustomerReportModel(
      enquiryId,
      customerCategory ?? this.customerCategory,
      buildingName ?? this.buildingName,
      buildingId,
      customerName ?? this.customerName,
      customerPhone ?? this.customerPhone,
      customerId,
      customerCode,
      route ?? this.route,
      buildingNumber ?? this.buildingNumber,
      dndStatus ?? this.dndStatus,
      recentlyAdded,
      vacationStatus ?? this.vacationStatus,
      enquiryStatus,
      followUpStatus,
      roomNumber ?? this.roomNumber,
      floor ?? this.floor,
      requiredBottles ?? this.requiredBottles,
      dsrBottles ?? this.dsrBottles,
      customerPrice ?? this.customerPrice,
      vatAmount ?? this.vatAmount,
      enquiryDate,
      followUpDate,
      addedDate,
      whatsappNumber ?? this.whatsappNumber,
      serviceDay ?? this.serviceDay,
      email ?? this.email,
      location ?? this.location,
      street ?? this.street,
      road ?? this.road,
      salesman,
      salesexecutive,
      customerLat,
      customerLong,
      addedType,
      region ?? this.region,
      landmark ?? this.landmark,
      addedBy,
      remark ?? this.remark,
      section ?? this.section,
      customerStatus ?? this.customerStatus,
      taxCategory ?? this.taxCategory,
      depositCount ?? this.depositCount,
      facilityCount ?? this.facilityCount,
      hotAndCoolDispenserCount ?? this.hotAndCoolDispenserCount,
      products,
      oldProducts,
      couponData,
      serialNo: serialNo,
      inHandProducts,
      customerPhoneNumbers ?? this.customerPhoneNumbers,
      petBottleCustomer ?? this.petBottleCustomer,
      oneTimeCustomer ?? this.oneTimeCustomer,
      creditCustomer ?? this.creditCustomer,
      foc ?? this.foc,
      mFoc ?? this.mFoc,
      inactiveDate: inactiveDate ?? this.inactiveDate,
      activeDate: activeDate ?? this.activeDate,
      joinedDate: joinedDate ?? this.joinedDate,
      addedByName: addedByName ?? this.addedByName,
      buildingLocation: buildingLocation ?? this.buildingLocation,
      authorityName: authorityName ?? this.authorityName,
      designation: designation ?? this.designation,
      authorityPhone: authorityPhone ?? this.authorityPhone,
      trNumber: trNumber ?? this.trNumber,
      creditLimit: creditLimit ?? this.creditLimit,
      paymentMode: paymentMode ?? this.paymentMode,
      paymentTerm: paymentTerm ?? this.paymentTerm,
      existingCustomer: existingCustomer ?? this.existingCustomer,
      fiveGallonBottle: fiveGallonBottle ?? this.fiveGallonBottle,
    );
  }

  factory CustomerReportModel.fromMap(Map<String, dynamic> map) {
    try {
      return CustomerReportModel(
        _parseFirstNonEmptyString([map["ENQUIRY_ID"], map["enquiryId"]]),
        _parseFirstNonEmptyString([map["CUSTOMER_CATEGORY"], map["customerCategory"]]),
        _parseFirstNonEmptyString([map["BUILDING_NAME"], map["buildingName"]]),
        _parseFirstNonEmptyString([map["BUILDING_ID"], map["buildingId"]]),
        _parseFirstNonEmptyString([map["CUSTOMER_NAME"], map["customerName"]]),
        _parseFirstNonEmptyString([map["CUSTOMER_PHONE"], map["customerPhone"], map["phone"]]),
        _parseFirstNonEmptyString([map["CUSTOMER_ID"], map["customerId"], map["id"]]),
        _parseFirstNonEmptyString([map["CUSTOMER_CODE"], map["customerCode"]]),
        _parseFirstNonEmptyString([map["ROUTE_NUMBER"], map["routeNumber"], map["ROUTE"], map["route"]]),
        _parseFirstNonEmptyString([map["BUILDING_NUMBER"], map["buildingNumber"]]),
        _parseFirstNonEmptyString([map["DND_STATUS"], map["dndStatus"]]),
        _parseFirstNonEmptyString([map["RECENTLY_ADDED"], map["recentlyAdded"]]),
        _parseFirstNonEmptyString([map["VACATION_STATUS"], map["vacationStatus"]]),
        _parseFirstNonEmptyString([map["ENQUIRY_STATUS"], map["enquiryStatus"]]),
        _parseFirstNonEmptyString([map["FOLLOWUP_STATUS"], map["followUpStatus"]]),
        _parseFirstNonEmptyString([map["ROOM_NUMBER"], map["roomNumber"]]),
        _parseFirstNonEmptyString([map["FLOOR"], map["floor"]]),
        _parseInt(map["REQUIRED_BOTTLES"] ?? map["requiredBottles"]),
        _parseInt(map["DSR_BOTTLES"] ?? map["dsrBottles"]),
        _parseDouble(map["CUSTOMER_PRICE"] ?? map["customerPrice"]),
        _parseDouble(map["VAT_AMOUNT"] ?? map["vatAmount"]),
        _parseNullableDate(map["ENQUIRY_DATE"] ?? map["enquiryDate"]) ?? DateTime.now(),
        _parseNullableDate(map["FOLLOW_UP_DATE"] ?? map["followUpDate"]),
        _parseNullableDate(map["ADDED_DATE"] ?? map["addedDate"] ?? map["ADDED_DATE_MILLIS"] ?? map["ADDED_BY_DATE_MILLIS"] ?? map["ENQUIRY_DATE"] ?? map["enquiryDate"]),
        _parseFirstNonEmptyString([map["WHATSAPP_NUMBER"], map["whatsappNumber"]]),
        _parseList(map["DELIVERY_DAY"] ?? map["deliveryDay"]),
        _parseFirstNonEmptyString([map["EMAIL_ID"], map["emailId"], map["EMAIL"], map["email"]]),
        _parseFirstNonEmptyString([map["LOCATION"], map["location"]]),
        _parseFirstNonEmptyString([map["STREET_NAME"], map["streetName"], map["STREET"], map["street"]]),
        _parseFirstNonEmptyString([map["MAIN_ROAD"], map["mainRoad"], map["ROAD"], map["road"]]),
        _parseFirstNonEmptyString([map["SALES_MAN"], map["SALESMAN"], map["salesMan"], map["salesman"]]),
        _parseFirstNonEmptyString([map["SALES_EXECUTIVE"], map["SALESEXECUTIVE"], map["salesExecutive"], map["salesexecutive"]]),
        _parseDouble(map["LATITUDE"] ?? map["latitude"] ?? map["customerLat"]),
        _parseDouble(map["LONGITUDE"] ?? map["longitude"] ?? map["customerLong"]),
        _parseFirstNonEmptyString([map["ADDED_ADMIN_TYPE"], map["addedAdminType"], map["addedType"]]),
        _parseFirstNonEmptyString([map["REGION"], map["region"]]),
        _parseFirstNonEmptyString([map["LAND_MARK"], map["landMark"], map["LANDMARK"], map["landmark"]]),
        _parseFirstNonEmptyString([map["ADDED_BY_NAME"], map["addedByName"], map["ADDED_BY"], map["addedBy"], map["SALES_MAN"], map["SALES_EXECUTIVE"]]),
        _parseFirstNonEmptyString([map["REMARKS"], map["remarks"], map["remark"]]),
        _parseFirstNonEmptyString([map["SECTION"], map["section"]]),
        (() {
          final s = (map["STATUS"] ?? map["status"])?.toString().trim().toUpperCase() ?? '';
          final cs = (map["CUSTOMER_STATUS"] ?? map["customerStatus"])?.toString().trim().toUpperCase() ?? '';
          final vs = (map["VACATION_STATUS"] ?? map["vacationStatus"])?.toString().trim().toUpperCase() ?? '';

          if (s == 'CANCEL' || s == 'CANCELLED' || cs == 'CANCEL' || cs == 'CANCELLED') {
            return 'CANCEL';
          }
          if (cs == 'VACATION' || vs == 'YES' || vs == 'VACATION' || vs == 'ON VACATION' || vs == 'ON_VACATION') {
            return 'VACATION';
          }
          if (cs == 'INACTIVE') {
            return 'INACTIVE';
          }
          if (cs == 'ACTIVE') {
            return 'ACTIVE';
          }
          return _parseFirstNonEmptyString([map["CUSTOMER_STATUS"], map["customerStatus"], map["STATUS"], map["status"]]);
        })(),
        _parseFirstNonEmptyString([map["CUSTOMER_TAX_CATEGORY"], map["customerTaxCategory"]]),
        _parseFiveGallonCount(map, ["DEPOSIT"], _parseInt(map["REQUIRED_BOTTLES"] ?? map["requiredBottles"])),
        _parseFiveGallonCount(map, ["FACILITY"], _parseInt(map["DSR_BOTTLES"] ?? map["dsrBottles"])),
        _parseFiveGallonCount(map, ["HOT_AND_COOL_DISPENSOR", "HOT_AND_COOL_DISPENSER"], _parseInt(map["REQUIRED_BOTTLES"] ?? map["requiredBottles"])),
        parseDynamicMap(map["PRODUCTS"] ?? map["products"]),
        parseDynamicMap(map["PRE_PRODUCTS"]),
        parseDynamicMap(map["COUPON_DATA"]),
        parseDynamicMap(map["inHandProducts"]),
        _parseStringList(map["CUSTOMER_PHONE_NUMBERS"] ?? map["customerPhoneNumbers"]),
        _parseFirstNonEmptyString([map["PET_BOTTLE_CUSTOMER"], map["petBottleCustomer"]]),
        _parseFirstNonEmptyString([map["ONE_TIME_CUSTOMER"], map["oneTimeCustomer"]]),
        _parseFirstNonEmptyString([map["CREDIT_CUSTOMER"], map["creditCustomer"]]),
        parseFocCountFromMap(map),
        parseMFocCountFromMap(map),
        inactiveDate: _parseFirstValidDate([
          map["INACTIVE_DATE"],
          map["inactiveDate"],
          map["INACTIVE_DATE_MILLIS"],
          map["inactiveDateMillis"],
        ]),
        activeDate: map["REACTIVE_DATE"] != null
            ? _parseNullableDate(map["REACTIVE_DATE"])
            : (map["ACTIVE_DATE"] != null
                ? _parseNullableDate(map["ACTIVE_DATE"])
                : _parseNullableDate(map["activeDate"] ?? map["reActiveDate"])),
        joinedDate: _parseFirstValidDate([
          map["CUSTOMER_JOINED_DATE"],
          map["customerJoinedDate"],
          map["JOINED_DATE"],
          map["joinedDate"],
          map["ADDED_BY_DATE"],
          map["ADDED_BY_DATE_MILLIS"],
          map["ADDED_DATE"],
          map["addedDate"],
          map["ADDED_DATE_MILLIS"],
        ]),
        addedByName: _parseFirstNonEmptyString([
          map["ADDED_BY_NAME"],
          map["addedByName"],
          map["added_by_name"],
        ]),
        buildingLocation: _parseFirstNonEmptyString([map["BUILDING_LOCATION"], map["buildingLocation"]]),
        authorityName: _parseFirstNonEmptyString([map["AUTHORITY_NAME"], map["authorityName"]]),
        designation: _parseFirstNonEmptyString([map["DESIGNATION"], map["designation"]]),
        authorityPhone: _parseFirstNonEmptyString([map["AUTHORITY_NUMBER"], map["STAFF_PHONE"], map["authorityPhone"]]),
        trNumber: _parseFirstNonEmptyString([map["TRN_NUMBER"], map["TR_NUMBER"], map["trNumber"]]),
        creditLimit: _parseFirstNonEmptyString([map["CREDIT_LIMIT"], map["creditLimit"]]),
        paymentMode: _parseFirstNonEmptyString([map["PAYMENT_MODE"], map["paymentMode"]]),
        paymentTerm: _parseFirstNonEmptyString([map["PAYMENT_TERM"], map["paymentTerm"]]),
        existingCustomer: (() {
          final raw = map["EXISTING_CUSTOMER"] ??
              map["existingCustomer"] ??
              map["CUSTOMER_EXISTING_CUSTOMER"] ??
              map["customerExistingCustomer"] ??
              map["isExistingCustomer"] ??
              map["existing_customer"] ??
              map["EXISTINGCUSTOMER"] ??
              map["existingcustomer"] ??
              map["CALL_TYPE"] ??
              map["callType"] ??
              map["call_type"];
          if (raw is bool) return raw ? 'YES' : 'NO';
          if (raw == 1 || raw == '1') return 'YES';
          final str = (raw ?? '').toString().trim();
          final upper = str.toUpperCase();
          if (upper == 'YES' ||
              upper == 'TRUE' ||
              upper == '1' ||
              upper == 'EXISTING CUSTOMER' ||
              upper == 'EXISTING_CUSTOMER') {
            return 'YES';
          }
          return str;
        })(),
        fiveGallonBottle: parseDynamicMap(
            map["FIVE_GALLON_BOTTLE"] ?? map["fiveGallonBottle"]),
      );
    } catch (e, st) {
      debugPrint('map["CUSTOMER_ID"]: ${map["CUSTOMER_ID"]}');
      debugPrint('EnquiryModel.fromMap error: $e\n$st');
      return CustomerReportModel(
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          0,
          0,
          0.0,
          0.0,
          DateTime.now(),
          DateTime.now(),
          DateTime.now(),
          "",
          [],
          "",
          "",
          "",
          "",
          "",
          "",
          0.0,
          0.0,
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          0,
          0,
          0,
          null,
          null,
          null,
          null,
          [],
          '',
          '',
          '',
          '',
          '',
          buildingLocation: '');
    }
  }

  static Map<String, dynamic>? parseDynamicMap(dynamic val) {
    if (val == null) return null;
    if (val is Map) {
      return Map<String, dynamic>.from(val);
    }
    if (val is String && val.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(val);
        if (decoded is Map) {
          return Map<String, dynamic>.from(decoded);
        }
      } catch (_) {}
    }
    return null;
  }

  static String formatProductsAndCoupons(CustomerReportModel report) {
    final List<String> productLines = [];

    if (report.inHandProducts != null) {
      final inHand = report.inHandProducts!;
      final fiveGallonData = inHand['fiveGallonBottle'];
      if (fiveGallonData is Map) {
        final depositData = fiveGallonData['deposit'];
        final facilityData = fiveGallonData['facility'];

        final double depositNet =
            (depositData is Map && depositData.containsKey('net'))
                ? ((depositData['net'] ?? 0.0) as num).toDouble()
                : 0.0;
        final double facilityNet =
            (facilityData is Map && facilityData.containsKey('net'))
                ? ((facilityData['net'] ?? 0.0) as num).toDouble()
                : 0.0;
        final int totalCount = (depositNet + facilityNet).toInt();

        if (totalCount > 0) {
          productLines.add('Five Gallon ($totalCount)');
        }
      }

      final productsMap = inHand['products'];
      if (productsMap is Map) {
        productsMap.forEach((_, productData) {
          if (productData is Map) {
            final String productName =
                productData['name']?.toString().trim() ?? '';
            final int totalCount =
                ((productData['totalCount'] ?? 0.0) as num).toInt();
            if (productName.isNotEmpty && totalCount > 0) {
              productLines.add('$productName ($totalCount)');
            }
          }
        });
      }

      return productLines.isEmpty ? '-' : productLines.join(', ');
    }

    final Map<String, int> productCounts = {};

    int parseIntSafe(dynamic val) {
      if (val == null) return 0;
      if (val is int) return val;
      if (val is double) return val.toInt();
      if (val is num) return val.toInt();
      return int.tryParse(val.toString()) ?? 0;
    }

    // Five Gallon (Deposit / Facility / Total) matching serviceAgreementReportScreen method
    Map<dynamic, dynamic>? fgMap = report.fiveGallonBottle;
    int deposit = 0;
    int facility = 0;
    int totalCount = 0;

    if (fgMap != null && fgMap.isNotEmpty) {
      deposit = parseIntSafe(fgMap['DEPOSIT'] ?? fgMap['deposit']);
      facility = parseIntSafe(fgMap['FACILITY'] ?? fgMap['facility']);
      final rawTotal = fgMap['TOTAL_COUNT'] ?? fgMap['totalCount'];
      totalCount = rawTotal != null ? parseIntSafe(rawTotal) : (deposit + facility);
    } else {
      deposit = report.depositCount;
      facility = report.facilityCount;
      totalCount = deposit + facility;
      if (deposit == 0 && facility == 0 && report.dsrBottles > 0) {
        totalCount = report.dsrBottles;
      }
    }

    if (deposit > 0) {
      productLines.add("Five Gallon - Deposit ($deposit)");
    }
    if (facility > 0) {
      productLines.add("Five Gallon - Facility ($facility)");
    }
    if (totalCount > 0 && deposit == 0 && facility == 0) {
      productLines.add("Five Gallon ($totalCount)");
    }

    void extractMapItem(dynamic value, {bool isCoupon = false}) {
      if (value == null) return;
      if (isCoupon) return; // Do not display coupons

      Map<dynamic, dynamic>? mapVal;
      if (value is Map) {
        mapVal = value;
      } else if (value is String && value.trim().isNotEmpty) {
        try {
          final decoded = jsonDecode(value);
          if (decoded is Map) mapVal = decoded;
        } catch (_) {}
      }
      if (mapVal == null) return;

      final String cat = (mapVal['CATEGORY'] ??
              mapVal['category'] ??
              mapVal['PRODUCT_CATEGORY'] ??
              mapVal['PRODUCT_CATEGORY_NAME'] ??
              mapVal['productCategory'] ??
              mapVal['productCategoryName'] ??
              '')
          .toString()
          .trim();
      final String catLower = cat.toLowerCase();

      final String name = (mapVal['NAME'] ??
              mapVal['name'] ??
              mapVal['PRODUCT_NAME'] ??
              mapVal['productName'] ??
              mapVal['COUPON_NAME'] ??
              mapVal['DESCRIPTION'] ??
              '')
          .toString()
          .trim();

      if (name.isEmpty) return;

      final String nameLower = name.toLowerCase();

      // Skip coupons
      final bool isItemCoupon = mapVal['IS_COUPON'] == true ||
          mapVal['isCoupon'] == true ||
          mapVal['COUPON_ID'] != null ||
          mapVal['COUPON_NAME'] != null ||
          catLower == 'coupon' ||
          catLower == 'coupons' ||
          catLower.contains('coupon') ||
          nameLower.contains('coupon');
      if (isItemCoupon) return;

      // Skip products from PRODUCT map whose CATEGORY is 'Pet Bottle'
      if (catLower == 'pet bottle' ||
          catLower == 'pet bottles' ||
          catLower.contains('pet bottle')) {
        return;
      }

      final dynamic rawQty = (mapVal['QUANTITY'] ??
          mapVal['quantity'] ??
          mapVal['QTY'] ??
          mapVal['qty'] ??
          0);

      int qty = 0;
      if (rawQty is num) {
        qty = rawQty.toInt();
      } else if (rawQty is String) {
        qty = int.tryParse(rawQty) ?? (double.tryParse(rawQty)?.toInt() ?? 0);
      }

      if (qty > 0) {
        productCounts[name] = (productCounts[name] ?? 0) + qty;
      }
    }

    if (report.products != null && report.products!.isNotEmpty) {
      report.products!.forEach((key, value) {
        extractMapItem(value, isCoupon: false);
      });
    }

    // Coupons are not displayed; report.couponData is intentionally ignored

    if (productCounts.isNotEmpty) {
      productLines.addAll(productCounts.entries.map((e) => '${e.key} (${e.value})'));
    }

    if (productLines.isEmpty) return '-';
    return productLines.join(', ');
  }

  static String getCustomerStatusDisplay(CustomerReportModel report) {
    final status = report.customerStatus.trim();
    final upper = status.toUpperCase();
    if (upper == 'CANCEL' || upper == 'CANCELLED') return 'Cancelled';

    final vac = report.vacationStatus.trim().toUpperCase();
    if (upper == 'VACATION' ||
        vac == 'YES' ||
        vac == 'ON VACATION' ||
        vac == 'ON_VACATION' ||
        vac == 'VACATION') {
      return 'On Vacation';
    }

    if (upper == 'INACTIVE') return 'Inactive';
    if (upper == 'ACTIVE') return 'Active';
    if (status.isEmpty) return 'Active';
    return status;
  }

  static String getCustomerTypeDisplay(CustomerReportModel report) {
    final List<String> types = [];
    if (report.oneTimeCustomer.trim().toUpperCase() == 'YES') {
      types.add('One Time');
    }
    if (report.creditCustomer.trim().toUpperCase() == 'YES') {
      types.add('Credit');
    }
    if (report.petBottleCustomer.trim().toUpperCase() == 'YES') {
      types.add('PET Bottle');
    }
    if (types.isNotEmpty) {
      return types.join(', ');
    }
    final cat = report.customerCategory.trim();
    final catLower = cat.toLowerCase();
    if (catLower.contains('one time') || catLower.contains('one - time')) {
      return 'One Time';
    }
    if (catLower.contains('credit')) return 'Credit';
    if (catLower.contains('pet')) return 'PET Bottle';

    return '-';
  }

  static int _extractFirstPositiveInt(List<dynamic> values) {
    for (final v in values) {
      if (v == null) continue;
      if (v is int && v > 0) return v;
      if (v is double && v > 0) return v.toInt();
      if (v is num && v > 0) return v.toInt();
      final str = v.toString().trim();
      if (str.isNotEmpty && str != 'null') {
        final parsed = int.tryParse(str) ?? (double.tryParse(str)?.toInt() ?? 0);
        if (parsed > 0) return parsed;
      }
    }
    return 0;
  }

  static String parseMFocCountFromMap(dynamic rawMap) {
    if (rawMap == null || rawMap is! Map) return "0";
    final Map<String, dynamic> map = Map<String, dynamic>.from(rawMap);

    final int approved = _extractFirstPositiveInt([
      map["APPROVED_MARKETING_FOC_BOTTLES"],
      map["approved_marketing_foc_bottles"],
      map["approvedMarketingFocBottles"],
      map["NUMBER_OF_MARKETING_FOC_BOTTLES"],
      map["number_of_marketing_foc_bottles"],
      map["numberOfMarketingFocBottles"],
      map["M_FOC_BOTTLES"],
      map["m_foc_bottles"],
      map["MARKETING_FOC_BOTTLES"],
      map["marketing_foc_bottles"],
      map["marketingFocBottles"],
      map["MARKETING_FOC"],
      map["marketing_foc"],
      map["marketingFoc"],
      map["MFOC_BOTTLES"],
      map["mfoc_bottles"],
      map["MFOC_COUNT"],
      map["MFOC"],
      map["mFoc"],
      map["mfoc"],
      map["m_foc"],
    ]);

    final int extra = _extractFirstPositiveInt([
      map["EXTRA_MFOC_REQUESTED"],
      map["extra_mfoc_requested"],
      map["extraMfocRequested"],
      map["EXTRA_APPROVED_MFOC_COUNT"],
      map["extra_approved_mfoc_count"],
      map["extraApprovedMfocCount"],
    ]);

    int nested = 0;
    final fg = map["FIVE_GALLON_BOTTLE"] ?? map["fiveGallonBottle"];
    if (fg is Map) {
      nested = _extractFirstPositiveInt([
        fg["APPROVED_MARKETING_FOC_BOTTLES"],
        fg["approved_marketing_foc_bottles"],
        fg["approvedMarketingFocBottles"],
        fg["NUMBER_OF_MARKETING_FOC_BOTTLES"],
        fg["number_of_marketing_foc_bottles"],
        fg["EXTRA_MFOC_REQUESTED"],
        fg["extra_mfoc_requested"],
        fg["EXTRA_APPROVED_MFOC_COUNT"],
        fg["extra_approved_mfoc_count"],
        fg["M_FOC_BOTTLES"],
        fg["m_foc_bottles"],
        fg["MARKETING_FOC_BOTTLES"],
        fg["marketing_foc_bottles"],
        fg["MARKETING_FOC"],
        fg["marketing_foc"],
        fg["MFOC_BOTTLES"],
        fg["MFOC"],
        fg["M_FOC"],
        fg["mFoc"],
        fg["mfoc"],
        fg["m_foc"],
      ]);
    }

    if (approved > 0 && extra > 0 && approved != extra) {
      return (approved + extra).toString();
    }
    if (approved > 0) return approved.toString();
    if (extra > 0) return extra.toString();
    if (nested > 0) return nested.toString();
    return "0";
  }

  static String parseFocCountFromMap(dynamic rawMap) {
    if (rawMap == null || rawMap is! Map) return "0";
    final Map<String, dynamic> map = Map<String, dynamic>.from(rawMap);

    final int approved = _extractFirstPositiveInt([
      map["APPROVED_FOC_BOTTLES"],
      map["approved_foc_bottles"],
      map["approvedFocBottles"],
      map["NUMBER_OF_FOC_BOTTLES"],
      map["number_of_foc_bottles"],
      map["numberOfFocBottles"],
      map["FOC_BOTTLES"],
      map["foc_bottles"],
      map["focBottles"],
      map["FOC"],
      map["foc"],
    ]);

    final int extra = _extractFirstPositiveInt([
      map["EXTRA_APPROVED_FOC_COUNT"],
      map["extra_approved_foc_count"],
      map["extraApprovedFocCount"],
      map["EXTRA_FOC_REQUESTED"],
      map["extra_foc_requested"],
      map["extraFocRequested"],
    ]);

    int nested = 0;
    final fg = map["FIVE_GALLON_BOTTLE"] ?? map["fiveGallonBottle"];
    if (fg is Map) {
      nested = _extractFirstPositiveInt([
        fg["APPROVED_FOC_BOTTLES"],
        fg["approved_foc_bottles"],
        fg["approvedFocBottles"],
        fg["EXTRA_APPROVED_FOC_COUNT"],
        fg["extra_approved_foc_count"],
        fg["EXTRA_FOC_REQUESTED"],
        fg["extra_foc_requested"],
        fg["FOC_BOTTLES"],
        fg["foc_bottles"],
        fg["FOC"],
        fg["foc"],
      ]);
    }

    if (approved > 0 && extra > 0 && approved != extra) {
      return (approved + extra).toString();
    }
    if (approved > 0) return approved.toString();
    if (extra > 0) return extra.toString();
    if (nested > 0) return nested.toString();
    return "0";
  }

  static String _parseFirstNonEmptyString(List<dynamic> values) {
    for (final v in values) {
      if (v != null) {
        final s = v.toString().trim();
        if (s.isNotEmpty && s != 'null') return s;
      }
    }
    return '';
  }

  static List<String> _parseStringList(dynamic value) {
    if (value == null) return [];

    if (value is List) {
      return value.map((e) => e.toString()).toList();
    }

    if (value is String) {
      if (value.isEmpty) return [];
      return value.split(',').map((e) => e.trim()).toList();
    }

    return [];
  }

  static String _parseString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is int || value is double) return value.toString();
    return value.toString(); // Fallback for other types
  }

  static List<dynamic> _parseList(dynamic value) {
    if (value == null) return [];
    if (value is List) return value;
    if (value is String) {
      if (value.isEmpty) return [];
      return value
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }
    return [value.toString()];
  }

  static int _parseFiveGallonCount(dynamic map, List<String> keys, int fallbackValue) {
    if (map != null && map is Map) {
      final fg = map["FIVE_GALLON_BOTTLE"];
      if (fg != null && fg is Map) {
        for (final key in keys) {
          if (fg[key] != null) {
            return _parseInt(fg[key]);
          }
        }
      }
    }
    return fallbackValue;
  }

  static DateTime _parseDate(dynamic value) {
    return _parseNullableDate(value) ?? DateTime.now();
  }
  static DateTime? _parseFirstValidDate(List<dynamic> values) {
    for (final v in values) {
      final d = _parseNullableDate(v);
      if (d != null) return d;
    }
    return null;
  }
  static DateTime? _parseNullableDate(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate().toLocal();
    if (value is DateTime) return value.toLocal();
    if (value is Map) {
      final sec = value['_seconds'] ?? value['seconds'] ?? value['_seconds_'] ?? value['seconds_'];
      if (sec != null) {
        final secNum = num.tryParse(sec.toString()) ?? 0;
        final nano = value['_nanoseconds'] ?? value['nanoseconds'] ?? 0;
        final nanoNum = num.tryParse(nano.toString()) ?? 0;
        return DateTime.fromMillisecondsSinceEpoch(
            (secNum * 1000 + (nanoNum / 1000000)).round()).toLocal();
      }
    }
    if (value is int) {
      final ms = value < 10000000000 ? value * 1000 : value;
      return DateTime.fromMillisecondsSinceEpoch(ms).toLocal();
    }
    if (value is double) {
      final ms = value < 10000000000 ? (value * 1000).toInt() : value.toInt();
      return DateTime.fromMillisecondsSinceEpoch(ms).toLocal();
    }
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty) return null;
      final parsed = DateTime.tryParse(trimmed);
      if (parsed != null) return parsed.toLocal();
      final intVal = int.tryParse(trimmed);
      if (intVal != null) {
        final ms = intVal < 10000000000 ? intVal * 1000 : intVal;
        return DateTime.fromMillisecondsSinceEpoch(ms).toLocal();
      }
      if (trimmed.contains('/')) {
        final parts = trimmed.split('/');
        if (parts.length == 3) {
          final d = int.tryParse(parts[0].trim());
          final m = int.tryParse(parts[1].trim());
          final y = int.tryParse(parts[2].trim());
          if (d != null && m != null && y != null) {
            return DateTime(y, m, d);
          }
        }
      }
      if (trimmed.contains('-')) {
        final parts = trimmed.split(' ')[0].split('-');
        if (parts.length == 3) {
          final p0 = int.tryParse(parts[0].trim());
          final p1 = int.tryParse(parts[1].trim());
          final p2 = int.tryParse(parts[2].trim());
          if (p0 != null && p1 != null && p2 != null) {
            if (p0 > 1000) {
              return DateTime(p0, p1, p2);
            } else if (p2 > 1000) {
              return DateTime(p2, p1, p0);
            }
          }
        }
      }
    }

    return null;
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  Map<String, dynamic> toMap() {
    return {
      "ENQUIRY_ID": enquiryId,
      "CUSTOMER_CATEGORY": customerCategory,
      "BUILDING_NAME": buildingName,
      "BUILDING_ID": buildingId,
      "CUSTOMER_NAME": customerName,
      "CUSTOMER_PHONE": customerPhone,
      "CUSTOMER_PHONE_NUMBERS": customerPhoneNumbers,
      "CUSTOMER_ID": customerId,
      "CUSTOMER_CODE": customerCode,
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
      "VAT_AMOUNT": vatAmount,
      "ENQUIRY_DATE": enquiryDate,
      "FOLLOWUP_DATE": followUpDate,
      "ADDED_DATE": addedDate,
      "CUSTOMER_STATUS": customerStatus,
      'TAX_CATEGORY': taxCategory,
      'FIVE_GALLON_BOTTLE': {
        'DEPOSIT': depositCount,
        'FACILITY': facilityCount,
        'TOTAL_COUNT': (depositCount + facilityCount).toDouble(),
        'HOT_AND_COOL_DISPENSOR': hotAndCoolDispenserCount,
      },
      'PRODUCTS': products,
      'COUPON_DATA': couponData,
      'EXTRA_APPROVED_FOC_COUNT': foc,
      'NUMBER_OF_MARKETING_FOC_BOTTLES': mFoc,
      "BUILDING_LOCATION": buildingLocation,
    };
  }
}

extension CustomerReportUI on CustomerReportModel {
  Map<String, dynamic> toUiMap() {
    return {
      // "Enquiry ID": enquiryId,
      "Customer ID": customerId,
      "Customer Code": customerCode,
      // "Phone": customerPhone,
      // "WhatsApp": whatsappNumber,
      "Email": email,

      "Category": customerCategory,
      // "Status": customerStatus,
      "DND Status": dndStatus,
      "Vacation Status": vacationStatus,
      // "Recently Added": recentlyAdded,

      "Route": route,
      "Region": region,
      "Section": section,

      "Building": buildingName,
      "Building No": buildingNumber,
      "Floor": floor,
      "Room No": roomNumber,
      "Landmark": landmark,

      "Service Day": serviceDay,
      "Required Bottles": requiredBottles,
      "DSR Bottles": dsrBottles,

      "Deposit Count": depositCount,
      "Facility Count": facilityCount,
      "Hot & Cool Dispenser": hotAndCoolDispenserCount,

      "Added Staff": salesman,
      "Added Type": addedType,
      "Added By": addedBy,
       "Joined Date": joinedDate,
      "Inactive Date": inactiveDate,
      "Active Date": activeDate,

      // "Enquiry Date": enquiryDate,
      // "Follow Up Date": followUpDate,
      // "Added Date": addedDate,

      "Remarks": remark,
    };
  }
}

class ReActiveReportModel {
  int? sl;
  final String id;
  final String region;
  final String route;
  final String customerCode;
  final String customerId;
  final String customerCodeOrId;
  final String customerName;
  final String customerPhone;
  final String location;
  final String buildingName;
  final String buildingNumber;
  final String floor;
  final String roomNumber;
  final DateTime? inActiveDate;
  final DateTime? reActiveDate;

  ReActiveReportModel({
    this.sl,
    required this.id,
    required this.region,
    required this.route,
    required this.customerCode,
    required this.customerId,
    required this.customerCodeOrId,
    required this.customerName,
    required this.customerPhone,
    required this.location,
    required this.buildingName,
    required this.buildingNumber,
    required this.floor,
    required this.roomNumber,
    this.inActiveDate,
    this.reActiveDate,
  });

  factory ReActiveReportModel.fromMap(Map<String, dynamic> map) {
    final code = (map['CUSTOMER_CODE'] ?? map['customerCode'] ?? '').toString().trim();
    final idVal = (map['CUSTOMER_ID'] ?? map['id'] ?? map['customerId'] ?? '').toString().trim();
    final codeOrId = (map['CUSTOMER_CODE_ID'] ?? map['customerCodeOrId'] ?? (code.isNotEmpty ? code : idVal)).toString().trim();

    return ReActiveReportModel(
      id: idVal,
      region: (map['REGION'] ?? map['region'] ?? '').toString(),
      route: (map['ROUTE_NUMBER'] ?? map['ROUTE'] ?? map['route'] ?? '').toString(),
      customerCode: code,
      customerId: idVal,
      customerCodeOrId: codeOrId.isNotEmpty ? codeOrId : '-',
      customerName: (map['CUSTOMER_NAME'] ?? map['customerName'] ?? '').toString(),
      customerPhone: (map['CUSTOMER_PHONE'] ?? map['customerPhone'] ?? '').toString(),
      location: (map['LOCATION'] ?? map['location'] ?? '').toString(),
      buildingName: (map['BUILDING_NAME'] ?? map['buildingName'] ?? '').toString(),
      buildingNumber: (map['BUILDING_NUMBER'] ?? map['buildingNumber'] ?? '').toString(),
      floor: (map['FLOOR'] ?? map['floor'] ?? '').toString(),
      roomNumber: (map['ROOM_NUMBER'] ?? map['roomNumber'] ?? '').toString(),
      inActiveDate: CustomerReportModel._parseNullableDate(map['INACTIVE_DATE'] ?? map['inactiveDate']),
      reActiveDate: CustomerReportModel._parseNullableDate(map['REACTIVE_DATE'] ?? map['reactiveDate'] ?? map['ACTIVE_DATE'] ?? map['activeDate']),
    );
  }
}

