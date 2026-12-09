import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';

import '../../Customer Care (Web)/modalClass/activityModel.dart';
import '../../SalesManager/modalClass/SalesManagerPhoneOrderModel.dart';
import '../../SalesManager/modalClass/cancelledDSRModelForSalemanager.dart';
import '../../SalesManager/modalClass/modalClass.dart';
import '../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../Salesman/models/SalesManPhoneOrderModel.dart';

class EnquiryModel {
  String enquiryId;
  String customerCategory;
  String buildingName;
  int sortNumber;
  String buildingId;
  String customerName;
  String customerPhone;
  String customerId;
  String route;
  String buildingNumber;
  String buildingLocation;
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
  DateTime followedUpDate;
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
  String commonCustomerRemark;
  String section;

  String creditLimit;
  String paymentMode;
  String paymentTerm;
  String currentSupplier;
  String orderStatus;
  String isPetBottleCustomer;
  String isNewCustomerEnquiry;
  String customerCode;
  dynamic transactionImage;
  String addedByDesignation;
  String executivePhone;

  EnquiryModel(
    this.enquiryId,
    this.customerCategory,
    this.buildingName,
    this.buildingId,
    this.sortNumber,
    this.customerName,
    this.customerPhone,
    this.customerId,
    this.route,
    this.buildingNumber,
    this.buildingLocation,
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
    this.followedUpDate,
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
    this.commonCustomerRemark,
    this.section,
    this.creditLimit,
    this.paymentMode,
    this.paymentTerm,
    this.currentSupplier,
    this.orderStatus,
    this.isPetBottleCustomer,
    this.isNewCustomerEnquiry, {
    this.customerCode = "",
    this.transactionImage,
    this.addedByDesignation = "",
    this.executivePhone = "",
  });

  // Dummy Data Constructor
  factory EnquiryModel.dummy() {
    return EnquiryModel(
        "12345",
        "Residence Customer",
        "Dummy Building",
        "1234567890",
        3,
        "John Doe",
        "1234567890",
        "CT1740056145380",
        "188",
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
        DateTime.now().add(const Duration(days: 7)),
        "+4444444443",
        ["MONDAY"],
        "abc@gmail.com",
        "Dubai",
        "tfdfdf",
        "hgggggg",
        "hgggggg",
        "testtt",
        2.43333333,
        3.555555,
        "Salesman",
        'Dubai',
        'Near Mosque',
        "Ssasddd",
        "",
        '',
        "Section A",
        '',
        '',
        '',
        '',
        '',
        '',
        '',
    );
  }

  factory EnquiryModel.fromSalesManPhoneOrder(SalesManPhoneOrderModel order) {
    double safeParseDouble(String? value) {
      if (value == null || value.isEmpty) {
        return 0.0;
      }
      try {
        return double.parse(value);
      } catch (e) {
        return 0.0;
      }
    }

    return EnquiryModel(
        order.phoneOrderId, // enquiryId
        order.customerCategory, // customerCategory
        order.buildingName, // buildingName
        order.buildingId,
        0, // buildingName
        order.customerName, // customerName
        order.customerPhone, // customerPhone
        order.customerId, // customerId
        order.route, // route
        order.buildingNumber,
        '', // buildingNumber
        order.dndStatus, // dndStatus
        "NO", // recentlyAdded (default)
        order.customerStatus, // vacationStatus (default)
        "", // enquiryStatus (default)
        "", // followUpStatus (default)
        order.roomNumber, // roomNumber
        order.floor, // floor
        order.fiveGallonBottle, // requiredBottles
        order.dsrBottles, // requiredBottles
        order.customerPrice, // customerPrice (default, adjust if needed)
        order.orderByDate, // enquiryDate
        order.orderByDate.add(const Duration(days: 7)),
        order.orderByDate.add(const Duration(days: 7)),
        order.whatsappNumber,
        _parseList(order.serviceDay),
        order.email,
        order.location,
        order.street,
        order.road,
        order.salesman,
        order.salesexecutive, // followUpDate
        safeParseDouble(order.customerlat), // Safely parse latitude
        safeParseDouble(order.customerlong),
        order.salesexecutive,
        order.region,
        order.location,
        order.salesexecutive,
        order.salesexecutive,
        '',
        '',
        '',
        order.paymentMode,
        '',
        '',
        '',
        '',
        '',
        transactionImage: order.transactionImage,
        customerCode: order.customerCode,
        addedByDesignation: order.addedByDesignation,
        executivePhone: order.executivePhone,
        );
  }
  factory EnquiryModel.fromSalesManagerCancelledDsr(
      CancelledDsrModelForSalesManager order) {
    return EnquiryModel(
        '', // enquiryId
        order.customerCategory,
        order.buildingName,
        order.buildingId,
        0,
        order.customerName,
        order.customerPhone,
        order.customerId,
        order.routeNumber,
        order.buildingNumber,
        '',
        '', // dndStatus
        "NO", // recentlyAdded
        '', // vacationStatus
        "", // enquiryStatus
        "", // followUpStatus
        order.roomNumber,
        order.floor,
        order.dsrBottle.toInt(),
        order.dsrBottle.toInt(),
        order.customerPrice,
        order.addedDate,
        DateTime.now().add(const Duration(days: 7)),
        DateTime.now().add(const Duration(days: 7)),
        order.whatsappNumber,
        _parseList(order.serviceDay),
        order.email,
        order.location,
        order.street,
        order.road,
        order.salesman,
        order.salesexecutive,
        double.tryParse(order.customerlat) ?? 0.0,
        double.tryParse(order.customerlong) ?? 0.0,
        order.salesexecutive,
        order.region,
        order.location,
        order.salesexecutive,
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        customerCode: order.customerCode,
    );
  }

