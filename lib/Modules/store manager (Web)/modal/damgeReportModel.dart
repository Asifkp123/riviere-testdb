import 'package:cloud_firestore/cloud_firestore.dart';

import '../../Salesman/models/ticketPendingModel.dart';

class RouteModel {
  final String routeId;
  final String routeNo;
  final String routeDescription;
  final String regionId;
  final String regionName;
  final String closingStatus;
  final String dailyClosing;

  RouteModel({
    required this.routeId,
    required this.routeNo,
    required this.routeDescription,
    required this.regionId,
    required this.regionName,
    required this.closingStatus,
    required this.dailyClosing,
  });

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      routeId: json['ROUTE_ID'] ?? '',
      routeNo: json['ROUTE_NO'] ?? '',
      routeDescription: json['ROUTE_DESCRIPTION'] ?? '',
      regionId: json['REGION_ID'] ?? '',
      regionName: json['REGION_NAME'] ?? '',
      closingStatus: json['CLOSING_STATUS'] ?? '',
      dailyClosing: json['DAILY_CLOSING'] ?? '',
    );
  }
}

class DamageItemModel {
  final String productCategory;
  final String productId;
  final String productName;
  final int quantity;

  DamageItemModel({
    required this.productCategory,
    required this.productId,
    required this.productName,
    required this.quantity,
  });

  factory DamageItemModel.fromJson(Map<String, dynamic> json) {
    return DamageItemModel(
      productCategory: json['productCategory'] ?? '',
      productId: json['productId'] ?? '',
      productName: json['productName'] ?? '',
      quantity: json['quantity'] ?? 0,
    );
  }
}

class VehicleDamageModel {
  final String id;
  final String addedBy;
  final String addedByType;
  final String? addedByName;
  final DateTime addedDate;
  final List<DamageItemModel> damageItems;
  final int emptyFiveGallonBottle;
  final int filledFiveGallonBottle;
  final String regionId;
  final String regionName;
  final List<String> routeId;
  final List<String> routeNumber;
  final String transferId;
  final String unloaded;
  final TicketModelSm customerData;
  final String? damageRemark;
  final String? storeOperatorName;
  final String? remarkAddedName;
  final String? remarkAddedDate;
  final String? areaOfDamage;
  final String? mfdDateOfBottle;
  final String? conditionOfBottle;
  final String? waterPercentage;

  VehicleDamageModel({
    required this.id,
    required this.addedBy,
    required this.addedByType,
    this.addedByName,
    required this.addedDate,
    required this.damageItems,
    required this.emptyFiveGallonBottle,
    required this.filledFiveGallonBottle,
    required this.regionId,
    required this.regionName,
    required this.routeId,
    required this.routeNumber,
    required this.transferId,
    required this.unloaded,
    required this.customerData,
    this.damageRemark,
    this.storeOperatorName,
    this.remarkAddedName,
    this.remarkAddedDate,
    this.areaOfDamage,
    this.mfdDateOfBottle,
    this.conditionOfBottle,
    this.waterPercentage,
  });

