import 'package:cloud_firestore/cloud_firestore.dart';

import '../../SalesManager/modalClass/coupenModel.dart';

class CustomerDetailsModel {
  final String addedByName;
  final String enquiryId;
  final String customerId;
  final String name;
  final String phone;
  final String classification;
  final String isBachelor;
  final String isExistingCustomer;
  final double bottlePrice;
  final String buildingName;
  final String buildingNumber;
  final String location;
  final String region;
  final String route;
  final String floor;
  final String roomNumber;
  final DateTime? followUpDate;
  final String whatsappNumber;
  final String email;
  final String buildingLocation;
  final String streetName;
  final String mainRoad;
  final String landMark;
  final String serviceDay;
  final double latitude;
  final double longitude;
  final int requiredBottles;
  final int noOfDispensers;
  final String previousSupplier;
  final double currentPrize;
  final int weeklyConsumption;
  final String dndStatus;
  final String remarks;
  final String authorityName;
  final String designation;
  final String staffPhone;
  final String paymentMode;
  final String paymentTerm;
  final String creditLimit;
  final String paymentType;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<FollowUpHistoryModel> followUpHistoryList;
  final FiveGallonBottleModel? fiveGallonBottle; // Added new field
  final Map<String, dynamic> products;
  final Map<String, dynamic> coupons;
  double totalAmount;
  CustomerDetailsModel({
    required this.addedByName,
    required this.enquiryId,
    required this.customerId,
    required this.name,
    required this.phone,
    this.classification = 'Residence Customer',
    this.isBachelor = 'NO',
    this.isExistingCustomer = 'NO',
    this.bottlePrice = 0.0,
    this.buildingName = '',
    this.buildingNumber = '',
    this.location = '',
    this.region = '',
    this.route = '',
    this.floor = '',
    this.roomNumber = '',
    this.followUpDate,
    this.whatsappNumber = '',
    this.email = '',
    this.buildingLocation = '',
    this.streetName = '',
    this.mainRoad = '',
    this.landMark = '',
    this.serviceDay = '',
    this.latitude = 0,
    this.longitude = 0,
    this.requiredBottles = 0,
    this.noOfDispensers = 0,
    this.previousSupplier = '',
    this.currentPrize = 0,
    this.weeklyConsumption = 0,
    this.dndStatus = '',
    this.remarks = '',
    this.authorityName = '',
    this.designation = '',
    this.staffPhone = '',
    this.paymentMode = '',
    this.paymentTerm = '',
    this.creditLimit = '',
    this.paymentType = '',
    this.createdAt,
    this.updatedAt,
    required this.followUpHistoryList,
    this.fiveGallonBottle,
    this.products = const {},
    this.coupons = const {},
    this.totalAmount=0,
  });

