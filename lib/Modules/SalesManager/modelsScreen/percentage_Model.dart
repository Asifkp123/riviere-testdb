import 'package:cloud_firestore/cloud_firestore.dart';

class ProgressBarItem {
  double percentage1;
  double percentage2;
  double percentage3;


  ProgressBarItem({
    required this.percentage1,
    required this.percentage2,
    required this.percentage3,

  });
}

class ProgressBarItemRoute {
  int deliveredCount;
  int cancelledCount;
  int pendingCount;
  int flex1;
  int flex2;
  int flex3;
  String routeNumber;
  int total;
  String regionName;
  String regionId;

  ProgressBarItemRoute({
    required this.deliveredCount,
    required this.cancelledCount,
    required this.pendingCount,
    required this.flex1,
    required this.flex2,
    required this.flex3,
    required this.routeNumber,
    required this.total,
    this.regionName = '',
    this.regionId = '',
  });
}


// building ....

class BuildingModel {
  final String buildingId;
  final String buildingName;
  final String buildingLocation;
  final String buildingNumber;
  final String floorNumber;
  final String roomNumber;
  final String streetName;
  final String region;
  final String regionId;
  final String routeNumber;
  final List<dynamic> deliveryDay;
  final double latitude;
  final double longitude;
  final String addedBy;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedByType;
  final Timestamp addedDate;
  final int addedDateMilli;
  final String section;

  BuildingModel({
    required this.buildingId,
    required this.buildingName,
    required this.buildingLocation,
    required this.buildingNumber,
    required this.floorNumber,
    required this.roomNumber,
    required this.streetName,
    required this.region,
    required this.regionId,
    required this.routeNumber,
    required this.deliveryDay,
    required this.latitude,
    required this.longitude,
    required this.addedBy,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedByType,
    required this.addedDate,
    required this.addedDateMilli,
    required this.section,
  });

  factory BuildingModel.fromJson(Map<String, dynamic> json) {
    double getDoubleValue(dynamic value, double defaultValue) {
      if (value == null) return defaultValue;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      return defaultValue;
    }

    int getIntValue(dynamic value, int defaultValue) {
      if (value == null) return defaultValue;
      if (value is int) return value;
      if (value is double) return value.toInt();
      return defaultValue;
    }
    return BuildingModel(
      buildingId: json['BUILDING_ID'] ?? '',
      buildingName: json['BUILDING_NAME'] ?? '',
      buildingLocation: json['BUILDING_LOCATION'] ?? '',
      buildingNumber: json['BUILDING_NUMBER'] ?? '',
      floorNumber: json['FLOOR'] ?? '',
      roomNumber: json['ROOM_NUMBER'] ?? '',
      streetName: json['STREET_NAME'] ?? '',
      region: json['REGION'] ?? '',
      regionId: json['REGION_ID'] ?? '',
      routeNumber: json['ROUTE_NUMBER'] ?? '',
      deliveryDay: json['DELIVERY_DAY'] is List ? json['DELIVERY_DAY'] : (json['DELIVERY_DAY'] is String ? json['DELIVERY_DAY'].toString().split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList() : []),
      latitude: getDoubleValue(json['LATITUDE'], 0.0),
      longitude: getDoubleValue(json['LONGITUDE'], 0.0),
      addedBy: json['ADDED_BY'] ?? '',
      addedById: json['ADDED_BY_ID'] ?? '',
      addedByName: json['ADDED_BY_NAME'] ?? '',
      addedByPhone: json['ADDED_BY_PHONE'] ?? '',
      addedByType: json['ADDED_BY_TYPE'] ?? '',
      addedDate: json['ADDED_DATE'] ?? Timestamp.now(),
      addedDateMilli: json['ADDED_DATE_MILLI'] ?? 0,
      section: json['SECTION'] ?? '',
    );
  }
}

