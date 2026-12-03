import 'dart:convert';

import 'package:algolia_client_search/algolia_client_search.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:universal_html/html.dart' as html;

import '../../../utils/api_urls.dart';
import '../../Branch Manager (web)/Providers/branch_manager_provider.dart';
import '../models/adminModels.dart';
import '../models/cancelled_dsr_model.dart';
import '../models/coupon_customers_model.dart';
import '../models/coupon_redemption_model.dart';
import '../models/lost_adjustment_model.dart';
import '../models/missing_adjustment_model.dart';
import '../models/performance_report_model.dart';
import '../../Branch Manager (web)/Models/WaterPriceRequestModel.dart';
import '../../SalesManager/modalClass/Focrequest.dart';
import 'admin_controllers.dart';

class ReportsProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  ///
  ///

  ///missing adjustment report section

  String _selectedRouteNoForReport = '';

  String get selectedRouteNoForReport => _selectedRouteNoForReport;

  void setSelectedRouteForMissingReport(String route) {
    _selectedRouteNoForReport = route;
    notifyListeners();
  }

  String selectedCouponCustomerReport = 'Customer Type';

  void setSelecteedCouponCustomerReport(String type) {
    selectedCouponCustomerReport = type;
    notifyListeners();
  }

  String selectedCouponCustomerForReport = 'Service Day';

  void setSelectedCouponCustomerForReport(String type) {
    selectedCouponCustomerForReport = type;
    notifyListeners();
  }

  String selectProduct = '';
  void setSelectedProduct(String route) {
    selectProduct = route;
    notifyListeners();
  }

  String selectedMissingAdjustFilter = '';

  void setSelectedMissingAdjustFilter(String filter) {
    selectedMissingAdjustFilter = filter;
    notifyListeners();
  }

  static final SearchClient _missingAdjustmentClient = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
  );

  int missingAdjustmentPageSize = 5;
  int missingAdjustmentCurrentPageIndex = 0;
  int missingAdjustmentTotalPages = 0;
  int missingAdjustmentDocCount = 0;
  bool isUsingMissingAdjustmentAlgolia = false;
  bool isLoadingMissingAdjustment = false;
  TextEditingController missingAdjustSearchController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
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

  void _processFetchedDataForMissingAdjustment(
      List<MissingAdjustmentModel> results) {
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
    String? staffType,
    String? status,
  }) async {
    isLoadingMissingAdjustment = true;
    notifyListeners();

    try {
      isUsingMissingAdjustmentAlgolia = true;
      missingAdjustmentCurrentPageIndex = 0;

      final results = await searchAllMissingAdjustmentsBigQuery(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        fromDate: fromDate,
        toDate: toDate,
        status: status,
        productCategory: productCategory,
        quantity: quantity,
        staff: staff,
        staffType: staffType,
        approvalStatus:
            '(APPROVAL_STATUS:"APPROVED" OR APPROVAL_STATUS:"REJECT")',
        page: 0,
      );

      _processFetchedDataForMissingAdjustment(results);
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
    String? staffType,
    String? status,
  }) async {
    if (pageIndex < 0 || (missingAdjustmentTotalPages > 0 && pageIndex >= missingAdjustmentTotalPages)) return;

    isLoadingMissingAdjustment = true;
    notifyListeners();

    try {
      isUsingMissingAdjustmentAlgolia = true;

      final results = await searchAllMissingAdjustmentsBigQuery(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        fromDate: fromDate,
        toDate: toDate,
        status: status,
        productCategory: productCategory,
        quantity: quantity,
        staff: staff,
        staffType: staffType,
        approvalStatus:
        '(APPROVAL_STATUS:"APPROVED" OR APPROVAL_STATUS:"REJECT")',
        page: pageIndex,
      );

      missingAdjustmentCurrentPageIndex = pageIndex;
      _processFetchedDataForMissingAdjustment(results);
    } finally {
      isLoadingMissingAdjustment = false;
      notifyListeners();
    }
  }
// ---------------- SHARED HELPERS ----------------

  /// Applies the two filters that can't be expressed as Firestore where()
  /// clauses: the raw/opaque approvalStatus string, and the nested
  /// OTHER_PRODUCTS.productCategory / OTHER_PRODUCTS.quantity filters.
  /// OTHER_PRODUCTS is handled defensively as either a List<Map> (multiple
  /// line items) or a single Map, since the real shape wasn't confirmed.
  bool _missingAdjustmentMatchesLeftoverFilters(
      Map<String, dynamic> data, {
        String? approvalStatus,
        String? productCategory,
        String? quantity,
      }) {
    // approvalStatus is passed in as a raw, already-formatted value by the
    // caller (unclear if it's a plain value or a compound expression), so
    // this does a best-effort case-insensitive containment check against
    // APPROVAL_STATUS rather than assuming exact-equality semantics.
    if (approvalStatus != null && approvalStatus.trim().isNotEmpty) {
      final docStatus = (data['APPROVAL_STATUS'] ?? '').toString().toLowerCase();
      if (!approvalStatus.toLowerCase().contains(docStatus) &&
          docStatus != approvalStatus.toLowerCase()) {
        return false;
      }
    }

    if ((productCategory != null && productCategory.trim().isNotEmpty) ||
        (quantity != null && quantity.trim().isNotEmpty)) {
      final otherProducts = data['OTHER_PRODUCTS'];
      List<Map<dynamic, dynamic>> items = [];

      if (otherProducts is List) {
        items = otherProducts.whereType<Map>().cast<Map<dynamic, dynamic>>().toList();
      } else if (otherProducts is Map) {
        items = [otherProducts];
      }

      if (items.isEmpty) return false;

      final matchesAny = items.any((item) {
        bool categoryOk = true;
        bool quantityOk = true;

        if (productCategory != null && productCategory.trim().isNotEmpty) {
          final cat = (item['productCategory'] ?? '').toString();
          categoryOk = cat.toLowerCase() == productCategory.toLowerCase();
        }
        if (quantity != null && quantity.trim().isNotEmpty) {
          final qty = (item['quantity'] ?? '').toString();
          quantityOk = qty == quantity;
        }
        return categoryOk && quantityOk;
      });

      if (!matchesAny) return false;
    }

    return true;
  }

  /// Mirrors the original grouping + pagination logic exactly, including
  /// the ID-vs-missingAdjustmentId asymmetry noted above. rawList should
  /// already have OTHER_PRODUCTS presence-filtered.
  List<MissingAdjustmentModel> _groupAndPaginateMissingAdjustments(
      List<MissingAdjustmentModel> rawList,
      List<String> shortageIds,
      int page,
      ) {
    final uniqueShortageIds = shortageIds.toSet().toList();
    missingAdjustmentDocCount = uniqueShortageIds.length;
    missingAdjustmentTotalPages =
        (missingAdjustmentDocCount / missingAdjustmentPageSize).ceil();

    final startIndex = page * missingAdjustmentPageSize;
    final endIndex =
    ((page + 1) * missingAdjustmentPageSize).clamp(0, rawList.length);
    final pageCustomerIds = uniqueShortageIds.sublist(
        startIndex.clamp(0, uniqueShortageIds.length),
        endIndex.clamp(0, uniqueShortageIds.length));

    Map<String, List<MissingAdjustmentModel>> grouped = {};
    for (var model in rawList) {
      if (pageCustomerIds.contains(model.missingAdjustmentId)) {
        grouped.putIfAbsent(model.missingAdjustmentId, () => []).add(model);
      }
    }

    List<MissingAdjustmentModel> finalList = [];
    int startingSerialNo = startIndex + 1;
    grouped.forEach((customerId, coupons) {
      for (int i = 0; i < coupons.length; i++) {
        final model = coupons[i];
        model.serialNo = startingSerialNo;
        model.isFirstForMissingAdjust = i == 0;
        finalList.add(model);
      }
      startingSerialNo++;
    });
    return finalList;
  }

// ==================================================================
// DISPATCHER
// ==================================================================
  Future<List<MissingAdjustmentModel>> searchAllMissingAdjustments({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? productCategory,
    String? quantity,
    String? staff,
    String? staffType,
    String? status,
    String? approvalStatus,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    return searchAllMissingAdjustmentsBigQuery(
      queryText: queryText,
      regionQuery: regionQuery,
      routeQuery: routeQuery,
      productCategory: productCategory,
      quantity: quantity,
      staff: staff,
      staffType: staffType,
      status: status,
      approvalStatus: approvalStatus,
      fromDate: fromDate,
      toDate: toDate,
      page: page,
    );
  }

  Future<List<MissingAdjustmentModel>> searchAllMissingAdjustmentsBigQuery({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? productCategory,
    String? quantity,
    String? staff,
    String? staffType,
    String? status,
    String? approvalStatus,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      final queryParams = <String, String>{
        'page': page.toString(),
        'pageSize': missingAdjustmentPageSize.toString(),
        if (queryText != null && queryText.trim().isNotEmpty)
          'queryText': queryText.trim(),
        if (regionQuery != null && regionQuery != "Region" && regionQuery.trim().isNotEmpty)
          'regionQuery': regionQuery.trim(),
        if (routeQuery != null && routeQuery != "Route" && routeQuery.trim().isNotEmpty)
          'routeQuery': routeQuery.trim(),
        if (productCategory != null && productCategory.trim().isNotEmpty)
          'productCategory': productCategory.trim(),
        if (quantity != null && quantity.trim().isNotEmpty)
          'quantity': quantity.trim(),
        if (staff != null && staff != "Staff Name" && staff.trim().isNotEmpty)
          'staff': staff.trim(),
        if (staffType != null && staffType != "Staff Type" && staffType.trim().isNotEmpty)
          'staffType': staffType.trim(),
        if (status != null && status.trim().isNotEmpty)
          'status': status.trim(),
        if (approvalStatus != null && approvalStatus.trim().isNotEmpty)
          'approvalStatus': approvalStatus.trim(),
        if (fromDate != null)
          'startDate': DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0, 0).toIso8601String(),
        if (toDate != null)
          'endDate': DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999).toIso8601String(),
      };

      final uri = Uri.parse('$backendUrl/api/admin/company-adjustment-report-bigquery')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true) {
          final List<dynamic> rawList = decoded['data'] ?? [];
          final results = rawList.map((e) {
            return MissingAdjustmentModel.fromMap(Map<String, dynamic>.from(e));
          }).toList();

          missingAdjustmentDocCount = decoded['totalCount'] ?? results.length;
          missingAdjustmentTotalPages = decoded['totalPages'] ??
              ((missingAdjustmentDocCount / missingAdjustmentPageSize).ceil().clamp(1, 1 << 31));
          missingAdjustmentCurrentPageIndex = page;

          int serialCounter = (page * missingAdjustmentPageSize) + 1;
          for (var item in results) {
            item.serialNo = serialCounter++;
          }
          debugPrint("fetch company adjustments successfully");
          return results;
        }
      }
      else{
        throw Exception('Server returned status code: ${response.statusCode}');
      }
      return [];
    } catch (e, st) {
      debugPrint("❌ BigQuery search error (MissingAdjustments): $e\n$st");
      return [];
    }
  }

// ==================================================================
// PATH A: queryText IS PROVIDED — Algolia (unchanged logic), with a
// Firestore in-memory fallback if Algolia fails or returns 0 hits.
// ==================================================================
  Future<List<MissingAdjustmentModel>> _searchMissingAdjustmentsWithAlgolia({
    required String queryText,
    String? regionQuery,
    String? routeQuery,
    String? productCategory,
    String? quantity,
    String? staff,
    String? staffType,
    String? status,
    String? approvalStatus,
    DateTime? fromDate,
    DateTime? toDate,
    required int page,
  }) async {
    try {
      List<String> filtersList = [];

      if (approvalStatus != null) {
        filtersList.add(approvalStatus);
      }

      final filterableFields = <String, dynamic>{
        'REGION_NAME': (regionQuery != null && regionQuery != "Region")
            ? regionQuery
            : null,
        'ROUTE_NUMBER':
        (routeQuery != null && routeQuery != "Route") ? routeQuery : null,
        'ADDED_BY_NAME': (staff != null && staff != "Staff Name") ? staff : null,
        'ADDED_BY_TYPE': (staffType == null ||
            staffType == 'Staff Type' ||
            staffType.trim().isEmpty)
            ? null
            : staffType,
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
        filtersList.add('APPROVAL_STATUS:"${status.toUpperCase()}"');
      }
      if (quantity != null && quantity.trim().isNotEmpty) {
        filtersList.add('OTHER_PRODUCTS.quantity:"$quantity"');
      }

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      final filters = filtersList.join(' AND ');

      debugPrint("📌 Final Filters sent to Missing Adjustment Algolia: $filters");

      final searchParams = SearchForHits(
        indexName: 'company adjustment report in report admin',
        query: queryText.trim(),
        hitsPerPage: 1000,
        page: 0,
        filters: filters,
      );

      final response = await _missingAdjustmentClient.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      if (hits.isNotEmpty) {
        List<MissingAdjustmentModel> rawList = [];
        List<String> shortageIds = [];
        for (var hit in hits) {
          final mapped = Map<String, dynamic>.from(hit as Map);
          if (mapped['OTHER_PRODUCTS'] != null && mapped['OTHER_PRODUCTS'].isNotEmpty) {
            rawList.add(MissingAdjustmentModel.fromMap(mapped));
            shortageIds.add(mapped['ID'].toString());
          }
        }
        if (rawList.isNotEmpty) {
          return _groupAndPaginateMissingAdjustments(rawList, shortageIds, page);
        }
      }
    } catch (e, st) {
      debugPrint("❌ Algolia MissingAdjustment search error: $e\n$st");
    }
return [];

  }

// ==================================================================
// PATH B: queryText IS EMPTY — Firestore fetch (capped at 1000, mirroring
// the Algolia hitsPerPage:1000 cap) + in-memory grouping/pagination.
// Note: like the original, this is NOT true server-side cursor
// pagination — it fetches a capped working set and paginates over
// unique shortage IDs in memory, since Algolia's own implementation
// did the same thing.
// ==================================================================
  Future<List<MissingAdjustmentModel>> _searchMissingAdjustmentsFirestore({
    String? regionQuery,
    String? routeQuery,
    String? productCategory,
    String? quantity,
    String? staff,
    String? staffType,
    String? status,
    String? approvalStatus,
    DateTime? fromDate,
    DateTime? toDate,
    required int page,
  }) async {
    try {
      debugPrint("🔍 No queryText — Firestore SHORTAGE_OR_EXCESS (capped fetch + grouping)...");

      Query<Map<String, dynamic>> ref = db.collection("SHORTAGE_OR_EXCESS");

      if (regionQuery != null && regionQuery != "Region" && regionQuery.trim().isNotEmpty) {
        ref = ref.where('REGION_NAME', isEqualTo: regionQuery);
      }
      if (routeQuery != null && routeQuery != "Route" && routeQuery.trim().isNotEmpty) {
        ref = ref.where('ROUTE_NUMBER', arrayContains: routeQuery);
      }
      if (staff != null && staff != "Staff Name" && staff.trim().isNotEmpty) {
        ref = ref.where('ADDED_BY_NAME', isEqualTo: staff);
      }
      if (staffType != null && staffType != 'Staff Type' && staffType.trim().isNotEmpty) {
        ref = ref.where('ADDED_BY_TYPE', isEqualTo: staffType);
      }
      if (status != null && status.trim().isNotEmpty) {
        List<String> reportStatus=[status.toUpperCase()];
        if(status.toUpperCase()=="REJECTED"){
           reportStatus=['REJECT',"REJECTED"];
        }
        ref = ref.where('APPROVAL_STATUS', whereIn: reportStatus);
      }
      if (fromDate != null && toDate != null) {
        ref = ref
            .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate))
            .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(toDate));
      }

      final querySnapshot = await ref.limit(1000).get();

      List<MissingAdjustmentModel> rawList = [];
      List<String> shortageIds = [];

      for (var doc in querySnapshot.docs) {
        final data = doc.data();

        if (data['OTHER_PRODUCTS'] == null) continue;
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is Map && otherProducts.isEmpty) continue;
        if (otherProducts is List && otherProducts.isEmpty) continue;

        if (!_missingAdjustmentMatchesLeftoverFilters(
          data,
          approvalStatus: approvalStatus,
          productCategory: productCategory,
          quantity: quantity,
        )) continue;

        rawList.add(MissingAdjustmentModel.fromMap(data));
        shortageIds.add((data['ID'] ?? doc.id).toString());
      }

      return _groupAndPaginateMissingAdjustments(rawList, shortageIds, page);
    } catch (e, st) {
      debugPrint("❌ Firestore search error (MissingAdjustments, no queryText path): $e\n$st");
      return [];
    }
  }
  // Future<List<MissingAdjustmentModel>> searchAllMissingAdjustments({
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? productCategory,
  //   String? quantity,
  //   String? staff,
  //   String? staffType,
  //   String? status,
  //   String? approvalStatus,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   int page = 0,
  // }) async {
  //   try {
  //     List<String> filtersList = [];
  //
  //     if (approvalStatus != null) {
  //       filtersList.add(approvalStatus);
  //     }
  //
  //     final filterableFields = <String, dynamic>{
  //       'REGION_NAME': (regionQuery != null && regionQuery != "Region")
  //           ? regionQuery
  //           : null,
  //       'ROUTE_NUMBER':
  //           (routeQuery != null && routeQuery != "Route") ? routeQuery : null,
  //
  //       'ADDED_BY_NAME': (staff != null && staff != "Staff Name") ? staff : null,
  //
  //       'ADDED_BY_TYPE':
  //           (staffType == null ||
  //                   staffType == 'Staff Type' ||
  //                   staffType.trim().isEmpty)
  //               ? null
  //               : staffType,
  //     };
  //
  //     if (fromDate != null && toDate != null) {
  //       final from = fromDate.millisecondsSinceEpoch;
  //       final to = toDate.millisecondsSinceEpoch;
  //       filtersList.add('ADDED_DATE >= $from AND ADDED_DATE <= $to');
  //     }
  //
  //     if (productCategory != null && productCategory.trim().isNotEmpty) {
  //       filtersList.add('OTHER_PRODUCTS.productCategory:"$productCategory"');
  //     }
  //
  //     if (status != null && status.trim().isNotEmpty) {
  //       filtersList.add('APPROVAL_STATUS:"$status"');
  //     }
  //     if (quantity != null && quantity.trim().isNotEmpty) {
  //       filtersList.add('OTHER_PRODUCTS.quantity:"$quantity"');
  //     }
  //
  //     filterableFields.forEach((key, value) {
  //       if (value != null && value.toString().trim().isNotEmpty) {
  //         if (key == 'OTHER_PRODUCTS.quantity') {
  //           filtersList.add('$key = $value');
  //         } else {
  //           filtersList.add('$key:"$value"');
  //         }
  //       }
  //     });
  //
  //     final filters = filtersList.join(' AND ');
  //
  //     if (filters.isEmpty && (queryText == null || queryText.trim().isEmpty)) {
  //       debugPrint(
  //           "⚠️ No filters and no queryText — skipping Missing Adjustment Algolia request.");
  //       return [];
  //     }
  //
  //     debugPrint(
  //         "📌 Final Filters sent to Missing Adjustment Algolia: $filters");
  //
  //     final searchParams = SearchForHits(
  //       indexName: 'missing adjustment report search',
  //       query: queryText?.trim() ?? "",
  //       hitsPerPage:
  //           1000, // fetch enough to calculate total customers with COUPON_DATA
  //       page: 0,
  //       filters: filters,
  //     );
  //
  //     final response = await _missingAdjustmentClient.search(
  //       searchMethodParams: SearchMethodParams(requests: [searchParams]),
  //     );
  //
  //     final result = response.results.first;
  //     final hits = result['hits'] as List;
  //
  //     List<MissingAdjustmentModel> rawList = [];
  //     List<String> shortageIds = [];
  //     for (var hit in hits) {
  //       final mapped = Map<String, dynamic>.from(hit as Map);
  //
  //       if (mapped['OTHER_PRODUCTS'] != null &&
  //           mapped['OTHER_PRODUCTS'].isNotEmpty) {
  //         rawList.add(
  //           MissingAdjustmentModel.fromMap(mapped),
  //         );
  //
  //         shortageIds.add(mapped['ID'].toString());
  //       }
  //     }
  //     final uniqueShortageIds = shortageIds.toSet().toList();
  //     missingAdjustmentDocCount = uniqueShortageIds.length;
  //     missingAdjustmentTotalPages =
  //         (missingAdjustmentDocCount / missingAdjustmentPageSize).ceil();
  //     final startIndex = page * missingAdjustmentPageSize;
  //     final endIndex =
  //         ((page + 1) * missingAdjustmentPageSize).clamp(0, rawList.length);
  //     final pageCustomerIds = uniqueShortageIds.sublist(
  //         startIndex.clamp(0, uniqueShortageIds.length),
  //         endIndex.clamp(0, uniqueShortageIds.length));
  //
  //     Map<String, List<MissingAdjustmentModel>> grouped = {};
  //     for (var model in rawList) {
  //       if (pageCustomerIds.contains(model.missingAdjustmentId)) {
  //         grouped.putIfAbsent(model.missingAdjustmentId, () => []).add(model);
  //       }
  //     }
  //     List<MissingAdjustmentModel> finalList = [];
  //     int startingSerialNo = startIndex + 1; // continuous serial
  //     grouped.forEach((customerId, coupons) {
  //       for (int i = 0; i < coupons.length; i++) {
  //         final model = coupons[i];
  //         model.serialNo = startingSerialNo;
  //         model.isFirstForMissingAdjust = i == 0;
  //         finalList.add(model);
  //       }
  //       startingSerialNo++;
  //     });
  //     return finalList;
  //
  //     // return hits
  //     //     .map((hit) {
  //     //   final model = MissingAdjustmentModel.fromMap(Map<String, dynamic>.from(hit as Map));
  //     //   model.serialNo = startingSerialNo++;
  //     //   return model;
  //     // })
  //     //     .toList();
  //   } catch (e, st) {
  //     debugPrint("❌ Algolia MissingAdjustment search error: $e\n$st");
  //     return [];
  //   }
  // }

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

  void refreshMissingAdjustmentReportBM(BranchManagerProvider adminPro) {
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

  /// coupon customers report section

  static final SearchClient _couponCustomerClient = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
  );
  int couponCustomerPageSize = 30;
  int couponCustomerCurrentPageIndex = 0;
  int couponCustomerTotalPages = 0;
  int couponCustomerDocCount = 0;

  bool isUsingCouponCustomerAlgolia = false;
  bool isLoadingCouponCustomer = false;

  TextEditingController couponCustomerSearchController =
      TextEditingController();

  List<CouponCustomersModel> filterCouponCustomerList = [];

  String selectedCouponNameCustomerReport = 'Coupon Name';

  void setSelectedCouponNameCustomerReport(String name) {
    selectedCouponNameCustomerReport = name;
    couponCustomerCurrentPageIndex = 0;
    notifyListeners();
  }
// ---------------- SHARED HELPERS ----------------

  final Map<int, DocumentSnapshot<Map<String, dynamic>>> _couponCustomerPageCursors = {};
  String _lastCouponCustomerFilterSignature = '';

  String _buildCouponCustomerFilterSignature({
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    String? staffType,
    String? customerName,
    DateTime? fromDate,
    DateTime? toDate,
    String? couponNameQuery,
  }) {
    return [
      regionQuery,
      routeQuery,
      customerCategoryQuery,
      serviceDayQuery,
      staffType,
      customerName,
      fromDate?.toIso8601String(),
      toDate?.toIso8601String(),
      couponNameQuery,
    ].join('|');
  }

  bool _hasAnyCouponCustomerFilter({
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    String? staffType,
    String? customerName,
    DateTime? fromDate,
    DateTime? toDate,
    String? couponNameQuery,
  }) {
    return [
      (regionQuery != null && regionQuery.isNotEmpty && regionQuery != "Region" && regionQuery != "All")
          ? regionQuery
          : null,
      (routeQuery != null && routeQuery.isNotEmpty && routeQuery != "Route" && routeQuery != "All")
          ? routeQuery
          : null,
      (customerCategoryQuery != null &&
          customerCategoryQuery.isNotEmpty &&
          customerCategoryQuery != "Customer Type" &&
          customerCategoryQuery != "All")
          ? customerCategoryQuery
          : null,
      (serviceDayQuery != null &&
          serviceDayQuery.isNotEmpty &&
          serviceDayQuery != "Service Day" &&
          serviceDayQuery != "All")
          ? serviceDayQuery
          : null,
      (staffType != null && staffType.isNotEmpty && staffType != "Staff Type" && staffType != "All")
          ? staffType
          : null,
      (customerName != null && customerName.isNotEmpty) ? customerName : null,
      fromDate,
      toDate,
      (couponNameQuery != null && couponNameQuery != "Coupon Name" && couponNameQuery.isNotEmpty)
          ? couponNameQuery
          : null,
    ].any((e) => e != null);
  }

  /// Expands a single BILLS document's COUPON_DATA array into individual
  /// CouponCustomersModel entries, applying the in-memory coupon-name filter.
  List<CouponCustomersModel> _expandBillDocToCouponModels(
      Map<String, dynamic> mapped,
      String? couponNameQuery,
      ) {
    final List<CouponCustomersModel> result = [];
    if (mapped['COUPON_DATA'] != null && mapped['COUPON_DATA'].isNotEmpty) {
      final models = CouponCustomersModel.fromMap(mapped);
      for (var model in models) {
        if (couponNameQuery != null && couponNameQuery != 'Coupon Name' && couponNameQuery.isNotEmpty) {
          if (model.couponName.trim().toLowerCase() != couponNameQuery.trim().toLowerCase()) {
            continue;
          }
        }
        result.add(model);
      }
    }
    return result;
  }

  /// Sorts by addedDate desc, groups by customer to set isFirstForCustomer /
  /// totalCouponBooks / serialNo, matching original in-memory logic.
  List<CouponCustomersModel> _finalizeCouponCustomerList(
      List<CouponCustomersModel> rawList,
      int page,
      ) {
    rawList.sort((a, b) => b.addedDate.compareTo(a.addedDate));

    Map<String, List<CouponCustomersModel>> grouped = {};
    for (var model in rawList) {
      grouped.putIfAbsent(model.customerId, () => []).add(model);
    }

    List<CouponCustomersModel> finalList = [];
    int startingSerialNo = page * couponCustomerPageSize + 1;

    grouped.forEach((customerId, coupons) {
      final int totalCoupons = coupons.length;
      for (int i = 0; i < coupons.length; i++) {
        final model = coupons[i];
        model.serialNo = startingSerialNo;
        model.isFirstForCustomer = i == 0;
        model.totalCouponBooks = i == 0 ? totalCoupons : 0;
        finalList.add(model);
      }
      startingSerialNo++;
    });

    return finalList;
  }

  /// Enriches any CouponCustomersModel rows that are missing couponNumber
  /// by looking up the bookId from the COUPONBOOKS collection in Firestore.
  Future<void> _enrichCouponCustomerListWithBookNumbers(
      List<CouponCustomersModel> list) async {
    final needsEnrichment = list
        .where((m) => m.couponNumber == '-' || m.couponNumber.trim().isEmpty)
        .toList();
    if (needsEnrichment.isEmpty) return;

    final billIds = needsEnrichment
        .map((m) => m.billId)
        .where((b) => b.isNotEmpty && b != '-')
        .toSet()
        .toList();
    if (billIds.isEmpty) return;

    try {
      final db = FirebaseFirestore.instance;
      final Set<String> allSearchBillIds = {};
      for (final b in billIds) {
        allSearchBillIds.add(b);
        if (b.contains('_')) {
          allSearchBillIds.add(b.split('_').last);
        }
      }

      final Map<String, String> billToBookId = {};
      final List<String> searchList = allSearchBillIds.toList();
      for (int i = 0; i < searchList.length; i += 30) {
        final chunk = searchList.sublist(
            i, i + 30 > searchList.length ? searchList.length : i + 30);
        final snap = await db
            .collection('COUPONBOOKS')
            .where('billId', whereIn: chunk)
            .get();
        for (final doc in snap.docs) {
          final data = doc.data();
          final bId = data['billId']?.toString() ?? '';
          final bookId =
              (data['bookId'] ?? data['bookNumber'] ?? doc.id).toString();
          if (bId.isNotEmpty && bookId.isNotEmpty) {
            billToBookId[bId] = bookId;
          }
        }
      }

      if (billToBookId.isNotEmpty) {
        for (final model in needsEnrichment) {
          final resolved = billToBookId[model.billId] ??
              (model.billId.contains('_')
                  ? billToBookId[model.billId.split('_').last]
                  : null);
          if (resolved != null && resolved.isNotEmpty) {
            model.couponNumber = resolved;
          }
        }
      }
    } catch (e) {
      debugPrint("Error enriching coupon customers with book numbers: $e");
    }
  }