  // Factory constructor for creating a CustomerModel from a map (Firestore document)
  factory CustomerDetailsModel.fromMap(Map<String, dynamic> map, String id) {
    List<FollowUpHistoryModel>? followUpHistory;
    if (map['FOLLOWUP_HISTORY'] != null) {
      try {
        followUpHistory = (map['FOLLOWUP_HISTORY'] as List<dynamic>).map((item) {
          final itemMap = item as Map<String, dynamic>;
          return FollowUpHistoryModel(
            itemMap['REMARKS'] ?? '',
            (itemMap['DATE'] as Timestamp).toDate(),
            (itemMap['ADDED_DATE'] as Timestamp).toDate(),
          );
        }).toList();
        followUpHistory.sort((b, a) => a.addedDate.compareTo(b.addedDate));
      } catch (e) {
        print('Error parsing FOLLOWUP_HISTORY: $e');
        followUpHistory = [];
      }
    }

    // Parse FiveGallonBottleModel
    FiveGallonBottleModel? fiveGallonBottle;
    if (map['FIVE_GALLON_BOTTLE'] != null) {
      try {
        fiveGallonBottle = FiveGallonBottleModel.fromMap(
            map['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>
        );
      } catch (e) {
        print('Error parsing FIVE_GALLON_BOTTLE: $e');
      }
    }

    Map<String, ProductsModel> products = {};
    if (map['PRODUCTS'] != null) {
      try {
        final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
        productsMap.forEach((key, value) {
          products[key] = ProductsModel.fromMap(value as Map<String, dynamic>);
        });
      } catch (e) {
        print('Error parsing PRODUCTS: $e');
      }
    }
    Map<String, CouponModel> coupons = {};
    if (map['COUPONS'] != null) {
      try {
        final couponMap = map['COUPONS'] as Map<String, dynamic>;
        couponMap.forEach((key, value) {
          coupons[key] = CouponModel.fromJson(value as Map<String, dynamic>);
        });
      } catch (e) {
        print('Error parsing COUPONS: $e');
      }
    }
    return CustomerDetailsModel(
      addedByName: map['ADDED_BY_NAME'] ?? '',
      enquiryId: map['ENQUIRY_ID'] ?? '',
      customerId: map['CUSTOMER_ID']?? '',
      name: map['NAME'] ?? '',
      phone: map['PHONE'] ?? id,
      classification: map['CUSTOMER_CATEGORY'] ?? 'Residence Customer',
      isBachelor: map['CUSTOMER_BACHELOR'] ?? 'NO',
      isExistingCustomer: map['CUSTOMER_EXISTING_CUSTOMER'] ?? 'NO',
      bottlePrice: (map['BOTTLE_PRICE'] ?? 0.0).toDouble(),
      buildingName: map['BUILDING_NAME'] ?? '',
      buildingNumber: map['BUILDING_NUMBER'] ?? '',
      location: map['LOCATION'] ?? '',
      region: map['REGION'] ?? '',
      route: map['ROUTE'] ?? '',
      floor: map['FLOOR'] ?? '',
      roomNumber: map['ROOM_NUMBER'] ?? '',
      followUpDate: map['FOLLOW_UP_DATE'] != null
          ? (map['FOLLOW_UP_DATE'] as Timestamp).toDate()
          : null,
      whatsappNumber: map['WHATSAPP_NUMBER'] ?? '',
      email: map['EMAIL_ID'] ?? '',
      buildingLocation: map['BUILDING_LOCATION'] ?? '',
      streetName: map['STREET_NAME'] ?? '',
      mainRoad: map['MAIN_ROAD'] ?? '',
      landMark: map['LAND_MARK'] ?? '',
      serviceDay: map['DELIVERY_DAY'] ?? '',
      latitude: (map['LATITUDE']??0).toDouble(),
      longitude: (map['LONGITUDE']??0).toDouble(),
      requiredBottles: (map['REQUIRED_BOTTLES'] ?? 0).toInt(),
      noOfDispensers: (map['NUMBER_OF_DISPENSER'] ?? 0).toInt(),
      previousSupplier: map['CURRENT_SUPPLIER'] ?? '',
      currentPrize: (map['CURRENT_PRICE'] ?? 0).toDouble(),
      weeklyConsumption: (map['CURRENT_WEEKLY_CONSUMPTION'] ??0).toInt(),
      dndStatus: map['DND_STATUS'] ??'',
      remarks: map['REMARKS'] ??'',
      authorityName: map['AUTHORITY_NAME'] ??'',
      designation: map['DESIGNATION'] ??'',
      staffPhone: map['STAFF_PHONE'] ??'',
      paymentMode: map['PAYMENT_MODE'] ??'',
      paymentTerm: map['PAYMENT_TERM'] ??'',
      creditLimit: map['CREDIT_LIMIT']??'',
      paymentType: map['PAYMENT_TYPE'] ??'',
      createdAt: map['ENQUIRY_DATE'] != null ? (map['ENQUIRY_DATE'] as Timestamp).toDate() : null,
      updatedAt: map['FOLLOW_UP_DATE'] != null ? (map['FOLLOW_UP_DATE'] as Timestamp).toDate() : null,
      followUpHistoryList: followUpHistory??[],
      fiveGallonBottle: fiveGallonBottle,
      products: products,
      coupons: coupons,
      totalAmount:(map["TOTAL_AMOUNT"]??0).toDouble(),
    );
  }


  // Convert CustomerModel to a map for storing in Firestore
  Map<String, dynamic> toMap() {
    final Map<String, dynamic> productsMap = {};
    products.forEach((key, value) {
      productsMap[key] = value.toMap();
    });
    return {
      'ADDED_BY_NAME': addedByName,
      'ENQUIRY_ID': enquiryId,
      'CUSTOMER_ID': customerId,
      'NAME': name,
      'PHONE': phone,
      'CUSTOMER_CATEGORY': classification,
      'CUSTOMER_BACHELOR': isBachelor,
      'CUSTOMER_EXISTING_CUSTOMER': isExistingCustomer,
      'BOTTLE_PRICE': bottlePrice,
      'BUILDING_NAME': buildingName,
      'BUILDING_NUMBER': buildingNumber,
      'LOCATION': location,
      'REGION': region,
      'ROUTE': route,
      'FLOOR': floor,
      'ROOM_NUMBER': roomNumber,
      'FOLLOW_UP_DATE': followUpDate != null ? Timestamp.fromDate(followUpDate!) : null,
      'WHATSAPP_NUMBER': whatsappNumber,
      'EMAIL_ID': email,
      'BUILDING_LOCATION': buildingLocation,
      'STREET_NAME': streetName,
      'MAIN_ROAD': mainRoad,
      'LAND_MARK': landMark,
      'DELIVERY_DAY': serviceDay,
      'LATITUDE': latitude,
      'LONGITUDE': longitude,
      'REQUIRED_BOTTLES': requiredBottles,
      'NUMBER_OF_DISPENSER': noOfDispensers,
      'CURRENT_SUPPLIER': previousSupplier,
      'CURRENT_PRICE': currentPrize,
      'CURRENT_WEEKLY_CONSUMPTION': weeklyConsumption,
      'DND_STATUS': dndStatus,
      'REMARKS': remarks,
      'AUTHORITY_NAME': authorityName,
      'DESIGNATION': designation,
      'STAFF_PHONE': staffPhone,
      'PAYMENT_MODE': paymentMode,
      'PAYMENT_TERM': paymentTerm,
      'CREDIT_LIMIT': creditLimit,
      'PAYMENT_TYPE': paymentType,
      'ENQUIRY_DATE': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
      'FOLLOW_UP_DATE': updatedAt != null ? Timestamp.fromDate(updatedAt!) : FieldValue.serverTimestamp(),
      'FOLLOWUP_HISTORY': followUpHistoryList,
      'FIVE_GALLON_BOTTLE': fiveGallonBottle?.toMap(),
      'PRODUCTS': products,
      'COUPONS': coupons,
      'TOTAL_AMOUNT': totalAmount,

    };
  }
}


class FollowUpHistoryModel {
  String remark;
  DateTime followUpDate;
  DateTime addedDate;

