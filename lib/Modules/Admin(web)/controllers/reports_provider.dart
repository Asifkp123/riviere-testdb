import 'package:algolia_client_search/algolia_client_search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:algolia_client_search/algolia_client_search.dart';

import '../models/missing_adjustment_model.dart';
import 'admin_controllers.dart';

class ReportsProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

///

///

///missing adjustment report section

  String _selectedRouteNoForReport = 'Route';

  String get selectedRouteNoForReport => _selectedRouteNoForReport;

  void setSelectedRouteForMissingReport(String route) {
    _selectedRouteNoForReport = route;
    notifyListeners();
  }
  String selectProduct = '';
  void setSelectedProduct(String route) {
    selectProduct = route;
    notifyListeners();
  }
  String selectedMissingAdjustFilter='';

  void setSelectedMissingAdjustFilter(String filter) {
    selectedMissingAdjustFilter = filter;
    notifyListeners();
  }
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
TextEditingController missingAdjustSearchController=TextEditingController();
TextEditingController quantityController=TextEditingController();
  List<MissingAdjustmentModel> missingAdjustmentList = [];
  List<MissingAdjustmentModel> filterMissingAdjustmentList = [];

  bool hasMissingAdjustmentActiveFilters({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? productCategory,
    String? quantity,
    String? staff,
    String? status,
    String? approvalStatus,
    DateTime? fromDate,
    DateTime? toDate,

  }) {
    return [
      queryText,
      regionQuery,
      routeQuery,
      productCategory,
      quantity,
      staff,
      status,
      approvalStatus,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  void _processFetchedDataForMissingAdjustment(List<MissingAdjustmentModel> results) {
    missingAdjustmentList = results;
    filterMissingAdjustmentList = List<MissingAdjustmentModel>.from(results);
    notifyListeners();
  }

// New method to assign serial numbers based on actual document count
  void assignMissingAdjustmentSerialNumbers(
      List<MissingAdjustmentModel> list, {
        int start = 1,
      }) {
    int serialCounter = start;

    for (var report in list) {
      report.serialNo = serialCounter;
      serialCounter++;
    }
  }
  Future<void> fetchInitialMissingAdjustment({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? productCategory,
    String? quantity,
    String? staff,
    String? status,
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
          status: status,
          productCategory: productCategory,
          quantity: quantity,
          staff: staff,
          approvalStatus: '(APPROVAL_STATUS:"APPROVED" OR APPROVAL_STATUS:"REJECT")'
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
          status: status,
          productCategory: productCategory,
          quantity: quantity,
          staff: staff,
          approvalStatus: '(APPROVAL_STATUS:"APPROVED" OR APPROVAL_STATUS:"REJECT")',
          page: 0,
        );

        // ✅ serialNo already set in searchAllMissingAdjustments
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
        String? productCategory,
        String? quantity,
        String? staff,
        String? status,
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
        status: status,
        productCategory: productCategory,
        quantity: quantity,
        staff: staff,
        page: pageIndex,
      );

      // ✅ serialNo already set in searchAllMissingAdjustments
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
    String? productCategory,
    String? quantity,
    String? staff,
    String? status,
    String? approvalStatus,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      List<String> filtersList = [];

      if (approvalStatus != null) {
        filtersList.add(approvalStatus);
      }

      final filterableFields = <String, dynamic>{
        'REGION_NAME': (regionQuery != null && regionQuery != "Region") ? regionQuery : null,
        'ROUTE_NUMBER': (routeQuery != null && routeQuery != "Route") ? routeQuery : null,
        'ADDED_BY_NAME': (staff != null && staff != "Staff Name") ? staff : null,
      };

      if (fromDate != null && toDate != null) {
        final from = fromDate.millisecondsSinceEpoch;
        final to = toDate.millisecondsSinceEpoch;
        filtersList.add('ADDED_DATE >= $from AND ADDED_DATE <= $to');
      }

      if (productCategory != null && productCategory.trim().isNotEmpty) {
        filtersList.add('OTHER_PRODUCTS.productCategory:"$productCategory"');
      }

      if (status != null && status.trim().isNotEmpty) {
        filtersList.add('APPROVAL_STATUS:"$status"');
      }
      if (quantity != null && quantity.trim().isNotEmpty) {
        filtersList.add('OTHER_PRODUCTS.quantity:"$quantity"');
      }

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          if (key == 'OTHER_PRODUCTS.quantity') {
            filtersList.add('$key = $value');
          } else {
            filtersList.add('$key:"$value"');
          }
        }
      });

      final filters = filtersList.join(' AND ');

      if (filters.isEmpty && (queryText == null || queryText.trim().isEmpty)) {
        debugPrint("⚠️ No filters and no queryText — skipping Missing Adjustment Algolia request.");
        return [];
      }

      debugPrint("📌 Final Filters sent to Missing Adjustment Algolia: $filters");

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

      missingAdjustmentDocCount = result['nbHits'] ?? hits.length;
      missingAdjustmentTotalPages = result['nbPages'] ?? 1;
      missingAdjustmentCurrentPageIndex = result['page'] ?? 0;

      // ✅ Assign serial numbers directly here
      int startingSerialNo = (page * missingAdjustmentPageSize) + 1;

      return hits
          .map((hit) {
        final model = MissingAdjustmentModel.fromMap(Map<String, dynamic>.from(hit as Map));
        model.serialNo = startingSerialNo++;
        return model;
      })
          .toList();
    } catch (e, st) {
      debugPrint("❌ Algolia MissingAdjustment search error: $e\n$st");
      return [];
    }
  }



  void refreshMissingAdjustmentReport(AdminProvider adminPro) {
    _selectedRouteNoForReport = '';
    selectedMissingAdjustFilter = '';
    selectProduct = '';
    adminPro.selectedRegionForCustomerReport = '';
    adminPro.selectedValueforreport = '';
    fromDate = null;
    toDate = null;
    missingAdjustSearchController.clear();
    quantityController.clear();

    filterMissingAdjustmentList.clear();
    missingAdjustmentList.clear();
    missingAdjustmentCurrentPageIndex = 0;
    missingAdjustmentTotalPages = 0;
    missingAdjustmentDocCount = 0;
    isUsingMissingAdjustmentAlgolia = false;
    notifyListeners();
  }

  ///date filter
  DateTime? fromDate;
  DateTime? toDate;

  /// Helper to show a date picker
  Future<DateTime?> pickDate(
      BuildContext context, {
        required DateTime initialDate,
        DateTime? firstDate,
        DateTime? lastDate,
      }) async {
    return await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate ?? DateTime(2000),
      lastDate: lastDate ?? DateTime.now(),
    );
  }

  /// Select "From Date"
  Future<void> selectFromDate(BuildContext context) async {
    final picked = await pickDate(
      context,
      initialDate: fromDate ?? DateTime.now(),
    );

    if (picked == null) return;

    final normalizedFrom =
    DateTime(picked.year, picked.month, picked.day, 0, 0, 0);

    if (toDate != null &&
        normalizedFrom.isAfter(toDate!)) {
      _showError(context, 'From date cannot be after To date');
      return;
    }

    fromDate = normalizedFrom;
    notifyListeners();
  }

  /// Select "To Date"
  Future<void> selectToDate(BuildContext context) async {
    final picked = await pickDate(
      context,
      initialDate: toDate ?? DateTime.now(),
    );
    if (picked == null) return;

    final normalizedTo =
    DateTime(picked.year, picked.month, picked.day, 23, 59, 59, 999);

    if (fromDate != null &&
        normalizedTo.isBefore(fromDate!)) {
      _showError(context, 'To date cannot be before From date');
      return;
    }

    toDate = normalizedTo;
    notifyListeners();
  }

  /// Reusable snackBar
  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
///

}