class CustomerModel {
  final String addedAdminType;
  final List<dynamic> customerPhoneNumbers;
  final Timestamp addedByDate;
  final int addedByDateMillis;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final Timestamp addedDate;
  final String bachelor;
  final String buildingId;
  final String buildingLocation;
  final String buildingName;
  final String buildingNameSearch;
  final String buildingNumber;
  final Map<String, dynamic> coupons;
  final double couponAmount;
  final int couponCount;
  final String couponPurchased;
  final double currentPrize;
  final String currentSupplier;
  final int currentWeeklyConsumption;
  final String customerCategory;
  final String customerType;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final double customerPrice;
  final String customerStatus;
  final List<dynamic> deliveryDay;
  final String dndStatus;
  final int dsrBottles;
  final String emailId;
  final Timestamp enquiryDate;
  final String enquiryId;
  final String enquiryStatus;
  final String existingCustomer;
  final Map<String, dynamic> fiveGallonBottle;
  final String floor;
  final Timestamp followUpDate;
  final int followUpDateMillis;
  final String landMark;
  final double latitude;
  final String location;
  final double longitude;
  final String mainRoad;
  final String nameSearch;
  final int numberOfDispenser;
  final List<dynamic> paymentType;
  final Map<String, dynamic> products;
  final String recentlyAdded;
  final String region;
  final String regionId;
  final String remarks;
  final String commonCustomerRemark;
  final int requiredBottles;
  final String roomNumber;
  final String routeNumber;
  final Timestamp saleDate;
  final int saleDateMilli;
  final bool sameAsMobile;
  final String streetName;
  final double totalAmount;
  final String whatsappNumber;
   String sameCustomerStatus;
   String section;
   final String customerCode;
   final String existingCustomerId;
   final bool isNew;

  CustomerModel({
    required this.addedAdminType,
    required this.customerPhoneNumbers,
    required this.addedByDate,
    required this.addedByDateMillis,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedDate,
    required this.bachelor,
    required this.buildingId,
    required this.buildingLocation,
    required this.buildingName,
    required this.buildingNameSearch,
    required this.buildingNumber,
    required this.coupons,
    required this.couponAmount,
    required this.couponCount,
    required this.couponPurchased,
    required this.currentPrize,
    required this.currentSupplier,
    required this.currentWeeklyConsumption,
    required this.customerCategory,
    this.customerType = '',
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerPrice,
    required this.customerStatus,
    required this.deliveryDay,
    required this.dndStatus,
    required this.dsrBottles,
    required this.emailId,
    required this.enquiryDate,
    required this.enquiryId,
    required this.enquiryStatus,
    required this.existingCustomer,
    required this.fiveGallonBottle,
    required this.floor,
    required this.followUpDate,
    required this.followUpDateMillis,
    required this.landMark,
    required this.latitude,
    required this.location,
    required this.longitude,
    required this.mainRoad,
    required this.nameSearch,
    required this.numberOfDispenser,
    required this.paymentType,
    required this.products,
    required this.recentlyAdded,
    required this.region,
    required this.regionId,
    required this.remarks,
    required this.commonCustomerRemark,
    required this.requiredBottles,
    required this.roomNumber,
    required this.routeNumber,
    required this.saleDate,
    required this.saleDateMilli,
    required this.sameAsMobile,
    required this.streetName,
    required this.totalAmount,
    required this.whatsappNumber,
    required this.section,
    required this.sameCustomerStatus,
    this.customerCode = '',
    this.existingCustomerId = '',
    this.isNew = false,
  });



  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    double getDoubleValue(dynamic value, double defaultValue) {
      if (value == null) return defaultValue;
      if (value is num) return value.toDouble();
      if (value is String) {
        return double.tryParse(value.trim()) ?? defaultValue;
      }
      return defaultValue;
    }

    int getIntValue(dynamic value, int defaultValue) {
      if (value == null) return defaultValue;
      if (value is int) return value;
      if (value is num) return value.toInt();
      if (value is String) {
        final trimmed = value.trim();
        return int.tryParse(trimmed) ?? (double.tryParse(trimmed)?.toInt() ?? defaultValue);
      }
      return defaultValue;
    }