  factory EnquiryModel.fromDSRClearanceRequestModel(
      DsrClearanceRequestsModelForSM order) {
    return EnquiryModel(
        order.docId, // enquiryId
        order.customerCategory, // customerCategory
        order.buildingName, // buildingName
        order.buildingId,
        0, // buildingName
        order.customerName, // customerName
        order.customerPhone, // customerPhone
        order.customerId, // customerId
        order.routeNumber, // route
        order.buildingNumber,
        '', // buildingNumber
        '', // dndStatus
        "NO", // recentlyAdded (default)
        '', // vacationStatus (default)
        "", // enquiryStatus (default)
        "", // followUpStatus (default)
        order.roomNumber, // roomNumber
        order.floor, // floor
        order.dsrBottle.toInt(), // requiredBottles
        order.dsrBottle.toInt(), // requiredBottles
        order.customerPrice, // customerPrice (default, adjust if needed)
        order.addedDate, // enquiryDate
        DateTime.now().add(const Duration(days: 7)),
        DateTime.now().add(const Duration(days: 7)),
        order.whatsappNumber,
        _parseList(order.serviceDay),
        order.email,
        order.location,
        order.street,
        order.road,
        '',
        '',
        0, // followUpDate
        0,
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        customerCode: order.customerId ?? '',
    );
  }

