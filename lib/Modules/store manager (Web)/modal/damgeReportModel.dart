import 'package:cloud_firestore/cloud_firestore.dart';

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
  });

  factory VehicleDamageModel.fromJson(Map<String, dynamic> json) {
    List<DamageItemModel> items = [];
    if (json['DAMAGE_ITEMS'] != null) {
      items = (json['DAMAGE_ITEMS'] as List)
          .map((item) => DamageItemModel.fromJson(item))
          .toList();
    }

    return VehicleDamageModel(
      id: json['ID'] ?? '',
      addedBy: json['ADDED_BY'] ?? '',
      addedByType: json['ADDED_BY_TYPE'] ?? '',
      addedByName: json['ADDED_BY_NAME'],
      addedDate: json['ADDED_DATE'] != null
          ? (json['ADDED_DATE'] as Timestamp).toDate()
          : DateTime.now(),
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
  });

  factory CustomerDamageModel.fromJson(Map<String, dynamic> json) {
    return CustomerDamageModel(
      id: json['ID'] ?? '',
      addedBy: json['ADDED_BY'] ?? '',
      addedByType: json['ADDED_BY_TYPE'] ?? '',
      addedDate: json['ADDED_DATE'] != null
          ? (json['ADDED_DATE'] as Timestamp).toDate()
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
    );
  }
}