    return CustomerModel(
      addedAdminType: json['ADDED_ADMIN_TYPE']?.toString() ?? '',
      customerPhoneNumbers: json['CUSTOMER_PHONE_NUMBERS'] is List ? json['CUSTOMER_PHONE_NUMBERS'] : [],
      addedByDate: _toTimestamp(json['ADDED_BY_DATE']),
      addedByDateMillis: getIntValue(json['ADDED_BY_DATE_MILLIS'], 0),
      addedById: json['ADDED_BY_ID']?.toString() ?? '',
      addedByName: json['ADDED_BY_NAME']?.toString() ?? '',
      addedByPhone: json['ADDED_BY_PHONE']?.toString() ?? '',
      addedDate: _toTimestamp(json['ADDED_DATE']),
      bachelor: json['BACHELOR']?.toString() ?? '',
      buildingId: json['BUILDING_ID']?.toString() ?? '',
      buildingLocation: json['BUILDING_LOCATION']?.toString() ?? '',
      buildingName: json['BUILDING_NAME']?.toString() ?? '',
      buildingNameSearch: json['BUILDING_NAME_SEARCH']?.toString() ?? '',
      buildingNumber: json['BUILDING_NUMBER']?.toString() ?? '',
      coupons: json['COUPONS'] is Map<String, dynamic> ? json['COUPONS'] : {},
      couponAmount: getDoubleValue(json['COUPON_AMOUNT'], 0.0),
      couponCount: getIntValue(json['COUPON_COUNT'], 0),
      couponPurchased: json['COUPON_PURCHASED']?.toString() ?? '',
      currentPrize: getDoubleValue(json['CURRENT_PRIZE'], 0.0),
      currentSupplier: json['CURRENT_SUPPLIER']?.toString() ?? '',
      currentWeeklyConsumption: getIntValue(json['CURRENT_WEEKLY_CONSUMPTION'], 0),
      customerCategory: json['CUSTOMER_CATEGORY']?.toString() ?? '',
      customerType: json['CUSTOMER_TYPE']?.toString() ??
          (json['PET_BOTTLE_CUSTOMER']?.toString().toUpperCase() == 'YES'
              ? 'Pet Bottle Customer'
              : json['ONE_TIME_CUSTOMER']?.toString().toUpperCase() == 'YES'
                  ? 'One Time Customer'
                  : json['CREDIT_CUSTOMER']?.toString().toUpperCase() == 'YES'
                      ? 'Credit Customer'
                      : ''),
      customerId: json['CUSTOMER_ID']?.toString() ?? '',
      customerName: json['CUSTOMER_NAME']?.toString() ?? '',
      customerPhone: json['CUSTOMER_PHONE']?.toString() ?? '',
      customerPrice: getDoubleValue(json['CUSTOMER_PRICE'], 0.0),
      customerStatus: json['CUSTOMER_STATUS']?.toString() ?? '',
      sameCustomerStatus: json['SAME_CUSTOMER_STATUS']?.toString() ?? '',
      deliveryDay: json['DELIVERY_DAY'] is List
          ? json['DELIVERY_DAY']
          : (json['DELIVERY_DAY'] is String
              ? json['DELIVERY_DAY'].toString().split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList()
              : []),
      dndStatus: json['DND_STATUS']?.toString() ?? '',
      dsrBottles: getIntValue(json['DSR_BOTTLES'], 0),
      emailId: json['EMAIL_ID']?.toString() ?? '',
      enquiryDate: _toTimestamp(json['ENQUIRY_DATE']),
      enquiryId: json['ENQUIRY_ID']?.toString() ?? '',
      enquiryStatus: json['ENQUIRY_STATUS']?.toString() ?? '',
      existingCustomer: json['EXISTING_CUSTOMER']?.toString() ?? '',
      fiveGallonBottle: json['FIVE_GALLON_BOTTLE'] is Map<String, dynamic> ? json['FIVE_GALLON_BOTTLE'] : {},
      floor: json['FLOOR']?.toString() ?? '',
      followUpDate: _toTimestamp(json['FOLLOW_UP_DATE']),
      followUpDateMillis: getIntValue(json['FOLLOW_UP_DATE_MILLIS'], 0),
      landMark: json['LAND_MARK']?.toString() ?? '',
      latitude: getDoubleValue(json['LATITUDE'], 0.0),
      longitude: getDoubleValue(json['LONGITUDE'], 0.0),
      location: json['LOCATION']?.toString() ?? '',
      mainRoad: json['MAIN_ROAD']?.toString() ?? '',
      nameSearch: json['NAME_SEARCH']?.toString() ?? '',
      numberOfDispenser: getIntValue(json['NUMBER_OF_DISPENSER'], 0),
      paymentType: json['PAYMENT_TYPE'] is List ? json['PAYMENT_TYPE'] : [],
      products: json['PRODUCTS'] is Map<String, dynamic> ? json['PRODUCTS'] : {},
      recentlyAdded: json['RECENTLY_ADDED']?.toString() ?? '',
      region: json['REGION']?.toString() ?? '',
      regionId: json['REGION_ID']?.toString() ?? '',
      remarks: json['REMARKS']?.toString() ?? '',
      commonCustomerRemark: json['CUSTOMER_COMMON_REMARK']?.toString() ?? '',
      requiredBottles: getIntValue(json['REQUIRED_BOTTLES'], 0),
      roomNumber: json['ROOM_NUMBER']?.toString() ?? '',
      routeNumber: json['ROUTE_NUMBER']?.toString() ?? '',
      saleDate: _toTimestamp(json['SALE_DATE']),
      saleDateMilli: getIntValue(json['SALE_DATE_MILLI'], 0),
      sameAsMobile: _toBool(json['SAME_AS_MOBILE']),
      streetName: json['STREET_NAME']?.toString() ?? '',
      totalAmount: getDoubleValue(json['TOTAL_AMOUNT'], 0.0),
      whatsappNumber: json['WHATSAPP_NUMBER']?.toString() ?? '',
      section: json['SECTION']?.toString() ?? '',
      customerCode: json['CUSTOMER_CODE']?.toString() ?? json['CUSTOMER_NUMBER']?.toString() ?? '',
      existingCustomerId: json['EXISTING_CUSTOMER_ID']?.toString() ?? '',
      isNew: json['IS_NEW'] == true || json['IS_NEW']?.toString().toUpperCase() == 'TRUE',
    );
  }

  CustomerModel copyWith({
    bool? isNew,
    String? sameCustomerStatus,
    String? customerStatus,
  }) {
    return CustomerModel(
      addedAdminType: addedAdminType,
      customerPhoneNumbers: customerPhoneNumbers,
      addedByDate: addedByDate,
      addedByDateMillis: addedByDateMillis,
      addedById: addedById,
      addedByName: addedByName,
      addedByPhone: addedByPhone,
      addedDate: addedDate,
      bachelor: bachelor,
      buildingId: buildingId,
      buildingLocation: buildingLocation,
      buildingName: buildingName,
      buildingNameSearch: buildingNameSearch,
      buildingNumber: buildingNumber,
      coupons: coupons,
      couponAmount: couponAmount,
      couponCount: couponCount,
      couponPurchased: couponPurchased,
      currentPrize: currentPrize,
      currentSupplier: currentSupplier,
      currentWeeklyConsumption: currentWeeklyConsumption,
      customerCategory: customerCategory,
      customerType: customerType,
      customerId: customerId,
      customerName: customerName,
      customerPhone: customerPhone,
      customerPrice: customerPrice,
      customerStatus: customerStatus ?? this.customerStatus,
      deliveryDay: deliveryDay,
      dndStatus: dndStatus,
      dsrBottles: dsrBottles,
      emailId: emailId,
      enquiryDate: enquiryDate,
      enquiryId: enquiryId,
      enquiryStatus: enquiryStatus,
      existingCustomer: existingCustomer,
      fiveGallonBottle: fiveGallonBottle,
      floor: floor,
      followUpDate: followUpDate,
      followUpDateMillis: followUpDateMillis,
      landMark: landMark,
      latitude: latitude,
      location: location,
      longitude: longitude,
      mainRoad: mainRoad,
      nameSearch: nameSearch,
      numberOfDispenser: numberOfDispenser,
      paymentType: paymentType,
      products: products,
      recentlyAdded: recentlyAdded,
      region: region,
      regionId: regionId,
      remarks: remarks,
      commonCustomerRemark: commonCustomerRemark,
      requiredBottles: requiredBottles,
      roomNumber: roomNumber,
      routeNumber: routeNumber,
      saleDate: saleDate,
      saleDateMilli: saleDateMilli,
      sameAsMobile: sameAsMobile,
      streetName: streetName,
      totalAmount: totalAmount,
      whatsappNumber: whatsappNumber,
      section: section,
      sameCustomerStatus: sameCustomerStatus ?? this.sameCustomerStatus,
      customerCode: customerCode,
      existingCustomerId: existingCustomerId,
      isNew: isNew ?? this.isNew,
    );
  }
  static bool _toBool(dynamic value) {
    if (value is bool) return value;
    if (value is String) return value.toUpperCase() == "YES";
    return false;
  }
  static Timestamp _toTimestamp(dynamic value) {
    if (value == null) return Timestamp.now();

    if (value is Timestamp) {
      return value;
    }

    if (value is String) {
      try {
        return Timestamp.fromDate(DateTime.parse(value));
      } catch (_) {
        return Timestamp.now();
      }
    }

    if (value is DateTime) {
      return Timestamp.fromDate(value);
    }

    if (value is num) {
      try {
        return Timestamp.fromMillisecondsSinceEpoch(value.toInt());
      } catch (_) {
        return Timestamp.now();
      }
    }

    if (value is Map) {
      try {
        if (value['value'] != null) {
          return Timestamp.fromDate(DateTime.parse(value['value'].toString()));
        }
        if (value['_seconds'] != null) {
          return Timestamp(value['_seconds'] as int, (value['_nanoseconds'] ?? 0) as int);
        }
      } catch (_) {}
    }

    return Timestamp.now();
  }
}