  factory EnquiryModel.convertToEnquiryModel(
      CustomerDetailsSalesManager order) {
    return EnquiryModel(
        '', // enquiryId (if not available, leave as empty string)
        order.customerCategoryName ?? '', // customerCategory
        order.customerBuildingName ?? '', // buildingName
        order.customerId ?? '',
        0, // buildingId (assuming customerId maps to buildingId)
        order.customerName ?? '', // customerName
        order.customerMobileNumber ?? '', // customerPhone
        order.customerId ?? '', // customerId
        order.customerRoute ?? '', // routeNumber
        order.customerBuildingNumber ?? '',
        '', // buildingNumber
        '', // dndStatus
        "NO", // recentlyAdded (default)
        '', // vacationStatus (default)
        "", // enquiryStatus (default)
        "", // followUpStatus (default)
        order.customerRoomNumber ?? '', // roomNumber
        order.customerFloorNumber ?? '', // floor
        0, // requiredBottles (default, adjust if needed)
        0, // requiredBottles (default, adjust if needed)
        0.0, // customerPrice (default, adjust if needed)
        _parseDate(order.customerDeliveryDate), // enquiryDate
        DateTime.now().add(const Duration(days: 7)),
        DateTime.now().add(const Duration(days: 7)),
        order.customerWhatsappNumber ?? "",
        _parseList(order.customerDeliveryDate),
        order.customerEmail ?? "",
        order.customerLocation ?? "",
        order.customerStreetName ?? "",
        order.customerMainRoad ?? "",
        order.addedBy ?? "",
        order.addedBy ?? "", // followUpDate (default to 7 days later)
        (order.customerLatitude ?? 0).toDouble(), // followUpDate
        (order.customerLongitude ?? 0).toDouble(),
        '',
        order.region ?? "",
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        customerCode: order.customerId ?? '',
    );
  }
  factory EnquiryModel.convertToEnquiry(SalesManagerPhoneOrderModel order) {
    return EnquiryModel(
        '', // enquiryId (if not available, leave as empty string)
        order.customerCategory ?? '', // customerCategory
        order.buildingName ?? '', // buildingName
        order.buildingId ?? '',
        0, // buildingName
        // buildingId (assuming customerId maps to buildingId)
        order.customerName ?? '', // customerName
        order.customerPhone ?? '', // customerPhone
        order.customerId ?? '', // customerId
        order.route ?? '', // routeNumber
        order.buildingNumber ?? '',
        '', // buildingNumber
        '', // dndStatus
        "NO", // recentlyAdded (default)
        '', // vacationStatus (default)
        "", // enquiryStatus (default)
        "", // followUpStatus (default)
        order.roomNumber ?? '', // roomNumber
        order.floor ?? '', // floor
        0, // requiredBottles (default, adjust if needed)
        0, // requiredBottles (default, adjust if needed)
        0.0, // customerPrice (default, adjust if needed)
        order.orderByDate, // enquiryDate
        DateTime.now().add(const Duration(days: 7)),
        DateTime.now().add(const Duration(days: 7)),
        order.customerwhatsapp ?? "",
        _parseList(order.deliveryTime),
        order.customerEmail ?? "",
        order.customerlocation ?? "",
        order.customerstreet ?? "",
        order.customerMainRoad ?? "",
        order.addedBy ?? "",
        order.addedBy ?? "", // followUpDate (default to 7 days later)
        double.tryParse(order.customerlat ?? '') ?? 0.0,
        double.tryParse(order.customerlong ?? '') ?? 0.0,
        '',
        order.region ?? '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        customerCode: order.customerCode,
    );
  }

