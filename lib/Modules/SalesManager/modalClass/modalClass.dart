import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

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







class CustomerCareTaskClass {
  String addedAdminType;
  String addedByName;
  String addedDate;
  String assignedRoute;
  List<String> assignedStaffId;
  String assignedTo;
  String buildingName;
  String buildingNumber;
  String callType;
  DateTime? createdAt;
  String customerCategory;
  String customerId;
  String customerMessage;
  String customerName;
  String customerPhone;
  String? customerCode;
  List<String> customerPhoneNumbers;
  double customerPrice;
  String customerStatus;
  String date;
  String deliveryDate;
  String deliveryDateMillies;
  List<dynamic> deliveryDay;
  String documentImage;
  int fiveGallonBottle;
  String floor;
  String forwardedById;
  double grandTotal;
  String id;
  String location;
  String mainRoad;
  String orderTime;
  String paymentType;
  String phoneOrderDeliveryDate;
  String phoneOrderId;
  String phoneOrderStatus;
  Map<String, dynamic> products;
  List<String> productsIds;
  String region;
  String regionId;
  String roomNumber;
  String routeNumber;
  List<String> searchableField;
  String streetName;
  String time;
  String urgentOrder;
  String viewedBy;
  String? addedByCustomerCategory;
  String? addedByCustomerName;
  DateTime? addedByDate;
  double? addedByDateMillis;
  String? addedByRegion;
  String? addedByRouteNumber;
  String? buildingId;
  String? buildingLocation;
  String? buildingLocationLowercase;
  String? buildingNameLowercase;
  String? customerCategoryLowercase;
  String? customerNameLowercase;
  String? customerWhatsapp;
  List<String>? customerWhatsappNumbers;
  String? dndStatus;
  String? emailId;
  String? emailIdLowercase;
  Map<String, dynamic>? fiveGallonBottleDetails;
  String? landMark;
  String? landMarkLowercase;
  String? mainRoadLowercase;
  String? newConnectionAddedBy;
  String? newConnectionAddedTo;
  Map<String, dynamic>? orderedProducts;
  String? remarks;
  String? section;
  String? streetNameLowercase;
  String? weeklyConsumption;
  String? complaintBrief;
  String? complaintStatus;
  String? forwardedByName;
  String? mainIssue;
  String? mainIssueId;
  String? role;
  String? requestStatus;
  String? serviceRequestId;
  String? subDetailsIssue;
  String? subIssue;
  int? dsrBottles;
  String? dsrInShift;
  String? shiftedBuildingName;
  String? shiftedBuildingNumber;
  String? shiftedFloor;
  String? shiftedLandMark;
  String? shiftedRegion;
  String? shiftedRegionId;
  String? shiftedRoomNumber;
  String? shiftedRoute;
  String? shiftedRouteId;
  String? shiftedStatus;
  double? shiftedStreetLat;
  double? shiftedStreetLong;
  String? shiftedStreetName;
  String? shiftedLocation;
  String? shiftedMainRoad;
  String? shiftingDate;
  String? shiftingLocation;
  String? callTypeStatus;
  Uint8List? photo;