  FollowUpHistoryModel(
this.remark,
this.followUpDate,
this.addedDate,);
}

class FiveGallonBottleModel {
  final int deposit;
  final int facility;
  final double totalPrice;
  final double totalCount;
  final double depositPrice;
  final double facilityPrice;

  FiveGallonBottleModel({
    required this.deposit,
    required this.facility,
    required this.totalPrice,
    required this.totalCount,
    required this.depositPrice,
    required this.facilityPrice,
  });

  factory FiveGallonBottleModel.fromMap(Map<String, dynamic> map) {
    return FiveGallonBottleModel(
      deposit: (map['DEPOSIT'] ?? 0).toInt(),
      facility: (map['FACILITY'] ?? 0).toInt(),
      totalPrice: (map['TOTAL_PRICE'] ?? 0.0).toDouble(),
      totalCount: (map['TOTAL_COUNT'] ?? 0.0).toDouble(),
      depositPrice: (map['DEPOSIT_PRICE'] ?? 0.0).toDouble(),
      facilityPrice: (map['FACILITY_PRICE'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'DEPOSIT': deposit,
      'FACILITY': facility,
      'TOTAL_PRICE': totalPrice,
      'TOTAL_COUNT': totalCount,
      'DEPOSIT_PRICE': totalCount,
      'FACILITY_PRICE': totalCount,
    };
  }
}

class ProductsModel {
  final String productName;
  final double price;
  int salesCount;
  String plans;

  ProductsModel({
    required this.productName,
    required this.price,
    this.salesCount = 0,
    this.plans = '',
  });

  factory ProductsModel.fromMap(Map<String, dynamic> map) {
    return ProductsModel(
      productName: map['NAME'] ?? '',
      price: (map['PRICE']??0).toDouble(),
      salesCount: (map['QUANTITY'] ?? 1).toInt(),
      plans: map['PLAN'] ?? '',
    );
  }

  // Convert to map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'NAME': productName,
      'PRICE': price,
      'QUANTITY': salesCount,
      'PLAN': plans,
    };
  }
  }