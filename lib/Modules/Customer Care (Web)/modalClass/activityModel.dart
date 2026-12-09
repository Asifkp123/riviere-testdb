import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Models/newProductModel.dart';
import 'modals.dart';

class ActivityModel {
  int sl;
  String id;
  String callType;
  String complaintBrief;
  String createdAt;
  String customerId;
  String customerMessage;
  String customerName;
  String customerWhatsapp;
  List<dynamic> customerPhoneNumber;
  String customerRegion;
  String customerRoute;
  String date;
  String forwardedById;
  String get bookingAgentId => forwardedById;
  String agentName;
  String get bookingAgent => agentName;
  String issue;
  String role;
  String time;
  String customerBuildingName;
  String customerCategory;
  List<dynamic> customerDeliveryDay;
  String customerFloorNo;
  String customerRoomNo;
  String vacationFromDate;
  String vacationToDate;
  DateTime? vacationToDate_dateTime;
  String assignedTo;
  List<String> assignedStaffName;
  List<String> deliveryDays;
  List<dynamic> deliveryDay;
  String dsrShift;
  String landMark;
  String shiftedDate;
  String shiftedBuildingName;
  String shiftedBuildingNumber;
  String shiftedFloor;
  String shiftedLandmark;
  String shiftedRoomNo;
  String shiftedStreet;
  String shiftedRegion;
  String shiftedRoute;
  String dsrBottles;
  String location;
  String streetName;
  String mainRoad;
  String fiveGallon;
  String minidispenser;
  String bottleRack;
  String hotcoolDispenser;
  String deliveryDate;
  String customerStatus;
  String customerNextDeliveryDate;
  Uint8List? photo;
  String paymentType;
  int requiredBottles;
  String newRegion;
  String newRoute;
  String newCustomerCategory;
  String newBuildingName;
  String newCustomerName;
  List<SelectedProduct> productModel;
  bool urgentOrder;
  String phoneOrderDeliveryDate;
  String phoneOrderId;
  String calledStatus;
  String calledBy;
  String calledDate;
  String calledTime;
  String subIssue;
  String subDetailIssue;
  String mainIssue;
  DateTime createdDateTime;
  String phoneOrderDeliveryStatus;
  String phoneOrderTransactionStatus;
  String customerMainPhoneNumber;
  String shiftingLocation;
  String cancellationReason;
  double shiftedLocLat;
  double shiftedLocLong;
  String shiftedStatus;
  String addedByRegion;
  String addedByRoute;
  String addedByCustomerType;
  String addedByCustomerName;
  String addedByBuildingName;
  String addedByBuildingNumber;
  String vacationStatus;
  String complaintStatus;
  String phoneOrderRescheduledDate;
  String rescheduledDate;
  int customerDsrBottles;
  String attentingBy;
  String cancelledOrderStatus;
  String bankTransferStatus = "";
  String paymentLinkStatus = "";
  String referenceCode = "";
  int bankTransferAmount = 0;
  int paymentLinkAmount = 0;
  String phoneOrderDeliveryTime = "-";
  String assignedRoute;
  String returnStatus;
  final Map<String, dynamic>?
      productReturnData; // {fiveGallonBottle: {quantity: X}, products: {productId: {quantity: Y}}}
  String otherCallStatus;
  Uint8List? transactionImage;
  DateTime? returnDate;
  DateTime effectiveDate;
  String remarks;
  String selectedChannel; // Call, WhatsApp, Mail, App, Other
  final Map<String, dynamic>?
      orderedProductsList; // ORDERED_PRODUCTS from database
  String buildingNumber;
  String buildingLocation;
  String email;
  int customerPrice;
  String dndStatus;
  String currentSupplier;
  int addedCustomerDsr;
  String addedCustomerID;
  String addedCustomerMobileNumber;
  String addedCustomerFloorNumber;
  String addedCustomerRoomNumber;
  List<dynamic> addedCustomerDeliveryDay;
  String weeklyConsumption;
  String addedCustomerBuildingLocation;
  String addedAdminType;
  String creditLimit;
  String paymentTerm;
  String paymentMode;
  String creditCustomer;
  String completedBy;
  String completedById;
  String deliveryTime;
  String acknowledgedBy;
  String acknowledgedAt;

  String get com => completedBy;
  String get acknowledgedStaffName => acknowledgedBy;
  String get callTypeStatus => otherCallStatus;
  String acknowledgmentStatus;
  String? rejectionRemark;
  String customerCareCompletionRemark;
  String cancelledByName;
  String cancelledById;
  String rescheduledByName;
  String rescheduledById;
  String rescheduledReason = "-";
  String orderNumber;
  String shiftedLocation;
  List<dynamic>? shiftingDelivery;
  List<String> assignedExecutiveStaffName = [];
  String statusActionDateTime = "-";
  String stringEffective = "-";
  dynamic cancelledDate = "-";
  dynamic deliveredDate = "-";
  dynamic completedDate = "-";
  String customerCode = "";
  String section = "-";

  String ticketId = "";
  // String phoneOrderId = "";
  String serviceRequestId = "";
  String expectedDelivery = "-";
  String completedByDate = "-";
  int replacementBottleCount = 0;
  ActivityModel(
      this.sl,
      this.id,
      this.callType,
      this.complaintBrief,
      this.createdAt,
      this.customerId,
      this.customerMessage,
      this.customerName,
      this.customerWhatsapp,
      this.customerPhoneNumber,
      this.customerRegion,
      this.customerRoute,
      this.date,
      this.forwardedById,
      this.agentName,
      this.issue,
      this.role,
      this.time,
      this.customerBuildingName,
      this.customerCategory,
      this.customerDeliveryDay,
      this.customerFloorNo,
      this.customerRoomNo,
      this.vacationFromDate,
      this.vacationToDate,
      this.vacationToDate_dateTime,
      this.assignedTo,
      this.assignedStaffName,
      this.deliveryDays,
      this.deliveryDay,
      this.dsrShift,
      this.landMark,
      this.shiftedDate,
      this.shiftedBuildingName,
      this.shiftedBuildingNumber,
      this.shiftedFloor,
      this.shiftedLandmark,
      this.shiftedRoomNo,
      this.shiftedStreet,
      this.shiftedRegion,
      this.shiftedRoute,
      this.dsrBottles,
      this.location,
      this.streetName,
      this.mainRoad,
      this.fiveGallon,
      this.minidispenser,
      this.bottleRack,
      this.hotcoolDispenser,
      this.deliveryDate,
      this.customerStatus,
      this.customerNextDeliveryDate,
      this.photo,
      this.paymentType,
      this.requiredBottles,
      this.newRegion,
      this.newRoute,
      this.newCustomerCategory,
      this.newBuildingName,
      this.newCustomerName,
      this.productModel,
      this.urgentOrder,
      this.phoneOrderDeliveryDate,
      this.phoneOrderId,
      this.calledStatus,
      this.calledBy,
      this.calledDate,
      this.calledTime,
      this.subIssue,
      this.subDetailIssue,
      this.mainIssue,
      this.createdDateTime,
      this.phoneOrderDeliveryStatus,
      this.phoneOrderTransactionStatus,
      this.customerMainPhoneNumber,
      this.shiftingLocation,
      this.cancellationReason,
      this.shiftedLocLat,
      this.shiftedLocLong,
      this.shiftedStatus,
      this.addedByRegion,
      this.addedByRoute,
      this.addedByCustomerType,
      this.addedByCustomerName,
      this.addedByBuildingName,
      this.addedByBuildingNumber,
      this.vacationStatus,
      this.complaintStatus,
      this.phoneOrderRescheduledDate,
      this.rescheduledDate,
      this.customerDsrBottles,
      this.attentingBy,
      this.cancelledOrderStatus,
      this.assignedRoute,
      this.returnStatus,
      this.productReturnData,
      this.otherCallStatus,
      this.transactionImage,
      this.returnDate,
      this.effectiveDate,
      this.remarks,
      this.selectedChannel,
      this.orderedProductsList,
      this.buildingNumber,
      this.buildingLocation,
      this.email,
      this.customerPrice,
      this.dndStatus,
      this.currentSupplier,
      this.addedCustomerDsr,
      this.addedCustomerID,
      this.addedCustomerMobileNumber,
      this.addedCustomerFloorNumber,
      this.addedCustomerRoomNumber,
      this.addedCustomerDeliveryDay,
      this.weeklyConsumption,
      this.addedCustomerBuildingLocation,
      this.addedAdminType,
      this.creditLimit,
      this.paymentTerm,
      this.paymentMode,
      this.creditCustomer,
      this.completedBy,
      this.completedById,
      this.acknowledgmentStatus,
      this.rejectionRemark,
      this.deliveryTime,
      this.customerCareCompletionRemark,
      this.cancelledByName,
      [this.acknowledgedBy = "-",
      this.acknowledgedAt = "-",
      this.cancelledById = "-",
      this.rescheduledByName = "-",
      this.rescheduledById = "-",
      this.orderNumber = "-",
      this.shiftedLocation = "-",
      this.shiftingDelivery = const [],
      this.statusActionDateTime = "-"]);