// ==================================================================
// DISPATCHER
// ==================================================================
  Future<List<CouponCustomersModel>> searchCouponCustomers({
    required int page,
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    final hasQueryText = queryText != null && queryText.trim().isNotEmpty;
print('Pageee');
print(page);
    if (hasQueryText) {
      return _searchCouponCustomersWithAlgolia(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerCategoryQuery: customerCategoryQuery,
        serviceDayQuery: serviceDayQuery,
        fromDate: fromDate,
        toDate: toDate,
        staffType: staffType,
        customerName: customerName,
        page: page,
      );
    }

    return _searchCouponCustomersFirestoreCursorPaginated(
      regionQuery: regionQuery,
      routeQuery: routeQuery,
      customerCategoryQuery: customerCategoryQuery,
      serviceDayQuery: serviceDayQuery,
      fromDate: fromDate,
      toDate: toDate,
      staffType: staffType,
      customerName: customerName,
      page: page,
    );
  }

// ==================================================================
// PATH A: queryText IS PROVIDED — Algolia (unchanged logic). On failure
// or 0 hits, falls back to Path B (structured filters + cursor
// pagination), queryText dropped.
// ==================================================================
  Future<List<CouponCustomersModel>> _searchCouponCustomersWithAlgolia({
    required String queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
    required int page,
  }) async {
    try {
      final couponNameQuery = selectedCouponNameCustomerReport;
      List<String> filtersList = [];

      if (regionQuery != null && regionQuery.isNotEmpty && regionQuery != "Region" && regionQuery != "All") {
        filtersList.add('REGION:"$regionQuery"');
      }
      if (routeQuery != null && routeQuery.isNotEmpty && routeQuery != "Route" && routeQuery != "All") {
        filtersList.add('ROUTE_NUMBER:"$routeQuery"');
      }
      if (customerCategoryQuery != null &&
          customerCategoryQuery.isNotEmpty &&
          customerCategoryQuery != "Customer Type" &&
          customerCategoryQuery != "All") {
        filtersList.add('CUSTOMER_CATEGORY:"$customerCategoryQuery"');
      }
      if (serviceDayQuery != null &&
          serviceDayQuery.isNotEmpty &&
          serviceDayQuery != "Service Day" &&
          serviceDayQuery != "All") {
        filtersList.add('DELIVERY_DAY:"$serviceDayQuery"');
      }
      if (staffType != null && staffType.isNotEmpty && staffType != "Staff Type" && staffType != "All") {
        filtersList.add('ADDED_ADMIN_TYPE:"$staffType"');
      }
      if (customerName != null && customerName.isNotEmpty) {
        filtersList.add('CUSTOMER_NAME:"$customerName"');
      }
      if (fromDate != null && toDate != null) {
        final fromMs = fromDate.millisecondsSinceEpoch;
        final toMs = toDate.millisecondsSinceEpoch;
        filtersList.add('ADDED_BY_DATE_MILLIS >= $fromMs AND ADDED_BY_DATE_MILLIS <= $toMs');
      }
      if (couponNameQuery != 'Coupon Name' && couponNameQuery.isNotEmpty) {
        filtersList.add('COUPON_NAMES:"$couponNameQuery"');
      }
      filtersList.add('STATUS:"COMPLETED"');
      filtersList.add('COUPON_COUNT > 0');

      final filters = filtersList.join(' AND ');
      debugPrint("📌 UI Algolia Filters: $filters, Page: $page");

      final searchParams = SearchForHits(
        indexName: 'deposit report in report admin',
        query: queryText.trim(),
        hitsPerPage: couponCustomerPageSize,
        page: page,
        filters: filters,
      );

      final response = await _couponCustomerClient.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      if (hits.isNotEmpty) {
        couponCustomerDocCount = result['nbHits'] ?? hits.length;
        couponCustomerTotalPages = result['nbPages'] ?? 1;
        couponCustomerCurrentPageIndex = result['page'] ?? 0;

        List<CouponCustomersModel> rawList = [];
        for (var hit in hits) {
          final mapped = Map<String, dynamic>.from(hit as Map);
          rawList.addAll(_expandBillDocToCouponModels(mapped, couponNameQuery));
        }

        return _finalizeCouponCustomerList(rawList, page);
      }else{
        return [];
      }
    } catch (e, st) {
      debugPrint("❌ Algolia coupon customers search error: $e\n$st");
    }

   return [];
  }
  // NEW: client-side replacement for the removed COUPON_COUNT > 0 filter.
  bool _billHasCoupons(Map<String, dynamic> data) {
    final count = data['COUPON_COUNT'];
    if (count is int) return count > 0;
    if (count is num) return count > 0;
    return false;
  }
// New state — add these alongside _couponCustomerPageCursors declaration:
  final Map<int, List<CouponCustomersModel>> _couponCustomerPageDataCache = {};
  int? _couponCustomerCachedFilteredCount;

  Query<Map<String, dynamic>> _buildCouponCustomerBaseQuery({
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    String? staffType,
    String? customerName,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    Query<Map<String, dynamic>> ref = db.collection("BILLS");

    ref = ref.where('STATUS', isEqualTo: 'COMPLETED');
    // FIX: COUPON_COUNT > 0 removed from the query. It was an inequality
    // filter, which forces Firestore to sort primarily by COUPON_COUNT
    // (ascending) before ADDED_BY_DATE_MILLIS, breaking chronological
    // pagination. Now checked client-side via _billHasCoupons().

    if (regionQuery != null && regionQuery.isNotEmpty && regionQuery != "Region" && regionQuery != "All") {
      ref = ref.where('REGION', isEqualTo: regionQuery);
    }
    if (routeQuery != null && routeQuery.isNotEmpty && routeQuery != "Route" && routeQuery != "All") {
      ref = ref.where('ROUTE_NUMBER', isEqualTo: routeQuery);
    }
    if (customerCategoryQuery != null &&
        customerCategoryQuery.isNotEmpty &&
        customerCategoryQuery != "Customer Type" &&
        customerCategoryQuery != "All") {
      ref = ref.where('CUSTOMER_CATEGORY', isEqualTo: customerCategoryQuery);
    }
    if (serviceDayQuery != null &&
        serviceDayQuery.isNotEmpty &&
        serviceDayQuery != "Service Day" &&
        serviceDayQuery != "All") {
      ref = ref.where('DELIVERY_DAY', arrayContains: serviceDayQuery);
    }
    if (staffType != null && staffType.isNotEmpty && staffType != "Staff Type" && staffType != "All") {
      ref = ref.where('ADDED_ADMIN_TYPE', isEqualTo: staffType);
    }
    if (customerName != null && customerName.isNotEmpty) {
      ref = ref.where('CUSTOMER_NAME', isEqualTo: customerName);
    }
    if (fromDate != null && toDate != null) {
      // FIX: normalize to full-day range regardless of whatever
      // time-of-day the caller's DateTime objects happen to carry.
      final startOfDay = DateTime(fromDate.year, fromDate.month, fromDate.day);
      final endOfDay = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999);
print('${startOfDay.millisecondsSinceEpoch}');
print('${endOfDay.millisecondsSinceEpoch}');
      ref = ref
          .where('ADDED_BY_DATE_MILLIS', isGreaterThanOrEqualTo: startOfDay.millisecondsSinceEpoch)
          .where('ADDED_BY_DATE_MILLIS', isLessThanOrEqualTo: endOfDay.millisecondsSinceEpoch);
    }

    // FIX: single, clean orderBy — no inequality-field conflict anymore.
    return ref.orderBy('ADDED_BY_DATE_MILLIS', descending: true);
  }
  /// Standalone count query — no orderBy, so COUPON_COUNT inequality is legal alone.
  /// Only accurate when there's NO coupon-name filter (that requires local matching).
  Query<Map<String, dynamic>> _buildCouponCustomerCountQuery({
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    String? staffType,
    String? customerName,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    Query<Map<String, dynamic>> ref = db.collection("BILLS");

    ref = ref.where('STATUS', isEqualTo: 'COMPLETED');
    ref = ref.where('COUPON_COUNT', isGreaterThan: 0);

    if (regionQuery != null && regionQuery.isNotEmpty && regionQuery != "Region" && regionQuery != "All") {
      ref = ref.where('REGION', isEqualTo: regionQuery);
    }
    if (routeQuery != null && routeQuery.isNotEmpty && routeQuery != "Route" && routeQuery != "All") {
      ref = ref.where('ROUTE_NUMBER', isEqualTo: routeQuery);
    }
    if (customerCategoryQuery != null &&
        customerCategoryQuery.isNotEmpty &&
        customerCategoryQuery != "Customer Type" &&
        customerCategoryQuery != "All") {
      ref = ref.where('CUSTOMER_CATEGORY', isEqualTo: customerCategoryQuery);
    }
    if (serviceDayQuery != null &&
        serviceDayQuery.isNotEmpty &&
        serviceDayQuery != "Service Day" &&
        serviceDayQuery != "All") {
      ref = ref.where('DELIVERY_DAY', arrayContains: serviceDayQuery);
    }
    if (staffType != null && staffType.isNotEmpty && staffType != "Staff Type" && staffType != "All") {
      ref = ref.where('ADDED_ADMIN_TYPE', isEqualTo: staffType);
    }
    if (customerName != null && customerName.isNotEmpty) {
      ref = ref.where('CUSTOMER_NAME', isEqualTo: customerName);
    }
    if (fromDate != null && toDate != null) {
      final startOfDay = DateTime(fromDate.year, fromDate.month, fromDate.day);
      final endOfDay = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999);
      ref = ref
          .where('ADDED_BY_DATE_MILLIS', isGreaterThanOrEqualTo: startOfDay.millisecondsSinceEpoch)
          .where('ADDED_BY_DATE_MILLIS', isLessThanOrEqualTo: endOfDay.millisecondsSinceEpoch);
    }

    return ref; // no orderBy — safe with the inequality on its own
  }

  /// Full local scan to get an exact count when a coupon-name filter is active,
  /// since COUPON_DATA name-matching can't be expressed as a Firestore query.
  /// Walks all matching bills once (STATUS + other server-side filters + date range),
  /// applying _billHasCoupons + _billMatchesCouponName locally, counting matches.
  Future<int> _countCouponCustomersWithNameFilter({
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    String? staffType,
    String? customerName,
    DateTime? fromDate,
    DateTime? toDate,
    required String couponNameQuery,
  }) async {
    const int scanBatchSize = 200;
    int matchCount = 0;
    DocumentSnapshot<Map<String, dynamic>>? lastDoc;

    while (true) {
      Query<Map<String, dynamic>> batchQuery = _buildCouponCustomerBaseQuery(
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerCategoryQuery: customerCategoryQuery,
        serviceDayQuery: serviceDayQuery,
        staffType: staffType,
        customerName: customerName,
        fromDate: fromDate,
        toDate: toDate,
      ).limit(scanBatchSize);

      if (lastDoc != null) {
        batchQuery = batchQuery.startAfterDocument(lastDoc);
      }

      final snapshot = await batchQuery.get();
      if (snapshot.docs.isEmpty) break;

      for (final doc in snapshot.docs) {
        final data = doc.data();
        if (_billHasCoupons(data) && _billMatchesCouponName(data, couponNameQuery)) {
          matchCount++;
        }
      }

      lastDoc = snapshot.docs.last;
      if (snapshot.docs.length < scanBatchSize) break; // last batch was partial → exhausted
    }

    return matchCount;
  }
  final Map<int, List<CouponCustomersModel>> _couponCustomerPendingOverflow = {};
  Future<List<CouponCustomersModel>> _searchCouponCustomersFirestoreCursorPaginated({
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
    required int page,
  }) async {
    final couponNameQuery = selectedCouponNameCustomerReport;

    final hasFilters = _hasAnyCouponCustomerFilter(
      regionQuery: regionQuery,
      routeQuery: routeQuery,
      customerCategoryQuery: customerCategoryQuery,
      serviceDayQuery: serviceDayQuery,
      staffType: staffType,
      customerName: customerName,
      fromDate: fromDate,
      toDate: toDate,
      couponNameQuery: couponNameQuery,
    );
    if (!hasFilters) {
      debugPrint("⚠️ No filters and no queryText — skipping CouponCustomer Firestore request.");
      return [];
    }

    const int batchFetchSize = 40;
    const int batchWarnThreshold = 25;

    try {
      debugPrint("🔍 Firestore BILLS (coupon customers) with cursor pagination...");

      final finalHitsPerPage = couponCustomerPageSize;

      final signature = _buildCouponCustomerFilterSignature(
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerCategoryQuery: customerCategoryQuery,
        serviceDayQuery: serviceDayQuery,
        staffType: staffType,
        customerName: customerName,
        fromDate: fromDate,
        toDate: toDate,
        couponNameQuery: couponNameQuery,
      );

      if (signature != _lastCouponCustomerFilterSignature) {
        _couponCustomerPageCursors.clear();
        _couponCustomerPageDataCache.clear();
        _couponCustomerCachedFilteredCount = null;
        _couponCustomerPendingOverflow.clear(); // NEW: see below
        _lastCouponCustomerFilterSignature = signature;
      }

      if (_couponCustomerPageDataCache.containsKey(page)) {
        couponCustomerCurrentPageIndex = page;
        return _finalizeCouponCustomerList(_couponCustomerPageDataCache[page]!, page);
      }

      int startPage = 0;
      DocumentSnapshot<Map<String, dynamic>>? startAfterDoc;
      for (int p = page - 1; p >= 0; p--) {
        if (_couponCustomerPageCursors.containsKey(p)) {
          startPage = p + 1;
          startAfterDoc = _couponCustomerPageCursors[p];
          break;
        }
      }

      List<CouponCustomersModel> targetPageModels = [];
      bool ranOutOfData = false;

      final bool hasCouponNameFilter =
          couponNameQuery != null && couponNameQuery != 'Coupon Name' && couponNameQuery.isNotEmpty;

      // Carry over any expanded models left from a bill that overflowed
      // the previous page's boundary (a bill's coupons never get split
      // across pages inconsistently — whatever didn't fit last page
      // becomes the start of this page).
      List<CouponCustomersModel> carryOver =
          _couponCustomerPendingOverflow.remove(startPage - 1) ?? [];

      for (int p = startPage; p <= page; p++) {
        // MODEL-level accumulator now, not bill-doc level.
        List<CouponCustomersModel> modelAccumulator = List.of(carryOver);
        carryOver = [];

        DocumentSnapshot<Map<String, dynamic>>? lastRawDoc = startAfterDoc;
        bool exhausted = false;
        int batchesTried = 0;

        while (modelAccumulator.length < finalHitsPerPage) {
          batchesTried++;
          if (batchesTried == batchWarnThreshold) {
            debugPrint(
              "⚠️ CouponCustomer page $p needed $batchesTried+ raw batches to fill "
                  "— coupon name/count filter may be matching a small fraction of bills.",
            );
          }

          Query<Map<String, dynamic>> batchQuery = _buildCouponCustomerBaseQuery(
            regionQuery: regionQuery,
            routeQuery: routeQuery,
            customerCategoryQuery: customerCategoryQuery,
            serviceDayQuery: serviceDayQuery,
            staffType: staffType,
            customerName: customerName,
            fromDate: fromDate,
            toDate: toDate,
          ).limit(batchFetchSize);

          if (lastRawDoc != null) {
            batchQuery = batchQuery.startAfterDocument(lastRawDoc);
          }

          final snapshot = await batchQuery.get();

          if (snapshot.docs.isEmpty) {
            exhausted = true;
            break;
          }

          for (final doc in snapshot.docs) {
            lastRawDoc = doc;
            final data = doc.data();

            final passesCouponCount = _billHasCoupons(data);
            final passesCouponName =
                !hasCouponNameFilter || _billMatchesCouponName(data, couponNameQuery);

            if (passesCouponCount && passesCouponName) {
              final expanded = _expandBillDocToCouponModels(data, couponNameQuery);
              modelAccumulator.addAll(expanded);
              if (modelAccumulator.length >= finalHitsPerPage) break;
            }
          }
        }

        if (lastRawDoc != null) {
          _couponCustomerPageCursors[p] = lastRawDoc;
        }
        startAfterDoc = lastRawDoc;

        // If this page overflowed past finalHitsPerPage (one bill's
        // expansion pushed it over), trim to exact size and stash the
        // remainder for the NEXT page instead of dropping it.
        if (modelAccumulator.length > finalHitsPerPage) {
          carryOver = modelAccumulator.sublist(finalHitsPerPage);
          modelAccumulator = modelAccumulator.sublist(0, finalHitsPerPage);
        }

        if (p == page) {
          targetPageModels = modelAccumulator;
          if (targetPageModels.isEmpty && exhausted && carryOver.isEmpty) {
            ranOutOfData = true;
          } else {
            _couponCustomerPageDataCache[page] = targetPageModels;
            if (carryOver.isNotEmpty) {
              _couponCustomerPendingOverflow[page] = carryOver;
            }
          }
        } else {
          if (carryOver.isNotEmpty) {
            _couponCustomerPendingOverflow[p] = carryOver;
          }
          if (modelAccumulator.isEmpty && carryOver.isEmpty && exhausted) {
            ranOutOfData = true;
            break;
          }
        }
      }

      couponCustomerCurrentPageIndex = page;

      if (ranOutOfData && targetPageModels.isEmpty) {
        debugPrint("🔍 Requested Coupon Customer page $page is beyond available data.");
        return [];
      }

      if (_couponCustomerCachedFilteredCount == null) {
        int exactCount;
        if (hasCouponNameFilter) {
          exactCount = await _countCouponCustomersWithNameFilter(
            regionQuery: regionQuery,
            routeQuery: routeQuery,
            customerCategoryQuery: customerCategoryQuery,
            serviceDayQuery: serviceDayQuery,
            staffType: staffType,
            customerName: customerName,
            fromDate: fromDate,
            toDate: toDate,
            couponNameQuery: couponNameQuery,
          );
        } else {
          final countSnapshot = await _buildCouponCustomerCountQuery(
            regionQuery: regionQuery,
            routeQuery: routeQuery,
            customerCategoryQuery: customerCategoryQuery,
            serviceDayQuery: serviceDayQuery,
            staffType: staffType,
            customerName: customerName,
            fromDate: fromDate,
            toDate: toDate,
          ).count().get();
          exactCount = countSnapshot.count ?? 0;
        }
        _couponCustomerCachedFilteredCount = exactCount;
      }

      couponCustomerDocCount = _couponCustomerCachedFilteredCount!;
      couponCustomerTotalPages =
          (couponCustomerDocCount / finalHitsPerPage).ceil().clamp(1, 1 << 31);

      return _finalizeCouponCustomerList(targetPageModels, page);
    } catch (e, st) {
      debugPrint("❌ Firestore cursor pagination error (CouponCustomers): $e\n$st");
      return [];
    }
  }

  /// True if the bill's COUPON_DATA map contains the given coupon name —
  /// either as a map key (matches your Firestore structure, e.g. "j coupon")
  /// or via each entry's NAME field, in case the two ever diverge.
  bool _billMatchesCouponName(Map<String, dynamic> data, String? couponNameQuery) {
    if (couponNameQuery == null || couponNameQuery == 'Coupon Name' || couponNameQuery.trim().isEmpty) {
      return true;
    }

    final couponData = data['COUPON_DATA'];
    if (couponData is! Map) return false;

    final target = couponNameQuery.trim().toLowerCase();

    if (couponData.keys.any((k) => k.toString().trim().toLowerCase() == target)) {
      return true;
    }

    return couponData.values.any((entry) {
      if (entry is Map && entry['NAME'] != null) {
        return entry['NAME'].toString().trim().toLowerCase() == target;
      }
      return false;
    });
  }

  /// Call on "Clear filters" so stale cursors don't leak across filter sets.
  void resetCouponCustomerPaginationCursors() {
    _couponCustomerPageCursors.clear();
    _lastCouponCustomerFilterSignature = '';
    couponCustomerCurrentPageIndex = 0;
  }
//   Future<List<CouponCustomersModel>> searchCouponCustomers({
//     required int page,
//     String? queryText,
//     String? regionQuery,
//     String? routeQuery,
//     String? customerCategoryQuery,
//     String? serviceDayQuery,
//     DateTime? fromDate,
//     DateTime? toDate,
//     String? staffType,
//     String? customerName,
//   }) async {
//     try {
//       final couponNameQuery = selectedCouponNameCustomerReport;
//       List<String> filtersList = [];
//
//       // Region filter
//       if (regionQuery != null &&
//           regionQuery.isNotEmpty &&
//           regionQuery != "Region" &&
//           regionQuery != "All") {
//         filtersList.add('REGION:"$regionQuery"');
//       }
//
//       // Route filter
//       if (routeQuery != null &&
//           routeQuery.isNotEmpty &&
//           routeQuery != "Route" &&
//           routeQuery != "All") {
//         filtersList.add('ROUTE_NUMBER:"$routeQuery"');
//       }
//
//       // Customer category filter
//       if (customerCategoryQuery != null &&
//           customerCategoryQuery.isNotEmpty &&
//           customerCategoryQuery != "Customer Type" &&
//           customerCategoryQuery != "All") {
//         filtersList.add('CUSTOMER_CATEGORY:"$customerCategoryQuery"');
//       }
//
//       // Delivery day filter
//       if (serviceDayQuery != null &&
//           serviceDayQuery.isNotEmpty &&
//           serviceDayQuery != "Service Day" &&
//           serviceDayQuery != "All") {
//         filtersList.add('DELIVERY_DAY:"$serviceDayQuery"');
//       }
//
//       // Staff Type filter
//       if (staffType != null &&
//           staffType.isNotEmpty &&
//           staffType != "Staff Type" &&
//           staffType != "All") {
//         filtersList.add('ADDED_ADMIN_TYPE:"$staffType"');
//       }
//
//       // Customer Name filter
//       if (customerName != null &&
//           customerName.isNotEmpty) {
//         filtersList.add('CUSTOMER_NAME:"$customerName"');
//       }
//
//       // Date range filter
//       if (fromDate != null && toDate != null) {
//         final fromMs = fromDate.millisecondsSinceEpoch;
//         final toMs = toDate.millisecondsSinceEpoch;
//         filtersList.add(
//             'ADDED_BY_DATE_MILLIS >= $fromMs AND ADDED_BY_DATE_MILLIS <= $toMs');
//       }
// // Apply in-memory coupon name filter if set
//       if (couponNameQuery != 'Coupon Name' && couponNameQuery.isNotEmpty) {
//         filtersList.add('COUPON_NAMES:"$couponNameQuery"');
//       }
//       // Ensure we only retrieve completed bills that have coupon data
//       filtersList.add('STATUS:"COMPLETED"');
//       filtersList.add('COUPON_COUNT > 0');
//
//       final filters = filtersList.join(' AND ');
//       debugPrint("📌 UI Algolia Filters: $filters, Page: $page");
//
//       final searchParams = SearchForHits(
//         indexName: 'bills filter',
//         query: queryText ?? "",
//         hitsPerPage: couponCustomerPageSize,
//         page: page,
//         filters: filters,
//       );
//
//       final response = await _couponCustomerClient.search(
//         searchMethodParams: SearchMethodParams(
//           requests: [searchParams],
//         ),
//       );
//
//       final result = response.results.first;
//       final hits = result['hits'] as List;
//
//       // Extract totals from Algolia response
//       couponCustomerDocCount = result['nbHits'] ?? hits.length;
//       couponCustomerTotalPages = result['nbPages'] ?? 1;
//
//       List<CouponCustomersModel> rawList = [];
//       for (var hit in hits) {
//         final mapped = Map<String, dynamic>.from(hit as Map);
//         if (mapped['COUPON_DATA'] != null && mapped['COUPON_DATA'].isNotEmpty) {
//           final models = CouponCustomersModel.fromMap(mapped);
//           for (var model in models) {
//             // Apply in-memory coupon name filter if set
//             if (couponNameQuery != 'Coupon Name' &&
//                 couponNameQuery.isNotEmpty) {
//               if (model.couponName.trim().toLowerCase() !=
//                   couponNameQuery.trim().toLowerCase()) {
//                 continue;
//               }
//             }
//             rawList.add(model);
//           }
//         }
//       }
//
//       // Sort by addedDate descending
//       rawList.sort((a, b) => b.addedDate.compareTo(a.addedDate));
//
//       // Group by customer to set display helpers (isFirstForCustomer, totalCouponBooks, serialNo)
//       Map<String, List<CouponCustomersModel>> grouped = {};
//       for (var model in rawList) {
//         grouped.putIfAbsent(model.customerId, () => []).add(model);
//       }
//
//       List<CouponCustomersModel> finalList = [];
//       int startingSerialNo = page * couponCustomerPageSize + 1;
//
//       grouped.forEach((customerId, coupons) {
//         final int totalCoupons = coupons.length;
//         for (int i = 0; i < coupons.length; i++) {
//           final model = coupons[i];
//           model.serialNo = startingSerialNo;
//           model.isFirstForCustomer = i == 0;
//           if (i == 0) {
//             model.totalCouponBooks = totalCoupons;
//           } else {
//             model.totalCouponBooks = 0;
//           }
//           finalList.add(model);
//         }
//         startingSerialNo++;
//       });
//
//       return finalList;
//     } catch (e, st) {
//       debugPrint("❌ Error in searchCouponCustomers: $e\n$st");
//       return [];
//     }
//   }

  bool hasCouponCustomerActiveFilters({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
  }) {
    return [
          queryText,
          regionQuery,
          routeQuery,
          customerCategoryQuery,
          serviceDayQuery,
          staffType,
          customerName,
        ].any(
          (e) =>
              e != null &&
              e.toString().trim().isNotEmpty &&
              e.toString() != "Region" &&
              e.toString() != "Route" &&
              e.toString() != "Customer Type" &&
              e.toString() != "Service Day" &&
              e.toString() != "Staff Type",
        ) ||
        (fromDate != null && toDate != null);
  }
  Future<void>     fetchInitialCouponCustomersApi({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    isLoadingCouponCustomer = true;
    notifyListeners();

    try {
      final couponNameQuery = selectedCouponNameCustomerReport;

      final hasFilters = hasCouponCustomerActiveFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerCategoryQuery: customerCategoryQuery,
        serviceDayQuery: serviceDayQuery,
        fromDate: fromDate,
        toDate: toDate,
        staffType: staffType,
        customerName: customerName,
      );

      if (!hasFilters) {
        isUsingCouponCustomerAlgolia = false;
        filterCouponCustomerList.clear();
        couponCustomerCurrentPageIndex = 0;
        couponCustomerTotalPages = 0;
        couponCustomerDocCount = 0;
        return;
      }

      final uri = Uri.parse('$backendUrl/api/coupon-customers/initial');

      final body = {
        'queryText': queryText,
        'regionQuery': regionQuery,
        'routeQuery': routeQuery,
        'customerCategoryQuery': customerCategoryQuery,
        'serviceDayQuery': serviceDayQuery,
        'fromDate': fromDate?.toIso8601String(),
        'toDate': toDate?.toIso8601String(),
        'staffType': staffType,
        'customerName': customerName,
        'couponNameQuery': couponNameQuery,
        'pageSize': couponCustomerPageSize,
      };

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode != 200) {
        debugPrint('fetchInitialCouponCustomers failed: ${response.statusCode} ${response.body}');
        return;
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;

      if (decoded['success'] != true) {
        debugPrint('fetchInitialCouponCustomers error: ${decoded['error']}');
        return;
      }

      isUsingCouponCustomerAlgolia = decoded['isUsingAlgolia'] ?? false;
      couponCustomerCurrentPageIndex = decoded['currentPage'] ?? 0;
      couponCustomerTotalPages = decoded['totalPages'] ?? 0;
      couponCustomerDocCount = decoded['docCount'] ?? 0;

      final List<dynamic> rawList = decoded['list'] ?? [];
      filterCouponCustomerList = rawList
          .expand((e) => CouponCustomersModel.fromMap(Map<String, dynamic>.from(e)))
          .toList();
      await _enrichCouponCustomerListWithBookNumbers(filterCouponCustomerList);
    } catch (e, st) {
      debugPrint('fetchInitialCouponCustomers exception: $e\n$st');
    } finally {
      isLoadingCouponCustomer = false;
      notifyListeners();
    }
  }
  Future<void> fetchInitialCouponCustomers({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    await fetchInitialCouponCustomersApi(
      queryText: queryText,
      regionQuery: regionQuery,
      routeQuery: routeQuery,
      customerCategoryQuery: customerCategoryQuery,
      serviceDayQuery: serviceDayQuery,
      fromDate: fromDate,
      toDate: toDate,
      staffType: staffType,
      customerName: customerName,
    );
  }
  Future<void> fetchCouponCustomerAtPageApi(
      int pageIndex, {
        String? queryText,
        String? regionQuery,
        String? routeQuery,
        String? customerCategoryQuery,
        String? serviceDayQuery,
        DateTime? fromDate,
        DateTime? toDate,
        String? staffType,
        String? customerName,
      }) async {
    if (pageIndex < 0 || (couponCustomerTotalPages > 0 && pageIndex >= couponCustomerTotalPages)) return;

    isLoadingCouponCustomer = true;
    notifyListeners();

    try {
      final couponNameQuery = selectedCouponNameCustomerReport;

      final uri = Uri.parse('$backendUrl/api/coupon-customers/page');

      final body = {
        'pageIndex': pageIndex,
        'queryText': queryText,
        'regionQuery': regionQuery,
        'routeQuery': routeQuery,
        'customerCategoryQuery': customerCategoryQuery,
        'serviceDayQuery': serviceDayQuery,
        'fromDate': fromDate?.toIso8601String(),
        'toDate': toDate?.toIso8601String(),
        'staffType': staffType,
        'customerName': customerName,
        'couponNameQuery': couponNameQuery,
        'pageSize': couponCustomerPageSize,
      };

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode != 200) {
        debugPrint('fetchCouponCustomerAtPage failed: ${response.statusCode} ${response.body}');
        return;
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;

      if (decoded['success'] != true) {
        debugPrint('fetchCouponCustomerAtPage error: ${decoded['error']}');
        return;
      }

      couponCustomerCurrentPageIndex = decoded['currentPage'] ?? pageIndex;
      couponCustomerTotalPages = decoded['totalPages'] ?? couponCustomerTotalPages;
      couponCustomerDocCount = decoded['docCount'] ?? couponCustomerDocCount;

      final List<dynamic> rawList = decoded['list'] ?? [];
      filterCouponCustomerList = rawList
          .expand((e) => CouponCustomersModel.fromMap(Map<String, dynamic>.from(e)))
          .toList();
      await _enrichCouponCustomerListWithBookNumbers(filterCouponCustomerList);
    } catch (e, st) {
      debugPrint('fetchCouponCustomerAtPage exception: $e\n$st');
    } finally {
      isLoadingCouponCustomer = false;
      notifyListeners();
    }
  }
  Future<void> fetchCouponCustomerAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerCategoryQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    await fetchCouponCustomerAtPageApi(
      pageIndex,
      queryText: queryText,
      regionQuery: regionQuery,
      routeQuery: routeQuery,
      customerCategoryQuery: customerCategoryQuery,
      serviceDayQuery: serviceDayQuery,
      fromDate: fromDate,
      toDate: toDate,
      staffType: staffType,
      customerName: customerName,
    );
  }

  void refreshCouponCustomerReport(AdminProvider adminPro) {
    _selectedRouteNoForReport = '';
    selectedMissingAdjustFilter = '';
    adminPro.selectedStaffTypeReport='';
    selectProduct = '';
    adminPro.selectedRegionForCustomerReport = '';
    adminPro.fromCustomerReportDate = null;
    adminPro.toCustomerReportDate = null;
    selectedCouponCustomerForReport = '';
    selectedCouponCustomerReport = '';
    couponCustomerSearchController.clear();
    filterCouponCustomerList.clear();
    couponCustomerCurrentPageIndex = 0;
    couponCustomerTotalPages = 0;
    couponCustomerDocCount = 0;
    isUsingCouponCustomerAlgolia = false;
    selectedCouponNameCustomerReport = '';

    notifyListeners();
  }

  void refreshCouponCustomerReportBM(BranchManagerProvider adminPro) {
    _selectedRouteNoForReport = '';
    selectedMissingAdjustFilter = '';
    selectProduct = '';
    adminPro.selectedRegionForCustomerReport = '';
    fromDate = null;
    toDate = null;
    couponCustomerSearchController.clear();
    filterCouponCustomerList.clear();
    couponCustomerCurrentPageIndex = 0;
    couponCustomerTotalPages = 0;
    couponCustomerDocCount = 0;
    isUsingCouponCustomerAlgolia = false;
    selectedCouponNameCustomerReport = 'Coupon Name';
    notifyListeners();
  }

  bool _isDownloadingCustomerCsv = false;
  bool get isDownloadingCustomerCsv => _isDownloadingCustomerCsv;

  /// Fetches all coupon customer data from Algolia using batch pagination
  /// while preserving all active filters (region, route, customer category, service day, date range, search query).
  Future<List<CouponCustomersModel>> fetchAllCouponCustomersDataForExport({
    required String regionQuery,
    required DateTime? fromDate,
    required DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    print("🚀 fetchAllCouponCustomersDataForExport started (Algolia version)");

    final routeQuery = selectedRouteNoForReport;
    final customerCategory = selectedCouponCustomerReport;
    final serviceDayQuery = selectedCouponCustomerForReport;
    final queryText = couponCustomerSearchController.text.trim();
    final couponNameQuery = selectedCouponNameCustomerReport;

    List<String> filtersList = [];

    // Region filter
    if (regionQuery.isNotEmpty &&
        regionQuery != "Region" &&
        regionQuery != "All") {
      filtersList.add('REGION:"$regionQuery"');
    }

    // Route filter
    if (routeQuery.isNotEmpty && routeQuery != "Route" && routeQuery != "All") {
      filtersList.add('ROUTE_NUMBER:"$routeQuery"');
    }

    // Customer category filter
    if (customerCategory.isNotEmpty &&
        customerCategory != "Customer Type" &&
        customerCategory != "All") {
      filtersList.add('CUSTOMER_CATEGORY:"$customerCategory"');
    }

    // Delivery day filter
    if (serviceDayQuery.isNotEmpty &&
        serviceDayQuery != "Service Day" &&
        serviceDayQuery != "All") {
      filtersList.add('DELIVERY_DAY:"$serviceDayQuery"');
    }

    // Staff Type filter
    if (staffType != null &&
        staffType.isNotEmpty &&
        staffType != "Staff Type" &&
        staffType != "All") {
      filtersList.add('ADDED_ADMIN_TYPE:"$staffType"');
    }

    // Customer Name filter
    if (customerName != null &&
        customerName.isNotEmpty) {
      filtersList.add('CUSTOMER_NAME:"$customerName"');
    }

    // Date range filter
    if (fromDate != null && toDate != null) {
      final fromMs = fromDate.millisecondsSinceEpoch;
      final toMs = toDate.millisecondsSinceEpoch;
      filtersList.add(
          'ADDED_BY_DATE_MILLIS >= $fromMs AND ADDED_BY_DATE_MILLIS <= $toMs');
    }

    // Ensure we only retrieve completed bills that have coupon data
    filtersList.add('STATUS:"COMPLETED"');
    filtersList.add('COUPON_COUNT > 0');

    final filters = filtersList.join(' AND ');
    print("📌 Export Algolia Filters: $filters");

    List<CouponCustomersModel> rawList = [];
    int page = 0;
    bool hasMore = true;
    const int hitsPerPage = 1000;

    try {
      while (hasMore) {
        final searchParams = SearchForHits(
          indexName: 'deposit report in report admin',
          query: queryText,
          hitsPerPage: hitsPerPage,
          page: page,
          filters: filters,
        );

        final response = await _couponCustomerClient.search(
          searchMethodParams: SearchMethodParams(
            requests: [searchParams],
          ),
        );

        final result = response.results.first;
        final hits = result['hits'] as List;

        print("📥 Fetched Algolia page $page with ${hits.length} hits.");

        for (var hit in hits) {
          final mapped = Map<String, dynamic>.from(hit as Map);
          if (mapped['COUPON_DATA'] != null &&
              mapped['COUPON_DATA'].isNotEmpty) {
            final models = CouponCustomersModel.fromMap(mapped);
            for (var model in models) {
              // Apply in-memory coupon name filter if set
              if (couponNameQuery != 'Coupon Name' &&
                  couponNameQuery.isNotEmpty) {
                if (model.couponName.trim().toLowerCase() !=
                    couponNameQuery.trim().toLowerCase()) {
                  continue;
                }
              }
              rawList.add(model);
            }
          }
        }

        if (hits.length < hitsPerPage) {
          hasMore = false;
        } else {
          page++;
        }
      }

      // Sort by addedDate descending
      rawList.sort((a, b) => b.addedDate.compareTo(a.addedDate));

      // Group by customer to set display helpers (isFirstForCustomer, totalCouponBooks, serialNo)
      Map<String, List<CouponCustomersModel>> grouped = {};
      for (var model in rawList) {
        grouped.putIfAbsent(model.customerId, () => []).add(model);
      }

      List<CouponCustomersModel> finalList = [];
      int startingSerialNo = 1;

      grouped.forEach((customerId, coupons) {
        final int totalCoupons = coupons.length;
        for (int i = 0; i < coupons.length; i++) {
          final model = coupons[i];
          model.serialNo = startingSerialNo;
          model.isFirstForCustomer = i == 0;
          if (i == 0) {
            model.totalCouponBooks = totalCoupons;
          } else {
            model.totalCouponBooks = 0;
          }
          finalList.add(model);
        }
        startingSerialNo++;
      });

      print(
          "✅ fetchAllCouponCustomersDataForExport processed (Algolia). Total models: ${finalList.length}");
      return finalList;
    } catch (e, st) {
      print("❌ Error in fetchAllCouponCustomersDataForExport: $e\n$st");
      rethrow;
    }
  }
  Future<void> downloadFilteredCustomerConsumptionAsCsvWebApi({
    required String regionQuery,
    required DateTime? fromDate,
    required DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    if (_isDownloadingCustomerCsv) {
      debugPrint('⏳ Download already in progress...');
      return;
    }

    _isDownloadingCustomerCsv = true;
    notifyListeners();

    try {
      debugPrint("🔍 Excel Download started - ${DateTime.now()}");

      final routeQuery = selectedRouteNoForReport;
      final customerCategory = selectedCouponCustomerReport;
      final serviceDayQuery = selectedCouponCustomerForReport;
      final queryText = couponCustomerSearchController.text.trim();
      final couponNameQuery = selectedCouponNameCustomerReport;

      // ---------------- BUILD QUERY PARAMS ----------------
      final Map<String, String> queryParams = {};

      if (regionQuery.isNotEmpty && regionQuery != "Region" && regionQuery != "All") {
        queryParams['regionQuery'] = regionQuery;
      }

      if (routeQuery.isNotEmpty && routeQuery != "Route" && routeQuery != "All") {
        queryParams['routeQuery'] = routeQuery;
      }

      if (customerCategory.isNotEmpty &&
          customerCategory != "Customer Type" &&
          customerCategory != "All") {
        queryParams['customerCategory'] = customerCategory;
      }

      if (serviceDayQuery.isNotEmpty &&
          serviceDayQuery != "Service Day" &&
          serviceDayQuery != "All") {
        queryParams['serviceDayQuery'] = serviceDayQuery;
      }

      if (staffType != null && staffType.isNotEmpty && staffType != "Staff Type" && staffType != "All") {
        queryParams['staffType'] = staffType;
      }

      if (customerName != null && customerName.isNotEmpty) {
        queryParams['customerName'] = customerName;
      }

      if (couponNameQuery.isNotEmpty && couponNameQuery != "Coupon Name") {
        queryParams['couponNameQuery'] = couponNameQuery;
      }

      if (queryText.isNotEmpty) {
        queryParams['queryText'] = queryText;
      }

      if (fromDate != null && toDate != null) {
        queryParams['fromDate'] = fromDate.toIso8601String();
        queryParams['toDate'] = toDate.toIso8601String();
      }

      final uri = Uri.parse('$backendUrl/api/coupon-customers/report/customer-consumption-report/excel-direct')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API: $uri");

      // ---------------- CALL API & DOWNLOAD FILE (WEB) ----------------
      if (kIsWeb) {
        final response = await http.get(uri);

        if (response.statusCode != 200) {
          debugPrint('❌ Excel download failed: ${response.statusCode} ${response.body}');
          throw Exception('Failed to download report (${response.statusCode})');
        }

        final bytes = response.bodyBytes;

        // Try to pull the filename the server suggested, else fall back
        String fileName =
            "customer_consumption_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";
        final contentDisposition = response.headers['content-disposition'];
        if (contentDisposition != null) {
          final match = RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
          if (match != null && match.group(1) != null) {
            fileName = match.group(1)!;
          }
        }

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );

        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..style.display = 'none'
          ..download = fileName;

        html.document.body?.children.add(anchor);
        anchor.click();
        anchor.remove();
        html.Url.revokeObjectUrl(url);
      }

      debugPrint("✅ Excel Download completed");
    } catch (e, st) {
      debugPrint('❌ Error downloading Excel: $e\n$st');
    } finally {
      _isDownloadingCustomerCsv = false;
      notifyListeners();
    }
  }
  Future<void> downloadFilteredCustomerConsumptionAsCsvWeb({
    required String regionQuery,
    required DateTime? fromDate,
    required DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    if (_isDownloadingCustomerCsv) {
      debugPrint('⏳ Download already in progress...');
      return;
    }

    _isDownloadingCustomerCsv = true;
    notifyListeners();

    try {
      debugPrint("🔍 Excel Download started - ${DateTime.now()}");

      final exportList = await fetchAllCouponCustomersDataForExport(
        regionQuery: regionQuery,
        fromDate: fromDate,
        toDate: toDate,
        staffType: staffType,
        customerName: customerName,
      );

      final excel = Excel.createExcel();
      final sheet = excel['Customer Consumption Report'];
      excel.setDefaultSheet('Customer Consumption Report');

      if (excel.tables.keys.contains('Sheet1')) {
        try {
          excel.delete('Sheet1');
        } catch (e) {}
      }

      /// Title
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
          .value = 'Customer Consumption Report';

      /// Date
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
          .value = 'Date: ${DateFormat('dd/MM/yyyy').format(DateTime.now())}';

      /// Headers
      final headers = [
        "SL",
        "Date",
        "Region",
        "Route",
        "Coupon Name",
        "Coupon Number",
        "Total Coupon Books",
        "Customer Type",
        "Customer Name",
        "Customer ID",
        "Phone Number",
        "Service Day",
        "DSR Bottles",
      ];

      /// Header Styling
      for (int i = 0; i < headers.length; i++) {
        final cell = sheet.cell(
          CellIndex.indexByColumnRow(
            columnIndex: i,
            rowIndex: 3,
          ),
        );

        cell.value = headers[i];
        cell.cellStyle = CellStyle(
          bold: true,
          horizontalAlign: HorizontalAlign.Center,
          backgroundColorHex: "#D9D9D9",
        );
      }

      /// Data Rows
      int row = 4;
      int serial = 1;

      for (final customer in exportList) {
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
            .value = serial.toString();

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
            .value = DateFormat('dd/MM/yyyy').format(customer.addedDate);

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value = customer.regionName ?? '';

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
            .value = customer.route ?? '';

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
            .value = customer.couponName ?? '';

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
            .value = customer.couponNumber;

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
            .value = customer.totalCouponBooks?.toString() ?? '';

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
            .value = customer.customerCategory ?? '';

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
            .value = customer.customerName ?? '';

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
            .value = customer.customerId ?? '';

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
            .value = customer.customerPhone ?? '';

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
            .value = customer.deliveryDay.join(', ');

        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
            .value = customer.dsrBottles?.toString() ?? '';

        row++;
        serial++;
      }

      /// Column Widths
      for (int i = 0; i < headers.length; i++) {
        sheet.setColWidth(i, 20);
      }

      /// Save Excel
      final bytes = excel.encode();

      if (kIsWeb && bytes != null) {
        final fileName =
            "customer_consumption_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );

        final url = html.Url.createObjectUrlFromBlob(blob);

        final anchor = html.AnchorElement(href: url)
          ..style.display = 'none'
          ..download = fileName;

        html.document.body?.children.add(anchor);
        anchor.click();
        anchor.remove();
        html.Url.revokeObjectUrl(url);
      }

      debugPrint("✅ Excel Download completed");
    } catch (e, st) {
      debugPrint('❌ Error generating Excel: $e\n$st');
    } finally {
      _isDownloadingCustomerCsv = false;
      notifyListeners();
    }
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

    if (toDate != null && normalizedFrom.isAfter(toDate!)) {
      _showError(context, 'From date cannot be after To date');
      return;
    }

    fromDate = normalizedFrom;
    notifyListeners();
  }

  Future<void> selectDateFilter(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            bool isManual = false;

            final fromController = TextEditingController(
              text: fromDate != null
                  ? "${fromDate!.day.toString().padLeft(2, '0')}/${fromDate!.month.toString().padLeft(2, '0')}/${fromDate!.year}"
                  : "",
            );
            final toController = TextEditingController(
              text: toDate != null
                  ? "${toDate!.day.toString().padLeft(2, '0')}/${toDate!.month.toString().padLeft(2, '0')}/${toDate!.year}"
                  : "",
            );

            DateTime? pickedFrom;
            DateTime? pickedTo;

            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Select Date Range",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isManual ? Icons.calendar_today : Icons.edit,
                      color: Colors.blue,
                    ),
                    onPressed: () => setState(() => isManual = !isManual),
                  ),
                ],
              ),
              content: SizedBox(
                height: 350,
                width: 350,
                child: isManual
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 10),
                          TextField(
                            controller: fromController,
                            keyboardType: TextInputType.datetime,
                            decoration: InputDecoration(
                              labelText: "From Date (DD/MM/YYYY)",
                              hintText: "DD/MM/YYYY",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          TextField(
                            controller: toController,
                            keyboardType: TextInputType.datetime,
                            decoration: InputDecoration(
                              labelText: "To Date (DD/MM/YYYY)",
                              hintText: "DD/MM/YYYY",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      )
                    : SfDateRangePicker(
                        selectionMode: DateRangePickerSelectionMode.range,
                        onSelectionChanged:
                            (DateRangePickerSelectionChangedArgs args) {
                          if (args.value is PickerDateRange) {
                            pickedFrom =
                                (args.value as PickerDateRange).startDate;
                            pickedTo = (args.value as PickerDateRange).endDate;
                          }
                        },
                        initialSelectedRange: PickerDateRange(
                          fromDate,
                          toDate,
                        ),
                        maxDate: DateTime.now(),
                        headerStyle: const DateRangePickerHeaderStyle(
                          textStyle: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        monthViewSettings:
                            const DateRangePickerMonthViewSettings(
                          firstDayOfWeek: 1,
                        ),
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    fromDate = null;
                    toDate = null;
                    notifyListeners();

                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Clear",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    DateTime? start;
                    DateTime? end;

                    if (isManual) {
                      try {
                        List<String> d1 = fromController.text.split('/');
                        List<String> d2 = toController.text.split('/');

                        if (d1.length == 3 && d2.length == 3) {
                          start = DateTime(
                            int.parse(d1[2]),
                            int.parse(d1[1]),
                            int.parse(d1[0]),
                          );
                          end = DateTime(
                            int.parse(d2[2]),
                            int.parse(d2[1]),
                            int.parse(d2[0]),
                            23,
                            59,
                            59,
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                                  Text("Invalid date format! Use DD/MM/YYYY"),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text("Invalid date format! Use DD/MM/YYYY"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                    } else {
                      start = pickedFrom;
                      end = pickedTo ?? pickedFrom;
                      if (start != null) {
                        start = DateTime(start.year, start.month, start.day);
                      }
                      if (end != null) {
                        end =
                            DateTime(end.year, end.month, end.day, 23, 59, 59);
                      }
                    }

                    if (start != null && end != null) {
                      fromDate = start;
                      toDate = end;
                      notifyListeners();
                    }

                    Navigator.pop(context);
                  },
                  child: const Text(
                    "OK",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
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

    if (fromDate != null && normalizedTo.isBefore(fromDate!)) {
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
  Future<void> downloadFilteredMissingAdjustmentAsExcelWebApi({
    String? regionQuery,
    String? routeQuery,
    String? productCategory,
    String? quantity,
    String? staff,
    String? staffType,
    String? status,
    String? approvalStatus,
    String? queryText,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    try {
      // 🔧 Build query params (only include non-empty / meaningful values)
      final Map<String, String> queryParams = {};

      if (regionQuery != null && regionQuery.trim().isNotEmpty && regionQuery != 'Region') {
        queryParams['regionQuery'] = regionQuery;
      }
      if (routeQuery != null && routeQuery.trim().isNotEmpty && routeQuery != 'Route') {
        queryParams['routeQuery'] = routeQuery;
      }
      if (productCategory != null && productCategory.trim().isNotEmpty && productCategory != 'Product') {
        queryParams['productCategory'] = productCategory;
      }
      if (quantity != null && quantity.trim().isNotEmpty) {
        queryParams['quantity'] = quantity;
      }
      if (staff != null && staff.trim().isNotEmpty && staff != 'Staff Name') {
        queryParams['staff'] = staff;
      }
      if (staffType != null && staffType.trim().isNotEmpty && staffType != 'Staff Type') {
        queryParams['staffType'] = staffType;
      }
      if (status != null && status.trim().isNotEmpty) {
        queryParams['status'] = status;
      }
      if (approvalStatus != null && approvalStatus.trim().isNotEmpty) {
        queryParams['approvalStatus'] = approvalStatus;
      }
      if (queryText != null && queryText.trim().isNotEmpty) {
        queryParams['queryText'] = queryText.trim();
      }
      if (fromDate != null) {
        final start = DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0, 0);
        queryParams['fromDate'] = start.toIso8601String();
        queryParams['startDate'] = start.toIso8601String();
      }
      if (toDate != null) {
        final end = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999);
        queryParams['toDate'] = end.toIso8601String();
        queryParams['endDate'] = end.toIso8601String();
      }

      final uri = Uri.parse('$backendUrl/api/company-adjustment/report/shortage-excess-report-excel')
          .replace(queryParameters: queryParams);

      debugPrint('📡 Requesting report: $uri');


      final response = await http.get(uri);

      if (response.statusCode != 200) {
        debugPrint('❌ API error: ${response.statusCode} ${response.body}');
        return;
      }

      final Uint8List bytes = response.bodyBytes;
      final fileName =
          'Company_Adjustment_Report_${DateTime.now().millisecondsSinceEpoch}.xlsx';

      if (kIsWeb) {
        // 💾 Web: trigger browser download via Blob
        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute('download', fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {


        // Optionally open it with the `open_file` package:
        // await OpenFile.open(file.path);
      }
    } catch (e, st) {
      debugPrint('❌ Error downloading Shortage/Excess report: $e\n$st');
    }
  }

  Future<void> downloadFilteredMissingAdjustmentAsExcelWeb(
    List<MissingAdjustmentModel> missingList,
    DateTime? fromMissingDate,
    DateTime? toMissingDate,
  ) async {
    final excel = Excel.createExcel();
    final sheet = excel['Sheet1'];

    // 🧾 Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
        'Missing Adjustment Report';

    // 📅 Date Range
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1)).value =
        'Date Range: ${fromMissingDate != null && toMissingDate != null ? '${DateFormat('dd/MM/yyyy').format(fromMissingDate)} - ${DateFormat('dd/MM/yyyy').format(toMissingDate)}' : '-'}';

    // 🏷️ Headers
    final headers = [
      'SL',
      'Region',
      'Route',
      'Date & Time',
      'Staff Name',
      'Product',
      'Quantity',
      'Amount',
      'Status',
      'Remark',
    ];

    for (var i = 0; i < headers.length; i++) {
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];

      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .cellStyle = CellStyle(
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        backgroundColorHex: "#D9D9D9",
      );

      sheet.setColAutoFit(i);
    }

    // 📊 Fill Data
    var row = 4;
    var serial = 1;

    for (var missing in missingList) {
      if (missing.otherProducts.isEmpty) {
        // No products → still show a row
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
            .value = serial;
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
            .value = missing.regionName;
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value = missing.routeNumbers.join(', ');
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
            .value = DateFormat('dd/MM/yyyy hh:mm a').format(missing.addedDate);
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
            .value = missing.addedByName;
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
            .value = '-';
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
            .value = '-';
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
            .value = '-';
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
            .value = missing.status;
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
            .value = missing.remark;
        row++;
        serial++;
      } else {
        // Multiple products
        for (var product in missing.otherProducts) {
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
              .value = serial;
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
              .value = missing.regionName;
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
              .value = missing.routeNumbers.join(', ');
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
              .value = DateFormat(
                  'dd/MM/yyyy hh:mm a')
              .format(missing.addedDate);
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
              .value = missing.addedByName;
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
              .value = product.productName;
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
              .value = product.quantity.toString();
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
              .value = product.price.toStringAsFixed(2);
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
              .value = missing.status;
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
              .value = missing.remark;
          row++;
          serial++;
        }
      }
    }

    // 💾 Save and Download
    try {
      final bytes = excel.encode();
      if (kIsWeb && bytes != null) {
        final fileName =
            "missing_adjustment_report_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.xlsx";

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      debugPrint('❌ Error generating Excel: $e');
    }
  }

  ///
  ///lost adjustment report
  TextEditingController lostAdjustmentSearchController =
      TextEditingController();

  List<LostAdjustmentCustomerReportModel> lostAdjustmentReportList = [];
  List<LostAdjustmentCustomerReportModel> filteredLostAdjustmentReportList = [];

  int lostAdjustmentPageSize = 100;
  int lostAdjustmentCurrentPageIndex = 0;
  int lostAdjustmentTotalPages = 0;
  int lostAdjustmentDocCount = 0;

  bool isUsingLostAdjustmentAlgolia = false;
  bool isLoadingLostAdjustment = false;

  static final SearchClient _lostAdjustmentClient = SearchClient(
      appId: 'XV2UFU1W8C', apiKey: '468a3d4be710482f82903645428056b7');

  bool hasLostAdjustmentActiveFilters({
    String? queryText,
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? deliveryDay,
    String? staff,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? product,
  }) {
    return [
      queryText,
      regionQuery,
      customerTypeQuery,
      routeNumber,
      staff,
      deliveryDay,
      fromDate,
      toDate,
      (staffType != null && staffType != 'Staff Type') ? staffType : null,
      (product != null && product != 'Product' && product != 'All') ? product : null,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  void assignLostSerialNumbers(List<LostAdjustmentCustomerReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }

  // Future<List<LostAdjustmentCustomerReportModel>> searchLostAdjustment({
  //   String? queryText,
  //   String? regionQuery,
  //   String? customerTypeQuery,
  //   String? routeNumber,
  //   String? deliveryDay,
  //   String? staff,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   String? staffType,
  //   int page = 0,
  // }) async {
  //   try {
  //     debugPrint('🔍 ===== searchLostAdjustment START =====');
  //     final filterableFields = <String, dynamic?>{
  //       'FROM': "LOST_ADJUSTMENT",
  //       'CALLED_STATUS': "Completed",
  //       'CALL_TYPE': "LostAdjustment",
  //       'REGION': (regionQuery != null && regionQuery != "Region")
  //           ? regionQuery
  //           : null,
  //       'CUSTOMER_CATEGORY':
  //           (customerTypeQuery != null && customerTypeQuery != "Customer Type")
  //               ? customerTypeQuery
  //               : null,
  //       'ROUTE': (routeNumber != null &&
  //               routeNumber.trim().isNotEmpty &&
  //               routeNumber != "Route")
  //           ? routeNumber
  //           : null,
  //       'DELIVERY_DAY': (deliveryDay == null || deliveryDay == "Service Day")
  //           ? null
  //           : deliveryDay,
  //       // Sales Executive or Sales Man merged logic
  //       'CUSTOMER_NAME': (() {
  //         if (staff != null && staff != "customer name" && staff.trim().isNotEmpty) {
  //           return staff;
  //         }
  //         return null;
  //       })(),
  //       'ADDED_ADMIN_TYPE': (staffType == null ||
  //               staffType == 'Staff Type' ||
  //               staffType.trim().isEmpty)
  //           ? null
  //           : staffType,
  //     };
  //
  //     List<String> filtersList = [];
  //     filterableFields.forEach((key, value) {
  //       if (value != null && value.trim().isNotEmpty) {
  //         filtersList.add('$key:"$value"');
  //       }
  //     });
  //     if (fromDate != null && toDate != null) {
  //       final from = fromDate.millisecondsSinceEpoch;
  //       final to = toDate.millisecondsSinceEpoch;
  //       filtersList.add('CREATED_AT >= $from AND CREATED_AT <= $to');
  //     }
  //     final filters = filtersList.join(' AND ');
  //
  //     if (filters.isEmpty && (queryText == null || queryText.trim().isEmpty)) {
  //       print(
  //           "⚠️ No filters and no queryText — skipping Algolia shifted customers request.");
  //       return [];
  //     }
  //
  //     print("📌 Final Filters sent to shifted customers Algolia: $filters");
  //     debugPrint(filters);
  //
  //     final params = SearchForHits(
  //       indexName: 'shifted customer report search',
  //       query: queryText?.trim() ?? '',
  //       hitsPerPage: lostAdjustmentPageSize,
  //       page: page,
  //       filters: filters,
  //     );
  //
  //     final response = await _lostAdjustmentClient.search(
  //       searchMethodParams: SearchMethodParams(requests: [params]),
  //     );
  //
  //     final result = response.results.first;
  //     final hits = result['hits'] as List;
  //
  //     lostAdjustmentDocCount = result['nbHits'];
  //     lostAdjustmentTotalPages = result['nbPages'];
  //     lostAdjustmentCurrentPageIndex = result['page'];
  //     // 🔥 FILTER ONLY DOCUMENTS THAT HAVE LOST_PRODUCTS_NOT_GIVEN MAP
  //     final filteredHits = hits.where((hit) {
  //       final map = Map<String, dynamic>.from(hit as Map);
  //
  //       if (!map.containsKey('LOST_PRODUCTS_NOT_GIVEN')) {
  //         return false;
  //       }
  //
  //       final lostMap = map['LOST_PRODUCTS_NOT_GIVEN'];
  //
  //       if (lostMap == null) return false;
  //
  //       if (lostMap is Map && lostMap.isEmpty) return false;
  //
  //       return true;
  //     }).toList();
  //
  //     /// 🔥 Convert to Model
  //     return filteredHits
  //         .map((hit) => LostAdjustmentCustomerReportModel.fromMap(
  //               Map<String, dynamic>.from(hit as Map),
  //             ))
  //         .toList();
  //   } catch (e, st) {
  //     print("❌ Algolia ShiftedCustomer search error: $e\n$st");
  //     return [];
  //   }
  // }

// ---------------- PUBLIC PAGINATION STATE (Lost Adjustment) ----------------
// Read after calling searchLostAdjustment() to drive pagination UI.

// ---------------- CURSOR CACHE (Path B only) ----------------
// Maps page number -> the last RAW DocumentSnapshot consumed to produce
// that page (i.e. after client-side LOST_PRODUCTS_NOT_GIVEN filtering has
// already trimmed the returned list down to hitsPerPage items). Cleared
// whenever the filter set changes, since a new filter set means a new
// result ordering and old cursors are no longer valid.
  final Map<int, DocumentSnapshot<Map<String, dynamic>>> _lostAdjustmentPageCursors = {};
  String _lastLostAdjustmentFilterSignature = '';

  String _buildLostAdjustmentFilterSignature({
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? deliveryDay,
    String? staff,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? product,
  }) {
    return [
      regionQuery,
      customerTypeQuery,
      routeNumber,
      deliveryDay,
      staff,
      fromDate?.toIso8601String(),
      toDate?.toIso8601String(),
      staffType,
      product,
    ].join('|');
  }

  Future<void> fetchInitialLostAdjustmentReport({
    String? queryText,
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? deliveryDay,
    String? staff,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? product,
  }) async {
    isLoadingLostAdjustment = true;
    notifyListeners();
    try {
      final hasFilters = hasLostAdjustmentActiveFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        deliveryDay: deliveryDay,
        staff: staff,
        customerTypeQuery: customerTypeQuery,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
        staffType: staffType,
        product: product,
      );

      if (!hasFilters) {
        isUsingLostAdjustmentAlgolia = false;
        lostAdjustmentReportList.clear();
        filteredLostAdjustmentReportList.clear();
        lostAdjustmentCurrentPageIndex = 0;
        lostAdjustmentTotalPages = 0;
        lostAdjustmentDocCount = 0;
        resetLostAdjustmentPaginationCursors();
      } else {
        // Whether we end up on Algolia or the Firestore cursor path is
        // decided inside searchLostAdjustment() based on queryText.
        isUsingLostAdjustmentAlgolia =
            queryText != null && queryText.trim().isNotEmpty;
        lostAdjustmentCurrentPageIndex = 0;

        final results = await searchLostAdjustment(
          staff: staff,
          deliveryDay: deliveryDay,
          queryText: queryText,
          regionQuery: regionQuery,
          customerTypeQuery: customerTypeQuery,
          routeNumber: routeNumber,
          fromDate: fromDate,
          toDate: toDate,
          staffType: staffType,
          product: product,
          page: 0,
        );
        assignLostSerialNumbers(results,
            start: lostAdjustmentCurrentPageIndex * lostAdjustmentPageSize + 1);
        _processFetchedDataForLostAdjustment(results);
      }
    } finally {
      isLoadingLostAdjustment = false;
      notifyListeners();
    }
  }

// ==================================================================
// DISPATCHER — mirrors searchCancelledDsr(): queryText present -> Algolia
// (with Firestore in-memory fallback); queryText empty -> Firestore
// cursor-based pagination against CUSTOMER_CARE_LOGS.
// ==================================================================
  Future<List<LostAdjustmentCustomerReportModel>> searchLostAdjustment({
    String? queryText,
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? deliveryDay,
    String? staff,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? product,
    int page = 0,
    int? hitsPerPage,
  }) async {
    isLoadingLostAdjustment = true;
    notifyListeners();
    try {
      final queryParams = <String, String>{
        'page': page.toString(),
        'pageSize': (hitsPerPage ?? lostAdjustmentPageSize).toString(),
        if (queryText != null && queryText.trim().isNotEmpty)
          'queryText': queryText.trim(),
        if (regionQuery != null && regionQuery != "Region" && regionQuery.trim().isNotEmpty)
          'regionQuery': regionQuery.trim(),
        if (routeNumber != null && routeNumber != "Route" && routeNumber.trim().isNotEmpty)
          'routeNumber': routeNumber.trim(),
        if (customerTypeQuery != null && customerTypeQuery != "Customer Type" && customerTypeQuery.trim().isNotEmpty)
          'customerTypeQuery': customerTypeQuery.trim(),
        if (deliveryDay != null && deliveryDay != "Service Day" && deliveryDay.trim().isNotEmpty)
          'deliveryDay': deliveryDay.trim(),
        if (staff != null && staff != "Staff Name" && staff != "customer name" && staff.trim().isNotEmpty)
          'staff': staff.trim(),
        if (staffType != null && staffType != "Staff Type" && staffType.trim().isNotEmpty)
          'staffType': staffType.trim(),
        if (product != null && product != "Product" && product != "All" && product.trim().isNotEmpty)
          'product': product.trim(),
        if (fromDate != null) ...{
          'fromDate': "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}",
          'startDate': DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0, 0).toIso8601String(),
        },
        if (toDate != null) ...{
          'toDate': "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}",
          'endDate': DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999).toIso8601String(),
        },
      };

      final uri = Uri.parse('$backendUrl/api/admin/lost-adjustment-report-bigquery')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true) {
          final List<dynamic> rawList = decoded['data'] ?? [];
          final results = rawList.map((e) {
            return LostAdjustmentCustomerReportModel.fromMap(Map<String, dynamic>.from(e));
          }).toList();

          lostAdjustmentDocCount = decoded['totalCount'] ?? results.length;
          final pSize = hitsPerPage ?? lostAdjustmentPageSize;
          lostAdjustmentTotalPages = decoded['totalPages'] ??
              ((lostAdjustmentDocCount / pSize).ceil().clamp(1, 1 << 31));
          lostAdjustmentCurrentPageIndex = page;

          assignLostSerialNumbers(results,
              start: (page * pSize) + 1);
          debugPrint("fetch lost adjustment from BigQuery successfully");
          return results;
        } else {
          debugPrint("❌ BigQuery response error: ${decoded['message']}");
        }
      } else {
        debugPrint("❌ BigQuery HTTP error ${response.statusCode}: ${response.body}");
      }
    } catch (e, st) {
      debugPrint("❌ BigQuery search error (LostAdjustment): $e\n$st");
    } finally {
      isLoadingLostAdjustment = false;
      notifyListeners();
    }

    return [];
  }

// ==================================================================
// PATH A: queryText IS PROVIDED — Algolia search, with Firestore
// in-memory fallback if Algolia fails or returns 0 hits.
// ==================================================================
  Future<List<LostAdjustmentCustomerReportModel>> _searchLostAdjustmentWithAlgolia({
    required String queryText,
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? deliveryDay,
    String? staff,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    required int page,
    int? hitsPerPage,
  }) async {
    try {
      debugPrint('🔍 ===== _searchLostAdjustmentWithAlgolia START =====');
      final filterableFields = <String, dynamic?>{
        'FROM': "LOST_ADJUSTMENT",
        'CALLED_STATUS': "Completed",
        'CALL_TYPE': "LostAdjustment",
        'REGION': (regionQuery != null && regionQuery != "Region")
            ? regionQuery
            : null,
        'CUSTOMER_CATEGORY':
        (customerTypeQuery != null && customerTypeQuery != "Customer Type")
            ? customerTypeQuery
            : null,
        'ROUTE': (routeNumber != null &&
            routeNumber.trim().isNotEmpty &&
            routeNumber != "Route")
            ? routeNumber
            : null,
        'DELIVERY_DAY': (deliveryDay == null || deliveryDay == "Service Day")
            ? null
            : deliveryDay,
        'CUSTOMER_NAME': (staff != null &&
            staff != "customer name" &&
            staff.trim().isNotEmpty)
            ? staff
            : null,
        'ADDED_ADMIN_TYPE': (staffType == null ||
            staffType == 'Staff Type' ||
            staffType.trim().isEmpty)
            ? null
            : staffType,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        final from = fromDate.millisecondsSinceEpoch;
        final to = toDate.millisecondsSinceEpoch;
        filtersList.add('CREATED_AT >= $from AND CREATED_AT <= $to');
      }



      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
print('filtereer:$filters');
      final finalHitsPerPage = hitsPerPage ?? lostAdjustmentPageSize;

      final params = SearchForHits(
        indexName: 'lost adjustment report in report admin',
        query: queryText.trim(),
        hitsPerPage: finalHitsPerPage,
        page: page,
        filters: filters,
      );

      final response = await _lostAdjustmentClient.search(
        searchMethodParams: SearchMethodParams(requests: [params]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      if (hits.isNotEmpty) {
        // 🔥 FILTER ONLY DOCUMENTS THAT HAVE A NON-EMPTY LOST_PRODUCTS_NOT_GIVEN MAP
        final filteredHits = hits.where((hit) {
          final map = Map<String, dynamic>.from(hit as Map);
          if (!map.containsKey('LOST_PRODUCTS_NOT_GIVEN')) return false;
          final lostMap = map['LOST_PRODUCTS_NOT_GIVEN'];
          if (lostMap == null) return false;
          if (lostMap is Map && lostMap.isEmpty) return false;
          return true;
        }).toList();

        if (filteredHits.isNotEmpty) {
          if (hitsPerPage == null) {
            lostAdjustmentDocCount = result['nbHits'] ?? filteredHits.length;
            lostAdjustmentTotalPages = result['nbPages'] ?? 1;
            lostAdjustmentCurrentPageIndex = result['page'] ?? 0;
          }
          return filteredHits
              .map((hit) => LostAdjustmentCustomerReportModel.fromMap(
            Map<String, dynamic>.from(hit as Map),
          ))
              .toList();
        }
      }
    } catch (e, st) {
      debugPrint("❌ Algolia LostAdjustment search error: $e\n$st");
    }
return [];
  }

// ==================================================================
// PATH B: queryText IS EMPTY — cursor-based Firestore pagination
// against CUSTOMER_CARE_LOGS.
//
// ⚠️ LOST_PRODUCTS_NOT_GIVEN "non-empty map" cannot be expressed as a
// Firestore where() clause, so it's applied client-side per raw batch.
// To keep exact page sizes, each page fetch loops: pull a raw batch of
// hitsPerPage docs, filter, and if the filtered count is short, pull the
// next raw batch continuing from the last raw doc — until the page is
// full or Firestore has no more docs. The cursor cached per page is the
// last RAW doc consumed (not the last filtered doc), so resuming from a
// cached page always lines up with the true underlying stream.
// ==================================================================

  Query<Map<String, dynamic>> _buildLostAdjustmentBaseQuery({
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? deliveryDay,
    String? staff,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
  }) {
    Query<Map<String, dynamic>> ref = db.collection("CUSTOMER_CARE_LOGS");

    // Constant filters that Algolia always applied — kept identical here.
    ref = ref
        .where('FROM', isEqualTo: "LOST_ADJUSTMENT")
        .where('CALLED_STATUS', isEqualTo: "Completed")
        .where('CALL_TYPE', isEqualTo: "LostAdjustment");

    if (regionQuery != null && regionQuery != "Region" && regionQuery.isNotEmpty) {
      ref = ref.where('REGION', isEqualTo: regionQuery);
    }
    if (routeNumber != null && routeNumber.trim().isNotEmpty && routeNumber != "Route") {
      ref = ref.where('ROUTE', isEqualTo: routeNumber);
    }
    if (customerTypeQuery != null && customerTypeQuery != "Customer Type" && customerTypeQuery.isNotEmpty) {
      ref = ref.where('CUSTOMER_CATEGORY', isEqualTo: customerTypeQuery);
    }
    if (deliveryDay != null && deliveryDay != "Service Day" && deliveryDay.isNotEmpty) {
      ref = ref.where('DELIVERY_DAY', isEqualTo: deliveryDay);
    }
    if (staffType != null && staffType.isNotEmpty && staffType != "Staff Type") {
      ref = ref.where('ADDED_ADMIN_TYPE', isEqualTo: staffType);
    }
    if (staff != null && staff.isNotEmpty && staff != "customer name") {
      ref = ref.where('CUSTOMER_NAME', isEqualTo: staff);
    }
    if (fromDate != null && toDate != null) {
      final startOfDay = DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0);
      final endOfDay = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
      ref = ref
          .where('CREATED_AT', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where('CREATED_AT', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
    }

    return ref.orderBy('CREATED_AT', descending: true);
  }

  bool _hasNonEmptyLostProducts(Map<String, dynamic> data) {
    final lostMap = data['LOST_PRODUCTS_NOT_GIVEN'];
    if (lostMap == null) return false;
    if (lostMap is Map && lostMap.isEmpty) return false;
    return true;
  }

  Future<List<LostAdjustmentCustomerReportModel>> _searchLostAdjustmentFirestoreCursorPaginated({
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? deliveryDay,
    String? staff,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    required int page,
    int? hitsPerPage,
  }) async {
    try {
      debugPrint("🔍 No queryText — Firestore CUSTOMER_CARE_LOGS with cursor pagination...");

      final finalHitsPerPage = hitsPerPage ?? lostAdjustmentPageSize;

      final signature = _buildLostAdjustmentFilterSignature(
        regionQuery: regionQuery,
        customerTypeQuery: customerTypeQuery,
        routeNumber: routeNumber,
        deliveryDay: deliveryDay,
        staff: staff,
        fromDate: fromDate,
        toDate: toDate,
        staffType: staffType,
      );

      if (signature != _lastLostAdjustmentFilterSignature) {
        _lostAdjustmentPageCursors.clear();
        _lastLostAdjustmentFilterSignature = signature;
      }

      int startPage = 0;
      DocumentSnapshot<Map<String, dynamic>>? startAfterDoc;

      for (int p = page-1; p >= 0; p--) {
        if (_lostAdjustmentPageCursors.containsKey(p)) {
          startPage = p + 1;
          startAfterDoc = _lostAdjustmentPageCursors[p];
          break;
        }
      }

      List<Map<String, dynamic>> targetPageData = [];
      bool ranOutOfData = false;

      for (int p = startPage; p <= page; p++) {
        List<Map<String, dynamic>> pageAccumulator = [];
        DocumentSnapshot<Map<String, dynamic>>? lastRawDoc = startAfterDoc;
        bool exhausted = false;

        // Keep pulling raw batches until this page has enough filtered
        // rows, or there's genuinely no more data left.
        while (pageAccumulator.length < finalHitsPerPage) {
          Query<Map<String, dynamic>> batchQuery = _buildLostAdjustmentBaseQuery(
            regionQuery: regionQuery,
            customerTypeQuery: customerTypeQuery,
            routeNumber: routeNumber,
            deliveryDay: deliveryDay,
            staff: staff,
            fromDate: fromDate,
            toDate: toDate,
            staffType: staffType,
          ).limit(finalHitsPerPage);

          if (lastRawDoc != null) {
            batchQuery = batchQuery.startAfterDocument(lastRawDoc);
          }

          final snapshot = await batchQuery.get();
          if (snapshot.docs.isEmpty) {
            exhausted = true;
            break;
          }

          lastRawDoc = snapshot.docs.last;

          for (final doc in snapshot.docs) {
            if (_hasNonEmptyLostProducts(doc.data())) {
              pageAccumulator.add(doc.data());
            }
          }
        }

        if (lastRawDoc != null) {
          _lostAdjustmentPageCursors[p] = lastRawDoc;
        } else if (startAfterDoc != null) {
          _lostAdjustmentPageCursors[p] = startAfterDoc;
        }
        startAfterDoc = lastRawDoc;

        if (p == page) {
          targetPageData = pageAccumulator.take(finalHitsPerPage).toList();
          if (targetPageData.isEmpty && exhausted) ranOutOfData = true;
        } else if (pageAccumulator.isEmpty && exhausted) {
          ranOutOfData = true;
          break;
        }
      }

      lostAdjustmentCurrentPageIndex = page;

      if (ranOutOfData && targetPageData.isEmpty) {
        debugPrint("🔍 Requested Lost Adjustment page $page is beyond available data.");
        return [];
      }

      // NOTE: this count() only reflects the server-side filterable fields
      // (FROM/CALLED_STATUS/CALL_TYPE/REGION/etc). It does NOT subtract
      // docs with an empty/missing LOST_PRODUCTS_NOT_GIVEN, since that
      // can't be expressed as a Firestore where() clause. Treat
      // lostAdjustmentDocCount / lostAdjustmentTotalPages as an upper-bound
      // approximation on this path, not an exact figure.
      final countSnapshot = await _buildLostAdjustmentBaseQuery(
        regionQuery: regionQuery,
        customerTypeQuery: customerTypeQuery,
        routeNumber: routeNumber,
        deliveryDay: deliveryDay,
        staff: staff,
        fromDate: fromDate,
        toDate: toDate,
        staffType: staffType,
      ).count().get();
      lostAdjustmentDocCount = countSnapshot.count ?? 0;
      lostAdjustmentTotalPages =
          (lostAdjustmentDocCount / finalHitsPerPage).ceil().clamp(1, 1 << 31);

      return targetPageData
          .map((data) => LostAdjustmentCustomerReportModel.fromMap(data))
          .toList();
    } catch (e, st) {
      debugPrint("❌ Firestore cursor pagination error (LostAdjustment, no queryText path): $e\n$st");
      return [];
    }
  }
  void processFetchedDataForLostAdjustment(
      List<LostAdjustmentCustomerReportModel> results) {
    lostAdjustmentReportList = results;
    filteredLostAdjustmentReportList =
    List<LostAdjustmentCustomerReportModel>.from(results);
    notifyListeners();
  }
  void _processFetchedDataForLostAdjustment(
      List<LostAdjustmentCustomerReportModel> results) => processFetchedDataForLostAdjustment(results);

  /// Call this whenever the user changes any Lost Adjustment filter in the
  /// UI, so stale cursors from the previous filter set don't leak in.
  void resetLostAdjustmentPaginationCursors() {
    _lostAdjustmentPageCursors.clear();
    _lastLostAdjustmentFilterSignature = '';
    lostAdjustmentCurrentPageIndex = 0;
  }
  // Future<void> fetchInitialLostAdjustmentReport({
  //   String? queryText,
  //   String? regionQuery,
  //   String? customerTypeQuery,
  //   String? routeNumber,
  //   String? deliveryDay,
  //   String? staff,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   String? staffType,
  // }) async {
  //   isLoadingLostAdjustment = true;
  //   notifyListeners();
  //   try {
  //     final hasFilters = hasLostAdjustmentActiveFilters(
  //       queryText: queryText,
  //       regionQuery: regionQuery,
  //       deliveryDay: deliveryDay,
  //       staff: staff,
  //       customerTypeQuery: customerTypeQuery,
  //       routeNumber: routeNumber,
  //       fromDate: fromDate,
  //       toDate: toDate,
  //       staffType: staffType,
  //     );
  //     if (!hasFilters) {
  //       isUsingLostAdjustmentAlgolia = false;
  //       lostAdjustmentReportList.clear();
  //       filteredLostAdjustmentReportList.clear();
  //       lostAdjustmentCurrentPageIndex = 0;
  //       lostAdjustmentTotalPages = 0;
  //       lostAdjustmentDocCount = 0;
  //     } else {
  //       isUsingLostAdjustmentAlgolia = true;
  //       lostAdjustmentCurrentPageIndex = 0;
  //       final results = await searchLostAdjustment(
  //         staff: staff,
  //         deliveryDay: deliveryDay,
  //         queryText: queryText,
  //         regionQuery: regionQuery,
  //         customerTypeQuery: customerTypeQuery,
  //         routeNumber: routeNumber,
  //         fromDate: fromDate,
  //         toDate: toDate,
  //         staffType: staffType,
  //         page: 0,
  //       );
  //       assignLostSerialNumbers(results,
  //           start: lostAdjustmentCurrentPageIndex * lostAdjustmentPageSize + 1);
  //       _processFetchedDataForLostAdjustment(results);
  //     }
  //   } finally {
  //     isLoadingLostAdjustment = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> fetchLostAdjustmentReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? deliveryDay,
    String? staff,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? product,
  }) async {
    if (pageIndex < 0 || (lostAdjustmentTotalPages > 0 && pageIndex >= lostAdjustmentTotalPages)) return;

    isLoadingLostAdjustment = true;
    notifyListeners();
    try {
      final results = await searchLostAdjustment(
        page: pageIndex,
        queryText: queryText,
        staff: staff,
        deliveryDay: deliveryDay,
        regionQuery: regionQuery,
        customerTypeQuery: customerTypeQuery,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
        staffType: staffType,
        product: product,
      );

      assignLostSerialNumbers(results,
          start: pageIndex * lostAdjustmentPageSize + 1);
      lostAdjustmentCurrentPageIndex = pageIndex;
      _processFetchedDataForLostAdjustment(results);
    } finally {
      isLoadingLostAdjustment = false;
      notifyListeners();
    }
  }

  void refreshLostAdjustmentReport(AdminProvider adPro) {
    adPro.selectedCustomerTypeForReport = '';
    adPro.selectedValueforreport = '';
    adPro.selectedExecutive = '';
    adPro.selectedServiceDayForReport = '';
    adPro.selectedRegionForCustomerReport = '';
    adPro.setSelectedRouteForCustomerReport('');
    adPro.selectedCustomerTypeForReport = '';
    adPro.selectedStaffTypeReport = 'Staff Type';
    adPro.setSelectedProductForReport('Product');
    adPro.fromEnquiryReportDate = null;
    adPro.toEnquiryReportDate = null;
    lostAdjustmentSearchController.clear();
    lostAdjustmentReportList.clear();
    filteredLostAdjustmentReportList.clear();
    lostAdjustmentCurrentPageIndex = 0;
    lostAdjustmentTotalPages = 0;
    lostAdjustmentDocCount = 0;
    isUsingLostAdjustmentAlgolia = false;
    notifyListeners();
  }

  bool _isDownloadingLostAdjustmentExcel = false;
  bool get isDownloadingLostAdjustmentExcel => _isDownloadingLostAdjustmentExcel;
  set isDownloadingLostAdjustmentExcel(bool val) => _isDownloadingLostAdjustmentExcel = val;

  Future<void> exportAllLostAdjustmentExcelApi({
    String? queryText,
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? deliveryDay,
    String? staff,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? product,
  }) async {
    if (isDownloadingLostAdjustmentExcel) {
      debugPrint('⏳ Download in progress...');
      return;
    }
    isDownloadingLostAdjustmentExcel = true;
    notifyListeners();

    try {
      // ---------------- BUILD QUERY PARAMS ----------------
      final queryParams = <String, String>{
        if (queryText != null && queryText.trim().isNotEmpty)
          'queryText': queryText.trim(),
        if (regionQuery != null && regionQuery != 'Region' && regionQuery != 'All' && regionQuery.trim().isNotEmpty)
          'regionQuery': regionQuery.trim(),
        if (customerTypeQuery != null && customerTypeQuery != 'Customer Type' && customerTypeQuery != 'All' && customerTypeQuery.trim().isNotEmpty)
          'customerTypeQuery': customerTypeQuery.trim(),
        if (routeNumber != null && routeNumber != 'Route' && routeNumber != 'All' && routeNumber.trim().isNotEmpty)
          'routeNumber': routeNumber.trim(),
        if (deliveryDay != null && deliveryDay != 'Service Day' && deliveryDay != 'All' && deliveryDay.trim().isNotEmpty)
          'deliveryDay': deliveryDay.trim(),
        if (staff != null && staff != 'customer name' && staff != 'Staff Name' && staff != 'All' && staff.trim().isNotEmpty)
          'staff': staff.trim(),
        if (staffType != null && staffType != 'Staff Type' && staffType != 'All' && staffType.trim().isNotEmpty)
          'staffType': staffType.trim(),
        if (product != null && product != 'Product' && product != 'All' && product.trim().isNotEmpty)
          'product': product.trim(),
        if (fromDate != null) ...{
          'fromDate': "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}",
          'startDate': "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}",
        },
        if (toDate != null) ...{
          'toDate': "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}",
          'endDate': "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}",
        },
      };

      // ---------------- BUILD URL ----------------
      final uri = Uri.parse('$backendUrl/api/admin/lost-adjustment-report-bigquery/excel')
          .replace(queryParameters: queryParams);

      debugPrint('📌 Calling Lost Adjustment BigQuery Excel: $uri');

      // ---------------- CALL API ----------------
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        final fileName =
            "Lost_Adjustment_Report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

        if (kIsWeb) {
          final blob = html.Blob(
            [bytes],
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          );
          final url = html.Url.createObjectUrlFromBlob(blob);

          html.AnchorElement(href: url)
            ..setAttribute('download', fileName)
            ..click();

          html.Url.revokeObjectUrl(url);
        }
      } else {
        debugPrint('❌ Server error: ${response.statusCode} - ${response.body}');
      }
    } catch (e, st) {
      debugPrint('❌ Error exporting Excel: $e\n$st');
    } finally {
      isDownloadingLostAdjustmentExcel = false;
      notifyListeners();
    }
  }
  Future<void> exportAllLostAdjustmentExcel({
    String? queryText,
    String? regionQuery,
    String? customerTypeQuery,
    String? routeNumber,
    String? deliveryDay,
    String? staff,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
  }) async {
    if (_isDownloadingLostAdjustmentExcel) {
      debugPrint('⏳ Download in progress...');
      return;
    }
    _isDownloadingLostAdjustmentExcel = true;
    notifyListeners();

    try {
      List<LostAdjustmentCustomerReportModel> allData = [];
      int page = 0;
      bool hasMore = true;

      while (hasMore) {
        final results = await searchLostAdjustment(
          queryText: queryText,
          regionQuery: regionQuery,
          customerTypeQuery: customerTypeQuery,
          routeNumber: routeNumber,
          deliveryDay: deliveryDay,
          staff: staff,
          fromDate: fromDate,
          toDate: toDate,
          staffType: staffType,
          page: page,
        );

        allData.addAll(results);

        if (results.length < lostAdjustmentPageSize) {
          hasMore = false;
        } else {
          page++;
        }
      }

      assignLostSerialNumbers(allData, start: 1);

      final excel = Excel.createExcel();
      final customSheet = excel['Sheet1'];

      // Headers
      final headers = [
        'SL',
        'Date & Time',
        'Region',
        'Route',
        'Staff Type',
        'Staff Name',
        'Customer Name',
        'Customer ID',
        'Phone Number',
        'Product',
        'Quantity',
      ];

      // Header styling
      for (int i = 0; i < headers.length; i++) {
        final cell = customSheet.cell(
          CellIndex.indexByColumnRow(
            columnIndex: i,
            rowIndex: 3,
          ),
        );

        cell.value = headers[i];
        cell.cellStyle = CellStyle(
          bold: true,
          horizontalAlign: HorizontalAlign.Center,
          backgroundColorHex: "#D9D9D9",
        );
      }

      // Fill data rows
      int row = 4;
      int serial = 1;

      for (var item in allData) {
        if (item.lostProducts.isEmpty) {
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
              .value = serial.toString();
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
              .value = DateFormat('dd-MM-yyyy hh:mm a').format(item.dateTime);
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
              .value = item.region;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
              .value = item.route;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
              .value = item.staff;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
              .value = item.salesExecutive;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
              .value = item.customerName;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
              .value = item.customerId;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
              .value = item.phoneNumber;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
              .value = '-';
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
              .value = '-';
          row++;
          serial++;
        } else {
          for (int i = 0; i < item.lostProducts.length; i++) {
            final p = item.lostProducts[i];
            int quantity = p.quantity ?? 0;

            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
                .value = i == 0 ? serial.toString() : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
                .value = i ==
                    0
                ? DateFormat('dd-MM-yyyy hh:mm a').format(item.dateTime)
                : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
                .value = i == 0 ? item.region : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
                .value = i == 0 ? item.route : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
                .value = i == 0 ? item.staff : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
                .value = i == 0 ? item.salesExecutive : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
                .value = i == 0 ? item.customerName : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
                .value = i == 0 ? item.customerId : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
                .value = i == 0 ? item.phoneNumber : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
                .value = p.productName ?? '';
            customSheet
                .cell(
                    CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
                .value = quantity.toString();
            row++;
          }
          serial++;
        }
      }

      // Column widths
      for (int i = 0; i < headers.length; i++) {
        customSheet.setColWidth(i, 20);
      }

      // Download
      final bytes = excel.encode();
      if (bytes != null) {
        final blob = html.Blob([bytes]);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download",
              "Lost_Adjustment_Report_${DateTime.now().millisecondsSinceEpoch}.xlsx")
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      debugPrint('❌ Error exporting excel: $e');
    } finally {
      _isDownloadingLostAdjustmentExcel = false;
      notifyListeners();
    }
  }

  Future<void> downloadLostAdjustmentAsExcel(
    List<LostAdjustmentCustomerReportModel> reportList,
    DateTime? fromDate,
    DateTime? toDate,
  ) async {
    if (_isDownloadingLostAdjustmentExcel) {
      debugPrint('⏳ Download in progress...');
      return;
    }
    _isDownloadingLostAdjustmentExcel = true;
    notifyListeners();

    try {
      final excel = Excel.createExcel();
      final customSheet = excel['Sheet1'];

      // // Title
      // customSheet
      //     .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
      //     .value = 'Lost Adjustment Report';
      //
      // // Date Range
      // customSheet
      //         .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
      //         .value =
      //     'Date Range: ${fromDate != null && toDate != null ? '${DateFormat('dd/MM/yyyy').format(fromDate)} - ${DateFormat('dd/MM/yyyy').format(toDate)}' : '-'}';

      // Headers
      final headers = [
        'SL',
        'Date & Time',
        'Region',
        'Route',
        'Staff Type',
        'Staff Name',
        'Customer Name',
        'Customer Code/ID',
        'Phone Number',
        'Product',
        'Quantity',
      ];

      // Header styling
      for (int i = 0; i < headers.length; i++) {
        final cell = customSheet.cell(
          CellIndex.indexByColumnRow(
            columnIndex: i,
            rowIndex: 3,
          ),
        );

        cell.value = headers[i];
        cell.cellStyle = CellStyle(
          bold: true,
          horizontalAlign: HorizontalAlign.Center,
          backgroundColorHex: "#D9D9D9",
        );
      }

      // Fill data rows
      int row = 4;
      int serial = 1;

      for (var item in reportList) {
        if (item.lostProducts.isEmpty) {
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
              .value = serial.toString();
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
              .value = DateFormat('dd-MM-yyyy hh:mm a').format(item.dateTime);
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
              .value = item.region;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
              .value = item.route;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
              .value = item.staff;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
              .value = item.salesExecutive;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
              .value = item.customerName;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
              .value = item.customerCodeOrId;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
              .value = item.phoneNumber;
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
              .value = '-';
          customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
              .value = '-';
          row++;
          serial++;
        } else {
          for (int i = 0; i < item.lostProducts.length; i++) {
            final p = item.lostProducts[i];
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
                .value = i == 0 ? serial.toString() : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
                .value = i ==
                    0
                ? DateFormat('dd-MM-yyyy hh:mm a').format(item.dateTime)
                : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
                .value = i == 0 ? item.region : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
                .value = i == 0 ? item.route : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
                .value = i == 0 ? item.staff : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
                .value = i == 0 ? item.salesExecutive : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
                .value = i == 0 ? item.customerName : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
                .value = i == 0 ? item.customerCodeOrId : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
                .value = i == 0 ? item.phoneNumber : '';
            customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
                .value = p.productName;
            customSheet
                .cell(
                    CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
                .value = p.quantity.toString();
            row++;
          }
          serial++;
        }
      }

      // Auto-fit columns
      for (int i = 0; i < headers.length; i++) {
        customSheet.setColAutoFit(i);
      }

      // Save Excel
      final bytes = excel.encode();

      if (kIsWeb && bytes != null) {
        final fileName =
            "lost_adjustment_report_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.xlsx";

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );

        final url = html.Url.createObjectUrlFromBlob(blob);

        html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }

      debugPrint("✅ Lost Adjustment Excel downloaded");
    } catch (e, st) {
      debugPrint("❌ Excel export error: $e\n$st");
    } finally {
      _isDownloadingLostAdjustmentExcel = false;
      notifyListeners();
    }
  }

  ///dsr clearance report
  ///dsr clearence

  int dsrClearanceReportPageSize = 100;
  int dsrClearanceReportCurrentPageIndex = 0;
  int dsrClearanceReportTotalPages = 0;
  int dsrClearanceReportDocCount = 0;

  bool isLoadingDsrClearanceReport = false;
  bool isUsingAlgoliaForDsrClearanceReport = false;
  List<DsrClearanceRequestsModelForAdmin> dsrClearanceReportListAdmin = [];
  List<DsrClearanceRequestsModelForAdmin> filterDsrClearanceReportListAdmin =
      [];
  TextEditingController dsrClearanceSearchQuery = TextEditingController();

  void _processFetchedDataForDsrClearance(
      List<DsrClearanceRequestsModelForAdmin> results) {
    dsrClearanceReportListAdmin = results;
    filterDsrClearanceReportListAdmin =
        List<DsrClearanceRequestsModelForAdmin>.from(results);
    notifyListeners();
  }

  bool hasActiveDsrClearanceFilters({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      statusQuery,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  void assignSerialNumbersDsrReport(
      List<DsrClearanceRequestsModelForAdmin> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  Future<void> fetchDsrClearanceFromBigQuery({
    int page = 0,
    int? pageSize,
    String? queryText,
    String? regionQuery,
    String? route,
    String? selectedStaff,
    String? customerTypeQuery,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    final limit = pageSize ?? dsrClearanceReportPageSize;
    isLoadingDsrClearanceReport = true;
    notifyListeners();

    try {
      final queryParams = <String, String>{
        'page': page.toString(),
        'pageSize': limit.toString(),
      };

      if (fromDate != null && toDate != null) {
        queryParams['fromDate'] =
            "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
        queryParams['toDate'] =
            "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}";
      }

      if (queryText != null && queryText.trim().isNotEmpty) {
        queryParams['queryText'] = queryText.trim();
      }
      if (regionQuery != null &&
          regionQuery != "Region" &&
          regionQuery != "All" &&
          regionQuery.trim().isNotEmpty) {
        queryParams['regionQuery'] = regionQuery.trim();
      }
      if (route != null &&
          route != "Route" &&
          route != "All" &&
          route.trim().isNotEmpty) {
        queryParams['routeQuery'] = route.trim();
      }
      if (selectedStaff != null &&
          selectedStaff != "Staff" &&
          selectedStaff != "All" &&
          selectedStaff.trim().isNotEmpty) {
        queryParams['selectedStaff'] = selectedStaff.trim();
      }
      if (customerTypeQuery != null &&
          customerTypeQuery != "Customer Type" &&
          customerTypeQuery != "All" &&
          customerTypeQuery.trim().isNotEmpty) {
        queryParams['customerTypeQuery'] = customerTypeQuery.trim();
      }
      if (statusQuery != null &&
          statusQuery != "Status" &&
          statusQuery != "All" &&
          statusQuery.trim().isNotEmpty) {
        queryParams['statusQuery'] = statusQuery.trim();
      }

      final uri = Uri.parse("$backendUrl/api/admin/dsr-clearance-report-bigquery")
          .replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final List<dynamic> listData = jsonResponse['data'] ?? [];

          final results = listData.map((e) {
            return DsrClearanceRequestsModelForAdmin.fromMap(
                Map<String, dynamic>.from(e));
          }).toList();

          dsrClearanceReportDocCount =
              jsonResponse['totalCount'] ?? results.length;
          dsrClearanceReportTotalPages = jsonResponse['totalPages'] ??
              ((dsrClearanceReportDocCount / limit).ceil().clamp(1, 1 << 31));
          dsrClearanceReportCurrentPageIndex = page;

          final startSerial = (page * limit) + 1;
          assignSerialNumbersDsrReport(results, start: startSerial);
          _processFetchedDataForDsrClearance(results);
        } else {
          throw Exception(
              jsonResponse['message'] ?? 'Failed to load DSR Clearance report');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }
    } catch (e, st) {
      print("Error in fetchDsrClearanceFromBigQuery: $e\n$st");
      dsrClearanceReportListAdmin.clear();
      filterDsrClearanceReportListAdmin.clear();
    } finally {
      isLoadingDsrClearanceReport = false;
      notifyListeners();
    }
  }

  Future<void> fetchInitialDsrClearance({
    String? queryText,
    String? regionQuery,
    String? route,
    required String selectedStaff,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    await fetchDsrClearanceFromBigQuery(
      page: 0,
      pageSize: dsrClearanceReportPageSize,
      queryText: queryText,
      regionQuery: regionQuery,
      route: route,
      selectedStaff: selectedStaff,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  Future<void> fetchDsrClearanceAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    required String selectedStaff,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    await fetchDsrClearanceFromBigQuery(
      page: pageIndex,
      pageSize: dsrClearanceReportPageSize,
      queryText: queryText,
      regionQuery: regionQuery,
      route: statusQuery,
      selectedStaff: selectedStaff,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  bool isDownloadDsrClearanceExcel = false;

  Future<void> downloadDsrClearanceReportBigQueryAsExcel({
    String? queryText,
    String? regionQuery,
    String? route,
    String? selectedStaff,
    String? customerTypeQuery,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (isDownloadDsrClearanceExcel) return;
    isDownloadDsrClearanceExcel = true;
    notifyListeners();

    try {
      final queryParams = <String, String>{};

      if (fromDate != null && toDate != null) {
        queryParams['startDate'] =
            "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
        queryParams['endDate'] =
            "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}";
      }

      if (queryText != null && queryText.trim().isNotEmpty) {
        queryParams['queryText'] = queryText.trim();
      }
      if (regionQuery != null &&
          regionQuery != "Region" &&
          regionQuery != "All" &&
          regionQuery.trim().isNotEmpty) {
        queryParams['regionQuery'] = regionQuery.trim();
      }
      if (route != null &&
          route != "Route" &&
          route != "All" &&
          route.trim().isNotEmpty) {
        queryParams['routeQuery'] = route.trim();
      }
      if (selectedStaff != null &&
          selectedStaff != "Staff" &&
          selectedStaff != "All" &&
          selectedStaff.trim().isNotEmpty) {
        queryParams['selectedStaff'] = selectedStaff.trim();
      }
      if (customerTypeQuery != null &&
          customerTypeQuery != "Customer Type" &&
          customerTypeQuery != "All" &&
          customerTypeQuery.trim().isNotEmpty) {
        queryParams['customerTypeQuery'] = customerTypeQuery.trim();
      }
      if (statusQuery != null &&
          statusQuery != "Status" &&
          statusQuery != "All" &&
          statusQuery.trim().isNotEmpty) {
        queryParams['statusQuery'] = statusQuery.trim();
      }

      final uri = Uri.parse("$backendUrl/api/admin/dsr-clearance-report-bigquery/excel")
          .replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        final fileName =
            "dsr_clearance_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

        if (kIsWeb) {
          final blob = html.Blob(
            [bytes],
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          );
          final url = html.Url.createObjectUrlFromBlob(blob);

          final anchor = html.AnchorElement(href: url)
            ..setAttribute('download', fileName)
            ..click();

          html.Url.revokeObjectUrl(url);
        }
      } else {
        throw Exception("Failed to download Excel: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error downloading DSR clearance excel: $e");
    } finally {
      isDownloadDsrClearanceExcel = false;
      notifyListeners();
    }
  }

  static final SearchClient _dsrClearanceClient = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
  );
  // ---------------- SHARED HELPERS ----------------

  final Map<int, DocumentSnapshot<Map<String, dynamic>>> _dsrClearanceReportPageCursors = {};
  String _lastDsrClearanceReportFilterSignature = '';

  String _buildDsrClearanceReportFilterSignature({
    String? regionQuery,
    String? statusQuery,
    String? selectStaff,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      regionQuery,
      statusQuery,
      selectStaff,
      fromDate?.toIso8601String(),
      toDate?.toIso8601String(),
    ].join('|');
  }

// ==================================================================
// DISPATCHER
// ==================================================================
  Future<List<DsrClearanceRequestsModelForAdmin>> searchAllDsrClearance({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    required String selectedStaff,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    final hasQueryText = queryText != null && queryText.trim().isNotEmpty;

    if (hasQueryText) {
      return _searchDsrClearanceWithAlgolia(
        queryText: queryText,
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        selectStaff: selectedStaff,
        fromDate: fromDate,
        toDate: toDate,
        page: page,
      );
    }

    return _searchDsrClearanceFirestoreCursorPaginated(
      regionQuery: regionQuery,
      statusQuery: statusQuery,
      selectStaff: selectedStaff,
      fromDate: fromDate,
      toDate: toDate,
      page: page,
    );
  }

// ==================================================================
// PATH A: queryText IS PROVIDED — Algolia (unchanged logic). On failure
// or 0 hits, falls back to Path B (structured filters + cursor
// pagination), queryText dropped.
// ==================================================================
  Future<List<DsrClearanceRequestsModelForAdmin>> _searchDsrClearanceWithAlgolia({
    required String queryText,
    String? regionQuery,
    String? statusQuery,
    String? selectStaff,
    DateTime? fromDate,
    DateTime? toDate,
    required int page,
  }) async {
    try {
      final filterableFields = {
        'STATUS': "DSR_CLEARED",
        // ⚠️ BUG (preserved from original): this condition is always true,
        // so `statusQuery` passes through unconditionally, including the
        // "Route" sentinel value. See conversion note above.
        'ROUTE_NUMBER': statusQuery != null || statusQuery != "Route" ? statusQuery : null,
      };

      List<String> filtersList = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (regionQuery != null && regionQuery != "Region") {
        if (regionQuery == "All") {
          filtersList.add('REGION:*');
        } else {
          filtersList.add('REGION:"$regionQuery"');
        }
      } if (selectStaff != null && selectStaff != "") {
          filtersList.add('CUSTOMER_NAME:"$selectStaff"');
      }

      // Date Filter...
      if (fromDate != null && toDate != null) {
        filtersList.add(
          'ADDED_DATE >= ${fromDate.millisecondsSinceEpoch} AND ADDED_DATE <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      debugPrint("📌 DSR Clearance Algolia Filters: $filters");

      final searchParams = SearchForHits(
        indexName: 'dsr clearance report in report admin',
        query: queryText.trim(),
        hitsPerPage: dsrClearanceReportPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _dsrClearanceClient.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      if (hits.isNotEmpty) {
        dsrClearanceReportDocCount = result['nbHits'] ?? hits.length;
        dsrClearanceReportTotalPages = result['nbPages'] ?? 1;
        dsrClearanceReportCurrentPageIndex = result['page'] ?? 0;

        return hits
            .map((hit) => DsrClearanceRequestsModelForAdmin.fromMap(Map<String, dynamic>.from(hit as Map)))
            .toList();
      }
    } catch (e, st) {
      debugPrint("❌ Algolia search error dsr clearance: $e\n$st");
    }
return [];
  }

// ==================================================================
// PATH B: queryText IS EMPTY (or Algolia fallback) — cursor-based
// Firestore pagination against DSR_CLEARANCE_REQUESTS. STATUS is always
// a mandatory filter ("DSR_CLEARED").
// ==================================================================
  Query<Map<String, dynamic>> _buildDsrClearanceBaseQuery({
    String? regionQuery,
    String? statusQuery,
    String? selectStaff,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    Query<Map<String, dynamic>> ref = db.collection("DSR_CLEARANCE_REQUESTS");

    ref = ref.where('STATUS', isEqualTo: 'DSR_CLEARED');

    // ⚠️ BUG (preserved from original): statusQuery is applied to
    // ROUTE_NUMBER unconditionally whenever non-null/non-empty, even if
    // it's the "Route" sentinel value.
    if (statusQuery != null && statusQuery.trim().isNotEmpty) {
      ref = ref.where('ROUTE_NUMBER', isEqualTo: statusQuery);
    }


    // Note: regionQuery == "All" means "no region restriction" (matches
    // the Algolia 'REGION:*' wildcard intent), so no where() clause is
    // added in that case.
    if (regionQuery != null && regionQuery != "Region" && regionQuery != "All") {
      ref = ref.where('REGION', isEqualTo: regionQuery);
    }
    if (selectStaff != null && selectStaff.trim().isNotEmpty) {
      ref = ref.where('CUSTOMER_NAME', isEqualTo: selectStaff);
    }
    if (fromDate != null && toDate != null) {
      final startOfDay = DateTime(
        fromDate.year,
        fromDate.month,
        fromDate.day,
      );

      final endOfDay = DateTime(
        toDate.year,
        toDate.month,
        toDate.day,
        23,
        59,
        59,
      );


      ref = ref
          .where(
        'ADDED_DATE',
        isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay),
      )
          .where(
        'ADDED_DATE',
        isLessThanOrEqualTo: Timestamp.fromDate(endOfDay),
      );
    }

    return ref.orderBy('ADDED_DATE', descending: true);
  }

  Future<List<DsrClearanceRequestsModelForAdmin>> _searchDsrClearanceFirestoreCursorPaginated({
    String? regionQuery,
    String? statusQuery,
    String? selectStaff,
    DateTime? fromDate,
    DateTime? toDate,
    required int page,
  }) async {
    try {
      debugPrint("🔍 Firestore DSR_CLEARANCE_REQUESTS with cursor pagination...");

      final finalHitsPerPage = dsrClearanceReportPageSize;

      final signature = _buildDsrClearanceReportFilterSignature(
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        selectStaff: selectStaff,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (signature != _lastDsrClearanceReportFilterSignature) {
        _dsrClearanceReportPageCursors.clear();
        _lastDsrClearanceReportFilterSignature = signature;
      }

      int startPage = 0;
      DocumentSnapshot<Map<String, dynamic>>? startAfterDoc;
      for (int p = page-1; p >= 0; p--) {
        if (_dsrClearanceReportPageCursors.containsKey(p)) {
          startPage = p + 1;
          startAfterDoc = _dsrClearanceReportPageCursors[p];
          break;
        }
      }

      List<QueryDocumentSnapshot<Map<String, dynamic>>> targetPageDocs = [];
      bool ranOutOfData = false;

      for (int p = startPage; p <= page; p++) {
        Query<Map<String, dynamic>> pageQuery = _buildDsrClearanceBaseQuery(
          regionQuery: regionQuery,
          statusQuery: statusQuery,
          selectStaff: selectStaff,
          fromDate: fromDate,
          toDate: toDate,
        ).limit(finalHitsPerPage);

        if (startAfterDoc != null) {
          pageQuery = pageQuery.startAfterDocument(startAfterDoc);
        }

        final snapshot = await pageQuery.get();

        if (snapshot.docs.isEmpty) {
          ranOutOfData = true;
          break;
        }

        _dsrClearanceReportPageCursors[p] = snapshot.docs.last;
        startAfterDoc = snapshot.docs.last;

        if (p == page) {
          targetPageDocs = snapshot.docs;
        }
      }

      dsrClearanceReportCurrentPageIndex = page;

      if (ranOutOfData && targetPageDocs.isEmpty) {
        debugPrint("🔍 Requested DSR Clearance page $page is beyond available data.");
        return [];
      }

      final countSnapshot = await _buildDsrClearanceBaseQuery(
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        fromDate: fromDate,
        toDate: toDate,
      ).count().get();
      dsrClearanceReportDocCount = countSnapshot.count ?? 0;
      dsrClearanceReportTotalPages = (dsrClearanceReportDocCount / finalHitsPerPage).ceil().clamp(1, 1 << 31);

      return targetPageDocs
          .map((doc) {
            final data = Map<String, dynamic>.from(doc.data());
            data['objectID'] = doc.id;
            return DsrClearanceRequestsModelForAdmin.fromMap(data, doc.id);
          })
          .toList();
    } catch (e, st) {
      debugPrint("❌ Firestore cursor pagination error (DsrClearance): $e\n$st");
      return [];
    }
  }

  /// Call on "Clear filters" so stale cursors don't leak across filter sets.
  void resetDsrClearanceReportPaginationCursors() {
    _dsrClearanceReportPageCursors.clear();
    _lastDsrClearanceReportFilterSignature = '';
    dsrClearanceReportCurrentPageIndex = 0;
  }
  // Future<List<DsrClearanceRequestsModelForAdmin>> searchAllDsrClearance({
  //   String? queryText,
  //   String? regionQuery,
  //   String? statusQuery,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   int page = 0,
  // }) async {
  //   try {
  //     final filterableFields = {
  //       'STATUS': "DSR_CLEARED",
  //       'ROUTE_NUMBER':
  //           statusQuery != null || statusQuery != "Route" ? statusQuery : null,
  //     };
  //
  //     List<String> filtersList = [];
  //
  //     filterableFields.forEach((key, value) {
  //       if (value != null && value.toString().trim().isNotEmpty) {
  //         filtersList.add('$key:"$value"');
  //       }
  //     });
  //     if (regionQuery != null && regionQuery != "region") {
  //       if (regionQuery == "All") {
  //         filtersList.add('REGION:*');
  //       } else {
  //         filtersList.add('REGION:"$regionQuery"');
  //       }
  //     }
  //
  //     /// Date Filter
  //     if (fromDate != null && toDate != null) {
  //       filtersList.add(
  //           'ADDED_DATE >= ${fromDate.millisecondsSinceEpoch} AND ADDED_DATE <= ${toDate.millisecondsSinceEpoch}');
  //     }
  //
  //     final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
  //
  //     if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
  //       print("⚠️ No filters and no queryText — skipping Algolia request.");
  //       return [];
  //     }
  //
  //     final searchParams = SearchForHits(
  //       indexName: 'dsrclearance',
  //       query: queryText?.trim() ?? "",
  //       hitsPerPage: dsrClearanceReportPageSize,
  //       page: page,
  //       filters: filters,
  //     );
  //
  //     SearchResponses response = await _dsrClearanceClient.search(
  //       searchMethodParams: SearchMethodParams(requests: [searchParams]),
  //     );
  //
  //     final result = response.results.first;
  //     final hits = result['hits'] as List;
  //
  //     dsrClearanceReportDocCount = result['nbHits'] ?? hits.length;
  //     dsrClearanceReportTotalPages = result['nbPages'] ?? 1;
  //     dsrClearanceReportCurrentPageIndex = result['page'] ?? 0;
  //
  //     return hits
  //         .map((hit) => DsrClearanceRequestsModelForAdmin.fromMap(
  //             Map<String, dynamic>.from(hit as Map)))
  //         .toList();
  //   } catch (e) {
  //     print("Algolia search error dsr clearance: $e");
  //     return [];
  //   }
  // }

  Future<List<DsrClearanceRequestsModelForAdmin>> fetchAllDsrClearanceForExcel({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    required String selectedStaff,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    List<DsrClearanceRequestsModelForAdmin> allData = [];
    int page = 0;
    bool hasMore = true;

    while (hasMore) {
      final results = await searchAllDsrClearance(
        selectedStaff: selectedStaff,
        queryText: queryText,
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        fromDate: fromDate,
        toDate: toDate,
        page: page,
      );

      allData.addAll(results);

      if (results.length < dsrClearanceReportPageSize) {
        hasMore = false;
      } else {
        page++;
      }
    }

    print("Total records fetched for Excel Dsr Clearance: ${allData.length}");
    return allData;
  }
  Future<void> exportAllDsrClearanceExcelApi({
    String? queryText,
    String? regionQuery,
    required String selectedStaff,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
    required AdminProvider adminPro,
  }) async {
    try {
      print("Fetching all data for Dsr Clearance Excel from BigQuery...");

      final baseUri = Uri.parse(
        '$backendUrl/api/admin/dsr-clearance-report-bigquery/excel',
      );

      final Map<String, String> queryParams = {};

      void addIfPresent(String key, String? value) {
        if (value != null &&
            value.trim().isNotEmpty &&
            value != 'All' &&
            value != 'Region' &&
            value != 'Route' &&
            value != 'Staff') {
          queryParams[key] = value.trim();
        }
      }

      addIfPresent('queryText', queryText);
      addIfPresent('regionQuery', regionQuery);
      addIfPresent('routeQuery', statusQuery);
      addIfPresent('selectedStaff', selectedStaff);

      if (fromDate != null && toDate != null) {
        queryParams['fromDate'] =
            "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
        queryParams['toDate'] =
            "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}";
      }

      final uri = baseUri.replace(queryParameters: queryParams);
      print("DSR Clearance Excel URI: $uri");
      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw Exception(
          'Server error: ${response.statusCode} ${response.body}',
        );
      }

      final Uint8List bytes = response.bodyBytes;
      final fileName =
          "DSR_Clearance_Report_${DateTime.now().millisecondsSinceEpoch}.xlsx";

      if (kIsWeb) {
        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..style.display = 'none'
          ..download = fileName;

        html.document.body?.children.add(anchor);
        anchor.click();
        anchor.remove();
        html.Url.revokeObjectUrl(url);
      }

      print("✅ DSR Clearance Excel downloaded");
    } catch (e, st) {
      print("❌ Excel export error: $e\n$st");
    }
  }
  Future<void> exportAllDsrClearanceExcel({
    String? queryText,
    String? regionQuery,
    required String selectedStaff,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
    required AdminProvider adminPro,
  }) async {
    print("Fetching all data for Dsr Clearance Excel...");
    List<DsrClearanceRequestsModelForAdmin> allData =
        await fetchAllDsrClearanceForExcel(
          selectedStaff:selectedStaff,
      queryText: queryText,
      regionQuery: regionQuery,
      statusQuery: statusQuery,
      fromDate: fromDate,
      toDate: toDate,
    );

    await adminPro.generateDsrClearanceExcel(allData);
  }

  void clearDsrClearanceFilters(AdminProvider provider) {
    dsrClearanceReportListAdmin.clear();
    filterDsrClearanceReportListAdmin.clear();
    dsrClearanceReportCurrentPageIndex = 0;
    dsrClearanceReportPageSize = 100;
    dsrClearanceSearchQuery.clear();
    provider.toCustomerReportDate = null;
    provider.fromCustomerReportDate = null;
    provider.selectedRegionForCustomerReport = 'Region';
    // selectedRegionForDSR = "All";
    // _toDate=null;
    // _fromDate=null;
    // selectedDsrStatus = "REQUESTED";

    notifyListeners();
  }

  ///coupon redemption report
  int couponRedemptionReportPageSize = 50;

  int couponRedemptionReportCurrentPageIndex = 0;
  int couponRedemptionReportTotalPages = 0;
  int couponRedemptionReportDocCount = 0;

  bool isLoadingCouponRedemptionReport = false;
  bool isUsingAlgoliaForCouponRedemptionReport = false;

  TextEditingController couponRedemptionReportSearchQuery =
      TextEditingController();

  List<CouponRedemptionReportModel> couponRedemptionReportList = [];
  List<CouponRedemptionReportModel> filterCouponRedemptionReportList = [];

  void clearCouponRedemptionReport() {
    couponRedemptionReportSearchQuery.clear();
    couponRedemptionReportList.clear();
    filterCouponRedemptionReportList.clear();
    couponRedemptionReportCurrentPageIndex = 0;
    couponRedemptionReportTotalPages = 0;
    couponRedemptionReportDocCount = 0;
    isUsingAlgoliaForCouponRedemptionReport = false;
    resetCouponRedemptionReportPaginationCursors();
    notifyListeners();
  }

  void assignSerialNumbersCouponRedemptionReport(
      List<CouponRedemptionReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  /// Enriches any CouponRedemptionReportModel rows that are missing leaf numbers
  /// by looking up the bill from the BILLS collection in Firestore.
  Future<void> _enrichCouponRedemptionListWithLeafNumbers(
      List<CouponRedemptionReportModel> list) async {
    final needsEnrichment = list.where((m) {
      final hasBillLeaf =
          m.redeemedLeafNumber.trim().isNotEmpty && m.redeemedLeafNumber.trim() != '-';
      final hasCouponLeaf = m.coupons.any((c) =>
          c.redeemedLeafNumber.trim().isNotEmpty && c.redeemedLeafNumber.trim() != '-');
      return !hasBillLeaf || !hasCouponLeaf;
    }).toList();

    if (needsEnrichment.isEmpty) return;

    final billIds = needsEnrichment
        .map((m) => m.billId.trim())
        .where((b) => b.isNotEmpty && b != '-')
        .toSet()
        .toList();
    if (billIds.isEmpty) return;

    try {
      final db = FirebaseFirestore.instance;
      final Set<String> allSearchBillIds = {};
      for (final b in billIds) {
        allSearchBillIds.add(b);
        if (b.contains('_')) {
          allSearchBillIds.add(b.split('_').last);
        }
      }

      final List<String> searchList = allSearchBillIds.toList();
      for (int i = 0; i < searchList.length; i += 30) {
        final chunk = searchList.sublist(
            i, i + 30 > searchList.length ? searchList.length : i + 30);
        final snap = await db
            .collection('BILLS')
            .where(FieldPath.documentId, whereIn: chunk)
            .get();

        for (final doc in snap.docs) {
          final data = doc.data();
          final rawBillId = doc.id.trim();
          final billIdField = (data['BILL_ID'] ?? doc.id).toString().trim();

          List<String> rootLeafs = [];
          if (data['REDEEMED_LEAF_NUMBERS'] is List) {
            rootLeafs = (data['REDEEMED_LEAF_NUMBERS'] as List)
                .map((e) => e.toString().trim())
                .where((e) => e.isNotEmpty && e != '-')
                .toList();
          } else if (data['LEAF_NUMBERS'] is List) {
            rootLeafs = (data['LEAF_NUMBERS'] as List)
                .map((e) => e.toString().trim())
                .where((e) => e.isNotEmpty && e != '-')
                .toList();
          } else if (data['REDEEMED_LEAF_NUMBER'] != null) {
            final s = data['REDEEMED_LEAF_NUMBER'].toString().trim();
            if (s.isNotEmpty && s != '-') rootLeafs.add(s);
          }

          final Map<String, List<String>> couponIdToLeafs = {};
          final Map<String, List<String>> couponNameToLeafs = {};
          if (data['COUPON_DETAILS'] is List) {
            for (final c in data['COUPON_DETAILS']) {
              if (c is Map) {
                final cId = (c['coupon_id'] ?? c['couponId'] ?? '').toString().trim();
                final cName = (c['coupon_name'] ?? c['couponName'] ?? '')
                    .toString()
                    .trim()
                    .toLowerCase();
                List<String> cLeafs = [];
                if (c['leaf_numbers'] is List) {
                  cLeafs = (c['leaf_numbers'] as List)
                      .map((e) => e.toString().trim())
                      .where((e) => e.isNotEmpty && e != '-')
                      .toList();
                } else if (c['leafNumbers'] is List) {
                  cLeafs = (c['leafNumbers'] as List)
                      .map((e) => e.toString().trim())
                      .where((e) => e.isNotEmpty && e != '-')
                      .toList();
                } else if (c['leaf_number'] != null || c['leaf_barcode'] != null) {
                  final s = (c['leaf_number'] ?? c['leaf_barcode']).toString().trim();
                  if (s.isNotEmpty && s != '-') cLeafs.add(s);
                }
                if (cLeafs.isNotEmpty) {
                  if (cId.isNotEmpty) couponIdToLeafs[cId] = cLeafs;
                  if (cName.isNotEmpty) couponNameToLeafs[cName] = cLeafs;
                  if (rootLeafs.isEmpty) rootLeafs.addAll(cLeafs);
                }
              }
            }
          }

          final rootLeafStr = rootLeafs.join(', ');

          for (final m in list) {
            final mId = m.billId.trim();
            final matches = mId == rawBillId ||
                mId == billIdField ||
                (rawBillId.isNotEmpty && mId.endsWith(rawBillId)) ||
                (billIdField.isNotEmpty && mId.endsWith(billIdField)) ||
                (rawBillId.isNotEmpty && rawBillId.endsWith(mId));

            if (matches) {
              if (rootLeafStr.isNotEmpty &&
                  (m.redeemedLeafNumber.trim().isEmpty || m.redeemedLeafNumber.trim() == '-')) {
                m.redeemedLeafNumber = rootLeafStr;
              }
              for (final c in m.coupons) {
                final cId = c.couponId.trim();
                final cName = c.couponName.trim().toLowerCase();
                if (couponIdToLeafs.containsKey(cId) && couponIdToLeafs[cId]!.isNotEmpty) {
                  c.redeemedLeafNumber = couponIdToLeafs[cId]!.join(', ');
                } else if (couponNameToLeafs.containsKey(cName) && couponNameToLeafs[cName]!.isNotEmpty) {
                  c.redeemedLeafNumber = couponNameToLeafs[cName]!.join(', ');
                } else if (rootLeafStr.isNotEmpty &&
                    (c.redeemedLeafNumber.trim().isEmpty || c.redeemedLeafNumber.trim() == '-')) {
                  c.redeemedLeafNumber = rootLeafStr;
                }
              }
            }
          }
        }
      }
    } catch (e) {
      debugPrint('_enrichCouponRedemptionListWithLeafNumbers error: $e');
    }
  }

  void _processFetchedDataForCouponRedemptionReport(
      List<CouponRedemptionReportModel> results) {
    couponRedemptionReportList = results;

    filterCouponRedemptionReportList =
        List<CouponRedemptionReportModel>.from(results);

    notifyListeners();
  }

  bool hasActiveCouponRedemptionFilters({
    String? queryText,
    String? regionQuery,
    String? customerCategory,
    String? routeQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
  }) {
    return (queryText != null && queryText.trim().isNotEmpty) ||
        (regionQuery != null && regionQuery != "Region") ||
        (routeQuery != null && routeQuery != "Route") ||
        (customerCategory != null && customerCategory != "Customer Type") ||
        (fromDate != null && toDate != null) ||
        (staffType != null &&
            staffType.isNotEmpty &&
            staffType != "Staff Type" &&
            staffType != "All") ||
        (customerName != null && customerName.isNotEmpty);
  }

  Future<void> fetchInitialCouponRedemptionReportApi({
    String? queryText,
    String? customerCategory,
    String? regionQuery,
    String? routeQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    isLoadingCouponRedemptionReport = true;
    notifyListeners();

    try {
      final uri = Uri.parse('$backendUrl/api/coupon-redemptions/initial');

      final body = {
        'queryText': queryText,
        'regionQuery': regionQuery,
        'routeQuery': routeQuery,
        'customerCategory': customerCategory,
        'fromDate': fromDate?.toIso8601String(),
        'toDate': toDate?.toIso8601String(),
        'staffType': staffType,
        'customerName': customerName,
        'pageSize': couponRedemptionReportPageSize,
      };

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode != 200) {
        debugPrint('fetchInitialCouponRedemptionReportApi failed: ${response.statusCode} ${response.body}');
        return;
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;

      if (decoded['success'] != true) {
        debugPrint('fetchInitialCouponRedemptionReportApi error: ${decoded['error']}');
        return;
      }

      isUsingAlgoliaForCouponRedemptionReport = false;
      couponRedemptionReportCurrentPageIndex = decoded['currentPage'] ?? 0;
      couponRedemptionReportTotalPages = decoded['totalPages'] ?? 0;
      couponRedemptionReportDocCount = decoded['docCount'] ?? 0;

      final List<dynamic> rawList = decoded['list'] ?? [];
      final results = rawList
          .map((e) => CouponRedemptionReportModel.fromMap(Map<String, dynamic>.from(e)))
          .toList();

      await _enrichCouponRedemptionListWithLeafNumbers(results);
      assignSerialNumbersCouponRedemptionReport(results, start: 1);
      _processFetchedDataForCouponRedemptionReport(results);
    } catch (e, st) {
      debugPrint('fetchInitialCouponRedemptionReportApi exception: $e\n$st');
    } finally {
      isLoadingCouponRedemptionReport = false;
      notifyListeners();
    }
  }

  Future<void> fetchInitialCouponRedemptionReport({
    String? queryText,
    String? customerCategory,
    String? regionQuery,
    String? routeQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    await fetchInitialCouponRedemptionReportApi(
      queryText: queryText,
      customerCategory: customerCategory,
      regionQuery: regionQuery,
      routeQuery: routeQuery,
      fromDate: fromDate,
      toDate: toDate,
      staffType: staffType,
      customerName: customerName,
    );
  }

  String getCouponShortName(String couponName) {
    switch (couponName.toLowerCase()) {
      case 'five gallon coupon':
        return '5G';
      case 'free of cost':
        return 'FOC';
      case 'monthly foc':
        return 'M FOC';
      default:
        return couponName;
    }
  }

  bool _isDownloadingCouponRedemptionExcel = false;
  bool get isDownloadingCouponRedemptionExcel =>
      _isDownloadingCouponRedemptionExcel;

  /// Fetches all coupon redemption report data from Algolia using batch pagination
  /// while preserving all active filters (region, route, customer category, date range, search query).
  Future<List<CouponRedemptionReportModel>>
      fetchAllCouponRedemptionDataForExport(AdminProvider adminPro) async {
    print("🚀 fetchAllCouponRedemptionDataForExport started (Algolia version)");

    final regionQuery = adminPro.selectedRegionForCustomerReport;
    final routeQuery = adminPro.selectedRouteNoForReport;
    final customerCategory = adminPro.selectedCustomerTypeForReport;
    final fromDate = adminPro.fromEnquiryReportDate;
    final toDate = adminPro.toEnquiryReportDate;
    final queryText = couponRedemptionReportSearchQuery.text.trim();
    final staffType = adminPro.selectedStaffTypeReport;
    final customerName = adminPro.selectedValueforreport;

    final filterableFields = {
      'ROUTE_NUMBER':
          (routeQuery == "Route" || routeQuery == "All" || routeQuery.isEmpty)
              ? null
              : routeQuery,
      'REGION': (regionQuery == "Region" ||
              regionQuery == "All" ||
              regionQuery.isEmpty)
          ? null
          : regionQuery,
      'CUSTOMER_CATEGORY': (customerCategory == "Customer Type" ||
              customerCategory == "All" ||
              customerCategory.isEmpty)
          ? null
          : customerCategory,
    };

    List<String> filtersList = [];

    filterableFields.forEach((key, value) {
      if (value != null && value.toString().trim().isNotEmpty) {
        filtersList.add('$key:"$value"');
      }
    });

    if (staffType.isNotEmpty &&
        staffType != "Staff Type" &&
        staffType != "All") {
      filtersList.add('ADDED_ADMIN_TYPE:"$staffType"');
    }

    if (customerName.isNotEmpty) {
      filtersList.add('CUSTOMER_NAME:"$customerName"');
    }

    filtersList.add('COUPON_COUNT > 0');
    filtersList.add('STATUS:"COMPLETED"');

    if (fromDate != null && toDate != null) {
      final startOfDay = DateTime(fromDate.year, fromDate.month, fromDate.day);
      final endOfDay =
          DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999);
      final fromMs = startOfDay.millisecondsSinceEpoch;
      final toMs = endOfDay.millisecondsSinceEpoch;
      filtersList.add(
          'ADDED_BY_DATE_MILLIS >= $fromMs AND ADDED_BY_DATE_MILLIS <= $toMs');
    }

    final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
    print("📌 Redemption Export Algolia Filters: $filters");

    List<CouponRedemptionReportModel> allResults = [];
    int page = 0;
    bool hasMore = true;
    const int hitsPerPage = 1000;

    try {
      while (hasMore) {
        final searchParams = SearchForHits(
          indexName: 'deposit report in report admin',
          query: queryText,
          hitsPerPage: hitsPerPage,
          page: page,
          filters: filters,
        );

        SearchResponses response = await _customerConsumptionReport.search(
          searchMethodParams: SearchMethodParams(
            requests: [searchParams],
          ),
        );

        final result = response.results.first;
        final hits = result['hits'] as List;

        print(
            "📥 Fetched Redemption Algolia page $page with ${hits.length} hits.");

        for (var hit in hits) {
          final data = Map<String, dynamic>.from(hit as Map);
          final model = CouponRedemptionReportModel.fromMap(data);
          if (model.totalCouponCount == 0) continue;
          allResults.add(model);
        }

        if (hits.length < hitsPerPage) {
          hasMore = false;
        } else {
          page++;
        }
      }

      await _enrichCouponRedemptionListWithLeafNumbers(allResults);

      // Sort by saleDate descending
      allResults.sort((a, b) {
        final timeA = a.saleDate?.millisecondsSinceEpoch ?? 0;
        final timeB = b.saleDate?.millisecondsSinceEpoch ?? 0;
        return timeB.compareTo(timeA);
      });

      // Assign sequential serial numbers starting from 1
      for (int i = 0; i < allResults.length; i++) {
        allResults[i].serialNumber = i + 1;
      }

      print(
          "✅ fetchAllCouponRedemptionDataForExport processed. Total models: ${allResults.length}");
      return allResults;
    } catch (e, st) {
      print("❌ Error in fetchAllCouponRedemptionDataForExport: $e\n$st");
      rethrow;
    }
  }
  Future<void> downloadCouponRedemptionReportAsExcelApi(AdminProvider adminPro) async {
    if (_isDownloadingCouponRedemptionExcel) return;
    _isDownloadingCouponRedemptionExcel = true;
    notifyListeners();

    try {
      // Update with your deployed server URL.
      final baseUri = Uri.parse(
        '$backendUrl/api/coupon-redemptions/report/coupon-redemption/excel-direct',
      );

      // Build query params — same fields the router's buildFilters()/Firestore
      // fallback expects. Only non-empty values are sent.
      final Map<String, String> queryParams = {};

      void addIfPresent(String key, String? value) {
        if (value != null && value.trim().isNotEmpty) {
          queryParams[key] = value;
        }
      }

      addIfPresent('regionQuery', adminPro.selectedRegionForCustomerReport);
      addIfPresent('routeQuery', adminPro.selectedRouteNoForReport);
      addIfPresent('customerCategory', adminPro.selectedCustomerTypeForReport);
      addIfPresent('staffType', adminPro.selectedStaffTypeReport);
      addIfPresent('customerName', adminPro.selectedValueforreport);
      addIfPresent('queryText', couponRedemptionReportSearchQuery.text.trim());

      if (adminPro.fromEnquiryReportDate != null) {
        queryParams['fromDate'] = adminPro.fromEnquiryReportDate!.toIso8601String();
      }
      if (adminPro.toEnquiryReportDate != null) {
        queryParams['toDate'] = adminPro.toEnquiryReportDate!.toIso8601String();
      }

      final uri = baseUri.replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw Exception(
          'Server error: ${response.statusCode} ${response.body}',
        );
      }

      final Uint8List bytes = response.bodyBytes;
      final fileName =
          "coupon_redemption_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

      if (kIsWeb) {
        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..style.display = 'none'
          ..download = fileName;

        html.document.body?.children.add(anchor);
        anchor.click();
        anchor.remove();
        html.Url.revokeObjectUrl(url);
      } else {

        print("✅ Saved to ");
        // Optional: use `open_file` or `share_plus` to open/share the file.
      }

      print("✅ Coupon Redemption Excel downloaded");
    } catch (e, st) {
      print("❌ Excel export error: $e\n$st");
      print("🔄 Falling back to client-side Excel generation...");
      _isDownloadingCouponRedemptionExcel = false;
      await downloadCouponRedemptionReportAsExcel(adminPro);
      return;
    } finally {
      _isDownloadingCouponRedemptionExcel = false;
      notifyListeners();
    }
  }
  Future<void> downloadCouponRedemptionReportAsExcel(
      AdminProvider adminPro) async {
    if (_isDownloadingCouponRedemptionExcel) return;
    _isDownloadingCouponRedemptionExcel = true;
    notifyListeners();

    try {
      final exportList = await fetchAllCouponRedemptionDataForExport(adminPro);

      final excel = Excel.createExcel();
      final sheetObject = excel['Coupon Redemption Report'];
      excel.setDefaultSheet('Coupon Redemption Report');

      if (excel.tables.keys.contains('Sheet1')) {
        try {
          excel.delete('Sheet1');
        } catch (e) {}
      }

      sheetObject.appendRow(['Coupon Redemption Report']);
      sheetObject.appendRow([]);

      // Find all unique coupon names in the exported list
      final Set<String> uniqueCoupons = {};
      for (var item in exportList) {
        for (var c in item.coupons) {
          final trimmed = c.couponName.trim();
          if (trimmed.isNotEmpty) {
            uniqueCoupons.add(trimmed);
          }
        }
      }
      final sortedCouponsList = uniqueCoupons.toList()..sort();

      final headers = [
        'Sl',
        'Added Date',
        'Region',
        'Route',
        'Customer Category',
        'Customer Name',
        'Customer ID',
        'Customer Phone',
        'Redeemed Leaf Number',
        ...sortedCouponsList,
      ];

      final CellStyle headerStyle = CellStyle(
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        backgroundColorHex: "#D9D9D9",
      );

      sheetObject.appendRow(headers);

      for (int i = 0; i < headers.length; i++) {
        final cell = sheetObject.cell(
          CellIndex.indexByColumnRow(rowIndex: 2, columnIndex: i),
        );
        cell.cellStyle = headerStyle;
      }

      // Fill data rows
      int serialNumber = 1;

      for (var item in exportList) {
        final addedDateStr = item.saleDate != null
            ? DateFormat('dd-MM-yyyy').format(item.saleDate!)
            : '-';

        final rLeaf = item.redeemedLeafNumber.trim();
        final cLeaf = item.coupons
            .map((c) => c.redeemedLeafNumber.trim())
            .where((s) => s.isNotEmpty && s != '-')
            .join(', ');
        final leafNumStr = (rLeaf.isNotEmpty && rLeaf != '-')
            ? rLeaf
            : (cLeaf.isNotEmpty ? cLeaf : '-');

        final List<dynamic> rowData = [
          serialNumber,
          addedDateStr,
          item.region,
          item.route,
          item.customerCategory,
          item.customerName,
          item.customerId,
          item.customerPhone,
          leafNumStr,
        ];

        for (var couponName in sortedCouponsList) {
          int count = 0;
          for (var c in item.coupons) {
            if (c.couponName.trim().toLowerCase() == couponName.toLowerCase()) {
              count += c.redeemedCount;
            }
          }
          rowData.add(count);
        }

        sheetObject.appendRow(rowData);
        serialNumber++;
      }

      for (int i = 0; i < headers.length; i++) {
        sheetObject.setColWidth(i, 20);
      }

      if (kIsWeb) {
        final fileBytes = excel.encode();
        if (fileBytes == null) return;

        final fileName =
            "coupon_redemption_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";
        final blob = html.Blob(
          [Uint8List.fromList(fileBytes)],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );

        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..style.display = 'none'
          ..download = fileName;

        html.document.body?.children.add(anchor);
        anchor.click();
        anchor.remove();
        html.Url.revokeObjectUrl(url);
      }

      print("✅ Coupon Redemption Excel downloaded");
    } catch (e, st) {
      print("❌ Excel export error: $e\n$st");
    } finally {
      _isDownloadingCouponRedemptionExcel = false;
      notifyListeners();
    }
  }

  Future<void> fetchCouponRedemptionReportAtPageApi(
    int pageIndex, {
    String? queryText,
    String? customerCategory,
    String? regionQuery,
    String? routeQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    if (pageIndex < 0 ||
        (couponRedemptionReportTotalPages > 0 &&
            pageIndex >= couponRedemptionReportTotalPages)) return;

    isLoadingCouponRedemptionReport = true;
    notifyListeners();

    try {
      final uri = Uri.parse('$backendUrl/api/coupon-redemptions/page');

      final body = {
        'pageIndex': pageIndex,
        'queryText': queryText,
        'regionQuery': regionQuery,
        'routeQuery': routeQuery,
        'customerCategory': customerCategory,
        'fromDate': fromDate?.toIso8601String(),
        'toDate': toDate?.toIso8601String(),
        'staffType': staffType,
        'customerName': customerName,
        'pageSize': couponRedemptionReportPageSize,
      };

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode != 200) {
        debugPrint('fetchCouponRedemptionReportAtPageApi failed: ${response.statusCode} ${response.body}');
        return;
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;

      if (decoded['success'] != true) {
        debugPrint('fetchCouponRedemptionReportAtPageApi error: ${decoded['error']}');
        return;
      }

      isUsingAlgoliaForCouponRedemptionReport = false;
      couponRedemptionReportCurrentPageIndex = decoded['currentPage'] ?? pageIndex;
      couponRedemptionReportTotalPages = decoded['totalPages'] ?? couponRedemptionReportTotalPages;
      couponRedemptionReportDocCount = decoded['docCount'] ?? couponRedemptionReportDocCount;

      final List<dynamic> rawList = decoded['list'] ?? [];
      final results = rawList
          .map((e) => CouponRedemptionReportModel.fromMap(Map<String, dynamic>.from(e)))
          .toList();

      await _enrichCouponRedemptionListWithLeafNumbers(results);

      assignSerialNumbersCouponRedemptionReport(
        results,
        start: pageIndex * couponRedemptionReportPageSize + 1,
      );

      _processFetchedDataForCouponRedemptionReport(results);
    } catch (e, st) {
      debugPrint('fetchCouponRedemptionReportAtPageApi exception: $e\n$st');
    } finally {
      isLoadingCouponRedemptionReport = false;
      notifyListeners();
    }
  }

  final Map<String, List<String>> _couponRedemptionCustomerNamesCache = {};

  Future<List<String>> getCouponRedemptionCustomerNames({
    String? region,
    String? route,
    String? staffType,
  }) async {
    final bool hasRegion = region != null &&
        region.trim().isNotEmpty &&
        region != 'All' &&
        region != 'Region';
    final bool hasRoute = route != null &&
        route.trim().isNotEmpty &&
        route != 'All' &&
        route != 'Route';
    final bool hasType = staffType != null &&
        staffType.trim().isNotEmpty &&
        staffType != 'All' &&
        staffType != 'Staff Type';

    if (!hasRegion && !hasRoute) {
      return [];
    }

    final cacheKey =
        '${hasRegion ? region.trim().toLowerCase() : ''}|${hasRoute ? route.trim().toLowerCase() : ''}|${hasType ? staffType.trim().toLowerCase() : ''}';
    if (_couponRedemptionCustomerNamesCache.containsKey(cacheKey)) {
      return List<String>.from(_couponRedemptionCustomerNamesCache[cacheKey]!);
    }

    try {
      final uri = Uri.parse('$backendUrl/api/coupon-redemptions/page');
      final body = {
        'pageIndex': 0,
        'regionQuery': hasRegion ? region : 'Region',
        'routeQuery': hasRoute ? route : 'Route',
        'staffType': hasType ? staffType : 'Staff Type',
        'pageSize': 500,
      };
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );
      if (response.statusCode != 200) return [];
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      if (decoded['success'] != true) return [];
      final List<dynamic> rawList = decoded['list'] ?? [];
      final names = rawList
          .map((e) =>
              (e['CUSTOMER_NAME'] ?? e['customerName'] ?? '').toString().trim())
          .where((name) => name.isNotEmpty)
          .toSet()
          .toList()
        ..sort();
      _couponRedemptionCustomerNamesCache[cacheKey] = names;
      return List<String>.from(names);
    } catch (e) {
      debugPrint('getCouponRedemptionCustomerNames error: $e');
      return [];
    }
  }

  Future<void> fetchCouponRedemptionReportAtPage(
    int pageIndex, {
    String? queryText,
    String? customerCategory,
    String? regionQuery,
    String? routeQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
  }) async {
    await fetchCouponRedemptionReportAtPageApi(
      pageIndex,
      queryText: queryText,
      customerCategory: customerCategory,
      regionQuery: regionQuery,
      routeQuery: routeQuery,
      fromDate: fromDate,
      toDate: toDate,
      staffType: staffType,
      customerName: customerName,
    );
  }

  static final SearchClient _customerConsumptionReport = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
  );
  // ---------------- SHARED HELPERS ----------------

  final Map<int, DocumentSnapshot<Map<String, dynamic>>> _couponRedemptionReportPageCursors = {};
  String _lastCouponRedemptionReportFilterSignature = '';

  String _buildCouponRedemptionReportFilterSignature({
    String? regionQuery,
    String? routeQuery,
    String? customerCategory,
    String? staffType,
    String? customerName,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      regionQuery,
      routeQuery,
      customerCategory,
      staffType,
      customerName,
      fromDate?.toIso8601String(),
      toDate?.toIso8601String(),
    ].join('|');
  }

// ==================================================================
// DISPATCHER
// ==================================================================
  Future<List<CouponRedemptionReportModel>> searchCouponRedemptionReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerCategory,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
    int page = 0,
  }) async {
    final hasQueryText = queryText != null && queryText.trim().isNotEmpty;

    if (hasQueryText) {
      isUsingAlgoliaForCouponRedemptionReport = true;
      return _searchCouponRedemptionReportWithAlgolia(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerCategory: customerCategory,
        fromDate: fromDate,
        toDate: toDate,
        staffType: staffType,
        customerName: customerName,
        page: page,
      );
    }

    isUsingAlgoliaForCouponRedemptionReport = false;
    return _searchCouponRedemptionReportFirestoreCursorPaginated(
      regionQuery: regionQuery,
      routeQuery: routeQuery,
      customerCategory: customerCategory,
      fromDate: fromDate,
      toDate: toDate,
      staffType: staffType,
      customerName: customerName,
      page: page,
    );
  }

// ==================================================================
// PATH A: queryText IS PROVIDED — Algolia (unchanged logic). On failure
// or 0 hits, falls back to Path B (structured filters + cursor
// pagination), queryText dropped.
// ==================================================================
  Future<List<CouponRedemptionReportModel>> _searchCouponRedemptionReportWithAlgolia({
    required String queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerCategory,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
    required int page,
  }) async {
    try {
      final filterableFields = {
        'ROUTE_NUMBER': (routeQuery == null || routeQuery == "Route") ? null : routeQuery,
        'REGION': (regionQuery == null || regionQuery == "Region") ? null : regionQuery,
        'CUSTOMER_CATEGORY':
        (customerCategory == null || customerCategory == "Customer Type") ? null : customerCategory,
      };

      List<String> filtersList = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (staffType != null && staffType.isNotEmpty && staffType != "Staff Type" && staffType != "All") {
        filtersList.add('ADDED_ADMIN_TYPE:"$staffType"');
      }

      if (customerName != null && customerName.isNotEmpty) {
        filtersList.add('CUSTOMER_NAME:"$customerName"');
      }

      filtersList.add('COUPON_COUNT > 0');

      if (fromDate != null && toDate != null) {
        final startOfDay =
            DateTime(fromDate.year, fromDate.month, fromDate.day);
        final endOfDay =
            DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999);
        final fromMs = startOfDay.millisecondsSinceEpoch;
        final toMs = endOfDay.millisecondsSinceEpoch;
        filtersList.add(
            'ADDED_BY_DATE_MILLIS >= $fromMs AND ADDED_BY_DATE_MILLIS <= $toMs');
      }

      if (filtersList.isNotEmpty || queryText.trim().isNotEmpty) {
        filtersList.insert(0, 'STATUS:"COMPLETED"');
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      debugPrint("📌 Algolia Filters Sent: $filters");

      final searchParams = SearchForHits(
        indexName: 'deposit report in report admin',
        query: queryText.trim(),
        hitsPerPage: couponRedemptionReportPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _customerConsumptionReport.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      if (hits.isNotEmpty) {
        couponRedemptionReportDocCount = result['nbHits'] ?? hits.length;
        couponRedemptionReportTotalPages = result['nbPages'] ?? 1;
        couponRedemptionReportCurrentPageIndex = result['page'] ?? 0;

        List<CouponRedemptionReportModel> results = [];
        for (var hit in hits) {
          final data = Map<String, dynamic>.from(hit as Map);
          final model = CouponRedemptionReportModel.fromMap(data);

          // Skip if no redeemed coupons
          if (model.totalCouponCount == 0) continue;

          results.add(model);
        }

        if (results.isNotEmpty) {
          return results;
        }
      }
    } catch (e, st) {
      debugPrint("❌ Algolia search error for CouponRedemptionReport: $e\n$st");
    }
return [];
  }

// ==================================================================
// PATH B: queryText IS EMPTY (or Algolia fallback) — cursor-based
// Firestore pagination against BILLS. STATUS + COUPON_COUNT are always
// mandatory filters (mirrors the unconditional Algolia filters above).
// ==================================================================
  Query<Map<String, dynamic>> _buildCouponRedemptionReportBaseQuery({
    String? regionQuery,
    String? routeQuery,
    String? customerCategory,
    String? staffType,
    String? customerName,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    Query<Map<String, dynamic>> ref = db.collection("BILLS");

    ref = ref.where('STATUS', isEqualTo: 'COMPLETED');
    // NOTE: no COUPON_COUNT filter here — filtered locally instead,
    // so orderBy('ADDED_BY_DATE_MILLIS') stays valid.

    if (routeQuery != null && routeQuery != "Route" && routeQuery.trim().isNotEmpty) {
      ref = ref.where('ROUTE_NUMBER', isEqualTo: routeQuery);
    }
    if (regionQuery != null && regionQuery != "Region" && regionQuery.trim().isNotEmpty) {
      ref = ref.where('REGION', isEqualTo: regionQuery);
    }
    if (customerCategory != null && customerCategory != "Customer Type" && customerCategory.trim().isNotEmpty) {
      ref = ref.where('CUSTOMER_CATEGORY', isEqualTo: customerCategory);
    }
    if (staffType != null && staffType.isNotEmpty && staffType != "Staff Type" && staffType != "All") {
      ref = ref.where('ADDED_ADMIN_TYPE', isEqualTo: staffType);
    }
    if (customerName != null && customerName.isNotEmpty) {
      ref = ref.where('CUSTOMER_NAME', isEqualTo: customerName);
    }
    if (fromDate != null && toDate != null) {
      final startOfDay = DateTime(fromDate.year, fromDate.month, fromDate.day);
      final endOfDay = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999, 999);

      ref = ref
          .where('ADDED_BY_DATE_MILLIS', isGreaterThanOrEqualTo: startOfDay.millisecondsSinceEpoch)
          .where('ADDED_BY_DATE_MILLIS', isLessThanOrEqualTo: endOfDay.millisecondsSinceEpoch);
    }

    return ref.orderBy('ADDED_BY_DATE_MILLIS', descending: true);
  }

  /// Separate, standalone query for the accurate total count.
  /// No orderBy here, so the COUPON_COUNT inequality is legal on its own.
  Query<Map<String, dynamic>> _buildCouponRedemptionReportCountQuery({
    String? regionQuery,
    String? routeQuery,
    String? customerCategory,
    String? staffType,
    String? customerName,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    Query<Map<String, dynamic>> ref = db.collection("BILLS");

    ref = ref.where('STATUS', isEqualTo: 'COMPLETED');
    ref = ref.where('COUPON_COUNT', isGreaterThan: 0);

    if (routeQuery != null && routeQuery != "Route" && routeQuery.trim().isNotEmpty) {
      ref = ref.where('ROUTE_NUMBER', isEqualTo: routeQuery);
    }
    if (regionQuery != null && regionQuery != "Region" && regionQuery.trim().isNotEmpty) {
      ref = ref.where('REGION', isEqualTo: regionQuery);
    }
    if (customerCategory != null && customerCategory != "Customer Type" && customerCategory.trim().isNotEmpty) {
      ref = ref.where('CUSTOMER_CATEGORY', isEqualTo: customerCategory);
    }
    if (staffType != null && staffType.isNotEmpty && staffType != "Staff Type" && staffType != "All") {
      ref = ref.where('ADDED_ADMIN_TYPE', isEqualTo: staffType);
    }
    if (customerName != null && customerName.isNotEmpty) {
      ref = ref.where('CUSTOMER_NAME', isEqualTo: customerName);
    }
    if (fromDate != null && toDate != null) {
      final startOfDay = DateTime(fromDate.year, fromDate.month, fromDate.day);
      final endOfDay = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999, 999);

      ref = ref
          .where('ADDED_BY_DATE_MILLIS', isGreaterThanOrEqualTo: startOfDay.millisecondsSinceEpoch)
          .where('ADDED_BY_DATE_MILLIS', isLessThanOrEqualTo: endOfDay.millisecondsSinceEpoch);
    }

    // No orderBy — count() doesn't need one, and this keeps the
    // COUPON_COUNT inequality legal as the query's only inequality field.
    return ref;
  }

  Future<List<CouponRedemptionReportModel>> _searchCouponRedemptionReportFirestoreCursorPaginated({
    String? regionQuery,
    String? routeQuery,
    String? customerCategory,
    DateTime? fromDate,
    DateTime? toDate,
    String? staffType,
    String? customerName,
    required int page, // 0-based: first page MUST be called with page = 0
  }) async {
    try {
      debugPrint("🔍 Firestore BILLS (coupon redemption report) with cursor pagination...");

      final finalHitsPerPage = couponRedemptionReportPageSize;

      final signature = _buildCouponRedemptionReportFilterSignature(
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerCategory: customerCategory,
        staffType: staffType,
        customerName: customerName,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (signature != _lastCouponRedemptionReportFilterSignature) {
        _couponRedemptionReportPageCursors.clear();
        _lastCouponRedemptionReportFilterSignature = signature;
      }

      // Find nearest cached cursor at or before the requested page
      int startPage = 0;
      DocumentSnapshot<Map<String, dynamic>>? startAfterDoc;
      for (int p = page - 1; p >= 0; p--) {
        if (_couponRedemptionReportPageCursors.containsKey(p)) {
          startPage = p + 1;
          startAfterDoc = _couponRedemptionReportPageCursors[p];
          break;
        }
      }

      List<CouponRedemptionReportModel> targetPageResults = [];
      bool ranOutOfData = false;

      for (int p = startPage; p <= page; p++) {
        final List<CouponRedemptionReportModel> pageResults = [];
        DocumentSnapshot<Map<String, dynamic>>? lastDocForThisPage;

        // Keep pulling raw docs until this page is actually FULL
        // (or there's genuinely no more data), since local filtering
        // can drop some docs from each raw batch.
        while (pageResults.length < finalHitsPerPage) {
          Query<Map<String, dynamic>> pageQuery = _buildCouponRedemptionReportBaseQuery(
            regionQuery: regionQuery,
            routeQuery: routeQuery,
            customerCategory: customerCategory,
            staffType: staffType,
            customerName: customerName,
            fromDate: fromDate,
            toDate: toDate,
          ).limit(finalHitsPerPage - pageResults.length);

          if (startAfterDoc != null) {
            pageQuery = pageQuery.startAfterDocument(startAfterDoc);
          }

          final snapshot = await pageQuery.get();

          if (snapshot.docs.isEmpty) {
            ranOutOfData = true;
            break;
          }

          // Advance cursor past every raw doc looked at, filtered or not
          startAfterDoc = snapshot.docs.last;
          lastDocForThisPage = snapshot.docs.last;

          for (final doc in snapshot.docs) {
            final model = CouponRedemptionReportModel.fromMap(doc.data());
            // Local filter: skip bills with no redeemed coupons
            if (model.totalCouponCount == 0) continue;
            pageResults.add(model);
          }
        }

        // Cache the cursor based on the last RAW doc actually consumed
        // for this page, so the next page starts exactly where this left off.
        if (lastDocForThisPage != null) {
          _couponRedemptionReportPageCursors[p] = lastDocForThisPage;
        }

        if (p == page) {
          targetPageResults = pageResults;
        }

        if (ranOutOfData) break;
      }

      couponRedemptionReportCurrentPageIndex = page;

      if (ranOutOfData && targetPageResults.isEmpty && page > 0) {
        debugPrint("🔍 Requested Coupon Redemption Report page $page is beyond available data.");
        return [];
      }

      // Accurate total count via the separate, dedicated count query
      // (COUPON_COUNT > 0, no orderBy — legal on its own).
      if(page==0) {
        final countSnapshot = await _buildCouponRedemptionReportCountQuery(
          regionQuery: regionQuery,
          routeQuery: routeQuery,
          customerCategory: customerCategory,
          staffType: staffType,
          customerName: customerName,
          fromDate: fromDate,
          toDate: toDate,
        ).count().get();
        couponRedemptionReportDocCount = countSnapshot.count ?? 0;
        couponRedemptionReportTotalPages =
            (couponRedemptionReportDocCount / finalHitsPerPage).ceil().clamp(
                1, 1 << 31);
      }

      return targetPageResults;
    } catch (e, st) {
      debugPrint("❌ Firestore cursor pagination error (CouponRedemptionReport): $e\n$st");
      return [];
    }
  }

  /// Call on "Clear filters" so stale cursors don't leak across filter sets.
  void resetCouponRedemptionReportPaginationCursors() {
    _couponRedemptionReportPageCursors.clear();
    _lastCouponRedemptionReportFilterSignature = '';
    couponRedemptionReportCurrentPageIndex = 0;
  }
  // Future<List<CouponRedemptionReportModel>> searchCouponRedemptionReport({
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? customerCategory,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   String? staffType,
  //   String? customerName,
  //   int page = 0,
  // }) async {
  //   try {
  //     final filterableFields = {
  //       'ROUTE_NUMBER':
  //           (routeQuery == null || routeQuery == "Route") ? null : routeQuery,
  //       'REGION': (regionQuery == null || regionQuery == "Region")
  //           ? null
  //           : regionQuery,
  //       'CUSTOMER_CATEGORY':
  //           (customerCategory == null || customerCategory == "Customer Type")
  //               ? null
  //               : customerCategory,
  //     };
  //
  //     List<String> filtersList = [];
  //
  //     /// Basic Filters
  //     filterableFields.forEach((key, value) {
  //       if (value != null && value.toString().trim().isNotEmpty) {
  //         filtersList.add('$key:"$value"');
  //       }
  //     });
  //
  //     // Staff Type filter
  //     if (staffType != null &&
  //         staffType.isNotEmpty &&
  //         staffType != "Staff Type" &&
  //         staffType != "All") {
  //       filtersList.add('ADDED_ADMIN_TYPE:"$staffType"');
  //     }
  //
  //     // Customer Name filter
  //     if (customerName != null &&
  //         customerName.isNotEmpty) {
  //       filtersList.add('CUSTOMER_NAME:"$customerName"');
  //     }
  //
  //     /// Only bills with coupons
  //     filtersList.add('COUPON_COUNT > 0');
  //
  //     /// Date filter
  //     if (fromDate != null && toDate != null) {
  //       final fromMs = fromDate.millisecondsSinceEpoch;
  //       final toMs = toDate.millisecondsSinceEpoch;
  //       filtersList.add(
  //           'ADDED_BY_DATE_MILLIS >= $fromMs AND ADDED_BY_DATE_MILLIS <= $toMs');
  //     }
  //
  //     /// Only completed bills
  //     if (filtersList.isNotEmpty ||
  //         (queryText != null && queryText.trim().isNotEmpty)) {
  //       filtersList.insert(0, 'STATUS:"COMPLETED"');
  //     }
  //
  //     final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
  //
  //     if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
  //       print("No filters and no queryText — skipping Algolia request.");
  //       return [];
  //     }
  //
  //     print("Algolia Filters Sent: $filters");
  //
  //     final searchParams = SearchForHits(
  //       indexName: 'bills filter',
  //       query: queryText?.trim() ?? "",
  //       hitsPerPage: couponRedemptionReportPageSize,
  //       page: page,
  //       filters: filters,
  //     );
  //
  //     SearchResponses response = await _customerConsumptionReport.search(
  //       searchMethodParams: SearchMethodParams(
  //         requests: [searchParams],
  //       ),
  //     );
  //
  //     final result = response.results.first;
  //     final hits = result['hits'] as List;
  //
  //     couponRedemptionReportDocCount = result['nbHits'] ?? hits.length;
  //     couponRedemptionReportTotalPages = result['nbPages'] ?? 1;
  //     couponRedemptionReportCurrentPageIndex = result['page'] ?? 0;
  //
  //     List<CouponRedemptionReportModel> results = [];
  //     for (var hit in hits) {
  //       final data = Map<String, dynamic>.from(hit as Map);
  //
  //       final model = CouponRedemptionReportModel.fromMap(data);
  //
  //       /// Skip if no redeemed coupons
  //       if (model.totalCouponCount == 0) continue;
  //
  //       results.add(model);
  //     }
  //     return results;
  //   } catch (e, st) {
  //     debugPrint("Algolia search error for CouponRedemptionReport: $e\n$st");
  //
  //     return [];
  //   }
  // }

  // ==========================================
  // CANCELLED DSR REPORT SECTION
  // ==========================================

  bool isLoadingCancelledDsrReport = false;
  bool isUsingAlgoliaForCancelledDsrReport = false;
  int cancelledDsrReportPageSize = 50;
  int cancelledDsrReportCurrentPageIndex = 0;
  int cancelledDsrReportTotalPages = 0;
  int cancelledDsrReportDocCount = 0;

  List<CancelledDsrReportModel> cancelledDsrReportList = [];
  List<CancelledDsrReportModel> filteredCancelledDsrReportList = [];
  TextEditingController cancelledDsrSearchQuery = TextEditingController();
  String selectedServiceDayForCancelledDsr = "Service Day";

  void setSelectedServiceDayForCancelledDsr(String day) {
    selectedServiceDayForCancelledDsr = day;
    notifyListeners();
  }

  void assignCancelledDsrSerialNumbers(List<CancelledDsrReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }

  void _processFetchedDataForCancelledDsr(
      List<CancelledDsrReportModel> results) {
    cancelledDsrReportList = results;
    filteredCancelledDsrReportList =
        List<CancelledDsrReportModel>.from(results);
    notifyListeners();
  }

  bool hasCancelledDsrActiveFilters({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
  }) {
    return [
      queryText,
      regionQuery,
      routeQuery,
      customerTypeQuery,
      serviceDayQuery,
      fromDate,
      toDate,
      staff,
      staffType,
    ].any((e) =>
        e != null &&
        e.toString().trim().isNotEmpty &&
        e.toString() != "Region" &&
        e.toString() != "Route" &&
        e.toString() != "Customer Type" &&
        e.toString() != "Service Day" &&
        e.toString() != "Staff Type" &&
        e.toString() != "Select Staff");
  }

  static final SearchClient _cancelledDsrClient = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
  );


  // ---------------- PUBLIC PAGINATION STATE ----------------
  // Read these after calling searchCancelledDsr() to drive pagination UI.

  // ---------------- CURSOR CACHE (Path B only) ----------------
  // Maps page number -> the last DocumentSnapshot of that page.
  // Cleared whenever the filter set changes, since a new filter set means
  // a new result ordering and old cursors are no longer valid.
  final Map<int, DocumentSnapshot<Map<String, dynamic>>> _pageCursors = {};
  String _lastFilterSignature = '';

  String _buildFilterSignature({
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
  }) {
    return [
      regionQuery,
      routeQuery,
      customerTypeQuery,
      serviceDayQuery,
      fromDate?.toIso8601String(),
      toDate?.toIso8601String(),
      staff,
      staffType,
    ].join('|');
  }

  Future<List<CancelledDsrReportModel>> searchCancelledDsr({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
    int page = 0,
    int? hitsPerPage,
  }) async {
    final hasQueryText = queryText != null && queryText.trim().isNotEmpty;

    if (hasQueryText) {
      return _searchWithAlgolia(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        fromDate: fromDate,
        toDate: toDate,
        staff: staff,
        staffType: staffType,
        page: page,
        hitsPerPage: hitsPerPage,
      );
    }

    return _searchFirestoreCursorPaginated(
      regionQuery: regionQuery,
      routeQuery: routeQuery,
      customerTypeQuery: customerTypeQuery,
      serviceDayQuery: serviceDayQuery,
      fromDate: fromDate,
      toDate: toDate,
      staff: staff,
      staffType: staffType,
      page: page,
      hitsPerPage: hitsPerPage,
    );
  }

  // ==================================================================
  // PATH A: queryText IS PROVIDED — Algolia search, with Firestore
  // slice-based fallback if Algolia fails or returns 0 hits.
  // ==================================================================
  Future<List<CancelledDsrReportModel>> _searchWithAlgolia({
    required String queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
    required int page,
    int? hitsPerPage,
  }) async {
    try {
      final filterableFields = <String, dynamic?>{
        'REGION': (regionQuery != null && regionQuery != "Region")
            ? regionQuery
            : null,
        'ROUTE': (routeQuery != null &&
            routeQuery.trim().isNotEmpty &&
            routeQuery != "Route")
            ? routeQuery
            : null,
        'CUSTOMER_CATEGORY':
        (customerTypeQuery != null && customerTypeQuery != "Customer Type")
            ? customerTypeQuery
            : null,
        'SERVICE_DAY':
        (serviceDayQuery != null && serviceDayQuery != "Service Day")
            ? serviceDayQuery
            : null,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        final from = fromDate.millisecondsSinceEpoch;
        final to = toDate.millisecondsSinceEpoch;
        filtersList.add('CANCELLED_DATE >= $from AND CANCELLED_DATE <= $to');
      }

      if (staffType != null &&
          staffType.isNotEmpty &&
          staffType != "Staff Type" &&
          staffType != "All") {
        filtersList.add('CANCELLED_STAFF_ROLE:"$staffType"');
      }

      if (staff != null && staff.isNotEmpty && staff != "Select Staff") {
        filtersList.add('CANCELLED_STAFF:"$staff"');
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      final searchParams = SearchForHits(
        indexName: 'cancelled dsr in report admin',
        query: queryText.trim(),
        hitsPerPage: hitsPerPage ?? cancelledDsrReportPageSize,
        page: page,
        filters: filters,
      );

      final response = await _cancelledDsrClient.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      if (hits.isNotEmpty) {
        if (hitsPerPage == null) {
          cancelledDsrReportDocCount = result['nbHits'] ?? hits.length;
          cancelledDsrReportTotalPages = result['nbPages'] ?? 1;
          cancelledDsrReportCurrentPageIndex = result['page'] ?? 0;
        }
        debugPrint("Hits: ${hits.length}");
        return hits
            .map((hit) => CancelledDsrReportModel.fromMap(
          Map<String, dynamic>.from(hit as Map),
        ))
            .toList();
      }
      debugPrint(" Algolia CancelledDsr search success$cancelledDsrReportDocCount");
    } catch (e, st) {
      debugPrint("❌ Algolia CancelledDsr search error: $e\n$st");
    }
return [];
  }

  // ==================================================================
  // PATH B: queryText IS EMPTY — cursor-based Firestore pagination.
  // Every filter is pushed into the Firestore query itself. Only
  // SERVICE_DAY has a local fallback path, used ONLY if it turns out to
  // be a plain string field rather than an array (see note below).
  // ==================================================================

  // Builds the filtered + ordered Firestore query (everything except
  // limit/startAfterDocument, which are applied per-page in the caller).
  List<String>? _mapCustomerTypeQueryToStoredValues(String customerTypeQuery) {
    final trimmed = customerTypeQuery.trim();
    final lower = trimmed.toLowerCase();

    if (lower == 'sales man' || lower == 'salesman') {
      return ['Salesman', 'Sales Man','salesman'];
    }
    if (lower == 'sales executive' || lower == 'salesexecutive') {
      return ['salesexecutive', 'sales executive'];
    }if ( lower == 'driver') {
      return ['Driver', 'driver'];
    }if (lower == 'customercare' || lower == 'customer care') {
      return ['Customer Care', 'customer care'];
    }
    // Fallback: no mapping needed, use as-is.
    return [trimmed];
  }
  Query<Map<String, dynamic>> _buildBaseQuery({
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
  }) {
    Query<Map<String, dynamic>> ref = db.collection("CANCELLED_DSR");

    if (regionQuery != null && regionQuery != "Region" && regionQuery.isNotEmpty) {
      ref = ref.where('REGION', isEqualTo: regionQuery);
    }
    if (routeQuery != null && routeQuery.trim().isNotEmpty && routeQuery != "Route") {
      ref = ref.where('ROUTE', isEqualTo: routeQuery);
    }

    // CUSTOMER_CATEGORY / CUSTOMER_TYPE fallback via OR filter.
    // Requires cloud_firestore >= 4.9.0 for Filter.or.
    if (customerTypeQuery != null && customerTypeQuery != "Customer Type" && customerTypeQuery.isNotEmpty) {
      ref = ref.where(
        Filter.or(
          Filter('CUSTOMER_CATEGORY', isEqualTo: customerTypeQuery),
          Filter('CUSTOMER_TYPE', isEqualTo: customerTypeQuery),
        ),
      );
    }

    // ⚠️ SERVICE_DAY: pushed as array-contains, ASSUMING it's an array
    // field. If your real documents store SERVICE_DAY as a plain string,
    // this cannot be safely combined with cursor pagination (a raw page
    // of N docs could yield a different number of actual string-matches,
    // breaking exact page sizes). Confirm the real field type before
    // relying on this in production.
    if (serviceDayQuery != null && serviceDayQuery != "Service Day" && serviceDayQuery.isNotEmpty) {
      ref = ref.where('SERVICE_DAY', arrayContains: serviceDayQuery);
    }

    if (staffType != null && staffType.isNotEmpty && staffType != "Staff Type" && staffType != "All") {
      ref = ref.where('CANCELLED_STAFF_TYPE', isEqualTo: staffType);
    }

    if (staff != null && staff.isNotEmpty && staff != "Select Staff") {
      ref = ref.where('CANCELLED_STAFF', isEqualTo: staff);
    }

    if (fromDate != null && toDate != null) {
      final startOfDay = DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0);
      final endOfDay = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
      ref = ref
          .where('CANCELLED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where('CANCELLED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
    }

    return ref.orderBy('CANCELLED_DATE', descending: true);
  }

  Future<List<CancelledDsrReportModel>> _searchFirestoreCursorPaginated({
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
    required int page,
    int? hitsPerPage,
  }) async {
    try {
      debugPrint("🔍 No queryText — Firestore CANCELLED_DSR with cursor pagination...");

      final finalHitsPerPage = hitsPerPage ?? cancelledDsrReportPageSize;

      final signature = _buildFilterSignature(
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        fromDate: fromDate,
        toDate: toDate,
        staff: staff,
        staffType: staffType,
      );

      // Filters changed since last call -> old cursors are invalid, reset.
      if (signature != _lastFilterSignature) {
        _pageCursors.clear();
        _lastFilterSignature = signature;
      }

      // Find the highest cached page <= requested page to resume from,
      // so we don't re-walk pages we've already visited.
      int startPage = 0;
      DocumentSnapshot<Map<String, dynamic>>? startAfterDoc;

      for (int p = page-1; p >= 0; p--) {
        if (_pageCursors.containsKey(p)) {
          startPage = p + 1;
          startAfterDoc = _pageCursors[p];
          break;
        }
      }

      List<QueryDocumentSnapshot<Map<String, dynamic>>> targetPageDocs = [];
      bool ranOutOfData = false;

      for (int p = startPage; p <= page; p++) {
        Query<Map<String, dynamic>> pageQuery = _buildBaseQuery(
          regionQuery: regionQuery,
          routeQuery: routeQuery,
          customerTypeQuery: customerTypeQuery,
          serviceDayQuery: serviceDayQuery,
          fromDate: fromDate,
          toDate: toDate,
          staff: staff,
          staffType: staffType,
        ).limit(finalHitsPerPage);

        if (startAfterDoc != null) {
          pageQuery = pageQuery.startAfterDocument(startAfterDoc);
        }

        final snapshot = await pageQuery.get();

        if (snapshot.docs.isEmpty) {
          ranOutOfData = true;
          break;
        }

        _pageCursors[p] = snapshot.docs.last;
        startAfterDoc = snapshot.docs.last;

        if (p == page) {
          targetPageDocs = snapshot.docs;
        }
      }

      cancelledDsrReportCurrentPageIndex = page;

      if (ranOutOfData && targetPageDocs.isEmpty) {
        debugPrint("🔍 Requested page $page is beyond available data.");
        return [];
      }

      // NOTE: Firestore doesn't give a cheap total row count for
      // cursor-paginated queries. If your UI needs an exact "Page X of Y",
      // uncomment the block below to run a count() aggregation (cheap —
      // it doesn't read full documents, unlike get()). Left commented out
      // by default to avoid an extra network call on every page turn.
      //
      final countSnapshot = await _buildBaseQuery(
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        fromDate: fromDate,
        toDate: toDate,
        staff: staff,
        staffType: staffType,
      ).count().get();
      cancelledDsrReportDocCount = countSnapshot.count ?? 0;
      cancelledDsrReportTotalPages =
          (cancelledDsrReportDocCount / finalHitsPerPage).ceil().clamp(1, 1 << 31);

      return targetPageDocs
          .map((doc) => CancelledDsrReportModel.fromMap(doc.data()))
          .toList();
    } catch (e, st) {
      debugPrint("❌ Firestore cursor pagination error (no queryText path): $e\n$st");
      return [];
    }
  }

  /// Call this whenever the user changes any filter in the UI, so stale
  /// cursors from the previous filter set don't leak into new results.
  /// (Also handled automatically inside _searchFirestoreCursorPaginated
  /// via the filter signature check, but exposing this lets you reset
  /// explicitly too, e.g. on a "Clear filters" button.)
  void resetPaginationCursors() {
    _pageCursors.clear();
    _lastFilterSignature = '';
    cancelledDsrReportCurrentPageIndex = 0;
  }
  // Future<List<CancelledDsrReportModel>> searchCancelledDsr({
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? customerTypeQuery,
  //   String? serviceDayQuery,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   String? staff,
  //   String? staffType,
  //   int page = 0,
  //   int? hitsPerPage,
  // }) async {
  //   try {
  //     final filterableFields = <String, dynamic?>{
  //       'REGION': (regionQuery != null && regionQuery != "Region")
  //           ? regionQuery
  //           : null,
  //       'ROUTE': (routeQuery != null &&
  //               routeQuery.trim().isNotEmpty &&
  //               routeQuery != "Route")
  //           ? routeQuery
  //           : null,
  //       'CUSTOMER_CATEGORY':
  //           (customerTypeQuery != null && customerTypeQuery != "Customer Type")
  //               ? customerTypeQuery
  //               : null,
  //       'SERVICE_DAY':
  //           (serviceDayQuery != null && serviceDayQuery != "Service Day")
  //               ? serviceDayQuery
  //               : null,
  //     };
  //
  //     List<String> filtersList = [];
  //     filterableFields.forEach((key, value) {
  //       if (value != null && value.toString().trim().isNotEmpty) {
  //         filtersList.add('$key:"$value"');
  //       }
  //     });
  //
  //     if (fromDate != null && toDate != null) {
  //       final from = fromDate.millisecondsSinceEpoch;
  //       final to = toDate.millisecondsSinceEpoch;
  //       filtersList.add('CANCELLED_DATE >= $from AND CANCELLED_DATE <= $to');
  //     }
  //
  //     if (staffType != null &&
  //         staffType.isNotEmpty &&
  //         staffType != "Staff Type" &&
  //         staffType != "All") {
  //       // Typically added admin type is what maps to staffType in report datasets
  //       filtersList.add('CANCELLED_STAFF_TYPE:"$staffType"');
  //     }
  //
  //     if (staff != null && staff.isNotEmpty && staff != "Select Staff") {
  //       filtersList.add('CANCELLED_STAFF:"$staff"');
  //     }
  //
  //     final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
  //
  //     final searchParams = SearchForHits(
  //       indexName: 'cancel dsr',
  //       query: queryText?.trim() ?? '',
  //       hitsPerPage: hitsPerPage ?? cancelledDsrReportPageSize,
  //       page: page,
  //       filters: filters,
  //     );
  //
  //     final response = await _cancelledDsrClient.search(
  //       searchMethodParams: SearchMethodParams(requests: [searchParams]),
  //     );
  //
  //     final result = response.results.first;
  //     final hits = result['hits'] as List;
  //
  //     if (hits.isNotEmpty) {
  //       if (hitsPerPage == null) {
  //         cancelledDsrReportDocCount = result['nbHits'] ?? hits.length;
  //         cancelledDsrReportTotalPages = result['nbPages'] ?? 1;
  //         cancelledDsrReportCurrentPageIndex = result['page'] ?? 0;
  //       }
  //
  //       return hits
  //           .map((hit) => CancelledDsrReportModel.fromMap(
  //                 Map<String, dynamic>.from(hit as Map),
  //               ))
  //           .toList();
  //     }
  //   } catch (e, st) {
  //     debugPrint("❌ Algolia CancelledDsr search error: $e\n$st");
  //   }
  //
  //   // FALLBACK TO FIRESTORE DIRECT QUERY (WITH IN-MEMORY FILTERING & SORTING)
  //   try {
  //     debugPrint(
  //         "🔍 Algolia returned 0 hits or failed. Querying Firestore CANCELLED_DSR directly...");
  //     final querySnapshot = await db.collection("CANCELLED_DSR").get();
  //     List<CancelledDsrReportModel> list = [];
  //
  //     for (var doc in querySnapshot.docs) {
  //       final data = doc.data();
  //
  //       // 1. Region filter
  //       if (regionQuery != null &&
  //           regionQuery != "Region" &&
  //           regionQuery.isNotEmpty) {
  //         if (data['REGION'] != regionQuery) {
  //           continue;
  //         }
  //       }
  //
  //       // 2. Route filter
  //       if (routeQuery != null &&
  //           routeQuery != "Route" &&
  //           routeQuery.isNotEmpty) {
  //         if (data['ROUTE'] != routeQuery) {
  //           continue;
  //         }
  //       }
  //
  //       // 3. Service day filter
  //       if (serviceDayQuery != null &&
  //           serviceDayQuery != "Service Day" &&
  //           serviceDayQuery.isNotEmpty) {
  //         final serviceDays = data['SERVICE_DAY'];
  //         if (serviceDays is List) {
  //           if (!serviceDays.contains(serviceDayQuery)) {
  //             continue;
  //           }
  //         } else if (serviceDays is String) {
  //           if (!serviceDays.contains(serviceDayQuery)) {
  //             continue;
  //           }
  //         } else {
  //           continue;
  //         }
  //       }
  //
  //       // 4. Date filter
  //       final rawDate = data['CANCELLED_DATE'];
  //       DateTime? cancelledDate;
  //       if (rawDate is Timestamp) {
  //         cancelledDate = rawDate.toDate();
  //       } else if (rawDate is int) {
  //         cancelledDate = DateTime.fromMillisecondsSinceEpoch(rawDate);
  //       } else if (rawDate is String) {
  //         cancelledDate = DateTime.tryParse(rawDate);
  //       }
  //
  //       if (fromDate != null && toDate != null) {
  //         if (cancelledDate == null) continue;
  //         final startOfDay =
  //             DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0);
  //         final endOfDay =
  //             DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
  //         if (cancelledDate.isBefore(startOfDay) ||
  //             cancelledDate.isAfter(endOfDay)) {
  //           continue;
  //         }
  //       }
  //
  //       final model = CancelledDsrReportModel.fromMap(data);
  //
  //       // 5. Query text search (name, code/id, phone no)
  //       if (queryText != null && queryText.isNotEmpty) {
  //         final queryLower = queryText.toLowerCase();
  //         final nameMatch =
  //             model.customerName.toLowerCase().contains(queryLower);
  //         final codeMatch =
  //             model.customerCode.toLowerCase().contains(queryLower);
  //         final idMatch = model.customerId.toLowerCase().contains(queryLower);
  //         final phoneMatch =
  //             model.customerPhone.toLowerCase().contains(queryLower);
  //         if (!nameMatch && !codeMatch && !idMatch && !phoneMatch) {
  //           continue;
  //         }
  //       }
  //
  //       // 6. Customer type (classification)
  //       if (customerTypeQuery != null &&
  //           customerTypeQuery != "Customer Type" &&
  //           customerTypeQuery.isNotEmpty) {
  //         final docCategory =
  //             data['CUSTOMER_CATEGORY'] ?? data['CUSTOMER_TYPE'] ?? '';
  //         if (docCategory.toString().toLowerCase() !=
  //             customerTypeQuery.toLowerCase()) {
  //           continue;
  //         }
  //       }
  //
  //       // 7. Staff Type filter
  //       if (staffType != null &&
  //           staffType.isNotEmpty &&
  //           staffType != "Staff Type" &&
  //           staffType != "All") {
  //         final role = data['CANCELLED_STAFF_ROLE'] ?? '';
  //         if (role.toString().toLowerCase() != staffType.toLowerCase()) {
  //           continue;
  //         }
  //       }
  //
  //       // 8. Staff Name filter
  //       if (staff != null && staff.isNotEmpty && staff != "Select Staff") {
  //         final staffName = data['CANCELLED_STAFF'] ?? '';
  //         if (staffName.toString().toLowerCase() != staff.toLowerCase()) {
  //           continue;
  //         }
  //       }
  //
  //       list.add(model);
  //     }
  //
  //     // Sort by cancelled date descending
  //     list.sort((a, b) => b.cancelledDate.compareTo(a.cancelledDate));
  //
  //     final finalHitsPerPage = hitsPerPage ?? cancelledDsrReportPageSize;
  //     if (hitsPerPage == null) {
  //       cancelledDsrReportDocCount = list.length;
  //       cancelledDsrReportTotalPages = (list.length / finalHitsPerPage).ceil();
  //       if (cancelledDsrReportTotalPages == 0) cancelledDsrReportTotalPages = 1;
  //       cancelledDsrReportCurrentPageIndex = page;
  //     }
  //
  //     final startIdx = page * finalHitsPerPage;
  //     if (startIdx >= list.length) {
  //       return [];
  //     }
  //     final endIdx = (startIdx + finalHitsPerPage) < list.length
  //         ? (startIdx + finalHitsPerPage)
  //         : list.length;
  //     return list.sublist(startIdx, endIdx);
  //   } catch (e, st) {
  //     debugPrint("❌ Firestore fallback search error: $e\n$st");
  //     return [];
  //   }
  // }

  Future<void> fetchCancelledDsrReportFromBigQuery({
    int page = 0,
    int? hitsPerPage,
    BuildContext? context,
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
    String? cancelType,
  }) async {
    final limit = hitsPerPage ?? cancelledDsrReportPageSize;
    final queryParams = <String, String>{
      'page': page.toString(),
      'pageSize': limit.toString(),
    };

    void addIfNotEmpty(String key, String? value) {
      if (value != null &&
          value.trim().isNotEmpty &&
          value != "All" &&
          value != "Region" &&
          value != "Route" &&
          value != "Customer Type" &&
          value != "Service Day" &&
          value != "Staff Type" &&
          value != "Select Staff" &&
          value != "Cancel Type") {
        queryParams[key] = value.trim();
      }
    }

    addIfNotEmpty('queryText', queryText);
    addIfNotEmpty('regionQuery', regionQuery);
    addIfNotEmpty('routeQuery', routeQuery);
    addIfNotEmpty('customerTypeQuery', customerTypeQuery);
    addIfNotEmpty('serviceDayQuery', serviceDayQuery);
    addIfNotEmpty('staff', staff);
    addIfNotEmpty('staffType', staffType);
    addIfNotEmpty('cancelType', cancelType);
    addIfNotEmpty('CANCELLED_REASON', cancelType);

    if (fromDate != null) {
      queryParams['fromDate'] = fromDate.toIso8601String();
      queryParams['startDate'] = fromDate.toIso8601String();
    }
    if (toDate != null) {
      queryParams['toDate'] = toDate.toIso8601String();
      queryParams['endDate'] = toDate.toIso8601String();
    }

    try {
      final uri = Uri.parse('$backendUrl/api/admin/cancelled-dsr-report-bigquery')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final List<dynamic> listData = jsonResponse['data'] ?? [];
          final results = listData.map((e) {
            return CancelledDsrReportModel.fromMap(Map<String, dynamic>.from(e));
          }).toList();

          cancelledDsrReportDocCount = jsonResponse['totalCount'] ?? results.length;
          cancelledDsrReportTotalPages = jsonResponse['totalPages'] ??
              ((cancelledDsrReportDocCount / limit).ceil().clamp(1, 1 << 31));
          cancelledDsrReportCurrentPageIndex = page;

          final startSerial = (page * limit) + 1;
          assignCancelledDsrSerialNumbers(results, start: startSerial);
          _processFetchedDataForCancelledDsr(results);
        } else {
          throw Exception(jsonResponse['message'] ?? 'Failed to load report');
        }
      } else {
        const errorMsg = "Backend server is not reachable.";
        debugPrint("❌ Failed to fetch Cancelled DSR Report BigQuery (Status: ${response.statusCode})");
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(errorMsg),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 4),
            ),
          );
        }
      }
    } catch (e, st) {
      debugPrint("❌ BigQuery search error (CancelledDsr): $e\n$st");
      const errorMsg = "Backend server is not reachable.";
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(errorMsg),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 4),
          ),
        );
      }
    }
  }

  Future<void> fetchInitialCancelledDsrReport({
    BuildContext? context,
    int page = 0,
    int? pageSize,
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
    String? cancelType,
  }) async {
    isLoadingCancelledDsrReport = true;
    isUsingAlgoliaForCancelledDsrReport = true;
    notifyListeners();

    try {
      cancelledDsrReportCurrentPageIndex = page;

      await fetchCancelledDsrReportFromBigQuery(
        page: page,
        hitsPerPage: pageSize,
        context: context,
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        fromDate: fromDate,
        toDate: toDate,
        staff: staff,
        staffType: staffType,
        cancelType: cancelType,
      );
    } finally {
      isLoadingCancelledDsrReport = false;
      notifyListeners();
    }
  }

  Future<void> fetchCancelledDsrReportAtPage(
    int pageIndex, {
    int? pageSize,
    BuildContext? context,
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
    String? cancelType,
  }) async {
    if (pageIndex < 0 || (cancelledDsrReportTotalPages > 0 && pageIndex >= cancelledDsrReportTotalPages)) return;

    isLoadingCancelledDsrReport = true;
    notifyListeners();

    try {
      await fetchCancelledDsrReportFromBigQuery(
        page: pageIndex,
        hitsPerPage: pageSize,
        context: context,
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        fromDate: fromDate,
        toDate: toDate,
        staff: staff,
        staffType: staffType,
        cancelType: cancelType,
      );
    } finally {
      isLoadingCancelledDsrReport = false;
      notifyListeners();
    }
  }

  void refreshCancelledDsrReport(AdminProvider adPro) {
    adPro.selectedRegionForCustomerReport = "Region";
    adPro.setSelectedRouteForCustomerReport("Route");
    adPro.selectedCustomerTypeForReport = "Customer Type";
    adPro.fromCustomerReportDate = null;
    adPro.toCustomerReportDate = null;
    adPro.setSelectedStaffTypeReport("Staff Type");
    adPro.updateSelectedValue("");

    selectedServiceDayForCancelledDsr = "Service Day";
    cancelledDsrSearchQuery.clear();
    cancelledDsrReportList.clear();
    filteredCancelledDsrReportList.clear();
    cancelledDsrReportCurrentPageIndex = 0;
    cancelledDsrReportTotalPages = 0;
    cancelledDsrReportDocCount = 0;
    isUsingAlgoliaForCancelledDsrReport = false;
    notifyListeners();
  }

  bool _isDownloadingCancelledDsrExcel = false;
  bool get isDownloadingCancelledDsrExcel => _isDownloadingCancelledDsrExcel;
  Future<void> exportAllCancelledDsrExcelApi({
    BuildContext? context,
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
    String? cancelType,
  }) async {
    if (_isDownloadingCancelledDsrExcel) {
      debugPrint('⏳ Download in progress...');
      return;
    }
    _isDownloadingCancelledDsrExcel = true;
    notifyListeners();

    try {
      // ---- BUILD QUERY PARAMS ----
      final queryParams = <String, String>{};

      void addIfNotEmpty(String key, String? value) {
        if (value != null &&
            value.trim().isNotEmpty &&
            value != "All" &&
            value != "Region" &&
            value != "Route" &&
            value != "Customer Type" &&
            value != "Service Day" &&
            value != "Staff Type" &&
            value != "Select Staff" &&
            value != "Cancel Type") {
          queryParams[key] = value.trim();
        }
      }

      addIfNotEmpty('queryText', queryText);
      addIfNotEmpty('regionQuery', regionQuery);
      addIfNotEmpty('routeQuery', routeQuery);
      addIfNotEmpty('customerTypeQuery', customerTypeQuery);
      addIfNotEmpty('serviceDayQuery', serviceDayQuery);
      addIfNotEmpty('staff', staff);
      addIfNotEmpty('staffType', staffType);
      addIfNotEmpty('cancelType', cancelType);
      addIfNotEmpty('CANCELLED_REASON', cancelType);

      if (fromDate != null) {
        queryParams['fromDate'] = fromDate.toIso8601String();
        queryParams['startDate'] = fromDate.toIso8601String();
      }
      if (toDate != null) {
        queryParams['toDate'] = toDate.toIso8601String();
        queryParams['endDate'] = toDate.toIso8601String();
      }

      // Try BigQuery excel route first, fallback to excel-direct
      final bigQueryUri = Uri.parse('$backendUrl/api/admin/cancelled-dsr-report-bigquery/excel')
          .replace(queryParameters: queryParams);
      final fallbackUri = Uri.parse('$backendUrl/api/cancelled-dsr-report/cancelled-dsr/excel-direct')
          .replace(queryParameters: queryParams);

      http.Response response = await http.get(bigQueryUri);
      if (response.statusCode != 200) {
        
        response = await http.get(fallbackUri);
      }

      if (response.statusCode != 200) {
        throw Exception(
            'Failed to download report: ${response.statusCode} ${response.body}');
      }

      final bytes = response.bodyBytes;

      final fileName =
          'cancelled_dsr_report_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.xlsx';

      if (kIsWeb) {
        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );

        final url = html.Url.createObjectUrlFromBlob(blob);

        html.AnchorElement(href: url)
          ..setAttribute('download', fileName)
          ..click();

        html.Url.revokeObjectUrl(url);

        debugPrint('✅ Cancelled DSR Excel downloaded');
      }
    } catch (e, stackTrace) {
      debugPrint('❌ Excel export error for Cancelled DSR: $e\n$stackTrace');
      const errorMsg = "Backend server is not reachable. Please check";
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(errorMsg),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 4),
          ),
        );
      }
    } finally {
      _isDownloadingCancelledDsrExcel = false;
      notifyListeners();
    }
  }
  Future<void> exportAllCancelledDsrExcel({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? staff,
    String? staffType,
  }) async {
    if (_isDownloadingCancelledDsrExcel) {
      debugPrint('⏳ Download in progress...');
      return;
    }
    _isDownloadingCancelledDsrExcel = true;
    notifyListeners();

    try {
      List<CancelledDsrReportModel> allData = [];
      int page = 0;
      bool hasMore = true;

      while (hasMore) {
        final results = await searchCancelledDsr(
          queryText: queryText,
          regionQuery: regionQuery,
          routeQuery: routeQuery,
          customerTypeQuery: customerTypeQuery,
          serviceDayQuery: serviceDayQuery,
          fromDate: fromDate,
          toDate: toDate,
          staff: staff,
          staffType: staffType,
          page: page,
          hitsPerPage: 100,
        );

        allData.addAll(results);

        if (results.length < 100) {
          hasMore = false;
        } else {
          page++;
        }
      }

      assignCancelledDsrSerialNumbers(allData, start: 1);

      final excel = Excel.createExcel();
      final customSheet = excel['Sheet1'];

      // Headers
      final headers = [
        'SL',
        'Cancelled Date',
        'Region',
        'Route',
        'Customer Code',
        'Customer ID',
        'Customer Name',
        'Customer Phone',
        'Location',
        'Building Name',
        'Building Number',
        'Room',
        'Service Day',
        'Cancelled Type',
        'Cancelled Reason',
        'Cancelled Staff',
        'Follow Up Staff',
        'Follow Up Remark',
      ];

      // Header styling
      for (int i = 0; i < headers.length; i++) {
        final cell = customSheet.cell(
          CellIndex.indexByColumnRow(
            columnIndex: i,
            rowIndex: 3,
          ),
        );

        cell.value = headers[i];
        cell.cellStyle = CellStyle(
          bold: true,
          horizontalAlign: HorizontalAlign.Center,
          backgroundColorHex: "#D9D9D9",
        );
      }

      // Fill data rows
      int row = 4;
      for (var item in allData) {
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
            .value = item.serialNo ?? '';
        customSheet
                .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
                .value =
            DateFormat('dd/MM/yyyy hh:mm a').format(item.cancelledDate);
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value = item.region;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
            .value = item.route;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
            .value = item.customerCode;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
            .value = item.customerId;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
            .value = item.customerName;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
            .value = item.customerPhone;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
            .value = item.location;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
            .value = item.buildingName;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
            .value = item.buildingNumber;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
            .value = item.room;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
            .value = item.serviceDay.join(', ');
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
            .value = item.cancelledType;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
            .value = item.cancelledReason;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
            .value = item.cancelledStaff;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
            .value = item.followUpStaff;
        customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row))
            .value = item.followUpRemark;
        row++;
      }

      // Column widths auto fit
      for (int i = 0; i < headers.length; i++) {
        customSheet.setColAutoFit(i);
      }

      // Download Excel
      final bytes = excel.encode();

      if (kIsWeb && bytes != null) {
        final fileName =
            "cancelled_dsr_report_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.xlsx";

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );

        final url = html.Url.createObjectUrlFromBlob(blob);

        html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();

        html.Url.revokeObjectUrl(url);
      }
      debugPrint("✅ Cancelled DSR Excel downloaded");
    } catch (e, st) {
      debugPrint("❌ Excel export error for Cancelled DSR: $e\n$st");
    } finally {
      _isDownloadingCancelledDsrExcel = false;
      notifyListeners();
    }
  }

  // ─── ADMIN PRICE REQUEST REPORT SECTION ─────────────────
  String _adminPriceRequestType = 'WATER_PRICE';
  String get adminPriceRequestType => _adminPriceRequestType;

  String _adminPriceRequestStatus = 'PENDING';
  String get adminPriceRequestStatus => _adminPriceRequestStatus;

  DateTime? _adminPriceReqFromDate;
  DateTime? get adminPriceReqFromDate => _adminPriceReqFromDate;

  DateTime? _adminPriceReqToDate;
  DateTime? get adminPriceReqToDate => _adminPriceReqToDate;

  String _adminPriceReqRoute = 'Route';
  String get adminPriceReqRoute => _adminPriceReqRoute;

  String _adminPriceReqRegion = 'Region';
  String get adminPriceReqRegion => _adminPriceReqRegion;

  final TextEditingController adminPriceRequestSearchController = TextEditingController();

  bool _isLoadingAdminPriceRequests = false;
  bool get isLoadingAdminPriceRequests => _isLoadingAdminPriceRequests;

  bool _isAdminPriceRequestFetched = false;
  bool get isAdminPriceRequestFetched => _isAdminPriceRequestFetched;

  bool _hasMoreAdminPriceRequests = true;
  bool get hasMoreAdminPriceRequests => _hasMoreAdminPriceRequests;

  bool _isFetchingMoreAdminPriceRequests = false;
  bool get isFetchingMoreAdminPriceRequests => _isFetchingMoreAdminPriceRequests;

  int adminPriceReportTotalCount = 0;
  int adminPriceReportTotalPages = 1;
  int adminPriceReportCurrentPageIndex = 0;
  int adminPriceReportPageSize = 50;

  String _adminPriceReqStaffType = 'Staff Type';
  String get adminPriceReqStaffType => _adminPriceReqStaffType;

  String _adminPriceReqStaffName = 'Staff';
  String get adminPriceReqStaffName => _adminPriceReqStaffName;

  List<WaterPriceRequestModel> adminWaterPriceRequestList = [];
  List<PetBottlePriceRequestModel> adminPetBottleRequestList = [];

  DocumentSnapshot? _lastAdminWaterPriceDoc;
  DocumentSnapshot? _lastAdminPetBottlePriceDoc;

  List<String> adminPriceReqRouteList = [];
  List<String> adminPriceReqRegionList = [];

  bool get hasAdminPriceRequestFilterSelected {
    final hasRegion = _adminPriceReqRegion != 'Region' && _adminPriceReqRegion != 'All' && _adminPriceReqRegion.trim().isNotEmpty;
    final hasRoute = _adminPriceReqRoute != 'Route' && _adminPriceReqRoute != 'All' && _adminPriceReqRoute.trim().isNotEmpty;
    final hasDate = _adminPriceReqFromDate != null || _adminPriceReqToDate != null;
    final hasStaffType = _adminPriceReqStaffType != 'Staff Type' && _adminPriceReqStaffType != 'All' && _adminPriceReqStaffType.trim().isNotEmpty;
    final hasStaffName = _adminPriceReqStaffName != 'Staff' && _adminPriceReqStaffName != 'All' && _adminPriceReqStaffName.trim().isNotEmpty;
    final hasSearch = adminPriceRequestSearchController.text.trim().isNotEmpty;
    return hasRegion || hasRoute || hasDate || hasStaffType || hasStaffName || hasSearch;
  }

  void setAdminPriceRequestType(String val) {
    _adminPriceRequestType = val;
    adminPriceReportCurrentPageIndex = 0;
    notifyListeners();
  }

  void setAdminPriceRequestStatus(String status) {
    _adminPriceRequestStatus = status;
    adminPriceReportCurrentPageIndex = 0;
    notifyListeners();
  }

  void setAdminPriceReqFromDate(DateTime? dt) {
    _adminPriceReqFromDate = dt;
    adminPriceReportCurrentPageIndex = 0;
    notifyListeners();
  }

  void setAdminPriceReqToDate(DateTime? dt) {
    _adminPriceReqToDate = dt;
    adminPriceReportCurrentPageIndex = 0;
    notifyListeners();
  }

  void setAdminPriceReqRoute(String? route) {
    _adminPriceReqRoute = route ?? 'Route';
    adminPriceReportCurrentPageIndex = 0;
    notifyListeners();
  }

  void setAdminPriceReqRegion(String? region) {
    _adminPriceReqRegion = region ?? 'Region';
    _adminPriceReqRoute = 'Route';
    adminPriceReportCurrentPageIndex = 0;
    fetchAdminRoutes(region: _adminPriceReqRegion);
    notifyListeners();
  }

  void setAdminPriceReqStaffType(String? val) {
    _adminPriceReqStaffType = val ?? 'Staff Type';
    adminPriceReportCurrentPageIndex = 0;
    notifyListeners();
  }

  void setAdminPriceReqStaffName(String? val) {
    _adminPriceReqStaffName = val ?? 'Staff';
    adminPriceReportCurrentPageIndex = 0;
    notifyListeners();
  }

  void clearAdminPriceRequestFilters() {
    _adminPriceRequestType = 'WATER_PRICE';
    _adminPriceRequestStatus = 'PENDING';
    _adminPriceReqFromDate = null;
    _adminPriceReqToDate = null;
    _adminPriceReqRoute = 'Route';
    _adminPriceReqRegion = 'Region';
    _adminPriceReqStaffType = 'Staff Type';
    _adminPriceReqStaffName = 'Staff';
    adminPriceRequestSearchController.clear();
    _isLoadingAdminPriceRequests = false;
    _isAdminPriceRequestFetched = false;
    _hasMoreAdminPriceRequests = true;
    _lastAdminWaterPriceDoc = null;
    _lastAdminPetBottlePriceDoc = null;
    adminPriceReportTotalCount = 0;
    adminPriceReportTotalPages = 1;
    adminPriceReportCurrentPageIndex = 0;
    adminWaterPriceRequestList.clear();
    adminPetBottleRequestList.clear();
    notifyListeners();
  }

  void refreshAdminPriceRequestReport(AdminProvider adPro) {
    clearAdminPriceRequestFilters();
    fetchAdminRegions();
    fetchAdminRoutes();
    fetchAdminPriceRequestReport();
  }

  List<String>? _cachedAdminRegions;
  final Map<String, List<String>> _cachedAdminRoutesMap = {};

  void clearAdminRegionsAndRoutesCache() {
    _cachedAdminRegions = null;
    _cachedAdminRoutesMap.clear();
  }

  Future<void> fetchAdminRegions({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedAdminRegions != null) {
      adminPriceReqRegionList = List<String>.from(_cachedAdminRegions!);
      notifyListeners();
      return;
    }
    try {
      final snap = await db.collection('REGIONS').get();
      final List<String> regions = [];
      for (var doc in snap.docs) {
        final rName = doc.data()['REGION_NAME']?.toString() ?? doc.data()['REGION']?.toString();
        if (rName != null && rName.isNotEmpty && !regions.contains(rName)) {
          regions.add(rName);
        }
      }
      regions.sort();
      adminPriceReqRegionList = regions;
      _cachedAdminRegions = List<String>.from(regions);
      notifyListeners();
    } catch (e) {
      debugPrint('fetchAdminRegions error: $e');
    }
  }

  Future<void> fetchAdminRoutes({String? region, bool forceRefresh = false}) async {
    final targetRegion = (region ?? _adminPriceReqRegion).trim();
    if (!forceRefresh && _cachedAdminRoutesMap.containsKey(targetRegion)) {
      adminPriceReqRouteList = List<String>.from(_cachedAdminRoutesMap[targetRegion]!);
      notifyListeners();
      return;
    }
    try {
      final snap = await db.collection('ROUTES').get();
      final List<String> routes = [];
      for (var doc in snap.docs) {
        final data = doc.data();
        final rRegion = (data['REGION_NAME']?.toString() ?? data['REGION']?.toString() ?? '').trim();
        if (targetRegion != 'All' && targetRegion != 'Region' && targetRegion.isNotEmpty) {
          if (rRegion.toUpperCase() != targetRegion.toUpperCase()) continue;
        }
        final rNo = (data['ROUTE_NO']?.toString() ?? data['ROUTE_NUMBER']?.toString() ?? data['ROUTE']?.toString())?.trim();
        if (rNo != null && rNo.isNotEmpty && !routes.contains(rNo)) {
          routes.add(rNo);
        }
      }
      routes.sort();
      adminPriceReqRouteList = routes;
      _cachedAdminRoutesMap[targetRegion] = List<String>.from(routes);
      notifyListeners();
    } catch (e) {
      debugPrint('fetchAdminRoutes error: $e');
    }
  }

  Future<void> fetchAdminPriceRequestReport({
    BuildContext? context,
    int page = 0,
    int? pageSize,
    String? region,
    String? route,
    String? staffType,
    String? staffName,
    DateTime? fromDate,
    DateTime? toDate,
    String? queryText,
  }) async {
    if (_isLoadingAdminPriceRequests) {
      debugPrint("⏳ fetchAdminPriceRequestReport already in progress, skipping duplicate call.");
      return;
    }

    final limit = pageSize ?? adminPriceReportPageSize;
    _isLoadingAdminPriceRequests = true;
    _isAdminPriceRequestFetched = true;
    _hasMoreAdminPriceRequests = true;
    adminWaterPriceRequestList.clear();
    adminPetBottleRequestList.clear();
    notifyListeners();

    try {
      _adminPriceReqRegion = region ?? 'Region';
      _adminPriceReqRoute = route ?? 'Route';
      _adminPriceReqStaffType = staffType ?? 'Staff Type';
      _adminPriceReqStaffName = staffName ?? 'Staff';
      _adminPriceReqFromDate = fromDate;
      _adminPriceReqToDate = toDate;

      final targetRegion = _adminPriceReqRegion.trim();
      final targetRoute = _adminPriceReqRoute.trim();

      final queryParams = <String, String>{
        'type': _adminPriceRequestType,
        'status': _adminPriceRequestStatus,
        'page': page.toString(),
        'pageSize': limit.toString(),
      };

      if (targetRegion != 'Region' && targetRegion != 'All' && targetRegion.isNotEmpty) {
        queryParams['region'] = targetRegion;
      }
      if (targetRoute != 'Route' && targetRoute != 'All' && targetRoute.isNotEmpty) {
        queryParams['route'] = targetRoute;
      }
      if (_adminPriceReqStaffType != 'Staff Type' && _adminPriceReqStaffType != 'All' && _adminPriceReqStaffType.trim().isNotEmpty) {
        queryParams['staffType'] = _adminPriceReqStaffType.trim();
      }
      if (_adminPriceReqStaffName != 'Staff' && _adminPriceReqStaffName != 'All' && _adminPriceReqStaffName.trim().isNotEmpty) {
        queryParams['staffName'] = _adminPriceReqStaffName.trim();
      }

      if (fromDate != null) {
        queryParams['startDate'] = "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
      }
      if (toDate != null) {
        queryParams['endDate'] = "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}";
      }

      final search = queryText ?? adminPriceRequestSearchController.text;
      if (search.trim().isNotEmpty) {
        queryParams['searchText'] = search.trim();
      }

      final uri = Uri.parse('$backendUrl/api/admin/price-request-report-bigquery')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for Admin Price Request Report BigQuery: $uri");

      final response = await http.get(uri).timeout(const Duration(seconds: 45));

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        if (decoded is Map && decoded['success'] == false) {
          final errorMsg = decoded['message']?.toString() ?? "Failed to fetch Price Request report data";
          debugPrint("❌ Failed to fetch Admin Price Request Report BigQuery: $errorMsg");
          if (context != null && context.mounted) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMsg),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
                duration: const Duration(seconds: 4),
              ),
            );
          }
          return;
        }

        final List<dynamic> list = (decoded is Map && decoded['data'] is List)
            ? decoded['data'] as List<dynamic>
            : (decoded is List ? decoded : []);

        if (decoded is Map) {
          adminPriceReportTotalCount = decoded['totalCount'] is int
              ? decoded['totalCount']
              : int.tryParse(decoded['totalCount']?.toString() ?? '') ?? list.length;
          adminPriceReportTotalPages = decoded['totalPages'] is int
              ? decoded['totalPages']
              : ((adminPriceReportTotalCount / limit).ceil().clamp(1, 1 << 31));
          adminPriceReportCurrentPageIndex = page;
        } else {
          adminPriceReportTotalCount = list.length;
          adminPriceReportTotalPages = 1;
          adminPriceReportCurrentPageIndex = page;
        }

        adminWaterPriceRequestList.clear();
        adminPetBottleRequestList.clear();

        for (var rawItem in list) {
          if (rawItem is Map<String, dynamic>) {
            if (_adminPriceRequestType == 'WATER_PRICE') {
              final model = WaterPriceRequestModel.fromMap(
                (rawItem['id'] ?? rawItem['ID'] ?? rawItem['CUSTOMER_ID'] ?? '').toString(),
                rawItem,
              );
              adminWaterPriceRequestList.add(model);
            } else {
              final productKey = (rawItem['productKey'] ?? '').toString();
              final model = PetBottlePriceRequestModel.fromMap(
                (rawItem['docId'] ?? rawItem['id'] ?? '').toString(),
                rawItem,
                productKey,
              );
              adminPetBottleRequestList.add(model);
            }
          }
        }
      } else {
        debugPrint("❌ Failed to fetch Admin Price Request Report (Status: ${response.statusCode})");
        const errorMsg = "Backend server is not reachable. Please check";
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(errorMsg),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 4),
            ),
          );
        }
      }
    } catch (e, st) {
      debugPrint("❌ Error in fetchAdminPriceRequestReport BigQuery: $e\n$st");
      const errorMsg = "Backend server is not reachable. Please check";
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(errorMsg),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 4),
          ),
        );
      }
    } finally {
      _isLoadingAdminPriceRequests = false;
      notifyListeners();
    }
  }

  void fetchAdminPriceRequestReportAtPage(
    int page, {
    BuildContext? context,
    String? region,
    String? route,
    String? staffType,
    String? staffName,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    fetchAdminPriceRequestReport(
      context: context,
      page: page,
      pageSize: adminPriceReportPageSize,
      region: region ?? _adminPriceReqRegion,
      route: route ?? _adminPriceReqRoute,
      staffType: staffType ?? _adminPriceReqStaffType,
      staffName: staffName ?? _adminPriceReqStaffName,
      fromDate: fromDate ?? _adminPriceReqFromDate,
      toDate: toDate ?? _adminPriceReqToDate,
      queryText: adminPriceRequestSearchController.text,
    );
  }

  Future<void> fetchMoreAdminPriceRequests() async {
    if (_isFetchingMoreAdminPriceRequests || !_hasMoreAdminPriceRequests) return;
    if (adminPriceReportCurrentPageIndex + 1 >= adminPriceReportTotalPages) {
      _hasMoreAdminPriceRequests = false;
      notifyListeners();
      return;
    }
    fetchAdminPriceRequestReportAtPage(adminPriceReportCurrentPageIndex + 1);
  }

  // ==================== ADMIN FOC REQUEST REPORT LOGIC ====================
  String _adminFocRequestType = 'FOC';
  String _adminFocRequestStatus = 'PENDING';
  DateTime? _adminFocReqFromDate;
  DateTime? _adminFocReqToDate;
  String _adminFocReqRoute = 'All';
  String _adminFocReqRegion = 'Region';

  bool _isLoadingAdminFOCReport = false;
  bool _isAdminFocReportFetched = false;
  bool _isFetchingMoreAdminFOC = false;
  bool _hasMoreAdminFOC = true;

  int adminFocReportTotalCount = 0;
  int adminFocReportTotalPages = 1;
  int adminFocReportCurrentPageIndex = 0;
  int adminFocReportPageSize = 50;

  List<FOCCombinedModel> adminFocRequestList = [];
  List<FOCCombinedModel> adminMarketingFOCList = [];
  List<FOCCombinedModel> adminPetBottleFOCList = [];

  String get adminFocRequestType => _adminFocRequestType;
  String get adminFocRequestStatus => _adminFocRequestStatus;
  DateTime? get adminFocReqFromDate => _adminFocReqFromDate;
  DateTime? get adminFocReqToDate => _adminFocReqToDate;
  String get adminFocReqRoute => _adminFocReqRoute;
  String get adminFocReqRegion => _adminFocReqRegion;
  bool get isLoadingAdminFOCReport => _isLoadingAdminFOCReport;
  bool get isAdminFocReportFetched => _isAdminFocReportFetched;
  bool get isFetchingMoreAdminFOC => _isFetchingMoreAdminFOC;
  bool get hasMoreAdminFOC => _hasMoreAdminFOC;
  bool get hasAdminFocFilterSelected {
    final hasRegion = _adminFocReqRegion != 'Region' && _adminFocReqRegion != 'All' && _adminFocReqRegion.trim().isNotEmpty;
    final hasRoute = _adminFocReqRoute != 'Route' && _adminFocReqRoute != 'All' && _adminFocReqRoute.trim().isNotEmpty;
    final hasDate = _adminFocReqFromDate != null || _adminFocReqToDate != null;
    return hasRegion || hasRoute || hasDate;
  }

  void setAdminFocRequestType(String type) {
    _adminFocRequestType = type;
    notifyListeners();
  }

  void setAdminFocRequestStatus(String status) {
    _adminFocRequestStatus = status;
    notifyListeners();
  }

  void setAdminFocReqFromDate(DateTime? dt) {
    _adminFocReqFromDate = dt;
    notifyListeners();
  }

  void setAdminFocReqToDate(DateTime? dt) {
    _adminFocReqToDate = dt;
    notifyListeners();
  }

  void setAdminFocReqRoute(String? route) {
    _adminFocReqRoute = route ?? 'All';
    notifyListeners();
  }

  void setAdminFocReqRegion(String? region) {
    _adminFocReqRegion = region ?? 'Region';
    notifyListeners();
  }

  void clearAdminFOCRFilters() {
    _adminFocRequestType = 'FOC';
    _adminFocRequestStatus = 'PENDING';
    _adminFocReqFromDate = null;
    _adminFocReqToDate = null;
    _adminFocReqRoute = 'All';
    _adminFocReqRegion = 'Region';
    _isLoadingAdminFOCReport = false;
    _isAdminFocReportFetched = false;
    _isFetchingMoreAdminFOC = false;
    _hasMoreAdminFOC = true;
    adminFocReportTotalCount = 0;
    adminFocReportTotalPages = 1;
    adminFocReportCurrentPageIndex = 0;
    adminFocRequestList.clear();
    adminMarketingFOCList.clear();
    adminPetBottleFOCList.clear();
    notifyListeners();
  }

  Future<void> fetchAdminFOCReport({
    BuildContext? context,
    int page = 0,
    int? pageSize,
    String? region,
    String? route,
    String? staffType,
    String? staffName,
    DateTime? fromDate,
    DateTime? toDate,
    String? queryText,
  }) async {
    try {
      _isLoadingAdminFOCReport = true;
      _isAdminFocReportFetched = true;
      adminFocRequestList.clear();
      adminMarketingFOCList.clear();
      adminPetBottleFOCList.clear();
      notifyListeners();

      final limit = pageSize ?? adminFocReportPageSize;
      final targetRegion = (region ?? _adminFocReqRegion).trim();
      final targetRoute = (route ?? _adminFocReqRoute).trim();

      final Map<String, String> queryParams = {
        'type': _adminFocRequestType,
        'status': _adminFocRequestStatus,
        'page': page.toString(),
        'pageSize': limit.toString(),
      };

      if (targetRegion != 'Region' && targetRegion != 'All' && targetRegion.isNotEmpty) {
        queryParams['region'] = targetRegion;
      }
      if (targetRoute != 'Route' && targetRoute != 'All' && targetRoute.isNotEmpty) {
        queryParams['route'] = targetRoute;
      }
      if (staffType != null && staffType != 'Staff Type' && staffType != 'All' && staffType.trim().isNotEmpty) {
        queryParams['staffType'] = staffType.trim();
      }
      if (staffName != null && staffName != 'Staff' && staffName != 'All' && staffName.trim().isNotEmpty) {
        queryParams['staffName'] = staffName.trim();
      }
      if (fromDate != null) _adminFocReqFromDate = fromDate;
      if (toDate != null) _adminFocReqToDate = toDate;
      final startDt = fromDate ?? _adminFocReqFromDate;
      if (startDt != null) {
        queryParams['startDate'] = "${startDt.year}-${startDt.month.toString().padLeft(2, '0')}-${startDt.day.toString().padLeft(2, '0')}";
      }
      final endDt = toDate ?? _adminFocReqToDate;
      if (endDt != null) {
        queryParams['endDate'] = "${endDt.year}-${endDt.month.toString().padLeft(2, '0')}-${endDt.day.toString().padLeft(2, '0')}";
      }
      if (queryText != null && queryText.trim().isNotEmpty) {
        queryParams['queryText'] = queryText.trim();
      }

      final uri = Uri.parse('$backendUrl/api/admin/foc-request-report-bigquery')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for Admin FOC Request Report BigQuery: $uri");

      final response = await http.get(uri).timeout(const Duration(seconds: 45));

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        if (decoded is Map && decoded['success'] == false) {
          final errorMsg = decoded['message']?.toString() ?? "Failed to fetch FOC report data";
          debugPrint("❌ Failed to fetch Admin FOC Report BigQuery: $errorMsg");
          if (context != null && context.mounted) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMsg),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
                duration: const Duration(seconds: 4),
              ),
            );
          }
          return;
        }

        final List<dynamic> list = (decoded is Map && decoded['data'] is List)
            ? decoded['data'] as List<dynamic>
            : (decoded is List ? decoded : []);

        if (decoded is Map) {
          adminFocReportTotalCount = decoded['totalCount'] is int
              ? decoded['totalCount']
              : int.tryParse(decoded['totalCount']?.toString() ?? '') ?? list.length;
          adminFocReportTotalPages = decoded['totalPages'] is int
              ? decoded['totalPages']
              : ((adminFocReportTotalCount / limit).ceil().clamp(1, 1 << 31));
          adminFocReportCurrentPageIndex = page;
        } else {
          adminFocReportTotalCount = list.length;
          adminFocReportTotalPages = 1;
          adminFocReportCurrentPageIndex = page;
        }

        for (var rawItem in list) {
          if (rawItem is Map<String, dynamic>) {
            final model = FOCCombinedModel.fromData(
              id: (rawItem['id'] ?? rawItem['ID'] ?? rawItem['CUSTOMER_ID'] ?? '').toString(),
              focData: rawItem,
              filterByApprovalStatus: _adminFocRequestStatus != 'ALL' ? _adminFocRequestStatus : null,
            );

            if (_adminFocRequestType == 'FOC') {
              if (!adminFocRequestList.any((e) => e.id == model.id)) {
                adminFocRequestList.add(model);
              }
            } else if (_adminFocRequestType == 'MARKETING_FOC') {
              if (!adminMarketingFOCList.any((e) => e.id == model.id)) {
                adminMarketingFOCList.add(model);
              }
            } else if (_adminFocRequestType == 'PET_BOTTLE_FOC') {
              if (!adminPetBottleFOCList.any((e) => e.id == model.id)) {
                adminPetBottleFOCList.add(model);
              }
            }
          }
        }
      } else {
        debugPrint("❌ Failed to fetch Admin FOC Report (Status: ${response.statusCode})");
        const errorMsg = "Backend server is not reachable. Please check";
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(errorMsg),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 4),
            ),
          );
        }
      }
    } catch (e, st) {
      debugPrint("❌ Error in fetchAdminFOCReport BigQuery: $e\n$st");
      const errorMsg = "Backend server is not reachable. Please check";
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(errorMsg),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 4),
          ),
        );
      }
    } finally {
      _isLoadingAdminFOCReport = false;
      notifyListeners();
    }
  }

  // ==================== EXCEL REPORT DOWNLOAD (ADMIN) ====================

  bool _isDownloadingAdminPriceExcel = false;
  bool get isDownloadingAdminPriceExcel => _isDownloadingAdminPriceExcel;
  double _adminPriceExcelProgress = 0.0;
  double get adminPriceExcelProgress => _adminPriceExcelProgress;

  bool _isDownloadingAdminFocExcel = false;
  bool get isDownloadingAdminFocExcel => _isDownloadingAdminFocExcel;
  double _adminFocExcelProgress = 0.0;
  double get adminFocExcelProgress => _adminFocExcelProgress;

  Future<void> downloadAdminPriceRequestReportAsExcel(BuildContext context) async {
    if (!hasAdminPriceRequestFilterSelected) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please select filters"),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }
    try {
      _isDownloadingAdminPriceExcel = true;
      _adminPriceExcelProgress = 0.0;
      notifyListeners();

      final Map<String, String> queryParams = {
        'region': _adminPriceReqRegion,
        'type': _adminPriceRequestType,
        'status': _adminPriceRequestStatus,
        'route': _adminPriceReqRoute,
      };

      if (_adminPriceReqStaffType != 'Staff Type' && _adminPriceReqStaffType != 'All' && _adminPriceReqStaffType.trim().isNotEmpty) {
        queryParams['staffType'] = _adminPriceReqStaffType.trim();
      }

      if (_adminPriceReqStaffName != 'Staff' && _adminPriceReqStaffName != 'All' && _adminPriceReqStaffName.trim().isNotEmpty) {
        queryParams['staffName'] = _adminPriceReqStaffName.trim();
      }

      if (_adminPriceReqFromDate != null) {
        queryParams['fromDate'] = _adminPriceReqFromDate!.toIso8601String();
        queryParams['startDate'] = "${_adminPriceReqFromDate!.year}-${_adminPriceReqFromDate!.month.toString().padLeft(2, '0')}-${_adminPriceReqFromDate!.day.toString().padLeft(2, '0')}";
      }

      if (_adminPriceReqToDate != null) {
        queryParams['toDate'] = DateTime(_adminPriceReqToDate!.year,
                _adminPriceReqToDate!.month, _adminPriceReqToDate!.day, 23, 59, 59)
            .toIso8601String();
        queryParams['endDate'] = "${_adminPriceReqToDate!.year}-${_adminPriceReqToDate!.month.toString().padLeft(2, '0')}-${_adminPriceReqToDate!.day.toString().padLeft(2, '0')}";
      }

      if (adminPriceRequestSearchController.text.trim().isNotEmpty) {
        queryParams['searchText'] = adminPriceRequestSearchController.text.trim();
        queryParams['queryText'] = adminPriceRequestSearchController.text.trim();
      }

      final bigQueryUri = Uri.parse('$backendUrl/api/admin/price-request-report-bigquery/excel')
          .replace(queryParameters: queryParams);
      final fallbackUri = Uri.parse('$backendUrl/api/price-foc-admin/price-request-report/excel-direct')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for Admin Price Request Report Excel: $bigQueryUri");

      final client = http.Client();
      http.Request request = http.Request('GET', bigQueryUri);
      http.StreamedResponse streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        debugPrint("⚠️ BigQuery excel endpoint returned ${streamedResponse.statusCode}, falling back to $fallbackUri");
        request = http.Request('GET', fallbackUri);
        streamedResponse = await client.send(request);
      }

      if (streamedResponse.statusCode != 200) {
        final errMsg = 'Admin Price request report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Backend server is not reachable. Please check"),
              backgroundColor: Colors.red,
            ),
          );
        }
        client.close();
        return;
      }

      final totalBytes = streamedResponse.contentLength ?? 0;
      final bytesList = <int>[];
      int receivedBytes = 0;

      await for (final chunk in streamedResponse.stream) {
        bytesList.addAll(chunk);
        receivedBytes += chunk.length;
        if (totalBytes > 0) {
          _adminPriceExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _adminPriceExcelProgress = (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      if (kIsWeb) {
        final typeStr = _adminPriceRequestType.toLowerCase().replaceAll('petbottle', 'pet_bottle');
        final statusStr = _adminPriceRequestStatus.toLowerCase();
        String fileName = "price_request_report_admin_${typeStr}_$statusStr.xlsx";

        final contentDisposition = streamedResponse.headers['content-disposition'];
        if (contentDisposition != null) {
          final match = RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
          if (match != null && match.group(1) != null) {
            fileName = match.group(1)!;
          }
        }

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      debugPrint('downloadAdminPriceRequestReportAsExcel error: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isDownloadingAdminPriceExcel = false;
      notifyListeners();
    }
  }

  Future<void> downloadAdminFOCReportAsExcel(BuildContext context) async {
    if (!hasAdminFocFilterSelected) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please select filters"),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }
    try {
      _isDownloadingAdminFocExcel = true;
      _adminFocExcelProgress = 0.0;
      notifyListeners();

      final Map<String, String> queryParams = {
        'region': _adminFocReqRegion,
        'type': _adminFocRequestType,
        'status': _adminFocRequestStatus,
        'route': _adminFocReqRoute,
      };

      if (_adminFocReqFromDate != null) {
        queryParams['fromDate'] = _adminFocReqFromDate!.toIso8601String();
        queryParams['startDate'] = "${_adminFocReqFromDate!.year}-${_adminFocReqFromDate!.month.toString().padLeft(2, '0')}-${_adminFocReqFromDate!.day.toString().padLeft(2, '0')}";
      }

      if (_adminFocReqToDate != null) {
        queryParams['toDate'] = DateTime(_adminFocReqToDate!.year,
                _adminFocReqToDate!.month, _adminFocReqToDate!.day, 23, 59, 59)
            .toIso8601String();
        queryParams['endDate'] = "${_adminFocReqToDate!.year}-${_adminFocReqToDate!.month.toString().padLeft(2, '0')}-${_adminFocReqToDate!.day.toString().padLeft(2, '0')}";
      }

      final bigQueryUri = Uri.parse('$backendUrl/api/admin/foc-request-report-bigquery/excel')
          .replace(queryParameters: queryParams);
      final fallbackUri = Uri.parse('$backendUrl/api/price-foc-admin/foc-report/excel-direct')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for Admin FOC Report Excel: $bigQueryUri");

      final client = http.Client();
      http.Request request = http.Request('GET', bigQueryUri);
      http.StreamedResponse streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        debugPrint("⚠️ BigQuery excel endpoint returned ${streamedResponse.statusCode}, falling back to $fallbackUri");
        request = http.Request('GET', fallbackUri);
        streamedResponse = await client.send(request);
      }

      if (streamedResponse.statusCode != 200) {
        final errMsg = 'Admin FOC report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Backend server is not reachable. Please check"),
              backgroundColor: Colors.red,
            ),
          );
        }
        client.close();
        return;
      }

      final totalBytes = streamedResponse.contentLength ?? 0;
      final bytesList = <int>[];
      int receivedBytes = 0;

      await for (final chunk in streamedResponse.stream) {
        bytesList.addAll(chunk);
        receivedBytes += chunk.length;
        if (totalBytes > 0) {
          _adminFocExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _adminFocExcelProgress = (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      if (kIsWeb) {
        final typeStr = _adminFocRequestType.toLowerCase().replaceAll('petbottle', 'pet_bottle');
        final statusStr = _adminFocRequestStatus.toLowerCase();
        String fileName = "foc_report_admin_${typeStr}_${statusStr}.xlsx";

        final contentDisposition = streamedResponse.headers['content-disposition'];
        if (contentDisposition != null) {
          final match = RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
          if (match != null && match.group(1) != null) {
            fileName = match.group(1)!;
          }
        }

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      debugPrint('downloadAdminFOCReportAsExcel error: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isDownloadingAdminFocExcel = false;
      notifyListeners();
    }
  }

  // ==========================================
  // PERFORMANCE REPORT (BIGQUERY)
  // ==========================================
  bool _isLoadingPerformanceReport = false;
  bool get isLoadingPerformanceReport => _isLoadingPerformanceReport;
  set isLoadingPerformanceReport(bool val) {
    if (_isLoadingPerformanceReport == val) return;
    _isLoadingPerformanceReport = val;
    notifyListeners();
  }

  bool _isDownloadingPerformanceExcel = false;
  bool get isDownloadingPerformanceExcel => _isDownloadingPerformanceExcel;
  set isDownloadingPerformanceExcel(bool val) {
    if (_isDownloadingPerformanceExcel == val) return;
    _isDownloadingPerformanceExcel = val;
    notifyListeners();
  }

  List<PerformanceReportModel> performanceReportList = [];
  List<PerformanceReportModel> filteredPerformanceReportList = [];

  int performanceReportDocCount = 0;
  int performanceReportTotalPages = 1;
  int performanceReportCurrentPageIndex = 0;
  int performanceReportPageSize = 50;

  void assignPerformanceSerialNumbers(List<PerformanceReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  void processFetchedDataForPerformance(List<PerformanceReportModel> results) {
    performanceReportList = results;
    filteredPerformanceReportList = List<PerformanceReportModel>.from(results);
    notifyListeners();
  }

  Future<List<PerformanceReportModel>> searchPerformanceReport({
    String? queryText,
    String? regionQuery,
    String? routeNumber,
    String? staff,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
    int? hitsPerPage,
  }) async {
    _isLoadingPerformanceReport = true;
    notifyListeners();

    try {
      final queryParams = <String, String>{
        'page': page.toString(),
        'pageSize': (hitsPerPage ?? performanceReportPageSize).toString(),
        if (queryText != null && queryText.trim().isNotEmpty)
          'queryText': queryText.trim(),
        if (regionQuery != null && regionQuery != "Region" && regionQuery != "All" && regionQuery.trim().isNotEmpty)
          'regionQuery': regionQuery.trim(),
        if (routeNumber != null && routeNumber != "Route" && routeNumber != "All" && routeNumber.trim().isNotEmpty)
          'routeNumber': routeNumber.trim(),
        if (staff != null && staff != "Staff Name" && staff != "Select Staff" && staff != "All Staff" && staff != "All" && staff.trim().isNotEmpty)
          'staff': staff.trim(),
        if (staffType != null && staffType != "Staff Type" && staffType != "All" && staffType != "All Staff Types" && staffType.trim().isNotEmpty)
          'staffType': staffType.trim(),
        if (fromDate != null) ...{
          'fromDate': "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}",
          'startDate': DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0, 0).toIso8601String(),
        },
        if (toDate != null) ...{
          'toDate': "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}",
          'endDate': DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999).toIso8601String(),
        },
      };

      final uri = Uri.parse('$backendUrl/api/admin/performance-report-bigquery')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true) {
          final List<dynamic> rawList = decoded['data'] ?? [];
          final results = rawList.map((e) {
            return PerformanceReportModel.fromMap(Map<String, dynamic>.from(e));
          }).toList();

          performanceReportDocCount = decoded['totalCount'] ?? results.length;
          final pSize = hitsPerPage ?? performanceReportPageSize;
          performanceReportTotalPages = decoded['totalPages'] ??
              ((performanceReportDocCount / pSize).ceil().clamp(1, 1 << 31));
          performanceReportCurrentPageIndex = page;

          assignPerformanceSerialNumbers(results, start: (page * pSize) + 1);
          performanceReportList = results;
          filteredPerformanceReportList = List<PerformanceReportModel>.from(results);
          return results;
        }
      }
      performanceReportList = [];
      filteredPerformanceReportList = [];
      return [];
    } catch (e, st) {
      debugPrint('Error searching Performance Report BigQuery: $e\n$st');
      performanceReportList = [];
      filteredPerformanceReportList = [];
      return [];
    } finally {
      _isLoadingPerformanceReport = false;
      notifyListeners();
    }
  }

  Future<void> exportAllPerformanceReportExcelApi({
    String? queryText,
    String? regionQuery,
    String? routeNumber,
    String? staff,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (_isDownloadingPerformanceExcel) {
      debugPrint('⏳ Performance Report Excel download already in progress...');
      return;
    }
    _isDownloadingPerformanceExcel = true;
    notifyListeners();

    try {
      final queryParams = <String, String>{
        if (queryText != null && queryText.trim().isNotEmpty)
          'queryText': queryText.trim(),
        if (regionQuery != null && regionQuery != 'Region' && regionQuery != 'All' && regionQuery.trim().isNotEmpty)
          'regionQuery': regionQuery.trim(),
        if (routeNumber != null && routeNumber != 'Route' && routeNumber != 'All' && routeNumber.trim().isNotEmpty)
          'routeNumber': routeNumber.trim(),
        if (staff != null && staff != 'Staff Name' && staff != 'Select Staff' && staff != 'All Staff' && staff != 'All' && staff.trim().isNotEmpty)
          'staff': staff.trim(),
        if (staffType != null && staffType != 'Staff Type' && staffType != 'All' && staffType != 'All Staff Types' && staffType.trim().isNotEmpty)
          'staffType': staffType.trim(),
        if (fromDate != null) ...{
          'fromDate': "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}",
          'startDate': "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}",
        },
        if (toDate != null) ...{
          'toDate': "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}",
          'endDate': "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}",
        },
      };

      final uri = Uri.parse('$backendUrl/api/admin/performance-report-bigquery/excel')
          .replace(queryParameters: queryParams);

      debugPrint('📌 Calling Performance Report BigQuery Excel: $uri');

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        final fileName =
            "Performance_Report_Detailed_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

        if (kIsWeb) {
          final blob = html.Blob(
            [bytes],
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          );
          final url = html.Url.createObjectUrlFromBlob(blob);

          html.AnchorElement(href: url)
            ..setAttribute('download', fileName)
            ..click();

          html.Url.revokeObjectUrl(url);
        }
      } else {
        debugPrint('❌ Server error exporting Performance Report Excel: ${response.statusCode} - ${response.body}');
      }
    } catch (e, st) {
      debugPrint('❌ Error exporting Performance Report Excel: $e\n$st');
    } finally {
      _isDownloadingPerformanceExcel = false;
      notifyListeners();
    }
  }

  void refreshPerformanceReport(AdminProvider adPro) {
    adPro.selectedPerformanceRegion = 'Region';
    adPro.setSelectedPerformanceRoute('Route');
    adPro.setSelectedPerformanceStaffType('Staff Type');
    adPro.updateSelectedPerformanceStaffName('');
    adPro.fromCustomerReportDate = null;
    adPro.toCustomerReportDate = null;
    performanceReportList.clear();
    filteredPerformanceReportList.clear();
    performanceReportCurrentPageIndex = 0;
    performanceReportTotalPages = 1;
    performanceReportDocCount = 0;
    notifyListeners();
  }

  // ==================== RE-ACTIVE REPORT (BIGQUERY) ====================
  bool isLoadingReActiveReport = false;
  bool _isDownloadingReActiveExcel = false;
  bool get isDownloadingReActiveExcel => _isDownloadingReActiveExcel;

  List<ReActiveReportModel> reActiveReportList = [];
  int reActiveReportDocCount = 0;
  int reActiveReportTotalPages = 1;
  int reActiveReportCurrentPageIndex = 0;

  void assignReActiveSerialNumbers(List<ReActiveReportModel> list, {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].sl = start + i;
    }
  }

  Future<void> fetchReActiveReportBigQuery({
    DateTime? inactiveStartDate,
    DateTime? inactiveEndDate,
    DateTime? reactiveStartDate,
    DateTime? reactiveEndDate,
    String? region,
    String? route,
    String? queryText,
    int page = 0,
    int pageSize = 50,
    BuildContext? context,
  }) async {
    isLoadingReActiveReport = true;
    notifyListeners();

    final queryParams = <String, String>{
      'page': page.toString(),
      'pageSize': pageSize.toString(),
    };

    if (inactiveStartDate != null) {
      queryParams['inactiveStartDate'] = inactiveStartDate.toIso8601String();
    }
    if (inactiveEndDate != null) {
      queryParams['inactiveEndDate'] = inactiveEndDate.toIso8601String();
    }
    if (reactiveStartDate != null) {
      queryParams['reactiveStartDate'] = reactiveStartDate.toIso8601String();
    }
    if (reactiveEndDate != null) {
      queryParams['reactiveEndDate'] = reactiveEndDate.toIso8601String();
    }
    if (region != null && region.isNotEmpty && region != 'Region' && region != 'All') {
      queryParams['regionQuery'] = region;
    }
    if (route != null && route.isNotEmpty && route != 'Route' && route != 'All') {
      queryParams['routeQuery'] = route;
    }
    if (queryText != null && queryText.trim().isNotEmpty) {
      queryParams['queryText'] = queryText.trim();
    }

    try {
      final uri = Uri.parse('$backendUrl/api/admin/re-active-report-bigquery')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final List<dynamic> listData = jsonResponse['data'] ?? [];
          final results = listData.map((e) {
            return ReActiveReportModel.fromMap(Map<String, dynamic>.from(e));
          }).toList();

          reActiveReportDocCount = jsonResponse['totalCount'] ?? results.length;
          reActiveReportTotalPages = jsonResponse['totalPages'] ??
              ((reActiveReportDocCount / pageSize).ceil().clamp(1, 1 << 31));
          reActiveReportCurrentPageIndex = page;

          final startSerial = (page * pageSize) + 1;
          assignReActiveSerialNumbers(results, start: startSerial);
          reActiveReportList = results;
        } else {
          throw Exception(jsonResponse['message'] ?? 'Failed to load report');
        }
      } else {
        const errorMsg = "Backend server is not reachable.";
        debugPrint("❌ Failed to fetch Re-Active Report BigQuery (Status: ${response.statusCode})");
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(errorMsg),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 4),
            ),
          );
        }
        reActiveReportList.clear();
        reActiveReportDocCount = 0;
        reActiveReportTotalPages = 1;
      }
    } catch (e, st) {
      debugPrint("❌ Error in fetchReActiveReportBigQuery: $e\n$st");
      reActiveReportList.clear();
      reActiveReportDocCount = 0;
      reActiveReportTotalPages = 1;
    } finally {
      isLoadingReActiveReport = false;
      notifyListeners();
    }
  }

  Future<void> exportReActiveReportExcel({
    DateTime? inactiveStartDate,
    DateTime? inactiveEndDate,
    DateTime? reactiveStartDate,
    DateTime? reactiveEndDate,
    String? region,
    String? route,
    String? queryText,
    BuildContext? context,
  }) async {
    if (_isDownloadingReActiveExcel) return;
    _isDownloadingReActiveExcel = true;
    notifyListeners();

    try {
      final queryParams = <String, String>{
        'isExport': 'true',
      };

      if (inactiveStartDate != null) {
        queryParams['inactiveStartDate'] = inactiveStartDate.toIso8601String();
      }
      if (inactiveEndDate != null) {
        queryParams['inactiveEndDate'] = inactiveEndDate.toIso8601String();
      }
      if (reactiveStartDate != null) {
        queryParams['reactiveStartDate'] = reactiveStartDate.toIso8601String();
      }
      if (reactiveEndDate != null) {
        queryParams['reactiveEndDate'] = reactiveEndDate.toIso8601String();
      }
      if (region != null && region.isNotEmpty && region != 'Region' && region != 'All') {
        queryParams['regionQuery'] = region;
      }
      if (route != null && route.isNotEmpty && route != 'Route' && route != 'All') {
        queryParams['routeQuery'] = route;
      }
      if (queryText != null && queryText.trim().isNotEmpty) {
        queryParams['queryText'] = queryText.trim();
      }

      final uri = Uri.parse('$backendUrl/api/admin/re-active-report-bigquery/excel')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        final dateStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
        final fileName = 'reactive_report_$dateStr.xlsx';

        if (kIsWeb) {
          final blob = html.Blob(
            [bytes],
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          );
          final url = html.Url.createObjectUrlFromBlob(blob);

          html.AnchorElement(href: url)
            ..setAttribute('download', fileName)
            ..click();

          html.Url.revokeObjectUrl(url);
        }
      } else {
        debugPrint('❌ Server error exporting Re-Active Report Excel: ${response.statusCode} - ${response.body}');
      }
    } catch (e, st) {
      debugPrint('❌ Error exporting Re-Active Report Excel: $e\n$st');
    } finally {
      _isDownloadingReActiveExcel = false;
      notifyListeners();
    }
  }
}
