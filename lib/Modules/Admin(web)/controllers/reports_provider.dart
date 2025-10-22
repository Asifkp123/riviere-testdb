import 'package:algolia_client_search/algolia_client_search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/cupertino.dart';
import 'package:algolia_client_search/algolia_client_search.dart';


import '../models/missing_adjustment_model.dart';

class ReportsProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

///

///

///missing adjustment report section

  static final SearchClient _missingAdjustmentClient = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'a4a74ccf07dedd80cf6644c1bea31f34',
  );

  int missingAdjustmentPageSize = 10;
  int missingAdjustmentCurrentPageIndex = 0;
  int missingAdjustmentTotalPages = 0;
  int missingAdjustmentDocCount = 0;
  bool isUsingMissingAdjustmentAlgolia = false;
  bool isLoadingMissingAdjustment = false;

  List<MissingAdjustmentModel> missingAdjustmentList = [];
  List<MissingAdjustmentModel> filterMissingAdjustmentList = [];

  bool hasMissingAdjustmentActiveFilters({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      routeQuery,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  void _processFetchedDataForMissingAdjustment(List<MissingAdjustmentModel> results) {
    missingAdjustmentList = results;
    filterMissingAdjustmentList = List<MissingAdjustmentModel>.from(results);
    notifyListeners();
  }

  void assignMissingAdjustmentSerialNumbers(List<MissingAdjustmentModel> list, {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }
  Future<void> fetchInitialMissingAdjustment({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingMissingAdjustment = true;
    notifyListeners();

    try {
      final hasFilters = hasMissingAdjustmentActiveFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingMissingAdjustmentAlgolia = false;
        missingAdjustmentList.clear();
        filterMissingAdjustmentList.clear();
        missingAdjustmentCurrentPageIndex = 0;
        missingAdjustmentTotalPages = 0;
        missingAdjustmentDocCount = 0;
      } else {
        isUsingMissingAdjustmentAlgolia = true;
        missingAdjustmentCurrentPageIndex = 0;

        final results = await searchAllMissingAdjustments(
          queryText: queryText,
          regionQuery: regionQuery,
          routeQuery: routeQuery,
          fromDate: fromDate,
          toDate: toDate,
          page: 0,
        );

        assignMissingAdjustmentSerialNumbers(
          results,
          start: missingAdjustmentCurrentPageIndex * missingAdjustmentPageSize + 1,
        );
        _processFetchedDataForMissingAdjustment(results);
      }
    } finally {
      isLoadingMissingAdjustment = false;
      notifyListeners();
    }
  }
  Future<void> fetchMissingAdjustmentAtPage(
      int pageIndex, {
        String? queryText,
        String? regionQuery,
        String? routeQuery,
        DateTime? fromDate,
        DateTime? toDate,
      }) async {
    if (!isUsingMissingAdjustmentAlgolia) return;
    if (pageIndex < 0 || pageIndex >= missingAdjustmentTotalPages) return;

    isLoadingMissingAdjustment = true;
    notifyListeners();

    try {
      final results = await searchAllMissingAdjustments(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        fromDate: fromDate,
        toDate: toDate,
        page: pageIndex,
      );

      assignMissingAdjustmentSerialNumbers(results, start: pageIndex * missingAdjustmentPageSize + 1);
      missingAdjustmentCurrentPageIndex = pageIndex;
      _processFetchedDataForMissingAdjustment(results);
    } finally {
      isLoadingMissingAdjustment = false;
      notifyListeners();
    }
  }
  Future<List<MissingAdjustmentModel>> searchAllMissingAdjustments({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      // --- Build filters ---
      final filterableFields = <String, dynamic?>{
        'REGION_NAME': (regionQuery != null && regionQuery != "Region") ? regionQuery : null,
        'ROUTE_NUMBER': (routeQuery != null && routeQuery != "Route") ? routeQuery : null,
      };

      List<String> filtersList = [];

      //Only fetch approved or rejected statuses
      filtersList.add('(APPROVAL_STATUS:"APPROVED" OR APPROVAL_STATUS:"REJECT")');


      filterableFields.forEach((key, value) {
        if (value != null && value
            .trim()
            .isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      // ✅ Add date range filter if available
      if (fromDate != null && toDate != null) {
        final from = fromDate.millisecondsSinceEpoch;
        final to = toDate.millisecondsSinceEpoch;
        filtersList.add(
            'ADDED_DATE >= $from AND ADDED_DATE <= $to');
      }

      final filters = filtersList.join(' AND ');


      if (filters.isEmpty && (queryText == null || queryText
          .trim()
          .isEmpty)) {
        print(
            "⚠️ No filters and no queryText — skipping Missing Adjustment Algolia request.");
        return [];
      }

      print("📌 Final Filters sent to Missing Adjustment Algolia: $filters");

      final searchParams = SearchForHits(
        indexName: 'missing adjustment report search',
        query: queryText?.trim() ?? "",
        hitsPerPage: missingAdjustmentPageSize,
        page: page,
        filters: filters,
      );

      final response = await _missingAdjustmentClient.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      // --- Pagination tracking ---
      missingAdjustmentDocCount = result['nbHits'] ?? hits.length;
      missingAdjustmentTotalPages = result['nbPages'] ?? 1;
      missingAdjustmentCurrentPageIndex = result['page'] ?? 0;

      // --- Map hits to model ---
      return hits
          .map((hit) =>
          MissingAdjustmentModel.fromMap(Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      print("❌ Algolia MissingAdjustment search error: $e\n$st");
      return [];
    }
  }



}