  static String formatToUAEFormattedTime(dynamic rawVal, [dynamic dateVal]) {
    if (rawVal == null) return "-";
    DateTime? parsedDt;
    if (rawVal is Timestamp) {
      parsedDt = rawVal.toDate();
    } else if (rawVal is DateTime) {
      parsedDt = rawVal;
    } else if (rawVal is int) {
      parsedDt = rawVal.toString().length == 10
          ? DateTime.fromMillisecondsSinceEpoch(rawVal * 1000)
          : DateTime.fromMillisecondsSinceEpoch(rawVal);
    } else if (rawVal is String) {
      String trimmed = rawVal.trim();
      if (trimmed.isEmpty ||
          trimmed == '-' ||
          trimmed == 'null' ||
          trimmed == '---' ||
          trimmed == 'N/A') {
        return "-";
      }
      if (RegExp(r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$').hasMatch(trimmed)) {
        return trimmed;
      }
      parsedDt = DateTime.tryParse(trimmed);
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd MMM yyyy, hh:mm a').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd MMM yyyy, HH:mm:ss').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd MMM yyyy').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd-MM-yyyy hh:mm a').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd/MM/yyyy hh:mm a').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd-MM-yyyy HH:mm:ss').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd/MM/yyyy HH:mm:ss').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd-MM-yyyy HH:mm').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd/MM/yyyy HH:mm').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd-MM-yyyy').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('dd/MM/yyyy').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('yyyy-MM-dd HH:mm').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        try {
          parsedDt = DateFormat('yyyy-MM-dd').parse(trimmed);
        } catch (_) {}
      }
      if (parsedDt == null) {
        DateTime? dPart;
        if (dateVal != null) {
          if (dateVal is Timestamp) {
            dPart = dateVal.toDate();
          } else if (dateVal is DateTime) {
            dPart = dateVal;
          } else if (dateVal is String &&
              dateVal.trim().isNotEmpty &&
              dateVal != '-' &&
              dateVal != 'null' &&
              dateVal != 'N/A') {
            String dTrim = dateVal.trim();
            dPart = DateTime.tryParse(dTrim);
            if (dPart == null) {
              try {
                dPart = DateFormat('dd-MM-yyyy').parse(dTrim);
              } catch (_) {}
            }
          }
        }
        if (dPart != null) {
          try {
            final tPart = DateFormat('hh:mm a').parse(trimmed);
            parsedDt = DateTime(dPart.year, dPart.month, dPart.day, tPart.hour,
                tPart.minute, tPart.second);
          } catch (_) {}
          if (parsedDt == null) {
            try {
              final tPart = DateFormat('HH:mm:ss').parse(trimmed);
              parsedDt = DateTime(dPart.year, dPart.month, dPart.day,
                  tPart.hour, tPart.minute, tPart.second);
            } catch (_) {}
          }
          if (parsedDt == null) {
            try {
              final tPart = DateFormat('HH:mm').parse(trimmed);
              parsedDt = DateTime(
                  dPart.year, dPart.month, dPart.day, tPart.hour, tPart.minute);
            } catch (_) {}
          }
        }
      }
    }

    if (parsedDt == null) {
      return "-";
    }

    Timestamp getUAETimestamp() {
      final now = parsedDt!.toUtc();
      final uaeTime = DateTime(
        now.year,
        now.month,
        now.day,
        now.hour + 4,
        now.minute,
        now.second,
        0,
        0,
      );
      return Timestamp.fromMillisecondsSinceEpoch(
        uaeTime.millisecondsSinceEpoch,
      );
    }

    Timestamp ts = getUAETimestamp();
    DateTime uaeDate = ts.toDate();

    String addedDate = "${uaeDate.year}-"
        "${uaeDate.month.toString().padLeft(2, '0')}-"
        "${uaeDate.day.toString().padLeft(2, '0')} "
        "${uaeDate.hour.toString().padLeft(2, '0')}:"
        "${uaeDate.minute.toString().padLeft(2, '0')}:"
        "${uaeDate.second.toString().padLeft(2, '0')}";

    return addedDate;
  }

  factory ActivityModel.fromMap(Map<String, dynamic> map,
      {int sl = 1, String? docId}) {
    String? rawOrderNum;
    for (var key in [
      "ORDER_NUMBER",
      "ORDER_ID",
      "orderId",
      "orderNumber",
      "PHONE_ORDER_ID",
      "ORDER_NO",
      "BILL_ID",
      "billId",
      "order_id",
      "order_number"
    ]) {
      if (map[key] != null &&
          map[key].toString().trim().isNotEmpty &&
          map[key].toString().trim() != "-" &&
          map[key].toString().trim().toLowerCase() != "null") {
        rawOrderNum = map[key].toString().trim();
        break;
      }
    }
    String orderNumber = rawOrderNum ?? "-";
    String shiftedLocation = map["SHIFTED_LOCATION"]?.toString() ?? "-";
    List<dynamic> shiftingDelivery = map["SHIFTING_DELIVERY"] is List
        ? map["SHIFTING_DELIVERY"]
        : (map["SHIFTING_DELIVERY"] != null ? [map["SHIFTING_DELIVERY"]] : []);
    // Debug logging for all fields

    String? rawId;
    for (var key in [
      "DOC_ID",
      "ID",
      "PHONE_ORDER_ID",
      "CUSTOMER_CARE_ID",
      "CUSTOMER_LOGS_ID"
    ]) {
      if (map[key] != null &&
          map[key].toString().trim().isNotEmpty &&
          map[key].toString().trim() != "-") {
        rawId = map[key].toString().trim();
        break;
      }
    }
    String idValue = rawId ??
        (docId != null && docId.trim().isNotEmpty && docId.trim() != "-"
            ? docId.trim()
            : "-");

    // Handle CREATED_AT (with ADDED_DATE / DATE fallback)
    String createdAt = "-";
    DateTime createdAtDateTime = DateTime.now();
    dynamic rawCreatedAt = map["CREATED_AT"] ??
        map["ADDED_DATE"] ??
        map["DATE"] ??
        map["ADDED_BY_DATE"];
    if (rawCreatedAt != null) {
      if (rawCreatedAt is Timestamp) {
        createdAt = rawCreatedAt.toDate().toString();
        createdAtDateTime = rawCreatedAt.toDate();
      } else if (rawCreatedAt is DateTime) {
        createdAt = rawCreatedAt.toString();
        createdAtDateTime = rawCreatedAt;
      } else if (rawCreatedAt is String &&
          rawCreatedAt.trim().isNotEmpty &&
          rawCreatedAt != 'null' &&
          rawCreatedAt != '-') {
        DateTime? parsed = DateTime.tryParse(rawCreatedAt);
        if (parsed != null) {
          createdAt = parsed.toString();
          createdAtDateTime = parsed;
        } else {
          try {
            DateTime parsedDMY = DateFormat('dd-MM-yyyy').parse(rawCreatedAt);
            createdAt = parsedDMY.toString();
            createdAtDateTime = parsedDMY;
          } catch (_) {
            createdAt = rawCreatedAt;
          }
        }
      }
    }

    // Handle TIME
    String formattedTime = "-";
    if (map["TIME"] != null && map["TIME"] is String) {
      String rawTime = (map["TIME"] as String).trim();
      DateTime? parsedDt = DateTime.tryParse(rawTime);
      if (parsedDt != null) {
        formattedTime = DateFormat('hh:mm a').format(parsedDt);
      } else {
        try {
          DateTime parsedTime = DateTime.parse("2000-01-01 $rawTime");
          formattedTime = DateFormat('hh:mm a').format(parsedTime);
        } catch (_) {
          try {
            DateTime parsedHHmmss = DateFormat('HH:mm:ss').parse(rawTime);
            formattedTime = DateFormat('hh:mm a').format(parsedHHmmss);
          } catch (_) {
            formattedTime = map["TIME"];
          }
        }
      }
    }

    String ctCheck = map["CALL_TYPE"]?.toString().toUpperCase() ?? "";
    String pDeliveryStatusCheck =
        map["PHONE_ORDER_STATUS"]?.toString().toUpperCase() ?? "";
    String cOrderStatusCheck =
        map["CANCELLED_ORDER_STATUS"]?.toString().toUpperCase() ?? "";
    String calledStatusCheck =
        map["CALLED_STATUS"]?.toString().toUpperCase() ?? "";

    bool isPhoneOrderCheck = ctCheck == "PHONEORDER" ||
        ctCheck == "PHONE_ORDER" ||
        ctCheck == "PHONE ORDER" ||
        ctCheck == "PHONEORDERS" ||
        ctCheck == "PHONE_ORDERS";

    bool isCancelledPhoneOrder = isPhoneOrderCheck &&
        (pDeliveryStatusCheck == "CANCELLED" ||
            pDeliveryStatusCheck == "CANCELED" ||
            cOrderStatusCheck == "CANCELLED" ||
            calledStatusCheck == "CANCELLED");

    bool isCancelledOrder = ctCheck == "CANCELLED" ||
        ctCheck == "CANCELLED_ORDER" ||
        ctCheck == "CANCELLED ORDERS" ||
        ctCheck == "CANCELLED_ORDERS" ||
        (!isPhoneOrderCheck && cOrderStatusCheck == "CANCELLED");

    bool isVacationCheck = ctCheck == "MARK VACATION" ||
        ctCheck == "MARK_VACATION" ||
        ctCheck == "ON VACATION" ||
        ctCheck == "VACATION";

    if (isCancelledPhoneOrder) {
      // 1. Cancelled phone order - booking time
      try {
        dynamic rawBookingVal = map["TIME"] ??
            map["ORDER_TIME"] ??
            map["CREATED_AT"] ??
            map["ADDED_DATE"];
        String uaeTime = formatToUAEFormattedTime(rawBookingVal, map["DATE"]);
        if (uaeTime != "-") {
          formattedTime = uaeTime;
        }
      } catch (_) {}
    } else if (isCancelledOrder) {
      // 7. Cancelled order - added date and time
      try {
        dynamic rawAddedVal = map["TIME"] ??
            map["CREATED_AT"] ??
            map["ADDED_DATE"] ??
            map["DATE"];
        String uaeTime = formatToUAEFormattedTime(rawAddedVal, map["DATE"]);
        if (uaeTime != "-") {
          formattedTime = uaeTime;
        }
      } catch (_) {}
    }

    // Handle DATE
    String formattedDate = "-";
    if (map["DATE"] != null) {
      if (map["DATE"] is Timestamp) {
        formattedDate = DateFormat('dd-MM-yyyy')
            .format((map["DATE"] as Timestamp).toDate());
      } else if (map["DATE"] is String) {
        try {
          DateTime parsedDate = DateTime.parse(map["DATE"]);
          formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
        } catch (e) {
          formattedDate = map["DATE"];
        }
      }
    }

    DateTime? returnDate;
    if (map["RETURN_DATE"] != null && map["RETURN_DATE"] is Timestamp) {
      returnDate = (map["RETURN_DATE"] as Timestamp).toDate();
    } else if (map["RETURN_DATE"] != null && map["RETURN_DATE"] is String) {
      try {
        returnDate = DateTime.parse(map["RETURN_DATE"]);
      } catch (e) {
        print("Error parsing RETURN_DATE: $e");
      }
    }

    DateTime parseDateTime(dynamic value) {
      print(value);
      print("12231212");
      if (value == null) return DateTime(1970);
      if (value is Timestamp) return value.toDate();
      if (value is DateTime) return value;
      if (value is String) {
        String trimmed = value.trim();
        if (trimmed.isEmpty || trimmed == 'null' || trimmed == '-') {
          return DateTime(1970);
        }
        DateTime? parsed = DateTime.tryParse(trimmed);
        if (parsed != null) return parsed;
        try {
          return DateFormat('dd-MM-yyyy').parse(trimmed);
        } catch (_) {}
        try {
          return DateFormat('dd/MM/yy').parse(trimmed);
        } catch (_) {}
        try {
          return DateFormat('dd-MM-yy').parse(trimmed);
        } catch (_) {}
        try {
          return DateFormat('dd/MM/yyyy').parse(trimmed);
        } catch (_) {}
      }
      return DateTime(1970);
    }

    DateTime effectiveDate = parseDateTime(map["EFFECTIVE_DATE"]);
    if (effectiveDate.year == 1970) {
      effectiveDate = createdAtDateTime;
    }
    String newDate = DateFormat('dd MMMM yyyy  hh:mm a').format(effectiveDate);

    // Handle VACATION_FROM
    String formattedVacationFromDate = "-";
    if (map["VACATION_FROM"] != null) {
      if (map["VACATION_FROM"] is Timestamp) {
        formattedVacationFromDate = DateFormat('dd-MM-yyyy')
            .format((map["VACATION_FROM"] as Timestamp).toDate());
      } else if (map["VACATION_FROM"] is String) {
        try {
          DateTime parsedDate = DateTime.parse(map["VACATION_FROM"]);
          formattedVacationFromDate =
              DateFormat('dd-MM-yyyy').format(parsedDate);
        } catch (e) {
          formattedVacationFromDate = map["VACATION_FROM"];
        }
      }
    }

    // Handle VACATION_TO
    String formattedVacationToDate = "-";
    DateTime? vacationTo;
    if (map["VACATION_TO"] != null) {
      if (map["VACATION_TO"] is Timestamp) {
        vacationTo = (map["VACATION_TO"] as Timestamp).toDate();
        formattedVacationToDate = DateFormat('dd-MM-yyyy')
            .format((map["VACATION_TO"] as Timestamp).toDate());
      } else if (map["VACATION_TO"] is String) {
        try {
          DateTime parsedDate = DateTime.parse(map["VACATION_TO"]);
          vacationTo = parsedDate;
          formattedVacationToDate = DateFormat('dd-MM-yyyy').format(parsedDate);
        } catch (e) {
          formattedVacationToDate = map["VACATION_TO"];
        }
      }
    }

    // Handle SHIFTING_DATE / EFFECTIVE_DATE
    String shiftedDate = "-";
    dynamic shiftDateVal = map["EFFECTIVE_DATE"] ?? map["SHIFTING_DATE"];
    if (shiftDateVal != null) {
      if (shiftDateVal is Timestamp) {
        shiftedDate = DateFormat('dd-MM-yyyy')
            .format((shiftDateVal as Timestamp).toDate());
      } else if (shiftDateVal is DateTime) {
        shiftedDate = DateFormat('dd-MM-yyyy').format(shiftDateVal);
      } else if (shiftDateVal is String) {
        try {
          DateTime parsedDate = DateTime.parse(shiftDateVal);
          shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
        } catch (e) {
          shiftedDate = shiftDateVal;
        }
      }
    }
    if (shiftedDate == "-" && effectiveDate.year != 1970) {
      shiftedDate = DateFormat('dd-MM-yyyy').format(effectiveDate);
    }

    // Handle VACATION_NEXT_DELIVERY_DATE
    String formattedNextDeliveryDate = "-";
    if (map["VACATION_NEXT_DELIVERY_DATE"] != null) {
      if (map["VACATION_NEXT_DELIVERY_DATE"] is Timestamp) {
        formattedNextDeliveryDate = DateFormat('dd-MM-yyyy')
            .format((map["VACATION_NEXT_DELIVERY_DATE"] as Timestamp).toDate());
      } else if (map["VACATION_NEXT_DELIVERY_DATE"] is String) {
        try {
          DateTime parsedDate =
              DateTime.parse(map["VACATION_NEXT_DELIVERY_DATE"]);
          formattedNextDeliveryDate =
              DateFormat('dd-MM-yyyy').format(parsedDate);
        } catch (e) {
          formattedNextDeliveryDate = map["VACATION_NEXT_DELIVERY_DATE"];
        }
      }
    }
    // Handle SCHEDULED DATE
    String phoneScheduledDate = "";
    if (map["PHONE_ORDER_RESCHEDULED_DATE"] != null) {
      if (map["PHONE_ORDER_RESCHEDULED_DATE"] is Timestamp) {
        phoneScheduledDate = DateFormat('dd-MM-yyyy').format(
            (map["PHONE_ORDER_RESCHEDULED_DATE"] as Timestamp).toDate());
      } else if (map["PHONE_ORDER_RESCHEDULED_DATE"] is String) {
        String str = (map["PHONE_ORDER_RESCHEDULED_DATE"] as String).trim();
        if (str.isNotEmpty && str != "-" && str != "null") {
          DateTime? parsed = DateTime.tryParse(str);
          if (parsed != null) {
            phoneScheduledDate = DateFormat('dd-MM-yyyy').format(parsed);
          } else {
            try {
              DateTime parsedDMY = DateFormat('dd-MM-yyyy').parse(str);
              phoneScheduledDate = DateFormat('dd-MM-yyyy').format(parsedDMY);
            } catch (_) {
              try {
                DateTime parsedSlash = DateFormat('dd/MM/yyyy').parse(str);
                phoneScheduledDate =
                    DateFormat('dd-MM-yyyy').format(parsedSlash);
              } catch (_) {
                phoneScheduledDate = str;
              }
            }
          }
        }
      }
    }

    String callType =
        map["CALL_TYPE"]?.toString().toUpperCase() ?? "EXISTING CUSTOMER";

    String reScheduledDate = "";
    dynamic rawRescheduledVal = map["PHONE_ORDER_RESCHEDULED_DATE"] ??
        map["RESCHEDULED_DATE"] ??
        map["RESCHEDULED_DATE_STR"] ??
        map["PHONE_ORDER_RESCHEDULED_DATE_TIME"] ??
        map["RESCHEDULED_BY_DATE"] ??
        map["RescheduledByDate"] ??
        map["PHONE_ORDER_SCHEDULED_DATE"];
    if (rawRescheduledVal != null) {
      final bool isDateOnlyString = rawRescheduledVal is String &&
          RegExp(r'^\d{2,4}[-/]\d{2}[-/]\d{2,4}$')
              .hasMatch(rawRescheduledVal.trim());
      if ((callType == 'TICKET' || callType == 'TICKETS RAISED') &&
          callType != 'PHONEORDER' &&
          callType != 'PHONE ORDER' &&
          callType != 'PHONE_ORDER' &&
          !isDateOnlyString) {
        reScheduledDate = formatToUAEFormattedTime(rawRescheduledVal);
        if (reScheduledDate == "-" && rawRescheduledVal is String) {
          reScheduledDate = rawRescheduledVal.trim();
        }
      } else {
        if (rawRescheduledVal is Timestamp) {
          reScheduledDate =
              DateFormat('dd-MM-yyyy').format(rawRescheduledVal.toDate());
        } else if (rawRescheduledVal is DateTime) {
          reScheduledDate = DateFormat('dd-MM-yyyy').format(rawRescheduledVal);
        } else if (rawRescheduledVal is String) {
          String str = rawRescheduledVal.trim();
          if (str.isNotEmpty && str != "-" && str != "null" && str != "N/A") {
            DateTime? parsed = DateTime.tryParse(str);
            if (parsed != null) {
              reScheduledDate = DateFormat('dd-MM-yyyy').format(parsed);
            } else {
              try {
                DateTime parsedDMY = DateFormat('dd-MM-yyyy').parse(str);
                reScheduledDate = DateFormat('dd-MM-yyyy').format(parsedDMY);
              } catch (_) {
                try {
                  DateTime parsedSlash = DateFormat('dd/MM/yyyy').parse(str);
                  reScheduledDate =
                      DateFormat('dd-MM-yyyy').format(parsedSlash);
                } catch (_) {
                  reScheduledDate = str;
                }
              }
            }
          }
        }
      }
    }

    // Handle FIVE_GALLON_BOTTLE
    int fiveGallonCount = 0;
    if (map.containsKey("FIVE_GALLON_BOTTLE") &&
        map["FIVE_GALLON_BOTTLE"] is Map) {
      var fiveGallonData = map["FIVE_GALLON_BOTTLE"] as Map;
      fiveGallonCount =
          int.tryParse(fiveGallonData["TOTAL_COUNT"]?.toString() ?? "0") ?? 0;
    }

    // Handle PRODUCTS
    int miniDispenserCount = 0;
    int bottleRack = 0;
    int hotcoolDispenser = 0;
    List<SelectedProduct> selectedProductsForCC = [];
    if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
      Map<String, dynamic> productsMap =
          Map<String, dynamic>.from(map["PRODUCTS"]);
      productsMap.forEach((productId, productData) {
        if (productData is Map) {
          selectedProductsForCC.add(
            SelectedProduct.fromMap(
                productId, Map<String, dynamic>.from(productData)),
          );
          String lowerKey = productId.toString().toLowerCase();
          int quantity =
              int.tryParse(productData["QUANTITY"]?.toString() ?? "0") ?? 0;
          if (lowerKey.contains("mini") && lowerKey.contains("dispenser")) {
            miniDispenserCount = quantity;
          } else if (lowerKey.contains("hot") && lowerKey.contains("cool")) {
            hotcoolDispenser = quantity;
          } else if (lowerKey.contains("bottle") && lowerKey.contains("rack")) {
            bottleRack = quantity;
          }
        }
      });
    }

    // Handle COUPONS - Add coupons to productModel so they appear in phone order cards
    if (map["COUPONS"] != null && map["COUPONS"] is Map) {
      Map<String, dynamic> couponsMap =
          Map<String, dynamic>.from(map["COUPONS"]);
      couponsMap.forEach((couponId, couponData) {
        if (couponData is Map) {
          // Convert coupon data to SelectedProduct format
          Map<String, dynamic> couponProductData = {
            'NAME': couponData['NAME'] ?? '',
            'CATEGORY': 'Coupon',
            'PRICE': (couponData['PRICE'] ?? 0).toString(),
            'QUANTITY': couponData['QUANTITY'] ?? 0,
            'COUPON_ID': couponData['COUPON_ID'] ?? couponId,
            'OFFER_PRICE':
                (couponData['OFFER_PRICE'] ?? couponData['PRICE'] ?? 0)
                    .toString(),
          };
          selectedProductsForCC.add(
            SelectedProduct.fromMap(couponId, couponProductData),
          );
          print(
              "🟢 Added coupon to productModel: ${couponData['NAME']} (ID: $couponId)");
        }
      });
      print(
          "🟢 Total items in productModel after adding coupons: ${selectedProductsForCC.length}");
    }

    // Handle DELIVERY_DATE
    String deliveryDate = "-";
    dynamic rawDeliveryDateObj =
        map["DELIVERY_DATE"] ?? map["DELIVARY_DATE"] ?? map["DATE"];
    if (rawDeliveryDateObj != null) {
      if (rawDeliveryDateObj is Timestamp) {
        deliveryDate =
            DateFormat('dd-MM-yyyy').format(rawDeliveryDateObj.toDate());
      } else if (rawDeliveryDateObj is DateTime) {
        deliveryDate = DateFormat('dd-MM-yyyy').format(rawDeliveryDateObj);
      } else if (rawDeliveryDateObj is String) {
        String rawStr = rawDeliveryDateObj.trim();
        if (rawStr.isNotEmpty && rawStr != "-") {
          DateTime? parsed = DateTime.tryParse(rawStr);
          if (parsed != null) {
            deliveryDate = DateFormat('dd-MM-yyyy').format(parsed);
          } else {
            try {
              DateTime parsedDMY = DateFormat('dd-MM-yyyy').parse(rawStr);
              deliveryDate = DateFormat('dd-MM-yyyy').format(parsedDMY);
            } catch (_) {
              deliveryDate = rawStr;
            }
          }
        }
      }
    }

    // Handle URGENT_ORDER
    bool isUrgentOrder = map["URGENT_ORDER"]?.toString().toLowerCase() == "yes";

    // Handle image
    Uint8List? imageBytes;
    dynamic rawImage = map["TRANSACTION_IMAGE"] ??
        map["DOCUMENT_IMAGE"] ??
        map["image"] ??
        map["photo"] ??
        map["TRANSACTION_IMAGE_BYTES"] ??
        map["DOCUMENT_IMAGE_BYTES"];
    if (rawImage != null) {
      try {
        if (rawImage is Blob) {
          imageBytes = rawImage.bytes;
        } else if (rawImage is Uint8List) {
          imageBytes = rawImage;
        } else if (rawImage is List<int>) {
          imageBytes = Uint8List.fromList(rawImage);
        } else if (rawImage is List) {
          imageBytes = Uint8List.fromList(List<int>.from(rawImage));
        } else if (rawImage is Map && rawImage.containsKey('data')) {
          final dataList = rawImage['data'];
          if (dataList is List) {
            imageBytes = Uint8List.fromList(List<int>.from(dataList));
          }
        } else if (rawImage is String && rawImage.trim().isNotEmpty) {
          try {
            String base64Str = rawImage.trim();
            if (base64Str.contains(',')) {
              base64Str = base64Str.split(',').last;
            }
            imageBytes = base64Decode(base64Str);
          } catch (_) {}
        }

        if (imageBytes != null && imageBytes.isNotEmpty) {
          // If bytes start with ASCII base64 string instead of JPEG (0xFF) / PNG (0x89) header, decode utf8 -> base64
          if (imageBytes[0] != 0xFF && imageBytes[0] != 0x89) {
            try {
              String str = utf8.decode(imageBytes).trim();
              if (str.contains(',')) {
                str = str.split(',').last;
              }
              imageBytes = base64Decode(str);
            } catch (_) {}
          }
        }
      } catch (e) {
        print("Error handling image data: $e");
      }
    }

    Uint8List? transactionBytes = imageBytes;
    Uint8List? transactionImage = imageBytes;

    // DELIVERY_DATE kept exactly as stored in DB, e.g. "06/10/26"
    String phoneOrderDeliveryDate = "-";
    final rawDeliveryDate =
        map["DELIVERY_DATE"] ?? map["DELIVARY_DATE"] ?? map["DATE"];
    if (rawDeliveryDate is Timestamp) {
      phoneOrderDeliveryDate =
          DateFormat('dd/MM/yy').format(rawDeliveryDate.toDate());
    } else if (rawDeliveryDate is DateTime) {
      phoneOrderDeliveryDate = DateFormat('dd/MM/yy').format(rawDeliveryDate);
    } else if (rawDeliveryDate != null &&
        rawDeliveryDate.toString().trim().isNotEmpty &&
        rawDeliveryDate.toString().trim() != "null") {
      phoneOrderDeliveryDate = rawDeliveryDate.toString().trim();
    }

    // DELIVERY_TIME parsing with support for alternate keys (PHONE_ORDER_DELIVERY_TIME, TIME_SLOT, etc.) and timestamps
    String phoneOrderDeliveryTime = "-";
    final rawPhoneDelTime = map["DELIVERY_TIME"] ??
        map["PHONE_ORDER_DELIVERY_TIME"] ??
        map["DELIVERY_TIME_SLOT"] ??
        map["TIME_SLOT"] ??
        map["DELIVERY_SLOT"] ??
        map["PREFERED_DELIVERY_TIME"] ??
        map["PREFERRED_DELIVERY_TIME"] ??
        map["PREFERED_TIME"] ??
        map["PREFERRED_TIME"] ??
        map["SLOT"];
    if (rawPhoneDelTime != null &&
        rawPhoneDelTime.toString().trim().isNotEmpty &&
        rawPhoneDelTime.toString().trim() != "-" &&
        rawPhoneDelTime.toString().trim() != "null" &&
        rawPhoneDelTime.toString().trim() != "N/A") {
      if (rawPhoneDelTime is Timestamp) {
        phoneOrderDeliveryTime =
            DateFormat('hh:mm a').format(rawPhoneDelTime.toDate());
      } else if (rawPhoneDelTime is DateTime) {
        phoneOrderDeliveryTime = DateFormat('hh:mm a').format(rawPhoneDelTime);
      } else if (rawPhoneDelTime is String) {
        phoneOrderDeliveryTime = rawPhoneDelTime.trim();
      }
    }

    Map<String, dynamic>? productReturnData;
    if (map["PRODUCT_RETURN_DATA"] != null &&
        map["PRODUCT_RETURN_DATA"] is Map) {
      productReturnData = Map<String, dynamic>.from(map["PRODUCT_RETURN_DATA"]);
      // Ensure nested structure is preserved
      if (productReturnData!['fiveGallonBottle'] != null &&
          productReturnData!['fiveGallonBottle'] is Map) {
        productReturnData!['fiveGallonBottle'] =
            Map<String, dynamic>.from(productReturnData!['fiveGallonBottle']);
      }
      if (productReturnData!['products'] != null &&
          productReturnData!['products'] is Map) {
        productReturnData!['products'] =
            Map<String, dynamic>.from(productReturnData!['products']);
      }
    }

    // Handle ORDERED_PRODUCTS
    Map<String, dynamic>? orderedProductsList;
    if (map["ORDERED_PRODUCTS"] != null && map["ORDERED_PRODUCTS"] is Map) {
      orderedProductsList = Map<String, dynamic>.from(map["ORDERED_PRODUCTS"]);
      print("ORDERED_PRODUCTS found: $orderedProductsList");
    }

    // Handle other fields with null safety
    String phoneOrderDeliveryStatus =
        map["PHONE_ORDER_STATUS"]?.toString() ?? "-";
    String cancelledOrderStatus =
        map["CANCELLED_ORDER_STATUS"]?.toString() ?? "-";

    // ✅ FIX: For cancelled/rescheduled phone orders, use CANCELLED_ORDER_STATUS instead of CALLED_STATUS
    // This ensures correct status display across all views
    String calledStatus;
    if ((map["CALL_TYPE"]?.toString().toUpperCase() == "PHONEORDER") &&
        (phoneOrderDeliveryStatus.toUpperCase() == "CANCELLED" ||
            phoneOrderDeliveryStatus.toUpperCase() == "RESCHEDULED")) {
      // For cancelled/rescheduled orders, use CANCELLED_ORDER_STATUS field
      calledStatus = cancelledOrderStatus != "-"
          ? cancelledOrderStatus
          : (map["CALLED_STATUS"]?.toString() ?? "Pending");
      print(
          "🔧 Using CANCELLED_ORDER_STATUS for cancelled/rescheduled order: $calledStatus");
    } else {
      // For regular tasks, use CALLED_STATUS field
      calledStatus = map["CALLED_STATUS"]?.toString() ?? "-";
    }

    String calledBy = map["CALLED_BY"]?.toString() ?? "-";
    String calledDate = map["CALLED_DATE"]?.toString() ?? "-";
    String calledTime = map["CALLED_TIME"]?.toString() ?? "-";
    String subIssue = map["SUB_ISSUE"]?.toString() ?? "-";
    String subDetailIssue = map["SUB_DETAILS_ISSUE"]?.toString() ?? "-";
    String mainIssue =
        (map["MAIN_ISSUE"] ?? map["COMPLAINT"] ?? map["ISSUE"])?.toString() ??
            "-";
    String phoneOrderTransactionStatus =
        map["PHONE_ORDER_PAYMENT_STATUS"]?.toString() ?? "-";
    String cancellationReason = map["CANCELLATION_REASON"]?.toString() ??
        map["REASON"]?.toString() ??
        "-";
    double shiftLocLat = (map["SHIFTED_STREET_LAT"] is num)
        ? (map["SHIFTED_STREET_LAT"] as num).toDouble()
        : (double.tryParse(map["SHIFTED_STREET_LAT"]?.toString() ?? "0") ??
            0.0);
    double shiftLocLong = (map["SHIFTED_STREET_LONG"] is num)
        ? (map["SHIFTED_STREET_LONG"] as num).toDouble()
        : (double.tryParse(map["SHIFTED_STREET_LONG"]?.toString() ?? "0") ??
            0.0);
    String addedByRegion = map["ADDED_BY_REGION"]?.toString() ?? "-";
    String addedByRoute = map["ADDED_BY_ROUTE_NUMBER"]?.toString() ?? "-";
    String addedByCustomerType =
        (map["ADDED_BY_CUSTOMER_TYPE"]?.toString().trim().isNotEmpty == true
                ? map["ADDED_BY_CUSTOMER_TYPE"]
                : map["ADDED_BY_CUSTOMER_CATEGORY"])
            ?.toString() ??
            "-";
    String addedByCustomerName =
        map["ADDED_BY_CUSTOMER_NAME"]?.toString() ?? "-";
    String addedByBuildingName =
        map["ADDED_BY_BUILDING_NAME"]?.toString() ?? "-";
    String addedByBuildingNumber =
        map["ADDED_BY_BUILDING_NUMBER"]?.toString() ?? "-";
    int addedByDsr = map["ADDED_BY_DSR"] ?? 0;
    String? rawCompletedBy;
    for (var key in [
      "COMPLETED_BY_NAME",
      "COMPLETED_BY",
      "COMPLETED_STAFF_NAME",
      "COMPLETED_STAFF"
    ]) {
      if (map[key] != null &&
          map[key].toString().trim().isNotEmpty &&
          map[key].toString().trim() != "-" &&
          map[key].toString().trim().toLowerCase() != "null") {
        rawCompletedBy = map[key].toString().trim();
        break;
      }
    }
    String completedBy = rawCompletedBy ?? "";
    String completedById = map["COMPLETED_BY_ID"]?.toString() ?? "";

    String? rawAckBy;
    for (var key in [
      "ACKNOWLEDGED_BY",
      "ACKNOWLEDGED_STAFF_NAME",
      "ACCEPTED_BY",
      "ACCEPTED_STAFF",
      "ACCEPTED_STAFF_NAME",
      "ACKNOWLEDGED_BY_NAME",
      "ACKNOWLEDGED_STAFF",
      "ACK_BY",
      "ACK_STAFF",
      "ATTENDED_BY",
      "ATTENDED_BY_NAME",
      "ATTENDING_BY",
      "REJECTED_BY",
      "REJECTED_BY_NAME",
      "REJECTED_STAFF_NAME",
    ]) {
      if (map[key] != null &&
          map[key].toString().trim().isNotEmpty &&
          map[key].toString().trim() != "-" &&
          map[key].toString().trim().toLowerCase() != "null") {
        rawAckBy = map[key].toString().trim();
        break;
      }
    }
    String acknowledgedBy = rawAckBy ?? "-";

    // Handle ACKNOWLEDGED_AT
    String acknowledgedAt = "-";
    dynamic rawAcknowledgedAt = map["ACKNOWLEDGED_AT"] ??
        map["ACKNOWLEDGED_DATE"] ??
        map["ACCEPTED_DATE"] ??
        map["ACCEPTED_AT"] ??
        map["REJECTED_DATE"] ??
        map["REJECTED_AT"] ??
        map["APPROVED_REJECTED_DATE"] ??
        map["ATTENDED_DATE"] ??
        map["ATTENDED_AT"];
    final bool isTargetAckType = (callType == 'TICKET' ||
            callType == 'TICKETS RAISED' ||
            callType == 'SHIFT_LOCATION' ||
            callType == 'LOCATION SHIFTED' ||
            callType == 'PRODUCT RETURN' ||
            callType == 'RETURN PRODUCT' ||
            callType == 'NEW_CONNECTION' ||
            callType == 'NEW CONNECTION' ||
            callType == 'OTHERCALL' ||
            callType == 'OTHER' ||
            callType == 'OTHER CALL') &&
        callType != 'PHONEORDER' &&
        callType != 'PHONE ORDER' &&
        callType != 'PHONE_ORDER';

    if (rawAcknowledgedAt != null) {
      if (isTargetAckType) {
        acknowledgedAt = formatToUAEFormattedTime(rawAcknowledgedAt);
        if (acknowledgedAt == "-" && rawAcknowledgedAt is String) {
          String str = rawAcknowledgedAt.trim();
          if (str.isNotEmpty && str != 'null' && str != '-') {
            acknowledgedAt = str;
          }
        }
      } else {
        if (rawAcknowledgedAt is Timestamp) {
          acknowledgedAt = DateFormat('dd MMM yyyy, hh:mm a')
              .format(rawAcknowledgedAt.toDate());
        } else if (rawAcknowledgedAt is DateTime) {
          acknowledgedAt =
              DateFormat('dd MMM yyyy, hh:mm a').format(rawAcknowledgedAt);
        } else if (rawAcknowledgedAt is String &&
            rawAcknowledgedAt.trim().isNotEmpty &&
            rawAcknowledgedAt != 'null' &&
            rawAcknowledgedAt != '-') {
          DateTime? parsed = DateTime.tryParse(rawAcknowledgedAt);
          if (parsed != null) {
            acknowledgedAt = DateFormat('dd MMM yyyy, hh:mm a').format(parsed);
          } else {
            acknowledgedAt = rawAcknowledgedAt;
          }
        }
      }
    }

    String acknowledgmentStatus = (map["ACKNOWLEDGMENT_STATUS"] ??
                map["ACKNOWLEDGEMENT_STATUS"] ??
                map["ACK_STATUS"])
            ?.toString() ??
        "";
    String? rejectionRemark = map['REJECTION_REMARK']?.toString();
    String deliveryTime = "-";
    final rawDelTime = map["DELIVERY_TIME"] ??
        map["PHONE_ORDER_DELIVERY_TIME"] ??
        map["DELIVERY_TIME_SLOT"] ??
        map["TIME_SLOT"] ??
        map["DELIVERY_SLOT"] ??
        map["PREFERED_DELIVERY_TIME"] ??
        map["PREFERRED_DELIVERY_TIME"] ??
        map["PREFERED_TIME"] ??
        map["PREFERRED_TIME"] ??
        map["SLOT"] ??
        map["TIME"];
    if (rawDelTime != null &&
        rawDelTime.toString().trim().isNotEmpty &&
        rawDelTime.toString().trim() != "-" &&
        rawDelTime.toString().trim() != "null" &&
        rawDelTime.toString().trim() != "N/A") {
      if (rawDelTime is Timestamp) {
        deliveryTime =
            DateFormat('hh:mm a').format((rawDelTime as Timestamp).toDate());
      } else if (rawDelTime is DateTime) {
        deliveryTime = DateFormat('hh:mm a').format(rawDelTime as DateTime);
      } else if (rawDelTime is String) {
        String rawStr = (rawDelTime as String).trim();
        if (rawStr.isNotEmpty &&
            rawStr != "-" &&
            rawStr != "null" &&
            rawStr != "N/A") {
          DateTime? parsed = DateTime.tryParse(rawStr);
          if (parsed != null) {
            deliveryTime = DateFormat('hh:mm a').format(parsed);
          } else {
            try {
              DateTime parsedTime =
                  DateFormat('yyyy-MM-dd HH:mm:ss').parse(rawStr);
              deliveryTime = DateFormat('hh:mm a').format(parsedTime);
            } catch (_) {
              try {
                DateTime parsedSimple = DateFormat('HH:mm:ss').parse(rawStr);
                deliveryTime = DateFormat('hh:mm a').format(parsedSimple);
              } catch (_) {
                try {
                  DateTime parsedHM = DateFormat('HH:mm').parse(rawStr);
                  deliveryTime = DateFormat('hh:mm a').format(parsedHM);
                } catch (_) {
                  deliveryTime = rawStr;
                }
              }
            }
          }
        }
      }
    }
    dynamic compDateRaw = map["COMPLETED_DATE"] ?? map["COMPLETED_BY_DATE"];
    if ((deliveryTime == "-" || deliveryTime.isEmpty) && compDateRaw != null) {
      if (compDateRaw is Timestamp) {
        try {
          DateTime completedDateTime = (compDateRaw as Timestamp).toDate();
          deliveryTime = DateFormat('hh:mm a').format(completedDateTime);
        } catch (e) {
          deliveryTime = "-";
        }
      } else if (compDateRaw is String) {
        try {
          DateTime parsedDate = DateTime.parse(compDateRaw);
          deliveryTime = DateFormat('hh:mm a').format(parsedDate);
        } catch (e) {
          deliveryTime = "-";
        }
      }
    }

    String statusActionDateTime = "-";
    String formatActionDateTime(dynamic value) {
      if (value == null) return "-";
      if (value is Timestamp) {
        return DateFormat('dd-MM-yyyy hh:mm a').format(value.toDate());
      }
      if (value is DateTime) {
        return DateFormat('dd-MM-yyyy hh:mm a').format(value);
      }
      if (value is String) {
        String trimmed = value.trim();
        if (trimmed.isEmpty || trimmed == 'null' || trimmed == '-') {
          return "-";
        }
        DateTime? parsed = DateTime.tryParse(trimmed);
        if (parsed != null) {
          return DateFormat('dd-MM-yyyy hh:mm a').format(parsed);
        }
        return trimmed;
      }
      return "-";
    }

    String ct =
        map["CALL_TYPE"]?.toString().toUpperCase() ?? "EXISTING CUSTOMER";
    String pDeliveryStatus = map["PHONE_ORDER_STATUS"]?.toString() ?? "-";
    String cOrderStatus = map["CANCELLED_ORDER_STATUS"]?.toString() ?? "-";
    String cStatus;
    bool isPhoneOrder = ct == "PHONEORDER" ||
        ct == "PHONE_ORDER" ||
        ct == "PHONE ORDER" ||
        ct == "PHONEORDERS" ||
        ct == "PHONE_ORDERS";
    if (isPhoneOrder &&
        (pDeliveryStatus.toUpperCase() == "CANCELLED" ||
            pDeliveryStatus.toUpperCase() == "RESCHEDULED")) {
      cStatus = cOrderStatus != "-"
          ? cOrderStatus
          : (map["CALLED_STATUS"]?.toString() ?? "Pending");
    } else {
      cStatus = map["CALLED_STATUS"]?.toString() ?? "-";
    }

    String finalStatus = "PENDING";
    switch (ct) {
      case 'CALL_BACK':
        finalStatus = cStatus;
        break;
      case 'TICKET':
        finalStatus = map["CALL_TYPE_STATUS"]?.toString() ?? "PENDING";
        break;
      case 'PHONEORDER':
      case 'PHONE_ORDER':
      case 'PHONE ORDER':
      case 'PHONEORDERS':
      case 'PHONE_ORDERS':
        final pStatusUpper = pDeliveryStatus.toUpperCase().trim();
        finalStatus = (pStatusUpper == "-" || pStatusUpper.isEmpty)
            ? "Pending"
            : (pStatusUpper == "CANCELLED" || pStatusUpper == "CANCELED"
                ? "Cancelled"
                : (pStatusUpper == "RESCHEDULED" || pStatusUpper == "RESCHEDULE"
                    ? "Rescheduled"
                    : "Delivered"));
        break;
      case 'SHIFT_LOCATION':
        String sStatus = map["SHIFTED_STATUS"]?.toString() ?? "-";
        if (sStatus == "-" || sStatus.trim().isEmpty) {
          sStatus = map["CALL_TYPE_STATUS"]?.toString() ?? "-";
        }
        finalStatus = sStatus;
        break;
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
      case 'MARK_VACATION':
        finalStatus = map["VACATION_STATUS"]?.toString() ??
            map["STATUS"]?.toString() ??
            "-";
        break;
      case 'PRODUCT RETURN':
        finalStatus = map["RETURN_STATUS"]?.toString() ?? "PENDING";
        break;
      case 'OTHERCALL':
        finalStatus = map["CALL_TYPE_STATUS"]?.toString() ?? "PENDING";
        break;
      case 'NEW_CONNECTION':
      case 'SERVICE_REQUEST':
      case 'NEW CUSTOMER':
        finalStatus = (map["STATUS"] ??
                    map["CALL_TYPE_STATUS"] ??
                    map["CUSTOMER_STATUS"] ??
                    map["CALLED_STATUS"])
                ?.toString() ??
            "-";
        break;
      case 'CANCELLED_ORDER':
        finalStatus = cOrderStatus;
        break;
      default:
        finalStatus = cStatus.isNotEmpty && cStatus != "-"
            ? cStatus
            : (map["CALL_TYPE_STATUS"]?.toString() ?? "PENDING");
    }

    String statusLower = finalStatus.trim().toLowerCase();

    if (statusLower == "completed" || statusLower == "delivered") {
      dynamic completedRaw = map["COMPLETED_DATE"] ??
          map["COMPLETED_BY_DATE"] ??
          map["TASK_COMPLETED_BY_DATE"] ??
          map["COMPLETED_TIME"];
      if (completedRaw != null) {
        String uaeFormatted = formatToUAEFormattedTime(
            completedRaw, map["DELIVERY_DATE"] ?? map["DATE"]);
        statusActionDateTime = uaeFormatted != "-"
            ? uaeFormatted
            : formatActionDateTime(completedRaw);
      } else if (map["CALLED_DATE"] != null &&
          map["CALLED_DATE"] != "-" &&
          map["CALLED_TIME"] != null &&
          map["CALLED_TIME"] != "-") {
        String uaeFormatted = formatToUAEFormattedTime(
            "${map["CALLED_DATE"]} ${map["CALLED_TIME"]}");
        statusActionDateTime = uaeFormatted != "-"
            ? uaeFormatted
            : "${map["CALLED_DATE"]} ${map["CALLED_TIME"]}";
      }

      if (isPhoneOrder) {
        dynamic delRaw = map["COMPLETED_DATE"] ??
            map["COMPLETED_BY_DATE"] ??
            map["TASK_COMPLETED_BY_DATE"] ??
            rawDelTime;
        if (delRaw != null) {
          String uaeDel = formatToUAEFormattedTime(
              delRaw, map["DELIVERY_DATE"] ?? map["DATE"]);
          if (uaeDel != "-") {
            deliveryTime = uaeDel;
            if (statusActionDateTime == "-") {
              statusActionDateTime = uaeDel;
            }
          }
        }
      }
    } else if (statusLower == "rescheduled") {
      if (map["RESCHEDULED_BY_DATE"] != null) {
        statusActionDateTime = formatActionDateTime(map["RESCHEDULED_BY_DATE"]);
      } else if (map["RescheduledByDate"] != null) {
        statusActionDateTime = formatActionDateTime(map["RescheduledByDate"]);
      } else if (map["PHONE_ORDER_RESCHEDULED_DATE_TIME"] != null) {
        statusActionDateTime =
            formatActionDateTime(map["PHONE_ORDER_RESCHEDULED_DATE_TIME"]);
      } else if (map["RESCHEDULED_DATE"] != null) {
        statusActionDateTime = formatActionDateTime(map["RESCHEDULED_DATE"]);
      } else if (map["PHONE_ORDER_RESCHEDULED_DATE"] != null) {
        statusActionDateTime =
            formatActionDateTime(map["PHONE_ORDER_RESCHEDULED_DATE"]);
      }
    } else if (statusLower == "cancelled" || statusLower == "canceled") {
      dynamic cancelRaw = map["CANCELLED_DATE"] ??
          map["CANCELLED_DATE_MILLIS"] ??
          map["VACATION_CANCELLED_DATE"];
      if (cancelRaw != null) {
        String uaeCancel = formatToUAEFormattedTime(cancelRaw, map["DATE"]);
        statusActionDateTime =
            uaeCancel != "-" ? uaeCancel : formatActionDateTime(cancelRaw);
      }
    } else if (statusLower == "pending") {
      if (rawCreatedAt != null) {
        statusActionDateTime = formatActionDateTime(rawCreatedAt);
      }
    }

    if (isVacationCheck) {
      dynamic vacationStatusRaw;
      if (statusLower == "cancelled" || statusLower == "canceled") {
        vacationStatusRaw = map["CANCELLED_DATE"] ??
            map["CANCELLED_DATE_MILLIS"] ??
            map["VACATION_CANCELLED_DATE"];
      } else if (statusLower == "completed") {
        vacationStatusRaw = map["COMPLETED_BY_DATE"] ??
            map["TASK_COMPLETED_BY_DATE"] ??
            (map["CALLED_DATE"] != null && map["CALLED_TIME"] != null
                ? "${map["CALLED_DATE"]} ${map["CALLED_TIME"]}"
                : null);
      } else {
        vacationStatusRaw = map["VACATION_UPDATED_AT"] ??
            map["EDITED_AT"] ??
            map["CANCELLED_DATE"] ??
            map["COMPLETED_BY_DATE"];
      }
      if (vacationStatusRaw != null) {
        String uaeVacation =
            formatToUAEFormattedTime(vacationStatusRaw, map["DATE"]);
        if (uaeVacation != "-") {
          statusActionDateTime = uaeVacation;
        }
      }
    }

    if (statusActionDateTime == "-") {
      if (map["RESCHEDULED_BY_DATE"] != null) {
        statusActionDateTime = formatActionDateTime(map["RESCHEDULED_BY_DATE"]);
      } else if (map["RescheduledByDate"] != null) {
        statusActionDateTime = formatActionDateTime(map["RescheduledByDate"]);
      } else if (map["CANCELLED_DATE"] != null) {
        dynamic cancelRaw = map["CANCELLED_DATE"] ??
            map["CANCELLED_DATE_MILLIS"] ??
            map["VACATION_CANCELLED_DATE"];
        String uaeCancel = formatToUAEFormattedTime(cancelRaw, map["DATE"]);
        statusActionDateTime =
            uaeCancel != "-" ? uaeCancel : formatActionDateTime(cancelRaw);
      } else if (isVacationCheck) {
        dynamic fallbackVac = map["VACATION_UPDATED_AT"] ?? map["EDITED_AT"];
        if (fallbackVac != null) {
          String uaeVac = formatToUAEFormattedTime(fallbackVac, map["DATE"]);
          if (uaeVac != "-") {
            statusActionDateTime = uaeVac;
          }
        }
      }
    }

    List<String> parseStaffList(dynamic val) {
      if (val == null) return [];
      if (val is List) {
        return val
            .map((e) => e?.toString().trim() ?? "")
            .where((e) => e.isNotEmpty && e != "-" && e != "null")
            .toList();
      }
      if (val is String &&
          val.trim().isNotEmpty &&
          val.trim() != "-" &&
          val.trim() != "null") {
        return [val.trim()];
      }
      return [];
    }

    List<String> assignedStaffNames =
        parseStaffList(map["ASSIGNED_STAFF_NAME"]);
    if (assignedStaffNames.isEmpty) {
      assignedStaffNames = parseStaffList(map["ASSIGNED_STAFF_NAMES"] ??
          map["ASSIGNED_STAFF"] ??
          map["STAFF_NAME"] ??
          map["TECHNICIAN_NAME"] ??
          map["SERVICED_USER_NAME"] ??
          map["IN_PROGRESS_USER_NAME"] ??
          map["SPARE_REQUESTED_BY"] ??
          map["ASSIGNED_BY"] ??
          map["REQUESTED_TYPE_NAME"]);
    }

    String assignedToVal =
        map["ASSIGNED_TO"]?.toString() ?? map["ROLE"]?.toString() ?? "-";
    if (assignedToVal == "null" || assignedToVal.trim().isEmpty) {
      assignedToVal = "-";
    }

    String assignedRouteVal = "";
    if (map["ASSIGNED_ROUTE"] != null &&
        map["ASSIGNED_ROUTE"].toString().trim().isNotEmpty &&
        map["ASSIGNED_ROUTE"].toString() != "-" &&
        map["ASSIGNED_ROUTE"].toString() != "null") {
      assignedRouteVal = map["ASSIGNED_ROUTE"].toString().trim();
    } else if (map["ASSIGNED_TO"] != null &&
        map["ASSIGNED_TO"].toString().trim().toUpperCase() == "ROUTE" &&
        map["ROUTE_NUMBER"] != null &&
        map["ROUTE_NUMBER"].toString().trim().isNotEmpty &&
        map["ROUTE_NUMBER"].toString() != "-" &&
        map["ROUTE_NUMBER"].toString() != "null") {
      assignedRouteVal = map["ROUTE_NUMBER"].toString().trim();
    }
    if (assignedRouteVal == "-" || assignedRouteVal.isEmpty) {
      final rVal =
          (map["ASSIGNED_ROUTE"] ?? map["ROUTE_NUMBER"] ?? map["ROUTE"])
              ?.toString()
              .trim();
      if (rVal != null && rVal.isNotEmpty && rVal != "-" && rVal != "null") {
        assignedRouteVal = rVal;
      }
    }

    final activity = ActivityModel(
      sl,
      idValue,
      map["CALL_TYPE"]?.toString() ?? "-",
      map["COMPLAINT_BRIEF"]?.toString() ?? '-',
      createdAt,
      map["CUSTOMER_ID"]?.toString() ?? "-",
      map["CUSTOMER_MESSAGE"]?.toString() ?? "-",
      (map["CUSTOMER_NAME"] ?? map["NAME"])?.toString() ?? "-",
      (map["CUSTOMER_WHATSAP"] ?? map["WHATSAPP_NUMBER"] ?? map["WHATSAPP"])
              ?.toString() ??
          "-",
      map["CUSTOMER_PHONE_NUMBERS"] is List<dynamic> &&
              (map["CUSTOMER_PHONE_NUMBERS"] as List).isNotEmpty
          ? map["CUSTOMER_PHONE_NUMBERS"]
          : ((map["CUSTOMER_PHONE"] != null &&
                  map["CUSTOMER_PHONE"].toString() != "-")
              ? [map["CUSTOMER_PHONE"]]
              : ((map["PHONE"] != null && map["PHONE"].toString() != "-")
                  ? [map["PHONE"]]
                  : [])),
      (map["REGION"] ?? map["CUSTOMER_REGION"])?.toString() ?? "-",
      (map["ROUTE_NUMBER"] ?? map["ROUTE"])?.toString() ?? "-",
      formattedDate,
      (map["BOOKING_AGENT_ID"] ?? map["FORWARDED_BY_ID"] ?? "-").toString(),
      (map["BOOKING_AGENT"]?.toString().trim().isNotEmpty == true &&
              map["BOOKING_AGENT"]?.toString().trim() != "-" &&
              map["BOOKING_AGENT"]?.toString().trim() != "null")
          ? map["BOOKING_AGENT"].toString().trim()
          : (map["ADDED_BY_NAME"]?.toString().trim().isNotEmpty == true &&
                  map["ADDED_BY_NAME"]?.toString().trim() != "-" &&
                  map["ADDED_BY_NAME"]?.toString().trim() != "null")
              ? map["ADDED_BY_NAME"].toString().trim()
              : (map["ORDER_BY_NAME"]?.toString() ?? "-"),
      map["ISSUE"]?.toString() ?? "-",
      map["ROLE"]?.toString() ?? "-",
      formattedTime,
      map["BUILDING_NAME"]?.toString() ?? "-",
      map["CUSTOMER_CATEGORY"]?.toString() ?? "-",
      map["DELIVERY_DAY"] is List
          ? map["DELIVERY_DAY"]
          : (map["DELIVERY_DAY"] != null ? [map["DELIVERY_DAY"]] : []),
      (map["FLOOR"] ?? map["FLOOR_NO"] ?? map["FLOOR_NUMBER"])?.toString() ??
          "-",
      (map["ROOM_NUMBER"] ?? map["ROOM_NO"] ?? map["ROOM"])?.toString() ?? "-",
      formattedVacationFromDate,
      formattedVacationToDate,
      vacationTo ?? DateTime.now(),
      assignedToVal,
      assignedStaffNames,
      List<String>.from(map["DELIVERY_DAYS"] ?? []),
      map["DELIVERY_DAY"] is List
          ? map["DELIVERY_DAY"]
          : (map["DELIVERY_DAY"] != null ? [map["DELIVERY_DAY"]] : []),
      map["DSR_IN_SHIFT"]?.toString() ?? "-",
      map["LAND_MARK"]?.toString() ?? "-",
      shiftedDate,
      map["SHIFTED_BUILDING_NAME"]?.toString() ?? "-",
      map["SHIFTED_BUILDING_NUMBER"]?.toString() ?? "-",
      map["SHIFTED_FLOOR"]?.toString() ?? "-",
      map["SHIFTED_LAND_MARK"]?.toString() ?? "-",
      map["SHIFTED_ROOM_NUMBER"]?.toString() ?? "-",
      map["SHIFTED_STREET_NAME"]?.toString() ?? "-",
      map["SHIFTED_REGION"]?.toString() ?? "-",
      map["SHIFTED_ROUTE"]?.toString() ?? "-",
      map["DSR_BOTTLES"]?.toString() ?? "-",
      (map["LOCATION"] ?? map["BUILDING_LOCATION"] ?? map["REGION"])
              ?.toString() ??
          "-",
      map["STREET_NAME"]?.toString() ?? "-",
      map["MAIN_ROAD"]?.toString() ?? "-",
      fiveGallonCount.toString(),
      miniDispenserCount.toString(),
      bottleRack.toString(),
      hotcoolDispenser.toString(),
      deliveryDate,
      (map["STATUS"] ??
                  map["CALL_TYPE_STATUS"] ??
                  map["CUSTOMER_STATUS"] ??
                  map["CALLED_STATUS"])
              ?.toString() ??
          "-",
      formattedNextDeliveryDate,
      imageBytes,
      (map["PAYMENT_METHOD"] ??
                  map["PAYMENT_TYPE"] ??
                  map["paymentType"] ??
                  map["PAYMENT_MODE"])
              ?.toString() ??
          "-",
      int.tryParse(map["REQUIRED_BOTTLES"]?.toString() ?? "0") ?? 0,
      map["NEW_REGION"]?.toString() ?? "-",
      map["NEW_ROUTE"]?.toString() ?? "-",
      map["NEW_CUSTOMERCATEGORY"]?.toString() ?? "-",
      map["NEW_BUILDINGNAME"]?.toString() ?? "-",
      map["NEW_CUSTOMERNAME"]?.toString() ?? "-",
      selectedProductsForCC,
      isUrgentOrder,
      phoneOrderDeliveryDate,
      map["PHONE_ORDER_ID"]?.toString() ?? "-",
      calledStatus,
      calledBy,
      calledDate,
      calledTime,
      subIssue,
      subDetailIssue,
      mainIssue,
      createdAtDateTime,
      phoneOrderDeliveryStatus,
      phoneOrderTransactionStatus,
      (map["CUSTOMER_PHONE"] ?? map["PHONE"] ?? map["MOBILE_NUMBER"])
              ?.toString() ??
          "-",
      map["SHIFTING_LOCATION"]?.toString() ?? "No Location selected",
      cancellationReason,
      shiftLocLat,
      shiftLocLong,
      map["SHIFTED_STATUS"]?.toString() ?? "-",
      addedByRegion,
      addedByRoute,
      addedByCustomerType,
      addedByCustomerName,
      addedByBuildingName,
      addedByBuildingNumber,
      map["VACATION_STATUS"]?.toString() ?? "-",
      map["COMPLAINT_STATUS"]?.toString() ?? "-",
      phoneScheduledDate,
      reScheduledDate,
      int.tryParse(map["DSR_BOTTLES"]?.toString() ?? "0") ?? 0,
      map["ATTENDED_BY"] ?? "",
      cancelledOrderStatus,
      assignedRouteVal,
      map["RETURN_STATUS"]?.toString() ?? "PENDING",
      productReturnData,
      map['CALL_TYPE_STATUS'] ?? "PENDING",
      transactionBytes,
      returnDate,
      effectiveDate,
      (map["remark"]?.toString().trim().isNotEmpty == true &&
                  map["remark"].toString().trim() != "-" &&
                  map["remark"].toString().trim() != "null"
              ? map["remark"]
              : map["REMARKS"])
          ?.toString() ??
          "-",
      map["SELECTED_CHANNEL"]?.toString() ??
          "Call", // Default to "Call" if not specified
      orderedProductsList,
      (map["BUILDING_NUMBER"] ?? map["BUILDING_NO"] ?? map["BUILDING"])
              ?.toString() ??
          "-",
      map["BUILDING_LOCATION"]?.toString() ?? "-",
      map["EMAIL_ID"]?.toString() ?? "-",
      int.tryParse(map["CUSTOMER_PRICE"]?.toString() ?? "0") ?? 0,
      map["DND_STATUS"]?.toString() ?? "-",
      map["CURRENT_SUPPLIER"]?.toString() ?? "-",
      int.tryParse(map["ADDED_BY_DSR"]?.toString() ?? "0") ?? 0,
      map["NEW_CONNECTION_ADDED_BY"]?.toString() ?? "-",
      map["ADDED_BY_CUSTOMER_PHONE"]?.toString() ?? "-",
      map["ADDED_BY_FLOOR_NUMBER"]?.toString() ?? "-",
      map["ADDED_BY_ROOM_NUMBER"]?.toString() ?? "-",
      map["ADDED_BY_SERVICE_DAY"] is List
          ? map["ADDED_BY_SERVICE_DAY"]
          : (map["ADDED_BY_SERVICE_DAY"] != null
              ? [map["ADDED_BY_SERVICE_DAY"]]
              : []),
      map["WEEKLY_CONSUMPTION"]?.toString() ?? "-",
      map["ADDED_BY_BUILDING_LOCATION"]?.toString() ?? "-",
      (map["ADDED_ADMIN_TYPE"] ??
                  map["ADDED_BY_STAFF_TYPE"] ??
                  map["STAFF_TYPE"] ??
                  map["ADDED_STAFF_TYPE"] ??
                  map["ADDED_BY_DESIGNATION"] ??
                  map["ORDER_BY_DESIGNATION"] ??
                  map["CANCELLED_BY_DESIGNATION"])
              ?.toString() ??
          "-",
      map["CREDIT_LIMIT"]?.toString() ?? "-",
      map["PAYMENT_TERM"]?.toString() ?? "-",
      (map["PAYMENT_METHOD"] ?? map["PAYMENT_MODE"] ?? map["PAYMENT_TYPE"])
              ?.toString() ??
          "-",
      map["CREDIT_CUSTOMER"]?.toString() ?? "x-",
      completedBy,
      completedById,
      acknowledgmentStatus.trim().toUpperCase(),
      rejectionRemark,
      deliveryTime,
      (map["COMPLETED_REMARK"]?.toString().trim().isNotEmpty == true
                  ? map["COMPLETED_REMARK"]
                  : (map["COMPLETION_REMARK"]?.toString().trim().isNotEmpty ==
                          true
                      ? map["COMPLETION_REMARK"]
                      : map["CUSTOMER_CARE_COMPLETION_REMARK"]))
              ?.toString() ??
          "-",
      map["CANCELLED_BY_NAME"]?.toString() ?? "-",
      acknowledgedBy,
      acknowledgedAt,
      map["CANCELLED_BY_ID"]?.toString() ?? "-",
      map["RESCHEDULED_BY_NAME"]?.toString() ?? "-",
      (map["RESCHEDULED_BY_ID"] ?? map["RESCHEDULED_BY"])?.toString() ?? "-",
      orderNumber,
      map["SHIFTED_LOCATION"]?.toString() ?? "-",
      shiftingDelivery,
      statusActionDateTime,
    );
    List<String> executiveStaffNames =
        parseStaffList(map["ASSIGNED_EXECUTIVE_STAFF_NAME"]);
    if (executiveStaffNames.isEmpty) {
      executiveStaffNames = parseStaffList(
          map["ASSIGNED_EXECUTIVE_STAFF_NAMES"] ??
              map["ASSIGNED_EXECUTIVE_NAME"] ??
              map["ASSIGNED_EXECUTIVE_STAFF"]);
    }
    activity.assignedExecutiveStaffName = executiveStaffNames;
    activity.customerCode = (map["CUSTOMER_CODE"] ??
                map["customer_code"] ??
                map["customerCode"] ??
                map["CUST_CODE"] ??
                map["CODE"] ??
                map["CUSTOMER_ID"])
            ?.toString()
            .trim() ??
        "";
    activity.bankTransferStatus = map["BANK_TRANSFER_STATUS"]?.toString() ?? "";
    activity.paymentLinkStatus = map["PAYMENT_LINK_STATUS"]?.toString() ?? "";
    activity.referenceCode =
        (map["REFERENCE_CODE"] ?? map["REF_CODE"] ?? map["referenceCode"])
                ?.toString() ??
            "";
    if (activity.orderNumber == "-" || activity.orderNumber.isEmpty) {
      if (activity.phoneOrderId.isNotEmpty && activity.phoneOrderId != "-") {
        activity.orderNumber = activity.phoneOrderId;
      }
    }
    activity.bankTransferAmount = int.tryParse((map["BANK_TRANSFER_AMOUNT"] ??
                map["AMOUNT"] ??
                map["bankTransferAmount"] ??
                0)
            .toString()) ??
        0;
    if (activity.photo == null && activity.transactionImage != null) {
      activity.photo = activity.transactionImage;
    }
    if (activity.transactionImage == null && activity.photo != null) {
      activity.transactionImage = activity.photo;
    }
    activity.paymentLinkAmount = int.tryParse(
            (map["PAYMENT_LINK_AMOUNT"] ?? map["paymentLinkAmount"] ?? 0)
                .toString()) ??
        0;
    activity.section = map["SECTION"]?.toString() ?? "-";
    if (activity.rejectionRemark == null ||
        activity.rejectionRemark!.isEmpty ||
        activity.rejectionRemark == "null") {
      activity.rejectionRemark =
          (map["REJECTION_REMARK"] ?? map["REJECTION_REASON"])?.toString();
    }
    // Ensure cross-fallback between phoneOrderDeliveryTime and deliveryTime
    String finalDeliveryTime = (deliveryTime != "-" &&
            deliveryTime.isNotEmpty &&
            deliveryTime != "null")
        ? deliveryTime
        : ((phoneOrderDeliveryTime != "-" &&
                phoneOrderDeliveryTime.isNotEmpty &&
                phoneOrderDeliveryTime != "null")
            ? phoneOrderDeliveryTime
            : "-");
    activity.deliveryTime = finalDeliveryTime;
    activity.phoneOrderDeliveryTime = finalDeliveryTime;
    activity.ticketId = (map["TICKET_ID"] ?? "").toString().trim();
    activity.replacementBottleCount = int.tryParse(
            (map["REPLACEMENT_BOTTLE_COUNT"] ?? map["BOTTLE_COUNT"] ?? "0")
                .toString()) ??
        0;
    activity.phoneOrderId =
        (map["PHONE_ORDER_ID"] ?? map["ORDER_ID"] ?? docId ?? "")
            .toString()
            .trim();
    activity.serviceRequestId =
        (map["SERVICE_REQUEST_ID"] ?? "").toString().trim();
    activity.cancelledDate = map["CANCELLED_DATE"] ??
        map["CANCELLED_DATE_MILLIS"] ??
        map["VACATION_CANCELLED_DATE"] ??
        map["CANCEL_DATE"] ??
        map["CANCELLATION_DATE"] ??
        map["CANCELLED_AT"] ??
        map["STATUS_ACTION_DATE_TIME"] ??
        map["cancelledDate"] ??
        map["cancelled_date"] ??
        "-";
    activity.deliveredDate = map["DELIVERED_DATE"] ?? "-";

    final rawCompDate = map["COMPLETED_DATE"] ??
        map["COMPLETED_DATE_MILLIS"] ??
        map["COMPLETED_BY_DATE"] ??
        map["TASK_COMPLETED_BY_DATE"] ??
        map["completedDate"] ??
        map["completed_date"];
    final rawCompTime = map["COMPLETED_TIME"] ?? map["COMPLETED_BY_TIME"];
    if (rawCompDate != null &&
        rawCompDate.toString().trim().isNotEmpty &&
        rawCompDate.toString().trim() != "-" &&
        rawCompDate.toString().trim() != "null") {
      if (rawCompDate is String &&
          rawCompTime != null &&
          rawCompTime.toString().trim().isNotEmpty &&
          rawCompTime.toString().trim() != '-' &&
          rawCompTime.toString().trim() != 'null') {
        final cDateStr = rawCompDate.trim();
        final cTimeStr = rawCompTime.toString().trim();
        if (!cDateStr.contains(':')) {
          activity.completedDate = '$cDateStr $cTimeStr';
        } else {
          activity.completedDate = rawCompDate;
        }
      } else {
        activity.completedDate = rawCompDate;
      }
    } else if (rawCompTime != null &&
        rawCompTime.toString().trim().isNotEmpty &&
        rawCompTime.toString().trim() != "-" &&
        rawCompTime.toString().trim() != "null") {
      activity.completedDate = rawCompTime;
    } else {
      activity.completedDate = "-";
    }

    final rawExpected = map["EXPECTED_DELIVERY"];
    if (rawExpected != null &&
        rawExpected.toString().trim().isNotEmpty &&
        rawExpected.toString().trim() != "-" &&
        rawExpected.toString().trim() != "null" &&
        rawExpected.toString().trim() != "N/A") {
      final rawExpectedStr = rawExpected.toString().trim();
      activity.expectedDelivery = rawExpectedStr;
    }
    final rawCompleted = map["COMPLETED_DATE"] ??
        map["COMPLETED_BY_DATE"] ??
        map["TASK_COMPLETED_BY_DATE"];
    if (rawCompleted != null) {
      String uaeComp = formatToUAEFormattedTime(
          rawCompleted, map["DELIVERY_DATE"] ?? map["DATE"]);
      activity.completedByDate =
          uaeComp != "-" ? uaeComp : rawCompleted.toString().trim();
    }
    activity.rescheduledReason = (map["RESCHEDULED_REMARK"] ??
                map["RESCHEDULED_MESSAGE"] ??
                map["RESCHEDULE_REASON"] ??
                map["RESCHEDULED_REASON"] ??
                map["RESCHEDULE_REMARK"] ??
                map["RESCHEDULED_REMARKS"] ??
                ((finalStatus.toUpperCase() == "RESCHEDULED" ||
                        pDeliveryStatus.toUpperCase() == "RESCHEDULED" ||
                        calledStatus.toUpperCase() == "RESCHEDULED")
                    ? (map["REMARKS"] ?? map["REMARK"] ?? map["remark"])
                    : null))
            ?.toString()
            .trim() ??
        "-";
    if (activity.rescheduledReason.isEmpty ||
        activity.rescheduledReason == "null") {
      activity.rescheduledReason = "-";
    }

    return activity;
  }

  bool _isValidAssigneeValue(String v) {
    final t = v.trim();
    return t.isNotEmpty && t != '-' && t.toLowerCase() != 'null';
  }

  String get assignedToTypeDisplay {
    if (_isValidAssigneeValue(assignedTo)) {
      return assignedTo.trim();
    }
    if (_isValidAssigneeValue(role)) {
      return role.trim();
    }
    if (_isValidAssigneeValue(assignedRoute)) {
      return 'Route';
    }
    if (assignedExecutiveStaffName.any(_isValidAssigneeValue)) {
      return 'Sales Executive';
    }
    if (assignedStaffName.any(_isValidAssigneeValue)) {
      final adminLower = addedAdminType.trim().toLowerCase();
      if (adminLower.contains('executive')) {
        return 'Sales Executive';
      }
      if (adminLower.contains('salesman')) {
        return 'Salesman';
      }
      return 'Staff';
    }
    return '-';
  }

  String get assignedToDisplay {
    if (assignedTo.trim() == 'Customer Care') {
      return 'Customer Care';
    }
    final assignedToLower = assignedTo.trim().toLowerCase();
    final hasExplicitNonRouteAssignee =
        _isValidAssigneeValue(assignedTo) && assignedToLower != 'route';
    if (!hasExplicitNonRouteAssignee && _isValidAssigneeValue(assignedRoute)) {
      return assignedRoute.trim();
    }
    if (assignedExecutiveStaffName.isNotEmpty) {
      final names = assignedExecutiveStaffName
          .where((e) => e.trim().isNotEmpty && e.trim() != '-')
          .join(', ');
      if (names.isNotEmpty) return names;
    }
    if (assignedStaffName.isNotEmpty) {
      final names = assignedStaffName
          .where((e) => e.trim().isNotEmpty && e.trim() != '-')
          .join(', ');
      if (names.isNotEmpty) return names;
    }
    if (_isValidAssigneeValue(assignedRoute)) {
      return assignedRoute.trim();
    }
    if (_isValidAssigneeValue(assignedTo)) {
      return assignedTo.trim();
    }
    if (_isValidAssigneeValue(role)) {
      return role.trim();
    }
    if (_isValidAssigneeValue(attentingBy)) {
      return attentingBy.trim();
    }
    return '-';
  }

  bool get hasCustomerCode {
    final code = customerCode.trim();
    return code.isNotEmpty && code != '-' && code.toLowerCase() != 'null';
  }

  /// Returns Customer Code if available, otherwise falls back to Customer ID or addedCustomerID
  String get displayCustomerCodeOrId {
    if (hasCustomerCode) {
      return customerCode.trim();
    }
    final id = customerId.trim();
    if (id.isNotEmpty && id != '-' && id.toLowerCase() != 'null') {
      return id;
    }
    final addedId = addedCustomerID.trim();
    if (addedId.isNotEmpty &&
        addedId != '-' &&
        addedId.toLowerCase() != 'null') {
      return addedId;
    }
    if (this.id.isNotEmpty &&
        this.id != '-' &&
        this.id.toLowerCase() != 'null') {
      return this.id;
    }
    return '-';
  }

  /// Label for the displayed code/ID:
  /// - If customerCode exists -> 'Customer Code'
  /// - If customerCode is null/empty -> 'Customer ID'
  String get customerCodeOrIdLabel =>
      hasCustomerCode ? 'Customer Code' : 'Customer ID';

  @override
  String toString() {
    return 'ActivityModel(s'
        'currentSupplier $currentSupplier'
        '$sl, id: $id, callType: $callType, complaintBrief: $complaintBrief, createdAt: $createdAt, customerId: $customerId, customerMessage: $customerMessage, customerName: $customerName, customerPhoneNumber: $customerPhoneNumber, customerRegion: $customerRegion, customerRoute: $customerRoute, date: $date, forwardedById: $forwardedById, agentName: $agentName, issue: $issue, role: $role, time: $time, '
        'customerBuildingName: $customerBuildingName, customerCategory: $customerCategory, customerDeliveryDay: $customerDeliveryDay,'
        ' customerFloorNo: $customerFloorNo, customerRoomNo: $customerRoomNo, vacationFromDate: $vacationFromDate, vacationToDate: $vacationToDate,'
        ' vacationToDate_dateTime: $vacationToDate_dateTime, assignedTo: $assignedTo, deliveryDay: $deliveryDay, dsrShift: $dsrShift, landMark: $landMark, shiftedDate: $shiftedDate, '
        'shiftedBuildingName: $shiftedBuildingName, shiftedBuildingNumber: $shiftedBuildingNumber, shiftedFloor: $shiftedFloor, shiftedLandmark: $shiftedLandmark, shiftedRoomNo: $shiftedRoomNo, shiftedStreet: $shiftedStreet, shiftedRegion: $shiftedRegion, '
        'shiftedRoute: $shiftedRoute, dsrBottles: $dsrBottles, location: $location,'
        ' streetName: $streetName, mainRoad: $mainRoad, fiveGallon: $fiveGallon, minidispenser: $minidispenser, bottleRack: $bottleRack,'
        ' hotcoolDispenser: $hotcoolDispenser, deliveryDate: $deliveryDate, customerStatus: $customerStatus, customerNextDeliveryDate: $customerNextDeliveryDate,'
        ' photo: $photo, paymentType: $paymentType, requiredBottles: $requiredBottles, newRegion: $newRegion, newRoute: $newRoute, newCustomerCategory: $newCustomerCategory, '
        'newBuildingName: $newBuildingName, newCustomerName: $newCustomerName, productModel: $productModel, urgentOrder: $urgentOrder, phoneOrderDeliveryDate: $phoneOrderDeliveryDate, phoneOrderDeliveryTime: $phoneOrderDeliveryTime, calledStatus: $calledStatus, calledBy: $calledBy, calledDate: $calledDate,'
        ' calledTime: $calledTime, subIssue: $subIssue, subDetailIssue: $subDetailIssue, mainIssue: $mainIssue, createdDateTime: $createdDateTime, phoneOrderDeliveryStatus: $phoneOrderDeliveryStatus, phoneOrderTransactionStatus: $phoneOrderTransactionStatus,'
        ' customerMainPhoneNumber: $customerMainPhoneNumber, shiftingLocation: $shiftingLocation, cancellationReason: $cancellationReason, shiftedLocLat: $shiftedLocLat, shiftedLocLong: $shiftedLocLong, shiftedStatus: $shiftedStatus, addedByRegion: $addedByRegion, addedByRoute: $addedByRoute,'
        ' addedByCustomerType: $addedByCustomerType, addedByCustomerName: $addedByCustomerName, addedByBuildingName: $addedByBuildingName, vacationStatus: $vacationStatus, complaintStatus: $complaintStatus, rescheduledDate: $phoneOrderRescheduledDate, customerDsrBottles: $customerDsrBottles, attentingBy: $attentingBy, cancelledOrderStatus: $cancelledOrderStatus, assignedRoute: $assignedRoute, returnStatus: $returnStatus, productReturnData: $productReturnData, otherCallStatus: $otherCallStatus, transactionImage: $transactionImage, returnDate: $returnDate, acknowledgedBy: $acknowledgedBy, completedBy: $completedBy, remarks: $remarks)';
  }

  String get correspondedStatus {
    switch (callType.trim().toUpperCase()) {
      case 'CALL_BACK':
        return calledStatus;
      case 'TICKET':
        return otherCallStatus;
      case 'PHONEORDER':
        final status = phoneOrderDeliveryStatus.toUpperCase().trim();
        return status == "-" || status == "PENDING"
            ? "Pending"
            : status == "ATTENDING"
                ? "Attending"
                : status == "CANCELLED"
                    ? "Cancelled"
                    : status == "RESCHEDULED"
                        ? "Rescheduled"
                        : status == "REASSIGN"
                            ? "Reassign"
                            : "Delivered";
      case 'SHIFT_LOCATION':
        return (shiftedStatus == "-" || shiftedStatus.trim().isEmpty)
            ? otherCallStatus
            : shiftedStatus;
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
      case 'MARK_VACATION':
        return vacationStatus;
      case 'PRODUCT RETURN':
        return returnStatus;
      case 'OTHERCALL':
        return otherCallStatus;
      case 'NEW_CONNECTION':
      case 'SERVICE_REQUEST':
      case 'NEW CUSTOMER':
        return customerStatus;
      case 'CANCELLED_ORDER':
        return cancelledOrderStatus;
      default:
        return calledStatus.isNotEmpty && calledStatus != "-"
            ? calledStatus
            : otherCallStatus;
    }
  }
}

