import 'package:cloud_firestore/cloud_firestore.dart';

class SearchTabsModel {
  final String query;
  final String queryCategory;
  final String queryId;
  final String queryItemId;
  final List<dynamic> routeNumber;
  final String region;
  final String regionId;
  final String staffJobRole;
  final double creditLimit;
  final String staffName;
  final String staffId;
  final String staffPhone;
  final DateTime addedDate;
  final List<String> staffNameList; // ✅ New field

  SearchTabsModel({
    required this.query,
    required this.queryCategory,
    required this.queryId,
    required this.queryItemId,
    required this.routeNumber,
    required this.region,
    required this.regionId,
    required this.staffJobRole,
    required this.creditLimit,
    required this.staffName,
    required this.staffId,
    required this.staffPhone,
    required this.addedDate,
    required this.staffNameList,
  });

  factory SearchTabsModel.fromMap(Map<String, dynamic> map, List<String> staffNameList) {
    return SearchTabsModel(
      query: map['QUERY'] ?? '',
      queryCategory: map['QUERY_CATEGORY'] ?? '',
      queryId: map['QUERY_ID'] ?? '',
      queryItemId: map['QUERY_ID'] ?? '',
      routeNumber: map['ROUTE_NUMBER'] ?? [],
      region: map["REGION"] ?? "",
      regionId: map["REGION_ID"] ?? "",
      staffJobRole: map["STAFF_JOB_ROLE"] ?? "",
      creditLimit: map["CREDIT_LIMIT"] ?? 0,
      staffName: map['STAFF_NAME'] ?? "",
      staffId: map['STAFF_ID'] ?? "",
      staffPhone: map['STAFF_PHONE'] ?? "",
      addedDate: (map['ADDED_DATE'] as Timestamp).toDate(),
      staffNameList: staffNameList,
    );
  }
}