  factory EnquiryModel.fromCustomer(CustomerModel customer) {
    return EnquiryModel(
        customer.enquiryId ?? "",
        customer.customerCategory,
        customer.buildingName,
        customer.buildingId,
        0, // Default, as CustomerModel doesn't have sortNumber
        customer.customerName,
        customer.customerPhone,
        customer.customerId,
        customer.routeNumber,
        customer.buildingNumber,
        customer.buildingLocation,
        customer.dndStatus,
        customer.recentlyAdded,
        customer.customerStatus, // Map customerStatus to vacationStatus
        customer.enquiryStatus,
        "", // Default, as CustomerModel doesn't have followUpStatus
        customer.roomNumber,
        customer.floor,
        customer.requiredBottles,
        customer.dsrBottles,
        customer.customerPrice,
        customer.enquiryDate.toDate(),
        customer.followUpDate.toDate(),
        customer.followUpDate.toDate(),
        customer.whatsappNumber,
        _parseList(customer.deliveryDay),
        customer.emailId,
        customer.location,
        customer.streetName,
        customer.mainRoad,
        customer.addedByName,
        customer.addedByName, // Map addedByName to salesexecutive
        customer.latitude,
        customer.longitude,
        customer.addedAdminType,
        customer.region,
        customer.landMark,
        customer.addedByName,
        customer.remarks,
        customer.commonCustomerRemark,
        "", // Default, as CustomerModel doesn't have section
        "", // Default, as CustomerModel doesn't have creditLimit
        customer.paymentType.isNotEmpty
            ? customer.paymentType.join(", ")
            : "", // Join paymentType list
        "",
        '',
        '',
        '',
        '',
        customerCode: customer.customerCode,
        );
  }
  factory EnquiryModel.fromMap(Map<String, dynamic> map) {
    try {
      dynamic transImg;
      if (map["TRANSACTION_IMAGE"] != null) {
        try {
          if (map["TRANSACTION_IMAGE"] is Blob) {
            transImg = (map["TRANSACTION_IMAGE"] as Blob).bytes;
          } else {
            transImg = map["TRANSACTION_IMAGE"];
          }
        } catch (e) {
          print("Error handling TRANSACTION_IMAGE in EnquiryModel: $e");
        }
      }

      return EnquiryModel(
        _parseString(map["ENQUIRY_ID"]),
        _parseString(map["CUSTOMER_CATEGORY"]),
        _parseString(map["BUILDING_NAME"]),
        _parseString(map["BUILDING_ID"]),
        map["SORT_NUMBER"] ?? 0,
        _parseString(map["CUSTOMER_NAME"]),
        _parseString(map["CUSTOMER_PHONE"]),
        _parseString(map["CUSTOMER_ID"]),
        _parseString(map["ROUTE"]),
        _parseString(map["BUILDING_NUMBER"]),
        _parseString(map["BUILDING_LOCATION"]),
        _parseString(map["DND_STATUS"]),
        _parseString(map["RECENTLY_ADDED"]),
        _parseString(map["VACATION_STATUS"]),
        _parseString(map["ENQUIRY_STATUS"]),
        _parseString(map["FOLLOW_UP_STATUS"]),
        _parseString(map["ROOM_NUMBER"]),
        _parseString(map["FLOOR"]),
        map["REQUIRED_BOTTLES"] ?? 0,
        map["DSR_BOTTLES"] ?? 0,
        (map["CUSTOMER_PRICE"] ?? 0).toDouble(),

        // FIXED DATE FIELDS
        _parseDate(map["ENQUIRY_DATE"]),
        _parseDate(map["FOLLOW_UP_DATE"]),
        _parseDate(map["FOLLOWED_UP_DATE"]),

        _parseString(map["WHATSAPP_NUMBER"]),
        _parseList(map["SERVICE_DAY"]),
        _parseString(map["EMAIL"]),
        _parseString(map["LOCATION"]),
        _parseString(map["STREET"]),
        _parseString(map["ROAD"]),
        _parseString(map["SALESMAN"]),
        _parseString(map["SALESEXECUTIVE"]),
        (map["CUSTOMER_LAT"] ?? 0).toDouble(),
        (map["CUSTOMER_LONG"] ?? 0).toDouble(),
        _parseString(map["ADDED_TYPE"]),
        _parseString(map["REGION"]),
        _parseString(map["LANDMARK"]),
        _parseString(map["ADDED_BY"]),
        _parseString(map["REMARK"]),
        _parseString(map["CUSTOMER_COMMON_REMARK"]),
        _parseString(map["SECTION"]),
        _parseString(map["CREDIT_LIMIT"]),
        _parseString(map["PAYMENT_MODE"]),
        _parseString(map["PAYMENT_TERM"]),
        _parseString(map["CURRENT_SUPPLIER"]),
        _parseString(map["ORDER_STATUS"]),
        _parseString(map["PET_BOTTLE_CUSTOMER"]),
        _parseString(map["IS_NEW_CUSTOMER_ENQUIRY"]),
        customerCode: _parseString(map["CUSTOMER_CODE"] ?? map["CUSTOMER_NUMBER"] ?? map["CUST_CODE"]),
        transactionImage: transImg,
      );
    } catch (e) {
      print("EnquiryModel.fromMap error: $e");
      rethrow;
    }
  }