  List<String>? addedBy;
  String? addedById;
  int? bottleCount;
  String? bottleType;
  String? complaintDetails;
  String? complaintId;
  String? filledFiveGallonBottleId;
  double? latitude;
  double? longitude;
  String? approvedStatus;
  String? cancelRemark;
  Map<String, dynamic>? lostProducts;
  List<String>? agreementsIdArray;
  String? lostAgreementId;
  String? assignedExecutiveStaffName;
  String? acknowledgedBy;
  String? acknowledgedById;
  dynamic acknowledgedAt;
  String? acknowledgmentStatus;
  String? rejectionRemark;
  CustomerCareTaskClass({
    required this.addedAdminType,
    required this.addedByName,
    required this.addedDate,
    required this.assignedRoute,
    required this.assignedStaffId,
    required this.assignedTo,
    required this.buildingName,
    required this.buildingNumber,
    required this.callType,
    this.createdAt,
    required this.customerCategory,
    required this.customerId,
    required this.customerMessage,
    required this.customerName,
    required this.customerPhone,
    this.customerCode,
    required this.customerPhoneNumbers,
    required this.customerPrice,
    required this.customerStatus,
    required this.date,
    required this.deliveryDate,
    required this.deliveryDateMillies,
    required this.deliveryDay,
    required this.documentImage,
    required this.fiveGallonBottle,
    required this.floor,
    required this.forwardedById,
    required this.grandTotal,
    required this.id,
    required this.location,
    required this.mainRoad,
    required this.orderTime,
    required this.paymentType,
    required this.phoneOrderDeliveryDate,
    required this.phoneOrderId,
    required this.phoneOrderStatus,
    required this.products,
    required this.productsIds,
    required this.region,
    required this.regionId,
    required this.roomNumber,
    required this.routeNumber,
    required this.searchableField,
    required this.streetName,
    required this.time,
    required this.urgentOrder,
    required this.viewedBy,
    this.addedByCustomerCategory,
    this.addedByCustomerName,
    this.addedByDate,
    this.addedByDateMillis,
    this.addedByRegion,
    this.addedByRouteNumber,
    this.buildingId,
    this.buildingLocation,
    this.buildingLocationLowercase,
    this.buildingNameLowercase,
    this.customerCategoryLowercase,
    this.customerNameLowercase,
    this.customerWhatsapp,
    this.customerWhatsappNumbers,
    this.dndStatus,
    this.emailId,
    this.emailIdLowercase,
    this.fiveGallonBottleDetails,
    this.landMark,
    this.landMarkLowercase,
    this.mainRoadLowercase,
    this.newConnectionAddedBy,
    this.newConnectionAddedTo,
    this.orderedProducts,
    this.remarks,
    this.section,
    this.streetNameLowercase,
    this.weeklyConsumption,
    this.complaintBrief,
    this.complaintStatus,
    this.forwardedByName,
    this.mainIssue,
    this.mainIssueId,
    this.role,
    this.requestStatus,
    this.serviceRequestId,
    this.subDetailsIssue,
    this.subIssue,
    this.dsrBottles,
    this.dsrInShift,
    this.shiftedBuildingName,
    this.shiftedBuildingNumber,
    this.shiftedFloor,
    this.shiftedLandMark,
    this.shiftedRegion,
    this.shiftedRegionId,
    this.shiftedRoomNumber,
    this.shiftedRoute,
    this.shiftedRouteId,
    this.shiftedStatus,
    this.shiftedStreetLat,
    this.shiftedStreetLong,
    this.shiftedStreetName,
    this.shiftedLocation,
    this.shiftedMainRoad,
    this.shiftingDate,
    this.shiftingLocation,
    this.callTypeStatus,
    this.photo,

    this.addedBy,
    this.addedById,
    this.bottleCount,
    this.bottleType,
    this.complaintDetails,
    this.complaintId,
    this.filledFiveGallonBottleId,
    this.latitude,
    this.longitude,
    this.approvedStatus,
    this.cancelRemark,
    this.lostProducts,
    this.agreementsIdArray,
    this.lostAgreementId,
    this.assignedExecutiveStaffName,
    this.acknowledgedBy,
    this.acknowledgedById,
    this.acknowledgedAt,
    this.acknowledgmentStatus,
    this.rejectionRemark,
    this.calledStatus,
    this.attentingBy,
  });
  final String? calledStatus;
  final String? attentingBy;
  String get formattedDate {
    if ((date == '-' || date.isEmpty) && createdAt != null) {
      return DateFormat('dd/MM/yy').format(createdAt!);
    }
    try {
      DateTime? parsedDate;

      List<String> dateFormats = [
        'yyyy-MM-dd',
        'dd-MM-yyyy',
        'MM/dd/yyyy',
        'dd/MM/yyyy',
        'yyyy/MM/dd',
        'dd-MM-yy',
        'MM-dd-yyyy',
      ];

      for (String format in dateFormats) {
        try {
          parsedDate = DateFormat(format).parse(date);
          break;
        } catch (e) {
          continue;
        }
      }

      parsedDate ??= DateTime.tryParse(date);

      if (parsedDate != null) {
        return DateFormat('dd/MM/yy').format(parsedDate);
      }
    } catch (e) {
    }
    return date;
  }

  String get formattedDeliveryDate {
    if (deliveryDate == '-' || deliveryDate.isEmpty) return '-';
    try {
      final parsed = DateFormat('dd-MM-yyyy').parseStrict(deliveryDate);
      return DateFormat('dd/MM/yy').format(parsed);
    } catch (_) {
      final parsed = DateTime.tryParse(deliveryDate);
      if (parsed != null) return DateFormat('dd/MM/yy').format(parsed);
    }
    return deliveryDate;
  }

  String get formattedAddedByDate {
    if (addedByDate != null) {
      return DateFormat('dd/MM/yy').format(addedByDate!);
    }
    return '-';
  }