class FollowupHistoryModel {
  final String remarks;
  final DateTime addedDate;
  final int addedDateMilli;
  final DateTime date;
  final int dateMilli;

  FollowupHistoryModel({
    required this.remarks,
    required this.addedDate,
    required this.addedDateMilli,
    required this.date,
    required this.dateMilli,
  });

  factory FollowupHistoryModel.fromJson(Map<String, dynamic> json) {
    return FollowupHistoryModel(
      remarks: json['REMARKS'] ?? '',
      addedDate: (json['ADDED_DATE'] as Timestamp).toDate(),
      addedDateMilli: json['ADDED_DATE_MILLI'] ?? 0,
      date: (json['DATE'] as Timestamp).toDate(),
      dateMilli: json['DATE_MILLI'] ?? 0,
    );
  }
}


class FloorModel {
  final String name;
  final List<CustomerModel> customers;
  final int dsrBottles;
  bool isExpanded = false;

  FloorModel({
    required this.name,
    required this.customers,
    required this.dsrBottles,
    this.isExpanded = false,
  });
}


class PhoneOrderModel {
  final String? id;
  final Timestamp? addedDate;
  final int? addedDateMilli;
  final String? buildingName;
  final String? buildingNumber;
  final String? customerCategory;
  final String? customerId;
  final double? customerLatitude;
  final double? customerLongitude;
  final String? customerName;
  final String? customerPhone;
  final double? customerPrice;
  final String? customerStatus;
  final String? deliveredTimeCreated;
  final String? dndStatus;
  final int? dsrBottle;
  final int? fiveGallonBottle;
  final String? floor;
  final Timestamp? orderByDate;
  final int? orderByDateMilli;
  final String? orderByDesignation;
  final String? orderById;
  final String? orderByName;
  final String? orderByPhone;
  final String? phoneOrderId;
  final String? phoneOrderStatus;
  final String? region;
  final String? regionId;
  final String? roomNumber;
  final String? routeNumber;
  final dynamic viewedBy;