  static String _parseString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is List) return value.join(', ');
    if (value is int || value is double) return value.toString();
    return value.toString(); // Fallback for other types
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

  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();

    if (value is Timestamp) {
      return value.toDate();
    }

    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }

    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }

    return DateTime.now();
  }

  static List<dynamic> _parseList(dynamic value) {
    if (value == null) return [];
    if (value is List) return value;
    if (value is String) {
      if (value.isEmpty) return [];
      return value
          .split(', ')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }
    return [value.toString()];
  }
  // Factory Constructor to create an object from a Map
  // factory EnquiryModel.fromMap(Map<String, dynamic> map) {
  //   try {
  //     return EnquiryModel(
  //       map["ENQUIRY_ID"]          ?? "",
  //       map["CUSTOMER_CATEGORY"]   ?? "",
  //       map["BUILDING_NAME"]       ?? "",
  //       map["BUILDING_ID"]         ?? "",
  //       map["CUSTOMER_NAME"]       ?? "",
  //       map["CUSTOMER_PHONE"]      ?? "",
  //       map["CUSTOMER_ID"]         ?? "",
  //       map["ROUTE_NUMBER"]        ?? "",
  //       map["BUILDING_NUMBER"]     ?? "",
  //       map["DND_STATUS"]          ?? "",
  //       map["RECENTLY_ADDED"]      ?? "",
  //       map["VACATION_STATUS"]     ?? "",
  //       map["ENQUIRY_STATUS"]      ?? "",
  //       map["FOLLOWUP_STATUS"]     ?? "",
  //       map["ROOM_NUMBER"]         ?? "",
  //       map["FLOOR"]               ?? "",
  //       (map["REQUIRED_BOTTLES"]   ?? 0).toInt(),
  //       (map["DSR_BOTTLES"]        ?? 0).toInt(),
  //       (map["CUSTOMER_PRICE"]     ?? 0.0).toDouble(),
  //       (map["ENQUIRY_DATE"]  as Timestamp?)?.toDate() ?? DateTime.now(),
  //       (map["FOLLOWUP_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
  //       map["WHATSAPP_NUMBER"] ?? "",
  //       map["DELIVERY_DAY"]    ?? "",
  //       map["EMAIL_ID"]        ?? "",
  //       map["LOCATION"]        ?? "",
  //       map["STREET_NAME"]     ?? "",
  //       map["MAIN_ROAD"]       ?? "",
  //       map["ADDED_BY_NAME"]   ?? "",
  //       "",
  //       map["LATITUDE"]        ?? "",
  //       map["LONGITUDE"]       ?? "",
  //     );
  //   } catch (e, st) {
  //
  //     debugPrint(' map["CUSTOMER_ID"]     '+ map["CUSTOMER_ID"]);
  //     debugPrint('EnquiryModel.fromMap error: $e\n$st');
  //     return EnquiryModel(
  //       "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "",
  //       0, 0, 0.0, DateTime.now(), DateTime.now(),
  //       "", "", "", "", "", "", "", "", 0, 0,
  //     );
  //      // <‑‑ make the factory nullable!
  //   }
  // }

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
      "BUILDING_LOCATION": buildingLocation,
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
      "FOLLOW_UP_DATE": followUpDate,
      "FOLLOWUP_STATUS_DATE": followedUpDate,
      "CREDIT_LIMIT": creditLimit,
      "PAYMENT_MODE": paymentMode,
      "PAYMENT_TERM": paymentTerm,
      "CURRENT_SUPPLIER": currentSupplier,
      "SERVICE_DAY": serviceDay,
      "ORDER_STATUS": orderStatus,
    };
  }
}

class CustomerTypeModel {
  String categoryType;
  String categoryId;
  CustomerTypeModel(
    this.categoryType,
    this.categoryId,
  );
}

class DeliveryModel {
  final String day;

  DeliveryModel({required this.day});

  factory DeliveryModel.fromMap(Map<String, dynamic> map) {
    return DeliveryModel(day: map['day']);
  }
}

class AdminEnquiryModel {
  int serialNumber;
  String enquiryId;
  String customerCategory;
  String buildingName;
  String buildingId;
  String customerName;
  List<String> customerPhone;
  String customerId;
  String route;
  String buildingNumber;
  String buildingLocation;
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
  DateTime? enquiryDate;
  DateTime followUpDate;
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
  String customerStatus;
  int? previousWeeklyConsumption;
  String? previousSupplier;
  int? previousPrice;
  String creditCustomer;
  String creditLimit;
  String paymentMode;
  String paymentTerm;
  String orderStatus;
  String customerCode;

  AdminEnquiryModel(
    this.serialNumber,
    this.enquiryId,
    this.customerCategory,
    this.buildingName,
    this.buildingId,
    this.customerName,
    this.customerPhone,
    this.customerId,
    this.route,
    this.buildingNumber,
    this.buildingLocation,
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
    this.customerStatus,
    this.previousWeeklyConsumption,
    this.previousSupplier,
    this.previousPrice,
    this.creditCustomer,
    this.creditLimit,
    this.paymentMode,
    this.paymentTerm,
    this.orderStatus,
    this.customerCode,
  );

