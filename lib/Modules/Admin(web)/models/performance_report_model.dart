import 'package:cloud_firestore/cloud_firestore.dart';

class PerformanceReportModel {
  int? serialNumber;
  final DateTime? date;
  final String region;
  final String route;
  final String staffType;
  final String staffName;
  final String staffId;
  final String addedByStaffOrReference;
  final int totalNewCustomerCount;
  final int couponCustomerCount;
  final int fiveGallonFacilityCount;
  final int fiveGallonDepositCount;
  final Map<String, int> petProducts;
  final Map<String, int> oneTimeSaleProducts;
  final Map<String, int> couponCategories;
  final Map<String, int> accessoriesProducts;

  PerformanceReportModel({
    this.serialNumber,
    this.date,
    required this.region,
    required this.route,
    required this.staffType,
    required this.staffName,
    this.staffId = '',
    required this.addedByStaffOrReference,
    required this.totalNewCustomerCount,
    required this.couponCustomerCount,
    this.fiveGallonFacilityCount = 0,
    this.fiveGallonDepositCount = 0,
    this.petProducts = const {},
    this.oneTimeSaleProducts = const {},
    this.couponCategories = const {},
    this.accessoriesProducts = const {},
  });

  factory PerformanceReportModel.fromFirestore(
    Map<String, dynamic> data, {
    int totalNewCount = 0,
    int couponCount = 0,
    int fiveGallonFacilityCount = 0,
    int fiveGallonDepositCount = 0,
    Map<String, int> petProducts = const {},
    Map<String, int> oneTimeSaleProducts = const {},
    Map<String, int> couponCategories = const {},
    Map<String, int> accessoriesProducts = const {},
  }) {
    DateTime? parsedDate;
    final addedDateVal = data['ADDED_BY_DATE'] ?? data['ADDED_DATE'];
    if (addedDateVal is Timestamp) {
      parsedDate = addedDateVal.toDate();
    } else if (addedDateVal is String) {
      parsedDate = DateTime.tryParse(addedDateVal);
    } else if (data['ADDED_BY_DATE_MILLIS'] is int) {
      parsedDate =
          DateTime.fromMillisecondsSinceEpoch(data['ADDED_BY_DATE_MILLIS'] as int);
    }

    final staffName = (data['ADDED_BY_NAME'] ?? data['ADDED_BY'] ?? '').toString().trim();
    final staffType =
        (data['ADDED_BY_DESIGNATION'] ?? data['ADDED_BY_TYPE'] ?? data['ADDED_ADMIN_TYPE'] ?? '').toString().trim();
    final region = (data['REGION'] ?? data['REGION_NAME'] ?? '').toString().trim();
    final route = (data['ROUTE_NUMBER'] ?? data['ROUTE'] ?? '').toString().trim();
    final staffId = (data['ADDED_BY_ID'] ?? '').toString().trim();
    final isCoupon = (data['COUPON_BOOK']?.toString().toUpperCase() == 'YES');
    final isNew = (data['AGREEMENT_TYPE']?.toString().toUpperCase() == 'NEW');

    return PerformanceReportModel(
      date: parsedDate,
      region: region.isNotEmpty ? region : '-',
      route: route.isNotEmpty ? route : '-',
      staffType: staffType.isNotEmpty ? staffType : '-',
      staffName: staffName.isNotEmpty ? staffName : '-',
      staffId: staffId,
      addedByStaffOrReference: staffName.isNotEmpty ? staffName : '-',
      totalNewCustomerCount: totalNewCount > 0 ? totalNewCount : (isNew ? 1 : 0),
      couponCustomerCount: couponCount > 0 ? couponCount : (isCoupon ? 1 : 0),
      fiveGallonFacilityCount: fiveGallonFacilityCount,
      fiveGallonDepositCount: fiveGallonDepositCount,
      petProducts: petProducts,
      oneTimeSaleProducts: oneTimeSaleProducts,
      couponCategories: couponCategories,
      accessoriesProducts: accessoriesProducts,
    );
  }

