import 'package:cloud_firestore/cloud_firestore.dart';

import '../../Sales Executive/models/customerDetailsModel.dart';

class SalesManPhoneOrderModel {
  String phoneOrderId;
  String customerId;
  String customerName;
  String customerPhone;
  String customerCategory;
  String phoneOrderStatus;
  String region;
  String regionId;
  String buildingName;
  String buildingNumber;
  String buildingId;
  String roomNumber;
  String route;
  String floor;
  String deliveryTime;
  String customerStatus;
  String dndStatus;
  DateTime orderByDate;
  int fiveGallonBottle;
  int dsrBottles;
  double customerPrice;
  String cancelReason;
  String cancelType;
  DateTime dateTime;
  String whatsappNumber;
  List<dynamic> serviceDay;
  String email;
  String location;
  String street;
  String road;
  String salesman;
  String salesexecutive;
  String customerlat;
  String customerlong;
  String urgentOrder;
  String rescheduleRemark;
  DateTime rescheduleDate;
  String customerMessage;
  String acknowledgmentStatus;
  String isPetBottleCustomer;
  String isNewCustomerEnquiry;
  String paymentMode;
  String bankTransferStatus;
  dynamic transactionImage;
  String customerCode;
  String referenceCode;
  String acknowledgedBy;
  DateTime? acknowledgedAt;
  String assignedRoute;
  String cancelledByName;
  String customerMessageNew;
  dynamic confirmedImage;
  String addedByDesignation;
  String executivePhone;
  SalesManPhoneOrderModel(
      this.phoneOrderId,
      this.customerId,
      this.customerName,
      this.customerCategory,
      this.customerPhone,
      this.phoneOrderStatus,
      this.region,
      this.regionId,
      this.buildingName,
      this.buildingNumber,
      this.buildingId,
      this.roomNumber,
      this.route,
      this.floor,
      this.deliveryTime,
      this.customerStatus,
      this.dndStatus,
      this.orderByDate,
      this.fiveGallonBottle,
      this.dsrBottles,
      this.customerPrice,
      this.cancelReason,
      this.cancelType,
      this.dateTime,
      this.whatsappNumber,
      this.serviceDay,
      this.email,
      this.location,
      this.street,
      this.road,
      this.salesman,
      this.salesexecutive,
      this.customerlat,
      this.customerlong,
      this.urgentOrder,
      this.rescheduleRemark,
      this.rescheduleDate,
      this.customerMessage,
      this.acknowledgmentStatus,
      this.isPetBottleCustomer,
      this.isNewCustomerEnquiry,
      this.paymentMode,
      this.bankTransferStatus, [
      this.transactionImage,
      this.customerCode = "",
      this.referenceCode = "",
      this.acknowledgedBy = "",
      this.acknowledgedAt,
      this.assignedRoute = "",
      this.cancelledByName = "",
      this.customerMessageNew = "",
      this.confirmedImage,
      this.addedByDesignation = "",
      this.executivePhone = "",
      ]);

