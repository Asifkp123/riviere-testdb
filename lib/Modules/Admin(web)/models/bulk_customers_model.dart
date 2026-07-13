import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BulkChangeModel {
  final String bulkChangeId;
  final String addedByName;
  final String addedByPhone;
  final DateTime addedTime;
  final int changedCustomers;
  final DateTime changedDate;

  // FROM
  final String fromRegion;
  final String fromRoute;
  final String fromLocation;
  final String fromBuilding;
  final String fromBuildingNumber;
  final List<dynamic> fromServiceDay;
  final String fromSalesExecutive;
  final String fromSalesMan;
  final String fromCustomerPrice;
  final String fromFoc;
  final String fromMfoc;
  final String fromCustomerStatus;
  final String fromCustomerCategory;
  final String fromCustomerType;
  final String fromVatCategory;
  final String fromSection;

  // TO
  final String toRegion;
  final String toRoute;
  final String toLocation;
  final String toBuilding;
  final String toBuildingNumber;
  final List<dynamic> toServiceDay;
  final String toSalesExecutive;
  final String toSalesMan;
  final String toCustomerPrice;
  final String toFoc;
  final String toMfoc;
  final String toCustomerStatus;
  final String toCustomerCategory;
  final String toCustomerType;
  final String toVatCategory;
  final String toSection;

  BulkChangeModel({
    required this.bulkChangeId,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedTime,
    required this.changedCustomers,
    required this.changedDate,
    required this.fromRegion,
    required this.fromRoute,
    required this.fromLocation,
    required this.fromBuilding,
    required this.fromServiceDay,
    required this.fromSalesExecutive,
    required this.fromSalesMan,
    required this.fromCustomerPrice,
    required this.fromFoc,
    required this.fromMfoc,
    required this.fromCustomerStatus,
    required this.fromCustomerCategory,
    required this.fromVatCategory,
    required this.fromBuildingNumber,
    required this.fromCustomerType,
    required this.fromSection,
    required this.toRegion,
    required this.toRoute,
    required this.toLocation,
    required this.toBuilding,
    required this.toServiceDay,
    required this.toSalesExecutive,
    required this.toSalesMan,
    required this.toCustomerPrice,
    required this.toFoc,
    required this.toMfoc,
    required this.toCustomerStatus,
    required this.toCustomerCategory,
    required this.toVatCategory,
    required this.toBuildingNumber,
    required this.toCustomerType,
    required this.toSection,
  });

  /// Factory to create from Firestore map
  factory BulkChangeModel.fromMap(Map<String, dynamic> map) {
    return BulkChangeModel(
      bulkChangeId: _s(map['BULK_CHANGE_ID']),
      addedByName: _s(map['ADDED_BY_NAME']),
      addedByPhone: _s(map['ADDED_BY_PHONE']),
      addedTime: _d(map['ADDED_TIME']),
      changedCustomers: _i(map['CHANGED_CUSTOMERS']),
      changedDate: _d(map['CHANGED_DATE']),

      fromRegion: _s(map['from']?['REGION']),
      fromRoute: _s(map['from']?['ROUTE']),
      fromLocation: _s(map['from']?['LOCATION']),
      fromBuilding: _s(map['from']?['BUILDING']),
      fromBuildingNumber: _s(map['from']?['BUILDING_NUMBER']),
      fromServiceDay: _parseList(map['from']?['DELIVERY_DAY']),
      fromSalesExecutive: _s(map['from']?['SALES_EXECUTIVE']),
      fromSalesMan: _s(map['from']?['SALES_MAN']),
      fromCustomerPrice: _s(map['from']?['CUSTOMER_PRICE']),
      fromFoc: _s(map['from']?['FOC']),
      fromMfoc: _s(map['from']?['MFOC']),
      fromCustomerStatus: _s(map['from']?['CUSTOMER_STATUS']),
      fromCustomerCategory: _s(map['from']?['CUSTOMER_CATEGORY']),
      fromCustomerType: _s(map['from']?['CUSTOMER_TYPE']),
      fromVatCategory: _s(map['from']?['CUSTOMER_VAT_CATEGORY']),
      fromSection: _s(map['from']?['SECTION']),

      toRegion: _s(map['to']?['REGION']),
      toRoute: _s(map['to']?['ROUTE']),
      toLocation: _s(map['to']?['LOCATION']),
      toBuilding: _s(map['to']?['BUILDING']),
      toBuildingNumber: _s(map['to']?['BUILDING_NUMBER']),
      toServiceDay: _parseList(map['to']?['DELIVERY_DAY']),
      toSalesExecutive: _s(map['to']?['SALES_EXECUTIVE']),
      toSalesMan: _s(map['to']?['SALES_MAN']),
      toCustomerPrice: _s(map['to']?['CUSTOMER_PRICE']),
      toFoc: _s(map['to']?['FOC']),
      toMfoc: _s(map['to']?['MFOC']),
      toCustomerStatus: _s(map['to']?['CUSTOMER_STATUS']),
      toCustomerCategory: _s(map['to']?['CUSTOMER_CATEGORY']),
      toCustomerType: _s(map['to']?['CUSTOMER_TYPE']),
      toVatCategory: _s(map['to']?['CUSTOMER_VAT_CATEGORY']),
      toSection: _s(map['to']?['SECTION']),
    );
  }

  static String _s(dynamic v) => v?.toString() ?? '';

  static List<dynamic> _parseList(dynamic v) {
    if (v == null) return [];
    if (v is List) return v;
    if (v is String) {
      if (v.isEmpty) return [];
      return v.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    }
    return [v.toString()];
  }
  static int _i(dynamic v) {
    if (v == null) return 0;
    if (v is int) return v;
    if (v is double) return v.toInt();
    if (v is String) return int.tryParse(v) ?? 0;
    return 0;
  }

  static DateTime _d(dynamic v) {
    if (v == null) return DateTime.now();
    if (v is Timestamp) return v.toDate();
    if (v is int) return DateTime.fromMillisecondsSinceEpoch(v);
    if (v is String) return DateTime.tryParse(v) ?? DateTime.now();
    return DateTime.now();
  }
}