class CustomerModel2 {
  final String customerCategory;
  final String customerName;
  final String bachelorStatus;
  final List<dynamic> customerPhone;
  final String customerWhatsapp;
  final String customerEmail;
  final num customerLatitude;
  final num customerLongitude;
  final String customerStreet;
  final String customerMainRoad;
  final String customerLandmark;
  final String customerBuildingName;
  final String customerBuildingNumber;
  final String customerRegion;
  final String customerRoute;
  // final String customerDeliveryDay;
  final List<dynamic> customerDeliveryDay;
  final String customerFloor;
  final String customerRoomNo;
  final String customerCurrentSupplier;
  final String customerCurrentWeeklyConsumption;
  final num customerRequiredBottleCount;
  final num customerBottlePrice;
  final String customerTypeOfDispenser;
  final String customerDndStatus; // YES/NO
  final DateTime customerFollowupDate;
  final String customerId;
  final String customerStatus;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final DateTime addedByDate;
  final String addedAdminType;
  final num addedByDateMillis;
  final String customerMainNumber;
  final String customerLocation;
  final String? customerCode;

  CustomerModel2({
    required this.customerCategory,
    required this.customerName,
    required this.bachelorStatus,
    required this.customerPhone,
    required this.customerWhatsapp,
    required this.customerEmail,
    required this.customerLatitude,
    required this.customerLongitude,
    required this.customerStreet,
    required this.customerMainRoad,
    required this.customerLandmark,
    required this.customerBuildingName,
    required this.customerBuildingNumber,
    required this.customerRegion,
    required this.customerRoute,
    required this.customerDeliveryDay,
    required this.customerFloor,
    required this.customerRoomNo,
    required this.customerCurrentSupplier,
    required this.customerCurrentWeeklyConsumption,
    required this.customerRequiredBottleCount,
    required this.customerBottlePrice,
    required this.customerTypeOfDispenser,
    required this.customerDndStatus,
    required this.customerFollowupDate,
    required this.customerId,
    required this.customerStatus,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedByDate,
    required this.addedAdminType,
    required this.addedByDateMillis,
    required this.customerMainNumber,
    required this.customerLocation,
    required this.customerCode,
  });
}

class CustomerModel3 {
  final List<dynamic> customerPhones;
  final String customerWhatsapp;
  final String customerEmail;
  final String customerFloor;
  final String customerRoomNo;

  CustomerModel3({
    required this.customerPhones,
    required this.customerWhatsapp,
    required this.customerEmail,
    required this.customerFloor,
    required this.customerRoomNo,
  });
}