  String get formattedTime {
    if ((time == '-' || time.isEmpty) && createdAt != null) {
      return DateFormat('h:mm a').format(createdAt!);
    }
    try {
      DateTime? parsedTime;
      if (time.contains('-') || time.contains('/')) {
        parsedTime = DateTime.tryParse(time);
      } else {
        List<String> timeFormats = [
          'HH:mm',
          'hh:mm a',
          'H:mm',
          'h:mm a',
          'HH:mm:ss',
          'hh:mm:ss a',
        ];

        for (String format in timeFormats) {
          try {
            parsedTime = DateFormat(format).parse(time);
            break;
          } catch (e) {
            continue;
          }
        }
        if (parsedTime == null) {
          int? timeInt = int.tryParse(time);
          if (timeInt != null) {
            // Assume it's milliseconds if large number, otherwise seconds
            if (timeInt > 10000000000) {
              parsedTime = DateTime.fromMillisecondsSinceEpoch(timeInt);
            } else {
              parsedTime = DateTime.fromMillisecondsSinceEpoch(timeInt * 1000);
            }
          }
        }
      }

      if (parsedTime != null) {
        return DateFormat('h:mm a').format(parsedTime);
      }
    } catch (e) {
    }
    return time;
  }
  String get formattedDateTime {
    return '$formattedDate $formattedTime';
  }