  PhoneOrderModel({
    this.id,
    this.addedDate,
    this.addedDateMilli,
    this.buildingName,
    this.buildingNumber,
    this.customerCategory,
    this.customerId,
    this.customerLatitude,
    this.customerLongitude,
    this.customerName,
    this.customerPhone,
    this.customerPrice,
    this.customerStatus,
    this.deliveredTimeCreated,
    this.dndStatus,
    this.dsrBottle,
    this.fiveGallonBottle,
    this.floor,
    this.orderByDate,
    this.orderByDateMilli,
    this.orderByDesignation,
    this.orderById,
    this.orderByName,
    this.orderByPhone,
    this.phoneOrderId,
    this.phoneOrderStatus,
    this.region,
    this.regionId,
    this.roomNumber,
    this.routeNumber,
    this.viewedBy,
  });

  factory PhoneOrderModel.fromJson(Map<String, dynamic> json) {
    return PhoneOrderModel(
      id: json['id'],
      addedDate: json['ADDED_DATE'],
      addedDateMilli: json['ADDED_DATE_MILLI'],
      buildingName: json['BUILDING_NAME'],
      buildingNumber: json['BUILDING_NUMBER'],
      customerCategory: json['CUSTOMER_CATEGORY'],
      customerId: json['CUSTOMER_ID'],
      customerLatitude: json['CUSTOMER_LATITUDE'],
      customerLongitude: json['CUSTOMER_LONGITUDE'],
      customerName: json['CUSTOMER_NAME'],
      customerPhone: json['CUSTOMER_PHONE'],
      customerPrice: json['CUSTOMER_PRICE'],
      customerStatus: json['CUSTOMER_STATUS'],
      deliveredTimeCreated: json['DELIVERED_TIME_CREATED'],
      dndStatus: json['DND_STATUS'],
      dsrBottle: json['DSR_BOTTLE'],
      fiveGallonBottle: json['FIVE_GALLON_BOTTLE'],
      floor: json['FLOOR'],
      orderByDate: json['ORDER_BY_DATE'],
      orderByDateMilli: json['ORDER_BY_DATE_MILLI'],
      orderByDesignation: json['ORDER_BY_DESIGNATION'],
      orderById: json['ORDER_BY_ID'],
      orderByName: json['ORDER_BY_NAME'],
      orderByPhone: json['ORDER_BY_PHONE'],
      phoneOrderId: json['PHONE_ORDER_ID'],
      phoneOrderStatus: json['PHONE_ORDER_STATUS'],
      region: json['REGION'],
      regionId: json['REGION_ID'],
      roomNumber: json['ROOM_NUMBER'],
      routeNumber: json['ROUTE_NUMBER'],
      viewedBy: json['VIEWED_BY'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ADDED_DATE': addedDate,
      'ADDED_DATE_MILLI': addedDateMilli,
      'BUILDING_NAME': buildingName,
      'BUILDING_NUMBER': buildingNumber,
      'CUSTOMER_CATEGORY': customerCategory,
      'CUSTOMER_ID': customerId,
      'CUSTOMER_LATITUDE': customerLatitude,
      'CUSTOMER_LONGITUDE': customerLongitude,
      'CUSTOMER_NAME': customerName,
      'CUSTOMER_PHONE': customerPhone,
      'CUSTOMER_PRICE': customerPrice,
      'CUSTOMER_STATUS': customerStatus,
      'DELIVERED_TIME_CREATED': deliveredTimeCreated,
      'DND_STATUS': dndStatus,
      'DSR_BOTTLE': dsrBottle,
      'FIVE_GALLON_BOTTLE': fiveGallonBottle,
      'FLOOR': floor,
      'ORDER_BY_DATE': orderByDate,
      'ORDER_BY_DATE_MILLI': orderByDateMilli,
      'ORDER_BY_DESIGNATION': orderByDesignation,
      'ORDER_BY_ID': orderById,
      'ORDER_BY_NAME': orderByName,
      'ORDER_BY_PHONE': orderByPhone,
      'PHONE_ORDER_ID': phoneOrderId,
      'PHONE_ORDER_STATUS': phoneOrderStatus,
      'REGION': region,
      'REGION_ID': regionId,
      'ROOM_NUMBER': roomNumber,
      'ROUTE_NUMBER': routeNumber,
      'VIEWED_BY': viewedBy,
    };
  }
}