  // Dummy Data Constructor
  factory AdminEnquiryModel.dummy() {
    return AdminEnquiryModel(
      1,
      "12345",
      "Residence Customer",
      "1234567890",
      "Dummy Building",
      "John Doe",
      ["1234567890"], // List of strings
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
      "2",
      5,
      5,
      10.0,
      DateTime.now(),
      DateTime.now().add(const Duration(days: 7)),
      "+4444444443",
      ["MONDAY"],
      "abc@gmail.com",
      "Dubai",
      "tfdfdf",
      "hgggggg",
      "hgggggg",
      "testtt",
      2.43333333,
      3.555555,
      "Salesman",
      "Dubai",
      "Near Mosque",
      "Ssasddd",
      "", 'Active',
      0,
      "",
      0,
      "",
      "",
      "",
      "",
      "",
      "",
    );
  }

  factory AdminEnquiryModel.fromSalesManPhoneOrder(
      SalesManPhoneOrderModel order) {
    double safeParseDouble(String? value) {
      if (value == null || value.isEmpty) {
        return 0.0;
      }
      try {
        return double.parse(value);
      } catch (e) {
        return 0.0;
      }
    }

    return AdminEnquiryModel(
      1,
      order.phoneOrderId,
      order.customerCategory,
      order.buildingName,
      order.buildingId,
      order.customerName,
      order.customerPhone != null
          ? [order.customerPhone!]
          : [], // Ensure non-null
      order.customerId,
      order.route,
      order.buildingNumber, '',
      order.dndStatus,
      "NO",
      order.customerStatus,
      "",
      "",
      order.roomNumber,
      order.floor,
      order.fiveGallonBottle,
      order.fiveGallonBottle,
      order.customerPrice,
      order.orderByDate,
      order.orderByDate.add(const Duration(days: 7)),
      order.whatsappNumber,
      _parseList(order.serviceDay),
      order.email,
      order.location,
      order.street,
      order.road,
      order.salesman,
      order.salesexecutive,
      safeParseDouble(order.customerlat),
      safeParseDouble(order.customerlong),
      order.salesexecutive,
      order.region,
      order.location,
      order.salesexecutive,
      '', order.customerStatus,
      0,
      "",
      0,
      "",
      "",
      "",
      "",
      '',
      '',
    );
  }

  factory AdminEnquiryModel.fromSalesManagerCancelledDsr(
      CancelledDsrModelForSalesManager order) {
    return AdminEnquiryModel(
      1,
      '',
      order.customerCategory,
      order.buildingName,
      order.buildingId,
      order.customerName,
      order.customerPhone != null
          ? [order.customerPhone!]
          : [], // Ensure non-null
      order.customerId,
      order.routeNumber,
      order.buildingNumber, '',
      '',
      "NO",
      '',
      "",
      "",
      order.roomNumber,
      order.floor,
      order.dsrBottle.toInt(),
      order.dsrBottle.toInt(),
      order.customerPrice,
      order.addedDate,
      DateTime.now().add(const Duration(days: 7)),
      order.whatsappNumber,
      _parseList(order.serviceDay),
      order.email,
      order.location,
      order.street,
      order.road,
      order.salesman,
      order.salesexecutive,
      double.tryParse(order.customerlat) ?? 0.0,
      double.tryParse(order.customerlong) ?? 0.0,
      order.salesexecutive,
      order.region,
      order.location,
      order.salesexecutive,
      '', '',
      0,
      "",
      0,
      "",
      "",
      "",
      "",
      "",
      "",
    );
  }

