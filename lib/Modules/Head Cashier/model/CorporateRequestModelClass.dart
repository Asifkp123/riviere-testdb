import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerEnquiry {
  String addedAdminType;
  DateTime addedByDate;
  int addedByDateMillis;
  String addedById;
  String addedByName;
  String addedByPhone;
  DateTime addedDate;
  String authorityName;
  String buildingId;
  String buildingLocation;
  String buildingName;
  String buildingNameSearch;
  String buildingNumber;
  String creditLimit;
  num currentPrize;
  String currentSupplier;
  num currentWeeklyConsumption;
  String customerBachelor;
  String customerCategory;
  String customerExistingCustomer;
  String customerId;
  String customerName;
  String customerPhone;
  List<String> customerPhoneNumbers;
  num customerPrice;
  List<String> deliveryDay;
  String designation;
  String dndStatus;
  String emailId;
  DateTime enquiryDate;
  String enquiryId;
  String enquiryStatus;
  String floor;
  List<FollowupHistory> followupHistory;
  String landMark;
  double latitude;
  String location;
  double longitude;
  String mainRoad;
  String nameSearch;
  String paymentMode;
  String paymentTerm;
  String region;
  String regionId;
  String remarks;
  num requiredBottles;
  String roomNumber;
  String routeNumber;
  String staffPhone;
  String streetName;
  String vacationStatus;
  String whatsappNumber;

  CustomerEnquiry({
    required this.addedAdminType,
    required this.addedByDate,
    required this.addedByDateMillis,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedDate,
    required this.authorityName,
    required this.buildingId,
    required this.buildingLocation,
    required this.buildingName,
    required this.buildingNameSearch,
    required this.buildingNumber,
    required this.creditLimit,
    required this.currentPrize,
    required this.currentSupplier,
    required this.currentWeeklyConsumption,
    required this.customerBachelor,
    required this.customerCategory,
    required this.customerExistingCustomer,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerPhoneNumbers,
    required this.customerPrice,
    required this.deliveryDay,
    required this.designation,
    required this.dndStatus,
    required this.emailId,
    required this.enquiryDate,
    required this.enquiryId,
    required this.enquiryStatus,
    required this.floor,
    required this.followupHistory,
    required this.landMark,
    required this.latitude,
    required this.location,
    required this.longitude,
    required this.mainRoad,
    required this.nameSearch,
    required this.paymentMode,
    required this.paymentTerm,
    required this.region,
    required this.regionId,
    required this.remarks,
    required this.requiredBottles,
    required this.roomNumber,
    required this.routeNumber,
    required this.staffPhone,
    required this.streetName,
    required this.vacationStatus,
    required this.whatsappNumber,
  });

  factory CustomerEnquiry.fromMap(Map<String, dynamic> map) {
    return CustomerEnquiry(
      addedAdminType: map['ADDED_ADMIN_TYPE'] ?? '',
      addedByDate: map['ADDED_BY_DATE'] != null
          ? (map['ADDED_BY_DATE'] is Timestamp
              ? (map['ADDED_BY_DATE'] as Timestamp).toDate()
              : DateTime.tryParse(map['ADDED_BY_DATE'].toString()) ?? DateTime.now())
          : DateTime.now(),
      addedByDateMillis: map['ADDED_BY_DATE_MILLIS'] ?? 0,
      addedById: map['ADDED_BY_ID'] ?? '',
      addedByName: map['ADDED_BY_NAME'] ?? '',
      addedByPhone: map['ADDED_BY_PHONE'] ?? '',
      addedDate: map['ADDED_DATE'] != null
          ? (map['ADDED_DATE'] is Timestamp
              ? (map['ADDED_DATE'] as Timestamp).toDate()
              : DateTime.tryParse(map['ADDED_DATE'].toString()) ?? DateTime.now())
          : DateTime.now(),
      authorityName: map['AUTHORITY_NAME'] ?? '',
      buildingId: map['BUILDING_ID'] ?? '',
      buildingLocation: map['BUILDING_LOCATION'] ?? '',
      buildingName: map['BUILDING_NAME'] ?? '',
      buildingNameSearch: map['BUILDING_NAME_SEARCH'] ?? '',
      buildingNumber: map['BUILDING_NUMBER'] ?? '',
      creditLimit: map['CREDIT_LIMIT'] ?? '',
      currentPrize: map['CURRENT_PRIZE'] ?? 0,
      currentSupplier: map['CURRENT_SUPPLIER'] ?? '',
      currentWeeklyConsumption: map['CURRENT_WEEKLY_CONSUMPTION'] ?? 0,
      customerBachelor: map['CUSTOMER_BACHELOR'] ?? '',
      customerCategory: map['CUSTOMER_CATEGORY'] ?? '',
      customerExistingCustomer: map['CUSTOMER_EXISTING_CUSTOMER'] ?? '',
      customerId: map['CUSTOMER_ID'] ?? '',
      customerName: map['CUSTOMER_NAME'] ?? 'N/A',
      customerPhone: map['CUSTOMER_PHONE'] ?? '',
      customerPhoneNumbers: List<String>.from(map['CUSTOMER_PHONE_NUMBERS'] ?? []),
      customerPrice: map['CUSTOMER_PRICE'] ?? 0,
      deliveryDay: map['DELIVERY_DAY'] is List
          ? List<String>.from(map['DELIVERY_DAY'])
          : map['DELIVERY_DAY'] != null && map['DELIVERY_DAY'].toString().isNotEmpty
          ? [map['DELIVERY_DAY'].toString()]
          : [],
      designation: map['DESIGNATION'] ?? '',
      dndStatus: map['DND_STATUS'] ?? '',
      emailId: map['EMAIL_ID'] ?? '',
      enquiryDate: map['ENQUIRY_DATE'] != null
          ? (map['ENQUIRY_DATE'] is Timestamp
              ? (map['ENQUIRY_DATE'] as Timestamp).toDate()
              : DateTime.tryParse(map['ENQUIRY_DATE'].toString()) ?? DateTime.now())
          : DateTime.now(),
      enquiryId: map['ENQUIRY_ID'] ?? '',
      enquiryStatus: map['ENQUIRY_STATUS'] ?? '',
      floor: map['FLOOR'] ?? '',
      followupHistory: (map['FOLLOWUP_HISTORY'] as List<dynamic>? ?? [])
          .map((e) => FollowupHistory.fromMap(Map<String, dynamic>.from(e)))
          .toList(),
      landMark: map['LAND_MARK'] ?? '',
      latitude: (map['LATITUDE'] ?? 0).toDouble(),
      location: map['LOCATION'] ?? '',
      longitude: (map['LONGITUDE'] ?? 0).toDouble(),
      mainRoad: map['MAIN_ROAD'] ?? '',
      nameSearch: map['NAME_SEARCH'] ?? '',
      paymentMode: map['PAYMENT_MODE'] ?? '',
      paymentTerm: map['PAYMENT_TERM'] ?? '',
      region: map['REGION'] ?? '',
      regionId: map['REGION_ID'] ?? '',
      remarks: map['REMARKS'] ?? '',
      requiredBottles: map['REQUIRED_BOTTLES'] ?? 0,
      roomNumber: map['ROOM_NUMBER'] ?? '',
      routeNumber: map['ROUTE_NUMBER'] ?? '',
      staffPhone: map['STAFF_PHONE'] ?? '',
      streetName: map['STREET_NAME'] ?? '',
      vacationStatus: map['VACATION_STATUS'] ?? '',
      whatsappNumber: map['WHATSAPP_NUMBER'] ?? '',
    );
  }
}

