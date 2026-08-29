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