  factory CustomerCareTaskClass.fromJson(Map<String, dynamic> json) {

    Uint8List? imageBytes;
    if (json['image'] != null) {
      try {
        if (json['image'] is Blob) {
          imageBytes = (json['image'] as Blob).bytes as Uint8List?;
        }
      } catch (e) {
        print("Error handling image data: $e");
      }
    }


    List<String>? docIdArray;
    String? lostDocId;

    if (json['DOC_ID'] is List && (json['DOC_ID'] as List).isNotEmpty) {
      docIdArray = List<String>.from(json['DOC_ID']);


      lostDocId = docIdArray.firstWhere(
            (id) => id.toString().startsWith('Lt'),
        orElse: () => docIdArray!.first,
      );
    }

    String dateVal = '-';
    if (json['DATE'] != null) {
      if (json['DATE'] is Timestamp) {
        dateVal = DateFormat('yyyy-MM-dd').format((json['DATE'] as Timestamp).toDate());
      } else {
        dateVal = json['DATE'].toString();
      }
    }

    String timeVal = '-';
    if (json['TIME'] != null) {
      if (json['TIME'] is Timestamp) {
        timeVal = DateFormat('HH:mm:ss').format((json['TIME'] as Timestamp).toDate());
      } else {
        timeVal = json['TIME'].toString();
      }
    }

    return CustomerCareTaskClass(
      cancelRemark: (json['REQUEST_REMARK'] != null && json['REQUEST_REMARK'].toString().trim().isNotEmpty && json['REQUEST_REMARK'] != '-')
          ? json['REQUEST_REMARK'].toString()
          : (json['CANCELLED_REMARKS'] != null && json['CANCELLED_REMARKS'].toString().trim().isNotEmpty && json['CANCELLED_REMARKS'] != '-')
              ? json['CANCELLED_REMARKS'].toString()
              : (json['REMARK'] != null && json['REMARK'].toString().trim().isNotEmpty && json['REMARK'] != '-')
                  ? json['REMARK'].toString()
                  : (json['REMARKS'] != null && json['REMARKS'].toString().trim().isNotEmpty && json['REMARKS'] != '-')
                      ? json['REMARKS'].toString()
                      : '-',
      addedAdminType: json['ADDED_ADMIN_TYPE'] ?? '-',
      addedByName: json['ADDED_BY_NAME'] ?? '-',
      addedDate: json['ADDED_DATE']?.toString() ?? '-',
      assignedRoute: json['ASSIGNED_ROUTE'] ?? '-',
      assignedStaffId: List<String>.from(json['ASSIGNED_STAFF_ID'] ?? []),
      assignedTo: json['ASSIGNED_TO'] ?? '-',
      buildingName: json['BUILDING_NAME'] ?? '-',
      buildingNumber: json['BUILDING_NUMBER'] ?? '-',
      callType: json['CALL_TYPE'] ?? '-',
      createdAt: json['CREATED_AT'] is Timestamp
          ? (json['CREATED_AT'] as Timestamp).toDate()
          : json['CREATED_AT'] is String
          ? DateTime.tryParse(json['CREATED_AT']) ?? DateTime.now()
          : DateTime.now(),
      customerCategory: json['CUSTOMER_CATEGORY'] ?? '-',
      customerId: json['CUSTOMER_ID'] ?? '-',
      customerMessage: json['CUSTOMER_MESSAGE'] ?? '-',
      customerName: json['CUSTOMER_NAME'] ?? '-',
      customerPhone: json['CUSTOMER_PHONE'] ?? '-',
      customerCode: () {
        final code = (json['CUSTOMER_CODE'] ??
                json['CUSTOMER_NUMBER'] ??
                json['CUST_CODE'] ??
                json['customerCode'] ??
                json['CUSTOMER_CODE_LEGACY'] ??
                '')
            .toString()
            .trim();
        return (code.isEmpty || code == 'null' || code == '-') ? null : code;
      }(),
      customerPhoneNumbers: List<String>.from(json['CUSTOMER_PHONE_NUMBERS'] ?? []),
      customerPrice: (json['CUSTOMER_PRICE'] is String
          ? double.tryParse(json['CUSTOMER_PRICE']) ?? 0.0
          : json['CUSTOMER_PRICE'] ?? 0.0)
          .toDouble(),
      customerStatus: json['CUSTOMER_STATUS'] ?? '-',
      date: dateVal,
      deliveryDate: (json['DELIVARY_DATE'] ?? json['DELIVERY_DATE'])?.toString() ?? '-',
      deliveryDateMillies: json['DELIVERY_DATE_MILLIES']?.toString() ?? '-',
      deliveryDay: json['DELIVERY_DAY'] is List ? json['DELIVERY_DAY'] : (json['DELIVERY_DAY'] is String ? json['DELIVERY_DAY'].toString().split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList() : []),
      documentImage: json['DOCUMENT_IMAGE'] ?? '-',
      fiveGallonBottle: json['FIVE_GALLON_BOTTLE'] is int
          ? json['FIVE_GALLON_BOTTLE'] ?? 0
          : json['FIVE_GALLON_BOTTLE'] != null &&
          json['FIVE_GALLON_BOTTLE']['TOTAL_COUNT'] != null
          ? json['FIVE_GALLON_BOTTLE']['TOTAL_COUNT'] ?? 0
          : 0,
      floor: json['FLOOR']?.toString() ?? '-',
      forwardedById: json['FORWARDED_BY_ID']?.toString() ?? '-',
      grandTotal: (json['GRAND_TOTAL'] is String
          ? double.tryParse(json['GRAND_TOTAL']) ?? 0.0
          : json['GRAND_TOTAL'] ?? 0.0)
          .toDouble(),
      // id: json['DOC_ID'] ?? '-',
      id: json['DOC_ID'] is List
          ? (json['DOC_ID'].isNotEmpty ? json['DOC_ID'][0].toString() : '-')
          : json['DOC_ID']?.toString() ?? '-',
      location: json['LOCATION'] ?? '-',
      mainRoad: json['MAIN_ROAD'] ?? '-',
      orderTime: json['ORDER_TIME']?.toString() ?? '-',
      paymentType: json['PAYMENT_TYPE'] ?? '-',
      phoneOrderDeliveryDate: json['PHONE_ORDER_DELIVERY_DATE']?.toString() ?? '-',
      phoneOrderId: json['PHONE_ORDER_ID'] ?? '-',
      phoneOrderStatus: json['PHONE_ORDER_STATUS'] ?? '-',
      products: Map<String, dynamic>.from(json['PRODUCTS'] ?? {}),
      productsIds: List<String>.from(json['PRODUCTS_IDS'] ?? []),
      region: json['REGION'] ?? '-',
      regionId: json['REGION_ID']?.toString() ?? '-',
      roomNumber: json['ROOM_NUMBER']?.toString() ?? '-',
      routeNumber: json['ROUTE_NUMBER']?.toString() ?? '-',
      searchableField: List<String>.from(json['SEARCHABLE_FIELD'] ?? []),
      streetName: json['STREET_NAME'] ?? '-',
      time: timeVal,
      urgentOrder: json['URGENT_ORDER']?.toString() ?? '-',
      viewedBy: json['VIEWED_BY']?.toString() ?? '-',
      addedByCustomerCategory: json['ADDED_BY_CUSTOMER_CATEGORY'] ?? '-',
      addedByCustomerName: json['ADDED_BY_CUSTOMER_NAME'] ?? '-',
      addedByDate: json['ADDED_BY_DATE'] is Timestamp
          ? (json['ADDED_BY_DATE'] as Timestamp).toDate()
          : json['ADDED_BY_DATE'] is String
              ? DateTime.tryParse(json['ADDED_BY_DATE'])
              : null,
      addedByDateMillis: (json['ADDED_BY_DATE_MILLIS'] is String
          ? double.tryParse(json['ADDED_BY_DATE_MILLIS']) ?? 0.0
          : json['ADDED_BY_DATE_MILLIS'] ?? 0.0)
          .toDouble(),
      addedByRegion: json['ADDED_BY_REGION'] ?? '-',
      addedByRouteNumber: json['ADDED_BY_ROUTE_NUMBER']?.toString() ?? '-',
      buildingId: json['BUILDING_ID']?.toString() ?? '-',
      buildingLocation: json['BUILDING_LOCATION'] ?? '-',
      buildingLocationLowercase: json['BUILDING_LOCATION_LOWERCASE'] ?? '-',
      buildingNameLowercase: json['BUILDING_NAME_LOWERCASE'] ?? '-',
      customerCategoryLowercase: json['CUSTOMER_CATEGORY_LOWERCASE'] ?? '-',
      customerNameLowercase: json['CUSTOMER_NAME_LOWERCASE'] ?? '-',
      customerWhatsapp: json['CUSTOMER_WHATSAP']?.toString() ?? '-',
      customerWhatsappNumbers: List<String>.from(json['CUSTOMER_WHATSAPP_NUMBERS'] ?? []),
      dndStatus: json['DND_STATUS']?.toString() ?? '-',
      emailId: json['EMAIL_ID'] ?? '-',
      emailIdLowercase: json['EMAIL_ID_LOWERCASE'] ?? '-',
      fiveGallonBottleDetails: json['FIVE_GALLON_BOTTLE'] is Map ? Map<String, dynamic>.from(json['FIVE_GALLON_BOTTLE']) : null,
      landMark: json['LAND_MARK']?.toString() ?? '-',
      landMarkLowercase: json['LAND_MARK_LOWERCASE']?.toString() ?? '-',
      mainRoadLowercase: json['MAIN_ROAD_LOWERCASE'] ?? '-',
      newConnectionAddedBy: json['NEW_CONNECTION_ADDED_BY']?.toString() ?? '-',
      newConnectionAddedTo: json['NEW_CONNECTION_ADDED_TO']?.toString() ?? '-',
      orderedProducts: json['ORDERED_PRODUCTS'] is Map ? Map<String, dynamic>.from(json['ORDERED_PRODUCTS']) : null,
      remarks: (json['REMARKS'] != null && json['REMARKS'].toString().trim().isNotEmpty && json['REMARKS'] != '-')
          ? json['REMARKS'].toString()
          : (json['REMARK'] != null && json['REMARK'].toString().trim().isNotEmpty && json['REMARK'] != '-')
              ? json['REMARK'].toString()
              : (json['REQUEST_REMARK'] != null && json['REQUEST_REMARK'].toString().trim().isNotEmpty && json['REQUEST_REMARK'] != '-')
                  ? json['REQUEST_REMARK'].toString()
                  : (json['CANCELLED_REMARKS'] != null && json['CANCELLED_REMARKS'].toString().trim().isNotEmpty && json['CANCELLED_REMARKS'] != '-')
                      ? json['CANCELLED_REMARKS'].toString()
                      : '-',
      section: json['SECTION'] ?? '-',
      streetNameLowercase: json['STREET_NAME_LOWERCASE'] ?? '-',
      weeklyConsumption: json['WEEKLY_CONSUMPTION']?.toString() ?? '-',
      complaintBrief: json['COMPLAINT_BRIEF'] ?? '-',
      complaintStatus: json['COMPLAINT_STATUS'] ?? '-',
      forwardedByName: json['FORWARDED_BY_NAME'] ?? '-',
      mainIssue: json['MAIN_ISSUE'] ?? '-',
      mainIssueId: json['MAIN_ISSUE_ID']?.toString() ?? '-',
      role: json['ROLE'] ?? '-',
      requestStatus: json['REQUEST_STATUS'] ?? '-',
      serviceRequestId: json['SERVICE_REQUEST_ID']?.toString() ?? '-',
      subDetailsIssue: json['SUB_DETAILS_ISSUE'] ?? '-',
      subIssue: json['SUB_ISSUE'] ?? '-',
      dsrBottles: json['DSR_BOTTLES'] is int ? json['DSR_BOTTLES'] ?? 0 : 0,
      dsrInShift: json['DSR_IN_SHIFT']?.toString() ?? '-',
      shiftedBuildingName: json['SHIFTED_BUILDING_NAME'] ?? '-',
      shiftedBuildingNumber: json['SHIFTED_BUILDING_NUMBER']?.toString() ?? '-',
      shiftedFloor: json['SHIFTED_FLOOR']?.toString() ?? '-',
      shiftedLandMark: json['SHIFTED_LAND_MARK'] ?? '-',
      shiftedRegion: json['SHIFTED_REGION'] ?? '-',
      shiftedRegionId: json['SHIFTED_REGION_ID']?.toString(),
      shiftedRoomNumber: json['SHIFTED_ROOM_NUMBER']?.toString() ?? '-',
      shiftedRoute: json['SHIFTED_ROUTE']?.toString() ?? '-',
      shiftedRouteId: json['SHIFTED_ROUTE_ID']?.toString(),
      shiftedStatus: json['SHIFTED_STATUS'] ?? '-',
      shiftedStreetLat: (json['SHIFTED_STREET_LAT'] is String
          ? double.tryParse(json['SHIFTED_STREET_LAT']) ?? 0.0
          : json['SHIFTED_STREET_LAT'] ?? 0.0)
          .toDouble(),
      shiftedStreetLong: (json['SHIFTED_STREET_LONG'] is String
          ? double.tryParse(json['SHIFTED_STREET_LONG']) ?? 0.0
          : json['SHIFTED_STREET_LONG'] ?? 0.0)
          .toDouble(),
      shiftedStreetName: json['SHIFTED_STREET_NAME'] ?? '-',
      shiftedLocation: json['SHIFTED_LOCATION']?.toString(),
      shiftedMainRoad: json['SHIFTED_MAIN_ROAD']?.toString(),
      shiftingDate: json['SHIFTING_DATE']?.toString() ?? '-',
      shiftingLocation: json['SHIFTING_LOCATION'] ?? '-',
      callTypeStatus: json['CALL_TYPE_STATUS'] ?? '-',
      photo: imageBytes,

      addedBy: json['ADDED_BY'] is List
          ? List<String>.from(json['ADDED_BY'])
          : json['ADDED_BY'] != null
          ? [json['ADDED_BY'].toString()]
          : [],
      addedById: json['ADDED_BY_ID']?.toString() ?? '-',
      bottleCount: (json['BOTTLE_COUNT'] is int && json['BOTTLE_COUNT'] > 0)
          ? json['BOTTLE_COUNT']
          : (int.tryParse(json['BOTTLE_COUNT']?.toString() ?? '0') ?? 0) > 0
              ? int.tryParse(json['BOTTLE_COUNT']?.toString() ?? '0')
              : (int.tryParse(json['REPLACEMENT_BOTTLE_COUNT']?.toString() ?? '0') ?? 0),
      bottleType: json['BOTTLE_TYPE'] ?? '-',
      complaintDetails: json['COMPLAINT_DETAILS'] ?? '-',
      complaintId: json['COMPLAINT_ID']?.toString() ?? '-',
      filledFiveGallonBottleId: json['FILLED_FIVE_GALLON_BOTTLE_ID']?.toString() ?? '-',
      latitude: (json['LATITUDE'] is String
          ? double.tryParse(json['LATITUDE']) ?? 0.0
          : json['LATITUDE'] ?? 0.0)
          .toDouble(),
      longitude: (json['LONGITUDE'] is String
          ? double.tryParse(json['LONGITUDE']) ?? 0.0
          : json['LONGITUDE'] ?? 0.0)
          .toDouble(),
      approvedStatus: json['APPROVED_STATUS'] ?? '-',
      lostProducts: json['LOST_PRODUCTS'] is Map
          ? Map<String, dynamic>.from(json['LOST_PRODUCTS'])
          : null,
      agreementsIdArray: docIdArray,
      lostAgreementId: lostDocId,
      assignedExecutiveStaffName: json['ASSIGNED_EXECUTIVE_STAFF_NAME']?.toString() ?? '-',
      acknowledgedBy: json['ACKNOWLEDGED_BY']?.toString() ?? '-',
      acknowledgedById: json['ACKNOWLEDGED_BY_ID']?.toString() ?? '-',
      acknowledgedAt: json['ACKNOWLEDGED_AT'],
      acknowledgmentStatus: json['ACKNOWLEDGMENT_STATUS']?.toString() ?? '-',
      rejectionRemark: () {
        for (var key in [
          'REJECTION_REMARK',
          'REJECTED_REASON',
          'REJECTION_REASON',
          'REASON',
          'CANCELLED_REASON',
          'CANCELLATION_REASON',
          'CANCEL_REMARK',
          'REMARKS',
        ]) {
          final val = json[key]?.toString().trim();
          if (val != null && val.isNotEmpty && val != '-' && val != 'null') {
            return val;
          }
        }
        return '-';
      }(),
      calledStatus: json['CALLED_STATUS']?.toString(),
      attentingBy: json['ATTENDED_BY']?.toString() ?? json['ATTENTING_BY']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'CALLED_STATUS': calledStatus,
      'ATTENDED_BY': attentingBy,
      "REQUEST_REMARK":cancelRemark,
      'ADDED_ADMIN_TYPE': addedAdminType,
      'ADDED_BY_NAME': addedByName,
      'ADDED_DATE': addedDate,
      'ASSIGNED_ROUTE': assignedRoute,
      'ASSIGNED_STAFF_ID': assignedStaffId,
      'ASSIGNED_TO': assignedTo,
      'BUILDING_NAME': buildingName,
      'BUILDING_NUMBER': buildingNumber,
      'CALL_TYPE': callType,
      'CREATED_AT': createdAt != null ? Timestamp.fromDate(createdAt!) : null,
      'CUSTOMER_CATEGORY': customerCategory,
      'CUSTOMER_ID': customerId,
      'CUSTOMER_CODE': customerCode,
      'CUSTOMER_MESSAGE': customerMessage,
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_PHONE': customerPhone,
      'CUSTOMER_PHONE_NUMBERS': customerPhoneNumbers,
      'CUSTOMER_PRICE': customerPrice,
      'ACKNOWLEDGED_BY': acknowledgedBy,
      'ACKNOWLEDGED_BY_ID': acknowledgedById,
      'ACKNOWLEDGED_AT': acknowledgedAt,
      'ACKNOWLEDGMENT_STATUS': acknowledgmentStatus,
      'CUSTOMER_STATUS': customerStatus,
      'DATE': date,
      'DELIVERY_DATE': deliveryDate,
      'DELIVERY_DATE_MILLIES': deliveryDateMillies,
      'DELIVERY_DAY': deliveryDay,
      'DOCUMENT_IMAGE': documentImage,
      'FIVE_GALLON_BOTTLE': fiveGallonBottle,
      'FLOOR': floor,
      'FORWARDED_BY_ID': forwardedById,
      'GRAND_TOTAL': grandTotal,
      'ID': id,
      'LOCATION': location,
      'MAIN_ROAD': mainRoad,
      'ORDER_TIME': orderTime,
      'PAYMENT_TYPE': paymentType,
      'PHONE_ORDER_DELIVERY_DATE': phoneOrderDeliveryDate,
      'PHONE_ORDER_ID': phoneOrderId,
      'PHONE_ORDER_STATUS': phoneOrderStatus,
      'PRODUCTS': products,
      'PRODUCTS_IDS': productsIds,
      'REGION': region,
      'REGION_ID': regionId,
      'ROOM_NUMBER': roomNumber,
      'ROUTE_NUMBER': routeNumber,
      'SEARCHABLE_FIELD': searchableField,
      'STREET_NAME': streetName,
      'TIME': time,
      'URGENT_ORDER': urgentOrder,
      'VIEWED_BY': viewedBy,
      'ADDED_BY_CUSTOMER_CATEGORY': addedByCustomerCategory,
      'ADDED_BY_CUSTOMER_NAME': addedByCustomerName,
      'ADDED_BY_DATE_MILLIS': addedByDateMillis,
      'ADDED_BY_REGION': addedByRegion,
      'ADDED_BY_ROUTE_NUMBER': addedByRouteNumber,
      'BUILDING_ID': buildingId,
      'BUILDING_LOCATION': buildingLocation,
      'BUILDING_LOCATION_LOWERCASE': buildingLocationLowercase,
      'BUILDING_NAME_LOWERCASE': buildingNameLowercase,
      'CUSTOMER_CATEGORY_LOWERCASE': customerCategoryLowercase,
      'CUSTOMER_NAME_LOWERCASE': customerNameLowercase,
      'CUSTOMER_WHATSAP': customerWhatsapp,
      'CUSTOMER_WHATSAPP_NUMBERS': customerWhatsappNumbers,
      'DND_STATUS': dndStatus,
      'EMAIL_ID': emailId,
      'EMAIL_ID_LOWERCASE': emailIdLowercase,
      'FIVE_GALLON_BOTTLE': fiveGallonBottleDetails,
      'LAND_MARK': landMark,
      'LAND_MARK_LOWERCASE': landMarkLowercase,
      'MAIN_ROAD_LOWERCASE': mainRoadLowercase,
      'NEW_CONNECTION_ADDED_BY': newConnectionAddedBy,
      'NEW_CONNECTION_ADDED_TO': newConnectionAddedTo,
      'ORDERED_PRODUCTS': orderedProducts,
      'REMARKS': remarks,
      'SECTION': section,
      'STREET_NAME_LOWERCASE': streetNameLowercase,
      'WEEKLY_CONSUMPTION': weeklyConsumption,
      'COMPLAINT_BRIEF': complaintBrief,
      'COMPLAINT_STATUS': complaintStatus,
      'FORWARDED_BY_NAME': forwardedByName,
      'MAIN_ISSUE': mainIssue,
      'MAIN_ISSUE_ID': mainIssueId,
      'ROLE': role,
      'REQUEST_STATUS': requestStatus,
      'SERVICE_REQUEST_ID': serviceRequestId,
      'SUB_DETAILS_ISSUE': subDetailsIssue,
      'SUB_ISSUE': subIssue,
      'DSR_BOTTLES': dsrBottles,
      'DSR_IN_SHIFT': dsrInShift,
      'SHIFTED_BUILDING_NAME': shiftedBuildingName,
      'SHIFTED_BUILDING_NUMBER': shiftedBuildingNumber,
      'SHIFTED_FLOOR': shiftedFloor,
      'SHIFTED_LAND_MARK': shiftedLandMark,
      'SHIFTED_REGION': shiftedRegion,
      'SHIFTED_REGION_ID': shiftedRegionId,
      'SHIFTED_ROOM_NUMBER': shiftedRoomNumber,
      'SHIFTED_ROUTE': shiftedRoute,
      'SHIFTED_ROUTE_ID': shiftedRouteId,
      'SHIFTED_STATUS': shiftedStatus,
      'SHIFTED_STREET_LAT': shiftedStreetLat,
      'SHIFTED_STREET_LONG': shiftedStreetLong,
      'SHIFTED_STREET_NAME': shiftedStreetName,
      'SHIFTED_LOCATION': shiftedLocation,
      'SHIFTED_MAIN_ROAD': shiftedMainRoad,
      'SHIFTING_DATE': shiftingDate,
      'SHIFTING_LOCATION': shiftingLocation,
      'image':photo,

      'ADDED_BY': addedBy,
      'ADDED_BY_ID': addedById,
      'BOTTLE_COUNT': bottleCount,
      'BOTTLE_TYPE': bottleType,
      'COMPLAINT_DETAILS': complaintDetails,
      'COMPLAINT_ID': complaintId,
      'FILLED_FIVE_GALLON_BOTTLE_ID': filledFiveGallonBottleId,
      'APPROVED_STATUS': approvedStatus,
      'LOST_PRODUCTS': lostProducts,
      'AGREEMENTS_ID': agreementsIdArray,
      'AGREEMENT_ID': lostAgreementId,
      'ASSIGNED_EXECUTIVE_STAFF_NAME': assignedExecutiveStaffName,
      'REJECTION_REMARK': rejectionRemark,

    };
  }
}



