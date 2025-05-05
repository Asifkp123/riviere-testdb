import 'package:cloud_firestore/cloud_firestore.dart';

class SearchTabsModel {
  final String query;
  final String queryCategory;
  final String queryId;
  final String queryItemId;
  final String routeNumber;
  final List<dynamic> staffsList;
  final DateTime addedDate;

  SearchTabsModel({
    required this.query,
    required this.queryCategory,
    required this.queryId,
    required this.queryItemId,
    required this.routeNumber,
    required this.staffsList,
    required this.addedDate,
  });

  factory SearchTabsModel.fromMap(Map<String, dynamic> map) {
    return SearchTabsModel(
      query: map['QUERY'] ?? '',
      queryCategory: map['QUERY_CATEGORY'] ?? '',
      queryId: map['QUERY_ID'] ?? '',
      queryItemId: map['QUERY_ID'] ?? '',
      routeNumber: map['ROUTE_NUMBER'] ?? '',
      staffsList: map['STAFF_NAME'] ?? [],
      addedDate: (map['ADDED_DATE'] as Timestamp).toDate(),
    );
  }
}