  factory AdminEnquiryModel.fromDSRClearanceRequestModel(
      DsrClearanceRequestsModelForSM order) {
    return AdminEnquiryModel(
      1,
      order.docId,
      order.customerCategory,
      order.buildingName,
      order.buildingId,
      order.customerName,
      order.customerPhone != null
          ? [order.customerPhone!]
          : [], // Ensure non-null
      order.customerId,
      order.routeNumber,
      order.buildingNumber, '',
      '',
      "NO",
      '',
      "",
      "",
      order.roomNumber,
      order.floor,
      order.dsrBottle.toInt(),
      order.dsrBottle.toInt(),
      order.customerPrice,
      order.addedDate,
      DateTime.now().add(const Duration(days: 7)),
      order.whatsappNumber,
      _parseList(order.serviceDay),
      order.email,
      order.location,
      order.street,
      order.road,
      '',
      '',
      0,
      0,
      '',
      '',
      '',
      '',
      '', '',
      0,
      "",
      0,
      "",
      "",
      "",
      "",
      "",
      "",
    );
  }

  factory AdminEnquiryModel.convertToEnquiryModel(
      CustomerDetailsSalesManager order) {
    return AdminEnquiryModel(
      1,
      '',
      order.customerCategoryName ?? '',
      order.customerBuildingName ?? '',
      order.customerId ?? '',
      order.customerName ?? '',
      order.customerMobileNumber != null
          ? [order.customerMobileNumber.toString()]
          : [], // Ensure non-null
      order.customerId ?? '',
      order.customerRoute ?? '',
      order.customerBuildingNumber ?? '', '',
      '',
      "NO",
      '',
      "",
      "",
      order.customerRoomNumber ?? '',
      order.customerFloorNumber ?? '',
      0,
      0,
      0.0,
      _parseDate(order.customerDeliveryDate),
      DateTime.now().add(const Duration(days: 7)),
      order.customerWhatsappNumber ?? "",
      _parseList(order.customerDeliveryDate),
      order.customerEmail ?? "",
      order.customerLocation ?? "",
      order.customerStreetName ?? "",
      order.customerMainRoad ?? "",
      order.addedBy ?? "",
      order.addedBy ?? "",
      order.customerLatitude ?? 0,
      order.customerLongitude ?? 0,
      '',
      order.region ?? '',
      '',
      '',
      '', '',
      0,
      "",
      0,
      "",
      "",
      "",
      "",
      "",
      "",
    );
  }

  factory AdminEnquiryModel.convertToEnquiry(
      SalesManagerPhoneOrderModel order) {
    return AdminEnquiryModel(
      1,
      '',
      order.customerCategory ?? '',
      order.buildingName ?? '',
      order.customerId ?? '',
      order.customerName ?? '',
      order.customerPhone != null
          ? [order.customerPhone!]
          : [], // Ensure non-null
      order.customerId ?? '',
      order.route ?? '',
      order.buildingNumber ?? '', '',
      '',
      "NO",
      '',
      "",
      "",
      order.roomNumber ?? '',
      order.floor ?? '',
      0,
      0,
      0.0,
      order.orderByDate,
      DateTime.now().add(const Duration(days: 7)),
      order.customerwhatsapp ?? "",
      _parseList(order.deliveryTime),
      order.customerEmail ?? "",
      order.customerlocation ?? "",
      order.customerstreet ?? "",
      order.customerMainRoad ?? "",
      order.addedBy ?? "",
      order.addedBy ?? "",
      double.tryParse(order.customerlat ?? '') ?? 0.0,
      double.tryParse(order.customerlong ?? '') ?? 0.0,
      '',
      order.region ?? '',
      '',
      '',
      '', '',
      0,
      "",
      0,
      "",
      "",
      "",
      "",
      "",
      "",
    );
  }