  factory PerformanceReportModel.fromMap(Map<String, dynamic> map) {
    return PerformanceReportModel(
      date: _parseDate(map['date'] ?? map['dateString'] ?? map['DATE'] ?? map['ADDED_BY_DATE']),
      region: (map['region'] ?? map['REGION'] ?? '-').toString().trim(),
      route: (map['route'] ?? map['ROUTE'] ?? map['ROUTE_NUMBER'] ?? '-').toString().trim(),
      staffType: (map['staffType'] ?? map['STAFF_TYPE'] ?? map['ADDED_ADMIN_TYPE'] ?? '-').toString().trim(),
      staffName: (map['staffName'] ?? map['STAFF_NAME'] ?? map['ADDED_BY_NAME'] ?? '-').toString().trim(),
      staffId: (map['staffId'] ?? map['STAFF_ID'] ?? map['ADDED_BY_ID'] ?? '').toString().trim(),
      addedByStaffOrReference: (map['addedByStaffOrReference'] ?? map['staffName'] ?? map['ADDED_BY_NAME'] ?? '-').toString().trim(),
      totalNewCustomerCount: (map['totalNewCustomerCount'] as num? ?? map['newCount'] as num? ?? 0).toInt(),
      couponCustomerCount: (map['couponCustomerCount'] as num? ?? map['couponCount'] as num? ?? 0).toInt(),
      fiveGallonFacilityCount: (map['fiveGallonFacilityCount'] as num? ?? map['facilityCount'] as num? ?? 0).toInt(),
      fiveGallonDepositCount: (map['fiveGallonDepositCount'] as num? ?? map['depositCount'] as num? ?? 0).toInt(),
      petProducts: _parseProductMap(map['petProducts']),
      oneTimeSaleProducts: _parseProductMap(map['oneTimeSaleProducts']),
      couponCategories: _parseProductMap(map['couponCategories']),
      accessoriesProducts: _parseProductMap(map['accessoriesProducts']),
    );
  }

  static Map<String, int> _parseProductMap(dynamic raw) {
    if (raw is! Map) return const {};
    final result = <String, int>{};
    raw.forEach((k, v) {
      if (k != null) {
        final keyStr = k.toString().trim();
        final qty = (v is num) ? v.toInt() : (int.tryParse(v?.toString() ?? '0') ?? 0);
        if (keyStr.isNotEmpty && qty > 0) {
          result[keyStr] = qty;
        }
      }
    });
    return result;
  }

  static DateTime? _parseDate(dynamic val) {
    if (val == null) return null;
    if (val is Timestamp) return val.toDate();
    if (val is DateTime) return val;
    if (val is int) {
      return DateTime.fromMillisecondsSinceEpoch(val > 10000000000 ? val : val * 1000);
    }
    if (val is String) {
      final trimmed = val.trim();
      if (RegExp(r'^\d+$').hasMatch(trimmed)) {
        final numVal = int.tryParse(trimmed);
        if (numVal != null) {
          return DateTime.fromMillisecondsSinceEpoch(numVal > 10000000000 ? numVal : numVal * 1000);
        }
      }
      return DateTime.tryParse(trimmed);
    }
    return null;
  }
}

class StaffDateAccumulator {
  DateTime? date;
  String region;
  String route;
  String staffType;
  String staffName;
  String staffId;
  String addedByStaffOrReference;
  int newCount;
  int couponCount;
  int fiveGallonFacilityCount;
  int fiveGallonDepositCount;
  Map<String, int> petProducts;
  Map<String, int> oneTimeSaleProducts;
  Map<String, int> couponCategories;
  Map<String, int> accessoriesProducts;
  Set<String> routes;

  StaffDateAccumulator({
    this.date,
    required this.region,
    required this.route,
    required this.staffType,
    required this.staffName,
    required this.staffId,
    required this.addedByStaffOrReference,
    required this.newCount,
    required this.couponCount,
    this.fiveGallonFacilityCount = 0,
    this.fiveGallonDepositCount = 0,
    Map<String, int>? petProducts,
    Map<String, int>? oneTimeSaleProducts,
    Map<String, int>? couponCategories,
    Map<String, int>? accessoriesProducts,
    Set<String>? routes,
  })  : petProducts = petProducts ?? {},
        oneTimeSaleProducts = oneTimeSaleProducts ?? {},
        couponCategories = couponCategories ?? {},
        accessoriesProducts = accessoriesProducts ?? {},
        routes = routes ?? (route.isNotEmpty && route != '-' ? {route} : {});
}

// Constant Filter Options
const List<String> kPerformanceStaffTypes = [
  'All Staff Types',
  'Sales Executive',
  'Salesman',
  'Sales Manager',
  'Driver',
  'Customer Care',
  'Service Technician',
  'Store Operator',
];

const List<String> kPerformanceStaffNames = [
  'All Staff',
];

const List<String> kPerformanceProducts = [
  'All Products',
  '5 Gallon Bottle',
  '4 Gallon Bottle',
  'Table Top Dispenser',
  'Hot & Cold Dispenser',
  'Manual Water Pump',
  'Plastic Cups (200ml)',
  'Bottle Cradle',
  'Coupon Book (20 Tickets)',
  'Coupon Book (50 Tickets)',
];