  factory SalesManPhoneOrderModel.fromMap(
      Map<String, dynamic> map, String orderStatus) {
    // handle orderDate
    DateTime orderDate = DateTime.now();
    if (map['ORDER_BY_DATE'] != null && map['ORDER_BY_DATE'] is Timestamp) {
      orderDate = (map['ORDER_BY_DATE'] as Timestamp).toDate();
    }

    // handle rescheduleDate
    DateTime rescheduledDate = DateTime.now();
    if (map['PHONE_ORDER_RESCHEDULED_DATE_TIME'] != null &&
        map['PHONE_ORDER_RESCHEDULED_DATE_TIME'] is Timestamp) {
      rescheduledDate =
          (map['PHONE_ORDER_RESCHEDULED_DATE_TIME'] as Timestamp).toDate();
    }

    // handle acknowledgedAt
    DateTime? acknowledgedAtDate;
    if (map['ACKNOWLEDGED_AT'] != null && map['ACKNOWLEDGED_AT'] is Timestamp) {
      acknowledgedAtDate = (map['ACKNOWLEDGED_AT'] as Timestamp).toDate();
    }

    // handle dateTime based on status
    String dateTimeKey = "";
    switch (orderStatus) {
      case "PENDING":
        dateTimeKey = "ADDED_DATE";
        break;
      case "COMPLETED":
        dateTimeKey = "COMPLETED_BY_DATE";
        break;
      default:
        dateTimeKey = "CANCELLED_DATE";
        break;
    }

    DateTime dateTime = DateTime.now();
    if (map.containsKey(dateTimeKey) && map[dateTimeKey] is Timestamp) {
      dateTime = (map[dateTimeKey] as Timestamp).toDate();
    }

    dynamic transImg;
    if (map["TRANSACTION_IMAGE"] != null) {
      try {
        if (map["TRANSACTION_IMAGE"] is Blob) {
          transImg = (map["TRANSACTION_IMAGE"] as Blob).bytes;
        } else {
          transImg = map["TRANSACTION_IMAGE"];
        }
      } catch (e) {
        print("Error handling TRANSACTION_IMAGE in SalesManPhoneOrderModel: $e");
      }
    }

    dynamic confImg;
    if (map["CONFIRMED_IMAGE"] != null) {
      try {
        if (map["CONFIRMED_IMAGE"] is Blob) {
          confImg = (map["CONFIRMED_IMAGE"] as Blob).bytes;
        } else {
          confImg = map["CONFIRMED_IMAGE"];
        }
      } catch (e) {
        print("Error handling CONFIRMED_IMAGE in SalesManPhoneOrderModel: $e");
      }
    } else if (map["CONFIRMED_IMAGE_URL"] != null) {
      confImg = map["CONFIRMED_IMAGE_URL"];
    }

    String reasonStr = "";
    if (map["CANCELLATION_REASON"] != null &&
        map["CANCELLATION_REASON"].toString().trim().isNotEmpty) {
      reasonStr = map["CANCELLATION_REASON"].toString();
    } else if (map["REASON"] != null &&
        map["REASON"].toString().trim().isNotEmpty) {
      reasonStr = map["REASON"].toString();
    } else if (map["reason"] != null) {
      reasonStr = map["reason"].toString();
    }

    String cancelledByNameStr = "";
    if (map["CANCELLED_BY_NAME"] != null &&
        map["CANCELLED_BY_NAME"].toString().trim().isNotEmpty) {
      cancelledByNameStr = map["CANCELLED_BY_NAME"].toString();
    } else if (map["CANCELLED_BY"] != null &&
        map["CANCELLED_BY"].toString().trim().isNotEmpty) {
      cancelledByNameStr = map["CANCELLED_BY"].toString();
    } else if (map["CANCELLED_BY_USER_NAME"] != null) {
      cancelledByNameStr = map["CANCELLED_BY_USER_NAME"].toString();
    }

    return SalesManPhoneOrderModel(
      map["PHONE_ORDER_ID"]?.toString() ?? "",
      map["CUSTOMER_ID"]?.toString() ?? "",
      map["CUSTOMER_NAME"]?.toString() ?? "",
      map["CUSTOMER_CATEGORY"]?.toString() ?? "",
      map["CUSTOMER_PHONE"]?.toString() ?? "",
      map["PHONE_ORDER_STATUS"]?.toString() ?? "",
      map["REGION"]?.toString() ?? "",
      map["REGION_ID"]?.toString() ?? "",
      map["BUILDING_NAME"]?.toString() ?? "",
      map["BUILDING_NUMBER"]?.toString() ?? "",
      map["BUILDING_ID"]?.toString() ?? "",
      map["ROOM_NUMBER"]?.toString() ?? "",
      map["ROUTE_NUMBER"]?.toString() ?? "",
      map["FLOOR"]?.toString() ?? "",
      map["DELIVERY_TIME"]?.toString() ?? "",
      map["CUSTOMER_STATUS"]?.toString() ?? "",
      map["DND_STATUS"]?.toString() ?? "",
      orderDate,
      (map['FIVE_GALLON_BOTTLE'] is num)
          ? (map['FIVE_GALLON_BOTTLE'] as num).toInt()
          : (int.tryParse(map['FIVE_GALLON_BOTTLE']?.toString() ?? '') ?? 0),
      (map['DSR_BOTTLES'] is num)
          ? (map['DSR_BOTTLES'] as num).toInt()
          : (int.tryParse(map['DSR_BOTTLES']?.toString() ?? '') ?? 0),
      (map["CUSTOMER_PRICE"] is num)
          ? (map["CUSTOMER_PRICE"] as num).toDouble()
          : (double.tryParse(map["CUSTOMER_PRICE"]?.toString() ?? '') ?? 0.0),
      reasonStr,
      map["CANCELLATION_TYPE"]?.toString() ?? '',
      dateTime,
      map["WHATSAPP_NUMBER"]?.toString() ?? "",
      map["DELIVERY_DAY"] is List
          ? map["DELIVERY_DAY"]
          : (map["DELIVERY_DAY"] is String
              ? map["DELIVERY_DAY"]
                  .toString()
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList()
              : []),
      map["EMAIL_ID"]?.toString() ?? "",
      map["LOCATION"]?.toString() ?? "",
      map["STREET_NAME"]?.toString() ?? "",
      map["MAIN_ROAD"]?.toString() ?? "",
      map["ADDED_BY_NAME"]?.toString() ?? "",
      "",
      map["LATITUDE"]?.toString() ?? "",
      map["LONGITUDE"]?.toString() ?? "",
      map["URGENT_ORDER"]?.toString() ?? "",
      map["PHONE_ORDER_RESCHEDULED_REMARK"]?.toString() ?? "",
      rescheduledDate,
      map["CUSTOMER_MESSAGE"]?.toString() ?? "",
      map["ACKNOWLEDGMENT_STATUS"]?.toString() ?? "PENDING",
      map["PET_BOTTLE_CUSTOMER"]?.toString() ?? "",
      map["IS_NEW_CUSTOMER_ENQUIRY"]?.toString() ?? "",
      map["PAYMENT_TYPE"] is List
          ? (map["PAYMENT_TYPE"] as List).join(", ")
          : (map["PAYMENT_TYPE"]?.toString() ??
              map["PAYMENT_MODE"]?.toString() ??
              ""),
      map["PAYMENT_LINK_STATUS"]?.toString() ??
          map["BANK_TRANSFER_STATUS"]?.toString() ??
          "",
      transImg,
      (map["CUSTOMER_CODE"] ??
              map["CUSTOMER_NUMBER"] ??
              map["CUST_CODE"] ??
              "")
          .toString(),
      (map["REFERENCE_CODE"] ??
              map["REF_CODE"] ??
              map["referenceCode"] ??
              "")
          .toString(),
      (map["ACKNOWLEDGED_BY"] ?? map["ACCEPTED_BY"] ?? "").toString(),
      acknowledgedAtDate,
      (map["ASSIGNED_ROUTE"] ?? "").toString(),
      cancelledByNameStr,
      (map["CUSOTMER_MESSAGE_NEW"] ?? map["CUSTOMER_MESSAGE_NEW"] ?? "").toString(),
      confImg,
      ((map["ORDER_BY_DESIGNATION"] ?? "").toString().trim().isNotEmpty
          ? (map["ORDER_BY_DESIGNATION"] ?? "").toString().trim().toLowerCase()
          : (map["ADDED_ADMIN_TYPE"] ?? "").toString().trim()),
      (map["EXECUTIVE_PHONE"] ?? "").toString(),
    );
  }
}