class FollowupHistory {
  DateTime addedDate;
  int addedDateMilli;
  DateTime date;
  int dateMilli;
  String remarks;
  String followupStatus;
  DateTime followUpDate;
  int followUpDateMillis;

  FollowupHistory({
    required this.addedDate,
    required this.addedDateMilli,
    required this.date,
    required this.dateMilli,
    required this.remarks,
    required this.followupStatus,
    required this.followUpDate,
    required this.followUpDateMillis,
  });

  factory FollowupHistory.fromMap(Map<String, dynamic> map) {
    return FollowupHistory(
      addedDate: map['ADDED_DATE'] != null
          ? (map['ADDED_DATE'] is Timestamp
              ? (map['ADDED_DATE'] as Timestamp).toDate()
              : DateTime.tryParse(map['ADDED_DATE'].toString()) ?? DateTime.now())
          : DateTime.now(),
      addedDateMilli: map['ADDED_DATE_MILLI'] ?? 0,
      date: map['DATE'] != null
          ? (map['DATE'] is Timestamp
              ? (map['DATE'] as Timestamp).toDate()
              : DateTime.tryParse(map['DATE'].toString()) ?? DateTime.now())
          : DateTime.now(),
      dateMilli: map['DATE_MILLI'] ?? 0,
      remarks: map['REMARKS'] ?? '',
      followupStatus: map['FOLLOWUP_STATUS'] ?? '',
      followUpDate: map['FOLLOW_UP_DATE'] != null
          ? (map['FOLLOW_UP_DATE'] is Timestamp
              ? (map['FOLLOW_UP_DATE'] as Timestamp).toDate()
              : DateTime.tryParse(map['FOLLOW_UP_DATE'].toString()) ?? DateTime.now())
          : DateTime.now(),
      followUpDateMillis: map['FOLLOW_UP_DATE_MILLIS'] ?? 0,
    );
  }
}