class RouteModelTask {
  final String routeId;
  final String routeName;
  final String routeNo;
  final String regionId;
  final String regionName;
  final String addedBy;
  final DateTime addedDate;

  RouteModelTask({
    required this.routeId,
    required this.routeName,
    required this.routeNo,
    required this.regionId,
    required this.regionName,
    required this.addedBy,
    required this.addedDate,
  });

  factory RouteModelTask.fromJson(Map<String, dynamic> json) {
    return RouteModelTask(
      routeId: json['ROUTE_ID'] ?? '',
      routeName: json['ROUTE_NAME'] ?? '',
      routeNo: json['ROUTE_NO'] ?? '',
      regionId: json['REGION_ID'] ?? '',
      regionName: json['REGION_NAME'] ?? '',
      addedBy: json['ADDED_BY'] ?? '',
      addedDate: json['ADDED_DATE']?.toDate() ?? DateTime.now(),
    );
  }
}

class ExecutiveModelTask {
  final String userName;
  final String userPhone;
  final String userId;
  final String regionId;
  final String regionName;

  ExecutiveModelTask({
    required this.userName,
    required this.userPhone,
    required this.userId,
    required this.regionId,
    required this.regionName,
  });

  factory ExecutiveModelTask.fromJson(Map<String, dynamic> json) {
    return ExecutiveModelTask(
      userName: json['STAFF_NAME'] ?? '',
      userPhone: json['STAFF_PHONE_NUMBER'] ?? '',
      userId: json['STAFF_ID'] ?? '',
      regionId: json['STAFF_REGION_ID'] ?? '',
      regionName: json['REGION_NAME'] ?? '',
    );
  }
}

class CheckBoxModel {
  final String title;
  final bool value;

  CheckBoxModel({required this.title, required this.value});

  CheckBoxModel copyWith({String? title, bool? value}) {
    return CheckBoxModel(
      title: title ?? this.title,
      value: value ?? this.value,
    );
  }
}