  factory VehicleDamageModel.fromJson(Map<String, dynamic> json) {
    List<DamageItemModel> items = [];
    if (json['DAMAGE_ITEMS'] != null) {
      items = (json['DAMAGE_ITEMS'] as List)
          .map((item) => DamageItemModel.fromJson(item))
          .toList();
    }
    DateTime parsedDate;
    var rawDate = json['ADDED_DATE'];

    if (rawDate is String) {

      parsedDate = DateTime.tryParse(rawDate) ?? DateTime.now();
    } else if (rawDate is Timestamp) {

      parsedDate = rawDate.toDate();
    } else {
      parsedDate = DateTime.now();
    }

    return VehicleDamageModel(
      id: json['ID'] ?? '',
      addedBy: json['ADDED_BY'] ?? '',
      addedByType: json['ADDED_BY_TYPE'] ?? '',
      addedByName: json['ADDED_BY_NAME'],
      addedDate: parsedDate,
      damageItems: items,
      emptyFiveGallonBottle: json['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0,
      filledFiveGallonBottle: json['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
      regionId: json['REGION_ID'] ?? '',
      regionName: json['REGION_NAME'] ?? '',
      routeId: json['ROUTE_ID'] != null
          ? List<String>.from(json['ROUTE_ID'])
          : [],
      routeNumber: json['ROUTE_NUMBER'] != null
          ? List<String>.from(json['ROUTE_NUMBER'])
          : [],
      transferId: json['TRANSFER_ID'] ?? '',
      unloaded: json['UNLOADED'] ?? '',
      damageRemark: json['DAMAGE_REMARK'],
      storeOperatorName: json['STORE_OPERATOR_NAME'],
      remarkAddedName: json['REMARK_ADDED_BY_NAME'] ?? json['REMARK_ADDED_NAME'],
      remarkAddedDate: json['REMARK_ADDED_DATE'],
      areaOfDamage: _parseStringOrList(json['AREA_OF_DAMAGE']),
      mfdDateOfBottle: _parseStringOrList(json['MFD_DATE_OF_BOTTLE']),
      conditionOfBottle: _parseStringOrList(json['CONDITION_OF_BOTTLE']),
      waterPercentage: _parseStringOrList(json['WATER_PERCENTAGE']),
      customerData: json['CUSTOMER_DATA'] != null
          ? TicketModelSm.fromMap(
        Map<String, dynamic>.from(json['CUSTOMER_DATA']),json['CUSTOMER_DATA']['DOC_ID']
      )
          : TicketModelSm(
        docId: '',
        assignedRoute: '',
        buildingName: '',
        calledStatus: '',
        callType: '',
        callTypeStatus: '',
        createdAt: Timestamp.now(),
        customerCategory: '',
        customerId: '',
        customerName: '---',
        customerPhone: '',
        mainIssue: '',
        region: '',
        regionId: '',
        roomNumber: '',
        floor: '',
        routeNumber: '',
        subIssue: '',
        subDetailsIssue: '',
        dsrBottles: 0,
        customerPrice: 0,
        buildingNumber: '',
        complaintBrief: '',
        enquiryId: '',
        customerStatus: '',
        location: '',
        mainRoad: '',
        streetName: '',
        addedDate: '',
        agreementId: '',
        customerMessage: '',
        acknowledgmentStatus: 'PENDING',
      ),
    );
  }
}

class CustomerDamageModel {
  final String id;
  final String addedBy;
  final String addedByType;
  final DateTime addedDate;
  final int filledFiveGallonBottle;
  final String from;
  final String regionId;
  final List<String> routeId;
  final List<String> routeNumber;
  final String transferId;
  final String unloaded;
  final String? addedByName;
  final TicketModelSm customerData;
  final List<Map<String, dynamic>> damageItems;
  final String? damageRemark;
  final String? storeOperatorName;
  final String? remarkAddedName;
  final String? remarkAddedDate;
  final String? areaOfDamage;
  final String? mfdDateOfBottle;
  final String? conditionOfBottle;
  final String? waterPercentage;

  CustomerDamageModel({
    required this.id,
    required this.addedBy,
    required this.addedByType,
    required this.addedDate,
    required this.filledFiveGallonBottle,
    required this.from,
    required this.regionId,
    required this.routeId,
    required this.routeNumber,
    required this.transferId,
    required this.unloaded,
    this.addedByName,
    required this.customerData,
    required this.damageItems,
    this.damageRemark,
    this.storeOperatorName,
    this.remarkAddedName,
    this.remarkAddedDate,
    this.areaOfDamage,
    this.mfdDateOfBottle,
    this.conditionOfBottle,
    this.waterPercentage,
  });

  factory CustomerDamageModel.fromJson(Map<String, dynamic> json) {
    return CustomerDamageModel(
      id: json['ID'] ?? '',
      addedBy: json['ADDED_BY'] ?? '',
      addedByType: json['ADDED_BY_TYPE'] ?? '',
      // addedDate: json['ADDED_DATE'] != null
      //     ? (json['ADDED_DATE'] as Timestamp).toDate()
      //     : DateTime.now(),
      addedDate: json['ADDED_DATE'] != null
          ? json['ADDED_DATE'] is Timestamp
          ? (json['ADDED_DATE'] as Timestamp).toDate()
          : DateTime.tryParse(json['ADDED_DATE'].toString()) ?? DateTime.now()
          : DateTime.now(),
      filledFiveGallonBottle: json['FILLED_FIVE_GALLON_BOTTLE'] ?? 0,
      from: json['FROM'] ?? '',
      regionId: json['REGION_ID'] ?? '',
      routeId: json['ROUTE_ID'] != null
          ? List<String>.from(json['ROUTE_ID'])
          : [],
      routeNumber: json['ROUTE_NUMBER'] != null
          ? List<String>.from(json['ROUTE_NUMBER'])
          : [],
      transferId: json['TRANSFER_ID'] ?? '',
      unloaded: json['UNLOADED'] ?? '',
      addedByName: json['ADDED_BY_NAME'],
      damageRemark: json['DAMAGE_REMARK'],
      storeOperatorName: json['STORE_OPERATOR_NAME'],
      remarkAddedName: json['REMARK_ADDED_BY_NAME'] ?? json['REMARK_ADDED_NAME'],
      remarkAddedDate: json['REMARK_ADDED_DATE'],
      customerData: json['CUSTOMER_DATA'] != null
          ? TicketModelSm.fromMap(
          Map<String, dynamic>.from(json['CUSTOMER_DATA']),json['CUSTOMER_DATA']['DOC_ID']
      )
          : TicketModelSm(
        docId: '',
        assignedRoute: '',
        buildingName: '',
        calledStatus: '',
        callType: '',
        callTypeStatus: '',
        createdAt: Timestamp.now(),
        customerCategory: '',
        customerId: '',
        customerName: '---',
        customerPhone: '',
        mainIssue: '',
        region: '',
        regionId: '',
        roomNumber: '',
        floor: '',
        routeNumber: '',
        subIssue: '',
        subDetailsIssue: '',
        dsrBottles: 0,
        customerPrice: 0,
        buildingNumber: '',
        complaintBrief: '',
        enquiryId: '',
        customerStatus: '',
        location: '',
        mainRoad: '',
        streetName: '',
        addedDate: '',
        agreementId: '',
        customerMessage: '',
        acknowledgmentStatus: 'PENDING',
      ),
      damageItems: (json['DAMAGE_ITEMS'] ?? json['CUSTOMER_DATA']?['DAMAGE_ITEMS']) != null
          ? List<Map<String, dynamic>>.from(
          ((json['DAMAGE_ITEMS'] ?? json['CUSTOMER_DATA']['DAMAGE_ITEMS']) as List)
              .map((e) => Map<String, dynamic>.from(e)))
          : [],
      areaOfDamage: _parseStringOrList(json['AREA_OF_DAMAGE']),
      mfdDateOfBottle: _parseStringOrList(json['MFD_DATE_OF_BOTTLE']),
      conditionOfBottle: _parseStringOrList(json['CONDITION_OF_BOTTLE']),
      waterPercentage: _parseStringOrList(json['WATER_PERCENTAGE']),
    );
  }
}

String? _parseStringOrList(dynamic value) {
  if (value == null) return null;
  if (value is List) {
    return value
        .map((e) => e.toString().trim())
        .where((e) => e.isNotEmpty)
        .join(', ');
  }
  return value.toString();
}
