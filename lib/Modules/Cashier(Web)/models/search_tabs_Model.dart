import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Modules/Cashier(Web)/models/searchRoute_Model.dart';

class SearchTabsModel {
  final String query;
  final String queryCategory;
  final String queryId;
  final String queryItemId;
  final String routeNumber;
  final String region;
  final String regionId;
  final double creditLimit;
  final List<dynamic> staffsList;
  final List<dynamic> staffsIdList;
  final List<dynamic> staffsPhoneList;
  final DateTime addedDate;

  SearchTabsModel({
    required this.query,
    required this.queryCategory,
    required this.queryId,
    required this.queryItemId,
    required this.routeNumber,
    required this.region,
    required this.regionId,
    required this.creditLimit,
    required this.staffsList,
    required this.staffsIdList,
    required this.staffsPhoneList,
    required this.addedDate,
  });

  factory SearchTabsModel.fromMap(Map<String, dynamic> map) {
    return SearchTabsModel(
      query: map['QUERY'] ?? '',
      queryCategory: map['QUERY_CATEGORY'] ?? '',
      queryId: map['QUERY_ID'] ?? '',
      queryItemId: map['QUERY_ID'] ?? '',
      routeNumber: map['ROUTE_NUMBER'] ?? '',
      region: map["REGION"]??"",
      regionId: map["REGION_ID"]??"",
      creditLimit:map["CREDIT_LIMIT"]??0 ,
      staffsList: map['STAFF_NAME'] ?? [],
      staffsIdList:  map['STAFF_ID'] ?? [],
      staffsPhoneList:  map['STAFF_PHONE'] ?? [],

      addedDate: (map['ADDED_DATE'] as Timestamp).toDate(),
    );
  }

}
