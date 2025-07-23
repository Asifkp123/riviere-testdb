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
  DateTime? createdAt; // Changed to DateTime to match CREATED_AT (timestamp)
  String customerCategory;
  String customerId;
  String customerMessage;
  String customerName;
  String customerPhone;
  List<String> customerPhoneNumbers;
  double customerPrice;
  String customerStatus;
  String date;
  String deliveryDate;
  String deliveryDateMillies;
  String deliveryDay;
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

  // New variables added for missing database fields
  String? addedByCustomerCategory; // ADDED_BY_CUSTOMER_CATEGORY
  String? addedByCustomerName; // ADDED_BY_CUSTOMER_NAME
  double? addedByDateMillis; // ADDED_BY_DATE_MILLIS
  String? addedByRegion; // ADDED_BY_REGION
  String? addedByRouteNumber; // ADDED_BY_ROUTE_NUMBER
  String? buildingId; // BUILDING_ID
  String? buildingLocation; // BUILDING_LOCATION
  String? buildingLocationLowercase; // BUILDING_LOCATION_LOWERCASE
  String? buildingNameLowercase; // BUILDING_NAME_LOWERCASE
  String? customerCategoryLowercase; // CUSTOMER_CATEGORY_LOWERCASE
  String? customerNameLowercase; // CUSTOMER_NAME_LOWERCASE
  String? customerWhatsapp; // CUSTOMER_WHATSAP
  List<String>? customerWhatsappNumbers; // CUSTOMER_WHATSAPP_NUMBERS
  String? dndStatus; // DND_STATUS
  String? emailId; // EMAIL_ID
  String? emailIdLowercase; // EMAIL_ID_LOWERCASE
  Map<String, dynamic>? fiveGallonBottleDetails; // FIVE_GALLON_BOTTLE (map)
  String? landMark; // LAND_MARK
  String? landMarkLowercase; // LAND_MARK_LOWERCASE
  String? mainRoadLowercase; // MAIN_ROAD_LOWERCASE
  String? newConnectionAddedBy; // NEW_CONNECTION_ADDED_BY
  String? newConnectionAddedTo; // NEW_CONNECTION_ADDED_TO
  Map<String, dynamic>? orderedProducts; // ORDERED_PRODUCTS
  String? remarks; // REMARKS
  String? section; // SECTION
  String? streetNameLowercase; // STREET_NAME_LOWERCASE
  String? weeklyConsumption; // WEEKLY_CONSUMPTION
  String? complaintBrief; // COMPLAINT_BRIEF (for SERVICE_REQUEST, TICKET, OTHERCALL)
  String? complaintStatus; // COMPLAINT_STATUS (for TICKET)
  String? forwardedByName; // FORWARDED_BY_NAME
  String? mainIssue; // MAIN_ISSUE (for SERVICE_REQUEST, TICKET)
  String? mainIssueId; // MAIN_ISSUE_ID (for TICKET)
  String? role; // ROLE
  String? requestStatus; // REQUEST_STATUS (for SERVICE_REQUEST)
  String? serviceRequestId; // SERVICE_REQUEST_ID (for SERVICE_REQUEST)
  String? subDetailsIssue; // SUB_DETAILS_ISSUE (for TICKET)
  String? subIssue; // SUB_ISSUE (for TICKET)
  int? dsrBottles; // DSR_BOTTLES (for SHIFT_LOCATION)
  String? dsrInShift; // DSR_IN_SHIFT (for SHIFT_LOCATION)
  String? shiftedBuildingName; // SHIFTED_BUILDING_NAME (for SHIFT_LOCATION)
  String? shiftedBuildingNumber; // SHIFTED_BUILDING_NUMBER (for SHIFT_LOCATION)
  String? shiftedFloor; // SHIFTED_FLOOR (for SHIFT_LOCATION)
  String? shiftedLandMark; // SHIFTED_LAND_MARK (for SHIFT_LOCATION)
  String? shiftedRegion; // SHIFTED_REGION (for SHIFT_LOCATION)
  String? shiftedRoomNumber; // SHIFTED_ROOM_NUMBER (for SHIFT_LOCATION)
  String? shiftedRoute; // SHIFTED_ROUTE (for SHIFT_LOCATION)
  String? shiftedStatus; // SHIFTED_STATUS (for SHIFT_LOCATION)
  double? shiftedStreetLat; // SHIFTED_STREET_LAT (for SHIFT_LOCATION)
  double? shiftedStreetLong; // SHIFTED_STREET_LONG (for SHIFT_LOCATION)
  String? shiftedStreetName; // SHIFTED_STREET_NAME (for SHIFT_LOCATION)
  String? shiftingDate; // SHIFTING_DATE (for SHIFT_LOCATION)
  String? shiftingLocation; // SHIFTING_LOCATION (for SHIFT_LOCATION)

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
    this.shiftedRoomNumber,
    this.shiftedRoute,
    this.shiftedStatus,
    this.shiftedStreetLat,
    this.shiftedStreetLong,
    this.shiftedStreetName,
    this.shiftingDate,
    this.shiftingLocation,
  });

  factory CustomerCareTaskClass.fromJson(Map<String, dynamic> json) {
    return CustomerCareTaskClass(
      addedAdminType: json['ADDED_ADMIN_TYPE'] ?? '-',
      addedByName: json['ADDED_BY_NAME'] ?? '-',
      addedDate: json['ADDED_DATE']?.toString() ?? '-',
      assignedRoute: json['ASSIGNED_ROUTE'] ?? '-',
      assignedStaffId: List<String>.from(json['ASSIGNED_STAFF_ID'] ?? []),
      assignedTo: json['ASSIGNED_TO'] ?? '-',
      buildingName: json['BUILDING_NAME'] ?? '-',
      buildingNumber: json['BUILDING_NUMBER'] ?? '-',
      callType: json['CALL_TYPE'] ?? '-',
      createdAt: json['CREATED_AT'] != null
          ? DateTime.tryParse(json['CREATED_AT']) ?? DateTime.now()
          : null,
      customerCategory: json['CUSTOMER_CATEGORY'] ?? '-',
      customerId: json['CUSTOMER_ID'] ?? '-',
      customerMessage: json['CUSTOMER_MESSAGE'] ?? '-',
      customerName: json['CUSTOMER_NAME'] ?? '-',
      customerPhone: json['CUSTOMER_PHONE'] ?? '-',
      customerPhoneNumbers: List<String>.from(json['CUSTOMER_PHONE_NUMBERS'] ?? []),
      customerPrice: (json['CUSTOMER_PRICE'] is String
          ? double.tryParse(json['CUSTOMER_PRICE']) ?? 0.0
          : json['CUSTOMER_PRICE'] ?? 0.0)
          .toDouble(),
      customerStatus: json['CUSTOMER_STATUS'] ?? '-',
      date: json['DATE'] ?? '-',
      deliveryDate: json['DELIVERY_DATE'] ?? '-',
      deliveryDateMillies: json['DELIVERY_DATE_MILLIES']?.toString() ?? '-',
      deliveryDay: json['DELIVERY_DAY'] ?? '-',
      documentImage: json['DOCUMENT_IMAGE'] ?? '-',
      fiveGallonBottle: json['FIVE_GALLON_BOTTLE'] is int
          ? json['FIVE_GALLON_BOTTLE'] ?? 0
          : json['FIVE_GALLON_BOTTLE'] != null &&
          json['FIVE_GALLON_BOTTLE']['TOTAL_COUNT'] != null
          ? json['FIVE_GALLON_BOTTLE']['TOTAL_COUNT'] ?? 0
          : 0,
      floor: json['FLOOR'] ?? '-',
      forwardedById: json['FORWARDED_BY_ID'] ?? '-',
      grandTotal: (json['GRAND_TOTAL'] is String
          ? double.tryParse(json['GRAND_TOTAL']) ?? 0.0
          : json['GRAND_TOTAL'] ?? 0.0)
          .toDouble(),
      id: json['ID'] ?? '-',
      location: json['LOCATION'] ?? '-',
      mainRoad: json['MAIN_ROAD'] ?? '-',
      orderTime: json['ORDER_TIME']?.toString() ?? '-',
      paymentType: json['PAYMENT_TYPE'] ?? '-',
      phoneOrderDeliveryDate: json['PHONE_ORDER_DELIVERY_DATE']?.toString() ?? '-',
      phoneOrderId: json['PHONE_ORDER_ID'] ?? '-',
      phoneOrderStatus: json['PHONE_ORDER_STATUS'] ?? '-',
      products: json['PRODUCTS'] ?? {},
      productsIds: List<String>.from(json['PRODUCTS_IDS'] ?? []),
      region: json['REGION'] ?? '-',
      regionId: json['REGION_ID'] ?? '-',
      roomNumber: json['ROOM_NUMBER'] ?? '-',
      routeNumber: json['ROUTE_NUMBER'] ?? '-',
      searchableField: List<String>.from(json['SEARCHABLE_FIELD'] ?? []),
      streetName: json['STREET_NAME'] ?? '-',
      time: json['TIME'] ?? '-',
      urgentOrder: json['URGENT_ORDER']?.toString() ?? '-',
      viewedBy: json['VIEWED_BY']?.toString() ?? '-',
      addedByCustomerCategory: json['ADDED_BY_CUSTOMER_CATEGORY'] ?? '-',
      addedByCustomerName: json['ADDED_BY_CUSTOMER_NAME'] ?? '-',
      addedByDateMillis: (json['ADDED_BY_DATE_MILLIS'] is String
          ? double.tryParse(json['ADDED_BY_DATE_MILLIS']) ?? 0.0
          : json['ADDED_BY_DATE_MILLIS'] ?? 0.0)
          .toDouble(),
      addedByRegion: json['ADDED_BY_REGION'] ?? '-',
      addedByRouteNumber: json['ADDED_BY_ROUTE_NUMBER'] ?? '-',
      buildingId: json['BUILDING_ID'] ?? '-',
      buildingLocation: json['BUILDING_LOCATION'] ?? '-',
      buildingLocationLowercase: json['BUILDING_LOCATION_LOWERCASE'] ?? '-',
      buildingNameLowercase: json['BUILDING_NAME_LOWERCASE'] ?? '-',
      customerCategoryLowercase: json['CUSTOMER_CATEGORY_LOWERCASE'] ?? '-',
      customerNameLowercase: json['CUSTOMER_NAME_LOWERCASE'] ?? '-',
      customerWhatsapp: json['CUSTOMER_WHATSAP'] ?? '-',
      customerWhatsappNumbers: List<String>.from(json['CUSTOMER_WHATSAPP_NUMBERS'] ?? []),
      dndStatus: json['DND_STATUS'] ?? '-',
      emailId: json['EMAIL_ID'] ?? '-',
      emailIdLowercase: json['EMAIL_ID_LOWERCASE'] ?? '-',
      fiveGallonBottleDetails: json['FIVE_GALLON_BOTTLE'] is Map ? json['FIVE_GALLON_BOTTLE'] : null,
      landMark: json['LAND_MARK'] ?? '-',
      landMarkLowercase: json['LAND_MARK_LOWERCASE'] ?? '-',
      mainRoadLowercase: json['MAIN_ROAD_LOWERCASE'] ?? '-',
      newConnectionAddedBy: json['NEW_CONNECTION_ADDED_BY'] ?? '-',
      newConnectionAddedTo: json['NEW_CONNECTION_ADDED_TO'] ?? '-',
      orderedProducts: json['ORDERED_PRODUCTS'] ?? {},
      remarks: json['REMARKS'] ?? '-',
      section: json['SECTION'] ?? '-',
      streetNameLowercase: json['STREET_NAME_LOWERCASE'] ?? '-',
      weeklyConsumption: json['WEEKLY_CONSUMPTION']?.toString() ?? '-',
      complaintBrief: json['COMPLAINT_BRIEF'] ?? '-',
      complaintStatus: json['COMPLAINT_STATUS'] ?? '-',
      forwardedByName: json['FORWARDED_BY_NAME'] ?? '-',
      mainIssue: json['MAIN_ISSUE'] ?? '-',
      mainIssueId: json['MAIN_ISSUE_ID'] ?? '-',
      role: json['ROLE'] ?? '-',
      requestStatus: json['REQUEST_STATUS'] ?? '-',
      serviceRequestId: json['SERVICE_REQUEST_ID'] ?? '-',
      subDetailsIssue: json['SUB_DETAILS_ISSUE'] ?? '-',
      subIssue: json['SUB_ISSUE'] ?? '-',
      dsrBottles: json['DSR_BOTTLES'] ?? 0,
      dsrInShift: json['DSR_IN_SHIFT'] ?? '-',
      shiftedBuildingName: json['SHIFTED_BUILDING_NAME'] ?? '-',
      shiftedBuildingNumber: json['SHIFTED_BUILDING_NUMBER'] ?? '-',
      shiftedFloor: json['SHIFTED_FLOOR'] ?? '-',
      shiftedLandMark: json['SHIFTED_LAND_MARK'] ?? '-',
      shiftedRegion: json['SHIFTED_REGION'] ?? '-',
      shiftedRoomNumber: json['SHIFTED_ROOM_NUMBER'] ?? '-',
      shiftedRoute: json['SHIFTED_ROUTE'] ?? '-',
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
      shiftingDate: json['SHIFTING_DATE'] ?? '-',
      shiftingLocation: json['SHIFTING_LOCATION'] ?? '-',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ADDED_ADMIN_TYPE': addedAdminType,
      'ADDED_BY_NAME': addedByName,
      'ADDED_DATE': addedDate,
      'ASSIGNED_ROUTE': assignedRoute,
      'ASSIGNED_STAFF_ID': assignedStaffId,
      'ASSIGNED_TO': assignedTo,
      'BUILDING_NAME': buildingName,
      'BUILDING_NUMBER': buildingNumber,
      'CALL_TYPE': callType,
      'CREATED_AT': createdAt?.toIso8601String(),
      'CUSTOMER_CATEGORY': customerCategory,
      'CUSTOMER_ID': customerId,
      'CUSTOMER_MESSAGE': customerMessage,
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_PHONE': customerPhone,
      'CUSTOMER_PHONE_NUMBERS': customerPhoneNumbers,
      'CUSTOMER_PRICE': customerPrice,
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
      'SHIFTED_ROOM_NUMBER': shiftedRoomNumber,
      'SHIFTED_ROUTE': shiftedRoute,
      'SHIFTED_STATUS': shiftedStatus,
      'SHIFTED_STREET_LAT': shiftedStreetLat,
      'SHIFTED_STREET_LONG': shiftedStreetLong,
      'SHIFTED_STREET_NAME': shiftedStreetName,
      'SHIFTING_DATE': shiftingDate,
      'SHIFTING_LOCATION': shiftingLocation,
    };
  }
}