  factory AdminEnquiryModel.fromMap(Map<String, dynamic> map) {
    try {
      return AdminEnquiryModel(
        1,
        _parseString(map["ENQUIRY_ID"]),
        _parseString(map["CUSTOMER_CATEGORY"]),
        _parseString(map["BUILDING_NAME"]),
        _parseString(map["BUILDING_ID"]),
        _parseString(map["CUSTOMER_NAME"]),
        _parseStringList(map["CUSTOMER_PHONE"]) ?? [], // Parse as list
        _parseString(map["CUSTOMER_ID"]),
        _parseString(map["ROUTE_NUMBER"]),
        _parseString(map["BUILDING_NUMBER"]),
        _parseString(map["BUILDING_LOCATION"]),
        _parseString(map["DND_STATUS"]),
        _parseString(map["RECENTLY_ADDED"]),
        _parseString(map["VACATION_STATUS"]),
        _parseString(map["ENQUIRY_STATUS"]),
        _parseString(map["FOLLOWUP_STATUS"]),
        _parseString(map["ROOM_NUMBER"]),
        _parseString(map["FLOOR"]),
        _parseInt(map["REQUIRED_BOTTLES"]),
        _parseInt(map["DSR_BOTTLES"]),
        _parseDouble(map["CUSTOMER_PRICE"]),
        (map["ENQUIRY_DATE"] as Timestamp?)?.toDate(),
        (map["FOLLOW_UP_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
        _parseString(map["WHATSAPP_NUMBER"]),
        _parseList(map["DELIVERY_DAY"]),
        _parseString(map["EMAIL_ID"]),
        _parseString(map["LOCATION"]),
        _parseString(map["STREET_NAME"]),
        _parseString(map["MAIN_ROAD"]),
        _parseString(map["ADDED_BY_NAME"]),
        _parseString(map["SALESEXECUTIVE"]),
        _parseDouble(map["LATITUDE"]),
        _parseDouble(map["LONGITUDE"]),
        _parseString(map["ADDED_ADMIN_TYPE"]),
        _parseString(map["REGION"]),
        _parseString(map["LAND_MARK"]),
        _parseString(map["ADDED_BY_NAME"]),
        _parseString(map["REMARKS"]),
        _parseString(map["CUSTOMER_STATUS"]),
        _parseInt(map["CURRENT_WEEKLY_CONSUMPTION"]),
        _parseString(map["CURRENT_SUPPLIER"]),
        _parseInt(map["CURRENT_PRICE"]),
        _parseString(map["CREDIT_CUSTOMER"]),
        _parseString(map["CREDIT_LIMIT"]),
        _parseString(map["PAYMENT_MODE"]),
        _parseString(map["PAYMENT_TERM"]),
        _parseString(map["ORDER_STATUS"]),
        _parseString(map["CUSTOMER_CODE"]),
      );
    } catch (e, st) {
      debugPrint('map["CUSTOMER_ID"]: ${map["CUSTOMER_ID"]}');
      debugPrint('EnquiryModel.fromMap error: $e\n$st');
      return AdminEnquiryModel(
        1,
        "", // enquiryId
        "", // customerCategory
        "", // buildingName
        "", // buildingId
        "", // customerName
        [], // customerPhone (List<String>)
        "", // customerId
        "", // route
        "", // buildingNumber
        "", // buildingNumber
        "", // dndStatus
        "", // recentlyAdded
        "", // vacationStatus
        "", // enquiryStatus
        "", // followUpStatus
        "", // roomNumber
        "", // floor
        0, // requiredBottles
        0, // dsrBottles
        0.0, // customerPrice
        DateTime.now(), // enquiryDate
        DateTime.now(), // followUpDate
        "", // whatsappNumber
        [], // serviceDay
        "", // email
        "", // location
        "", // street
        "", // road
        "", // salesman
        "", // salesexecutive
        0.0, // customerLat
        0.0, // customerLong
        '', // addedType
        '', // region
        '', // landmark
        '', // addedBy
        '', '',
        0,
        "",
        0,
        "",
        "",
        "",
        "",
        "",
        "",
      );
    }
  }

  static String _parseString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is int || value is double) return value.toString();
    return value.toString();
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

  static List<dynamic> _parseList(dynamic value) {
    if (value == null) return [];
    if (value is List) return value;
    if (value is String) {
      if (value.isEmpty) return [];
      return value
          .split(', ')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
    }
    return value != null ? [value.toString()] : [];
  }

  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is Timestamp) return value.toDate();
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    if (value is String) return DateTime.tryParse(value) ?? DateTime.now();
    return DateTime.now();
  }

  static List<String> _parseStringList(dynamic value) {
    if (value == null) return [];
    if (value is List) {
      return value.map((e) => _parseString(e as String? ?? '')).toList();
    }
    if (value is String) {
      return [value];
    }
    return [_parseString(value)];
  }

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
      "BUILDING_LOCATION": buildingLocation,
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
      "FOLLOW_UP_DATE": followUpDate,
      "CUSTOMER_CODE": customerCode,
    };
  }
}
