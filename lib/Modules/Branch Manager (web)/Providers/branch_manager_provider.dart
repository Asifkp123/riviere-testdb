import 'package:riviere/Services/firestore_logger.dart';
// ignore_for_file: avoid_print, unnecessary_null_comparison

import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:riviere/utils/api_urls.dart';

import 'package:algolia_client_search/algolia_client_search.dart';
import 'package:ant_design_flutter/ant_design_flutter.dart' hide Colors;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart' as firestore;
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:pdf/pdf.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Models/WaterPriceRequestModel.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Models/PriceRequestModelBM.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/html.dart' as html;
import '../../../Constants/my_functions.dart';
import '../../../Models/allStoreDetailsModel.dart';
import '../../../Models/newProductModel.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Admin(web)/models/RoutesModel.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Admin(web)/models/new_enquiry_report_model.dart';
import '../../Cashier(Web)/models/cashSettleMentModel.dart';
import '../../Customer Care (Web)/modalClass/activityModel.dart';
import '../../Customer Care (Web)/modalClass/modals.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
// import 'package:universal_html/html.dart' as web_file;

import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../Finance Manager(Web)/model/modelClass.dart';
import '../../Head Cashier/model/modelClass.dart';
import '../../SalesManager/modalClass/MissingAndExcessModel.dart';
import '../../SalesManager/modalClass/deliveryOrdelModel.dart';
import '../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../SalesManager/modalClass/Focrequest.dart';
import '../Branch Controller/branchProvider.dart';
import '../Models/calss.dart';
import '../views/CRM/Model/vacationCustomer_model.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'dart:typed_data';
// import 'package:universal_html/html.dart' as html;

class BranchManagerProvider extends ChangeNotifier {
  // BranchManagerProvider() {
  //   fetchRegions();
  // }
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final outputFormat = DateFormat('dd-MM-yyyy');
  List<String> customerCategoriesList = [
    "Residence Customer",
    "Watchman",
    "Corporate Customer",
    "Shop"
  ];

  int activityBranchPageSize = 10;
  DocumentSnapshot? activityBranchLastDocument;
  List<List<DocumentSnapshot>> activityBranchpages = [];
  int activityBranchCurrentPageIndex = -1;
  bool isLoadingBranchFetchActivity = false;
  int activityBranchDocCount = 0;
  List<ActivityModel> activityBranchList = [];
  List<ActivityModel> completeBranchActivityList = [];

  List<ActivityModel> filterBranchActivityList = [];

  TextEditingController activityBranchSearchController =
      TextEditingController();

  int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      final parsed = int.tryParse(value);
      return parsed ?? 0;
    }
    return 0;
  }

  List<NewProduct> accessoriesBranchListNew = [];
  List<NewProduct> petBottlesListNew = [];
  List<NewProduct> fiveGallonListNew = [];
  bool isLoadingProducts = false;
  List<CouponModelNew> couponsListNewForPhoneOrder = [];

  /// fetch on vacation customers
  bool isLoadingVacationCustomers = false;
  int vacationCustomersPageSize = 10;
  int vacationCustomersCurrentPageIndex = 0;
  int vacationCustomersTotalPages = 0;
  int vacationCustomersDocCount = 0;
  bool isUsingAlgolia = false;
  String vacationCustomerRegion = "Region";
  String vacationCustomerRoute = "Route";
  TextEditingController vacationCustomerSearchCt = TextEditingController();
  List<VacationCustomerReportModel> vacationCustomersReportList = [];
  List<VacationCustomerReportModel> filterVacationCustomersReportList = [];
  selectedRegionForVacationCustomer(String region) {
    vacationCustomerRoute = 'Route';
    vacationCustomerRegion = region;
    notifyListeners();
  }

  selectedRouteForVacationCustomer(String route) {
    vacationCustomerRoute = route;
    notifyListeners();
  }

  static final SearchClient credential = SearchClient(
    appId: 'KAB6856A75',
    apiKey: 'bb2ba37e0cdad2bfdfc672867a895a65',
  );

  bool hasActiveFilters({
    String? queryText,
    String? regionQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      customerTypeQuery,
      serviceDayQuery,
      routeNumber,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  Future<void> fetchInitialVacationCustomersReport({
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? statusQuery,
    String? routeNumber,
    String? dsrBottlesQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingVacationCustomers = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingAlgolia = false;
        vacationCustomersReportList.clear();
        filterVacationCustomersReportList.clear();
        vacationCustomersCurrentPageIndex = 0;
        vacationCustomersTotalPages = 0;
        vacationCustomersDocCount = 0;
      } else {
        isUsingAlgolia = true;
        vacationCustomersCurrentPageIndex = 0;

        final results = await searchAllCustomers(
          queryText: queryText,
          regionQuery: regionQuery,
          salesExecutiveQuery: salesExecutiveQuery,
          customerTypeQuery: customerTypeQuery,
          serviceDayQuery: serviceDayQuery,
          statusQuery: statusQuery,
          routeNumber: routeNumber,
          dsrBottlesQuery: dsrBottlesQuery,
          fromDate: fromDate,
          toDate: toDate,
          page: 0,
        );
        assignSerialNumbers(results,
            start:
                vacationCustomersCurrentPageIndex * vacationCustomersPageSize +
                    1);
        _processFetchedDataForCustomers(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialCustomersReport: $e\n$st");
    } finally {
      isLoadingVacationCustomers = false;
      notifyListeners();
    }
  }

  void assignSerialNumbers(List<VacationCustomerReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }

  void _processFetchedDataForCustomers(
      List<VacationCustomerReportModel> results) {
    vacationCustomersReportList = results;
    filterVacationCustomersReportList =
        List<VacationCustomerReportModel>.from(results);
    notifyListeners();
  }

  void assignSerialNumbersAgreements(List<ServiceAgreementModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  void refreshVacationCustomerReport(MainProvider provider) {
    vacationCustomerRoute = 'Route';
    vacationCustomerRegion = 'Region';
    filterVacationCustomersReportList.clear();
    vacationCustomersReportList.clear();
    vacationCustomerSearchCt.clear();
    vacationCustomersCurrentPageIndex = 0;
    vacationCustomersTotalPages = 0;
    vacationCustomersDocCount = 0;
    isUsingAlgolia = false;
    provider.selectedToDate1 = null;
    provider.selectedFromDate1 = null;
    notifyListeners();
  }

  Future<List<VacationCustomerReportModel>> searchAllCustomers({
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? statusQuery,
    String? routeNumber,
    String? dsrBottlesQuery,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      //  Step 1: Build filters
      final filterableFields = {
        'CUSTOMER_STATUS': 'VACATION',
        'ROUTE_NUMBER': (routeNumber == null || routeNumber == "Route")
            ? null
            : routeNumber,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'ADDED_BY_NAME': (salesExecutiveQuery == null ||
                salesExecutiveQuery == "Sales Executive")
            ? null
            : salesExecutiveQuery,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
        'DELIVERY_DAY':
            (serviceDayQuery == null || serviceDayQuery == "Service Day")
                ? null
                : serviceDayQuery,
        // 'CUSTOMER_STATUS': (statusQuery == null || statusQuery == "Status") ? null : statusQuery,
        // 'DSR_BOTTLES': (dsrBottlesQuery?.isEmpty ?? true) ? null : dsrBottlesQuery,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      //  Step 2: Date filter
      if (fromDate != null && toDate != null) {
        filtersList.add(
          'ADDED_DATE >= ${fromDate.millisecondsSinceEpoch} AND ADDED_DATE <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("⚠️ No filters and no queryText — skipping Algolia request.");
        return [];
      }

      print("📌 Final Filters sent to Algolia: $filters");

      //  Step 3: Build request
      final searchParams = SearchForHits(
        indexName: 'customers search in admin',
        query: queryText?.trim() ?? "",
        hitsPerPage: vacationCustomersPageSize,
        page: page,
        filters: filters,
      );

      final response = await credential.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      //  Step 4: Pagination meta
      vacationCustomersDocCount = result['nbHits'] ?? hits.length;
      vacationCustomersTotalPages = result['nbPages'] ?? 1;
      vacationCustomersCurrentPageIndex = result['page'] ?? 0;

      //  Step 5: Map results safely
      return hits
          .map((hit) => VacationCustomerReportModel.fromMap(
              Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      print("Algolia search error: $e\n$st");
      return [];
    }
  }

  Future<void> fetchVacationCustomersReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? statusQuery,
    String? routeNumber,
    String? dsrBottlesQuery,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (!isUsingAlgolia) return;
    if (pageIndex < 0 || pageIndex >= vacationCustomersTotalPages) return;

    isLoadingVacationCustomers = true;
    notifyListeners();

    try {
      final results = await searchAllCustomers(
        page: pageIndex,
        queryText: queryText,
        routeNumber: routeNumber,
        regionQuery: regionQuery,
        salesExecutiveQuery: salesExecutiveQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        statusQuery: statusQuery,
        dsrBottlesQuery: dsrBottlesQuery!,
        fromDate: fromDate,
        toDate: toDate,
      );

      assignSerialNumbers(
        results,
        start: pageIndex * vacationCustomersPageSize + 1,
      );
      vacationCustomersCurrentPageIndex = pageIndex;
      _processFetchedDataForCustomers(results);
    } catch (e) {
      print("Error fetching Algolia page $pageIndex: $e");
    } finally {
      isLoadingVacationCustomers = false;
      notifyListeners();
    }
  }

  List<String> regionListForRepost = ['Region'];

  Future<void> fetchRegions() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRegions',
    );
    try {
      final snapshot = await db.collection('REGIONS').get();
      session.trackRead('REGIONS', 'query', snapshot.docs.length);
      regionListForRepost = ['Region'];
      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final name = doc.data()['REGION_NAME'] as String?;
          if (name != null && name.isNotEmpty) {
            regionListForRepost.add(name);
          }
        }
        notifyListeners();
      }
    } catch (e) {
      regionListForRepost = ['Region']; // Keep default on error
    } finally {
      session.end();
    }
  }

  List<String> routesListForRepost = [];
  void fetchRoutes(String regionName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutes',
    );
    try {
      final snapshot = await db
          .collection('ROUTES')
          .where("REGION_NAME", isEqualTo: regionName)
          .get();
      session.trackRead('ROUTES', 'query', snapshot.docs.length);
      routesListForRepost = [];
      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final name = doc.data()['ROUTE_NO'] as String?;
          if (name != null && name.isNotEmpty) {
            routesListForRepost.add(name);
          }
        }
        notifyListeners();
      }
    } catch (e) {
      routesListForRepost = ['Route']; // Keep default on error
    } finally {
      session.end();
    }
  }

  Future<void> fetchBranchInitalActivities(String callType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBranchInitalActivities',
    );
    print("Activity fetch started for call type: $callType");
    activityBranchpages.clear();
    activityBranchList.clear();
    filterBranchActivityList.clear();
    activityBranchCurrentPageIndex = 0;
    isLoadingBranchFetchActivity = true;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();
    notifyListeners();

    print(regionID + ' RFMRKFRMF ');

    try {
      // -------------------------------
      // Base Query for Count + Fetch
      // -------------------------------
      Query baseQuery = db
          .collection("CUSTOMER_CARE_LOGS")
          .where('REGION_ID', isEqualTo: regionID);

      if (callType == "Pending" || callType == "") {
        // No CALL_TYPE filter for pending
      } else if (callType == "MARK VACATION") {
        baseQuery = baseQuery
            .where("CALL_TYPE", isEqualTo: "MARK VACATION")
            .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
      } else {
        baseQuery = baseQuery.where("CALL_TYPE", isEqualTo: callType);
      }

      // ✅ Apply ROUTE filter
      if (selectedActivityRoutee != null &&
          selectedActivityRoutee!.isNotEmpty) {
        baseQuery = baseQuery.where("ROUTE", isEqualTo: selectedActivityRoutee);
        print("Filtering by ROUTE_NUMBER: $selectedActivityRoutee");
      }

      // ✅ Apply CATEGORY filter
      if (selectedCategory != null && selectedCategory!.isNotEmpty) {
        baseQuery =
            baseQuery.where("CUSTOMER_CATEGORY", isEqualTo: selectedCategory);
        print("Filtering by CUSTOMER_CATEGORY: $selectedCategory");
      }

      // -------------------------------
      // Count Query
      // -------------------------------
      final countQuery = baseQuery.count();
      final snapshot = await countQuery.get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', 1);
      activityBranchDocCount = snapshot.count!;
      print("Total count: $activityBranchDocCount");
      notifyListeners();

      // -------------------------------
      // Build Fetch Query (with sorting & limit)
      // -------------------------------
      Query query = baseQuery
          .orderBy("CREATED_AT", descending: true)
          .limit(activityBranchPageSize);

      // -------------------------------
      // Apply Date Filters
      // -------------------------------
      if (_selectedFromDate != null && _selectedToDate != null) {
        DateTime startDate = DateTime(_selectedFromDate!.year,
            _selectedFromDate!.month, _selectedFromDate!.day, 0, 0, 0);
        DateTime endDate = DateTime(_selectedToDate!.year,
            _selectedToDate!.month, _selectedToDate!.day, 23, 59, 59);
        query = query
            .where("CREATED_AT", isGreaterThanOrEqualTo: startDate)
            .where("CREATED_AT", isLessThanOrEqualTo: endDate);
      } else if (_selectedFromDate != null) {
        print(_selectedFromDate.toString() + ' RKFRKFRFRF ');
        DateTime startOfDay = DateTime(_selectedFromDate!.year,
            _selectedFromDate!.month, _selectedFromDate!.day, 0, 0, 0);
        DateTime endOfDay = startOfDay.add(const Duration(days: 1));
        query = query
            .where("CREATED_AT", isGreaterThanOrEqualTo: startOfDay)
            .where("CREATED_AT", isLessThan: endOfDay);
      } else if (_selectedWeekStartDate != null) {
        DateTime startOfWeek = DateTime(
            _selectedWeekStartDate!.year,
            _selectedWeekStartDate!.month,
            _selectedWeekStartDate!.day,
            0,
            0,
            0);
        DateTime endOfWeek = startOfWeek.add(const Duration(days: 7));
        query = query
            .where("CREATED_AT", isGreaterThanOrEqualTo: startOfWeek)
            .where("CREATED_AT", isLessThan: endOfWeek);
      } else if (_selectedMonthDate != null) {
        DateTime startOfMonth = DateTime(
            _selectedMonthDate!.year, _selectedMonthDate!.month, 1, 0, 0, 0);
        DateTime endOfMonth = DateTime(
            _selectedMonthDate!.year, _selectedMonthDate!.month + 1, 1);
        query = query
            .where("CREATED_AT", isGreaterThanOrEqualTo: startOfMonth)
            .where("CREATED_AT", isLessThan: endOfMonth);
      }

      // -------------------------------
      // Fetch Results
      // -------------------------------
      final value1 = await query.get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', value1.docs.length);

      if (value1.docs.isNotEmpty) {
        activityBranchpages.clear();
        activityBranchList.clear();
        filterBranchActivityList.clear();

        activityBranchpages = [value1.docs];
        activityBranchCurrentPageIndex = 0;
        activityBranchLastDocument = value1.docs.last;

        processFetchedActivities(value1.docs);
        print("Fetched ${value1.docs.length} docs");
      } else {
        activityBranchList.clear();
        filterBranchActivityList.clear();
        print("No documents found for CALL_TYPE: $callType");
      }
    } catch (e) {
      print("Unable to fetch the activities: $e");
    } finally {
      isLoadingBranchFetchActivity = false;
      notifyListeners();
      session.end();
    }
  }

  DateTime _parseDateTime(dynamic value) {
    if (value == null) return DateTime(1970);
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) {
      String trimmed = value.trim();
      if (trimmed.isEmpty || trimmed == 'null' || trimmed == '-') {
        return DateTime(1970);
      }
      DateTime? parsed = DateTime.tryParse(trimmed);
      if (parsed != null) return parsed;
      try {
        return DateFormat('dd-MM-yyyy').parse(trimmed);
      } catch (_) {}
      try {
        return DateFormat('dd/MM/yy').parse(trimmed);
      } catch (_) {}
      try {
        return DateFormat('dd-MM-yy').parse(trimmed);
      } catch (_) {}
      try {
        return DateFormat('dd/MM/yyyy').parse(trimmed);
      } catch (_) {}
    }
    return DateTime(1970);
  }

  Future<void> processFetchedActivities(List<DocumentSnapshot> docs) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'processFetchedActivities',
    );
    print("Fetch data");
    activityBranchList.clear();
    filterBranchActivityList.clear();

    // Correctly calculate the start serial number
    int startSerialNumber =
        activityBranchCurrentPageIndex * activityBranchPageSize + 1;

    // Counters
    int newCustomerFiveGallonTotal = 0;
    int existingCustomerFiveGallonTotal = 0;
    int phoneOrderCustomerFiveGallonTotal = 0;
    int newCustomerMiniDispenserTotal = 0;
    int existingCustomerMiniDispenserTotal = 0;
    int phoneOrderCustomerMiniDispenserTotal = 0;

    for (int i = 0; i < docs.length; i++) {
      try {
        var doc = docs[i];
        print(doc.id + ' FOKMRFKMRFR ');
        Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

        ///shib commented dont delete
        //fetching dsr bottle count
        String dsrCount = '-';
        // if(map["CUSTOMER_ID"] != null){
        //   String customerId = map["CUSTOMER_ID"];
        //   await db.collection("CUSTOMERS").doc(customerId).get().then((value){
        //     if(value.exists){
        //       Map<String, dynamic> custMap = value.data() as Map<String, dynamic>;
        //       if(custMap['DSR_BOTTLES'] != null){
        //         dsrCount = custMap['DSR_BOTTLES'].toString();
        //       }
        //     }
        //   });
        // }

        if (map['DSR_BOTTLES'] != null) {
          dsrCount = map['DSR_BOTTLES'].toString();
        }

        String callType =
            map["CALL_TYPE"]?.toString().toUpperCase() ?? "EXISTING CUSTOMER";

        String createdAt = "-";
        if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
          createdAt = (map["CREATED_AT"] as Timestamp).toDate().toString();
        }
        String formattedTime = "-";
        if (map["TIME"] != null && map["TIME"] is String) {
          try {
            DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
            formattedTime = DateFormat('hh:mm a').format(parsedTime);
          } catch (e) {
            formattedTime =
                map["TIME"]; // Fallback to raw value if parsing fails
          }
        }
        String formattedDate = "-";
        if (map["DATE"] != null) {
          if (map["DATE"] is Timestamp) {
            formattedDate = DateFormat('dd-MM-yyyy')
                .format((map["DATE"] as Timestamp).toDate());
          } else if (map["DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["DATE"]);
              formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedDate = map["DATE"]; // Fallback if parsing fails
            }
          }
        }
        String formattedVacationFromDate = "-";
        if (map["VACATION_FROM"] != null) {
          if (map["VACATION_FROM"] is Timestamp) {
            formattedVacationFromDate = DateFormat('dd-MM-yyyy')
                .format((map["VACATION_FROM"] as Timestamp).toDate());
          } else if (map["VACATION_FROM"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["VACATION_FROM"]);
              formattedVacationFromDate =
                  DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedVacationFromDate =
                  map["VACATION_FROM"]; // Fallback if parsing fails
            }
          }
        }
        String formattedNextDeliveryDate = "-";
        if (map["VACATION_NEXT_DELIVERY_DATE"] != null) {
          if (map["VACATION_NEXT_DELIVERY_DATE"] is Timestamp) {
            formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format(
                (map["VACATION_NEXT_DELIVERY_DATE"] as Timestamp).toDate());
          } else if (map["VACATION_NEXT_DELIVERY_DATE"] is String) {
            try {
              DateTime parsedDate =
                  DateTime.parse(map["VACATION_NEXT_DELIVERY_DATE"]);
              formattedNextDeliveryDate =
                  DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedNextDeliveryDate = map[
                  "VACATION_NEXT_DELIVERY_DATE"]; // Fallback if parsing fails
            }
          }
        }
        String formattedVacationToDate = "-";
        DateTime? vacationTo;
        if (map["VACATION_TO"] != null) {
          if (map["VACATION_TO"] is Timestamp) {
            vacationTo = (map["VACATION_TO"] as Timestamp).toDate();
            formattedVacationToDate = DateFormat('dd-MM-yyyy')
                .format((map["VACATION_TO"] as Timestamp).toDate());
          } else if (map["VACATION_TO"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["VACATION_TO"]);
              vacationTo = parsedDate;
              formattedVacationToDate =
                  DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedVacationToDate =
                  map["VACATION_TO"]; // Fallback if parsing fails
            }
          }
        }
        String shiftedDate = "-";
        if (map["SHIFTING_DATE"] != null) {
          if (map["SHIFTING_DATE"] is Timestamp) {
            shiftedDate = DateFormat('dd-MM-yyyy')
                .format((map["SHIFTING_DATE"] as Timestamp).toDate());
          } else if (map["SHIFTING_DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["SHIFTING_DATE"]);
              shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              shiftedDate = map["SHIFTING_DATE"]; // Fallback if parsing fails
            }
          }
        }

        String deliveryDate = "-";
        if (map["DELIVARY_DATE"] != null) {
          deliveryDate = map["DELIVARY_DATE"] ?? "-";
        }

        // String phoneOrderDeliveryDate = "-";
        // if (map["PHONE_ORDER_DELIVERY_DATE"] != null) {
        //   if (map["PHONE_ORDER_DELIVERY_DATE"] is Timestamp) {
        //     phoneOrderDeliveryDate = DateFormat('dd-MM-yyyy')
        //         .format(
        //         (map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp).toDate());
        //   } else if (map["PHONE_ORDER_DELIVERY_DATE"] is String) {
        //     try {
        //       DateTime parsedDate = DateTime.parse(
        //           map["PHONE_ORDER_DELIVERY_DATE"]);
        //       phoneOrderDeliveryDate =
        //           DateFormat('dd-MM-yyyy').format(parsedDate);
        //     } catch (e) {
        //       phoneOrderDeliveryDate =
        //       map["PHONE_ORDER_DELIVERY_DATE"]; // Fallback if parsing fails
        //     }
        //   }
        // }
        String phoneOrderDeliveryDate = "-";
        if (map["PHONE_ORDER_DELIVERY_DATE"] != null) {
          phoneOrderDeliveryDate =
              (map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp)
                  .toDate()
                  .toString();
        }
        String calledStatus = "";
        if (map["CALLED_STATUS"] != null) {
          calledStatus = map["CALLED_STATUS"] ?? "-";
        }

        String calledBy = "";
        if (map["CALLED_BY"] != null) {
          calledBy = map["CALLED_BY"] ?? "-";
        }
        String calledDate = "";
        if (map["CALLED_DATE"] != null) {
          calledDate = map["CALLED_DATE"] ?? "-";
        }
        String calledTime = "";
        if (map["CALLED_TIME"] != null) {
          calledTime = map["CALLED_TIME"] ?? "-";
        }

        String subIssue = "";
        if (map["SUB_ISSUE"] != null) {
          subIssue = map["SUB_ISSUE"] ?? "-";
        }
        String subDetaiIssue = "";
        if (map["SUB_DETAILS_ISSUE"] != null) {
          subDetaiIssue = map["SUB_DETAILS_ISSUE"] ?? "-";
        }

        String mainIssue = "";
        if (map["MAIN_ISSUE"] != null) {
          mainIssue = map["MAIN_ISSUE"] ?? "-";
        }
        String phoneOrderStatus = map["PHONE_ORDER_STATUS"]?.toString() ?? "-";
        String phoneOrderPaymentStatus =
            map["PHONE_ORDER_PAYMENT_STATUS"]?.toString() ?? "-";

        // Handle CREATED_AT as DateTime
        DateTime createdAtDateTime =
            DateTime.now(); // Default to current time if null
        if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
          createdAtDateTime = (map["CREATED_AT"] as Timestamp).toDate();
        }

        // IMPROVED: Comprehensive Five Gallon Bottle Count handling
        String fiveGallonCount = "0"; // Default to "0"

        // Method 1: Direct FIVE_GALLON_BOTTLE map (for phone orders)
        if (map.containsKey("FIVE_GALLON_BOTTLE") &&
            map["FIVE_GALLON_BOTTLE"] != null) {
          try {
            var fiveGallonData = map["FIVE_GALLON_BOTTLE"];
            if (fiveGallonData is Map && fiveGallonData.containsKey("COUNT")) {
              var count = fiveGallonData["COUNT"];
              fiveGallonCount = count?.toString() ?? "0";
              print(
                  "Five Gallon Bottle Quantity from direct map: $fiveGallonCount");
            }
          } catch (e) {
            print("Error processing direct Five Gallon data: $e");
          }
        }
        // Method 2: Look in PRODUCTS for five gallon bottles (for new and existing customers)
        else if (map.containsKey("PRODUCTS") && map["PRODUCTS"] is Map) {
          try {
            Map<String, dynamic> products =
                Map<String, dynamic>.from(map["PRODUCTS"]);

            // Look for products with "five" and "gallon" or "5" and "gallon" in the name/key
            products.forEach((key, value) {
              String productKey = key.toString().toLowerCase();
              String productName = "";

              if (value is Map && value.containsKey("NAME")) {
                productName = value["NAME"]?.toString().toLowerCase() ?? "";
              }

              // Check both key and name for five gallon
              bool isFiveGallon = (productKey.contains("five") &&
                      productKey.contains("gallon")) ||
                  (productKey.contains("5") && productKey.contains("gallon")) ||
                  (productName.contains("five") &&
                      productName.contains("gallon")) ||
                  (productName.contains("5") && productName.contains("gallon"));

              if (isFiveGallon &&
                  value is Map &&
                  value.containsKey("QUANTITY")) {
                String qty = value["QUANTITY"]?.toString() ?? "0";
                // Only update if we found something
                if (qty != "0") {
                  fiveGallonCount = qty;
                  print(
                      "Five Gallon Bottle Quantity from products: $fiveGallonCount (Product: $key)");
                }
              }
            });
          } catch (e) {
            print("Error finding Five Gallon in products: $e");
          }
        }

        // Method 3: Check for direct fields
        if (fiveGallonCount == "0") {
          List<String> possibleFieldNames = [
            "FIVE_GALLON_COUNT",
            "FIVE_GALLON",
            "5_GALLON_COUNT",
            "5_GALLON",
            "BOTTLE_COUNT",
            "FIVEGALLON"
          ];

          for (String fieldName in possibleFieldNames) {
            if (map.containsKey(fieldName) && map[fieldName] != null) {
              fiveGallonCount = map[fieldName].toString();
              print(
                  "Five Gallon Bottle Quantity from direct field $fieldName: $fiveGallonCount");
              break;
            }
          }
        }

        // Method 4: Look for a REQUIRED_BOTTLES field
        if (fiveGallonCount == "0" &&
            map.containsKey("REQUIRED_BOTTLES") &&
            map["REQUIRED_BOTTLES"] != null) {
          fiveGallonCount = map["REQUIRED_BOTTLES"].toString();
          print(
              "Five Gallon Bottle Quantity from REQUIRED_BOTTLES: $fiveGallonCount");
        }

        // Method 5: Look for WEEKLY_CONSUMPTION as a fallback
        if (fiveGallonCount == "0" &&
            map.containsKey("WEEKLY_CONSUMPTION") &&
            map["WEEKLY_CONSUMPTION"] != null) {
          String weeklyConsumption = map["WEEKLY_CONSUMPTION"].toString();
          if (weeklyConsumption != "-" && weeklyConsumption.isNotEmpty) {
            fiveGallonCount = weeklyConsumption;
            print(
                "Five Gallon Bottle Quantity from WEEKLY_CONSUMPTION: $fiveGallonCount");
          }
        }

        // If we still have no value, keep it as "0"
        if (fiveGallonCount == "0") {
          print("No Five Gallon Bottle data found.");
        }

        bool isUrgentOrder = false;
        if (map["URGENT_ORDER"] != null) {
          if (map["URGENT_ORDER"] is bool) {
            isUrgentOrder = map["URGENT_ORDER"];
          } else {
            isUrgentOrder =
                map["URGENT_ORDER"]?.toString().toLowerCase() == "yes" ||
                    map["URGENT_ORDER"]?.toString().toLowerCase() == "true";
          }
        }

        List<SelectedProduct> selectedProductsForCC = [];
        if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
          Map<String, dynamic> productsMap =
              Map<String, dynamic>.from(map["PRODUCTS"]);
          productsMap.forEach((productId, productData) {
            if (productData is Map) {
              try {
                selectedProductsForCC.add(
                  SelectedProduct.fromMap(
                      productId, Map<String, dynamic>.from(productData)),
                );
              } catch (e) {
                print("Error processing product $productId: $e");
              }
            }
          });
        }

        dynamic imageData = map["image"];
        String? imageUrl;
        Uint8List? imageBytes;

        if (imageData != null) {
          try {
            if (imageData is Blob) {
              imageBytes =
                  (imageData as Blob).bytes; // Convert Blob to Uint8List
            } else if (imageData is String) {
              imageUrl = imageData; // It's already a URL
            }
          } catch (e) {
            print("Error handling image data: $e");
          }
        }

        String custMessage = "";

        if (map["CUSTOMER_MESSAGE"] != null) {
          custMessage = map["CUSTOMER_MESSAGE"].toString();
        }
        print("kfhvkjskjvskd" + custMessage);

        // Product counting logic with error handling
        int miniDispenserCount = 0;
        int bottleRack = 0;
        int hotcoolDispenser = 0;

        if (map.containsKey("PRODUCTS") && map["PRODUCTS"] is Map) {
          try {
            var products = map["PRODUCTS"];
            products.forEach((key, value) {
              if (value is Map) {
                String productName = "";
                String quantityStr = "0";

                // Get product name
                if (value.containsKey("NAME")) {
                  productName = value["NAME"]?.toString().toLowerCase() ?? "";
                } else {
                  productName = key.toString().toLowerCase();
                }

                // Get quantity AS STRING first
                if (value.containsKey("QUANTITY")) {
                  quantityStr = value["QUANTITY"]?.toString() ?? "0";

                  // Parse from string to int safely
                  try {
                    int quantity = int.parse(quantityStr);

                    // Categorize products
                    if (productName.contains("mini") &&
                        productName.contains("dispenser")) {
                      miniDispenserCount = quantity;
                    } else if (productName.contains("hot") &&
                        productName.contains("cool")) {
                      hotcoolDispenser = quantity;
                    } else if (productName.contains("bottle") &&
                        productName.contains("rack")) {
                      bottleRack = quantity;
                    }
                  } catch (e) {
                    print(
                        "Error parsing quantity '$quantityStr' for $productName: $e");
                    // Keep the default 0 value
                  }
                }
              }
            });
          } catch (e) {
            print("Error processing products: $e");
          }
        }

        String completedBy = map["COMPLETED_BY_NAME"]?.toString() ?? "";
        String completedById = map["COMPLETED_BY_ID"]?.toString() ?? "";

        String addedByRegion = map["ADDED_BY_REGION"]?.toString() ?? "-";
        String addedByRoute =
            (map["ADDED_BY_ROUTE"]?.toString().isEmpty ?? true)
                ? (map["ADDED_BY_ROUTE_NUMBER"]?.toString() ?? "-")
                : (map["ADDED_BY_ROUTE"]?.toString() ?? "-");

        String addedByCustomerType =
            (map["ADDED_BY_CUSTOMER_TYPE"]?.toString().isEmpty ?? true)
                ? (map["ADDED_BY_CUSTOMER_CATEGORY"]?.toString() ?? "-")
                : (map["ADDED_BY_CUSTOMER_TYPE"]?.toString() ?? "-");

        String addedByCustomerName =
            map["ADDED_BY_CUSTOMER_NAME"]?.toString() ?? "-";
        String addedByBuildingName =
            map["ADDED_BY_BUILDING_NAME"]?.toString() ?? "-";
        // Update totals based on call type
        try {
          int fiveGallonCountInt = int.tryParse(fiveGallonCount) ?? 0;

          if (callType == "NEW CUSTOMER") {
            newCustomerFiveGallonTotal += fiveGallonCountInt;
            newCustomerMiniDispenserTotal += miniDispenserCount;
          } else if (callType == "EXISTING CUSTOMER") {
            existingCustomerFiveGallonTotal += fiveGallonCountInt;
            existingCustomerMiniDispenserTotal += miniDispenserCount;
          } else if (callType == "PHONEORDER") {
            phoneOrderCustomerFiveGallonTotal += fiveGallonCountInt;
            phoneOrderCustomerMiniDispenserTotal += miniDispenserCount;
          }
        } catch (e) {
          print("Error updating totals: $e");
        }

        double shiftLocLat = (map["SHIFTED_STREET_LAT"]) ?? 0;
        double shiftLocLong = (map["SHIFTED_STREET_LONG"]) ?? 0;
        String shiftedStatus = map["SHIFTED_STATUS"]?.toString() ?? "-";

        // Handle SCHEDULED DATE
        String phoneRescheduledDate = "-";
        if (map["PHONE_ORDER_SCHEDULED_DATE"] != null &&
            map["PHONE_ORDER_SCHEDULED_DATE"] != null) {
          if (map["PHONE_ORDER_SCHEDULED_DATE"] is Timestamp) {
            phoneRescheduledDate = DateFormat('dd-MM-yyyy').format(
                (map["PHONE_ORDER_SCHEDULED_DATE"] as Timestamp).toDate());
          } else if (map["PHONE_ORDER_SCHEDULED_DATE"] is String) {
            try {
              DateTime parsedDate =
                  DateTime.parse(map["PHONE_ORDER_SCHEDULED_DATE"]);
              phoneRescheduledDate =
                  DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              phoneRescheduledDate = map["PHONE_ORDER_SCHEDULED_DATE"];
            }
          }
        }
        String rescheduledDate = "-";
        if (map["RESCHEDULED_DATE"] != null &&
            map["RESCHEDULED_DATE"] != null) {
          if (map["RESCHEDULED_DATE"] is Timestamp) {
            rescheduledDate = DateFormat('dd-MM-yyyy')
                .format((map["RESCHEDULED_DATE"] as Timestamp).toDate());
          } else if (map["RESCHEDULED_DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["RESCHEDULED_DATE"]);
              rescheduledDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              rescheduledDate = map["RESCHEDULED_DATE"];
            }
          }
        }

        String cancelledOrderStatus =
            map["CANCELLED_ORDER_STATUS"]?.toString() ?? "-";

        // Handle image
        Uint8List? transactionBytes;
        if (map["TRANSACTION_IMAGE"] != null) {
          try {
            if (map["TRANSACTION_IMAGE"] is Blob) {
              transactionBytes = (map["TRANSACTION_IMAGE"] as Blob).bytes;
            }
          } catch (e) {
            print("Error handling image data: $e");
          }
        }

        Map<String, dynamic>? productReturnData;
        if (map["PRODUCT_RETURN_DATA"] != null &&
            map["PRODUCT_RETURN_DATA"] is Map) {
          productReturnData =
              Map<String, dynamic>.from(map["PRODUCT_RETURN_DATA"]);
          // Ensure nested structure is preserved
          if (productReturnData['fiveGallonBottle'] != null &&
              productReturnData['fiveGallonBottle'] is Map) {
            productReturnData['fiveGallonBottle'] = Map<String, dynamic>.from(
                productReturnData['fiveGallonBottle']);
          }
          if (productReturnData['products'] != null &&
              productReturnData['products'] is Map) {
            productReturnData['products'] =
                Map<String, dynamic>.from(productReturnData['products']);
          }
        }

        Uint8List? transactionImage;
        if (map["TRANSACTION_IMAGE"] != null) {
          try {
            if (map["TRANSACTION_IMAGE"] is Blob) {
              transactionImage = (map["TRANSACTION_IMAGE"] as Blob).bytes;
            }
          } catch (e) {
            print("Error handling image data: $e");
          }
        }
        DateTime? returnDate;
        if (map["RETURN_DATE"] != null) {
          if (map["RETURN_DATE"] is Timestamp) {
            returnDate = (map["RETURN_DATE"] as Timestamp).toDate();
          } else if (map["RETURN_DATE"] is String) {
            try {
              returnDate = DateTime.parse(map["RETURN_DATE"]);
            } catch (e) {
              returnDate = null;
            }
          }
        }
        DateTime effectiveDate = _parseDateTime(map["EFFECTIVE_DATE"]);
        if (effectiveDate.year == 1970) {
          effectiveDate = createdAtDateTime;
        }

        // Add to activity list
        final activityObj = ActivityModel(
          startSerialNumber + i,
          // Correct serial number calculation
          doc.id,
          map["CALL_TYPE"]?.toString() ?? "-",
          map["COMPLAINT_BRIEF"]?.toString() ?? "-",
          createdAt,
          map["CUSTOMER_ID"]?.toString() ?? "-",
          custMessage,
          map["CUSTOMER_NAME"]?.toString() ?? "-",
          map["CUSTOMER_WHATSAP"]?.toString() ?? "-",

          map["CUSTOMER_PHONE_NUMBERS"] is List
              ? map["CUSTOMER_PHONE_NUMBERS"]
              : [],
          map["REGION"]?.toString() ?? "-",
          map["ROUTE"]?.toString() ?? map["ROUTE_NUMBER"]?.toString() ?? "-",
          formattedDate,
          (map["BOOKING_AGENT_ID"] ?? map["FORWARDED_BY_ID"] ?? "-").toString(),
          (map["BOOKING_AGENT"]?.toString().trim().isNotEmpty == true &&
                  map["BOOKING_AGENT"]?.toString().trim() != "-" &&
                  map["BOOKING_AGENT"]?.toString().trim() != "null")
              ? map["BOOKING_AGENT"].toString().trim()
              : (map["ADDED_BY_NAME"]?.toString().trim().isNotEmpty == true &&
                      map["ADDED_BY_NAME"]?.toString().trim() != "-" &&
                      map["ADDED_BY_NAME"]?.toString().trim() != "null")
                  ? map["ADDED_BY_NAME"].toString().trim()
                  : (map["ORDER_BY_NAME"]?.toString() ?? "-"),
          map["ISSUE"]?.toString() ?? "-",
          map["ROLE"]?.toString() ?? "-",
          formattedTime,
          map["BUILDING_NAME"]?.toString() ?? "-",
          map["CUSTOMER_CATEGORY"]?.toString() ?? "-",
          map["DELIVARY_DAY"] is List
              ? map["DELIVARY_DAY"]
              : (map["DELIVARY_DAY"] != null ? [map["DELIVARY_DAY"]] : []),
          map["FLOOR"]?.toString() ?? "-",
          map["ROOM_NUMBER"]?.toString() ?? "-",
          formattedVacationFromDate,
          formattedVacationToDate,
          vacationTo,
          map["ASSIGNED_TO"]?.toString() ?? "-",
          List<String>.from(map["ASSIGNED_STAFF_NAME"] ?? []),
          List<String>.from(map["DELIVERY_DAYS"] ?? []),

          map["DELIVERY_DAY"] is List
              ? map["DELIVERY_DAY"]
              : (map["DELIVERY_DAY"] != null ? [map["DELIVERY_DAY"]] : []),
          map["DSR_IN_SHIFT"]?.toString() ?? "-",
          map["LAND_MARK"]?.toString() ?? "-",
          shiftedDate,
          map["SHIFTED_BUILDING_NAME"]?.toString() ?? "-",
          map["SHIFTED_BUILDING_NUMBER"]?.toString() ?? "-",
          map["SHIFTED_FLOOR"]?.toString() ?? "-",
          map["SHIFTED_LAND_MARK"]?.toString() ?? "-",
          map["SHIFTED_ROOM_NUMBER"]?.toString() ?? "-",
          map["SHIFTED_STREET_NAME"]?.toString() ?? "-",
          map["SHIFTED_REGION"]?.toString() ?? "-",
          map["SHIFTED_ROUTE"]?.toString() ?? "-",
          //map["WEEKLY_CONSUMPTION"] ?? "-",
          dsrCount,
          map["LOCATION"]?.toString() ?? "-",
          map["STREET_NAME"]?.toString() ?? "-",
          map["MAIN_ROAD"]?.toString() ?? "-",
          fiveGallonCount,
          miniDispenserCount.toString(),
          bottleRack.toString(),
          hotcoolDispenser.toString(),
          deliveryDate,
          // map["COMPLAINT_STATUS"] ?? "-",
          map["COMPLAINT_STATUS"] ??
              map["CUSTOMER_STATUS"]?.toString() ??
              "PENDING",
          formattedNextDeliveryDate,
          imageBytes,
          map["PAYMENT_TYPE"]?.toString() ?? "-",
          _parseToInt(map["REQUIRED_BOTTLES"]),
          map["NEW_REGION"]?.toString() ?? "-",
          map["NEW_ROUTE"]?.toString() ?? "-",
          map["NEW_CUSTOMERCATEGORY"]?.toString() ?? "-",
          map["NEW_BUILDINGNAME"]?.toString() ?? "-",
          map["NEW_CUSTOMERNAME"]?.toString() ?? "-",
          selectedProductsForCC,
          isUrgentOrder,
          phoneOrderDeliveryDate,
          map["PHONE_ORDER_ID"]?.toString() ?? "-",
          calledStatus,
          calledBy,
          calledDate,
          calledTime,
          subIssue,
          subDetaiIssue,
          mainIssue,
          createdAtDateTime,
          phoneOrderStatus,
          phoneOrderPaymentStatus,
          map["CUSTOMER_PHONE"]?.toString() ?? "-",
          map["SHIFTING_LOCATION"]?.toString() ?? "No Location selected",
          map["CANCELLATION_REASON"]?.toString() ?? "",
          shiftLocLat,
          shiftLocLong,
          shiftedStatus,
          addedByRegion,
          addedByRoute,
          addedByCustomerType,
          addedByCustomerName,
          addedByBuildingName,
          map["ADDED_BY_BUILDING_NUMBER"]?.toString() ?? "-",

          map["VACATION_STATUS"]?.toString() ?? "",
          map["COMPLAINT_STATUS"]?.toString() ?? "",
          phoneRescheduledDate,
          rescheduledDate,
          int.tryParse(map["DSR_BOTTLES"]?.toString() ?? "0") ?? 0,
          map["ATTENDED_BY_NAME"]?.toString() ?? "",
          cancelledOrderStatus,
          map["ASSIGNED_ROUTE"]?.toString() ?? "",
          map["RETURN_STATUS"]?.toString() ?? "PENDING",
          productReturnData,
          map['CALL_TYPE_STATUS']?.toString() ?? "PENDING",
          transactionBytes,
          returnDate,
          effectiveDate,
          map["remark"]?.toString() ?? "-",
          map["SELECTED_CHANNEL"]?.toString() ?? "-",
          map["ORDERED_PRODUCTS"] != null
              ? Map<String, dynamic>.from(map["ORDERED_PRODUCTS"])
              : null,
          map["BUILDING_NUMBER"]?.toString() ?? "-",
          map["BUILDING_LOCATION"]?.toString() ?? "-",

          map["EMAIL_ID"]?.toString() ?? "-",
          _parseToInt(map["CUSTOMER_PRICE"]),
          map["DND_STATUS"]?.toString() ?? "-",
          map["CURRENT_SUPPLIER"]?.toString() ?? "-",
          int.tryParse(map["ADDED_BY_DSR"]?.toString() ?? "0") ?? 0,
          map["NEW_CONNECTION_ADDED_BY"]?.toString() ?? "-",
          map["ADDED_BY_CUSTOMER_PHONE"]?.toString() ?? "-",
          map["ADDED_BY_FLOOR_NUMBER"]?.toString() ?? "-",
          map["ADDED_BY_ROOM_NUMBER"]?.toString() ?? "-",
          map["ADDED_BY_SERVICE_DAY"] is List
              ? map["ADDED_BY_SERVICE_DAY"]
              : (map["ADDED_BY_SERVICE_DAY"] != null
                  ? [map["ADDED_BY_SERVICE_DAY"]]
                  : []),
          map["WEEKLY_CONSUMPTION"]?.toString() ?? "-",
          map["ADDED_BY_BUILDING_LOCATION"]?.toString() ?? "-",
          map["ADDED_ADMIN_TYPE"]?.toString() ?? "-",
          map["CREDIT_LIMIT"]?.toString() ?? "-",
          map["PAYMENT_TERM"]?.toString() ?? "-",
          map["PAYMENT_MODE"]?.toString() ?? "-",
          map["CREDIT_CUSTOMER"]?.toString() ?? "-",
          completedBy,
          completedById,
          map["ACKNOWLEDGMENT_STATUS"]?.toString() ?? "PENDING",
          map["DELIVERY_TIME"]?.toString() ?? "-",
          map["CUSTOMER_CARE_COMPLETION_REMARK"]?.toString() ?? "-",
          map['REJECTION_REMARK']?.toString() ?? "-",
          map['CANCELLED_BY_NAME']?.toString() ?? "-",
        );
        activityObj.customerCode =
            (map["CUSTOMER_CODE"] ?? map["CUSTOMER_CODE"])?.toString() ?? "";
        activityBranchList.add(activityObj);
      } catch (e, stacktrace) {
        print(
            "Unable to fetch activity data for document ID ${docs[i].id}: $e");
        print("Stack trace: $stacktrace");
      } finally {
        session.end();
      }
    }

    filterBranchActivityList = List.from(activityBranchList);
    print('${filterBranchActivityList.length} filterActivityList LIST LENGTH');
    notifyListeners();
  }

  bool isFetching = false;
  void fetchPreviousActivity() {
    print("Previous activity");

    // Ensure we don't go below the first page
    if (activityBranchCurrentPageIndex <= 1) return;

    // Decrement page index
    activityBranchCurrentPageIndex--;

    // Clear existing list
    activityBranchList.clear();
    filterBranchActivityList.clear();

    // If we have the page in our loaded pages, use it
    if (activityBranchpages.isNotEmpty &&
        activityBranchCurrentPageIndex - 1 < activityBranchpages.length) {
      // Update last document to the last document of the previous page
      activityBranchLastDocument =
          activityBranchpages[activityBranchCurrentPageIndex - 1].last;

      // Process the documents for this page, replacing existing data
      processFetchedActivities(
          activityBranchpages[activityBranchCurrentPageIndex - 1]);
    }

    notifyListeners();
  }

  bool _isBranchFetching = false;

  bool get isBranchFetching => _isBranchFetching;

  Future<void> fetchNextActivity(String callType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchNextActivity',
    );
    if (_isBranchFetching) return; // Prevent multiple fetches
    _isBranchFetching = true;
    print("Next activity fetch started");

    // Check if we've reached the total number of pages
    int totalPages = (activityBranchDocCount / activityBranchPageSize).ceil();
    if (activityBranchCurrentPageIndex >= totalPages) {
      print("Reached end of pages");
      return;
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String regionID = prefs.getString('regionId').toString();
    isLoadingBranchFetchActivity = true;
    notifyListeners();

    try {
      // Use startAfterDocument to ensure we get the next set of documents
      dynamic query = db
          .collection("CUSTOMER_CARE_LOGS")
          .where('REGION_ID', isEqualTo: regionID)
          .where("CALL_TYPE", isEqualTo: callType)
          .orderBy("CREATED_AT", descending: true)
          .startAfterDocument(activityBranchLastDocument!)
          .limit(activityBranchPageSize);

      final value1 = await query.get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', value1.docs.length);

      if (value1.docs.isNotEmpty) {
        // Clear the existing activity list instead of appending
        // activityList.clear();
        // filterActivityList.clear();

        // Add the new page of documents to activityPages
        activityBranchpages.add(value1.docs);

        // Update the last document for subsequent pagination
        activityBranchLastDocument = value1.docs.last;

        // Increment current page index
        activityBranchCurrentPageIndex++;

        // Process the new documents, replacing the existing data
        processFetchedActivities(value1.docs);

        print(
            "Fetched ${value1.docs.length} documents for page $activityBranchCurrentPageIndex");
      } else {
        print("No more documents to load");
      }
    } catch (error) {
      print("Failed to fetch next activity: $error");
    } finally {
      isLoadingBranchFetchActivity = false;
      _isBranchFetching = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchActivityAtPage(int pageIndex, String callType) async {
    if (pageIndex < 0 ||
        pageIndex >= (activityBranchDocCount / activityBranchPageSize).ceil()) {
      print(
          "Invalid pageIndex: $pageIndex, max pages: ${(activityBranchDocCount / activityBranchPageSize).ceil()}");
      return;
    }

    print(
        "Fetching page: $pageIndex, PageSize: $activityBranchPageSize, CallType: $callType");

    // Check if the page is already cached and has data
    if (pageIndex < activityBranchpages.length &&
        activityBranchpages[pageIndex].isNotEmpty) {
      print("Using cached page $pageIndex");
      isLoadingBranchFetchActivity = true;
      notifyListeners();
      activityBranchCurrentPageIndex = pageIndex;
      processFetchedActivities(activityBranchpages[pageIndex]);
      isLoadingBranchFetchActivity = false;
      notifyListeners();
      return;
    } else if (pageIndex < activityBranchpages.length &&
        activityBranchpages[pageIndex].isEmpty) {
      print("Cached page $pageIndex is empty, refetching...");
      // Remove the empty cached page so it gets refetched
      activityBranchpages[pageIndex] = [];
    }

    // Prevent concurrent fetches
    if (isLoadingBranchFetchActivity) {
      print("Fetch skipped: Already loading for page $pageIndex");
      return;
    }

    isLoadingBranchFetchActivity = true;
    notifyListeners();

    try {
      // Fetch the specific page directly
      await fetchSpecificActivityPage(pageIndex, callType);

      // Check if the page was successfully fetched
      if (pageIndex < activityBranchpages.length) {
        activityBranchCurrentPageIndex = pageIndex;
        processFetchedActivities(activityBranchpages[pageIndex]);
      } else {
        print(
            "Failed to fetch page $pageIndex: Not added to activityBranchpages");
      }
    } catch (e) {
      print("Error fetching page $pageIndex: $e");
    } finally {
      isLoadingBranchFetchActivity = false;
      notifyListeners();
    }
  }

  DateTime? fromDate;
  DateTime? toDate;
  ValueNotifier<String?> selectedActivityRegion = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityRoute = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityCategory =
      ValueNotifier<String?>(null);

  Future<void> fetchSpecificActivityPage(int pageIndex, String callType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSpecificActivityPage',
    );
    try {
      print(
          "Fetching specific activity page: $pageIndex for callType: $callType");
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String regionID = prefs.getString('regionId').toString();
      // Build the base query with filters
      firestore.Query<Map<String, dynamic>> query = db
          .collection("CUSTOMER_CARE_LOGS")
          .where('REGION_ID', isEqualTo: regionID);

      // Apply call type filter
      if (callType == "Pending") {
        // No additional filter for pending
      } else if (callType == "MARK VACATION") {
        query = query
            .where('REGION_ID', isEqualTo: regionID)
            .where("CALL_TYPE", isEqualTo: "MARK VACATION")
            .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
      } else if (callType == "PRODUCT RETURN") {
        query = query
            .where("CALL_TYPE", isEqualTo: "PRODUCT RETURN")
            .where('REGION_ID', isEqualTo: regionID);
      } else {
        query = query
            .where("CALL_TYPE", isEqualTo: callType)
            .where('REGION_ID', isEqualTo: regionID);
      }

      // Apply search filter
      if (activityBranchSearchController.text.isNotEmpty) {
        query = query.where("SEARCHABLE_FIELD",
            arrayContainsAny: [activityBranchSearchController.text]);
      }

      // Apply date filters
      if (fromDate != null) {
        query = query.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        query = query.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
      }

      // Apply region filter
      if (selectedActivityRegion.value != null &&
          selectedActivityRegion.value!.isNotEmpty &&
          selectedActivityRegion.value != "Select Region") {
        query = query.where("REGION", isEqualTo: selectedActivityRegion.value);
      }

      // Apply route filter
      if (selectedActivityRoute.value != null &&
          selectedActivityRoute.value!.isNotEmpty &&
          selectedActivityRoute.value != "Select Route") {
        query = query.where("ROUTE", isEqualTo: selectedActivityRoute.value);
      }

      // Order by date descending
      query = query.orderBy("CREATED_AT", descending: true);

      // For direct page navigation, we need to skip to the specific page
      // Calculate how many documents to skip
      int documentsToSkip = pageIndex * activityBranchPageSize;

      if (documentsToSkip > 0) {
        // Get a cursor document by fetching documents up to the skip position
        var cursorQuery = query.limit(documentsToSkip);
        var cursorSnapshot = await cursorQuery.get();
        session.trackRead(
            'CUSTOMER_CARE_LOGS', 'query', cursorSnapshot.docs.length);

        if (cursorSnapshot.docs.length == documentsToSkip) {
          // Use the last document as cursor for the actual query
          query = query.startAfterDocument(cursorSnapshot.docs.last);
        } else {
          // Not enough documents to skip to this page
          print("Not enough documents to reach page $pageIndex");
          return;
        }
      }

      // Limit to page size
      query = query.limit(activityBranchPageSize);

      // Execute the query
      final snapshot = await query.get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'query', snapshot.docs.length);
      final documents = snapshot.docs;
      print("Fetched ${documents.length} documents for page $pageIndex");

      // Ensure activityPages has enough slots
      while (activityBranchpages.length <= pageIndex) {
        activityBranchpages.add([]); // Add empty lists for unfetched pages
      }

      // Store the fetched documents
      activityBranchpages[pageIndex] = documents;
    } catch (e) {
      print("Error fetching specific activity page $pageIndex: $e");
      throw e;
    } finally {
      session.end();
    }
  }

  int ticketRaisedBranchResolvedCount = 0;
  int ticketRaisedBranchPendingCount = 0;
  int totalTicketsRaisedBranchWise = 0;
  Future<void> fetchAllActivitiesTicketRaisedCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllActivitiesTicketRaisedCount',
    );
    ticketRaisedBranchResolvedCount = 0;
    ticketRaisedBranchPendingCount = 0;
    totalTicketsRaisedBranchWise = 0;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    final collection = FirebaseFirestore.instance
        .collection("CUSTOMER_CARE_LOGS")
        .where('REGION_ID', isEqualTo: regionID);

    // ✅ Prepare queries
    final completedCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'TICKET')
        .where("COMPLAINT_STATUS", isEqualTo: 'COMPLETED')
        .count()
        .get();

    final pendingCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'TICKET')
        .where("COMPLAINT_STATUS", isEqualTo: 'PENDING')
        .count()
        .get();

    final totalCountFuture =
        collection.where("CALL_TYPE", isEqualTo: 'TICKET').count().get();

    // ✅ Execute in parallel
    final results = await Future.wait([
      totalCountFuture,
      pendingCountFuture,
      completedCountFuture,
    ]);

    // ✅ Assign values safely
    totalTicketsRaisedBranchWise = results[0].count ?? 0;
    ticketRaisedBranchPendingCount = results[1].count ?? 0;
    ticketRaisedBranchResolvedCount = results[2].count ?? 0;

    session.trackRead(
        'CUSTOMER_CARE_LOGS', 'totalCount', totalTicketsRaisedBranchWise);
    session.trackRead(
        'CUSTOMER_CARE_LOGS', 'pendingCount', ticketRaisedBranchPendingCount);
    session.trackRead('CUSTOMER_CARE_LOGS', 'completedCount',
        ticketRaisedBranchResolvedCount);

    notifyListeners();
    session.end();
  }

  void excelForBranchTickets(List<ActivityModel> payedList, String from) async {
    notifyListeners();
    print('jjJJJnFJRNF jrf');
    final xlsio.Workbook workbook = xlsio.Workbook();
    final xlsio.Worksheet sheet = workbook.worksheets[0];
    final List<Object> list = [
      'SL NO',
      'Agent',
      'Region',
      'Route',
      'Customer Name',
      'Customer ID',
      'Mobile Number',
      'Service Day',
      'DSR',
      '5 Gallon Bottle',
      'Mini Dispenser',
      'Address',
      'Building Name',
      'Floor Number',
      'Room Number',
      'Customer Message',
      'Assigned to',
      'Date',
      'Time'
    ];
    const int firstRow = 1;

    const int firstColumn = 1;

    const bool isVertical = false;

    sheet.importList(list, firstRow, firstColumn, isVertical);
    int i = 1;
    for (var element in payedList) {
      double amount = 0;

      i++;
      final List<Object> list = [
        element.sl,
        element.agentName,
        element.customerRegion,
        element.customerRoute,
        element.customerName,
        element.customerId,
        "${element.customerPhoneNumber[0] ?? '-'}",
        element.deliveryDay,
        element.dsrBottles,
        element.fiveGallon,
        element.minidispenser,
        "${element.streetName},${element.mainRoad},${element.landMark}",
        element.customerBuildingName,
        element.customerFloorNo,
        element.customerRoomNo,
        element.customerMessage,
        element.assignedTo,
        element.date,
        element.time,
      ];
      final int firstRow = i;

      const int firstColumn = 1;

      const bool isVertical = false;

      sheet.importList(list, firstRow, firstColumn, isVertical);
    }

    sheet.getRangeByIndex(1, 1, 1, 4).autoFitColumns();
    final List<int> bytes = workbook.saveAsStream();
    // workbook.dispose();
    if (!kIsWeb) {
      /// Need to un comment for web
    } else {
      print('FRIFRFR');

      /// comment  below code if debugg error in mobile app - also comment import web_file

      // var blob = web_file.Blob(
      //     [bytes],
      //     'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      //     'native');
      //
      //
      // var anchorElement = web_file.AnchorElement(
      //   href: web_file.Url.createObjectUrlFromBlob(blob).toString(),
      // )
      //   ..setAttribute("download", "Branch_${from}.xlsx")
      //   ..click();

      /// comment end
    }
  }

  void generateTicketExcel(List<ActivityModel> ticketsList, String from) {
    excelForBranchTickets(ticketsList, from);
  }

  void searchBranchActivities(String query) {
    print(query + ' RL FRMF ');
    if (query.isEmpty) {
      // If search box is empty, reset to full list
      filterBranchActivityList = List.from(activityBranchList);
    } else {
      query = query.toLowerCase();

      filterBranchActivityList = activityBranchList.where((activity) {
        // Convert phone list to string for searching
        final phoneNumbers =
            activity.customerPhoneNumber.join(",").toLowerCase();

        return activity.customerName.toLowerCase().contains(query) ||
            activity.customerMainPhoneNumber.toLowerCase().contains(query) ||
            phoneNumbers.contains(query) ||
            activity.id.toLowerCase().contains(query) ||
            activity.customerRegion.toLowerCase().contains(query) ||
            activity.customerRoute.toLowerCase().contains(query) ||
            activity.complaintBrief.toLowerCase().contains(query) ||
            activity.issue.toLowerCase().contains(query) ||
            activity.agentName.toLowerCase().contains(query) ||
            activity.customerCategory.toLowerCase().contains(query) ||
            activity.remarks.toLowerCase().contains(query);
      }).toList();
    }

    notifyListeners(); // If inside a Provider
  }

  int phoneOrdersBranchDeliveredCount = 0;
  int phoneOrdersBranchPendingCount = 0;
  int phoneOrdersBranchCancelledCount = 0;
  int phoneOrdersBranchRecheduledCount = 0;
  int totalBranchPhoneOrders = 0;

  Future<void> fetchAllActivitiesPhoneOrderCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllActivitiesPhoneOrderCount',
    );
    phoneOrdersBranchDeliveredCount = 0;
    phoneOrdersBranchPendingCount = 0;
    phoneOrdersBranchCancelledCount = 0;
    phoneOrdersBranchRecheduledCount = 0;
    totalBranchPhoneOrders = 0;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    final results = await Future.wait([
      collection
          .where('REGION_ID', isEqualTo: regionID)
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get(),
      collection
          .where('REGION_ID', isEqualTo: regionID)
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'PENDING')
          .count()
          .get(),
      collection
          .where('REGION_ID', isEqualTo: regionID)
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'CANCELLED')
          .count()
          .get(),
      collection
          .where('REGION_ID', isEqualTo: regionID)
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
          .count()
          .get(),
      collection
          .where('REGION_ID', isEqualTo: regionID)
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .count()
          .get(),
    ]);

    phoneOrdersBranchDeliveredCount = results[0].count ?? 0;
    phoneOrdersBranchPendingCount = results[1].count ?? 0;
    phoneOrdersBranchCancelledCount = results[2].count ?? 0;
    phoneOrdersBranchRecheduledCount = results[3].count ?? 0;
    totalBranchPhoneOrders = results[4].count ?? 0;

    session.trackRead('CUSTOMER_CARE_LOGS', 'deliveredCount',
        phoneOrdersBranchDeliveredCount);
    session.trackRead(
        'CUSTOMER_CARE_LOGS', 'pendingCount', phoneOrdersBranchPendingCount);
    session.trackRead('CUSTOMER_CARE_LOGS', 'cancelledCount',
        phoneOrdersBranchCancelledCount);
    session.trackRead('CUSTOMER_CARE_LOGS', 'rescheduledCount',
        phoneOrdersBranchRecheduledCount);
    session.trackRead(
        'CUSTOMER_CARE_LOGS', 'totalCount', totalBranchPhoneOrders);
    notifyListeners();
    session.end();
  }

  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;
  DateTime? _selectedWeekStartDate;
  DateTime? _selectedMonthDate;

  String fromDateTextView = 'From Date';
  String toDateTextView = 'To Date';
  String selectedMonth = 'Select Month';
  String selectedWeek = 'Select Week';

  void clearDate(String classType) {
    selectedActivityCategory.value = null;
    selectedCategory = null;
    selectedActivityRoutee = null;
    selectedActivityRoute.value = null;
    selectedMonth = 'Select Month';
    selectedWeek = 'Select Week';
    _selectedWeekStartDate = null;
    _selectedMonthDate = null;
    _selectedFromDate = null;
    _selectedToDate = null;
    fromDateTextView = 'From Date';
    toDateTextView = 'To Date';

    switch (classType) {
      case 'TICKET':
        fetchAllActivitiesTicketRaisedCount();
        fetchBranchInitalActivities(classType);
        break;
      case 'PHONEORDER':
        fetchAllActivitiesPhoneOrderCount();
        fetchBranchInitalActivities('PHONEORDER');
    }

    notifyListeners();
  }

  void clearRouteFilter(String from) {
    if (from == 'Category') {
      selectedActivityRoute.value = null;
      selectedActivityRoutee = null;
    } else {
      selectedActivityCategory.value = null;
      selectedCategory = null;
    }
    notifyListeners();
  }

  Future<void> selectFromDate(BuildContext context, String callType) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedFromDate = pickedDate;
      fromDateTextView = outputFormat.format(_selectedFromDate!).toString();
      toDateTextView = 'To Date';
      _selectedToDate = null;
      selectedMonth = 'Select Month';
      _selectedMonthDate = null;
      notifyListeners();

      // 👇 trigger fetch with new date filter
      await fetchBranchInitalActivities(callType);
    }
  }

  /// 🔹 Select To Date
  Future<void> selectToDate(BuildContext context, String callType) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedToDate = pickedDate;
      toDateTextView = outputFormat.format(_selectedToDate!).toString();
      _selectedWeekStartDate = null;
      _selectedMonthDate = null;
      selectedMonth = 'Select Month';
      selectedWeek = 'Select Week';
      notifyListeners();

      // 👇 trigger fetch with the new filter
      await fetchBranchInitalActivities(callType);
    }
  }

  /// 🔹 Select Week (start of the selected week = Monday)
  Future<void> selectWeek(BuildContext context, String callType) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedWeekStartDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      // Calculate the start of the week (Monday of that week)
      DateTime startOfWeek =
          pickedDate.subtract(Duration(days: pickedDate.weekday - 1));

      _selectedMonthDate = null;
      selectedMonth = 'Select Month';
      _selectedWeekStartDate = startOfWeek;
      selectedWeek = getWeekWithMonthYear(_selectedWeekStartDate!);
      notifyListeners();

      // 👇 trigger fetch with the new filter
      await fetchBranchInitalActivities(callType);
    }
  }

  /// 🔹 Select Month
  Future<void> selectMonth(BuildContext context, String callType) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: _selectedMonthDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      selectedWeek = 'Select Week';
      _selectedWeekStartDate = null;
      _selectedMonthDate = pickedDate;
      selectedMonth = DateFormat('MMM').format(_selectedMonthDate!);
      notifyListeners();

      // 👇 trigger fetch with the new filter
      await fetchBranchInitalActivities(callType);
    }
  }

  String getWeekWithMonthYear(DateTime date) {
    // Find the first day of the week (Monday)
    DateTime startOfWeek = date.subtract(Duration(days: date.weekday - 1));

    // Last day of the week (Sunday)
    DateTime endOfWeek = startOfWeek.add(const Duration(days: 6));

    // Format dates
    String start = DateFormat('dd/MM/yyyy').format(startOfWeek);
    String end = DateFormat('dd/MM/yyyy').format(endOfWeek);

    return "$start - $end";
  }

  String? selectedActivityRoutee;
  String? selectedCategory;
  List<String> routeList = [];
  Future<void> fetchRoutesByRegion(String regionName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegion',
    );
    if (regionName.isEmpty) {
      print("No region selected, no routes to display");
      return;
    }
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      routeList.clear();
      for (var doc in querySnapshot.docs) {
        String routeNo = doc.data()["ROUTE_NO"];
        routeList.add(routeNo);
      }

      print("Routes for region $regionName: $routeList");
      // Reset the selected route to avoid inconsistencies
      selectedActivityRoute.value = null;
      notifyListeners(); // Update the UI
    } catch (e) {
      print("Error fetching routes for region $regionName: $e");
    }
  }

  // ── BM Region & Route Filter Methods ──
  List<Map<String, String>> bmAssignedRegions = [];
  String? selectedBmRegionName;
  String? selectedBmRegionId;
  List<String> bmRoutesList = [];
  String? selectedBmRoute;
  bool isLoadingBmRoutes = false;

  void setAssignedRegions(List<String> names, List<String> ids) {
    bmAssignedRegions = [];
    for (int i = 0; i < names.length; i++) {
      bmAssignedRegions.add({
        'name': names[i],
        'id': i < ids.length ? ids[i] : '',
      });
    }
    selectedBmRegionName = null;
    selectedBmRegionId = null;
    selectedBmRoute = null;
    notifyListeners();
  }

  Future<void> initBmRegionAndRoutes(
      {String? initialRegionName, String? initialRegionId}) async {
    if (bmAssignedRegions.isEmpty) {
      final prefs = await SharedPreferences.getInstance();
      List<String> names = prefs.getStringList('bmRegionNames') ?? [];
      List<String> ids = prefs.getStringList('bmRegionIds') ?? [];
      if (names.isEmpty) {
        final singleName = prefs.getString('region') ?? '';
        final singleId = prefs.getString('regionId') ?? '';
        if (singleName.isNotEmpty) {
          names = [singleName];
          ids = [singleId];
        }
      }
      bmAssignedRegions = [];
      for (int i = 0; i < names.length; i++) {
        bmAssignedRegions.add({
          'name': names[i],
          'id': i < ids.length ? ids[i] : '',
        });
      }
    }

    if (initialRegionName != null &&
        initialRegionName.isNotEmpty &&
        initialRegionName != 'All Regions') {
      selectedBmRegionName = initialRegionName;
      selectedBmRegionId = initialRegionId;
    } else {
      selectedBmRegionName = null;
      selectedBmRegionId = null;
    }

    selectedBmRoute = null;
    notifyListeners();

    if (selectedBmRegionName != null && selectedBmRegionName!.isNotEmpty) {
      await fetchBmRoutesForRegion(selectedBmRegionName!,
          regionId: selectedBmRegionId);
    } else {
      bmRoutesList = [];
      notifyListeners();
    }
  }

  void setSelectedBmRegion(String? regionName) {
    if (regionName == null || regionName == 'All Regions') {
      selectedBmRegionName = null;
      selectedBmRegionId = null;
      selectedBmRoute = null;
      bmRoutesList = [];
      notifyListeners();
      return;
    }
    if (regionName == selectedBmRegionName) return;
    final match = bmAssignedRegions.firstWhere(
      (r) => r['name'] == regionName,
      orElse: () => {'name': regionName, 'id': ''},
    );
    selectedBmRegionName = match['name'];
    selectedBmRegionId = match['id'];
    selectedBmRoute = null;
    notifyListeners();
    if (selectedBmRegionName != null && selectedBmRegionName!.isNotEmpty) {
      fetchBmRoutesForRegion(selectedBmRegionName!,
          regionId: selectedBmRegionId);
    }
  }

  void setSelectedBmRoute(String? route) {
    selectedBmRoute = (route == 'All Routes') ? null : route;
    notifyListeners();
  }

  // ── BM Price Request Tab State ──
  String bmPriceRequestStatus = 'Pending';
  List<PriceRequestItem> bmPriceRequests = [];

  void setBmPriceRequestStatus(String status) {
    bmPriceRequestStatus = status;
    notifyListeners();
  }

  void updateBmPriceRequestStatus(String id, String newStatus) {
    final index = bmPriceRequests.indexWhere((e) => e.id == id);
    if (index != -1) {
      bmPriceRequests[index].status = newStatus;
      notifyListeners();
    }
  }

  void loadBmPriceRequests() {
    bmPriceRequests = [
      PriceRequestItem(
        id: 'PR-1001',
        customerName: 'Mohammed Al Hashemi',
        customerCode: 'CUST-10492',
        customerId: 'ID: #883921',
        phone: '+971 50 847 3829',
        location: 'Al Barsha South',
        buildingName: 'Marina Heights',
        buildingNumber: 'Building 42',
        floor: 'Floor: 04',
        room: 'Room: 402',
        date: '26/10/2026',
        staffName: 'Rahul Sharma (Salesman)',
        status: 'Pending',
        route: 'Route 101',
        products: [
          PriceRequestProduct(name: '5 Gallon Water Bottle', amount: '7.50'),
          PriceRequestProduct(name: '200ml Pet Bottle Carton', amount: '12.00'),
        ],
      ),
      PriceRequestItem(
        id: 'PR-1002',
        customerName: 'Fatima Noor Trading LLC',
        customerCode: 'CUST-08472',
        customerId: 'ID: #748291',
        phone: '+971 52 918 2736',
        location: 'Deira, Dubai',
        buildingName: 'City Centre Tower',
        buildingNumber: 'Building 12',
        floor: 'Floor: 02',
        room: 'Room: 205',
        date: '25/10/2026',
        staffName: 'Ahmed Tariq (Salesman)',
        status: 'Pending',
        route: 'Route 102',
        products: [
          PriceRequestProduct(name: '5 Gallon Water Bottle', amount: '8.00'),
        ],
      ),
      PriceRequestItem(
        id: 'PR-1003',
        customerName: 'Rashid Salim Al Kaabi',
        customerCode: 'CUST-11930',
        customerId: 'ID: #903812',
        phone: '+971 55 647 8291',
        location: 'Al Nahda 2',
        buildingName: 'Al Ameer Residence',
        buildingNumber: 'Building 08',
        floor: 'Floor: 07',
        room: 'Room: 710',
        date: '24/10/2026',
        staffName: 'Santhosh Kumar (Salesman)',
        status: 'Pending',
        route: 'Route 103',
        products: [
          PriceRequestProduct(name: '5 Gallon Water Bottle', amount: '7.00'),
          PriceRequestProduct(name: '500ml Pet Bottle Carton', amount: '14.50'),
        ],
      ),
      PriceRequestItem(
        id: 'PR-1004',
        customerName: 'Khalid Bin Waleed',
        customerCode: 'CUST-07231',
        customerId: 'ID: #629104',
        phone: '+971 54 382 9102',
        location: 'Jumeirah Village Circle',
        buildingName: 'Silver Park',
        buildingNumber: 'Building 19',
        floor: 'Floor: 01',
        room: 'Room: 104',
        date: '23/10/2026',
        staffName: 'Rahul Sharma (Salesman)',
        status: 'Approved',
        route: 'Route 101',
        products: [
          PriceRequestProduct(name: '5 Gallon Water Bottle', amount: '8.50'),
        ],
      ),
      PriceRequestItem(
        id: 'PR-1005',
        customerName: 'Al Amal Grocery',
        customerCode: 'CUST-05391',
        customerId: 'ID: #491028',
        phone: '+971 56 192 8374',
        location: 'Bur Dubai',
        buildingName: 'Al Souq Building',
        buildingNumber: 'Building 03',
        floor: 'Floor: Ground',
        room: 'Shop: 02',
        date: '22/10/2026',
        staffName: 'Imran Khan (Salesman)',
        status: 'Rejected',
        route: 'Route 104',
        products: [
          PriceRequestProduct(name: '5 Gallon Water Bottle', amount: '5.00'),
        ],
      ),
    ];
    notifyListeners();
  }

  List<PriceRequestItem> get filteredBmPriceRequests {
    return bmPriceRequests.where((item) {
      if (item.status.toLowerCase() != bmPriceRequestStatus.toLowerCase()) {
        return false;
      }
      if (selectedBmRegionName != null &&
          selectedBmRegionName!.isNotEmpty &&
          selectedBmRegionName != 'All Regions') {
        if (item.region != null &&
            item.region!.isNotEmpty &&
            item.region!.toLowerCase() != selectedBmRegionName!.toLowerCase()) {
          return false;
        }
      }
      if (selectedBmRoute != null &&
          selectedBmRoute!.isNotEmpty &&
          selectedBmRoute != 'All Routes') {
        if (item.route == null ||
            item.route!.toLowerCase() != selectedBmRoute!.toLowerCase()) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  Future<void> refreshBmFilters(
      {String? initialRegionName, String? initialRegionId}) async {
    selectedBmRegionName = null;
    selectedBmRegionId = null;
    selectedBmRoute = null;
    bmRoutesList = [];
    loadBmPriceRequests();
    notifyListeners();
  }

  Future<void> fetchBmRoutesForRegion(String regionName,
      {String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBmRoutesForRegion',
    );
    isLoadingBmRoutes = true;
    bmRoutesList = [];
    selectedBmRoute = null;
    notifyListeners();

    try {
      QuerySnapshot querySnapshot;
      if (regionId != null && regionId.isNotEmpty) {
        querySnapshot = await db
            .collection("ROUTES")
            .where("REGION_ID", isEqualTo: regionId)
            .get();
        if (querySnapshot.docs.isEmpty && regionName.isNotEmpty) {
          querySnapshot = await db
              .collection("ROUTES")
              .where("REGION_NAME", isEqualTo: regionName)
              .get();
        }
      } else {
        querySnapshot = await db
            .collection("ROUTES")
            .where("REGION_NAME", isEqualTo: regionName)
            .get();
      }
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final routeNo = data["ROUTE_NO"]?.toString() ?? '';
        if (routeNo.isNotEmpty && !routes.contains(routeNo)) {
          routes.add(routeNo);
        }
      }
      routes.sort((a, b) => a.compareTo(b));
      bmRoutesList = routes;
    } catch (e) {
      print("Error fetching routes for region $regionName: $e");
    } finally {
      isLoadingBmRoutes = false;
      session.end();
      notifyListeners();
    }
  }

  ///activities location shifted counts
  int locationShiftedBranchVerifiedCount = 0;
  int locationShiftedBranchPendingCount = 0;
  int locationShiftedBranchTotalCount = 0;
  Future<void> fetchAllActivitiesLocationShiftedCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllActivitiesLocationShiftedCount',
    );
    locationShiftedBranchVerifiedCount = 0;
    locationShiftedBranchPendingCount = 0;
    locationShiftedBranchTotalCount = 0;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    print(regionID + ' KFMKMFRKFRF ');
    final collection = FirebaseFirestore.instance
        .collection("CUSTOMER_CARE_LOGS")
        .where('REGION_ID', isEqualTo: regionID);

    final results = await Future.wait([
      // ✅ Verified (COMPLETED)
      collection
          .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
          .where("SHIFTED_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get(),

      // ✅ Pending
      collection
          .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
          .where("SHIFTED_STATUS", isEqualTo: 'PENDING')
          .count()
          .get(),

      // ✅ Total (All SHIFT_LOCATION regardless of status)
      collection.where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION').count().get(),
    ]);

    // ✅ Assign safely (avoid nulls)
    locationShiftedBranchVerifiedCount = results[0].count ?? 0;
    locationShiftedBranchPendingCount = results[1].count ?? 0;
    locationShiftedBranchTotalCount = results[2].count ?? 0;

    session.trackRead('CUSTOMER_CARE_LOGS', 'verifiedCount',
        locationShiftedBranchVerifiedCount);
    session.trackRead('CUSTOMER_CARE_LOGS', 'pendingCount',
        locationShiftedBranchPendingCount);
    session.trackRead(
        'CUSTOMER_CARE_LOGS', 'totalCount', locationShiftedBranchTotalCount);

    notifyListeners();
    session.end();
  }

  ///Branch activities new customer counts
  int newCustomerBranchActiveCount = 0;
  int newCustomerBranchPendingCount = 0;
  int totalBracnhWiseNewCustomer = 0;
  Future<void> fetchAllActivitiesNewCustomerCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllActivitiesNewCustomerCount',
    );
    newCustomerBranchActiveCount = 0;
    newCustomerBranchPendingCount = 0;
    totalBracnhWiseNewCustomer = 0;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    final collection = FirebaseFirestore.instance
        .collection("CUSTOMER_CARE_LOGS")
        .where('REGION_ID', isEqualTo: regionID);

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER')
          .where("CUSTOMER_STATUS", isEqualTo: 'ACTIVE')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER')
          .where("CUSTOMER_STATUS", isEqualTo: 'PENDING')
          .count()
          .get(),
      collection.where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER').count().get(),
    ]);

    newCustomerBranchActiveCount = results[0].count ?? 0;
    newCustomerBranchPendingCount = results[1].count ?? 0;
    totalBracnhWiseNewCustomer = results[2].count ?? 0;

    session.trackRead(
        'CUSTOMER_CARE_LOGS', 'activeCount', newCustomerBranchActiveCount);
    session.trackRead(
        'CUSTOMER_CARE_LOGS', 'pendingCount', newCustomerBranchPendingCount);
    session.trackRead(
        'CUSTOMER_CARE_LOGS', 'totalCount', totalBracnhWiseNewCustomer);

    notifyListeners();
    session.end();
  }

  /// fetch driver
  List<StaffDetailsClass> activeDriversListForBm = [];
  List<StaffDetailsClass> filterActiveDriversListForBm = [];
  List<StaffDetailsClass> vacationDriversListForBm = [];
  List<StaffDetailsClass> filterVacationDriversListForBm = [];
  List<StaffDetailsClass> inactiveDriversListForBm = [];
  List<StaffDetailsClass> filterInactiveDriversListForBm = [];

  List<StaffDetailsClass> get driversListForBm => activeDriversListForBm;
  set driversListForBm(List<StaffDetailsClass> val) =>
      activeDriversListForBm = val;
  List<StaffDetailsClass> get filterDriversListForBm =>
      filterActiveDriversListForBm;
  set filterDriversListForBm(List<StaffDetailsClass> val) =>
      filterActiveDriversListForBm = val;

  bool isLoadingDrivers = false;
  loadingDriverLoader(bool value) {
    isLoadingDrivers = value;
    notifyListeners();
  }

  int activeDriversCount = 0;
  int vacationDriversCount = 0;
  int inactiveDriversCount = 0;
  Future<void> getDriversForBm(String regionId,
      {required String statusType}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriversForBm',
    );
    loadingDriverLoader(true);

    activeDriversListForBm.clear();
    filterActiveDriversListForBm.clear();
    vacationDriversListForBm.clear();
    filterVacationDriversListForBm.clear();
    inactiveDriversListForBm.clear();
    filterInactiveDriversListForBm.clear();

    try {
      var query = db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Driver")
          .where("STATUS",
              whereIn: const ["ACTIVE", "VACATION", "INACTIVE", "DEACTIVATED"]);

      if (regionId.isNotEmpty && regionId != "all") {
        query = query.where("STAFF_REGION_ID", isEqualTo: regionId);
      }

      var data = await query.get();
      session.trackRead('STAFF_DETAILS', 'query', data.docs.length);

      int active = 0;
      int vacation = 0;
      int inactive = 0;

      if (data.docs.isNotEmpty) {
        for (var element in data.docs) {
          Map<String, dynamic> map = element.data();

          List<String> routes = [];
          List<String> routeIds = [];

          if (map["STAFF_ROUTE"] is List) {
            routes = List<String>.from(map["STAFF_ROUTE"]);
          } else if (map["STAFF_ROUTE"] != null) {
            routes = [map["STAFF_ROUTE"].toString()];
          }

          if (map["STAFF_ROUTE_ID"] is List) {
            routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
          } else if (map["STAFF_ROUTE_ID"] != null) {
            routeIds = [map["STAFF_ROUTE_ID"].toString()];
          }

          String addedDate = '';
          if (map['ADDED_TIME'] != null) {
            if (map['ADDED_TIME'] is Timestamp) {
              addedDate = DateFormat('dd-MM-yyyy')
                  .format((map['ADDED_TIME'] as Timestamp).toDate());
            } else if (map['ADDED_TIME'] is String) {
              addedDate = map['ADDED_TIME'];
            }
          }

          String _getVacationStr(dynamic val) {
            if (val == null) return '';
            if (val is Timestamp) {
              return DateFormat('dd-MM-yyyy').format(val.toDate());
            }
            return val.toString();
          }

          String vacationFrom = _getVacationStr(map['VACATION_FROM']);
          String vacationTo = _getVacationStr(map['VACATION_TO']);

          final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
          final bool isSpareBool = rawIsSpare == true ||
              rawIsSpare?.toString().toLowerCase() == "true" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() ==
                  "spare staff" ||
              map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() ==
                  "spare";

          final dynamic rawIsDeact = map["IS_DEACTIVATED"];
          final bool isDeactBool = rawIsDeact == true ||
              rawIsDeact?.toString().toLowerCase() == "true";
          final String rawStatus =
              (map["STATUS"] ?? "").toString().trim().toUpperCase();
          final bool activeCustomerNo =
              map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO";

          final bool isDeact = isDeactBool ||
              rawStatus == "INACTIVE" ||
              rawStatus == "DEACTIVATED" ||
              activeCustomerNo;

          final bool isSpare = !isDeact && rawStatus == "ACTIVE" && isSpareBool;

          StaffDetailsClass staff = StaffDetailsClass(
            map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            map['SECTION'] ?? '',
            map['TRANSFER_TO_ROUTE_ID'] ?? '',
            map["STAFF_JOB_ROLE"]?.toString() ?? '',
            map["STAFF_ID"]?.toString() ?? '',
            map["STAFF_REGION"]?.toString() ?? '',
            map["STAFF_REGION_ID"]?.toString() ?? '',
            map["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
            map["STAFF_EMIRATES_ID"]?.toString() ?? '',
            map["STAFF_NAME"]?.toString() ?? '',
            map["STAFF_IMAGE_BASE64"]?.toString() ?? '',
            map["STAFF_PHONE_NUMBER"]?.toString() ?? '',
            map["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
            map['STAFF_LATITUDE']?.toString() ?? '',
            map['STAFF_LONGITUDE']?.toString() ?? '',
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',
            map['VACATION_STATUS'] ?? '',
            addedDate,
            vacationFrom,
            vacationTo,
            double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
            isDeactivated: isDeact,
            isSpareStaff: isSpare,
            spareStaffStatus: isSpare ? "Spare Staff" : "Not Spare Staff",
          );

          if (isDeact) {
            inactive++;
            inactiveDriversListForBm.add(staff);
          } else if (staff.vacationCustomer == 'On Vacation' ||
              rawStatus == 'VACATION') {
            vacation++;
            vacationDriversListForBm.add(staff);
          } else {
            active++;
            activeDriversListForBm.add(staff);
          }
        }
        filterActiveDriversListForBm = List.from(activeDriversListForBm);
        filterVacationDriversListForBm = List.from(vacationDriversListForBm);
        filterInactiveDriversListForBm = List.from(inactiveDriversListForBm);
      }

      activeDriversCount = active;
      vacationDriversCount = vacation;
      inactiveDriversCount = inactive;

      notifyListeners();
    } catch (e) {
      print("Error fetching Driver details: $e");
    } finally {
      Future.microtask(() {
        loadingDriverLoader(false);
        notifyListeners();
      });
      session.end();
    }
  }

  bool isLoadingMoreDrivers = false;
  bool hasMoreDrivers = true;
  DocumentSnapshot? _lastDriverDoc;
  int driverLimit = 3;
  String selectedRegionIdForDriver = 'all';
  String selectedRegionNameForDriver = 'All';
  void setSelectedRegionForDriver(String regionName, String regionId) {
    selectedRegionNameForDriver = regionName;
    selectedRegionIdForDriver = regionId;
    notifyListeners();
  }

  void selectRegionForDriverGM(
      String regionName, String regionId, String currentStatus) {
    selectedRegionNameForDriver = regionName;
    selectedRegionIdForDriver = regionId;
    driverSearchQuery = '';
    driverSearchController.clear();
    activeDriversListForBm.clear();
    filterActiveDriversListForBm.clear();
    vacationDriversListForBm.clear();
    filterVacationDriversListForBm.clear();
    inactiveDriversListForBm.clear();
    filterInactiveDriversListForBm.clear();
    _lastDriverDoc = null;
    hasMoreDrivers = true;
    notifyListeners();
    getDriverCountGM();
    getDriversForGM(statusType: currentStatus);
  }

  String driverSearchQuery = '';
  final TextEditingController driverSearchController = TextEditingController();
  Future<void> getDriversForGM({
    required String statusType,
    bool isLoadMore = false,
  }) async {
    final isVacation = statusType == "On Vacation";
    final isInactive = statusType == "INACTIVE" || statusType == "Inactive";
    final targetList = isInactive
        ? inactiveDriversListForBm
        : isVacation
            ? vacationDriversListForBm
            : activeDriversListForBm;
    try {
      if (isLoadMore) {
        isLoadingMoreDrivers = true;
      } else {
        targetList.clear();
        if (isInactive)
          filterInactiveDriversListForBm.clear();
        else if (isVacation)
          filterVacationDriversListForBm.clear();
        else
          filterActiveDriversListForBm.clear();
        _lastDriverDoc = null;
        hasMoreDrivers = true;
        isLoadingDrivers = true;
      }
      notifyListeners();

      int initialTargetCount = 20;
      int startingLength = targetList.length;

      bool keepFetching = true;
      while (keepFetching) {
        Query query = db
            .collection("STAFF_DETAILS")
            .where("STAFF_JOB_ROLE", isEqualTo: "Driver")
            .where("STATUS", whereIn: const [
          "ACTIVE",
          "VACATION",
          "INACTIVE",
          "DEACTIVATED"
        ]).limit(10);

        if (selectedRegionIdForDriver.isNotEmpty &&
            selectedRegionIdForDriver != 'all') {
          query = query.where("STAFF_REGION_ID",
              isEqualTo: selectedRegionIdForDriver);
        }

        if (_lastDriverDoc != null) {
          query = query.startAfterDocument(_lastDriverDoc!);
        }

        final data = await query.get();

        if (data.docs.isNotEmpty) {
          _lastDriverDoc = data.docs.last;

          if (data.docs.length < 10) {
            hasMoreDrivers = false;
          }

          for (var element in data.docs) {
            final Map<String, dynamic> map =
                element.data() as Map<String, dynamic>;

            List<String> routes = [];
            List<String> routeIds = [];

            if (map["STAFF_ROUTE"] is List) {
              routes = List<String>.from(map["STAFF_ROUTE"]);
            } else if (map["STAFF_ROUTE"] != null) {
              routes = [map["STAFF_ROUTE"].toString()];
            }

            if (map["STAFF_ROUTE_ID"] is List) {
              routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
            } else if (map["STAFF_ROUTE_ID"] != null) {
              routeIds = [map["STAFF_ROUTE_ID"].toString()];
            }

            String addedDate = '';
            if (map['ADDED_TIME'] is Timestamp) {
              addedDate = DateFormat('dd-MM-yyyy')
                  .format((map['ADDED_TIME'] as Timestamp).toDate());
            } else if (map['ADDED_TIME'] is String) {
              addedDate = map['ADDED_TIME'];
            }

            String _getVacationStr(dynamic val) {
              if (val == null) return '';
              if (val is Timestamp) {
                return DateFormat('dd-MM-yyyy').format(val.toDate());
              }
              return val.toString();
            }

            String vacationFrom = _getVacationStr(map['VACATION_FROM']);
            String vacationTo = _getVacationStr(map['VACATION_TO']);

            final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
            final bool isSpareBool = rawIsSpare == true ||
                rawIsSpare?.toString().toLowerCase() == "true" ||
                map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() ==
                    "spare staff" ||
                map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() ==
                    "spare";

            final dynamic rawIsDeact = map["IS_DEACTIVATED"];
            final bool isDeactBool = rawIsDeact == true ||
                rawIsDeact?.toString().toLowerCase() == "true";
            final String rawStatus =
                (map["STATUS"] ?? "").toString().trim().toUpperCase();
            final bool activeCustomerNo =
                map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO";

            final bool isDeact = isDeactBool ||
                rawStatus == "INACTIVE" ||
                rawStatus == "DEACTIVATED" ||
                activeCustomerNo;

            final bool isSpare =
                !isDeact && rawStatus == "ACTIVE" && isSpareBool;

            StaffDetailsClass staff = StaffDetailsClass(
              map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
              map['SECTION'] ?? '',
              map['TRANSFER_TO_ROUTE_ID'] ?? '',
              map["STAFF_JOB_ROLE"] ?? '',
              map["STAFF_ID"] ?? '',
              map["STAFF_REGION"] ?? '',
              map["STAFF_REGION_ID"] ?? '',
              map["STAFF_EMPLOYEE_ID"] ?? '',
              map["STAFF_EMIRATES_ID"] ?? '',
              map["STAFF_NAME"] ?? '',
              map["STAFF_IMAGE_BASE64"] ?? '',
              map["STAFF_PHONE_NUMBER"] ?? '',
              map["STAFF_WHATSAPP_NUMBER"] ?? '',
              (map['STAFF_LATITUDE']?.toString() ?? ''),
              (map['STAFF_LONGITUDE']?.toString() ?? ''),
              routes,
              routeIds,
              map["ACTIVE_CUSTOMER"] ?? '',
              map['VACATION_STATUS'] ?? '',
              addedDate,
              vacationFrom,
              vacationTo,
              isDeactivated: isDeact,
              isSpareStaff: isSpare,
              spareStaffStatus: isSpare ? "Spare Staff" : "Not Spare Staff",
              (map['CREDIT_LIMIT'] is num
                  ? (map['CREDIT_LIMIT'] as num).toDouble()
                  : double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ??
                      0.0),
            );

            if (isInactive) {
              if (!isDeact) continue;
            } else if (isVacation) {
              if (isDeact ||
                  (staff.vacationCustomer != 'On Vacation' &&
                      rawStatus != 'VACATION')) continue;
            } else {
              if (isDeact ||
                  staff.vacationCustomer == 'On Vacation' ||
                  rawStatus == 'VACATION') continue;
            }

            targetList.add(staff);
          }

          if (isInactive) {
            filterInactiveDriversListForBm =
                List.from(inactiveDriversListForBm);
          } else if (isVacation) {
            filterVacationDriversListForBm =
                List.from(vacationDriversListForBm);
          } else {
            filterActiveDriversListForBm = List.from(activeDriversListForBm);
          }

          if (!hasMoreDrivers) {
            keepFetching = false;
          } else if (isLoadMore) {
            if (targetList.length > startingLength) {
              keepFetching = false;
            }
          } else {
            if (targetList.length >= initialTargetCount) {
              keepFetching = false;
            }
          }
        } else {
          hasMoreDrivers = false;
          keepFetching = false;
        }
      }
    } catch (e) {
      print("Driver fetch error: $e");
    } finally {
      isLoadingDrivers = false;
      isLoadingMoreDrivers = false;
      notifyListeners();
    }
  }

  Future<void> getDriverCountGM() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getDriverCountGM',
    );
    try {
      Query<Map<String, dynamic>> baseQuery = db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
          .where("STATUS",
              whereIn: const ["ACTIVE", "VACATION", "INACTIVE", "DEACTIVATED"]);

      if (selectedRegionIdForDriver.isNotEmpty &&
          selectedRegionIdForDriver != 'all') {
        baseQuery = baseQuery.where("STAFF_REGION_ID",
            isEqualTo: selectedRegionIdForDriver);
      }

      final querySnapshot = await baseQuery.get();
      session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

      int active = 0;
      int vacation = 0;
      int inactive = 0;

      for (var element in querySnapshot.docs) {
        final Map<String, dynamic> map = element.data();

        final dynamic rawIsDeact = map["IS_DEACTIVATED"];
        final bool isDeactBool = rawIsDeact == true ||
            rawIsDeact?.toString().toLowerCase() == "true";
        final String rawStatus =
            (map["STATUS"] ?? "").toString().trim().toUpperCase();
        final bool activeCustomerNo =
            map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO";

        final bool isDeact = isDeactBool ||
            rawStatus == "INACTIVE" ||
            rawStatus == "DEACTIVATED" ||
            activeCustomerNo;

        String _getVacationStr(dynamic val) {
          if (val == null) return '';
          if (val is Timestamp) {
            return DateFormat('dd-MM-yyyy').format(val.toDate());
          }
          return val.toString();
        }

        StaffDetailsClass staff = StaffDetailsClass(
          map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          map['SECTION'] ?? '',
          map['TRANSFER_TO_ROUTE_ID'] ?? '',
          map["STAFF_JOB_ROLE"]?.toString() ?? '',
          map["STAFF_ID"]?.toString() ?? '',
          map["STAFF_REGION"]?.toString() ?? '',
          map["STAFF_REGION_ID"]?.toString() ?? '',
          map["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
          map["STAFF_EMIRATES_ID"]?.toString() ?? '',
          map["STAFF_NAME"]?.toString() ?? '',
          map["STAFF_IMAGE_BASE64"]?.toString() ?? '',
          map["STAFF_PHONE_NUMBER"]?.toString() ?? '',
          map["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
          map['STAFF_LATITUDE']?.toString() ?? '',
          map['STAFF_LONGITUDE']?.toString() ?? '',
          [],
          [],
          map["ACTIVE_CUSTOMER"]?.toString() ?? '',
          map['VACATION_STATUS'] ?? '',
          '',
          _getVacationStr(map['VACATION_FROM']),
          _getVacationStr(map['VACATION_TO']),
          double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
          isDeactivated: isDeact,
        );

        if (isDeact) {
          inactive++;
        } else if (staff.vacationCustomer == 'On Vacation' ||
            rawStatus == 'VACATION') {
          vacation++;
        } else {
          active++;
        }
      }

      activeDriversCount = active;
      vacationDriversCount = vacation;
      inactiveDriversCount = inactive;
      notifyListeners();

      print(
          'Active Drivers: $activeDriversCount, Vacation Drivers: $vacationDriversCount, Inactive Drivers: $inactiveDriversCount');
    } catch (e) {
      print("Error fetching driver counts: $e");
    } finally {
      session.end();
    }
  }

  late StaffDetailsClass driverItem;
  setSelectedDriverDetails(StaffDetailsClass item) {
    driverItem = item;
    if (driverItem != null) {
      print('${driverItem.staffName} KRFMRLFRF');
    }
    notifyListeners();
  }

  void searchDriver(String query) {
    final lowerQuery = query.toLowerCase().trim();
    if (lowerQuery.isEmpty) {
      filterActiveDriversListForBm = List.from(activeDriversListForBm);
      filterVacationDriversListForBm = List.from(vacationDriversListForBm);
      filterInactiveDriversListForBm = List.from(inactiveDriversListForBm);
    } else {
      bool matches(StaffDetailsClass staff) {
        final nameMatch = staff.staffName.toLowerCase().contains(lowerQuery);
        final empIdMatch =
            staff.staffEmployeeId.toLowerCase().contains(lowerQuery);
        final phoneMatch =
            staff.staffPhoneNumber.toLowerCase().contains(lowerQuery);
        final emiratesMatch =
            staff.staffEmiratesId.toLowerCase().contains(lowerQuery);
        final spareMatch = staff.isSpareStaff && 'spare'.contains(lowerQuery);
        return nameMatch ||
            empIdMatch ||
            phoneMatch ||
            emiratesMatch ||
            spareMatch;
      }

      filterActiveDriversListForBm =
          activeDriversListForBm.where(matches).toList();
      filterVacationDriversListForBm =
          vacationDriversListForBm.where(matches).toList();
      filterInactiveDriversListForBm =
          inactiveDriversListForBm.where(matches).toList();
    }
    notifyListeners();
  }

  Future<void> searchDriverGM(String query, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'searchDriverGM',
    );
    try {
      driverSearchQuery = query;

      if (query.isEmpty) {
        filterActiveDriversListForBm = List.from(activeDriversListForBm);
        filterVacationDriversListForBm = List.from(vacationDriversListForBm);
        filterInactiveDriversListForBm = List.from(inactiveDriversListForBm);
        filterDriversListForBm = List.from(driversListForBm);
        notifyListeners();
        return;
      }

      isLoadingDrivers = true;
      notifyListeners();

      Query searchQuery = db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Driver')
          .orderBy('STAFF_NAME')
          .startAt([query]).endAt([query + '\uf8ff']);

      QuerySnapshot snapshot = await searchQuery.get();
      session.trackRead('STAFF_DETAILS', 'query', snapshot.docs.length);

      List<StaffDetailsClass> searchResults = [];

      for (var element in snapshot.docs) {
        final map = element.data() as Map<String, dynamic>;

        List<String> routes = [];
        List<String> routeIds = [];

        if (map["STAFF_ROUTE"] is List) {
          routes = List<String>.from(map["STAFF_ROUTE"]);
        }
        if (map["STAFF_ROUTE_ID"] is List) {
          routeIds = List<String>.from(map["STAFF_ROUTE_ID"]);
        }

        String addedDate = '';
        if (map['ADDED_TIME'] is Timestamp) {
          addedDate = DateFormat('dd-MM-yyyy')
              .format((map['ADDED_TIME'] as Timestamp).toDate());
        }

        String vacationFrom = '';
        String vacationTo = '';
        if (map['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((map['VACATION_FROM'] as Timestamp).toDate());
        }
        if (map['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((map['VACATION_TO'] as Timestamp).toDate());
        }

        final dynamic rawIsSpare = map["IS_SPARE_STAFF"];
        final bool isSpareBool = rawIsSpare == true ||
            rawIsSpare?.toString().toLowerCase() == "true" ||
            map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() ==
                "spare staff" ||
            map["SPARE_STAFF_STATUS"]?.toString().trim().toLowerCase() ==
                "spare";

        final dynamic rawIsDeact = map["IS_DEACTIVATED"];
        final bool isDeactBool = rawIsDeact == true ||
            rawIsDeact?.toString().toLowerCase() == "true";
        final String rawStatus =
            (map["STATUS"] ?? "").toString().trim().toUpperCase();
        final bool activeCustomerNo =
            map["ACTIVE_CUSTOMER"]?.toString().toUpperCase() == "NO";

        final bool isDeact = isDeactBool ||
            rawStatus == "INACTIVE" ||
            rawStatus == "DEACTIVATED" ||
            activeCustomerNo;

        final bool isSpare = !isDeact && rawStatus == "ACTIVE" && isSpareBool;

        searchResults.add(
          StaffDetailsClass(
            map['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            map['SECTION'] ?? '',
            map['TRANSFER_TO_ROUTE_ID'] ?? '',
            map["STAFF_JOB_ROLE"] ?? '',
            map["STAFF_ID"] ?? '',
            map["STAFF_REGION"] ?? '',
            map["STAFF_REGION_ID"] ?? '',
            map["STAFF_EMPLOYEE_ID"] ?? '',
            map["STAFF_EMIRATES_ID"] ?? '',
            map["STAFF_NAME"] ?? '',
            map["STAFF_IMAGE_BASE64"] ?? '',
            map["STAFF_PHONE_NUMBER"] ?? '',
            map["STAFF_WHATSAPP_NUMBER"] ?? '',
            (map['STAFF_LATITUDE']?.toString() ?? ''),
            (map['STAFF_LONGITUDE']?.toString() ?? ''),
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"] ?? '',
            map['VACATION_STATUS'] ?? '',
            addedDate,
            vacationFrom,
            vacationTo,
            isDeactivated: isDeact,
            isSpareStaff: isSpare,
            spareStaffStatus: isSpare ? "Spare Staff" : "Not Spare Staff",
            (map['CREDIT_LIMIT'] is num
                ? (map['CREDIT_LIMIT'] as num).toDouble()
                : double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ??
                    0.0),
          ),
        );
      }
      if (selectedRegionIdForDriver.isNotEmpty &&
          selectedRegionIdForDriver != 'all') {
        searchResults = searchResults
            .where((s) => s.staffRegionId == selectedRegionIdForDriver)
            .toList();
      }
      filterDriversListForBm = searchResults;
      filterActiveDriversListForBm = searchResults;
      filterVacationDriversListForBm = searchResults;
      filterInactiveDriversListForBm = searchResults;

      isLoadingDrivers = false;
      notifyListeners();
    } catch (e) {
      isLoadingDrivers = false;
      notifyListeners();
      print("Driver Search DB error: $e");
    } finally {
      session.end();
    }
  }

  /// fetch current status..........

  String errorMessage = '';
  bool isLoadingCurrent = false;
  Map<String, int> fiveGallonData = {
    'filled': 0,
    'empty': 0,
    'damaged': 0,
    'scrapped': 0,
    'damageRemaining': 0,
  };
  Map<String, Map<String, dynamic>> petBottlesData = {};
  Map<String, Map<String, dynamic>> accessoriesData = {};
  List<ProductClass> allProducts = [];
  Map<String, Map<String, dynamic>> othersData = {};
  Map<String, Map<String, dynamic>> couponsData = {};

  List<String> regionNames = [];
  List<String> regionIds = [];
  bool isLoadingRegions = false;

  Future<void> loadAllRegions({
    String? initialRegionId,
    String? initialRegionName,
    bool fetchStock = true,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadAllRegions',
    );
    try {
      isLoadingRegions = true;
      notifyListeners();

      QuerySnapshot snapshot;
      try {
        snapshot = await db.collection('REGIONS').orderBy('REGION_NAME').get();
      } catch (_) {
        snapshot = await db.collection('REGIONS').get();
      }
      session.trackRead('REGIONS', 'query', snapshot.docs.length);

      List<String> names = [];
      List<String> ids = [];
      List<Map<String, String>> fetched = [];
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final name = (data['REGION_NAME']?.toString() ??
                data['REGION']?.toString() ??
                '')
            .trim();
        final id = (data['REGION_ID']?.toString() ?? doc.id).trim();
        if (name.isNotEmpty && id.isNotEmpty) {
          fetched.add({'name': name, 'id': id});
        }
      }

      fetched.sort((a, b) =>
          a['name']!.toLowerCase().compareTo(b['name']!.toLowerCase()));

      for (var item in fetched) {
        if (!ids.contains(item['id'])) {
          names.add(item['name']!);
          ids.add(item['id']!);
        }
      }

      regionNames = names;
      regionIds = ids;

      String initialId = initialRegionId ??
          (selectedRegionIdForSalesAndStock.isNotEmpty &&
                  selectedRegionIdForSalesAndStock != 'all'
              ? selectedRegionIdForSalesAndStock
              : '');
      String initialName = initialRegionName ??
          (selectedRegionNameForSalesAndStock.isNotEmpty &&
                  selectedRegionNameForSalesAndStock != 'All'
              ? selectedRegionNameForSalesAndStock
              : '');

      if (initialId.isEmpty && ids.isNotEmpty) {
        initialId = ids.first;
        initialName = names.isNotEmpty ? names.first : '';
      } else if (!ids.contains(initialId)) {
        int nameIdx = names.indexOf(initialName);
        if (nameIdx != -1) {
          initialId = ids[nameIdx];
        } else {
          initialId = ids.isNotEmpty ? ids.first : '';
          initialName = names.isNotEmpty ? names.first : '';
        }
      } else {
        int idx = ids.indexOf(initialId);
        if (idx != -1 && idx < names.length) {
          initialName = names[idx];
        }
      }

      selectedRegionIdForSalesAndStock = initialId;
      selectedRegionNameForSalesAndStock = initialName;
      isLoadingRegions = false;
      notifyListeners();

      if (fetchStock && initialId.isNotEmpty) {
        await fetchCurrentStockStatus(
          regionId: initialId,
          regionName: initialName,
        );
      }
    } catch (e) {
      print("Error loading regions in provider: $e");
      isLoadingRegions = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  void onSelectRegionForGM(String id, String name, {bool fetchStock = true}) {
    selectedRegionIdForSalesAndStock = id;
    selectedRegionNameForSalesAndStock = name;
    notifyListeners();

    if (fetchStock) {
      fetchCurrentStockStatus(
        regionId: id,
        regionName: name,
      );
    }
  }

  final Map<String, Map<String, dynamic>> _stockCacheByRegion = {};
  bool _isFetchingStockStatusGM = false;
  String? _inFlightStockRegionKeyGM;

  bool hasCachedStockStatus(String regionId) {
    return _stockCacheByRegion.containsKey(regionId);
  }

  final Map<String, Map<String, dynamic>> _stockStatusCache = {};

  Future<void> fetchCurrentStockStatus(
      {String? regionId, String? regionName}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCurrentStockStatus',
    );
    print(
        "Fetching current stock status for regionId: $regionId, regionName: $regionName...");
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : prefs.getString('regionId').toString();
      final cacheKey =
          regionID.isNotEmpty ? regionID : (regionName ?? 'default');

      // Instant 0ms cache hit - show cached items immediately without showing loading spinner
      if (_stockStatusCache.containsKey(cacheKey)) {
        final cached = _stockStatusCache[cacheKey]!;
        fiveGallonData['filled'] = cached['filled'] ?? 0;
        fiveGallonData['empty'] = cached['empty'] ?? 0;
        fiveGallonData['damaged'] = cached['damaged'] ?? 0;
        fiveGallonData['scrapped'] = cached['scrapped'] ?? 0;
        fiveGallonData['damageRemaining'] = cached['damageRemaining'] ?? 0;
        petBottlesData = (cached['petBottles'] as Map?)?.map((k, v) => MapEntry(k.toString(), Map<String, dynamic>.from(v as Map))) ?? {};
        accessoriesData = (cached['accessories'] as Map?)?.map((k, v) => MapEntry(k.toString(), Map<String, dynamic>.from(v as Map))) ?? {};
        othersData = (cached['others'] as Map?)?.map((k, v) => MapEntry(k.toString(), Map<String, dynamic>.from(v as Map))) ?? {};
        couponsData = (cached['coupons'] as Map?)?.map((k, v) => MapEntry(k.toString(), Map<String, dynamic>.from(v as Map))) ?? {};

        isLoadingCurrent = false;
        errorMessage = "";
        notifyListeners();
      } else {
        isLoadingCurrent = true;
        errorMessage = "";
        fiveGallonData['filled'] = 0;
        fiveGallonData['empty'] = 0;
        fiveGallonData['damaged'] = 0;
        fiveGallonData['scrapped'] = 0;
        fiveGallonData['damageRemaining'] = 0;
        petBottlesData.clear();
        accessoriesData.clear();
        othersData.clear();
        couponsData.clear();
        notifyListeners();
      }

      QuerySnapshot warehouseSnapshot = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: regionID)
          .get();
      session.trackRead('STOCKS', 'query', warehouseSnapshot.docs.length);

      if (warehouseSnapshot.docs.isEmpty &&
          regionName != null &&
          regionName.isNotEmpty) {
        final fallbacks = await Future.wait([
          db
              .collection("STOCKS")
              .where("TYPE", isEqualTo: "WAREHOUSE")
              .where("REGION", isEqualTo: regionName)
              .get(),
          db
              .collection("STOCKS")
              .where("TYPE", isEqualTo: "WAREHOUSE")
              .where("REGION_NAME", isEqualTo: regionName)
              .get(),
        ]);
        warehouseSnapshot =
            fallbacks[0].docs.isNotEmpty ? fallbacks[0] : fallbacks[1];
        session.trackRead('STOCKS', 'query', warehouseSnapshot.docs.length);
      }

      if (warehouseSnapshot.docs.isEmpty) {
        errorMessage = "Warehouse not found for your region";
        isLoadingCurrent = false;
        notifyListeners();
        return;
      }

      try {
        int totalFilled = 0;
        int totalEmpty = 0;
        List<String> warehouseIds = [];
        for (var doc in warehouseSnapshot.docs) {
          warehouseIds.add(doc.id);
          final warehouseData = doc.data() as Map<String, dynamic>;
          totalFilled +=
              (warehouseData['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0) as int;
          totalEmpty +=
              (warehouseData['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0) as int;
        }

        fiveGallonData['filled'] = totalFilled;
        fiveGallonData['empty'] = totalEmpty;

        // Run scrap, damage, and warehouse products queries in parallel!
        await Future.wait([
          fetchScrapStock(regionId: regionID, regionName: regionName),
          fetchDamageStock(regionId: regionID, regionName: regionName),
          _setupProductsSubscription(warehouseIds),
        ]);

        fiveGallonData['damageRemaining'] = (fiveGallonData['damaged'] ?? 0) -
            (fiveGallonData['scrapped'] ?? 0);

        // Save to cache for instant 0ms retrieval on next region selection
        _stockStatusCache[cacheKey] = {
          'filled': fiveGallonData['filled'],
          'empty': fiveGallonData['empty'],
          'damaged': fiveGallonData['damaged'],
          'scrapped': fiveGallonData['scrapped'],
          'damageRemaining': fiveGallonData['damageRemaining'],
          'petBottles': Map<String, Map<String, dynamic>>.from(petBottlesData),
          'accessories': Map<String, Map<String, dynamic>>.from(accessoriesData),
          'others': Map<String, Map<String, dynamic>>.from(othersData),
          'coupons': Map<String, Map<String, dynamic>>.from(couponsData),
        };

        errorMessage = "";
        isLoadingCurrent = false;
        notifyListeners();
      } catch (e) {
        print("Error processing warehouse stock data: $e");
        errorMessage = "Error processing warehouse stock data: $e";
        isLoadingCurrent = false;
        notifyListeners();
      }

      errorMessage = "";
      isLoadingCurrent = false;
      notifyListeners();
    } catch (e) {
      print("Error setting up real-time stock listener: $e");
      errorMessage = "Error setting up stock monitoring: $e";
      isLoadingCurrent = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchCurrentStockStatusGM(
      {String? regionId, String? regionName}) async {
    if (regionId != null && regionId.isNotEmpty && regionId != "all") {
      selectedRegionIdForSalesAndStock = regionId;
      if (regionName != null && regionName.isNotEmpty) {
        selectedRegionNameForSalesAndStock = regionName;
      }
      await fetchCurrentStockStatus(regionId: regionId, regionName: regionName);
      return;
    }

    final gmCacheKey = selectedRegionIdForSalesAndStock.isNotEmpty
        ? selectedRegionIdForSalesAndStock
        : "all";
    if (_isFetchingStockStatusGM && _inFlightStockRegionKeyGM == gmCacheKey) {
      return;
    }
    _isFetchingStockStatusGM = true;
    _inFlightStockRegionKeyGM = gmCacheKey;

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCurrentStockStatusGM',
    );
    print("Fetching current stock status...");
    try {
      if (regionId != null && regionId.isNotEmpty) {
        selectedRegionIdForSalesAndStock = regionId;
      }
      if (regionName != null && regionName.isNotEmpty) {
        selectedRegionNameForSalesAndStock = regionName;
      }

      if (_stockCacheByRegion.containsKey(gmCacheKey)) {
        final cached = _stockCacheByRegion[gmCacheKey]!;
        fiveGallonData['filled'] = cached['filled'] ?? 0;
        fiveGallonData['empty'] = cached['empty'] ?? 0;
        fiveGallonData['damaged'] = cached['damaged'] ?? 0;
        fiveGallonData['scrapped'] = cached['scrapped'] ?? 0;
        fiveGallonData['damageRemaining'] = cached['damageRemaining'] ?? 0;
        petBottlesData = (cached['petBottlesData'] as Map?)?.map((k, v) => MapEntry(k.toString(), Map<String, dynamic>.from(v as Map))) ?? {};
        accessoriesData = (cached['accessoriesData'] as Map?)?.map((k, v) => MapEntry(k.toString(), Map<String, dynamic>.from(v as Map))) ?? {};
        othersData = (cached['othersData'] as Map?)?.map((k, v) => MapEntry(k.toString(), Map<String, dynamic>.from(v as Map))) ?? {};
        couponsData = (cached['couponsData'] as Map?)?.map((k, v) => MapEntry(k.toString(), Map<String, dynamic>.from(v as Map))) ?? {};
        isLoadingCurrent = false;
        notifyListeners();
        return;
      }

      isLoadingCurrent = true;
      notifyListeners();

      Query warehouseQuery = db.collection("STOCKS").where("TYPE", isEqualTo: "WAREHOUSE");

      if (selectedRegionIdForSalesAndStock.isNotEmpty &&
          selectedRegionIdForSalesAndStock != "all") {
          warehouseQuery = warehouseQuery.where("REGION_ID",
          isEqualTo: selectedRegionIdForSalesAndStock);
      }

      QuerySnapshot warehouseSnapshot = await warehouseQuery.get();
      session.trackRead('STOCKS', 'query', warehouseSnapshot.docs.length);

      if (warehouseSnapshot.docs.isEmpty &&
          selectedRegionNameForSalesAndStock.isNotEmpty &&
          selectedRegionNameForSalesAndStock != "All" &&
          selectedRegionNameForSalesAndStock != "all") {
          warehouseSnapshot = await db
            .collection("STOCKS")
            .where("TYPE", isEqualTo: "WAREHOUSE")
            .where("REGION", isEqualTo: selectedRegionNameForSalesAndStock)
            .get();
          session.trackRead('STOCKS', 'query', warehouseSnapshot.docs.length);
      }
      if (warehouseSnapshot.docs.isEmpty) {
        errorMessage = "Warehouse not found";
        fiveGallonData['filled'] = 0;
        fiveGallonData['empty'] = 0;
        fiveGallonData['damaged'] = 0;
        fiveGallonData['scrapped'] = 0;
        fiveGallonData['damageRemaining'] = 0;
        petBottlesData.clear();
        accessoriesData.clear();
        othersData.clear();
        couponsData.clear();
        isLoadingCurrent = false;
        notifyListeners();
        return;
      }

      int totalFilledFiveGallon = 0;
      int totalEmptyFiveGallon = 0;

      for (var doc in warehouseSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        totalFilledFiveGallon +=
            (data['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0) as int;
        totalEmptyFiveGallon +=
            (data['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0) as int;
      }

      fiveGallonData['filled'] = totalFilledFiveGallon;
      fiveGallonData['empty'] = totalEmptyFiveGallon;

      await Future.wait([
        fetchScrapStockGM(),
        fetchDamageStockGM(),
        _setupProductsSubscriptionGM(),
      ]);

      _stockCacheByRegion[gmCacheKey] = {
        'filled': fiveGallonData['filled'] ?? 0,
        'empty': fiveGallonData['empty'] ?? 0,
        'damaged': fiveGallonData['damaged'] ?? 0,
        'scrapped': fiveGallonData['scrapped'] ?? 0,
        'damageRemaining': fiveGallonData['damageRemaining'] ?? 0,
        'petBottlesData': Map<String, Map<String, dynamic>>.from(petBottlesData),
        'accessoriesData': Map<String, Map<String, dynamic>>.from(accessoriesData),
        'othersData': Map<String, Map<String, dynamic>>.from(othersData),
        'couponsData': Map<String, Map<String, dynamic>>.from(couponsData),
      };

      errorMessage = "";
      isLoadingCurrent = false;
      notifyListeners();
    } catch (e) {
      print("Error setting up stock monitoring: $e");
      errorMessage = "Error setting up stock monitoring: $e";
      isLoadingCurrent = false;
      notifyListeners();
    } finally {
      _isFetchingStockStatusGM = false;
      _inFlightStockRegionKeyGM = null;
      session.end();
    }
  }

  Future<void> _setupProductsSubscription(dynamic warehouseIdOrIds) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_setupProductsSubscription',
    );
    List<String> warehouseIds = [];
    if (warehouseIdOrIds is List) {
      warehouseIds = warehouseIdOrIds.map((e) => e.toString()).toList();
    } else if (warehouseIdOrIds != null) {
      warehouseIds = [warehouseIdOrIds.toString()];
    }

    petBottlesData.clear();
    accessoriesData.clear();
    othersData.clear();
    couponsData.clear();

    final productQueries = warehouseIds
        .map((wId) =>
            db.collection("STOCKS").doc(wId).collection("PRODUCTS").get())
        .toList();
    final allProductsSnapshots = await Future.wait(productQueries);

    for (int i = 0; i < allProductsSnapshots.length; i++) {
      final warehouseId = warehouseIds[i];
      final productsSnapshot = allProductsSnapshots[i];
      session.trackRead('STOCKS', 'query', productsSnapshot.docs.length);

      for (var productDoc in productsSnapshot.docs) {
        Map<String, dynamic> productData =
            productDoc.data() as Map<String, dynamic>;

        String productId = (productData['PRODUCT_ID'] ?? '').toString();
        String productName =
            (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '')
                .toString();
        String productCategory = productData['PRODUCT_CATEGORY_NAME'] ?? '';
        String productImage = (productData['PRODUCT_IMAGE'] ??
                productData['PRODUCT_IMAGE_BASE64'] ??
                productData['IMAGE'] ??
                '')
            .toString();
        int stock = productData['STOCK'] ?? 0;

        String couponId = (productData['COUPON_ID'] ?? '').toString();
        String couponImage = (productData['COUPON_IMAGE'] ?? '').toString();
        String serialNumber = (productData['SERIAL_NUMBER'] ?? '').toString();
        int leafCount = productData['LEAF_COUNT'] ?? 0;
        int couponPrice = productData['COUPON_PRICE'] ?? 0;

        if (productId.isEmpty && couponId.isEmpty) continue;

        Map<String, dynamic> targetMap;
        String key = productId;

        if (productCategory == "Pet Bottles") {
          targetMap = petBottlesData;
        } else if (productCategory == "Accessories") {
          targetMap = accessoriesData;
        } else if (productCategory == "Others") {
          targetMap = othersData;
        } else if (couponId.isNotEmpty ||
            productCategory == "Coupons" ||
            productCategory == "Coupon") {
          targetMap = couponsData;
          key = couponId.isNotEmpty ? couponId : productId;
        } else {
          continue;
        }

        if (targetMap.containsKey(key)) {
          targetMap[key]['quantity'] =
              (targetMap[key]['quantity'] ?? 0) + stock;
        } else {
          Map<String, dynamic> productInfo = {
            'productId': productId,
            'productName': productName,
            'quantity': stock,
            'category': productCategory,
            'imageUrl': productImage,
            'warehouseId': warehouseId,
          };

          if (couponId.isNotEmpty) {
            productInfo['couponId'] = couponId;
            productInfo['serialNumber'] = serialNumber;
            productInfo['leafCount'] = leafCount;
            productInfo['couponPrice'] = couponPrice;
            productInfo['couponImage'] = couponImage;
          }
          targetMap[key] = productInfo;
        }
      }
    }
    print("Products Data Updated: Pet Bottles=${petBottlesData.length}, Accessories=${accessoriesData.length}, Coupons=${couponsData.length}");
    notifyListeners();
    session.end();
  }

  Future<void> _setupProductsSubscriptionGM() async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_setupProductsSubscriptionGM',
    );
    petBottlesData.clear();
    accessoriesData.clear();
    othersData.clear();
    couponsData.clear();

    Query warehouseQuery =
        db.collection("STOCKS").where("TYPE", isEqualTo: "WAREHOUSE");

    if (selectedRegionIdForSalesAndStock.isNotEmpty &&
        selectedRegionIdForSalesAndStock != "all") {
      warehouseQuery = warehouseQuery.where("REGION_ID",
          isEqualTo: selectedRegionIdForSalesAndStock);
    }

    QuerySnapshot warehousesSnapshot = await warehouseQuery.get();
    session.trackRead('STOCKS', 'query', warehousesSnapshot.docs.length);

    if (warehousesSnapshot.docs.isEmpty &&
        selectedRegionNameForSalesAndStock.isNotEmpty &&
        selectedRegionNameForSalesAndStock != "All" &&
        selectedRegionNameForSalesAndStock != "all") {
      warehousesSnapshot = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION", isEqualTo: selectedRegionNameForSalesAndStock)
          .get();
      session.trackRead('STOCKS', 'query', warehousesSnapshot.docs.length);
    }

    if (warehousesSnapshot.docs.isEmpty) {
      notifyListeners();
      return;
    }

    List<Future<QuerySnapshot>> productQueries = [];

    for (var warehouseDoc in warehousesSnapshot.docs) {
      productQueries.add(
        db
            .collection("STOCKS")
            .doc(warehouseDoc.id)
            .collection("PRODUCTS")
            .get(),
      );
      session.trackRead('STOCKS', 'query', warehousesSnapshot.docs.length);
    }

    List<QuerySnapshot> allProductsSnapshots =
        await Future.wait(productQueries);

    for (int i = 0; i < allProductsSnapshots.length; i++) {
      String warehouseId = warehousesSnapshot.docs[i].id;

      for (var productDoc in allProductsSnapshots[i].docs) {
        final productData = productDoc.data() as Map<String, dynamic>;

        String productId = (productData['PRODUCT_ID'] ?? '').toString();
        String productName =
            (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '')
                .toString();
        String productCategory = productData['PRODUCT_CATEGORY_NAME'] ?? '';
        String productImage = (productData['PRODUCT_IMAGE'] ??
                productData['PRODUCT_IMAGE_BASE64'] ??
                productData['IMAGE'] ??
                '')
            .toString();
        int stock = (productData['STOCK'] ?? 0) as int;

        String couponId = (productData['COUPON_ID'] ?? '').toString();
        String couponImage = (productData['COUPON_IMAGE'] ?? '').toString();
        String serialNumber = (productData['SERIAL_NUMBER'] ?? '').toString();
        int leafCount = productData['LEAF_COUNT'] ?? 0;
        int couponPrice = productData['COUPON_PRICE'] ?? 0;

        if (productId.isEmpty && couponId.isEmpty) continue;

        Map<String, dynamic> targetMap;
        String key = productId;

        if (productCategory == "Pet Bottles") {
          targetMap = petBottlesData;
        } else if (productCategory == "Accessories") {
          targetMap = accessoriesData;
        } else if (productCategory == "Others") {
          targetMap = othersData;
        } else if (couponId.isNotEmpty ||
            productCategory == "Coupons" ||
            productCategory == "Coupon") {
          targetMap = couponsData;
          key = couponId.isNotEmpty ? couponId : productId;
        } else {
          continue;
        }

        if (targetMap.containsKey(key)) {
          targetMap[key]['quantity'] += stock;
        } else {
          Map<String, dynamic> info = {
            'productId': productId,
            'productName': productName,
            'quantity': stock,
            'category': productCategory,
            'imageUrl': productImage,
            'warehouseId': warehouseId,
          };
          if (couponId.isNotEmpty) {
            info['couponId'] = couponId;
            info['serialNumber'] = serialNumber;
            info['leafCount'] = leafCount;
            info['couponPrice'] = couponPrice;
            info['couponImage'] = couponImage;
          }
          targetMap[key] = info;
        }
      }
    }

    print(
        "GM Products Loaded → Pet=${petBottlesData.length}, Accessories=${accessoriesData.length}, Others=${othersData.length}, Coupons=${couponsData.length}");
    notifyListeners();
    session.end();
  }

  Future<void> fetchDamageStock({String? regionId, String? regionName}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamageStock',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : prefs.getString('regionId').toString();

      QuerySnapshot damageSnapshot = await db
          .collection('MARK_DAMAGE')
          .where('REGION_ID', isEqualTo: regionID)
          .where('UNLOADED', isEqualTo: "YES")
          .get();
      session.trackRead('MARK_DAMAGE', 'query', damageSnapshot.docs.length);

      if (damageSnapshot.docs.isEmpty &&
          regionName != null &&
          regionName.isNotEmpty) {
        final fallbacks = await Future.wait([
          db
              .collection('MARK_DAMAGE')
              .where('REGION', isEqualTo: regionName)
              .where('UNLOADED', isEqualTo: "YES")
              .get(),
          db
              .collection('MARK_DAMAGE')
              .where('REGION_NAME', isEqualTo: regionName)
              .where('UNLOADED', isEqualTo: "YES")
              .get(),
        ]);
        damageSnapshot =
            fallbacks[0].docs.isNotEmpty ? fallbacks[0] : fallbacks[1];
        session.trackRead('MARK_DAMAGE', 'query', damageSnapshot.docs.length);
      }

      int totalDamagedFilled = 0;
      int totalDamagedEmpty = 0;

      for (final damageDoc in damageSnapshot.docs) {
        final damageData = damageDoc.data() as Map<String, dynamic>;

        final damagedFilledQty =
            (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedFilled += damagedFilledQty;

        final damagedEmptyQty =
            (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedEmpty += damagedEmptyQty;
      }

      fiveGallonData['damaged'] = totalDamagedFilled + totalDamagedEmpty;
      int scrapped = fiveGallonData['scrapped'] ?? 0;
      fiveGallonData['damageRemaining'] = fiveGallonData['damaged']! - scrapped;

      print("Damage Stock Updated: ${fiveGallonData['damaged']}");
      notifyListeners();
    } catch (e) {
      print("Error setting up damage stock listener: $e");
      fiveGallonData['damaged'] = 0;
      fiveGallonData['damageRemaining'] = 0;
    } finally {
      session.end();
    }
  }

  Future<void> fetchScrapStock({String? regionId, String? regionName}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchScrapStock',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : prefs.getString('regionId').toString();
      // QuerySnapshot scrapSnapshot = await db
      //     .collection('SCRAPPED_BOTTLES')
      //     .where('REGION_ID', isEqualTo: regionID)
      //     .get();
      QuerySnapshot scrapSnapshot = await db
          .collection('SCRAP_DETAILS')
          .where('REGION_ID', isEqualTo: regionID)
          .get();
      session.trackRead('SCRAPPED_BOTTLES', 'query', scrapSnapshot.docs.length);

      if (scrapSnapshot.docs.isEmpty &&
          regionName != null &&
          regionName.isNotEmpty) {
        final fallbacks = await Future.wait([
          db
              .collection('SCRAP_DETAILS')
              .where('REGION', isEqualTo: regionName)
              .get(),
          db
              .collection('SCRAP_DETAILS')
              .where('REGION_NAME', isEqualTo: regionName)
              .get(),
        ]);
        scrapSnapshot =
            fallbacks[0].docs.isNotEmpty ? fallbacks[0] : fallbacks[1];
        session.trackRead(
            'SCRAPPED_BOTTLES', 'query', scrapSnapshot.docs.length);
      }

      int totalScrapped = 0;
      for (var doc in scrapSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        // totalScrapped += (data['QUANTITY'] ?? 0) as int;
        totalScrapped += (data['SCRAPPED_COUNT'] ?? 0) as int;
      }
      fiveGallonData['scrapped'] = totalScrapped;
      int damaged = fiveGallonData['damaged'] ?? 0;
      fiveGallonData['damageRemaining'] = damaged - totalScrapped;
      notifyListeners();
    } catch (e) {
      print("Error fetching scrap stock: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchDamageStockGM() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamageStockGM',
    );
    try {
      Query damageQuery =
          db.collection('MARK_DAMAGE').where('UNLOADED', isEqualTo: "YES");

      if (selectedRegionIdForSalesAndStock.isNotEmpty &&
          selectedRegionIdForSalesAndStock != "all") {
        damageQuery = damageQuery.where("REGION_ID",
            isEqualTo: selectedRegionIdForSalesAndStock);
      }

      final aggSnapshot = await damageQuery
          .aggregate(
            sum('FILLED_FIVE_GALLON_BOTTLE'),
            sum('EMPTY_FIVE_GALLON_BOTTLE'),
          )
          .get();
      session.trackRead('MARK_DAMAGE', 'query', 1);

      final int totalDamagedFilled =
          (aggSnapshot.getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0).toInt();
      final int totalDamagedEmpty =
          (aggSnapshot.getSum('EMPTY_FIVE_GALLON_BOTTLE') ?? 0).toInt();

      fiveGallonData['damaged'] = totalDamagedFilled + totalDamagedEmpty;
      int scrapped = fiveGallonData['scrapped'] ?? 0;
      fiveGallonData['damageRemaining'] = fiveGallonData['damaged']! - scrapped;

      print("Damage Stock Updated: ${fiveGallonData['damaged']}");
      notifyListeners();
    } catch (e) {
      print("Error setting up damage stock listener: $e");
      fiveGallonData['damaged'] = 0;
      fiveGallonData['damageRemaining'] = 0;
    } finally {
      session.end();
    }
  }

  Future<void> fetchScrapStockGM() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchScrapStockGM',
    );
    try {
      Query scrapQuery = db.collection('SCRAP_DETAILS');

      if (selectedRegionIdForSalesAndStock.isNotEmpty &&
          selectedRegionIdForSalesAndStock != "all") {
        scrapQuery = scrapQuery.where("REGION_ID",
            isEqualTo: selectedRegionIdForSalesAndStock);
      }

      final aggSnapshot = await scrapQuery
          .aggregate(sum('SCRAPPED_COUNT'))
          .get();
      session.trackRead('SCRAPPED_BOTTLES', 'query', 1);

      final int totalScrapped =
          (aggSnapshot.getSum('SCRAPPED_COUNT') ?? 0).toInt();
      fiveGallonData['scrapped'] = totalScrapped;
      int damaged = fiveGallonData['damaged'] ?? 0;
      fiveGallonData['damageRemaining'] = damaged - totalScrapped;
      notifyListeners();
    } catch (e) {
      print("Error fetching scrap stock GM: $e");
    } finally {
      session.end();
    }
  }

  /// fetch current status for routes ..........

  Future<void> fetchCurrentStockStatusRoute(String routeId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCurrentStockStatusRoute',
    );
    print("Fetching current stock status...");
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId').toString();
      isLoadingCurrent = true;
      notifyListeners();
      QuerySnapshot warehouseSnapshot = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: routeId)
          .where("REGION_ID", isEqualTo: regionID)
          .get();
      session.trackRead('STOCKS', 'query', warehouseSnapshot.docs.length);

      if (warehouseSnapshot.docs.isEmpty) {
        errorMessage = "Warehouse not found for your region";
        isLoadingCurrent = false;
        notifyListeners();
        return;
      }

      try {
        String routeId = warehouseSnapshot.docs.first.id;
        Map<String, dynamic> warehouseData =
            warehouseSnapshot.docs.first.data() as Map<String, dynamic>;

        fiveGallonData['filled'] =
            warehouseData['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;
        fiveGallonData['empty'] =
            warehouseData['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;

        await fetchDamageStockRoute(routeId);
        notifyListeners();
        await _setupProductsSubscriptionRoute(routeId);
      } catch (e) {
        print("Error processing warehouse stock data: $e");
        errorMessage = "Error processing warehouse stock data: $e";
        isLoadingCurrent = false;
        notifyListeners();
      }

      errorMessage = "";
      isLoadingCurrent = false;
      notifyListeners();
    } catch (e) {
      print("Error setting up real-time stock listener: $e");
      errorMessage = "Error setting up stock monitoring: $e";
      isLoadingCurrent = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> _setupProductsSubscriptionRoute(String routeId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_setupProductsSubscriptionRoute',
    );
    QuerySnapshot productsSnapshot =
        await db.collection("STOCKS").doc(routeId).collection("PRODUCTS").get();

    session.trackRead('STOCKS', 'query', productsSnapshot.docs.length);

    petBottlesData.clear();
    accessoriesData.clear();
    othersData.clear();

    for (var productDoc in productsSnapshot.docs) {
      Map<String, dynamic> productData =
          productDoc.data() as Map<String, dynamic>;

      String productId = (productData['PRODUCT_ID'] ?? '').toString();
      String productName =
          (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '').toString();
      String productCategory = productData['PRODUCT_CATEGORY_NAME'] ?? '';
      String productImage = productData['PRODUCT_IMAGE'] ?? '';
      int stock = productData['STOCK'] ?? 0;

      Map<String, dynamic> productInfo = {
        'productId': productId,
        'productName': productName,
        'quantity': stock,
        'category': productCategory,
        'imageUrl': productImage,
      };

      if (productCategory == "Pet Bottles") {
        petBottlesData[productId] = productInfo;
      } else if (productCategory == "Accessories") {
        accessoriesData[productId] = productInfo;
      } else if (productCategory == "Others") {
        othersData[productId] = productInfo;
      }
    }

    print(
        "Products Data Updated: Pet Bottles=${petBottlesData.length}, Accessories=${accessoriesData.length}");
    notifyListeners();
    session.end();
  }

  Future<void> fetchDamageStockRoute(String routeId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamageStockRoute',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId').toString();
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot damageSnapshot = await db
          .collection('MARK_DAMAGE')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ROUTE_ID', arrayContains: routeId)
          .where('ADDED_BY_TYPE', isEqualTo: "Driver")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead('MARK_DAMAGE', 'query', damageSnapshot.docs.length);

      int totalDamagedFilled = 0;
      int totalDamagedEmpty = 0;

      for (final damageDoc in damageSnapshot.docs) {
        final damageData = damageDoc.data() as Map<String, dynamic>;

        final damagedFilledQty =
            (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedFilled += damagedFilledQty;

        final damagedEmptyQty =
            (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedEmpty += damagedEmptyQty;
      }

      fiveGallonData['damaged'] = totalDamagedFilled + totalDamagedEmpty;
      fiveGallonData['damageRemaining'] = fiveGallonData['damaged']!;

      print("Damage Stock Updated: ${fiveGallonData['damaged']}");
      notifyListeners();
    } catch (e) {
      print("Error setting up damage stock listener: $e");
      fiveGallonData['damaged'] = 0;
      fiveGallonData['damageRemaining'] = 0;
    } finally {
      session.end();
    }
  }

  /// fetch transfer  report ..........
  // Caching and pagination variables for Branch Manager inventory reports
  Map<int, List<List<String>>> inventoryPageCache = {};
  List<DocumentSnapshot> inventoryLastDocs = [];
  bool hasMoreInventoryReports = true;
  int currentPage = 1;
  int perPageLimit = 10;
  int totalPageStoremanager = 0;
  bool isLoadingInventoryReports = false;

  Map<int, List<List<String>>> routePageCache = {};
  Map<int, DocumentSnapshot> routeLastDocs = {};
  int currentPageRoute = 1;
  int totalPageRoute = 0;

  Map<int, List<List<String>>> executivePageCache = {};
  Map<int, DocumentSnapshot> executiveLastDocs = {};

  Map<int, List<List<String>>> wareHousePageCache = {};
  List<DocumentSnapshot> wareHouseLastDocs = [];
  bool hasMoreWareHouseDocs = true;
  int currentPageWareHouse = 1;
  int totalPageWareHouse = 0;
  bool isLoadingWareHouseReports = false;
  bool isWareHousePaginationReady = true;

  int currentPageStoreManager = 1;
  void setCurrentPageStoreManager(int page) {
    currentPageStoreManager = page;
    notifyListeners();
    fetchAllStoreTransferReport();
  }

  int perPageLimitAllStore = 5;
  List<List<String>> allRows = [];
  List<AllStoreDetailModel> allStoreTransferList = [];
  DocumentSnapshot? lastDocument;
  bool hasMore = true;
  bool loaderBool = false;
  DocumentSnapshot? lastInventoryReportDoc;
  List<DocumentSnapshot> inventoryInPageSnapshots = [];
  List<DocumentSnapshot> inventoryOutPageSnapshots = [];
  bool _isLoadincgStockTab = false;
  bool get isLoadingStockTab => _isLoadincgStockTab;
  List<DocumentSnapshot> pageSnapshots = [];
  List<List<String>> inventoryInRows = [];
  List<List<String>> inventoryOutRows = [];
  List<List<String>> routeRows = [];
  List<List<String>> executiveRow = [];
  List<List<String>> wareHouseRow = [];
  List<List<String>> allInventoryRowsMaster = [];
  List<List<String>> allRouteRowsMaster = [];
  List<List<String>> allExecutiveRowsMaster = [];
  List<List<String>> allWareHouseRowsMaster = [];

  void setReportRowsPerPage(int limit) {
    perPageLimit = limit;
    pageSizeRoute = limit;
    pageSizeExecutive = limit;
    itemsPerPage = limit;

    if (allInventoryRowsMaster.isNotEmpty) {
      totalPageStoremanager =
          (allInventoryRowsMaster.length / perPageLimit).ceil();
      if (totalPageStoremanager < 1) totalPageStoremanager = 1;
      currentPage = 1;
      final pagedRows = allInventoryRowsMaster.take(perPageLimit).toList();
      if (selectedFilter == 'Inventory In') {
        inventoryInRows = List.from(pagedRows);
      } else {
        inventoryOutRows = List.from(pagedRows);
      }
    }

    if (allRouteRowsMaster.isNotEmpty) {
      totalPageRoute = (allRouteRowsMaster.length / pageSizeRoute).ceil();
      if (totalPageRoute < 1) totalPageRoute = 1;
      currentPageRoute = 1;
      final pagedRows = allRouteRowsMaster.take(pageSizeRoute).toList();
      routeRows = List.from(pagedRows);
      filteredRouteRows = List.from(pagedRows);
    }

    if (allExecutiveRowsMaster.isNotEmpty) {
      totalPageExecutive =
          (allExecutiveRowsMaster.length / pageSizeExecutive).ceil();
      if (totalPageExecutive < 1) totalPageExecutive = 1;
      currentPageExecutive = 1;
      final pagedRows = allExecutiveRowsMaster.take(pageSizeExecutive).toList();
      executiveRow = List.from(pagedRows);
      filteredExecutiveRows = List.from(pagedRows);
    }

    if (allWareHouseRowsMaster.isNotEmpty) {
      totalPageWareHouse =
          (allWareHouseRowsMaster.length / itemsPerPage).ceil();
      if (totalPageWareHouse < 1) totalPageWareHouse = 1;
      currentPageWareHouse = 1;
      final pagedRows = allWareHouseRowsMaster.take(itemsPerPage).toList();
      wareHouseRow = List.from(pagedRows);
    }

    notifyListeners();
  }

  String? selectedFilterCurrentReport;
  var outputTimeFormate = DateFormat("h:mm a");
  String _selectedFilter = 'Inventory In';
  List<List<String>> filteredRouteRows = [];
  bool isLoadingRouteReports = false;
  bool hasMoreRouteDocs = true;
  DocumentSnapshot? lastRouteDoc;
  List<DocumentSnapshot> routePageSnapshots = [];
  bool isLoadingExecutiveReports = false;
  bool hasMoreExecutiveDocs = true;
  DocumentSnapshot? lastExecutiveDoc;
  List<DocumentSnapshot> executivePageSnapshots = [];
  int pageSizeExecutive = 10;
  int currentPageExecutive = 1;
  int totalPageExecutive = 1;
  bool isExecutivePaginationReady = false;
  int pageSizeRoute = 10;
  String get selectedFilter => _selectedFilter;
  List<DeliveryOrder> deliveryOrderList = [];
  DeliveryOrder? totalRow;
  DateTime? _selectedDate;
  String _selected = '';
  String warehouseDocId = "";
  Map<String, TextEditingController> moqControllers = {};
  Map<String, String> productPaths = {};
  Map<String, String> initialValues = {};
  bool isRoutePaginationReady = false;
  DateTime? get selectedDate => _selectedDate;
  String get selectedForStock => _selected;
  String get selected => _selected;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  List<String> salesExecutiveNames = [];
  String selectedExecutiveId = '';
  List<String> salesExecutiveIds = [];
  String _selectedRoute = '';
  bool _isRouteSelected = false;
  Map<String, String> _routeIdMap = {};
  String get selectedRoute => _selectedRoute;
  bool get isRouteSelected => _isRouteSelected;
  void setSelectedFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  void setSelectedRoute(
    String route,
  ) {
    _selectedRoute = route;
    _isRouteSelected = true;
    notifyListeners();
  }

  String get selectedRouteId {
    if (selectedRoute.isNotEmpty && _routeIdMap.containsKey(selectedRoute)) {
      String routeId = _routeIdMap[selectedRoute] ?? '';
      print("Selected Route: $selectedRoute, Route ID: $routeId");
      return routeId;
    }
    print("Route ID not found for: $selectedRoute");
    return '';
  }

  Future<void> getRoutes(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRoutes',
    );
    try {
      // print("Clicked getRoutes()");
      // print("REGION ID USED: $regionId");

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      // print("ROUTES QUERY DOCUMENTS COUNT: ${querySnapshot.docs.length}");

      assignedRoutes.clear();
      assignedRoutes.clear();

      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String routeName = data['ROUTE_NO']?.toString() ?? '';

        if (routeName.isNotEmpty) {
          assignedRoutes.add(routeName);
          _routeIdMap[routeName] = doc.id;
        }
      }
      //
      // print("Assigned Routes List: $assignedRoutes");

      notifyListeners();
    } catch (e) {
      print('Error fetching routes from Firebase: $e');
      assignedRoutes = ['Error loading routes'];
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> calculateTotalPages() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'calculateTotalPages',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();
    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      final countSnapshot = await db
          .collection('STOCK_TRANSFER')
          // .where('ADDED_BY_TYPE', whereIn: ["Store Manager", 'Store Operator'])
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .count()
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', 1);

      int? totalDocs = countSnapshot.count;
      totalPageStoremanager = (totalDocs! / perPageLimit).ceil();

      // print('Total documents: $totalDocs → Total pages: $totalPageStoremanager');
      notifyListeners();
    } catch (e) {
      print('Error getting document count: $e');
    } finally {
      session.end();
    }
  }

  Future<void> calculateTotalPagesInventory(
    String status, {
    int? limit,
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    final int effectiveLimit = limit ?? perPageLimit;
    if (allInventoryRowsMaster.isNotEmpty) {
      totalPageStoremanager =
          (allInventoryRowsMaster.length / effectiveLimit).ceil();
      if (totalPageStoremanager < 1) totalPageStoremanager = 1;
      notifyListeners();
    }
  }

  Future<void> calculateTotalPagesInvetry(
    String status, {
    String? regionId,
    String? productionUnitId,
    DateTime? fromDate,
    DateTime? toDate,
    String? productId,
  }) async {
    await calculateTotalPagesInventory(
      status,
      productId: productId,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  Future<void> fetchAllStoreTransferReport({
    bool isNextPage = false,
    bool isJump = false,
    DateTime? fromDate,
    DateTime? toDate,
    String? productId,
  }) async {
    if (loaderBool || !hasMore) return;

    loaderBool = true;
    int serialNumber = 1;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();
    DateTime day = DateTime.now();
    DateTime queryFromDate;
    DateTime queryToDate;

    if (fromDate != null) {
      queryFromDate = DateTime(fromDate.year, fromDate.month, fromDate.day);
    } else {
      queryFromDate = DateTime(day.year, day.month, day.day);
    }

    if (toDate != null) {
      queryToDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
    } else if (fromDate == null) {
      queryToDate = DateTime(day.year, day.month, day.day, 23, 59, 59);
    } else {
      queryToDate =
          DateTime(fromDate.year, fromDate.month, fromDate.day, 23, 59, 59);
    }

    if (productId != null && !isNextPage && !isJump) {
      allStoreTransferList.clear();
      allRows.clear();
    }

    Query query = db
        .collection('STOCK_TRANSFER')
        .where('REGION_ID', isEqualTo: staffRegionId)
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
        .orderBy('ADDED_DATE', descending: true)
        .limit(5);

    if ((isNextPage || isJump) && lastDocument != null) {
      query = query.startAfterDocument(lastDocument!);
    }

    Query inventoryQuery = db
        .collection('STOCK_TRANSFER')
        .where('REGION_ID', isEqualTo: staffRegionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
        .where('INVENTORY_STATUS',
            whereIn: ["Inventory In", 'Inventory Out', "OUT"])
        .orderBy('ADDED_DATE', descending: true)
        .limit(5);

    if ((isNextPage || isJump) && lastDocument != null) {
      inventoryQuery = inventoryQuery.startAfterDocument(lastDocument!);
    }

    try {
      final snapshot = await query.get();
      final docs = snapshot.docs;

      final inventorySnapshot = await inventoryQuery.get();
      final inventoryDocs = inventorySnapshot.docs;

      print('${docs.length} documents fetched for product filter');

      if (docs.isNotEmpty) {
        lastDocument = docs.last;
        if (isNextPage) {
          pageSnapshots.add(lastDocument!);
        }
      } else {
        hasMore = false;
      }

      String? selectedProductName;
      bool isFiveGallonBottleProduct = false;
      bool isFilledBottle = false;
      bool isEmptyBottle = false;

      if (productId != null) {
        try {
          final product = allProducts.firstWhere(
            (product) => product.productId == productId,
          );
          selectedProductName = product.productName;

          isFiveGallonBottleProduct =
              selectedProductName.toLowerCase().contains("five gallon") ||
                  selectedProductName.toLowerCase().contains("5 gallon");
          isFilledBottle = selectedProductName.toLowerCase().contains("filled");
          isEmptyBottle = selectedProductName.toLowerCase().contains("empty");
        } catch (e) {
          print('Error finding product: $e');
          selectedProductName = null;
        }
      }

      List<AllStoreDetailModel> tempTransferList = [];
      List<List<String>> tempRows = [];

      for (var element in docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

        DateTime date = dataMap['ADDED_DATE'] != null
            ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
        String transferType = dataMap['TRANSFER_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        if (emptyBottles > 0) {
          bool shouldAddEmpty = false;

          if (productId == null) {
            shouldAddEmpty = true;
          } else if (isFiveGallonBottleProduct && isEmptyBottle) {
            shouldAddEmpty = true;
          }

          if (shouldAddEmpty) {
            final modelEmpty = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              transferType,
              emptyBottles.toString(),
              '0',
              emptyBottles.toString(),
            );
            tempTransferList.add(modelEmpty);
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '${addedByType} - EMPTY BOTTLES',
              modelEmpty.inventryIn,
              modelEmpty.inventryOut,
              "0"
            ]);
          }
        }

        if (filledBottles > 0) {
          bool shouldAddFilled = false;

          if (productId == null) {
            shouldAddFilled = true;
          } else if (isFiveGallonBottleProduct && isFilledBottle) {
            shouldAddFilled = true;
          }

          if (shouldAddFilled) {
            String inventryIn = '0';
            String inventryOut = '0';

            if (transferType == 'LOADED') {
              inventryIn = filledBottles.toString();
            } else if (transferType == 'UNLOADED') {
              inventryOut = filledBottles.toString();
            }

            final modelFilled = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              transferType,
              inventryIn,
              inventryOut,
              transferType == 'UNLOADED'
                  ? filledBottles.toString()
                  : (-filledBottles).toString(),
            );
            tempTransferList.add(modelFilled);
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '${addedByType} - FILLED BOTTLES',
              modelFilled.inventryIn,
              modelFilled.inventryOut,
              "0"
            ]);
          }
        }

        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = product['productName'] ?? 'Unknown';
              String quantity = product['quantity']?.toString() ?? '0';
              String productIdFromData = product['productId'] ?? '';

              bool shouldAddOtherProduct = false;

              if (productId == null) {
                shouldAddOtherProduct = true;
              } else if (!isFiveGallonBottleProduct &&
                  productIdFromData == productId) {
                shouldAddOtherProduct = true;
              }

              if (shouldAddOtherProduct) {
                final modelOther = AllStoreDetailModel(
                  element.id,
                  date,
                  addedByType,
                  transferType,
                  quantity,
                  '0',
                  quantity,
                );

                tempTransferList.add(modelOther);
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  '${addedByType} - $productName',
                  modelOther.inventryIn,
                  modelOther.inventryOut,
                  "0"
                ]);
              }
            }
          }
        }
      }
      for (var element in inventoryDocs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

        DateTime date = dataMap['ADDED_DATE'] != null
            ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
        String inventoryStatus = dataMap['INVENTORY_STATUS'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        if (emptyBottles > 0) {
          bool shouldAddEmpty = false;

          if (productId == null) {
            shouldAddEmpty = true;
          } else if (isFiveGallonBottleProduct && isEmptyBottle) {
            shouldAddEmpty = true;
          }

          if (shouldAddEmpty) {
            String inventryIn = '0';
            String inventryOut = '0';
            if (inventoryStatus == 'Inventory In') {
              inventryIn = emptyBottles.toString();
            } else if (inventoryStatus == 'Inventory Out' ||
                inventoryStatus == 'OUT') {
              inventryOut = emptyBottles.toString();
            }

            final modelEmpty = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              inventoryStatus,
              inventryIn,
              inventryOut,
              inventoryStatus == 'Inventory In'
                  ? emptyBottles.toString()
                  : (-emptyBottles).toString(),
            );

            tempTransferList.add(modelEmpty);
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '${addedByType} - EMPTY BOTTLES (${inventoryStatus})',
              modelEmpty.inventryIn,
              modelEmpty.inventryOut,
              "0"
            ]);
          }
        }

        if (filledBottles > 0) {
          bool shouldAddFilled = false;

          if (productId == null) {
            shouldAddFilled = true;
          } else if (isFiveGallonBottleProduct && isFilledBottle) {
            shouldAddFilled = true;
          }

          if (shouldAddFilled) {
            String inventryIn = '0';
            String inventryOut = '0';
            if (inventoryStatus == 'Inventory In') {
              inventryIn = filledBottles.toString();
            } else if (inventoryStatus == 'Inventory Out' ||
                inventoryStatus == 'OUT') {
              inventryOut = filledBottles.toString();
            }

            final modelFilled = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              inventoryStatus,
              inventryIn,
              inventryOut,
              inventoryStatus == 'Inventory In'
                  ? filledBottles.toString()
                  : (-filledBottles).toString(),
            );

            tempTransferList.add(modelFilled);
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '${addedByType} - FILLED BOTTLES (${inventoryStatus})',
              modelFilled.inventryIn,
              modelFilled.inventryOut,
              "0"
            ]);
          }
        }
        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = product['productName'] ?? 'Unknown';
              String quantity = product['quantity']?.toString() ?? '0';
              String productIdFromData = product['productId'] ?? '';

              bool shouldAddOtherProduct = false;

              if (productId == null) {
                shouldAddOtherProduct = true;
              } else if (!isFiveGallonBottleProduct &&
                  productIdFromData == productId) {
                shouldAddOtherProduct = true;
              }

              if (shouldAddOtherProduct) {
                String inventryIn = '0';
                String inventryOut = '0';

                if (inventoryStatus == 'Inventory In') {
                  inventryIn = quantity;
                } else if (inventoryStatus == 'Inventory Out' ||
                    inventoryStatus == 'OUT') {
                  inventryOut = quantity;
                }

                final modelOther = AllStoreDetailModel(
                  element.id,
                  date,
                  addedByType,
                  inventoryStatus,
                  inventryIn,
                  inventryOut,
                  inventoryStatus == 'Inventory In'
                      ? quantity
                      : (-int.parse(quantity)).toString(),
                );

                tempTransferList.add(modelOther);
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  '${addedByType} - $productName (${inventoryStatus})',
                  modelOther.inventryIn,
                  modelOther.inventryOut,
                  "0"
                ]);
              }
            }
          }
        }
      }

      if (productId != null) {
        allStoreTransferList = tempTransferList;
        allRows = tempRows;
      } else {
        allStoreTransferList.addAll(tempTransferList);
        allRows.addAll(tempRows);
      }

      // print('After filter - allRows length: ${allRows.length}');
      // print('Filtered entries for product: $selectedProductName');

      notifyListeners();
    } catch (e) {
      print('Error fetching store transfers: $e');
    } finally {
      loaderBool = false;
    }
  }

  Future<List<List<String>>> getInventoryInOutReports(
    String status, {
    int? page,
    int? limit,
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
    bool isInitial = false,
    String? regionId,
  }) async {
    try {
      isLoadingInventoryReports = true;
      notifyListeners();

      if (limit != null) {
        perPageLimit = limit;
      }
      final int effectiveLimit = limit ?? perPageLimit;
      final int targetPage = page ?? 1;

      if (isInitial || allInventoryRowsMaster.isEmpty || targetPage == 1) {
        currentPage = 1;
        inventoryInRows.clear();
        inventoryOutRows.clear();
        allInventoryRowsMaster.clear();

        SharedPreferences prefs = await SharedPreferences.getInstance();
        String staffRegionId = (regionId != null && regionId.isNotEmpty)
            ? regionId
            : (prefs.getString('regionId') ??
                prefs.getString('staffRegionId') ??
                '');
        DateTime now = DateTime.now();

        DateTime queryFrom = fromDate != null
            ? DateTime(fromDate.year, fromDate.month, fromDate.day)
            : DateTime(now.year, now.month, now.day);

        DateTime queryTo = toDate != null
            ? DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59)
            : DateTime(now.year, now.month, now.day, 23, 59, 59);

        Query baseQuery = db
            .collection('STOCK_TRANSFER')
            .where('INVENTORY_STATUS', isEqualTo: status)
            .where('REGION_ID', isEqualTo: staffRegionId)
            .where('ADDED_DATE',
                isGreaterThanOrEqualTo:
                    DateFormat('yyyy-MM-dd HH:mm:ss').format(queryFrom))
            .where('ADDED_DATE',
                isLessThanOrEqualTo:
                    DateFormat('yyyy-MM-dd HH:mm:ss').format(queryTo))
            .orderBy('ADDED_DATE', descending: true);

        String? selectedProductType;
        if (productId != null && productId != 'All') {
          try {
            final product =
                allProducts.firstWhere((e) => e.productId == productId);
            String productName = product.productName.toLowerCase();

            if (productName.contains('empty') &&
                productName.contains('gallon')) {
              selectedProductType = 'EMPTY_BOTTLE';
            } else if (productName.contains('filled') &&
                productName.contains('gallon')) {
              selectedProductType = 'FILLED_BOTTLE';
            }
          } catch (_) {}
        }

        QuerySnapshot querySnapshot = await baseQuery.get();
        final docs = querySnapshot.docs;

        List<List<String>> allRows = [];
        int docIndex = 0;

        for (var doc in docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          DateTime documentDate;
          final addedDate = data['ADDED_DATE'];

          if (addedDate is Timestamp) {
            documentDate = addedDate.toDate();
          } else if (addedDate is String) {
            documentDate = DateTime.tryParse(addedDate) ?? DateTime.now();
          } else {
            continue;
          }

          String dateStr = DateFormat('dd/MM/yyyy').format(documentDate);
          String timeStr = DateFormat('hh:mm a').format(documentDate);
          String unitName = data['UNIT_NAME'] ?? '';
          String purchaseFrom = data['PURCHASE_FROM'] ?? '';
          String particulars = unitName == 'Purchase' && purchaseFrom.isNotEmpty
              ? 'Purchase - ($purchaseFrom)'
              : unitName;

          String regionName = (data['REGION'] ??
                  data['REGION_NAME'] ??
                  data['STAFF_REGION'] ??
                  data['TRANSFER_TO_REGION_NAME'] ??
                  data['REGION_ID'] ??
                  '')
              .toString()
              .trim();
          int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
          int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

          List<List<String>> tempRows = [];

          if (emptyBottles > 0 &&
              (productId == null ||
                  productId == 'All' ||
                  selectedProductType == 'EMPTY_BOTTLE')) {
            String itemCode =
                data['EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ??
                    data['emptyFiveGallonBottleItemCode']?.toString() ??
                    '';
            tempRows.add([
              dateStr,
              timeStr,
              regionName,
              particulars,
              itemCode,
              'Empty 5 Gallon Bottle',
              emptyBottles.toString(),
              '0',
              '',
            ]);
          }

          if (filledBottles > 0 &&
              (productId == null ||
                  productId == 'All' ||
                  selectedProductType == 'FILLED_BOTTLE')) {
            String itemCode =
                data['FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ??
                    data['filledFiveGallonBottleItemCode']?.toString() ??
                    '';
            tempRows.add([
              dateStr,
              timeStr,
              regionName,
              particulars,
              itemCode,
              'Filled 5 Gallon Bottle',
              filledBottles.toString(),
              '0',
              '',
            ]);
          }

          if (data['OTHER_PRODUCTS'] != null) {
            List<dynamic> products = data['OTHER_PRODUCTS'];
            for (var product in products) {
              String currentProductId = product['productId'] ?? '';
              if (productId == null ||
                  productId == 'All' ||
                  productId == currentProductId) {
                int qty = product['quantity'] ?? 0;
                if (qty > 0) {
                  String itemCode =
                      product['ITEM_CODE'] ?? product['itemCode'] ?? '';
                  tempRows.add([
                    dateStr,
                    timeStr,
                    regionName,
                    particulars,
                    itemCode,
                    product['productName'] ?? 'Unknown Product',
                    qty.toString(),
                    '0',
                    '',
                  ]);
                }
              }
            }
          }

          if (data['COUPONS'] != null) {
            List<dynamic> coupons = data['COUPONS'];
            for (var coupon in coupons) {
              String currentCouponId = (coupon['couponId'] ??
                      coupon['COUPON_ID'] ??
                      coupon['docId'] ??
                      '')
                  .toString();
              String currentCouponName =
                  (coupon['couponName'] ?? coupon['name'] ?? '').toString();
              if (productId == null ||
                  productId == 'All' ||
                  productId == currentCouponId ||
                  productId == currentCouponName) {
                int qty = coupon['quantity'] ?? 0;
                if (qty > 0) {
                  String itemCode =
                      coupon['ITEM_CODE'] ?? coupon['itemCode'] ?? '';
                  tempRows.add([
                    dateStr,
                    timeStr,
                    regionName,
                    particulars,
                    itemCode,
                    currentCouponName.isNotEmpty
                        ? currentCouponName
                        : 'Unknown Coupon',
                    qty.toString(),
                    '0',
                    '',
                  ]);
                }
              }
            }
          }

          for (var row in tempRows) {
            docIndex++;
            row[row.length - 1] = docIndex.toString();
            allRows.add(row);
          }
        }

        allInventoryRowsMaster = List.from(allRows);
        totalPageStoremanager = (allRows.length / effectiveLimit).ceil();
        if (totalPageStoremanager < 1) totalPageStoremanager = 1;
      }

      currentPage = targetPage.clamp(
          1, totalPageStoremanager > 0 ? totalPageStoremanager : 1);
      final startIndex = (currentPage - 1) * effectiveLimit;
      final pagedRows =
          allInventoryRowsMaster.skip(startIndex).take(effectiveLimit).toList();

      if (status == 'Inventory In') {
        inventoryInRows = List.from(pagedRows);
      } else {
        inventoryOutRows = List.from(pagedRows);
      }

      notifyListeners();
      return pagedRows;
    } catch (e) {
      print('ERROR in getInventoryInOutReports: $e');
      return [];
    } finally {
      isLoadingInventoryReports = false;
      notifyListeners();
    }
  }

  Future<void> goToNextPageForInventoryReports() async {
    if (currentPage < totalPageStoremanager) {
      jumpToPageForInventoryReports(currentPage + 1);
    }
  }

  Future<void> goToPreviousPageForInventoryReports() async {
    if (currentPage > 1) {
      jumpToPageForInventoryReports(currentPage - 1);
    }
  }

  Future<void> jumpToPageForInventoryReports(int targetPage,
      {int? limit}) async {
    final int effectiveLimit = limit ?? perPageLimit;
    perPageLimit = effectiveLimit;
    if (targetPage < 1 ||
        (totalPageStoremanager > 0 && targetPage > totalPageStoremanager))
      return;
    currentPage = targetPage;
    final int startIndex = (currentPage - 1) * effectiveLimit;
    final pagedRows =
        allInventoryRowsMaster.skip(startIndex).take(effectiveLimit).toList();

    if (selectedFilter == 'Inventory In') {
      inventoryInRows = List.from(pagedRows);
    } else {
      inventoryOutRows = List.from(pagedRows);
    }
    notifyListeners();
  }

  TextEditingController routeController = TextEditingController();
  List<String> assignedRoutes = [];
  Future<void> loadRoutesForRegion(String regionName) async {
    assignedRoutes = await getRouteNumbersByRegion(regionName);

    if (assignedRoutes.isEmpty) {
      assignedRoutes = ['No routes found for your region'];
    }

    notifyListeners();
  }

  Future<List<String>> getRouteNumbersByRegion(String regionName) async {
    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionName)
          .get();

      print("Found ${querySnapshot.docs.length} routes for region $regionName");

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        String routeNo = doc['ROUTE_NO'] ?? "";
        routes.add(routeNo);
      }
      return routes;
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    }
  }

  Future<void> allStoretransferWithDateFilter() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'allStoretransferWithDateFilter',
    );
    print('Fetching Store Transfer Reports...');
    allStoreTransferList.clear();
    allRows.clear();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();

    if (transferAlReporFromDate == null || transferAlReporToDate == null) {
      print('Please select both From and To dates.');
      return;
    }

    DateTime startDate = DateTime(
      transferAlReporFromDate!.year,
      transferAlReporFromDate!.month,
      transferAlReporFromDate!.day,
      0,
      0,
      0,
    );

    DateTime endDate = DateTime(
      transferAlReporToDate!.year,
      transferAlReporToDate!.month,
      transferAlReporToDate!.day,
      23,
      59,
      59,
    );

    try {
      final value = await db
          .collection('STOCK_TRANSFER')
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('ADDED_BY_TYPE', whereIn: ["Store Manager", 'Store Operator'])
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', value.docs.length);

      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          print(element.id + ' KFMLERMFR ');
          final dataMap = element.data() as Map<String, dynamic>;
          final DateTime date = dataMap['ADDED_DATE'] != null
              ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
              : DateTime.now();
          final String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
          final String transferType = dataMap['TRANSFER_TYPE'] ?? '';

          int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
          int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

          // 🟦 Entry for EMPTY bottles
          if (emptyBottles > 0) {
            final modelEmpty = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              transferType,
              emptyBottles.toString(),
              '0',
              emptyBottles.toString(),
            );
            allStoreTransferList.add(modelEmpty);
            allRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              modelEmpty.inventryIn,
              modelEmpty.inventryOut,
              modelEmpty.balance,
            ]);
          }

          // 🟩 Entry for FILLED bottles
          if (filledBottles > 0) {
            final modelFilled = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              transferType,
              '0',
              filledBottles.toString(),
              (-filledBottles).toString(),
            );
            allStoreTransferList.add(modelFilled);
            allRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              modelFilled.inventryIn,
              modelFilled.inventryOut,
              modelFilled.balance,
            ]);
          }

          // 🟨 Entry for each item in OTHER_PRODUCTS
          if (dataMap.containsKey('OTHER_PRODUCTS')) {
            final List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

            for (var product in otherProducts) {
              final String productName = product['productName'] ?? 'Unknown';
              final int quantity = product['quantity'] ?? 0;

              if (quantity > 0) {
                final productModel = AllStoreDetailModel(
                  element.id,
                  date,
                  addedByType,
                  productName,
                  quantity.toString(),
                  '0',
                  quantity.toString(),
                );
                allStoreTransferList.add(productModel);
                allRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  productName,
                  productModel.inventryIn,
                  productModel.inventryOut,
                  productModel.balance,
                ]);
              }
            }
          }
        }

        print('${allRows.length} rows fetched.');
        notifyListeners();
      } else {
        print('No store transfer records found in the selected date range.');
      }
    } catch (error) {
      print('Error fetching store transfers: $error');
    } finally {
      session.end();
    }
  }

  void applyRouteReportFiltersdeliveryOrder() {
    print(
        "Applying route filters: selectedForStock=$selectedForStock, selectedDate=$selectedDate");
    print("Before filtering: ${deliveryOrderList.length} orders");

    // Filter deliveryOrderList based on selectedForStock and selectedDate
    deliveryOrderList = deliveryOrderList.where((order) {
      bool matchesRoute =
          selectedForStock.isEmpty || order.route == selectedForStock;
      bool matchesDate = selectedDate != null
          ? order.date.year == selectedDate!.year &&
              order.date.month == selectedDate!.month &&
              order.date.day == selectedDate!.day
          : true;

      return matchesRoute && matchesDate;
    }).toList();

    print("After filtering: ${deliveryOrderList.length} orders");

    // Recalculate totalRow
    if (deliveryOrderList.isNotEmpty) {
      int totalLoadSum = 0,
          balanceSum = 0,
          damageSum = 0,
          totalSalesSum = 0,
          emptySum = 0;
      int newAgreementsSum = 0,
          extraAgreementsSum = 0,
          depositSum = 0,
          returnAgreementsSum = 0;
      int cancelAgreementsSum = 0,
          lostAgreementsSum = 0,
          missingSum = 0,
          excessSum = 0;

      for (var order in deliveryOrderList) {
        totalLoadSum += order.totalLoad;
        balanceSum += order.balance;
        damageSum += order.damage;
        totalSalesSum += order.totalSales;
        emptySum += order.empty;
        newAgreementsSum += order.newAgreements;
        extraAgreementsSum += order.extraAgreements;
        depositSum += order.deposit;
        returnAgreementsSum += order.returnAgreements;
        cancelAgreementsSum += order.cancelAgreements;
        lostAgreementsSum += order.lostAgreements;
        missingSum += order.missing;
        excessSum += order.excess;
      }

      totalRow = DeliveryOrder(
        route: 'Total',
        totalLoad: totalLoadSum,
        balance: balanceSum,
        damage: damageSum,
        totalSales: totalSalesSum,
        empty: emptySum,
        newAgreements: newAgreementsSum,
        extraAgreements: extraAgreementsSum,
        deposit: depositSum,
        returnAgreements: returnAgreementsSum,
        cancelAgreements: cancelAgreementsSum,
        lostAgreements: lostAgreementsSum,
        missing: missingSum,
        excess: excessSum,
        issuedHCDispenser: 0,
        issuedMiniDispenser: 0,
        issuedPump: 0,
        issuedCupHolder: 0,
        issuedTissue: 0,
        returnHCDispenser: 0,
        returnMiniDispenser: 0,
        returnPump: 0,
        returnCupHolder: 0,
        returnTissue: 0,
        date: selectedDate ?? DateTime.now(),
      );
    } else {
      totalRow = null;
    }

    print("Total row: ${totalRow?.toString() ?? 'null'}");
    notifyListeners();
  }

  Future<List<List<String>>> getRouteTransferReports({
    int? page,
    int? limit,
    String? productId,
    String? route,
    DateTime? fromDate,
    DateTime? toDate,
    bool isRefresh = false,
    String? regionId,
  }) async {
    try {
      isLoadingRouteReports = true;
      notifyListeners();

      if (limit != null) {
        pageSizeRoute = limit;
      }
      final int effectiveLimit = limit ?? pageSizeRoute;
      final int targetPage = page ?? 1;

      if (isRefresh || allRouteRowsMaster.isEmpty || targetPage == 1) {
        currentPageRoute = 1;
        routeRows.clear();
        filteredRouteRows.clear();
        allRouteRowsMaster.clear();

        SharedPreferences prefs = await SharedPreferences.getInstance();
        String staffRegionId = (regionId != null && regionId.isNotEmpty)
            ? regionId
            : (prefs.getString('regionId') ??
                prefs.getString('staffRegionId') ??
                '');

        final firstDate =
            "${fromDate?.year ?? DateTime.now().year}-${(fromDate?.month ?? DateTime.now().month).toString().padLeft(2, '0')}-${(fromDate?.day ?? DateTime.now().day).toString().padLeft(2, '0')} 00:00:00";

        final endDate =
            "${toDate?.year ?? DateTime.now().year}-${(toDate?.month ?? DateTime.now().month).toString().padLeft(2, '0')}-${(toDate?.day ?? DateTime.now().day).toString().padLeft(2, '0')} 23:59:59";

        Query query = FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_TO', isEqualTo: "Route")
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('REGION_ID', isEqualTo: staffRegionId)
            .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
            .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

        if (route != null && route.isNotEmpty) {
          query = query.where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: route);
        }

        query = query.orderBy('ADDED_DATE', descending: true);

        QuerySnapshot snapshot = await query.get();
        List<List<String>> allRows = [];
        int docIndex = 0;

        String? selectedProductName;
        if (productId != null && productId.isNotEmpty && productId != 'All') {
          try {
            final product =
                allProducts.firstWhere((p) => p.productId == productId);
            selectedProductName = product.productName;
          } catch (_) {}
        }

        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          DateTime addedDate;
          final rawDate = data['ADDED_DATE'];
          if (rawDate is String) {
            addedDate = DateTime.tryParse(rawDate) ?? DateTime.now();
          } else if (rawDate is Timestamp) {
            addedDate = rawDate.toDate();
          } else {
            addedDate = DateTime.now();
          }

          DateTime? approvedDate;
          if (data['APPROVED_DATE'] != null) {
            final rawApproved = data['APPROVED_DATE'];
            if (rawApproved is String) {
              approvedDate = DateTime.tryParse(rawApproved);
            } else if (rawApproved is Timestamp) {
              approvedDate = rawApproved.toDate();
            }
          }

          String formattedDate = DateFormat('dd/MM/yyyy').format(addedDate);
          String formattedTime = DateFormat('hh:mm a').format(addedDate);
          String approvedDateTimeStr = approvedDate != null
              ? DateFormat('dd/MM/yyyy hh:mm a').format(approvedDate)
              : '';
          String requestedStaffType = (data['ADDED_BY_TYPE'] != null &&
                  data['ADDED_BY_TYPE'].toString().trim().isNotEmpty)
              ? data['ADDED_BY_TYPE'].toString().trim()
              : '-';
          String requestedStaffName = (data['ADDED_BY_NAME'] != null &&
                  data['ADDED_BY_NAME'].toString().trim().isNotEmpty)
              ? data['ADDED_BY_NAME'].toString().trim()
              : '-';
          String approvedStaffName = (data['APPROVED_BY_NAME'] != null &&
                  data['APPROVED_BY_NAME'].toString().trim().isNotEmpty)
              ? data['APPROVED_BY_NAME'].toString().trim()
              : '-';

          String routeNumber = '';
          if (data['TRANSFER_TO_ROUTE_NUMBER'] != null) {
            if (data['TRANSFER_TO_ROUTE_NUMBER'] is List) {
              List routeList = data['TRANSFER_TO_ROUTE_NUMBER'];
              if (routeList.isNotEmpty) {
                routeNumber = routeList[0].toString();
              }
            } else {
              routeNumber = data['TRANSFER_TO_ROUTE_NUMBER'].toString();
            }
          }

          int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
          String transferType = data['TRANSFER_TYPE'] ?? 'LOADED';

          List<List<String>> tempRows = [];

          if ((selectedProductName == null ||
                  selectedProductName == "Filled 5 Gallon Bottle" ||
                  selectedProductName == "Filled Five Gallon Bottle") &&
              filled > 0) {
            String itemCode =
                data['FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ??
                    data['filledFiveGallonBottleItemCode']?.toString() ??
                    '';
            tempRows.add([
              formattedDate,
              formattedTime,
              requestedStaffType,
              requestedStaffName,
              approvedStaffName,
              approvedDateTimeStr,
              routeNumber,
              itemCode,
              "Filled 5 Gallon Bottle",
              transferType == 'LOADED' ? filled.toString() : '0',
              transferType == 'UNLOADED' ? filled.toString() : '0',
              "0",
              "",
            ]);
          }

          if ((selectedProductName == null ||
                  selectedProductName == "Empty 5 Gallon Bottle" ||
                  selectedProductName == "Empty Five Gallon Bottle") &&
              empty > 0) {
            String itemCode =
                data['EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ??
                    data['emptyFiveGallonBottleItemCode']?.toString() ??
                    '';
            tempRows.add([
              formattedDate,
              formattedTime,
              requestedStaffType,
              requestedStaffName,
              approvedStaffName,
              approvedDateTimeStr,
              routeNumber,
              itemCode,
              "Empty 5 Gallon Bottle",
              transferType == 'LOADED' ? empty.toString() : '0',
              transferType == 'UNLOADED' ? empty.toString() : '0',
              "0",
              "",
            ]);
          }

          List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
          for (var product in otherProducts) {
            String productID = product['productId'] ?? '';
            if (productId != null &&
                productId != 'All' &&
                productId != productID) {
              continue;
            }
            int quantity = product['quantity'] ?? 0;
            String productTransferType =
                product['transferType'] ?? transferType;
            if (quantity > 0) {
              String itemCode =
                  product['ITEM_CODE'] ?? product['itemCode'] ?? '';
              tempRows.add([
                formattedDate,
                formattedTime,
                requestedStaffType,
                requestedStaffName,
                approvedStaffName,
                approvedDateTimeStr,
                routeNumber,
                itemCode,
                product['productName'] ?? 'Unknown Product',
                productTransferType == 'LOADED' ? quantity.toString() : '0',
                productTransferType == 'UNLOADED' ? quantity.toString() : '0',
                "0",
                "",
              ]);
            }
          }

          for (var row in tempRows) {
            docIndex++;
            row[row.length - 1] = docIndex.toString();
            allRows.add(row);
          }
        }

        allRouteRowsMaster = List.from(allRows);
        totalPageRoute = (allRows.length / effectiveLimit).ceil();
        if (totalPageRoute < 1) totalPageRoute = 1;
      }

      currentPageRoute =
          targetPage.clamp(1, totalPageRoute > 0 ? totalPageRoute : 1);
      final startIndex = (currentPageRoute - 1) * effectiveLimit;
      final pagedRows =
          allRouteRowsMaster.skip(startIndex).take(effectiveLimit).toList();

      routeRows = List.from(pagedRows);
      filteredRouteRows = List.from(pagedRows);

      notifyListeners();
      return pagedRows;
    } catch (e) {
      print('Error fetching route reports: $e');
      return [];
    } finally {
      isLoadingRouteReports = false;
      notifyListeners();
    }
  }

  Future<void> jumpToRoutePage(int pageNumber, {int? limit}) async {
    final int effectiveLimit = limit ?? pageSizeRoute;
    pageSizeRoute = effectiveLimit;
    if (pageNumber < 1 || (totalPageRoute > 0 && pageNumber > totalPageRoute))
      return;
    currentPageRoute = pageNumber;
    final int startIndex = (currentPageRoute - 1) * effectiveLimit;
    final pagedRows =
        allRouteRowsMaster.skip(startIndex).take(effectiveLimit).toList();

    routeRows = List.from(pagedRows);
    filteredRouteRows = List.from(pagedRows);
    notifyListeners();
  }

  void goToNextPageForRouteReports(int page) {
    if (currentPageRoute < totalPageRoute) {
      jumpToRoutePage(currentPageRoute + 1);
    }
  }

  void goToPreviousPageForRouteReports(int page) {
    if (currentPageRoute > 1) {
      jumpToRoutePage(currentPageRoute - 1);
    }
  }

  Future<List<List<String>>> getExecutiveTransferReports({
    int? page,
    int? limit,
    String? productId,
    String? executive,
    DateTime? fromDate,
    DateTime? toDate,
    bool isInitial = false,
    String? regionId,
  }) async {
    try {
      isLoadingExecutiveReports = true;
      notifyListeners();

      if (limit != null) {
        pageSizeExecutive = limit;
      }
      final int effectiveLimit = limit ?? pageSizeExecutive;
      final int targetPage = page ?? 1;

      if (isInitial || allExecutiveRowsMaster.isEmpty || targetPage == 1) {
        currentPageExecutive = 1;
        executiveRow.clear();
        filteredExecutiveRows.clear();
        allExecutiveRowsMaster.clear();

        SharedPreferences prefs = await SharedPreferences.getInstance();
        String staffRegionId = (regionId != null && regionId.isNotEmpty)
            ? regionId
            : (prefs.getString('regionId') ??
                prefs.getString('staffRegionId') ??
                '');
        DateTime now = DateTime.now();

        DateTime queryFrom = fromDate != null
            ? DateTime(fromDate.year, fromDate.month, fromDate.day)
            : DateTime(now.year, now.month, now.day);

        DateTime queryTo = toDate != null
            ? DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59)
            : DateTime(now.year, now.month, now.day, 23, 59, 59);

        Query query = FirebaseFirestore.instance
            .collection('STOCK_TRANSFER')
            .where('TRANSFER_TO', isEqualTo: "Sales Executive")
            .where('TRANSFER_STATUS', isEqualTo: "Approved")
            .where('REGION_ID', isEqualTo: staffRegionId)
            .where('ADDED_DATE',
                isGreaterThanOrEqualTo:
                    DateFormat('yyyy-MM-dd HH:mm:ss').format(queryFrom))
            .where('ADDED_DATE',
                isLessThanOrEqualTo:
                    DateFormat('yyyy-MM-dd HH:mm:ss').format(queryTo));

        if (executive != null && executive.isNotEmpty) {
          query = query.where('APPROVED_BY_NAME', isEqualTo: executive);
        }

        query = query.orderBy('ADDED_DATE', descending: true);

        String? selectedProductType;
        if (productId != null && productId != 'All') {
          try {
            final product =
                allProducts.firstWhere((e) => e.productId == productId);
            String productName = product.productName.toLowerCase();

            if (productName.contains('empty') &&
                productName.contains('gallon')) {
              selectedProductType = 'EMPTY_BOTTLE';
            } else if (productName.contains('filled') &&
                productName.contains('gallon')) {
              selectedProductType = 'FILLED_BOTTLE';
            }
          } catch (_) {}
        }

        QuerySnapshot snapshot = await query.get();
        List<List<String>> allRows = [];
        int docIndex = 0;

        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          DateTime addedDate = DateTime.now();

          if (data['ADDED_DATE'] != null) {
            if (data['ADDED_DATE'] is String) {
              addedDate =
                  DateTime.tryParse(data['ADDED_DATE']) ?? DateTime.now();
            } else if (data['ADDED_DATE'] is Timestamp) {
              addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
            }
          }

          DateTime? approvedDate;
          if (data['APPROVED_DATE'] != null) {
            final rawApproved = data['APPROVED_DATE'];
            if (rawApproved is String) {
              approvedDate = DateTime.tryParse(rawApproved);
            } else if (rawApproved is Timestamp) {
              approvedDate = rawApproved.toDate();
            }
          }

          String formattedDate = DateFormat('dd/MM/yyyy').format(addedDate);
          String formattedTime = DateFormat('hh:mm a').format(addedDate);
          String approvedDateTimeStr = approvedDate != null
              ? DateFormat('dd/MM/yyyy hh:mm a').format(approvedDate)
              : '';
          String requestedStaffType = (data['ADDED_BY_TYPE'] != null &&
                  data['ADDED_BY_TYPE'].toString().trim().isNotEmpty)
              ? data['ADDED_BY_TYPE'].toString().trim()
              : '-';
          String requestedStaffName = (data['ADDED_BY_NAME'] != null &&
                  data['ADDED_BY_NAME'].toString().trim().isNotEmpty)
              ? data['ADDED_BY_NAME'].toString().trim()
              : '-';
          String approvedStaffName = (data['APPROVED_BY_NAME'] != null &&
                  data['APPROVED_BY_NAME'].toString().trim().isNotEmpty)
              ? data['APPROVED_BY_NAME'].toString().trim()
              : '-';
          String executiveName = data['SALES_EXECUTIVE_NAME'] ??
              data['TRANSFER_TO_STAFF_NAME'] ??
              data['EXECUTIVE_NAME'] ??
              data['APPROVED_BY_NAME'] ??
              data['STAFF_NAME'] ??
              '';
          int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
          String transferType = data['TRANSFER_TYPE'] ?? 'LOADED';

          List<List<String>> tempRows = [];

          if (filled > 0 &&
              (productId == null ||
                  productId == 'All' ||
                  selectedProductType == 'FILLED_BOTTLE')) {
            String itemCode =
                data['FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ??
                    data['filledFiveGallonBottleItemCode']?.toString() ??
                    '';
            tempRows.add([
              formattedDate,
              formattedTime,
              requestedStaffType,
              requestedStaffName,
              approvedStaffName,
              approvedDateTimeStr,
              executiveName,
              itemCode,
              "Filled 5 Gallon Bottle",
              transferType == 'LOADED' ? filled.toString() : '0',
              transferType == 'UNLOADED' ? filled.toString() : '0',
              "0",
              "",
            ]);
          }

          if (empty > 0 &&
              (productId == null ||
                  productId == 'All' ||
                  selectedProductType == 'EMPTY_BOTTLE')) {
            String itemCode =
                data['EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ??
                    data['emptyFiveGallonBottleItemCode']?.toString() ??
                    '';
            tempRows.add([
              formattedDate,
              formattedTime,
              requestedStaffType,
              requestedStaffName,
              approvedStaffName,
              approvedDateTimeStr,
              executiveName,
              itemCode,
              "Empty 5 Gallon Bottle",
              transferType == 'LOADED' ? empty.toString() : '0',
              transferType == 'UNLOADED' ? empty.toString() : '0',
              "0",
              "",
            ]);
          }

          List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
          for (var product in otherProducts) {
            String currentProductId = product['productId'] ?? '';
            if (productId == null ||
                productId == 'All' ||
                productId == currentProductId) {
              int quantity = product['quantity'] ?? 0;
              String productTransferType =
                  product['transferType'] ?? transferType;
              if (quantity > 0) {
                String itemCode =
                    product['ITEM_CODE'] ?? product['itemCode'] ?? '';
                tempRows.add([
                  formattedDate,
                  formattedTime,
                  requestedStaffType,
                  requestedStaffName,
                  approvedStaffName,
                  approvedDateTimeStr,
                  executiveName,
                  itemCode,
                  product['productName'] ?? 'Unknown Product',
                  productTransferType == 'LOADED' ? quantity.toString() : '0',
                  productTransferType == 'UNLOADED' ? quantity.toString() : '0',
                  "0",
                  "",
                ]);
              }
            }
          }

          List<dynamic> coupons = data['COUPONS'] ?? [];
          for (var coupon in coupons) {
            String currentCouponId = (coupon['couponId'] ??
                    coupon['COUPON_ID'] ??
                    coupon['docId'] ??
                    '')
                .toString();
            String currentCouponName =
                (coupon['couponName'] ?? coupon['name'] ?? '').toString();
            if (productId == null ||
                productId == 'All' ||
                productId == currentCouponId ||
                productId == currentCouponName) {
              int quantity = coupon['quantity'] ?? 0;
              String couponTransferType =
                  coupon['transferType'] ?? transferType;
              if (quantity > 0) {
                String itemCode =
                    coupon['ITEM_CODE'] ?? coupon['itemCode'] ?? '';
                tempRows.add([
                  formattedDate,
                  formattedTime,
                  requestedStaffType,
                  requestedStaffName,
                  approvedStaffName,
                  approvedDateTimeStr,
                  executiveName,
                  itemCode,
                  currentCouponName.isNotEmpty
                      ? currentCouponName
                      : 'Unknown Coupon',
                  couponTransferType == 'LOADED' ? quantity.toString() : '0',
                  couponTransferType == 'UNLOADED' ? quantity.toString() : '0',
                  "0",
                  "",
                ]);
              }
            }
          }

          for (var row in tempRows) {
            docIndex++;
            row[row.length - 1] = docIndex.toString();
            allRows.add(row);
          }
        }

        allExecutiveRowsMaster = List.from(allRows);
        totalPageExecutive = (allRows.length / effectiveLimit).ceil();
        if (totalPageExecutive < 1) totalPageExecutive = 1;
      }

      currentPageExecutive =
          targetPage.clamp(1, totalPageExecutive > 0 ? totalPageExecutive : 1);
      final startIndex = (currentPageExecutive - 1) * effectiveLimit;
      final pagedRows =
          allExecutiveRowsMaster.skip(startIndex).take(effectiveLimit).toList();

      executiveRow = List.from(pagedRows);
      filteredExecutiveRows = List.from(pagedRows);

      notifyListeners();
      return pagedRows;
    } catch (e) {
      print('Error in getExecutiveTransferReports: $e');
      return [];
    } finally {
      isLoadingExecutiveReports = false;
      notifyListeners();
    }
  }

  Future<void> jumpToExecutivePage(int pageNumber, {int? limit}) async {
    final int effectiveLimit = limit ?? pageSizeExecutive;
    pageSizeExecutive = effectiveLimit;
    if (pageNumber < 1 ||
        (totalPageExecutive > 0 && pageNumber > totalPageExecutive)) return;
    currentPageExecutive = pageNumber;
    final int startIndex = (currentPageExecutive - 1) * effectiveLimit;
    final pagedRows =
        allExecutiveRowsMaster.skip(startIndex).take(effectiveLimit).toList();

    executiveRow = List.from(pagedRows);
    filteredExecutiveRows = List.from(pagedRows);
    notifyListeners();
  }

  void goToNextPageForExecutiveReports() {
    if (currentPageExecutive < totalPageExecutive) {
      jumpToExecutivePage(currentPageExecutive + 1);
    }
  }

  void goToPreviousPageForExecutiveReports() {
    if (currentPageExecutive > 1) {
      jumpToExecutivePage(currentPageExecutive - 1);
    }
  }

  Future<List<List<String>>> getWareHouseTransferReports({
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
    String? regionName,
    String? regionId,
    int? page,
    int? limit,
    bool isInitial = false,
    bool isRefresh = false,
    bool isNextPage = false,
    bool isJump = false,
    bool isPreviousPage = false,
  }) async {
    final effectiveLimit = limit ?? itemsPerPage;
    itemsPerPage = effectiveLimit;
    final targetPage = page ?? currentPageWareHouse;

    if (!isInitial &&
        !isRefresh &&
        isJump &&
        allWareHouseRowsMaster.isNotEmpty) {
      currentPageWareHouse = targetPage;
      final startIndex = (targetPage - 1) * effectiveLimit;
      wareHouseRow =
          allWareHouseRowsMaster.skip(startIndex).take(effectiveLimit).toList();
      notifyListeners();
      return wareHouseRow;
    }

    isLoadingWareHouseReports = true;
    notifyListeners();

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String staffRegionId = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : (prefs.getString('regionId') ??
              prefs.getString('staffRegionId') ??
              '');
      String staffRegion = (regionName != null && regionName.isNotEmpty)
          ? regionName
          : (prefs.getString('region') ?? prefs.getString('staffRegion') ?? '');
      bool isFiveGallonBottleProduct = false;
      bool isFilledBottle = false;
      bool isEmptyBottle = false;

      if (productId != null) {
        String productName = '';
        try {
          final selectedProduct = allProducts.firstWhere(
            (product) => product.productId == productId,
          );
          productName = selectedProduct.productName.toLowerCase();
        } catch (e) {
          productName = '';
        }

        isFiveGallonBottleProduct = productName.contains("five gallon") ||
            productName.contains("5 gallon") ||
            productName.contains("5-gallon");

        isFilledBottle = productName.contains("filled");
        isEmptyBottle = productName.contains("empty");
      }

      DateTime day = DateTime.now();
      final effectiveFromDate = fromDate ?? fromDateCurrentReportWareHouse;
      final effectiveToDate = toDate ?? toDateCurrentReportWareHouse;

      // Firestore stores ADDED_DATE as String ('yyyy-MM-dd HH:mm:ss')
      String firstDateStr = effectiveFromDate != null
          ? DateFormat('yyyy-MM-dd 00:00:00').format(effectiveFromDate)
          : DateFormat('yyyy-MM-dd 00:00:00').format(day);

      String endDateStr = effectiveToDate != null
          ? DateFormat('yyyy-MM-dd 23:59:59').format(effectiveToDate)
          : DateFormat('yyyy-MM-dd 23:59:59').format(day);

      debugPrint(
          "   - REGION_NAME (staffRegion): $staffRegion, staffRegionId: $staffRegionId");

      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDateStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDateStr)
          .where("TYPE", isEqualTo: 'wareHouse');

      if (staffRegionId.isNotEmpty && staffRegionId != 'null') {
        query = query.where('PARTICIPANTS', arrayContains: staffRegionId);
      } else if (staffRegion.isNotEmpty) {
        query = query.where('REGION_NAME', isEqualTo: staffRegion);
      }

      QuerySnapshot stockTransferSnapshot = await query.get();

      List combinedDocs = stockTransferSnapshot.docs;
      List<List<String>> wareHouseRowList = [];
      int docIndex = 0;

      for (var doc in combinedDocs) {
        docIndex++;
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        DateTime addedDate = data['ADDED_DATE'] is Timestamp
            ? (data['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.tryParse(data['ADDED_DATE']?.toString() ??
                    DateTime.now().toString()) ??
                DateTime.now();

        if (effectiveFromDate != null) {
          DateTime startDate = DateTime(effectiveFromDate.year,
              effectiveFromDate.month, effectiveFromDate.day, 0, 0, 0);
          if (addedDate.isBefore(startDate)) {
            continue;
          }
        }

        if (effectiveToDate != null) {
          DateTime endDate = DateTime(effectiveToDate.year,
              effectiveToDate.month, effectiveToDate.day, 23, 59, 59);
          if (addedDate.isAfter(endDate)) {
            continue;
          }
        }

        DateTime? approvedDate;
        if (data['APPROVED_DATE'] != null) {
          final rawApproved = data['APPROVED_DATE'];
          if (rawApproved is String) {
            approvedDate = DateTime.tryParse(rawApproved);
          } else if (rawApproved is Timestamp) {
            approvedDate = rawApproved.toDate();
          }
        }

        String transferTo = data['TRANSFER_TO'] ?? '';
        final timeFormatter = DateFormat('hh:mm a');
        String formattedDate = DateFormat('dd/MM/yyyy').format(addedDate);
        String formattedTime = timeFormatter.format(addedDate);
        String approvedDateTimeStr = approvedDate != null
            ? DateFormat('dd/MM/yyyy hh:mm a').format(approvedDate)
            : '';

        int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

        if (productId == null || isFiveGallonBottleProduct) {
          if (loadedFiveGallonBottle > 0) {
            if ((!isFilledBottle && !isEmptyBottle) || isFilledBottle) {
              String itemCode =
                  data['FILLED_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ??
                      data['filledFiveGallonBottleItemCode']?.toString() ??
                      '';
              wareHouseRowList.add([
                formattedDate,
                formattedTime,
                approvedDateTimeStr,
                transferTo,
                itemCode,
                "Filled 5 Gallon Bottle",
                loadedFiveGallonBottle.toString(),
                '0',
                '0',
                docIndex.toString()
              ]);
            }
          }

          if (emptyFiveGallonBottle > 0) {
            if ((!isFilledBottle && !isEmptyBottle) || isEmptyBottle) {
              String itemCode =
                  data['EMPTY_FIVE_GALLON_BOTTLE_ITEM_CODE']?.toString() ??
                      data['emptyFiveGallonBottleItemCode']?.toString() ??
                      '';
              wareHouseRowList.add([
                formattedDate,
                formattedTime,
                approvedDateTimeStr,
                transferTo,
                itemCode,
                "Empty 5 Gallon Bottle",
                emptyFiveGallonBottle.toString(),
                '0',
                '0',
                docIndex.toString()
              ]);
            }
          }
        }

        if (!isFiveGallonBottleProduct || productId == null) {
          List otherProducts = data['OTHER_PRODUCTS'] ?? [];
          for (var product in otherProducts) {
            String productID = product['productId'] ?? '';

            if (productId != null &&
                !isFiveGallonBottleProduct &&
                productId != productID) {
              continue;
            }

            int quantity = product['quantity'] ?? 0;
            String transferType = product['transferType'] ?? '';
            String productName = product['productName'] ?? '';

            if (quantity > 0) {
              String itemCode =
                  product['ITEM_CODE'] ?? product['itemCode'] ?? '';
              wareHouseRowList.add([
                formattedDate,
                formattedTime,
                approvedDateTimeStr,
                transferTo,
                itemCode,
                productName,
                transferType == 'LOADED' ? quantity.toString() : '0',
                transferType == 'UNLOADED' ? quantity.toString() : '0',
                "0",
                docIndex.toString()
              ]);
            }
          }

          List coupons = data['COUPONS'] ?? [];
          for (var coupon in coupons) {
            String couponName =
                coupon['couponName'] ?? coupon['name'] ?? 'Unknown Coupon';
            String itemCode = coupon['ITEM_CODE'] ?? coupon['itemCode'] ?? '';
            int quantity = coupon['quantity'] ?? 0;
            String transferType = coupon['transferType'] ?? 'LOADED';
            if (productId != null &&
                productId != 'All' &&
                productId != couponName) {
              continue;
            }
            if (quantity > 0) {
              wareHouseRowList.add([
                formattedDate,
                formattedTime,
                approvedDateTimeStr,
                transferTo,
                itemCode,
                couponName,
                transferType == 'LOADED' ? quantity.toString() : '0',
                transferType == 'UNLOADED' ? quantity.toString() : '0',
                "0",
                docIndex.toString()
              ]);
            }
          }
        }
      }

      allWareHouseRowsMaster = wareHouseRowList;
      totalPageWareHouse =
          (allWareHouseRowsMaster.length / effectiveLimit).ceil();
      if (totalPageWareHouse < 1) totalPageWareHouse = 1;
      currentPageWareHouse = targetPage.clamp(1, totalPageWareHouse);
      isWareHousePaginationReady = true;

      final startIndex = (currentPageWareHouse - 1) * effectiveLimit;
      this.wareHouseRow =
          allWareHouseRowsMaster.skip(startIndex).take(effectiveLimit).toList();

      notifyListeners();
      return this.wareHouseRow;
    } catch (e) {
      print('Error fetching warehouse reports: $e');
      return [];
    } finally {
      isLoadingWareHouseReports = false;
      notifyListeners();
    }
  }

  void jumpToWareHousePage(int page, {int? limit}) {
    final effectiveLimit = limit ?? itemsPerPage;
    itemsPerPage = effectiveLimit;
    if (page >= 1 && (totalPageWareHouse == 0 || page <= totalPageWareHouse)) {
      currentPageWareHouse = page;
      if (allWareHouseRowsMaster.isNotEmpty) {
        final startIndex = (page - 1) * effectiveLimit;
        wareHouseRow = allWareHouseRowsMaster
            .skip(startIndex)
            .take(effectiveLimit)
            .toList();
        notifyListeners();
      } else {
        getWareHouseTransferReports(
          page: page,
          limit: effectiveLimit,
          isJump: true,
          productId: selectedWarehouseProduct,
          fromDate: fromDateCurrentReportWareHouse,
          toDate: toDateCurrentReportWareHouse,
        );
      }
    }
  }

  void setCurrentPageWareHouse(int page) {
    jumpToWareHousePage(page);
  }

  void applyAllFilters() {
    String currentFilter = selectedFilter;
    DateTime? fromDateFilter = fromDate;
    DateTime? toDateFilter = toDate;

    if (currentFilter == 'Inventory In') {
      String? productIdFilter = selectedProductInventoryIn;
      DateTime? fromDateFilter = fromDateCurrentReportInventoryIn;
      DateTime? toDateFilter = toDateCurrentReportInventoryIn;
      getInventoryInOutReports('Inventory In',
          page: 1,
          isInitial: true,
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'Inventory Out') {
      String? productIdFilter = selectedProductInventoryOut;
      DateTime? fromDateFilter = fromDateCurrentReportInventoryOut;
      DateTime? toDateFilter = toDateCurrentReportInventoryOut;

      getInventoryInOutReports('OUT',
          page: 1,
          isInitial: true,
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'Route') {
      String? productIdFilter = selectedRouteProduct;
      getRouteTransferReports(
          page: 1,
          isRefresh: true,
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'SalesExecutive') {
      String? productIdFilter = selectedSalesExecutiveProduct;
      getExecutiveTransferReports(
          page: 1,
          isInitial: true,
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'Warehouse') {
      String? productIdFilter = selectedWarehouseProduct;
      DateTime? fromDateFilter = fromDateCurrentReportWareHouse;
      DateTime? toDateFilter = toDateCurrentReportWareHouse;
      getWareHouseTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'All') {
      getInventoryInOutReports('Inventory In',
          page: 1,
          isInitial: true,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
      getInventoryInOutReports('OUT',
          page: 1,
          isInitial: true,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
  }

  void applyRouteReportFilters() async {
    print("Starting route report filtering process...");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();

    List<List<String>> filteredRows = List.from(routeRows);
    int originalCount = filteredRows.length;
    if (selectedRouteForCurrentReport != null &&
        selectedRouteForCurrentReport!.isNotEmpty) {
      for (int i = 0; i < filteredRows.length && i < 3; i++) {
        // print("Row $i: ${filteredRows[i]}");
      }

      filteredRows = filteredRows.where((row) {
        if (row.length > 2) {
          String routeInRow = row[2].toString().toLowerCase();
          String selectedRoute = selectedRouteForCurrentReport!.toLowerCase();

          bool matches = routeInRow.contains(selectedRoute);
          return matches;
        }
        return false;
      }).toList();

      // print("DEBUG: After route filtering: ${filteredRows.length} rows");
    }

    if (fromDateCurrentReportRoute != null &&
        toDateCurrentReportRoute != null) {}

    if (selectedRouteProduct != null && selectedRouteProduct!.isNotEmpty) {
      String productId = selectedRouteProduct!;

      print("DEBUG: Applying product filter for ID: $productId");
      String? productName;
      for (var product in allProducts) {
        if (product.productId == productId) {
          productName = product.productName;
          break;
        }
      }

      if (productName != null) {
        // print("DEBUG: Product name found: $productName");

        bool isFiveGallonBottleProduct =
            productName.toLowerCase().contains("five gallon") ||
                productName.toLowerCase().contains("5 gallon");
        bool isFilledBottle = productName.toLowerCase().contains("filled");
        bool isEmptyBottle = productName.toLowerCase().contains("empty");

        // print("DEBUG: isFiveGallon: $isFiveGallonBottleProduct, isFilledBottle: $isFilledBottle, isEmptyBottle: $isEmptyBottle");

        if (isFiveGallonBottleProduct) {
          // Five gallon bottle filtering
          filteredRows = filteredRows.where((row) {
            if (row.length > 3) {
              String productNameInRow = row[3].toLowerCase();

              if (isFilledBottle) {
                return productNameInRow.contains('filled') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              } else if (isEmptyBottle) {
                return productNameInRow.contains('empty') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              }
            }
            return false;
          }).toList();
        } else {
          filteredRows = filteredRows.where((row) {
            if (row.length > 3) {
              String productNameInRow = row[3];
              return productNameInRow.toLowerCase() ==
                  productName!.toLowerCase();
            }
            return false;
          }).toList();
        }

        // print("DEBUG: After product filtering: ${filteredRows.length} rows");
      }
    }

    this.filteredRouteRows = filteredRows;
    notifyListeners();
  }
  // date picker .................

  DateTime? fromDateCurrentReportInventoryIn;
  DateTime? fromDateCurrentReportInventoryOut;
  DateTime? toDateCurrentReportInventoryIn;
  DateTime? toDateCurrentReportInventoryOut;
  DateTime? fromDateExecutiveReport;
  DateTime? toDateExecutiveReport;
  DateTime? fromDateCurrentReportWareHouse;
  DateTime? fromDateCurrentReportRoute;
  DateTime? toDateCurrentReportWareHouse;
  DateTime? toDateCurrentReportRoute;
  DateTime? transferAlReporFromDate;
  DateTime? transferAlReporToDate;

  // route....
  void setFromDateCurrentReportRoute(DateTime date) {
    fromDateCurrentReportRoute = date;
    notifyListeners();
  }

  void setToDateCurrentReportRoute(DateTime date) {
    toDateCurrentReportRoute = date;
    notifyListeners();
  }

  void setAllTransferFromDate(DateTime date) {
    transferAlReporFromDate = date;
    notifyListeners();
  }

  void setAllTransferToDate(DateTime date) {
    transferAlReporToDate = date;
    if (transferAlReporFromDate != null && transferAlReporToDate != null) {
      print(' printsssss here ');
      allStoretransferWithDateFilter();
    }
    notifyListeners();
  }

// ware house ..
  void setFromDateCurrentReportWareHouse(DateTime date) {
    fromDateCurrentReportWareHouse = date;
    notifyListeners();
  }

  void setToDateCurrentReportWareHouse(DateTime date) {
    toDateCurrentReportWareHouse = date;
    notifyListeners();
  }

  // executive ....

  void setFromDateExecutiveReport(DateTime date) {
    fromDateExecutiveReport = date;
    notifyListeners();
  }

  void setToDateExecutiveReport(DateTime date) {
    toDateExecutiveReport = date;
    notifyListeners();
  }

  void setFromDateCurrentReport(DateTime date) {
    fromDateCurrentReportInventoryIn = date;
    notifyListeners();
  }

// in out...
  void setFromDateCurrentReportInventoryOut(DateTime date) {
    fromDateCurrentReportInventoryOut = date;
    notifyListeners();
  }

  void setToDateCurrentReportInventoryOut(DateTime date) {
    toDateCurrentReportInventoryOut = date;
    notifyListeners();
  }

  void setToDateCurrentReportInventoryIn(DateTime date) {
    toDateCurrentReportInventoryIn = date;
    notifyListeners();
  }

  void clearDateFiltersCurrentReportInventoryOut() {
    fromDateCurrentReportInventoryOut = null;
    toDateCurrentReportInventoryOut = null;
    notifyListeners();
  }

  void clearDateFiltersCurrentReportRoute() {
    fromDateCurrentReportRoute = null;
    toDateCurrentReportRoute = null;
    notifyListeners();
  }

  void clearDateFiltersCurrentReportWareHouse() {
    fromDateCurrentReportWareHouse = null;
    toDateCurrentReportWareHouse = null;
    notifyListeners();
  }

  void clearAllTransferDateFilters() {
    transferAlReporFromDate = null;
    transferAlReporToDate = null;
    notifyListeners();
  }

  void clearDateFiltersExecutiveReport() {
    fromDateExecutiveReport = null;
    toDateExecutiveReport = null;
    notifyListeners();
  }

  void clearDateBm() {
    fromDateExecutiveReport = null;
    toDateExecutiveReport = null;
    fromDateCurrentReportRoute = null;
    toDateCurrentReportRoute = null;
    notifyListeners();
  }

  void clearDateFiltersCurrentReportInventoryIn() {
    fromDateCurrentReportInventoryIn = null;
    toDateCurrentReportInventoryIn = null;
    notifyListeners();
  }

  void setSelectedFilterCurrentReport(String filter) {
    if (selectedFilterCurrentReport != filter) {
      selectedFilterCurrentReport = filter;

      clearDateFiltersCurrentReportInventoryIn();
    }
    notifyListeners();
  }

// filltter ...............

  // drop down Route ....
  String? selectedRouteForCurrentReport;

  void setSelectedRouteForCurrentReport(String route) {
    selectedRouteForCurrentReport = route;
    applyRouteReportFilters();
    notifyListeners();
  }

  void clearRouteSelection() {
    selectedRouteForCurrentReport = null;
    notifyListeners();
  }

  // for report product dropdown .........
  List<List<String>> filteredExecutiveRows = [];

  String? selectedExecutiveForCurrentReport;

  void setSelectedForCurrentExecutiveReport(String executive) {
    selectedExecutiveForCurrentReport = executive;
    notifyListeners();
  }

  // Inventory In
  String? selectedProductInventoryIn;

  void setSelectedProductInventoryIn(String productId) {
    selectedProductInventoryIn = productId;
    notifyListeners();
  }

  // Inventory Out
  String? selectedProductInventoryOut;

  void setSelectedProductInventoryOut(String productId) {
    selectedProductInventoryOut = productId;
    notifyListeners();
  }

  String? selectedRouteProduct;

  void setSelectedRouteProduct(String productId) {
    selectedRouteProduct = productId;
    notifyListeners();
  }

  // Sales Executive
  String? selectedSalesExecutiveProduct;

  void setSelectedSalesExecutiveProduct(String productId) {
    selectedSalesExecutiveProduct = productId;
    notifyListeners();
  }

  // Warehouse
  String? selectedWarehouseProduct;

  void setSelectedWarehouseProduct(String productId) {
    selectedWarehouseProduct = productId;
    notifyListeners();
  }

  String? selectedProductAllTransfer;

  void setSelectedAllTransfer(String productId) {
    selectedProductAllTransfer = productId;
    notifyListeners();
  }

  void clearDropdownSelection() {
    selectedProductInventoryIn = null;
    selectedProductInventoryOut = null;
    selectedRouteProduct = null;
    selectedSalesExecutiveProduct = null;
    selectedWarehouseProduct = null;
    selectedProductAllTransfer = null;
    notifyListeners();
  }

  void selectType(String value) {
    _selected = value;
    selectedRouteForCurrentReport = value;
    _isRouteSelected = true;
    _selectedRoute = value;
    notifyListeners();
  }

  void setTotalPageWareHouse(int total) {
    totalPageWareHouse = total;
    notifyListeners();
  }

  void goToNextPageForWareHouseReports({int? limit}) {
    if (currentPageWareHouse < totalPageWareHouse) {
      jumpToWareHousePage(currentPageWareHouse + 1, limit: limit);
    }
  }

  void goToPreviousPageForWareHouseReports({int? limit}) {
    if (currentPageWareHouse > 1) {
      jumpToWareHousePage(currentPageWareHouse - 1, limit: limit);
    }
  }

  int itemsPerPage = 20;
  Future<void> calculateTotalPagesWareHouseReports({
    String? regionName,
    String? regionId,
    int? limit,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    final effectiveLimit = limit ?? itemsPerPage;
    itemsPerPage = effectiveLimit;

    if (allWareHouseRowsMaster.isNotEmpty) {
      totalPageWareHouse =
          (allWareHouseRowsMaster.length / effectiveLimit).ceil();
      if (totalPageWareHouse < 1) totalPageWareHouse = 1;
      isWareHousePaginationReady = true;
      notifyListeners();
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'calculateTotalPagesWareHouseReports',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String staffRegionId = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : (prefs.getString('regionId') ??
              prefs.getString('staffRegionId') ??
              '');
      String staffRegion = (regionName != null && regionName.isNotEmpty)
          ? regionName
          : (prefs.getString('region') ?? prefs.getString('staffRegion') ?? '');

      final effectiveFromDate = fromDate ?? fromDateCurrentReportWareHouse;
      final effectiveToDate = toDate ?? toDateCurrentReportWareHouse;

      DateTime day = DateTime.now();
      String firstDateStr = effectiveFromDate != null
          ? DateFormat('yyyy-MM-dd 00:00:00').format(effectiveFromDate)
          : DateFormat('yyyy-MM-dd 00:00:00').format(day);

      String endDateStr = effectiveToDate != null
          ? DateFormat('yyyy-MM-dd 23:59:59').format(effectiveToDate)
          : DateFormat('yyyy-MM-dd 23:59:59').format(day);

      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDateStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDateStr)
          .where("TYPE", isEqualTo: 'wareHouse');

      if (staffRegionId.isNotEmpty && staffRegionId != 'null') {
        query = query.where('PARTICIPANTS', arrayContains: staffRegionId);
      } else if (staffRegion.isNotEmpty) {
        query = query.where('REGION_NAME', isEqualTo: staffRegion);
      }

      AggregateQuerySnapshot countSnapshot = await query.count().get();
      session.trackRead('STOCK_TRANSFER', 'query', 1);
      int? totalDocs = countSnapshot.count;

      totalPageWareHouse = (totalDocs! / effectiveLimit).ceil();
      if (totalPageWareHouse < 1) totalPageWareHouse = 1;
      isWareHousePaginationReady = true;
      print(
          '🏷️ Total warehouse docs: $totalDocs → Pages: $totalPageWareHouse');

      notifyListeners();
    } catch (e) {
      print('❌ Error counting warehouse reports:... $e');
    } finally {
      session.end();
    }
  }

  Future<void> goToPreviousPage() async {
    if (currentPage > 1) {
      currentPage--;
      lastDocument = currentPage == 1 ? null : pageSnapshots[currentPage - 2];
      switch (selectedFilter) {
        case 'All':
          fetchAllStoreTransferReport(isNextPage: true);
          break;
      }

      notifyListeners();
    }
  }

  Future<void> goToNextPage() async {
    print('$selectedFilter KFJERKFERF');

    if (currentPage < totalPageStoremanager) {
      currentPage++;

      switch (selectedFilter) {
        case 'All':
          await fetchAllStoreTransferReport(isNextPage: true);
          break;
      }

      notifyListeners();
    }
  }

  void jumpToPage(int page) {
    if (page >= 1 && page <= totalPageStoremanager) {
      currentPage = page;
      lastDocument = page == 1 ? null : pageSnapshots[page - 2];
      switch (selectedFilter) {
        case 'All':
          fetchAllStoreTransferReport(isNextPage: true);
          break;
      }
      notifyListeners();
    }
  }

  Future<void> calculateTotalPagesRouteReports({
    DateTime? fromDate,
    DateTime? toDate,
    String? route,
    String? productId,
    int? limit,
    String? regionId,
  }) async {
    final effectiveLimit = limit ?? pageSizeRoute;
    pageSizeRoute = effectiveLimit;

    if (allRouteRowsMaster.isNotEmpty) {
      totalPageRoute = (allRouteRowsMaster.length / effectiveLimit).ceil();
      if (totalPageRoute < 1) totalPageRoute = 1;
      isRoutePaginationReady = true;
      notifyListeners();
      return;
    }

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String staffRegionId = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : (prefs.getString('regionId') ??
              prefs.getString('staffRegionId') ??
              '');

      final firstDate =
          "${fromDate?.year}-${fromDate?.month.toString().padLeft(2, '0')}-${fromDate?.day.toString().padLeft(2, '0')} 00:00:00";

      final endDate =
          "${toDate?.year}-${toDate?.month.toString().padLeft(2, '0')}-${toDate?.day.toString().padLeft(2, '0')} 23:59:59";

      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('TRANSFER_TO', isEqualTo: 'Route');

      if (fromDate != null) {
        query = query.where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate);
      }
      if (toDate != null) {
        query = query.where('ADDED_DATE', isLessThanOrEqualTo: endDate);
      }
      if (route != null && route.isNotEmpty) {
        query = query.where('TRANSFER_TO_ROUTE_NUMBER', isEqualTo: route);
      }

      QuerySnapshot snapshot = await query.get();

      String? selectedProductName;
      String? selectedProductType;

      if (productId != null && productId != 'All') {
        try {
          final product =
              allProducts.firstWhere((e) => e.productId == productId);
          selectedProductName = product.productName;

          if (selectedProductName.toLowerCase().contains('empty') &&
              selectedProductName.toLowerCase().contains('gallon')) {
            selectedProductType = 'EMPTY_BOTTLE';
          } else if (selectedProductName.toLowerCase().contains('filled') &&
              selectedProductName.toLowerCase().contains('gallon')) {
            selectedProductType = 'FILLED_BOTTLE';
          }
        } catch (_) {}
      }

      int validDocs = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        bool hasVisibleData = false;

        int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        if (empty > 0) {
          if (productId == null ||
              productId == 'All' ||
              selectedProductType == 'EMPTY_BOTTLE') {
            hasVisibleData = true;
          }
        }

        if (filled > 0) {
          if (productId == null ||
              productId == 'All' ||
              selectedProductType == 'FILLED_BOTTLE') {
            hasVisibleData = true;
          }
        }

        List products = data['OTHER_PRODUCTS'] ?? [];
        for (var product in products) {
          String currentProductId = product['productId'] ?? '';
          if (productId == null ||
              productId == 'All' ||
              productId == currentProductId) {
            hasVisibleData = true;
            break;
          }
        }

        if (hasVisibleData) {
          validDocs++;
        }
      }

      totalPageRoute = (validDocs / effectiveLimit).ceil();
      if (totalPageRoute < 1) totalPageRoute = 1;
      isRoutePaginationReady = true;

      print('Total Route Transfer docs: $validDocs → Pages: $totalPageRoute');
      notifyListeners();
    } catch (e, stack) {
      print(' Error counting Route Transfer Reports: $e');
      print(stack);
      isRoutePaginationReady = true;
      notifyListeners();
    }
  }

  Future<void> calculateTotalPagesExecutiveReports({
    String? productId,
    String? executive,
    DateTime? fromDate,
    DateTime? toDate,
    int? limit,
    String? regionId,
  }) async {
    final effectiveLimit = limit ?? pageSizeExecutive;
    pageSizeExecutive = effectiveLimit;

    if (allExecutiveRowsMaster.isNotEmpty) {
      totalPageExecutive =
          (allExecutiveRowsMaster.length / effectiveLimit).ceil();
      if (totalPageExecutive < 1) totalPageExecutive = 1;
      isExecutivePaginationReady = true;
      notifyListeners();
      return;
    }

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String staffRegionId = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : (prefs.getString('regionId') ??
              prefs.getString('staffRegionId') ??
              '');
      DateTime now = DateTime.now();

      DateTime queryFrom = fromDate != null
          ? DateTime(fromDate.year, fromDate.month, fromDate.day)
          : DateTime(now.year, now.month, now.day);

      DateTime queryTo = toDate != null
          ? DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59)
          : DateTime(now.year, now.month, now.day, 23, 59, 59);

      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO', isEqualTo: 'Sales Executive')
          .where('TRANSFER_STATUS', isEqualTo: 'Approved')
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('ADDED_DATE',
              isGreaterThanOrEqualTo:
                  DateFormat('yyyy-MM-dd HH:mm:ss').format(queryFrom))
          .where('ADDED_DATE',
              isLessThanOrEqualTo:
                  DateFormat('yyyy-MM-dd HH:mm:ss').format(queryTo));

      if (executive != null && executive.isNotEmpty) {
        query = query.where('APPROVED_BY_NAME', isEqualTo: executive);
      }

      QuerySnapshot snapshot = await query.get();

      String? selectedProductName;
      String? selectedProductType;

      if (productId != null && productId != 'All') {
        try {
          final product =
              allProducts.firstWhere((e) => e.productId == productId);
          selectedProductName = product.productName;

          if (selectedProductName.toLowerCase().contains('empty') &&
              selectedProductName.toLowerCase().contains('gallon')) {
            selectedProductType = 'EMPTY_BOTTLE';
          } else if (selectedProductName.toLowerCase().contains('filled') &&
              selectedProductName.toLowerCase().contains('gallon')) {
            selectedProductType = 'FILLED_BOTTLE';
          }
        } catch (_) {}
      }

      int validDocs = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        bool hasMatchingData = false;

        int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

        if (filled > 0) {
          if (productId == null ||
              productId == 'All' ||
              selectedProductType == 'FILLED_BOTTLE') {
            hasMatchingData = true;
          }
        }

        if (empty > 0) {
          if (productId == null ||
              productId == 'All' ||
              selectedProductType == 'EMPTY_BOTTLE') {
            hasMatchingData = true;
          }
        }

        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          String currentProductId = product['productId'] ?? '';
          if (productId == null ||
              productId == 'All' ||
              productId == currentProductId) {
            hasMatchingData = true;
            break;
          }
        }

        if (hasMatchingData) {
          validDocs++;
        }
      }

      totalPageExecutive = (validDocs / effectiveLimit).ceil();
      if (totalPageExecutive < 1) totalPageExecutive = 1;
      isExecutivePaginationReady = true;

      print('Executive Valid Docs: $validDocs, Pages: $totalPageExecutive');
      notifyListeners();
    } catch (e, stack) {
      print('Error calculateTotalPagesExecutiveReports: $e');
      isExecutivePaginationReady = true;
      notifyListeners();
    }
  }

  void applyExecutiveReportFilters() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();

    List<List<String>> filteredRows = List.from(executiveRow);
    int originalCount = filteredRows.length;

    if (selectedExecutiveForCurrentReport != null &&
        selectedExecutiveForCurrentReport!.isNotEmpty) {
      filteredRows = filteredRows.where((row) {
        if (row.length > 2) {
          String executiveInRow = row[2].toString().toLowerCase();
          String selectedExecutive =
              selectedExecutiveForCurrentReport!.toLowerCase();
          bool matches = executiveInRow.contains(selectedExecutive);
          return matches;
        }
        return false;
      }).toList();
    }
    if (fromDateExecutiveReport != null && toDateExecutiveReport != null) {
      final fromDate = DateTime(fromDateExecutiveReport!.year,
          fromDateExecutiveReport!.month, fromDateExecutiveReport!.day);

      final toDate = DateTime(toDateExecutiveReport!.year,
          toDateExecutiveReport!.month, toDateExecutiveReport!.day, 23, 59, 59);

      filteredRows = filteredRows.where((row) {
        if (row.isEmpty || row[0].isEmpty) return false;

        try {
          final dateParts = row[0].split('/');
          if (dateParts.length == 3) {
            final year = int.tryParse(dateParts[0]);
            final month = int.tryParse(dateParts[1]);
            final day = int.tryParse(dateParts[2]);

            if (year != null && month != null && day != null) {
              final rowDate = DateTime(year, month, day);

              bool isInRange = (rowDate.isAtSameMomentAs(fromDate) ||
                      rowDate.isAfter(fromDate)) &&
                  (rowDate.isAtSameMomentAs(toDate) ||
                      rowDate.isBefore(toDate));
              return isInRange;
            }
          }
        } catch (e) {
          print("Error parsing date: $e for row: ${row[0]}");
        }
        return false;
      }).toList();
    }
    if (selectedSalesExecutiveProduct != null &&
        selectedSalesExecutiveProduct!.isNotEmpty) {
      String productId = selectedSalesExecutiveProduct!;

      String? productName;
      for (var product in allProducts) {
        if (product.productId == productId) {
          productName = product.productName;
          break;
        }
      }

      if (productName != null) {
        bool isFiveGallonBottleProduct =
            productName.toLowerCase().contains("five gallon") ||
                productName.toLowerCase().contains("5 gallon") ||
                productName.toLowerCase().contains("5-gallon");
        bool isFilledBottle = productName.toLowerCase().contains("filled");
        bool isEmptyBottle = productName.toLowerCase().contains("empty");
        if (isFiveGallonBottleProduct) {
          filteredRows = filteredRows.where((row) {
            if (row.length > 3) {
              String productNameInRow = row[3].toLowerCase();

              if (isFilledBottle) {
                return productNameInRow.contains('filled') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              } else if (isEmptyBottle) {
                return productNameInRow.contains('empty') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              }
            }
            return false;
          }).toList();
        } else {
          filteredRows = filteredRows.where((row) {
            if (row.length > 3) {
              String productNameInRow = row[3];
              return productNameInRow.toLowerCase() ==
                  productName!.toLowerCase();
            }
            return false;
          }).toList();
        }
      }
    }

    this.filteredExecutiveRows = filteredRows;
    notifyListeners();
  }

  Future<void> fetchSalesExecutives({String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesExecutives',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String staffRegionId = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : prefs.getString('regionId').toString();
      _isLoading = true;
      notifyListeners();

      salesExecutiveNames.clear();
      salesExecutiveIds.clear();

      var snapshot = await FirebaseFirestore.instance
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION_ID", isEqualTo: staffRegionId)
          .get();
      session.trackRead('STAFF_DETAILS', 'query', snapshot.docs.length);

      print("Query returned ${snapshot.docs.length} documents");

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();

          if (data["STAFF_JOB_ROLE"]?.toString() == "Sales Executive") {
            String staffName = data["STAFF_NAME"]?.toString() ?? '';
            String staffId = doc.id;
            if (staffName.isNotEmpty) {
              salesExecutiveNames.add(staffName);
              salesExecutiveIds.add(staffId);
              // print("Added executive: $staffName");
            }
          }
        }
      }

      // print("Final sales executives list: $salesExecutiveNames");
    } catch (e) {
      print("Error fetching sales executives: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchAllStoreTransferReportByProduct(
      String productId, String productName) async {
    print(
        'Fetching All Store Transfer Report for product: $productName (ID: $productId)');

    allStoreTransferList.clear();
    allRows.clear();

    await fetchAllStoreTransferReport(
      productId: productId,
      isNextPage: false,
      isJump: false,
    );
  }

  Future<void> routeWiseFilterStoreTrasnferData(String RoutID) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'routeWiseFilterStoreTrasnferData',
    );
    print('Fetching Store Transfer Reports...');
    allStoreTransferList.clear();
    allRows.clear();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();

    print(staffRegionId.toString() + ' JKFERKFERF ');

    db
        .collection('STOCK_TRANSFER')
        .where('REGION_ID', isEqualTo: staffRegionId)
        .where('ROUTE_NUMBER', isEqualTo: RoutID)
        .orderBy('ADDED_DATE', descending: true)
        .limit(20)
        .get()
        .then((value) {
      session.trackRead('STOCK_TRANSFER', 'query', value.docs.length);
      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

          String noOfItemsIn = '0';
          String noOfItemsOut = '0';

          final inventoryStatus =
              dataMap['INVENTORY_STATUS']?.toString().toUpperCase() ?? '';
          if (inventoryStatus == 'INVENTORY IN') {
            noOfItemsIn =
                dataMap['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0';
          } else if (inventoryStatus == 'OUT') {
            noOfItemsOut =
                dataMap['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0';
          }

          final int inCount = int.tryParse(noOfItemsIn) ?? 0;
          final int outCount = int.tryParse(noOfItemsOut) ?? 0;
          String balance = '0';
          if (inCount > 0 && outCount > 0) {
            balance = (inCount - outCount).toString();
          }

          allStoreTransferList.add(
            AllStoreDetailModel(
                element.id,
                dataMap['ADDED_DATE'] != null
                    ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
                    : DateTime.now(),
                dataMap['ADDED_BY_TYPE'] ?? '',
                dataMap['TRANSFER_TYPE'] ?? '',
                noOfItemsIn,
                noOfItemsOut,
                '0'
                // balance,
                ),
          );

          print('Loaded Store Transfer Entry: ${allStoreTransferList.length}');
        }
        for (var item in allStoreTransferList) {
          allRows.add([
            '${item.date.day.toString().padLeft(2, '0')}/${item.date.month.toString().padLeft(2, '0')}/${item.date.year}',
            outputTimeFormate.format(item.date).toString(),
            item.particulars,
            item.inventryIn,
            item.inventryOut,
            '0', // item.balance,
          ]);
        }

        print(allRows.length.toString() + ' MFKRFRKFMRKFRKN ');

        notifyListeners();
      } else {
        print('No store transfer records found.');
      }
    }).catchError((error) {
      print('Error fetching store transfers: $error');
    });
    session.end();
  }

  Future<void> getAllProductsForCurrentReport(
      {String? regionId, String? regionName}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllProductsForCurrentReport',
    );
    try {
      allProducts.clear();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String staffRegionId = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : (prefs.getString('regionId') ??
              prefs.getString('staffRegionId') ??
              '');
      String staffRegion = (regionName != null && regionName.isNotEmpty)
          ? regionName
          : (prefs.getString('region') ?? prefs.getString('staffRegion') ?? '');

      var productData =
          await FirebaseFirestore.instance.collection("PRODUCTS").get();
      session.trackRead('PRODUCTS', 'query', productData.docs.length);

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();
          String productName =
              (productMap['PRODUCT_NAME'] ?? productMap['NAME'] ?? '')
                  .toString();
          String categoryName = (productMap['PRODUCT_CATEGORY_NAME'] ??
                  productMap['PRODUCT_CATEGORY'] ??
                  '')
              .toString();

          bool isFiveGallon =
              productName.toLowerCase().contains('five gallon') ||
                  productName.toLowerCase().contains('5 gallon') ||
                  categoryName.toLowerCase().contains('five gallon');

          // Parse regional prices
          Map<String, RegionPrice> regionalPrices = {};
          var priceMapRaw =
              productMap['PRODUCT_PRICE'] ?? productMap['REGIONAL_PRICES'];
          if (priceMapRaw is Map) {
            for (var entry in priceMapRaw.entries) {
              if (entry.value is Map) {
                var v = entry.value as Map;
                regionalPrices[entry.key.toString()] = RegionPrice(
                  price: (v['PRICE'] ?? v['price'] ?? 0.0) is num
                      ? (v['PRICE'] ?? v['price']).toDouble()
                      : double.tryParse(
                              (v['PRICE'] ?? v['price'])?.toString() ?? '0') ??
                          0.0,
                  offerPrice: (v['OFFER_PRICE'] ?? v['offerPrice'] ?? 0.0)
                          is num
                      ? (v['OFFER_PRICE'] ?? v['offerPrice']).toDouble()
                      : double.tryParse((v['OFFER_PRICE'] ?? v['offerPrice'])
                                  ?.toString() ??
                              '0') ??
                          0.0,
                  offPrice: (v['OFF_PRICE'] ?? v['offPrice'] ?? 0.0) is num
                      ? (v['OFF_PRICE'] ?? v['offPrice']).toDouble()
                      : double.tryParse(
                              (v['OFF_PRICE'] ?? v['offPrice'])?.toString() ??
                                  '0') ??
                          0.0,
                );
              }
            }
          }

          // Filter by region for BM
          if (staffRegion.isNotEmpty || staffRegionId.isNotEmpty) {
            // Check direct doc-level region if present
            String docRegion =
                (productMap['REGION'] ?? productMap['REGION_NAME'] ?? '')
                    .toString()
                    .trim();
            String docRegionId =
                (productMap['REGION_ID'] ?? '').toString().trim();
            if (docRegionId.isNotEmpty &&
                staffRegionId.isNotEmpty &&
                docRegionId != staffRegionId) {
              continue;
            }
            if (docRegion.isNotEmpty &&
                staffRegion.isNotEmpty &&
                docRegion.toLowerCase() != staffRegion.toLowerCase()) {
              continue;
            }

            // Check regional prices map
            if (priceMapRaw is Map && priceMapRaw.isNotEmpty) {
              dynamic matchedRegionPriceData;
              for (var entry in priceMapRaw.entries) {
                final k = entry.key.toString().trim().toLowerCase();
                if ((staffRegion.isNotEmpty &&
                        k == staffRegion.trim().toLowerCase()) ||
                    (staffRegionId.isNotEmpty &&
                        k == staffRegionId.trim().toLowerCase())) {
                  matchedRegionPriceData = entry.value;
                  break;
                }
              }

              if (!isFiveGallon && matchedRegionPriceData == null) {
                continue;
              }

              if (matchedRegionPriceData != null &&
                  matchedRegionPriceData is Map) {
                num? p = num.tryParse((matchedRegionPriceData['PRICE'] ??
                            matchedRegionPriceData['price'])
                        ?.toString() ??
                    '');
                num? op = num.tryParse((matchedRegionPriceData['OFFER_PRICE'] ??
                            matchedRegionPriceData['offerPrice'])
                        ?.toString() ??
                    '');
                num? offp = num.tryParse((matchedRegionPriceData['OFF_PRICE'] ??
                            matchedRegionPriceData['offPrice'])
                        ?.toString() ??
                    '');
                var dep = matchedRegionPriceData['DEPOSIT_PRICES'];
                bool hasValidPrice = (p != null && p > 0) ||
                    (op != null && op > 0) ||
                    (offp != null && offp > 0) ||
                    (dep is List && dep.isNotEmpty);

                bool hasPriceInOtherRegions = false;
                for (var v in priceMapRaw.values) {
                  if (v is Map) {
                    num? oPrice = num.tryParse(
                        (v['PRICE'] ?? v['price'])?.toString() ?? '');
                    if (oPrice != null && oPrice > 0) {
                      hasPriceInOtherRegions = true;
                      break;
                    }
                  }
                }

                if (!isFiveGallon && !hasValidPrice && hasPriceInOtherRegions) {
                  continue;
                }
              }
            }
          }

          ProductClass product = ProductClass(
            productMap['PRODUCT_ID'] ?? '',
            productMap["DOC_ID"] ?? "",
            productMap['PRODUCT_NAME'] ?? '',
            productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            productMap['PRODUCT_CATEGORY_ID'] ?? '',
            productMap['PRODUCT_IMAGE'] ?? '',
            productMap['PRODUCT_DESCRIPTION'] ?? '',
            productMap['ADDED_BY'] ?? '',
            productMap['ADDED_BY_NAME'] ?? '',
            productMap['ADDED_TIME'] != null
                ? (productMap['ADDED_TIME'] as Timestamp).toDate()
                : DateTime.now(),
            regionalPrices,
            productMap['ITEM_CODE'] ?? productMap['itemCode'] ?? '',
          );

          allProducts.add(product);
        }
      }

      // Fetch coupons and add them to the product list filtered by auth region
      Query couponQuery = FirebaseFirestore.instance.collection("COUPONS");
      if (staffRegionId.isNotEmpty) {
        couponQuery = couponQuery.where('REGION_ID', isEqualTo: staffRegionId);
      }
      var couponData = await couponQuery.get();
      session.trackRead('COUPONS', 'query', couponData.docs.length);
      if (couponData.docs.isNotEmpty) {
        for (var doc in couponData.docs) {
          Map<String, dynamic> couponMap = doc.data() as Map<String, dynamic>;
          String couponName = (couponMap['COUPON_NAME'] ??
                  couponMap['NAME'] ??
                  couponMap['DESCRIPTION'] ??
                  '')
              .toString()
              .trim();
          String couponId =
              (couponMap['COUPON_ID'] ?? doc.id).toString().trim();
          String couponRegion =
              (couponMap['REGION'] ?? couponMap['REGION_NAME'] ?? '')
                  .toString()
                  .trim();
          String couponRegionId =
              (couponMap['REGION_ID'] ?? '').toString().trim();

          if (staffRegionId.isNotEmpty &&
              couponRegionId.isNotEmpty &&
              couponRegionId != staffRegionId) {
            continue;
          }
          if (staffRegion.isNotEmpty &&
              couponRegion.isNotEmpty &&
              couponRegion.toLowerCase() != staffRegion.toLowerCase()) {
            continue;
          }

          if (couponName.isNotEmpty) {
            bool exists = allProducts.any((p) => p.productId == couponId);
            if (!exists) {
              String effectiveRegion =
                  couponRegion.isNotEmpty ? couponRegion : staffRegion;
              String effectiveRegionId =
                  couponRegionId.isNotEmpty ? couponRegionId : staffRegionId;

              Map<String, RegionPrice> couponRegionalPrices = {};
              if (effectiveRegion.isNotEmpty) {
                couponRegionalPrices[effectiveRegion] = RegionPrice(
                  price: (couponMap['COUPON_PRICE'] ?? 0).toDouble(),
                  offerPrice: 0,
                  offPrice: 0,
                );
              }
              ProductClass couponProduct = ProductClass(
                couponId.isNotEmpty ? couponId : couponName,
                doc.id,
                couponName,
                'Coupons',
                'Coupons',
                couponMap['COUPON_IMAGE'] ?? '',
                couponMap['DESCRIPTION'] ?? '',
                effectiveRegionId,
                effectiveRegion,
                DateTime.now(),
                couponRegionalPrices,
                couponMap['ITEM_CODE'] ?? couponMap['itemCode'] ?? '',
              );
              allProducts.add(couponProduct);
            }
          }
        }
      }

      notifyListeners();
    } catch (error) {
      print("Error fetching products: $error");
    } finally {
      session.end();
    }
  }

  /// fetch storeOperators........
  List<StaffDetailsClass> storeOperators = [];
  List<StaffDetailsClass> filteredOperators = [];
  Future<void> fetchStoreOperators() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchStoreOperators',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffRegionId = prefs.getString('regionId');
      notifyListeners();

      final querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Store Operator')
          .where('STAFF_REGION_ID', isEqualTo: staffRegionId)
          .get();
      session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

      storeOperators = querySnapshot.docs.map((doc) {
        final data = doc.data();
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy')
                .format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }

        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }

        return StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          doc.id,
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER']?.toString() ?? '',
          data['STAFF_WHATSAPP_NUMBER']?.toString() ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          List<String>.from(data['STAFF_ROUTE'] ?? []),
          List<String>.from(data['STAFF_ROUTE_ID'] ?? []),
          data['ACTIVE_CUSTOMER']?.toString() ?? '',
          data['VACATION_STATUS'] ?? '',
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] ?? false,
          data['CREDIT_LIMIT'] ?? 0,
        );
      }).toList();
      filteredOperators = List.from(storeOperators);
    } catch (e) {
      print('Error getting store operators: $e');
      storeOperators = [];
    } finally {
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchStoreOperatorsGM() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchStoreOperatorsGM',
    );
    try {
      // SharedPreferences prefs = await SharedPreferences.getInstance();
      // String? staffRegionId = prefs.getString('regionId');
      notifyListeners();

      final querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Store Operator')
          // .where('STAFF_REGION_ID', isEqualTo: staffRegionId)
          .get();
      session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

      storeOperators = querySnapshot.docs.map((doc) {
        final data = doc.data();
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy')
                .format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }

        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }

        return StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          doc.id,
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER']?.toString() ?? '',
          data['STAFF_WHATSAPP_NUMBER']?.toString() ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          List<String>.from(data['STAFF_ROUTE'] ?? []),
          List<String>.from(data['STAFF_ROUTE_ID'] ?? []),
          data['ACTIVE_CUSTOMER']?.toString() ?? '',
          data['VACATION_STATUS'] ?? '',
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] ?? false,
          data['CREDIT_LIMIT'] ?? 0,
        );
      }).toList();
      filteredOperators = List.from(storeOperators);
    } catch (e) {
      print('Error getting store operators: $e');
      storeOperators = [];
    } finally {
      notifyListeners();
      session.end();
    }
  }

  TextEditingController searchControllerBm = TextEditingController();
  void filterStoreOperators(String query) {
    if (query.isEmpty) {
      filteredOperators = List.from(storeOperators);
    } else {
      filteredOperators = storeOperators.where((operator) {
        final name = operator.staffName.toLowerCase();
        final empId = operator.staffEmployeeId.toLowerCase();
        final search = query.toLowerCase();
        return name.contains(search) || empId.contains(search);
      }).toList();
    }
    notifyListeners();
  }

  void clearSearch() {
    searchControllerBm.clear();
    filteredOperators = List.from(storeOperators);
    notifyListeners();
  }

  /// fetch routes ............

  DocumentSnapshot? _lastRouteDocRoute;
  bool hasMoreRoutes = true;
  bool isLoadingMoreRoutes = false;
  int routesLimit = 8;

  DocumentSnapshot? _lastExecutiveDoc;
  bool hasMoreExecutives = true;
  bool isLoadingMoreExecutives = false;
  int executivesLimit = 8;

  String selectedRegionIdForRouteExec = "all";
  String selectedRegionNameForRouteExec = "all";

  void selectRegionForRouteExec(String regionName, String regionId) {
    selectedRegionNameForRouteExec = regionName;
    selectedRegionIdForRouteExec = regionId;
    notifyListeners();

    if (regionId.isNotEmpty && regionId != "all") {
      fetchDailyClosingCounts(regionId: regionId);
    } else {
      dailyClosingSubscription?.cancel();
      routePendingCount.clear();
      routeClosedCount.clear();
      executivePendingCount.clear();
      executiveClosedCount.clear();
    }

    if (selectedRouteTabIndex == 0) {
      fetchRoutesGM();
    } else {
      fetchExecutivesGM();
    }
  }

  Map<String, int> routePendingCount = {};
  Map<String, int> routeClosedCount = {};
  Map<String, int> executivePendingCount = {};
  Map<String, int> executiveClosedCount = {};
  StreamSubscription? dailyClosingSubscription;

  Future<void> fetchDailyClosingCounts({
    required String regionId,
  }) async {
    dailyClosingSubscription?.cancel();
    print("🚀 Fetching daily closing counts for region: $regionId");
    final now = DateTime.now();
    final startTimestamp =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 00:00:00";
    final endTimestamp =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} 23:59:59";

    dailyClosingSubscription = db
        .collection('DAILY_CLOSING')
        .where('ADDED_BY_REGION_ID', isEqualTo: regionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
        .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp)
        .snapshots()
        .listen((snapshot) {
      routePendingCount.clear();
      routeClosedCount.clear();
      executivePendingCount.clear();
      executiveClosedCount.clear();

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        String status = (data['STATUS'] ?? "").toString().trim();
        String routeId = (data['ADDED_ROUTE_NUMBER'] ?? "UNKNOWN").toString();
        String? executiveId = data['ADDED_EXECUTIVE_ID'];

        String normalizedStatus = status.toLowerCase();
        bool isPending = normalizedStatus.contains("pending");
        bool isClosed = normalizedStatus.contains("clos");

        if (isPending) {
          routePendingCount[routeId] = (routePendingCount[routeId] ?? 0) + 1;
        } else if (isClosed) {
          routeClosedCount[routeId] = (routeClosedCount[routeId] ?? 0) + 1;
        }

        if (executiveId != null && executiveId.toString().isNotEmpty) {
          if (isPending) {
            executivePendingCount[executiveId] =
                (executivePendingCount[executiveId] ?? 0) + 1;
          } else if (isClosed) {
            executiveClosedCount[executiveId] =
                (executiveClosedCount[executiveId] ?? 0) + 1;
          }
        }
      }

      print("✅ BM Route Pending: $routePendingCount");
      print("✅ BM Route Closed: $routeClosedCount");
      print("✅ BM Executive Pending: $executivePendingCount");
      print("✅ BM Executive Closed: $executiveClosedCount");

      notifyListeners();
    }, onError: (e) {
      print("❌ Error fetching daily closing counts for BM: $e");
    });
  }

  int get totalRoutes => routeListBm.length;
  bool isLoadingRoutes = false;
  int get closedRoutesCount {
    int count = 0;
    for (var route in routeListBm) {
      int pCount = routePendingCount[route.routeNo] ?? 0;
      int cCount = routeClosedCount[route.routeNo] ?? 0;
      if (pCount == 0 && cCount > 0) {
        count++;
      }
    }
    return count;
  }

  int get pendingRoutesCount {
    int count = 0;
    for (var route in routeListBm) {
      int pCount = routePendingCount[route.routeNo] ?? 0;
      if (pCount > 0) {
        count++;
      }
    }
    return count;
  }

  List<RouteClassBm> routeListBm = [];
  Future<void> fetchRoutesBm({String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesBm',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : prefs.getString('regionId').toString();
      isLoadingRoutes = true;
      selectedRouteFilter = 'ALL';
      notifyListeners();

      fetchDailyClosingCounts(regionId: regionID);

      QuerySnapshot querySnapshot = await db
          .collection('ROUTES')
          .where("REGION_ID", isEqualTo: regionID)
          .get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      routeListBm.clear();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        RouteClassBm route = RouteClassBm.fromJson(data);
        routeListBm.add(route);
        filteredRoutes = List.from(routeListBm);
      }
      print('Total routes fetched: ${routeListBm.length}');
      isLoadingRoutes = false;
      notifyListeners();
    } catch (e) {
      notifyListeners();
      print('Error fetching routes: $e');
    } finally {
      session.end();
    }
  }

  Future<void> fetchRoutesGM({bool isLoadMore = false}) async {
    if (isLoadMore && (!hasMoreRoutes || _lastRouteDocRoute == null)) {
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesGM',
    );
    try {
      if (isLoadMore) {
        isLoadingMoreRoutes = true;
      } else {
        _lastRouteDocRoute = null;
        hasMoreRoutes = true;
        isLoadingRoutes = true;
        routeListBm.clear();
        filteredRoutes.clear();
        selectedRouteFilter = 'ALL';
      }
      notifyListeners();

      Query query = db.collection('ROUTES');

      if (selectedRegionIdForRouteExec.isNotEmpty &&
          selectedRegionIdForRouteExec != "all") {
        query =
            query.where("REGION_ID", isEqualTo: selectedRegionIdForRouteExec);
      }

      query = query.limit(routesLimit);

      if (isLoadMore && _lastRouteDocRoute != null) {
        query = query.startAfterDocument(_lastRouteDocRoute!);
      }

      QuerySnapshot querySnapshot = await query.get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        _lastRouteDocRoute = querySnapshot.docs.last;

        if (querySnapshot.docs.length < routesLimit) {
          hasMoreRoutes = false;
        }

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          RouteClassBm route = RouteClassBm.fromJson(data);
          routeListBm.add(route);
        }
        applyRouteFilterAndSearch();
      } else {
        hasMoreRoutes = false;
      }
      print('Total routes fetched: ${routeListBm.length}');

      isLoadingRoutes = false;
      isLoadingMoreRoutes = false;
      notifyListeners();
    } catch (e) {
      isLoadingRoutes = false;
      isLoadingMoreRoutes = false;
      notifyListeners();
      print('Error fetching routes: $e');
    } finally {
      session.end();
    }
  }

  TextEditingController searchControllerRoute = TextEditingController();
  List<RouteClassBm> filteredRoutes = [];

  String selectedRouteFilter = 'ALL';
  String selectedExecutiveFilter = 'ALL';

  void setRouteFilter(String filter) {
    selectedRouteFilter = filter;
    applyRouteFilterAndSearch();
  }

  void setExecutiveFilter(String filter) {
    selectedExecutiveFilter = filter;
    applyExecutiveFilterAndSearch();
  }

  void filterRoutes(String query) {
    applyRouteFilterAndSearch();
  }

  void clearRouteSearch() {
    searchControllerRoute.clear();
    applyRouteFilterAndSearch();
  }

  void filterExecutives(String query) {
    applyExecutiveFilterAndSearch();
  }

  void clearExecutiveSearch() {
    searchControllerExecutive.clear();
    applyExecutiveFilterAndSearch();
  }

  void applyRouteFilterAndSearch() {
    String query = searchControllerRoute.text.trim().toLowerCase();
    List<RouteClassBm> baseList = routeListBm;

    if (selectedRouteFilter == 'CLOSED') {
      baseList = routeListBm.where((route) {
        int pCount = routePendingCount[route.routeNo] ?? 0;
        int cCount = routeClosedCount[route.routeNo] ?? 0;
        return pCount == 0 && cCount > 0;
      }).toList();
    } else if (selectedRouteFilter == 'PENDING') {
      baseList = routeListBm.where((route) {
        int pCount = routePendingCount[route.routeNo] ?? 0;
        return pCount > 0;
      }).toList();
    }

    if (query.isEmpty) {
      filteredRoutes = baseList;
    } else {
      filteredRoutes = baseList
          .where(
              (route) => route.routeNo.toString().toLowerCase().contains(query))
          .toList();
    }
    notifyListeners();
  }

  void applyExecutiveFilterAndSearch() {
    String query = searchControllerExecutive.text.trim().toLowerCase();
    List<ExecutiveClassBm> baseList = executiveListBm;

    if (selectedExecutiveFilter == 'CLOSED') {
      baseList = executiveListBm.where((exec) {
        int pCount = executivePendingCount[exec.staffId] ?? 0;
        int cCount = executiveClosedCount[exec.staffId] ?? 0;
        return pCount == 0 && cCount > 0;
      }).toList();
    } else if (selectedExecutiveFilter == 'PENDING') {
      baseList = executiveListBm.where((exec) {
        int pCount = executivePendingCount[exec.staffId] ?? 0;
        return pCount > 0;
      }).toList();
    }

    if (query.isEmpty) {
      filteredExecutives = baseList;
    } else {
      filteredExecutives = baseList.where((executive) {
        return executive.staffName.toLowerCase().contains(query) ||
            executive.staffPhoneNumber.contains(query);
      }).toList();
    }
    notifyListeners();
  }

  /// fetch Executiove.....

  int get totalExecutives => executiveListBm.length;
  bool isLoadingExecutives = false;
  int get closedExecutivesCount {
    int count = 0;
    for (var exec in executiveListBm) {
      int pCount = executivePendingCount[exec.staffId] ?? 0;
      int cCount = executiveClosedCount[exec.staffId] ?? 0;
      if (pCount == 0 && cCount > 0) {
        count++;
      }
    }
    return count;
  }

  int get pendingExecutivesCount {
    int count = 0;
    for (var exec in executiveListBm) {
      int pCount = executivePendingCount[exec.staffId] ?? 0;
      if (pCount > 0) {
        count++;
      }
    }
    return count;
  }

  List<ExecutiveClassBm> executiveListBm = [];
  List<ExecutiveClassBm> filteredExecutives = [];
  Future<void> fetchExecutivesBm({String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExecutivesBm',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : prefs.getString('regionId').toString();

      isLoadingExecutives = true;
      selectedExecutiveFilter = 'ALL';
      notifyListeners();

      fetchDailyClosingCounts(regionId: regionID);

      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where("STAFF_REGION_ID", isEqualTo: regionID)
          .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive")
          .get();
      session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

      executiveListBm.clear();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        ExecutiveClassBm executive = ExecutiveClassBm.fromJson(data);
        executiveListBm.add(executive);
      }

      filteredExecutives = List.from(executiveListBm);

      print('Total executives fetched: ${executiveListBm.length}');

      isLoadingExecutives = false;
      notifyListeners();
    } catch (e) {
      isLoadingExecutives = false;
      notifyListeners();
      print('Error fetching executives: $e');
    } finally {
      session.end();
    }
  }

  Future<void> fetchExecutivesGM({bool isLoadMore = false}) async {
    if (isLoadMore && (!hasMoreExecutives || _lastExecutiveDoc == null)) {
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExecutivesGM',
    );
    try {
      if (isLoadMore) {
        isLoadingMoreExecutives = true;
      } else {
        _lastExecutiveDoc = null;
        hasMoreExecutives = true;
        isLoadingExecutives = true;
        executiveListBm.clear();
        filteredExecutives.clear();
        selectedExecutiveFilter = 'ALL';
      }
      notifyListeners();

      Query query = db.collection('STAFF_DETAILS');

      if (selectedRegionIdForRouteExec.isNotEmpty &&
          selectedRegionIdForRouteExec != "all") {
        query = query
            .where("STAFF_REGION_ID", isEqualTo: selectedRegionIdForRouteExec)
            .where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive");
      } else {
        query = query.where("STAFF_JOB_ROLE", isEqualTo: "Sales Executive");
      }

      query = query.limit(executivesLimit);

      if (isLoadMore && _lastExecutiveDoc != null) {
        query = query.startAfterDocument(_lastExecutiveDoc!);
      }

      QuerySnapshot querySnapshot = await query.get();
      session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        _lastExecutiveDoc = querySnapshot.docs.last;

        if (querySnapshot.docs.length < executivesLimit) {
          hasMoreExecutives = false;
        }

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          ExecutiveClassBm executive = ExecutiveClassBm.fromJson(data);
          executiveListBm.add(executive);
        }
        applyExecutiveFilterAndSearch();
      } else {
        hasMoreExecutives = false;
      }
      print('Total executives fetched: ${executiveListBm.length}');

      isLoadingExecutives = false;
      isLoadingMoreExecutives = false;
      notifyListeners();
    } catch (e) {
      isLoadingExecutives = false;
      isLoadingMoreExecutives = false;
      notifyListeners();
      print('Error fetching executives: $e');
    } finally {
      session.end();
    }
  }

  TextEditingController searchControllerExecutive = TextEditingController();

  /// fetch shortage data

  List<Map<String, dynamic>> shortageItems = [];
  List<Map<String, dynamic>> excessItems = [];
  bool isLoadingExcessShortage = false;
  Future<void> getExcessShortageData(String routeId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getExcessShortageData',
    );
    try {
      print("route........$routeId");
      isLoadingExcessShortage = true;
      notifyListeners();

      shortageItems = [];
      excessItems = [];

      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay =
          startOfDay.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
          .where("ROUTE_ID", arrayContains: routeId)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .get();
      session.trackRead(
          'SHORTAGE_OR_EXCESS', 'query', querySnapshot.docs.length);

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final type = data['TYPE'] ?? "Excess";
        final products =
            List<Map<String, dynamic>>.from(data['OTHER_PRODUCTS'] ?? []);

        final mappedProducts = products.map((p) => {
              'name': p['productName'],
              'count': p['quantity'],
            });

        if (type == "Shortage") {
          shortageItems.addAll(mappedProducts);
        } else {
          excessItems.addAll(mappedProducts);
        }
      }

      shortageItems.addAll(excessItems);
    } catch (error) {
      print("Error fetching excess/shortage data: $error");
    } finally {
      isLoadingExcessShortage = false;
      notifyListeners();
      session.end();
    }
  }

  /// fetch head cashier...........

  List<StaffDetailsClass> headCashierList = [];
  String searchText = '';
  bool isLoadingHead = false;
  Future<void> fetchHeadCashiers() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchHeadCashiers',
    );
    print("Fetching head cashiers...");
    try {
      isLoadingHead = true;
      notifyListeners();

      headCashierList.clear();

      final QuerySnapshot staffSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Head Cashier")
          .get();
      session.trackRead('STAFF_DETAILS', 'query', staffSnapshot.docs.length);

      print("Found ${staffSnapshot.docs.length} head cashiers");

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String addedDate = "";
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            Timestamp timestamp = data['ADDED_TIME'] as Timestamp;
            addedDate = timestamp.toDate().toString();
          } else {
            addedDate = data['ADDED_TIME'].toString();
          }
        }

        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }

        String staffLatitude = '';
        if (data['STAFF_LATITUDE'] != null) {
          if (data['STAFF_LATITUDE'] is String) {
            staffLatitude = data['STAFF_LATITUDE'];
          } else if (data['STAFF_LATITUDE'] is double) {
            staffLatitude = data['STAFF_LATITUDE'].toString();
          } else if (data['STAFF_LATITUDE'] is int) {
            staffLatitude = data['STAFF_LATITUDE'].toString();
          }
        }

        String staffLongitude = '';
        if (data['STAFF_LONGITUDE'] != null) {
          if (data['STAFF_LONGITUDE'] is String) {
            staffLongitude = data['STAFF_LONGITUDE'];
          } else if (data['STAFF_LONGITUDE'] is double) {
            staffLongitude = data['STAFF_LONGITUDE'].toString();
          } else if (data['STAFF_LONGITUDE'] is int) {
            staffLongitude = data['STAFF_LONGITUDE'].toString();
          }
        }

        dynamic creditLimit = 0;
        if (data['CREDIT_LIMIT'] != null) {
          if (data['CREDIT_LIMIT'] is int) {
            creditLimit = data['CREDIT_LIMIT'];
          } else if (data['CREDIT_LIMIT'] is double) {
            creditLimit = data['CREDIT_LIMIT'].toInt();
          } else if (data['CREDIT_LIMIT'] is String) {
            creditLimit = int.tryParse(data['CREDIT_LIMIT']) ?? 0;
          }
        }

        List<String> staffRoute = [];
        if (data['STAFF_ROUTE'] != null && data['STAFF_ROUTE'] is List) {
          staffRoute =
              (data['STAFF_ROUTE'] as List).map((e) => e.toString()).toList();
        }

        List<String> staffRouteId = [];
        if (data['STAFF_ROUTE_ID'] != null && data['STAFF_ROUTE_ID'] is List) {
          staffRouteId = (data['STAFF_ROUTE_ID'] as List)
              .map((e) => e.toString())
              .toList();
        }

        StaffDetailsClass staff = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER']?.toString() ?? '',
          data['SECTION']?.toString() ?? '',
          data['TRANSFER_TO_ROUTE_ID']?.toString() ?? '',
          data['STAFF_JOB_ROLE']?.toString() ?? '',
          data['STAFF_ID']?.toString() ?? '',
          data['STAFF_REGION']?.toString() ?? '',
          data['STAFF_REGION_ID']?.toString() ?? '',
          data['STAFF_EMPLOYEE_ID']?.toString() ?? '',
          data['STAFF_EMIRATES_ID']?.toString() ?? '',
          data['STAFF_NAME']?.toString() ?? '',
          data['STAFF_IMAGE']?.toString() ?? '',
          data['STAFF_PHONE_NUMBER']?.toString() ?? '',
          data['STAFF_WHATSAPP_NUMBER']?.toString() ?? '',
          staffLatitude,
          staffLongitude,
          staffRoute,
          staffRouteId,
          data['ACTIVE_CUSTOMER']?.toString() ?? '',
          '',
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] == true,
          creditLimit,
        );

        headCashierList.add(staff);
        filteredHeadCashierList = List.from(headCashierList);
        // print("Added Head Cashier: ${staff.staffName} (Region: ${staff.staffRegionId})");
      }

      isLoadingHead = false;
      notifyListeners();

      // print(Successfully loaded ${headCashierList.length} head cashiers");
    } catch (e, stackTrace) {
      isLoadingHead = false;
      errorMessage = e.toString();
      print(" Error fetching head cashiers: $e");
      print("Stack trace: $stackTrace");
      notifyListeners();
    } finally {
      session.end();
    }
  }

  /// saerch head cash.......
  TextEditingController searchControllerHead = TextEditingController();
  List<StaffDetailsClass> filteredHeadCashierList = [];

  void filterHeadCashiers(String query) {
    if (query.isEmpty) {
      filteredHeadCashierList = List.from(headCashierList);
    } else {
      filteredHeadCashierList = headCashierList.where((head) {
        final name = head.staffName.toLowerCase();
        final empId = head.staffEmployeeId.toLowerCase();
        final search = query.toLowerCase();
        return name.contains(search) || empId.contains(search);
      }).toList();
    }
    notifyListeners();
  }

  void clearHeadSearch() {
    searchControllerHead.clear();
    filteredHeadCashierList = List.from(headCashierList);
    notifyListeners();
  }

  /// fetch closed amount....
  List<HeadCashierData> cashierDataList = [];
  double totalCashAmount = 0.0;
  Future<void> fetchSettlementForCashier() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSettlementForCashier',
    );
    try {
      DateTime now = DateTime.now();
      DateTime firstDate = DateTime(now.year, now.month, now.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      final QuerySnapshot cashierSettlementDocs = await FirebaseFirestore
          .instance
          .collection('CASHIER_SETTLEMENT')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead(
          'CASHIER_SETTLEMENT', 'query', cashierSettlementDocs.docs.length);

      double totalCashForCashier = 0.0;
      List<Map<String, dynamic>> transactions = [];

      for (var doc in cashierSettlementDocs.docs) {
        Map<String, dynamic> settlementData =
            doc.data() as Map<String, dynamic>;
        double cashReceived = 0.0;

        if (settlementData['CASH_RECEIVED'] != null) {
          cashReceived = (settlementData['CASH_RECEIVED'] is int)
              ? (settlementData['CASH_RECEIVED'] as int).toDouble()
              : (settlementData['CASH_RECEIVED'] as double);
        }

        totalCashForCashier += cashReceived;

        transactions.add({
          'DOC_ID': settlementData['DOC_ID'] ?? '',
          'DATE': settlementData['DATE'] ?? '',
          'CASH_RECEIVED': cashReceived,
          'CASHIER': settlementData['CASHIER'] ?? '',
          'TOTAL_SALES_AMOUNT': settlementData['TOTAL_SALES_AMOUNT'] ?? 0.0,
        });

        print(
            "🧾 Doc ${settlementData['DOC_ID'] ?? 'unknown'}: CASH_RECEIVED = $cashReceived");
      }

      totalCashAmount += totalCashForCashier;

      HeadCashierData cashier = HeadCashierData(
        cashierRegionId: "regionIdValue",
        cashierId: "cashierId",
        cashierName: "cashierName",
        cashierPhone: "cashierPhone",
        totalCashReceived: totalCashForCashier,
        transactions: transactions,
      );

      cashierDataList.add(cashier);
    } catch (e) {
      print("Error fetching settlement data for headcasheir amount");
    } finally {
      session.end();
    }
  }

  /// casheri dropdown............

  String? _selectedStaffName;
  String? get selectedStaffName => _selectedStaffName;

  List<StaffDetailsClass> cashierList = [];
  StaffDetailsClass? selectedCashier;
  String? selectedCashierName;
  String? selectedCashierId;
  bool isLoadingCashiers = false;
  bool isLoadingSettlement = false;
  List<dynamic> settlementData = [];

  Future<void> fetchAllCashiers(
    String regionId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllCashiers',
    );
    try {
      isLoadingCashiers = true;
      notifyListeners();

      cashierList.clear();

      final QuerySnapshot cashierSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Cashier")
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();
      session.trackRead('STAFF_DETAILS', 'query', cashierSnapshot.docs.length);

      for (var doc in cashierSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String addedDate = "";
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = (data['ADDED_TIME'] as Timestamp).toDate().toString();
          } else {
            addedDate = data['ADDED_TIME'].toString();
          }
        }
        String staffLatitude = '';
        if (data['STAFF_LATITUDE'] != null) {
          staffLatitude = data['STAFF_LATITUDE'].toString();
        }

        String staffLongitude = '';
        if (data['STAFF_LONGITUDE'] != null) {
          staffLongitude = data['STAFF_LONGITUDE'].toString();
        }

        List<String> staffRoute = [];
        if (data['STAFF_ROUTE'] != null && data['STAFF_ROUTE'] is List) {
          staffRoute =
              (data['STAFF_ROUTE'] as List).map((e) => e.toString()).toList();
        }

        List<String> staffRouteId = [];
        if (data['STAFF_ROUTE_ID'] != null && data['STAFF_ROUTE_ID'] is List) {
          staffRouteId = (data['STAFF_ROUTE_ID'] as List)
              .map((e) => e.toString())
              .toList();
        }

        dynamic creditLimit = 0;
        if (data['CREDIT_LIMIT'] != null) {
          if (data['CREDIT_LIMIT'] is int) {
            creditLimit = data['CREDIT_LIMIT'];
          } else if (data['CREDIT_LIMIT'] is double) {
            creditLimit = data['CREDIT_LIMIT'].toInt();
          } else if (data['CREDIT_LIMIT'] is String) {
            creditLimit = int.tryParse(data['CREDIT_LIMIT']) ?? 0;
          }
        }

        StaffDetailsClass cashier = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER']?.toString() ?? '',
          data['SECTION']?.toString() ?? '',
          data['TRANSFER_TO_ROUTE_ID']?.toString() ?? '',
          data['STAFF_JOB_ROLE']?.toString() ?? '',
          data['STAFF_ID']?.toString() ?? '',
          data['STAFF_REGION']?.toString() ?? '',
          data['STAFF_REGION_ID']?.toString() ?? '',
          data['STAFF_EMPLOYEE_ID']?.toString() ?? '',
          data['STAFF_EMIRATES_ID']?.toString() ?? '',
          data['STAFF_NAME']?.toString() ?? '',
          data['STAFF_IMAGE']?.toString() ?? '',
          data['STAFF_PHONE_NUMBER']?.toString() ?? '',
          data['STAFF_WHATSAPP_NUMBER']?.toString() ?? '',
          staffLatitude,
          staffLongitude,
          staffRoute,
          staffRouteId,
          data['ACTIVE_CUSTOMER']?.toString() ?? '',
          '',
          addedDate,
          '',
          '',
          isDeactivated: data['IS_DEACTIVATED'] == true,
          creditLimit,
        );

        cashierList.add(cashier);
      }

      cashierList.sort((a, b) => a.staffName.compareTo(b.staffName));

      isLoadingCashiers = false;
      notifyListeners();

      print("Loaded ${cashierList.length} cashiers successfully");
    } catch (e, stackTrace) {
      isLoadingCashiers = false;
      print("Error fetching cashiers: $e");
      print("Stack trace: $stackTrace");
      notifyListeners();
    } finally {
      session.end();
    }
  }

  void setSelectedCashier(String cashierName, String cashierId,
      DateTime startDate, DateTime endDate, BuildContext context) {
    final fm = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
    selectedCashierName = cashierName;
    selectedCashierId = cashierId;
    selectedCashier = cashierList.firstWhere(
      (cashier) => cashier.staffId == cashierId,
      orElse: () => cashierList.first,
    );

    print("Selected Cashier: $cashierName (ID: $cashierId)");
    fm.fetchCashierSettlementDataForBmCash(cashierId, startDate, endDate);
    notifyListeners();
  }

  void clearSelectedCashier() {
    selectedCashierName = null;
    selectedCashierId = null;
    selectedCashier = null;
    notifyListeners();
  }

  /// date filtter ....

  DateTime? _selectedBMDate;
  DateTime? get selectedBMDate => _selectedBMDate;
  String displayBMDate = "Today";
  DateTime? selectedDateForBM;

  Future<void> selectDateForBranchManager(BuildContext context) async {
    final fm = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedBMDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      _selectedBMDate = picked;
      selectedDateForBM = picked;
      displayBMDate = "${picked.day}/${picked.month}/${picked.year}";

      notifyListeners();
      if (selectedCashierId != null && selectedCashierId!.isNotEmpty) {
        DateTime startDate = DateTime(picked.year, picked.month, picked.day);
        DateTime endDate =
            DateTime(picked.year, picked.month, picked.day, 23, 59, 59, 999);

        await fm.fetchCashierSettlementDataForBmCash(
            selectedCashierId!, startDate, endDate);
      } else {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Attention"),
              content: Text("Please select a Cashier first"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _selectedBMDate = null;
                    displayBMDate = "Today";
                    notifyListeners();
                  },
                  child: Text("OK"),
                )
              ],
            );
          },
        );
      }
    }
  }

  void clearSelectedBMDate() {
    _selectedBMDate = null;
    selectedDateForBM = null;
    displayBMDate = "Today";
    notifyListeners();
  }

  /// fetch route pending completed ...

  int totalRouteCount = 0;
  int completedCount = 0;
  int pendingCount = 0;
  int _completedSettlementCount = 0;
  int _pendingSettlementCount = 0;
  int get completedSettlementCount => _completedSettlementCount;
  int get pendingSettlementCount => _pendingSettlementCount;
  int settlementCount = 0;
  double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is int) return value.toDouble();
    if (value is double) return value;
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  Future fetchHeadCashierRoutesByRegion(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchHeadCashierRoutesByRegion',
    );
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionId)
          .get();
      session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      totalRouteCount = querySnapshot.docs.length;
      completedCount = 0;
      pendingCount = 0;

      for (var doc in querySnapshot.docs) {
        final data = doc.data();

        String routeNo = data["ROUTE_NO"] ?? "";
        String region = data["REGION_NAME"] ?? "";
        DateTime addedDate = data['ADDED_DATE'] is Timestamp
            ? (data['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String salesmanName = '';
        double creditAmount = 0;
        String cashierName = '';
        double cashReceived = 0;

        final cashSnap = await db
            .collection("CASHIER_SETTLEMENT")
            .where("ROUTE_NUMBER", arrayContains: routeNo)
            .get();
        session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

        if (cashSnap.docs.isNotEmpty) {
          final cashData = cashSnap.docs.first.data();
          creditAmount = _toDouble(cashData["PENDING_AMOUNT"]);
          cashReceived = _toDouble(cashData["CASH_RECEIVED"]);
          salesmanName = cashData['STAFF_NAME'] ?? "";
          cashierName = cashData['CASHIER'] ?? "";

          if (creditAmount > 0) {
            pendingCount++;
          } else {
            completedCount++;
          }
        } else {
          pendingCount++;
        }
      }

      print(
          "Total: $totalRouteCount | Completed: $completedCount | Pending: $pendingCount");

      selectedActivityRoute.value = null;
      notifyListeners();
    } catch (e) {
      // print("Error fetching route details for region $region.toString(): $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchSettlementCountForDate(
      DateTime startDate, DateTime endDate, String regionId) async {
    try {
      final result = await fetchSettlementCountsByRegionAndDate(
        startDate: startDate,
        endDate: endDate,
        regionId: regionId,
      );

      _completedSettlementCount = result['settlementCount']!;
      _pendingSettlementCount = result['pendingSettlementCount']!;
      print("Updated completedSettlementCount111111");

      print("Updated completedSettlementCount: $_completedSettlementCount");
      print("Updated pendingSettlementCount: $_pendingSettlementCount");

      notifyListeners();
    } catch (e) {
      print("Error in fetchSettlementCountForDate: $e");
      _completedSettlementCount = 0;
      _pendingSettlementCount = 0;
      notifyListeners();
    }
  }

  Future<Map<String, int>> fetchSettlementCountsByRegionAndDate({
    required DateTime startDate,
    required DateTime endDate,
    required String regionId,
  }) async {
    print("here callled");

    if (regionId == null || regionId.isEmpty) {
      return {'settlementCount': 0, 'pendingSettlementCount': 0};
    }

    try {
      final querySnapshot = await db
          .collection("CASHIER_SETTLEMENT")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_DATE",
              isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
          .where("ADDED_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endDate))
          .get();
      final uniqueRouteNumbers = <dynamic>{};

      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        final routeField = data['ROUTE_NUMBER'];
        if (routeField != null) {
          if (routeField is List) {
            uniqueRouteNumbers.addAll(routeField);
          } else {
            uniqueRouteNumbers.add(routeField);
          }
        }
      }

      int settlementCount = uniqueRouteNumbers.length;
      int pendingSettlementCount = totalRouteCount - settlementCount;
      return {
        'settlementCount': settlementCount,
        'pendingSettlementCount': pendingSettlementCount,
      };
    } catch (e) {
      print("Error fetching settlement counts for region $regionId: $e");
      return {'settlementCount': 0, 'pendingSettlementCount': 0};
    }
  }

  Future<void> fetchStockStatusForSalesExecutive(
      String salesExecutiveId) async {
    print("Fetching  stock ...");
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchStockStatusForSalesExecutive',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId').toString();
      isLoadingCurrent = true;
      notifyListeners();
      QuerySnapshot warehouseSnapshot = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: salesExecutiveId)
          .where("REGION_ID", isEqualTo: regionID)
          .get();
      session.trackRead('STOCKS', 'query', warehouseSnapshot.docs.length);

      if (warehouseSnapshot.docs.isEmpty) {
        errorMessage = "Warehouse not found for your region";
        isLoadingCurrent = false;
        notifyListeners();
        return;
      }

      try {
        String routeId = warehouseSnapshot.docs.first.id;
        Map<String, dynamic> warehouseData =
            warehouseSnapshot.docs.first.data() as Map<String, dynamic>;

        fiveGallonData['filled'] =
            warehouseData['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;
        fiveGallonData['empty'] =
            warehouseData['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;

        await fetchDamageStockForSalesExecutive(routeId);
        notifyListeners();
        await _setupProductsSubscriptionForSalesExecutive(routeId);
      } catch (e) {
        print("Error processing warehouse stock data: $e");
        errorMessage = "Error processing warehouse stock data: $e";
        isLoadingCurrent = false;
        notifyListeners();
      }

      errorMessage = "";
      isLoadingCurrent = false;
      notifyListeners();
    } catch (e) {
      print("Error setting up real-time stock listener: $e");
      errorMessage = "Error setting up stock monitoring: $e";
      isLoadingCurrent = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchStockStatusForSalesExecutiveGM(
      String salesExecutiveId, String regionID) async {
    print("Fetching  stock ...");
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchStockStatusForSalesExecutiveGM',
    );
    try {
      isLoadingCurrent = true;
      notifyListeners();
      QuerySnapshot warehouseSnapshot = await db
          .collection("STOCKS")
          .where("TYPE_ID", isEqualTo: salesExecutiveId)
          .where("REGION_ID", isEqualTo: regionID)
          .get();
      session.trackRead('STOCKS', 'query', warehouseSnapshot.docs.length);

      if (warehouseSnapshot.docs.isEmpty) {
        errorMessage = "Warehouse not found for your region";
        isLoadingCurrent = false;
        notifyListeners();
        return;
      }

      try {
        String routeId = warehouseSnapshot.docs.first.id;
        Map<String, dynamic> warehouseData =
            warehouseSnapshot.docs.first.data() as Map<String, dynamic>;

        fiveGallonData['filled'] =
            warehouseData['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;
        fiveGallonData['empty'] =
            warehouseData['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;

        await fetchDamageStockForSalesExecutiveGM(routeId, regionID);
        notifyListeners();
        await _setupProductsSubscriptionForSalesExecutive(routeId);
      } catch (e) {
        print("Error processing warehouse stock data: $e");
        errorMessage = "Error processing warehouse stock data: $e";
        isLoadingCurrent = false;
        notifyListeners();
      }

      errorMessage = "";
      isLoadingCurrent = false;
      notifyListeners();
    } catch (e) {
      print("Error setting up real-time stock listener: $e");
      errorMessage = "Error setting up stock monitoring: $e";
      isLoadingCurrent = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> _setupProductsSubscriptionForSalesExecutive(
      String routeId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_setupProductsSubscriptionForSalesExecutive',
    );
    QuerySnapshot productsSnapshot =
        await db.collection("STOCKS").doc(routeId).collection("PRODUCTS").get();
    session.trackRead('STOCKS', 'query', productsSnapshot.docs.length);

    petBottlesData.clear();
    accessoriesData.clear();
    othersData.clear();

    for (var productDoc in productsSnapshot.docs) {
      Map<String, dynamic> productData =
          productDoc.data() as Map<String, dynamic>;

      String productId = (productData['PRODUCT_ID'] ?? '').toString();
      String productName =
          (productData['NAME'] ?? productData['PRODUCT_NAME'] ?? '').toString();
      String productCategory = productData['PRODUCT_CATEGORY_NAME'] ?? '';
      String productImage = productData['PRODUCT_IMAGE'] ?? '';
      int stock = productData['STOCK'] ?? 0;

      Map<String, dynamic> productInfo = {
        'productId': productId,
        'productName': productName,
        'quantity': stock,
        'category': productCategory,
        'imageUrl': productImage,
      };

      if (productCategory == "Pet Bottles") {
        petBottlesData[productId] = productInfo;
      } else if (productCategory == "Accessories") {
        accessoriesData[productId] = productInfo;
      } else if (productCategory == "Others") {
        othersData[productId] = productInfo;
      }
    }

    print(
        "Products Data Updated: Pet Bottles=${petBottlesData.length}, Accessories=${accessoriesData.length}");
    notifyListeners();
    session.end();
  }

  Future<void> fetchDamageStockForSalesExecutive(
      String salesExecutiveId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamageStockForSalesExecutive',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId').toString();

      QuerySnapshot damageSnapshot = await db
          .collection('MARK_DAMAGE')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ADDED_BY', isEqualTo: salesExecutiveId)
          .get();
      session.trackRead('MARK_DAMAGE', 'query', damageSnapshot.docs.length);

      int totalDamagedFilled = 0;
      int totalDamagedEmpty = 0;

      for (final damageDoc in damageSnapshot.docs) {
        final damageData = damageDoc.data() as Map<String, dynamic>;

        final damagedFilledQty =
            (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedFilled += damagedFilledQty;

        final damagedEmptyQty =
            (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedEmpty += damagedEmptyQty;
      }

      fiveGallonData['damaged'] = totalDamagedFilled + totalDamagedEmpty;
      fiveGallonData['damageRemaining'] = fiveGallonData['damaged']!;

      print("Damage Stock Updated: ${fiveGallonData['damaged']}");
      notifyListeners();
    } catch (e) {
      print("Error setting up damage stock: $e");
      fiveGallonData['damaged'] = 0;
      fiveGallonData['damageRemaining'] = 0;
    } finally {
      session.end();
    }
  }

  Future<void> fetchDamageStockForSalesExecutiveGM(
      String salesExecutiveId, String regionID) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDamageStockForSalesExecutiveGM',
    );
    try {
      QuerySnapshot damageSnapshot = await db
          .collection('MARK_DAMAGE')
          .where('REGION_ID', isEqualTo: regionID)
          .where('ADDED_BY', isEqualTo: salesExecutiveId)
          .get();
      session.trackRead('MARK_DAMAGE', 'query', damageSnapshot.docs.length);

      int totalDamagedFilled = 0;
      int totalDamagedEmpty = 0;

      for (final damageDoc in damageSnapshot.docs) {
        final damageData = damageDoc.data() as Map<String, dynamic>;

        final damagedFilledQty =
            (damageData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedFilled += damagedFilledQty;

        final damagedEmptyQty =
            (damageData['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0) as int;
        totalDamagedEmpty += damagedEmptyQty;
      }

      fiveGallonData['damaged'] = totalDamagedFilled + totalDamagedEmpty;
      fiveGallonData['damageRemaining'] = fiveGallonData['damaged']!;

      print("Damage Stock Updated: ${fiveGallonData['damaged']}");
      notifyListeners();
    } catch (e) {
      print("Error setting up damage stock: $e");
      fiveGallonData['damaged'] = 0;
      fiveGallonData['damageRemaining'] = 0;
    } finally {
      session.end();
    }
  }

  /// fetch excess and shortage........

  List<MissingAndExcessModel> missingProductsList = [];
  List<MissingAndExcessModel> excessProductsList = [];
  int totalMissingRequestsCount = 0;
  int totalCompanyAdjustedCount = 0;
  int totalPendingCount = 0;
  int totalApprovedCount = 0;
  int totalRejectCount = 0;
  bool isLoadingMissing = false;
  bool isLoadingExcess = false;
  String excessToDate = "";
  String excessFromDate = "";
  List<RoutesForSalesManagerModel> salesManagerRoutes = [];
  String selectedRouteForMiss = "";
  String missingFromDate = "";
  String missingToDate = "";
  DateTime? missingFromDateTime = DateTime.now();
  DateTime? missingToDateTime = DateTime.now();
  DateTime? excessFromDateTime = DateTime.now();
  DateTime? excessToDateTime = DateTime.now();
  Future<void> fetchMissingProducts(DateTime? startDate, DateTime? endDate,
      String routeId, String selectedRoute, String status) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMissingProducts',
    );
    print("routeId.........." + routeId);
    isLoadingMissing = true;
    notifyListeners();
    totalMissingRequestsCount = 0;
    totalCompanyAdjustedCount = 0;
    try {
      missingProductsList.clear();
      var querySnapshot;

      if (startDate != null && endDate != null) {
        Query countQuery = db
            .collection('SHORTAGE_OR_EXCESS')
            .where("ROUTE_ID", arrayContains: routeId)
            .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
            .where("TYPE", isEqualTo: "Shortage");

        countQuery = countQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);

        final results = await Future.wait([
          countQuery.count().get(),
          db
              .collection('SHORTAGE_OR_EXCESS')
              .where("ROUTE_ID", arrayContains: routeId)
              .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
              .where("APPROVAL_REQUEST_DATE", isGreaterThanOrEqualTo: startDate)
              .where("APPROVAL_REQUEST_DATE", isLessThanOrEqualTo: endDate)
              .count()
              .get(),
        ]);
        totalMissingRequestsCount = results[0].count ?? 0;
        totalCompanyAdjustedCount = results[1].count ?? 0;
      }
      notifyListeners();

      Query query = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("ROUTE_ID", arrayContains: routeId)
          .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
          .where("TYPE", isEqualTo: "Shortage");

      if (startDate != null && endDate != null) {
        query = query
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
      }

      querySnapshot = await query.get();
      session.trackRead(
          'SHORTAGE_OR_EXCESS', 'query', querySnapshot.docs.length);

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        String routeNumber = '';
        if (data.containsKey('ROUTE_NUMBER')) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && routeList.isNotEmpty) {
            routeNumber = routeList.first.toString();
          }
        }

        if (selectedRoute != "All" && selectedRoute.isNotEmpty) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && !routeList.contains(selectedRoute)) {
            continue;
          }
        }

        DateTime addedDate = DateTime.now();
        if (data['ADDED_DATE'] is Timestamp) {
          addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
        }

        List<ProductsForSalesManagerModel> productList = [];
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (var item in otherProducts) {
            if (item is Map<String, dynamic>) {
              productList.add(
                ProductsForSalesManagerModel(
                  item["productId"] ?? "",
                  item["productCategory"] ?? "",
                  item["productName"] ?? "",
                  item["quantity"] ?? 0,
                  (item["PRICE"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }
        status = status.toUpperCase();

        var model = MissingAndExcessModel(
          status == 'PENDING'
              ? (data["ADDED_BY_NAME"] ?? "")
              : status == 'APPROVED'
                  ? (data["APPROVAL_REQUEST_ADDED_BY_NAME"] ?? "")
                  : (data["REJECTED_BY_NAME"] ?? ""),
          doc.id,
          routeNumber,
          data["ORDER_STATUS"] ?? "",
          data["TYPE"] ?? "",
          data["APPROVAL_STATUS"] ?? "",
          productList,
          addedDate,
        );
        if (!missingProductsList.any((m) => m.docId == doc.id)) {
          missingProductsList.add(model);
          setInitialQuantities(model);
        }
      }
      isLoadingMissing = false;
      notifyListeners();
    } catch (e, stacktrace) {
      isLoadingMissing = false;
      notifyListeners();
      debugPrint('Error in fetchMissingAndExcess: $e');
    } finally {
      session.end();
    }
  }

  Future<void> fetchMissingProductsGmHome(DateTime? startDate,
      DateTime? endDate, String selectedRoute, String status) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMissingProductsGmHome',
    );
    // print("routeId.........."+routeId);
    isLoadingMissing = true;
    notifyListeners();
    totalMissingRequestsCount = 0;
    totalCompanyAdjustedCount = 0;
    try {
      missingProductsList.clear();
      var querySnapshot;

      if (startDate != null && endDate != null) {
        Query countQuery = db
            .collection('SHORTAGE_OR_EXCESS')
            .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
            .where("TYPE", isEqualTo: "Shortage");

        countQuery = countQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);

        final results = await Future.wait([
          countQuery.count().get(),
          db
              .collection('SHORTAGE_OR_EXCESS')
              .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
              .where("APPROVAL_REQUEST_DATE", isGreaterThanOrEqualTo: startDate)
              .where("APPROVAL_REQUEST_DATE", isLessThanOrEqualTo: endDate)
              .count()
              .get(),
        ]);
        totalMissingRequestsCount = results[0].count ?? 0;
        totalCompanyAdjustedCount = results[1].count ?? 0;
      }
      notifyListeners();

      Query query = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
          .where("TYPE", isEqualTo: "Shortage");

      if (startDate != null && endDate != null) {
        query = query
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
      }

      querySnapshot = await query.get();
      session.trackRead(
          'SHORTAGE_OR_EXCESS', 'query', querySnapshot.docs.length);

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        String routeNumber = '';
        if (data.containsKey('ROUTE_NUMBER')) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && routeList.isNotEmpty) {
            routeNumber = routeList.first.toString();
          }
        }

        if (selectedRoute != "All" && selectedRoute.isNotEmpty) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && !routeList.contains(selectedRoute)) {
            continue;
          }
        }

        DateTime addedDate = DateTime.now();
        if (data['ADDED_DATE'] is Timestamp) {
          addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
        }

        List<ProductsForSalesManagerModel> productList = [];
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (var item in otherProducts) {
            if (item is Map<String, dynamic>) {
              productList.add(
                ProductsForSalesManagerModel(
                  item["productId"] ?? "",
                  item["productCategory"] ?? "",
                  item["productName"] ?? "",
                  item["quantity"] ?? 0,
                  (item["PRICE"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }
        status = status.toUpperCase();
        var model = MissingAndExcessModel(
          status == 'PENDING'
              ? (data["ADDED_BY_NAME"] ?? "")
              : status == 'APPROVED'
                  ? (data["APPROVAL_REQUEST_ADDED_BY_NAME"] ?? "")
                  : (data["REJECTED_BY_NAME"] ?? ""),
          doc.id,
          routeNumber,
          data["ORDER_STATUS"] ?? "",
          data["TYPE"] ?? "",
          data["APPROVAL_STATUS"] ?? "",
          productList,
          addedDate,
        );
        if (!missingProductsList.any((m) => m.docId == doc.id)) {
          missingProductsList.add(model);
          setInitialQuantities(model);
        }
      }
      isLoadingMissing = false;
      notifyListeners();
    } catch (e, stacktrace) {
      isLoadingMissing = false;
      notifyListeners();
      debugPrint('Error in fetchMissingAndExcess: $e');
    } finally {
      session.end();
    }
  }

  Future<void> fetchMissingProductsRegion(
      DateTime? startDate,
      DateTime? endDate,
      String regionId,
      String selectedRoute,
      String status) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMissingProductsRegion',
    );
    print("regionId.........." + regionId);
    isLoadingMissing = true;
    notifyListeners();
    totalMissingRequestsCount = 0;
    totalCompanyAdjustedCount = 0;
    try {
      missingProductsList.clear();
      var querySnapshot;

      if (startDate != null && endDate != null) {
        Query countQuery = db
            .collection('SHORTAGE_OR_EXCESS')
            .where("REGION_ID", isEqualTo: regionId)
            .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
            .where("TYPE", isEqualTo: "Shortage");

        countQuery = countQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);

        final results = await Future.wait([
          countQuery.count().get(),
          db
              .collection('SHORTAGE_OR_EXCESS')
              .where("REGION_ID", isEqualTo: regionId)
              .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
              .where("APPROVAL_REQUEST_DATE", isGreaterThanOrEqualTo: startDate)
              .where("APPROVAL_REQUEST_DATE", isLessThanOrEqualTo: endDate)
              .count()
              .get(),
        ]);
        totalMissingRequestsCount = results[0].count ?? 0;
        totalCompanyAdjustedCount = results[1].count ?? 0;
      }
      notifyListeners();

      Query query = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("APPROVAL_STATUS", isEqualTo: status.toUpperCase())
          .where("TYPE", isEqualTo: "Shortage");

      if (startDate != null && endDate != null) {
        query = query
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
      }

      querySnapshot = await query.get();
      session.trackRead(
          'SHORTAGE_OR_EXCESS', 'query', querySnapshot.docs.length);

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        String routeNumber = '';
        if (data.containsKey('ROUTE_NUMBER')) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && routeList.isNotEmpty) {
            routeNumber = routeList.first.toString();
          }
        }

        if (selectedRoute != "All" && selectedRoute.isNotEmpty) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && !routeList.contains(selectedRoute)) {
            continue;
          }
        }

        DateTime addedDate = DateTime.now();
        if (data['ADDED_DATE'] is Timestamp) {
          addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
        }

        List<ProductsForSalesManagerModel> productList = [];
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (var item in otherProducts) {
            if (item is Map<String, dynamic>) {
              productList.add(
                ProductsForSalesManagerModel(
                  item["productId"] ?? "",
                  item["productCategory"] ?? "",
                  item["productName"] ?? "",
                  item["quantity"] ?? 0,
                  (item["PRICE"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }
        status = status.toUpperCase();

        var model = MissingAndExcessModel(
          status == 'PENDING'
              ? (data["ADDED_BY_NAME"] ?? "")
              : status == 'APPROVED'
                  ? (data["APPROVAL_REQUEST_ADDED_BY_NAME"] ?? "")
                  : (data["REJECTED_BY_NAME"] ?? ""),
          doc.id,
          routeNumber,
          data["ORDER_STATUS"] ?? "",
          data["TYPE"] ?? "",
          data["APPROVAL_STATUS"] ?? "",
          productList,
          addedDate,
        );
        if (!missingProductsList.any((m) => m.docId == doc.id)) {
          missingProductsList.add(model);
          setInitialQuantities(model);
        }
      }
      isLoadingMissing = false;
      notifyListeners();
    } catch (e, stacktrace) {
      isLoadingMissing = false;
      notifyListeners();
      debugPrint('Error in fetchMissingAndExcess: $e');
    } finally {
      session.end();
    }
  }

  //
  Future<void> fetchExcessProducts(DateTime startDate, DateTime endDate,
      String routeId, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExcessProducts',
    );
    try {
      print('Fetching excess counts for Route ID: $routeId');
      isLoadingExcess = true;
      notifyListeners();
      excessProductsList.clear();

      var querySnapshot;

      querySnapshot = await db
          .collection('SHORTAGE_OR_EXCESS')
          .where("ROUTE_ID", arrayContains: routeId)
          .where("TYPE", isEqualTo: "Excess")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead(
          'SHORTAGE_OR_EXCESS', 'query', querySnapshot.docs.length);

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        String docRouteNumber = '';
        if (data.containsKey('ROUTE_NUMBER')) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && routeList.isNotEmpty) {
            docRouteNumber = routeList.first.toString();
          }
        }

        if (routeNumber != "All" && routeNumber.isNotEmpty) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && !routeList.contains(routeNumber)) {
            continue;
          }
        }

        DateTime addedDate = DateTime.now();
        if (data['ADDED_DATE'] is Timestamp) {
          addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
        }

        List<ProductsForSalesManagerModel> productList = [];
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (var item in otherProducts) {
            if (item is Map<String, dynamic>) {
              productList.add(
                ProductsForSalesManagerModel(
                  item["productId"] ?? "",
                  item["productCategory"] ?? "",
                  item["productName"] ?? "",
                  item["quantity"] ?? 0,
                  (item["price"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }

        if (!excessProductsList.any((m) => m.docId == doc.id)) {
          excessProductsList.add(
            MissingAndExcessModel(
              data["ADDED_BY_NAME"] ?? "",
              doc.id,
              docRouteNumber,
              data["ORDER_STATUS"] ?? "",
              data["TYPE"] ?? "",
              data["APPROVAL_STATUS"] ?? "",
              productList,
              addedDate,
            ),
          );
        }
      }

      isLoadingExcess = false;
      notifyListeners();
    } catch (e) {
      isLoadingExcess = false;
      notifyListeners();
      print("Error fetching excess products: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchExcessProductsGmHome(
      DateTime startDate, DateTime endDate, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExcessProductsGmHome',
    );
    try {
      // print('Fetching excess counts for Route ID: $routeId');
      isLoadingExcess = true;
      notifyListeners();
      excessProductsList.clear();

      var querySnapshot;

      querySnapshot = await db
          .collection('SHORTAGE_OR_EXCESS')
          .where("TYPE", isEqualTo: "Excess")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead(
          'SHORTAGE_OR_EXCESS', 'query', querySnapshot.docs.length);

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        String docRouteNumber = '';
        if (data.containsKey('ROUTE_NUMBER')) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && routeList.isNotEmpty) {
            docRouteNumber = routeList.first.toString();
          }
        }

        if (routeNumber != "All" && routeNumber.isNotEmpty) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && !routeList.contains(routeNumber)) {
            continue;
          }
        }

        DateTime addedDate = DateTime.now();
        if (data['ADDED_DATE'] is Timestamp) {
          addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
        }

        List<ProductsForSalesManagerModel> productList = [];
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (var item in otherProducts) {
            if (item is Map<String, dynamic>) {
              productList.add(
                ProductsForSalesManagerModel(
                  item["productId"] ?? "",
                  item["productCategory"] ?? "",
                  item["productName"] ?? "",
                  item["quantity"] ?? 0,
                  (item["price"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }

        if (!excessProductsList.any((m) => m.docId == doc.id)) {
          excessProductsList.add(
            MissingAndExcessModel(
              data["ADDED_BY_NAME"] ?? "",
              doc.id,
              docRouteNumber,
              data["ORDER_STATUS"] ?? "",
              data["TYPE"] ?? "",
              data["APPROVAL_STATUS"] ?? "",
              productList,
              addedDate,
            ),
          );
        }
      }

      isLoadingExcess = false;
      notifyListeners();
    } catch (e) {
      isLoadingExcess = false;
      notifyListeners();
      print("Error fetching excess products: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchExcessProductsRegion(DateTime startDate, DateTime endDate,
      String regionId, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExcessProductsRegion',
    );
    try {
      print('Fetching excess counts for Route ID: $regionId');
      isLoadingExcess = true;
      notifyListeners();
      excessProductsList.clear();

      var querySnapshot;

      querySnapshot = await db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE", isEqualTo: "Excess")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();
      session.trackRead(
          'SHORTAGE_OR_EXCESS', 'query', querySnapshot.docs.length);

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        String docRouteNumber = '';
        if (data.containsKey('ROUTE_NUMBER')) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && routeList.isNotEmpty) {
            docRouteNumber = routeList.first.toString();
          }
        }

        if (routeNumber != "All" && routeNumber.isNotEmpty) {
          final routeList = data['ROUTE_NUMBER'];
          if (routeList is List && !routeList.contains(routeNumber)) {
            continue;
          }
        }

        DateTime addedDate = DateTime.now();
        if (data['ADDED_DATE'] is Timestamp) {
          addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
        }

        List<ProductsForSalesManagerModel> productList = [];
        final otherProducts = data['OTHER_PRODUCTS'];
        if (otherProducts is List) {
          for (var item in otherProducts) {
            if (item is Map<String, dynamic>) {
              productList.add(
                ProductsForSalesManagerModel(
                  item["productId"] ?? "",
                  item["productCategory"] ?? "",
                  item["productName"] ?? "",
                  item["quantity"] ?? 0,
                  (item["price"] ?? 0).toDouble(),
                ),
              );
            }
          }
        }

        if (!excessProductsList.any((m) => m.docId == doc.id)) {
          excessProductsList.add(
            MissingAndExcessModel(
              data["ADDED_BY_NAME"] ?? "",
              doc.id,
              docRouteNumber,
              data["ORDER_STATUS"] ?? "",
              data["TYPE"] ?? "",
              data["APPROVAL_STATUS"] ?? "",
              productList,
              addedDate,
            ),
          );
        }
      }

      isLoadingExcess = false;
      notifyListeners();
    } catch (e) {
      isLoadingExcess = false;
      notifyListeners();
      print("Error fetching excess products: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchMissingCounts(DateTime? startDate, DateTime? endDate,
      String routeId, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMissingCounts',
    );
    try {
      var pendingQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("ROUTE_ID", arrayContains: routeId)
          .where("APPROVAL_STATUS", isEqualTo: "PENDING")
          .where("TYPE", isEqualTo: "Shortage");

      var approvedQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("ROUTE_ID", arrayContains: routeId)
          .where("APPROVAL_STATUS", isEqualTo: "APPROVED")
          .where("TYPE", isEqualTo: "Shortage");

      var rejectQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("ROUTE_ID", arrayContains: routeId)
          .where("APPROVAL_STATUS", isEqualTo: "REJECT")
          .where("TYPE", isEqualTo: "Shortage");

      if (routeNumber != "All" && routeNumber.isNotEmpty) {
        pendingQuery =
            pendingQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
        approvedQuery =
            approvedQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
        rejectQuery =
            rejectQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
      }

      if (startDate != null && endDate != null) {
        pendingQuery = pendingQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
        approvedQuery = approvedQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
        rejectQuery = rejectQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
      }

      final results = await Future.wait([
        pendingQuery.count().get(),
        approvedQuery.count().get(),
        rejectQuery.count().get()
      ]);

      totalPendingCount = results[0].count ?? 0;
      totalApprovedCount = results[1].count ?? 0;
      totalRejectCount = results[2].count ?? 0;

      session.trackRead('SHORTAGE_OR_EXCESS', 'query', 3);

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching counts: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchMissingCountsGM(
      DateTime? startDate, DateTime? endDate, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMissingCountsGM',
    );
    try {
      var pendingQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("APPROVAL_STATUS", isEqualTo: "PENDING")
          .where("TYPE", isEqualTo: "Shortage");

      var approvedQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("APPROVAL_STATUS", isEqualTo: "APPROVED")
          .where("TYPE", isEqualTo: "Shortage");

      var rejectQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("APPROVAL_STATUS", isEqualTo: "REJECT")
          .where("TYPE", isEqualTo: "Shortage");

      if (routeNumber != "All" && routeNumber.isNotEmpty) {
        pendingQuery =
            pendingQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
        approvedQuery =
            approvedQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
        rejectQuery =
            rejectQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
      }

      if (startDate != null && endDate != null) {
        pendingQuery = pendingQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
        approvedQuery = approvedQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
        rejectQuery = rejectQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
      }

      final results = await Future.wait([
        pendingQuery.count().get(),
        approvedQuery.count().get(),
        rejectQuery.count().get()
      ]);

      totalPendingCount = results[0].count ?? 0;
      totalApprovedCount = results[1].count ?? 0;
      totalRejectCount = results[2].count ?? 0;

      session.trackRead('SHORTAGE_OR_EXCESS', 'query', 3);

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching counts: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchMissingCountsRegion(DateTime? startDate, DateTime? endDate,
      String regionId, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMissingCountsRegion',
    );
    try {
      var pendingQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("APPROVAL_STATUS", isEqualTo: "PENDING")
          .where("TYPE", isEqualTo: "Shortage");

      var approvedQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("APPROVAL_STATUS", isEqualTo: "APPROVED")
          .where("TYPE", isEqualTo: "Shortage");

      var rejectQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("APPROVAL_STATUS", isEqualTo: "REJECT")
          .where("TYPE", isEqualTo: "Shortage");

      if (routeNumber != "All" && routeNumber.isNotEmpty) {
        pendingQuery =
            pendingQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
        approvedQuery =
            approvedQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
        rejectQuery =
            rejectQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
      }

      if (startDate != null && endDate != null) {
        pendingQuery = pendingQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
        approvedQuery = approvedQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
        rejectQuery = rejectQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
      }

      final results = await Future.wait([
        pendingQuery.count().get(),
        approvedQuery.count().get(),
        rejectQuery.count().get()
      ]);

      totalPendingCount = results[0].count ?? 0;
      totalApprovedCount = results[1].count ?? 0;
      totalRejectCount = results[2].count ?? 0;

      session.trackRead('SHORTAGE_OR_EXCESS', 'query', 3);

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching counts: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchMissingCountsRegionGmHome(
      DateTime? startDate, DateTime? endDate, String routeNumber) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchMissingCountsRegionGmHome',
    );
    try {
      var pendingQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("APPROVAL_STATUS", isEqualTo: "PENDING")
          .where("TYPE", isEqualTo: "Shortage");

      var approvedQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("APPROVAL_STATUS", isEqualTo: "APPROVED")
          .where("TYPE", isEqualTo: "Shortage");

      var rejectQuery = db
          .collection('SHORTAGE_OR_EXCESS')
          .where("APPROVAL_STATUS", isEqualTo: "REJECT")
          .where("TYPE", isEqualTo: "Shortage");

      if (routeNumber != "All" && routeNumber.isNotEmpty) {
        pendingQuery =
            pendingQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
        approvedQuery =
            approvedQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
        rejectQuery =
            rejectQuery.where("ROUTE_NUMBER", arrayContains: routeNumber);
      }

      if (startDate != null && endDate != null) {
        pendingQuery = pendingQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
        approvedQuery = approvedQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
        rejectQuery = rejectQuery
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate);
      }

      final results = await Future.wait([
        pendingQuery.count().get(),
        approvedQuery.count().get(),
        rejectQuery.count().get()
      ]);

      totalPendingCount = results[0].count ?? 0;
      totalApprovedCount = results[1].count ?? 0;
      totalRejectCount = results[2].count ?? 0;

      session.trackRead('SHORTAGE_OR_EXCESS', 'query', 3);

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching counts: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchRoutesForMissing(
      {String? regionId, String? regionName}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesForMissing',
    );
    String targetRegionId =
        (regionId != null && regionId.isNotEmpty) ? regionId.trim() : '';
    if (targetRegionId.isEmpty) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      targetRegionId = prefs.getString('regionId')?.toString().trim() ?? '';
    }
    String targetRegionName =
        (regionName != null && regionName.isNotEmpty) ? regionName.trim() : '';
    if (targetRegionName.isEmpty) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      targetRegionName = prefs.getString('region')?.toString().trim() ?? '';
    }
    salesManagerRoutes.clear();
    try {
      QuerySnapshot? routesSnapshot;
      if (targetRegionId.isNotEmpty) {
        routesSnapshot = await db
            .collection('ROUTES')
            .where('REGION_ID', isEqualTo: targetRegionId)
            .get();
        session.trackRead('ROUTES', 'query', routesSnapshot.docs.length);

        if (routesSnapshot.docs.isEmpty) {
          final intVal = int.tryParse(targetRegionId);
          if (intVal != null) {
            routesSnapshot = await db
                .collection('ROUTES')
                .where('REGION_ID', isEqualTo: intVal)
                .get();
            session.trackRead('ROUTES', 'query', routesSnapshot.docs.length);
          }
        }
      }

      // If no routes found by REGION_ID, try by REGION_NAME
      if ((routesSnapshot == null || routesSnapshot.docs.isEmpty) &&
          targetRegionName.isNotEmpty) {
        routesSnapshot = await db
            .collection('ROUTES')
            .where('REGION_NAME', isEqualTo: targetRegionName)
            .get();
        session.trackRead('ROUTES', 'query', routesSnapshot.docs.length);
      }

      // Fallback: If targetRegionId itself was a region name
      if ((routesSnapshot == null || routesSnapshot.docs.isEmpty) &&
          targetRegionId.isNotEmpty) {
        routesSnapshot = await db
            .collection('ROUTES')
            .where('REGION_NAME', isEqualTo: targetRegionId)
            .get();
        session.trackRead('ROUTES', 'query', routesSnapshot.docs.length);
      }

      // Fallback: REGION field
      if ((routesSnapshot == null || routesSnapshot.docs.isEmpty) &&
          targetRegionName.isNotEmpty) {
        routesSnapshot = await db
            .collection('ROUTES')
            .where('REGION', isEqualTo: targetRegionName)
            .get();
        session.trackRead('ROUTES', 'query', routesSnapshot.docs.length);
      }
      if ((routesSnapshot == null || routesSnapshot.docs.isEmpty) &&
          targetRegionId.isNotEmpty) {
        routesSnapshot = await db
            .collection('ROUTES')
            .where('REGION', isEqualTo: targetRegionId)
            .get();
        session.trackRead('ROUTES', 'query', routesSnapshot.docs.length);
      }

      if (routesSnapshot != null && routesSnapshot.docs.isNotEmpty) {
        for (final doc in routesSnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          final routeId = data["ROUTE_ID"] ?? "";
          final routeName = data["ROUTE_NO"] ?? "";
          final rName =
              data["REGION_NAME"] ?? data["REGION"] ?? targetRegionName;
          final rId = data["REGION_ID"] ?? targetRegionId;

          // Add the route to the list if not already present and not 'all'
          if (routeName.toString().trim().isNotEmpty &&
              routeName.toString().trim().toLowerCase() != 'all' &&
              !salesManagerRoutes.any((r) => r.routeName == routeName)) {
            salesManagerRoutes.add(RoutesForSalesManagerModel(
              routeId,
              routeName,
              rName,
              rId.toString(),
            ));
          }
        }
        salesManagerRoutes.sort((a, b) => a.routeName.compareTo(b.routeName));
      }
      notifyListeners();
    } catch (e) {
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchRoutesForMissingGmHome(
      {String? regionId, String? regionName}) async {
    if ((regionId != null &&
            regionId.isNotEmpty &&
            regionId != "all" &&
            regionId != "All") ||
        (regionName != null &&
            regionName.isNotEmpty &&
            regionName != "all" &&
            regionName != "All")) {
      await fetchRoutesForMissing(regionId: regionId, regionName: regionName);
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesForMissingGmHome',
    );
    salesManagerRoutes.clear();
    try {
      final routesSnapshot = await db.collection('ROUTES').get();
      session.trackRead('ROUTES', 'query', routesSnapshot.docs.length);
      if (routesSnapshot.docs.isNotEmpty) {
        for (final doc in routesSnapshot.docs) {
          final data = doc.data();
          final routeId = data["ROUTE_ID"] ?? "";
          final routeName = data["ROUTE_NO"] ?? "";
          final rName = data["REGION_NAME"] ?? "";
          final rId = data["REGION_ID"] ?? "";

          // Add the route to the list if not duplicate and not all
          if (routeName.toString().toLowerCase() != 'all' &&
              !salesManagerRoutes.any((r) => r.routeName == routeName)) {
            salesManagerRoutes.add(RoutesForSalesManagerModel(
              routeId,
              routeName,
              rName,
              rId.toString(),
            ));
          }
        }
      }
      notifyListeners();
    } catch (e) {
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchRoutesForMissingForAdmin(String regionId,
      {String? regionName}) async {
    await fetchRoutesForMissing(regionId: regionId, regionName: regionName);
  }

  Map<String, int> initialQuantities = {};
  void setInitialQuantities(MissingAndExcessModel model) {
    for (var product in model.productsList) {
      initialQuantities[product.productId] = product.quantity;
      debugPrint(
          'Set initial quantity for ${product.productId}: ${product.quantity}');
    }
    notifyListeners();
  }

  setExcessTodDate(DateTime date) {
    excessToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  setExcessFromDate(DateTime date) {
    excessToDate = "";
    excessFromDateTime = date;
    excessFromDate = DateFormat('dd-MM-yyyy').format(date);
    print("ddddddddddddd  : $excessFromDate");
    notifyListeners();
  }

  setMissingTodDate(DateTime date) {
    missingToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  setMissingFromDate(DateTime date) {
    missingToDate = "";
    missingFromDateTime = date;
    missingFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  setMissingDateRange(DateTime start, DateTime end) {
    missingFromDateTime = start;
    missingToDateTime = end;
    missingFromDate = DateFormat('dd-MM-yyyy').format(start);
    missingToDate = DateFormat('dd-MM-yyyy').format(end);
    excessFromDateTime = start;
    excessToDateTime = end;
    excessFromDate = DateFormat('dd-MM-yyyy').format(start);
    excessToDate = DateFormat('dd-MM-yyyy').format(end);
    notifyListeners();
  }

  setExcessDateRange(DateTime start, DateTime end) {
    excessFromDateTime = start;
    excessToDateTime = end;
    excessFromDate = DateFormat('dd-MM-yyyy').format(start);
    excessToDate = DateFormat('dd-MM-yyyy').format(end);
    missingFromDateTime = start;
    missingToDateTime = end;
    missingFromDate = DateFormat('dd-MM-yyyy').format(start);
    missingToDate = DateFormat('dd-MM-yyyy').format(end);
    notifyListeners();
  }

  void selectRouteNumber(String value) {
    Future.microtask(() {
      selectedRouteForMiss = value;
      print("qqqqqqqqqqqq : ${value}");
      if (missingFromDateTime == null) {
        String today = DateFormat('dd-MM-yy').format(DateTime.now());
        missingFromDate = today;
        missingToDate = today;
        excessFromDate = today;
        excessToDate = today;
        missingFromDateTime = DateTime.now();
        missingToDateTime = DateTime.now();
        excessFromDateTime = DateTime.now();
        excessToDateTime = DateTime.now();
      }
      notifyListeners();
    });
  }

  clearExcessControllers() {
    excessToDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    excessFromDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    excessFromDateTime = null;
    excessToDateTime = null;
    selectedRouteForMiss = "All";
    notifyListeners();
  }

  clearMissingControllers() {
    missingToDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    missingFromDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    missingFromDateTime = null;
    missingToDateTime = null;
    selectedRouteForMiss = "All";
    notifyListeners();
  }

  String _selectedRouteCategoryForMissingOrExcessAdjust = "Missing";
  String get selectedRouteCategoryForMissingOrExcessAdjust =>
      _selectedRouteCategoryForMissingOrExcessAdjust;
  void setRouteCategoryForMissingOrExcessAdjust(String category) {
    _selectedRouteCategoryForMissingOrExcessAdjust = category;
    notifyListeners();
  }

  String _selectedShortageSubTab = "Pending";
  String get selectedShortageSubTab => _selectedShortageSubTab;
  void setShortageSubTab(String tab) {
    _selectedShortageSubTab = tab;
    notifyListeners();
  }

  void resetShortageToDefault() {
    _selectedShortageSubTab = "Pending";
    notifyListeners();
  }

  int _selectedPageIndex = 0;
  int get selectedPageIndex => _selectedPageIndex;
  void setPageIndex(int index) {
    _selectedPageIndex = index;
    notifyListeners();
  }

  /// route and executive tab ....

  int selectedRouteTabIndex = 0;

  void changeRouteTab(int index) {
    selectedRouteTabIndex = index;
    notifyListeners();
  }

  /// fetch the totel sales amount ..............

  double totalSalesAmount = 0;
  double totalSalesByCashAmount = 0;
  double totalSalesByCardAmount = 0;
  double depositReturnedAmount = 0;
  double finalReceivedAmount = 0;
  double totalSalesByOnlineAmount = 0;
  double saleByCouponAmount = 0.0;
  bool isFetchingSalesReport = false;
  final Map<String, Map<String, dynamic>> _bmSalesReportCache = {};

  bool hasCachedSalesReport(String regionId, DateTime startDate, DateTime endDate) {
    final String startDateStr = startDate.toIso8601String();
    final String endDateStr = endDate.toIso8601String();
    final cacheKey = "${regionId}_${startDateStr.split('T')[0]}_${endDateStr.split('T')[0]}";
    return _bmSalesReportCache.containsKey(cacheKey);
  }

  Future<void> fetchManagerSalesReport(
      String regionId, DateTime startDate, DateTime endDate) async {
    try {
      final String startDateStr = startDate.toIso8601String();
      final String endDateStr = endDate.toIso8601String();
      final cacheKey = "${regionId}_${startDateStr.split('T')[0]}_${endDateStr.split('T')[0]}";

      // If cached data exists, load it immediately with 0ms UI delay
      if (_bmSalesReportCache.containsKey(cacheKey)) {
        final cachedData = _bmSalesReportCache[cacheKey]!;
        totalSalesAmount = (cachedData['totalSalesAmount'] ?? 0).toDouble();
        depositReturnedAmount = (cachedData['depositReturnedAmount'] ?? 0).toDouble();
        totalSalesByCardAmount = (cachedData['totalSalesByCardAmount'] ?? 0).toDouble();
        totalSalesByCashAmount = (cachedData['totalSalesByCashAmount'] ?? 0).toDouble();
        totalSalesByOnlineAmount = (cachedData['totalSalesByOnlineAmount'] ?? 0).toDouble();
        double couponReceivedCash = (cachedData['couponReceivedCash'] ?? 0).toDouble();
        finalReceivedAmount = cachedData['finalReceivedAmount'] != null
            ? (cachedData['finalReceivedAmount'] as num).toDouble()
            : ((totalSalesByCashAmount +
                    totalSalesByCardAmount +
                    totalSalesByOnlineAmount +
                    couponReceivedCash) -
                depositReturnedAmount.abs());
        isFetchingSalesReport = false;
        notifyListeners();
        return;
      } else {
        isFetchingSalesReport = true;
        totalSalesAmount = 0;
        totalSalesByCashAmount = 0;
        totalSalesByCardAmount = 0;
        totalSalesByOnlineAmount = 0;
        depositReturnedAmount = 0;
        finalReceivedAmount = 0;
        saleByCouponAmount = 0.0;
        notifyListeners();
      }

      final Map<String, String> queryParameters = {
        'regionId': regionId,
        'startDate': startDateStr,
        'endDate': endDateStr,
      };

      final uri =
          Uri.parse("$backendUrl/api/se-or-route-sales-report-head-cashier-bigquery")
              .replace(
        queryParameters: queryParameters,
      );
      print("Branch Manager calling sales overview URL: $uri");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final data = jsonResponse['data'];

          _bmSalesReportCache[cacheKey] = Map<String, dynamic>.from(data);

          totalSalesAmount = (data['totalSalesAmount'] ?? 0).toDouble();
          depositReturnedAmount =
              (data['depositReturnedAmount'] ?? 0).toDouble();
          totalSalesByCardAmount =
              (data['totalSalesByCardAmount'] ?? 0).toDouble();
          totalSalesByCashAmount =
              (data['totalSalesByCashAmount'] ?? 0).toDouble();
          totalSalesByOnlineAmount =
              (data['totalSalesByOnlineAmount'] ?? 0).toDouble();
          double couponReceivedCash =
              (data['couponReceivedCash'] ?? 0).toDouble();

          finalReceivedAmount = data['finalReceivedAmount'] != null
              ? (data['finalReceivedAmount'] as num).toDouble()
              : ((totalSalesByCashAmount +
                      totalSalesByCardAmount +
                      totalSalesByOnlineAmount +
                      couponReceivedCash) -
                  depositReturnedAmount.abs());
        } else {
          throw Exception(
              jsonResponse['message'] ?? "Failed to fetch sales report data");
        }
      } else {
        throw Exception("Server returned status code: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint(" Error in fetchManagerSalesReport: $e");
    } finally {
      isFetchingSalesReport = false;
      notifyListeners();
    }
  }

  String selectedRegionNameForSalesAndStock = "All";
  String selectedRegionIdForSalesAndStock = "all";
  bool isFetchingSalesReportGM = false;
  DateTime? _gmLastFetchedStartDate;
  DateTime? _gmLastFetchedEndDate;
  String? _gmLastFetchedRegionId;
  final Map<String, Map<String, dynamic>> _gmSalesReportCache = {};

  bool hasFetchedSalesReportGM(DateTime startDate, DateTime endDate) {
    final cacheKey =
        "${selectedRegionIdForSalesAndStock}_${startDate.toIso8601String().split('T')[0]}_${endDate.toIso8601String().split('T')[0]}";
    return isFetchingSalesReportGM || _gmSalesReportCache.containsKey(cacheKey);
  }

  void selectRegionForSalesAndStock(String regionName, String regionId) {
    selectedRegionNameForSalesAndStock = regionName;
    selectedRegionIdForSalesAndStock = regionId;
    notifyListeners();

    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    fetchManagerSalesReportGM(firstDate, endDate);
    fetchCurrentStockStatusGM();
  }

  Future<void> fetchManagerSalesReportGM(DateTime startDate, DateTime endDate,
      {String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchManagerSalesReportGM',
    );
    print(
        "🔥 [GM Telemetry] fetchManagerSalesReportGM started (regionId=${regionId ?? selectedRegionIdForSalesAndStock})");

    if (isFetchingSalesReportGM) {
      session.end();
      return;
    }

    try {
      final String startDateStr = startDate.toIso8601String();
      final String endDateStr = endDate.toIso8601String();
      final String effRegionId = regionId ?? selectedRegionIdForSalesAndStock;
      final cacheKey = "${effRegionId}_${startDateStr.split('T')[0]}_${endDateStr.split('T')[0]}";

      if (_gmSalesReportCache.containsKey(cacheKey)) {
        final cachedData = _gmSalesReportCache[cacheKey]!;
        totalSalesAmount = (cachedData['totalSalesAmount'] ?? 0).toDouble();
        depositReturnedAmount = (cachedData['depositReturnedAmount'] ?? 0).toDouble();
        totalSalesByCardAmount = (cachedData['totalSalesByCardAmount'] ?? 0).toDouble();
        totalSalesByCashAmount = (cachedData['totalSalesByCashAmount'] ?? 0).toDouble();
        totalSalesByOnlineAmount = (cachedData['totalSalesByOnlineAmount'] ?? 0).toDouble();
        double couponReceivedCash = (cachedData['couponReceivedCash'] ?? 0).toDouble();
        finalReceivedAmount = cachedData['finalReceivedAmount'] != null
            ? (cachedData['finalReceivedAmount'] as num).toDouble()
            : ((totalSalesByCashAmount +
                    totalSalesByCardAmount +
                    totalSalesByOnlineAmount +
                    couponReceivedCash) -
                depositReturnedAmount.abs());
        isFetchingSalesReportGM = false;
        notifyListeners();
        return;
      } else {
        isFetchingSalesReportGM = true;
        totalSalesAmount = 0;
        totalSalesByCashAmount = 0;
        totalSalesByCardAmount = 0;
        depositReturnedAmount = 0;
        totalSalesByOnlineAmount = 0;
        finalReceivedAmount = 0;
        notifyListeners();
      }

      final Map<String, String> queryParameters = {
        'regionId': effRegionId,
        'startDate': startDateStr,
        'endDate': endDateStr,
      };

      final uri =
          Uri.parse("$backendUrl/api/general-manager/sales-report").replace(
        queryParameters: queryParameters,
      );
      print("GM calling sales report URL: $uri");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final data = jsonResponse['data'];

          _gmSalesReportCache[cacheKey] = Map<String, dynamic>.from(data);

          totalSalesAmount = (data['totalSalesAmount'] ?? 0).toDouble();
          depositReturnedAmount =
              (data['depositReturnedAmount'] ?? 0).toDouble();
          totalSalesByCardAmount =
              (data['totalSalesByCardAmount'] ?? 0).toDouble();
          totalSalesByCashAmount =
              (data['totalSalesByCashAmount'] ?? 0).toDouble();
          totalSalesByOnlineAmount =
              (data['totalSalesByOnlineAmount'] ?? 0).toDouble();
          double couponReceivedCash =
              (data['couponReceivedCash'] ?? 0).toDouble();

          // Total Received Amount matches Head Cashier (HC) dashboard exactly:
          // Cash + Card + Online (Bank) + Coupon Cash − ABS(Deposit Returned)
          finalReceivedAmount = data['finalReceivedAmount'] != null
              ? (data['finalReceivedAmount'] as num).toDouble()
              : ((totalSalesByCashAmount +
                      totalSalesByCardAmount +
                      totalSalesByOnlineAmount +
                      couponReceivedCash) -
                  depositReturnedAmount.abs());

          _gmLastFetchedStartDate = startDate;
          _gmLastFetchedEndDate = endDate;
          _gmLastFetchedRegionId = effRegionId;
          print(
              "✅ [GM Telemetry] fetchManagerSalesReportGM completed: totalSalesAmount=$totalSalesAmount, finalReceivedAmount=$finalReceivedAmount");
        } else {
          throw Exception(
              jsonResponse['message'] ?? "Failed to fetch sales report data");
        }
      } else {
        throw Exception("Server returned status code: ${response.statusCode}");
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ [GM Telemetry] Error in fetchManagerSalesReportGM: $e");
    } finally {
      isFetchingSalesReportGM = false;
      notifyListeners();
      session.end();
    }
  }

  /// report all funtoins .........

  TextEditingController agreementSearchController = TextEditingController();
  String _selectedServiceAgreementFilter = 'New';

  String get selectedServiceAgreementFilter => _selectedServiceAgreementFilter;

  void setSelectedServiceAgreementFilter(String filter, BuildContext context) {
    _selectedServiceAgreementFilter = filter;
    // fetchInitialServiceAgreements();
    notifyListeners();
  }

  DateTime? fromCustomerReportDate;
  DateTime? toCustomerReportDate;

  void selectFromDateCustomerReport(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: fromCustomerReportDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      // Set time to start of the day
      picked = DateTime(picked.year, picked.month, picked.day, 0, 0, 0, 0);

      if (toCustomerReportDate != null &&
          picked.isAfter(toCustomerReportDate!)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('From date cannot be after To date')),
        );
        return;
      }

      fromCustomerReportDate = picked;
      notifyListeners();
    }
  }

  void selectToDateCustomerReport(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: toCustomerReportDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      // Set time to end of the day
      picked = DateTime(picked.year, picked.month, picked.day, 23, 59, 59, 999);

      if (fromCustomerReportDate != null &&
          picked.isBefore(fromCustomerReportDate!)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('To date cannot be before From date')),
        );
        return;
      }

      toCustomerReportDate = picked;
      // filterDate(); // you can call here too if needed
      notifyListeners();
    }
  }

  List<CustomerReportModel> customersReportList = [];
  List<CustomerReportModel> filterCustomersReportList = [];
  void filterDate() {
    filterCustomersReportList = customersReportList.where((order) {
      bool dateMatch = true;

      if ((fromCustomerReportDate != null || toCustomerReportDate != null) &&
          order.followUpDate != null) {
        final orderDate = DateTime(
          order.followUpDate!.year,
          order.followUpDate!.month,
          order.followUpDate!.day,
        );

        final fromDate = fromCustomerReportDate ?? DateTime(2000);
        final toDate = toCustomerReportDate ?? DateTime(2101);

        dateMatch = !orderDate.isBefore(fromDate) && !orderDate.isAfter(toDate);
      } else if (fromCustomerReportDate != null ||
          toCustomerReportDate != null) {
        dateMatch = false;
      }

      print("order: ${order.followUpDate}, match: $dateMatch");
      return dateMatch;
    }).toList();

    print('Filtered count: ${filterCustomersReportList.length}');
  }

  void filterSalesExecutive() {
    filterCustomersReportList = customersReportList.where((order) {
      final salesExecutivematch = selectedValueforreport == "Sales Executive" ||
          ((order.salesman != null && order.salesman.trim().isNotEmpty)
              ? order.salesman.trim().toLowerCase() ==
                  selectedValueforreport.toLowerCase()
              : false);

      return salesExecutivematch;
    }).toList();

    print('Filtered count: ${filterCustomersReportList.length}');
  }

  TextEditingController dsrbottlecontroller = TextEditingController();
  void filterCustomerReport() {
    filterCustomersReportList = customersReportList.where((order) {
      final statusmatch = selectedCustomerStatusForReport == "Active" ||
          (order.vacationStatus?.trim().toLowerCase() ?? '') ==
              selectedCustomerStatusForReport.toLowerCase();

      final regionMatch = selectedRegionForCustomerReport == "All" ||
          (order.region?.trim().toLowerCase() ?? '') ==
              selectedRegionForCustomerReport.toLowerCase();

      final dsrBottleMatch = dsrbottlecontroller == null ||
          dsrbottlecontroller.text.trim().isEmpty ||
          order.dsrBottles?.toString().trim() ==
              dsrbottlecontroller.text.trim();

      final servicedaysatus = selectedServiceDayForReport == "Service Day" ||
          order.serviceDay.any((day) =>
              day.toString().trim().toLowerCase() ==
              selectedServiceDayForReport.trim().toLowerCase());

      final routeMatch = _selectedRouteNoForReport == null ||
          _selectedRouteNoForReport.trim().isEmpty ||
          (order.route?.trim().toLowerCase() ?? '') ==
              _selectedRouteNoForReport.trim().toLowerCase();

      final match = statusmatch &&
          regionMatch &&
          routeMatch &&
          servicedaysatus &&
          dsrBottleMatch;

      if (match) {
        print("✅ Matched Order - Name: ${order.customerName}");
        print("  Status Match: $statusmatch");
        print("  Region Match: $regionMatch");
        print("  Route Match: $routeMatch");
        print("  Service Day Match: $servicedaysatus");
        print("  Bottle Match: $dsrBottleMatch");
      }

      return match;
    }).toList();

    print('🧮 Filtered orders count: ${filterCustomersReportList.length}');
    notifyListeners();
  }

  int _selectedIndex = 0;
  String _selectedCity = 'All';

  int get selectedIndex => _selectedIndex;

  String get selectedCity => _selectedCity;
  DateTime? _lastFilterTime;
  void setSelectedIndex(int index) {
    _selectedIndex = index;
    getFilteredStaffList(addStaffDetailsList, false, index);
    notifyListeners();
  }

  List<StaffDetailsClass> addStaffDetailsList = [];
  List<StaffDetailsClass> filteredStaffList = [];
  List<StaffDetailsClass> getFilteredStaffList(
    List<StaffDetailsClass> staffList,
    bool activeCustomer,
    int selectedIndex,
  ) {
    // Debounce: skip if called within 300ms
    final now = DateTime.now();
    if (_lastFilterTime != null &&
        now.difference(_lastFilterTime!).inMilliseconds < 300) {
      print('Debouncing filter call for index=$selectedIndex, timestamp=$now');
      return filteredStaffList;
    }
    _lastFilterTime = now;
    filteredStaffList.clear();
    print('getFilteredStaffList called: selectedIndex=$selectedIndex, '
        'activeCustomer=$activeCustomer, timestamp=$now, inputListCount=${staffList.length}');

    final newFilteredList = staffList.where((staff) {
      // Handle null values and convert to lowercase for consistent comparison
      String activeCustomerValue = staff.activeCustomer?.toLowerCase() ?? "";
      String vacationCustomerValue =
          staff.vacationCustomer?.toLowerCase() ?? "";

      // Determine statusMatch based on selectedIndex
      bool statusMatch = selectedIndex == 0
          ? activeCustomerValue == "yes" // Active filter
          : selectedIndex == 1
              ? vacationCustomerValue == "on vacation" // Vacation filter
              : false; // Default case for unexpected selectedIndex

      // Ensure activeCustomerMatch respects activeCustomer parameter
      bool activeCustomerMatch = activeCustomer
          ? activeCustomerValue == "yes" && !staff.isDeactivated
          : !staff.isDeactivated;

      // Debugging log
      print(
          'Checking: ${staff.staffName}, isDeactivated: ${staff.isDeactivated}, '
          'activeCustomerMatch: $activeCustomerMatch, statusMatch: $statusMatch, '
          'activeCustomerValue: $activeCustomerValue, vacationCustomerValue: $vacationCustomerValue');

      return statusMatch && activeCustomerMatch;
    }).toList();

    // Compare lists by content (staff IDs or names for simplicity)
    bool listsDiffer = filteredStaffList.length != newFilteredList.length ||
        filteredStaffList.asMap().entries.any((entry) {
          int i = entry.key;
          if (i >= newFilteredList.length) return true;
          return filteredStaffList[i].staffName != newFilteredList[i].staffName;
        });

    if (listsDiffer) {
      filteredStaffList = newFilteredList;
      filteredStaffList = filteredStaffList;
      print('Filtered staff count: ${filteredStaffList.length}');
      print('Filtered staff count: ${filteredStaffList.length}');
      print(
          'Filtered staff: ${filteredStaffList.map((s) => s.staffName).toList()}');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        print(
            'Notifying listeners for filtered list update, selectedIndex=$selectedIndex');
        notifyListeners();
      });
    } else {
      print('No change in filtered list, skipping notifyListeners');
    }

    return filteredStaffList;
  }

  void setSelectedStaffIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  TextEditingController searchControllerforCustomerReport =
      TextEditingController();

  TextEditingController searchCustomerController = TextEditingController();
  TextEditingController searchPhoneOrderController = TextEditingController();
  TextEditingController searchRouteController = TextEditingController();
  int customersPageSize = 10;
  int customersCurrentPageIndex = 0;
  int customersTotalPages = 0;
  int customersDocCount = 0;
  TextEditingController searchControllerProduct = TextEditingController();
  void refreshCustomerReport() {
    _selectedRouteNoForReport = '';
    selectedRegionForCustomerReport = '';
    _selectedCity = '';
    selectedCustomerStatus = '';
    selectedCustomerTypeForReport = '';
    selectedValueforreport = '';
    selectedServiceDayForReport = '';
    fromCustomerReportDate = null;
    toCustomerReportDate = null;
    searchControllerforCustomerReport.clear();
    searchCustomerController.clear();
    dsrbottlecontroller.clear();
    filterCustomersReportList.clear();
    customersReportList.clear();
    customersCurrentPageIndex = 0;
    customersTotalPages = 0;
    customersDocCount = 0;
    isUsingAlgolia = false;
    notifyListeners();
  }

  List<dynamic> drivers = [];
  List<dynamic> SalesExecutive = [];
  List<dynamic> Salesman = [];
  String selectedRegionForCustomerReport = 'Region';
  List<String> availableRoutes = [];
  void onRegionChangedServiceAgreement(String region) {
    selectedRegionForCustomerReport = region;
    fetchAndAddSalesManNames();
    notifyListeners();
    print('$selectedRegionForCustomerReport regionnnn');
  }

  List<Map<String, String>> salesMan = [];
  Map<String, String>? selectedSalesMans;
  void setSelectedSalesMan(Map<String, String> value) {
    selectedSalesMans = value;
    notifyListeners();
    print('Selected Sales Executive: ${value['name']} (${value['id']})');
  }

  Future<void> fetchAndAddSalesManNames() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAndAddSalesManNames',
    );
    try {
      Query query = FirebaseFirestore.instance.collection('STAFF_DETAILS');

      if (selectedRegionForCustomerReport != 'Region' &&
          selectedRegionForCustomerReport != 'All') {
        query = query.where('STAFF_REGION',
            isEqualTo: selectedRegionForCustomerReport);
      }

      // query = query.where('STAFF_JOB_ROLE', isEqualTo: 'Salesman');

      final querySnapshot = await query.get();
      session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);
      salesMan = querySnapshot.docs
          .map((doc) {
            return {
              'id': (doc.data() as Map<String, dynamic>)
                      .containsKey('STAFF_EMPLOYEE_ID')
                  ? doc['STAFF_EMPLOYEE_ID']?.toString() ?? ''
                  : '',
              'name': doc['STAFF_NAME']?.toString() ?? '',
            };
          })
          .where((item) => item['name']!.isNotEmpty)
          .toList();
      salesManNames = [
        'Salesman',
        ...querySnapshot.docs
            .map((doc) => doc['STAFF_NAME']?.toString() ?? '')
            .where((name) => name.isNotEmpty)
      ];
      notifyListeners();
      print('Filtered Sales Executives: $salesManNames');
    } catch (e) {
      print('Error fetching filtered sales executives: $e');
      salesManNames = [];
    } finally {
      session.end();
    }
  }

  String _selectedRouteNoForReport = 'Route';

  String get selectedRouteNoForReport => _selectedRouteNoForReport;
  String _selectedRegionName = "";

  String get selectedRegionName => _selectedRegionName;

  void setSelectedRegion(String? regionName) {
    _selectedRouteNoForReport = "";
    _selectedRegionName = regionName ?? "All";
    notifyListeners();
  }

  void setSelectedRouteForCustomerReport(String route) {
    TextEditingController routeNumberController = TextEditingController();
    routeNumberController.clear();
    _selectedRouteNoForReport = route;
    onFilterChanged(newRegionId: selectedRegionName, route: route);
    notifyListeners();
  }

  String? editingRegionId; //editing an existing region or adding a new one.
  String? selectedRegionId;
  TextEditingController regionNameController = TextEditingController();
  void editRegionForAdmin(BuildContext context, String regionId) {
    final session = FirestoreLogger.I.startSession(
      functionName: 'editRegionForAdmin',
    );
    db.collection("REGIONS").doc(regionId).get().then(
      (value) {
        session.trackRead('REGIONS', 'query', value.exists ? 1 : 0);
        Map<dynamic, dynamic> region = value.data() as Map;
        if (value.exists) {
          regionNameController.text = region["REGION_NAME"].toString();
          editingRegionId = regionId;
        }
      },
    );
    session.end();
  }

  Map<String, int> staffRoleCounts = {};
  Map<String, int> regionCount = {};
  List<String> availableStaffRoles = [];
  List<String> availableRegions = [];
  String selectedStaffRole = 'All';
  String selectedRegionIds = '';

  ///fetch staff section
  String selectedStatuss = 'Active';
  void setActiveVaction(String status) {
    selectedStatuss = status;
    fetchStaffDetails(
        staffRole: selectedStaffRole,
        regionId: selectedRegionId,
        status: selectedStatuss,
        staffRoute: _selectedRouteNoForReport);
    notifyListeners();
  }

  bool isStaffLoading = false;
  List<String> sectionOptions = [
    "Section A",
    "Section B",
  ];
  String selectedSection = "";
  bool showSectionDropdown = false;
  List<List<DocumentSnapshot>> staffPages = [];
  int staffCurrentPageIndex = 0;
  DocumentSnapshot? staffLastDocument;

  int _totalStaffDocCount = 0;

  int get totalStaffDocCount => _totalStaffDocCount;
  int staffDocCount = 0;
  final int staffPageSize = 10;
  int totalPages = 0;
  int totalStaffCount = 0;
  // Pagination
  int staffTotalPages = 0;
  List<StaffDetailsClass> staffList = [];

  /// Process documents efficiently
  Future<void> _processStaffDocs(List<DocumentSnapshot> docs) async {
    staffList = docs.map((doc) {
      final map = doc.data() as Map<String, dynamic>;
      return StaffDetailsClass.fromMap(map);
    }).toList();

    filteredStaffList = List.from(staffList);
    notifyListeners();
  }

  TextEditingController searchStaffController = TextEditingController();
  Query _applyFilters(Query query) {
    // 🔹 1. Region Filter (skip only if 'All')
    if (selectedRegionId != null &&
        selectedRegionId!.isNotEmpty &&
        selectedRegionId != 'All') {
      query = query.where("STAFF_REGION", isEqualTo: selectedRegionId);
    }

    // 🔹 2. Staff Role Filter
    if (selectedStaffRole != null &&
        selectedStaffRole.isNotEmpty &&
        selectedStaffRole != 'All') {
      query = query.where("STAFF_JOB_ROLE", isEqualTo: selectedStaffRole);
    }

    // 🔹 3. Route Filter (ALWAYS WORKS even if region = All)
    if (selectedRouteNoForReport.trim().isNotEmpty) {
      query = query.where(
        "STAFF_ROUTE",
        arrayContains: selectedRouteNoForReport,
      );
    }

    // 🔹 4. Status Filter
    if (selectedStatuss != null && selectedStatuss.isNotEmpty) {
      query = query.where(
        "STATUS",
        isEqualTo: selectedStatuss == 'Active' ? 'ACTIVE' : 'VACATION',
      );
    }

    // 🔹 5. Search Filter (optional)
    final searchText = searchStaffController.text.toLowerCase().trim();
    if (searchText.isNotEmpty) {
      query = query.where("SEARCHABLE_FIELD", arrayContains: searchText);
    }

    return query;
  }

  Future<void> fetchStaffDetails({
    String? regionId,
    String? staffRole,
    String? staffRoute,
    String? status,
  }) async {
    isStaffLoading = true;
    notifyListeners();

    // update selected filters
    selectedRegionId = regionId ?? 'All';
    _selectedRegionName = regionId ?? 'All';
    selectedStaffRole = staffRole ?? 'All';
    _selectedRouteNoForReport = staffRoute ?? '';
    selectedStatuss = status ?? 'Active';

    try {
      // reset pagination
      staffPages.clear();
      staffCurrentPageIndex = 0;
      staffLastDocument = null;

      // base query with filters
      Query baseQuery = db
          .collection("STAFF_DETAILS")
          .orderBy("ADDED_TIME", descending: true);
      baseQuery = _applyFilters(baseQuery);

      // count query should also use filters ✅
      Query countQuery = db.collection("STAFF_DETAILS");
      countQuery = _applyFilters(countQuery);

      // get total count for filtered results ✅
      final snapshotCount =
          await countQuery.count().get(source: AggregateSource.server);
      staffDocCount = snapshotCount.count!;

      // first page
      final snapshot = await baseQuery.limit(staffPageSize).get();
      if (snapshot.docs.isNotEmpty) {
        staffPages = [snapshot.docs];
        staffCurrentPageIndex = 0;
        staffLastDocument = snapshot.docs.last;
        await _processStaffDocs(snapshot.docs);
      } else {
        staffList.clear();
        filteredStaffList.clear();
      }
    } catch (e, st) {
      debugPrint('Error fetching staff: $e\n$st');
    } finally {
      isStaffLoading = false;
      notifyListeners();
    }
  }

  /// Filter change handler
  void onFilterChanged(
      {String? newRegionId,
      String? newStaffRole,
      String? newStatus,
      String? route}) {
    if (newRegionId != null) selectedRegionId = newRegionId;
    if (newStaffRole != null) selectedStaffRole = newStaffRole;
    if (newStatus != null) selectedStatuss = newStatus;
    if (route != null) _selectedRouteNoForReport = route;

    // Refresh staff list
    fetchStaffDetails(
      regionId: selectedRegionId,
      staffRole: selectedStaffRole,
      status: selectedStatuss,
      staffRoute: _selectedRouteNoForReport,
    );
  }

  Map<String, int> statusCounts = {};
  Map<String, int> regionCountss = {};

  /// Get counts for UI
  List<LocationsModel> locationsModelList = [];

  String _selectedRegions = 'All';

  String get selectedRegions => _selectedRegions;

  // String selectedRoute = "";
  String selectedBuildRoute = "";
  int getRegionCount(String regionId) => regionCounts[regionId] ?? 0;
  int getStaffRoleCount(String role) => staffRoleCounts[role] ?? 0;
  int getStatusCount(String status) => statusCounts[status] ?? 0;
  int getCurrentFilteredStaffCounts() => staffDocCount;
  void setSelectedRouteForRoutes(String route) {
    _selectedRouteNoForReport = route;
    fetchAdminRoutes();
    notifyListeners();
  }

  ///-----Get Count for Each Region
  Map<String, int> get regionCounts {
    Map<String, int> countMap = {};
    for (var location in locationsModelList) {
      countMap[location.regionName] = (countMap[location.regionName] ?? 0) + 1;
    }
    return countMap;
  }

  List<List<DocumentSnapshot>> routePages = [];
  int routeCurrentPageIndex = 0;
  DocumentSnapshot? routeLastDocument;
  int _totalRouteDocCount = 0;
  int get totalRouteDocCount => _totalRouteDocCount;
  int routeDocCount = 0;
  final int routePageSize = 5;
  Query _applyRouteFilters(Query query) {
    if (selectedRegions != 'All' && selectedRegions.isNotEmpty) {
      query = query.where("REGION_NAME", isEqualTo: selectedRegions);
    }
    if (selectedRouteNoForReport != 'All' &&
        selectedRouteNoForReport != 'Route' &&
        selectedRouteNoForReport.isNotEmpty) {
      query = query.where("ROUTE_NO", isEqualTo: selectedRouteNoForReport);
    }

    // // Search filter (optional)
    // final searchText = searchStaffController.text.toLowerCase().trim();
    // if (searchText.isNotEmpty) {
    //   print(
    //     'Applying search filter: SEARCHABLE_FIELD arrayContains "$searchText"',
    //   );
    //   query = query.where("SEARCHABLE_FIELD", arrayContains: searchText);
    // } else {
    //   print('No search filter applied');
    // }

    return query;
  }

  List<AdminViewRoutesModel> filteradminViewRoutesList = [];
  List<AdminViewRoutesModel> adminViewRoutesList = [];
  DocumentSnapshot? _lastRouteDoc;
  bool _hasMoreRoutes = true;
  Future<List<dynamic>> getStaffNamesByRole(
    String regionId,
    String role,
    String routeno,
  ) async {
    final sesion = FirestoreLogger.I.startSession(
      functionName: 'getStaffNamesByRole',
    );
    try {
      final staffSnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_ROUTE', arrayContains: routeno)
          .where('STAFF_JOB_ROLE', isEqualTo: role)
          .get();

      if (staffSnapshot.docs.isEmpty) return [];
      sesion.trackRead('STAFF_DETAILS', 'query', staffSnapshot.docs.length);

      return staffSnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        final base64String = data['STAFF_IMAGE_BASE64'];
        final hasBase64 = base64String != null && base64String.isNotEmpty;

        // ✅ Common data for all roles
        final staffMap = {
          'id': doc.id,
          'staffId': data['STAFF_ID'] ?? '',
          'name': data['STAFF_NAME'] ?? '',
          'phone': data['STAFF_PHONE_NUMBER'] ?? '',
          'whatsapp': data['STAFF_WHATSAPP_NUMBER'] ?? '',
          'routes': List<String>.from(data['STAFF_ROUTE'] ?? []),
          'routeIds': List<String>.from(data['STAFF_ROUTE_ID'] ?? []),
          'empid': data['STAFF_EMPLOYEE_ID'] ?? '',
          'image': data['STAFF_IMAGE'] ?? '',
          'imageBytes': hasBase64 ? base64Decode(base64String) : null,
          'jobRole': data['STAFF_JOB_ROLE'] ?? '',
          'region_id': data['STAFF_REGION_ID'] ?? '',
          'regionName': data['STAFF_REGION'] ?? '',
          'emaratedID': data['STAFF_EMIRATES_ID'] ?? '',
          'creditLimit': (data['CREDIT_LIMIT'] ?? 0).toDouble(),
          'section': data['SECTION'] ?? '',
        };

        // ✅ Add extra fields only for Drivers
        if (role == "Driver") {
          staffMap.addAll({
            'TRANSFER_TO_ROUTE_NUMBER': data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            'TRANSFER_TO_ROUTE_ID': data['TRANSFER_TO_ROUTE_ID'] ?? '',
            'ACTIVE_CUSTOMER': data['ACTIVE_CUSTOMER'] ?? 'NO',
            'VACATION_STATUS': data['VACATION_STATUS'] ?? '',
            'ADDED_TIME': data['ADDED_TIME'],
            'STAFF_LATITUDE': data['STAFF_LATITUDE']?.toString() ?? '',
            'STAFF_LONGITUDE': data['STAFF_LONGITUDE']?.toString() ?? '',
            'STAFF_IMAGE_BASE64': base64String ?? '',
          });
        }

        return staffMap;
      }).toList();
    } catch (e, stackTrace) {
      print('Error in getStaffNamesByRole: $e');
      print(stackTrace);
      return [];
    } finally {
      sesion.end();
    }
  }

  List<CustomerModel> buildingNames = [];
  Map<String, List<CustomerModel>> floorsByBuilding = {};
  Future<List<CustomerModel>> getbuildingsnames(
    String routeno,
    String regionId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getbuildingsnames',
    );
    if (kDebugMode) {
      print('Fetching buildings for routeNo: $routeno, regionId: $regionId');
    }

    try {
      if (regionId.isEmpty || routeno.isEmpty) {
        print('Invalid input: regionId or routeNo is empty');
        buildingNames.clear();
        floorsByBuilding.clear();
        notifyListeners();
        return [];
      }

      buildingNames.clear();
      floorsByBuilding.clear();
      notifyListeners();

      final customersSnapshot = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeno)
          .get();
      session.trackRead('CUSTOMERS', 'query', customersSnapshot.docs.length);

      if (customersSnapshot.docs.isEmpty) {
        print('No customers found for region: $regionId, routeNo: $routeno');
        notifyListeners();
        return [];
      }

      final Map<String, CustomerModel> uniqueBuildingsMap = {};

      for (final doc in customersSnapshot.docs) {
        try {
          final data = doc.data() as Map<String, dynamic>;
          final customer = CustomerModel.fromJson(data);

          final buildingId = customer.buildingId ?? '';
          if (buildingId.isEmpty) {
            continue;
          }

          floorsByBuilding.putIfAbsent(buildingId, () => []);
          floorsByBuilding[buildingId]!.add(customer);

          uniqueBuildingsMap.putIfAbsent(buildingId, () => customer);
        } catch (e) {
          print('Error processing customer document: ${doc.id}, error: $e');
        }
      }

      buildingNames = uniqueBuildingsMap.values.toList();

      if (buildingNames.isEmpty) {
        if (kDebugMode) {
          print('No building names found for routeNo: $routeno');
        }
      } else {
        if (kDebugMode) {
          print('✅ Buildings fetched successfully (${buildingNames.length})');
        }
        for (final customer in buildingNames) {
          if (kDebugMode) {
            print(
              'Building ID: ${customer.buildingId ?? 'N/A'}, '
              'Building Name: ${customer.buildingName ?? 'N/A'}, '
              'Route: ${customer.routeNumber ?? 'N/A'}',
            );
          }
        }
      }

      notifyListeners();
      return buildingNames;
    } catch (e, stackTrace) {
      print('Error fetching buildings: $e');
      print(stackTrace);
      notifyListeners();
      return [];
    } finally {
      session.end();
    }
  }

  Future<List<dynamic>> getbuildingList(String regionId, String routeno) async {
    final buildingSnapshot = await db
        .collection('BUILDINGS')
        .where('REGION_ID', isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeno)
        .get();
    return buildingSnapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      Uint8List? imageBytes;

      return {
        'id': doc.id,
        'name': data['BUILDING_NAME'] ?? '',
      };
    }).toList();
  }

  Future<List<dynamic>> getCustomersList(
    String regionId,
    String routeno,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomersList',
    );
    try {
      if (regionId.isEmpty || routeno.isEmpty) {
        print(' Invalid input: regionId or routeNo is empty');
        return [];
      }

      final customerSnapshot = await db
          .collection('CUSTOMERS')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeno)
          .get();

      session.trackRead('CUSTOMERS', 'query', customerSnapshot.docs.length);

      if (customerSnapshot.docs.isEmpty) {
        if (kDebugMode) {
          print(' No customers found for region: $regionId, routeNo: $routeno');
        }
        return [];
      }

      return customerSnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'id': doc.id,
          'name': data['CUSTOMER_NAME'] ?? '',
        };
      }).toList();
    } catch (e, stackTrace) {
      print('Error fetching customers list: $e');
      print(stackTrace);
      return [];
    } finally {
      session.end();
    }
  }

  TextEditingController searchControllerRoutes = TextEditingController();
  Future<void> _processRouteDocs(List<DocumentSnapshot> docs) async {
    if (kDebugMode) {
      print("📦 Processing ${docs.length} route documents...");
    }

    adminViewRoutesList.clear();

    if (docs.isEmpty) {
      filteradminViewRoutesList.clear();
      notifyListeners();
      return;
    }

    try {
      final routeFutures = docs.map((doc) async {
        final routeData = doc.data() as Map<String, dynamic>;
        final regionIdFromDoc = routeData['REGION_ID'];
        final routeno = routeData['ROUTE_NO'];

        final addedDate = routeData['ADDED_DATE'] != null
            ? (routeData['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        final results = await Future.wait([
          getStaffNamesByRole(regionIdFromDoc, 'Driver', routeno),
          getStaffNamesByRole(regionIdFromDoc, 'Salesman', routeno),
          getStaffNamesByRole(regionIdFromDoc, 'Sales Executive', routeno),
          getbuildingsnames(routeno, regionIdFromDoc),
          getbuildingList(regionIdFromDoc, routeno),
          getCustomersList(regionIdFromDoc, routeno),
        ]);

        return AdminViewRoutesModel(
          regionIdFromDoc,
          routeData['ROUTE_NAME'] ?? "",
          routeData['ROUTE_ID'] ?? "",
          routeData['REGION_ID'] ?? "",
          routeData['REGION_NAME'] ?? "",
          routeData['ROUTE_NO'] ?? "",
          addedDate,
          results[0],
          results[1],
          results[2],
          results[3],
          results[4],
          results[5],
        );
      }).toList();

      final fetchedRoutes = await Future.wait(routeFutures);

      adminViewRoutesList.addAll(fetchedRoutes);
      filteradminViewRoutesList = List.from(adminViewRoutesList);

      if (kDebugMode) {
        print("✅ adminViewRoutesList: ${adminViewRoutesList.length}");
      }

      notifyListeners();
    } catch (e, st) {
      debugPrint("❌ Error processing route docs: $e\n$st");
    }
  }

  Future<void> fetchAdminRoutes() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAdminRoutes',
    );
    isLoadingRoutes = true;
    notifyListeners();

    try {
      // Reset pagination
      routePages.clear();
      routeCurrentPageIndex = 0;
      routeLastDocument = null;

      Query baseQuery =
          db.collection("ROUTES").orderBy("ADDED_DATE", descending: true);

      baseQuery = _applyRouteFilters(baseQuery);

      Query countSnap = db.collection("ROUTES");
      countSnap = _applyRouteFilters(countSnap);
      final snapshotCount =
          await countSnap.count().get(source: AggregateSource.server);
      _totalRouteDocCount = snapshotCount.count!;
      routeDocCount = _totalRouteDocCount;

      if (kDebugMode) print("✅ Total route count: $_totalRouteDocCount");

      // Fetch first page
      final snapshot = await baseQuery.limit(routePageSize).get();
      session.trackRead('ROUTES', 'query', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        routePages = [snapshot.docs];
        routeCurrentPageIndex = 0;
        routeLastDocument = snapshot.docs.last;
        await _processRouteDocs(snapshot.docs);
      } else {
        adminViewRoutesList.clear();
        filteradminViewRoutesList.clear();
      }
    } catch (e, st) {
      debugPrint("❌ Error fetching routes: $e\n$st");
    } finally {
      isLoadingRoutes = false;
      notifyListeners();
      session.end();
    }
  }

  String selectedCustomerTypeForReport = 'Customer Type';

  void setSelecteedCustomerTypeForCustomerReport(String type) {
    selectedCustomerTypeForReport = type;
    notifyListeners();
  }

  String? selectedComplaintTypeForReport;

  void setSelectedComplaintTypeForReport(String type) {
    selectedComplaintTypeForReport = type;
    notifyListeners();
  }

  String selectedProductForReport = 'Product';

  void setSelectedProductForReport(String type) {
    selectedProductForReport = type;
    notifyListeners();
  }

  String selectedServiceDayForReport = 'Service Day';

  void setSelectedServiceDayForCustomerReport(String type) {
    selectedServiceDayForReport = type;
    notifyListeners();
  }

  String selectedCustomerStatus = '';

  void setSelectedCustomerStatus(String type) {
    selectedCustomerStatus = type;
    notifyListeners();
  }

  String selectedProductForServiceAgreementReport = 'Products';

  void setSelectedProductServiceAgreementReport(String type) {
    selectedProductForServiceAgreementReport = type;
    notifyListeners();
  }

  String selectedStaffTypeReport = 'Staff Type';

  void setSelectedStaffTypeReport(String type) {
    selectedStaffTypeReport = type;
    notifyListeners();
  }

  String selectedCustomerStatusForReport = 'Active';

  void setSelectedCustomerStatusForReport(String type) {
    selectedCustomerStatusForReport = type;
    notifyListeners();
  }

  List<String> options = [];
  String selectedValueforreport = '';

  void updateSelectedValue(String value) {
    selectedValueforreport = value;
    // filterSalesExecutive();
    notifyListeners();
  }

  String selectedSalesMan = '';
  List<String> salesManNames = [];
  List<RouteDetails> routeDetailsList = [];
  List<RouteDetails> _filteredRoutes = [];

  String? locationId;
  List<LocationsModel> locationDetailsList = [];
  List<String> getRoutesByRegion(BuildContext context, String region) {
    print('Region: $region');
    if (region == 'All') {
      final allRoutes = routeDetailsList.map((route) => route.routeNo).toList();

      return allRoutes;
    }

    if (region.isEmpty) {
      return [];
    } else {
      final routes = routeDetailsList
          .where((route) => route.region == region)
          .map((route) => route.routeNo)
          .toList();

      print('Filtered Routes: $routes');
      return routes;
    }
  }

  List<String> getLocationByRoute(BuildContext context, String route) {
    // Print for debugging
    print("Getting locations for route: $route");
    print("Available locations: ${locationDetailsList.length}");

    if (route.isEmpty) {
      return [];
    } else {
      // Filter locations by the selected route
      List<String> locations = locationDetailsList
          .where((location) => location.routeNo == route)
          .map((location) => location.locationName)
          .toList();

      // Print filtered locations for debugging
      print("Filtered locations: $locations");
      return locations;
    }
  }

  Future<void> loadLocationsForRoute(String route) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadLocationsForRoute',
    );
    if (route.isEmpty) return;

    try {
      print("Loading locations for route: $route");

      var value = await db
          .collection("LOCATIONS")
          .where("LOCATION_ROUTE", isEqualTo: route)
          .get();
      session.trackRead('LOCATIONS', 'query', value.docs.length);

      locationDetailsList.clear();

      for (var element in value.docs) {
        Map<String, dynamic> loc = element.data();
        DateTime? createdDate;
        if (loc["ADDED_DATE"] is Timestamp) {
          createdDate = (loc["ADDED_DATE"] as Timestamp).toDate();
        } else if (loc["ADDED_DATE"] is String) {
          createdDate = DateTime.tryParse(loc["ADDED_DATE"]);
        }
        locationDetailsList.add(LocationsModel(
            element.id,
            loc["LOCATION_NAME"].toString(),
            loc["LOCATION_REGION"].toString(),
            loc["LOCATION_REGION_ID"].toString(),
            loc["LOCATION_ROUTE_ID"].toString(),
            loc["LOCATION_ROUTE"].toString(),
            createdDate));
      }

      print("Loaded ${locationDetailsList.length} locations for route $route");
      notifyListeners();
    } catch (e) {
      print("Error loading locations for route: $e");
    } finally {
      session.end();
    }
  }

  String _selectedLocRegion = '';
  String _selectedLocationRegionId = '';

  TextEditingController locationNameController = TextEditingController();
  bool isLoadingAddLocation = false;
  String _selectedLocRoute = '';
  String _selectedLocationRouteId = '';
  String get selectedLocRoute => _selectedLocRoute;
  String get selectedLocationRouteId => _selectedLocationRouteId;
  List<LocationsModel> _filteredLocationsModelList = [];
  void clearLocationsForAdmin() {
    locationNameController.clear();
    _selectedLocRoute = "";
    _selectedLocRegion = "";
    isLoadingAddLocation = false;
    notifyListeners();
  }

  void initializeFilteredList() {
    if (_filteredLocationsModelList.isEmpty) {
      _filteredLocationsModelList = List.from(locationsModelList);
    }
  }

  List<LocationsModel> get filteredLocationsModelList {
    // Initialize if empty
    if (_filteredLocationsModelList.isEmpty) {
      initializeFilteredList();
    }
    return _filteredLocationsModelList;
  }

  List<String> getRouteNumbers(BuildContext context, String selectedRegion) {
    // Fix: Use the parameter selectedRegion instead of the class property
    if (selectedRegion == "All") {
      // If "All" is selected, return all routes
      return routeDetailsList.map((route) => route.routeNo).toList();
    } else {
      // Otherwise filter by the selected region
      return routeDetailsList
          .where((route) => route.region == selectedRegion)
          .map((route) => route.routeNo)
          .toList();
    }
  }

  void setSelectedLocRegions(String region, BuildContext context) {
    _selectedRegions = region;
    filteredRoutes = getRouteNumbers(context, region).cast<RouteClassBm>();
    _selectedRouteNoForReport = "";
    if (kDebugMode) {
      print(_selectedRegions + "region name");
      print(filteredLocationsModelList.length.toString() + "countddd name");
    }
    notifyListeners();
  }

  Future<void> addLocationsForAdmin(
      BuildContext context, String from, String oldId, String addedBy) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addLocationsForAdmin',
    );
    try {
      isLoadingAddLocation = true;
      notifyListeners();

      String id = oldId;
      HashMap<String, Object> addLoc = HashMap();
      final locationName = locationNameController.text.trim();
      final newLocationNormalized =
          locationName.toLowerCase().replaceAll(' ', '');

      // Check for duplicates (same region + same route)
      final duplicateExists = locationsModelList.any((loc) =>
          loc.locationName.toLowerCase().replaceAll(' ', '') ==
              newLocationNormalized &&
          loc.regionId == _selectedLocationRegionId &&
          loc.routeId == _selectedLocationRouteId &&
          (from == "NEW" || loc.locationId != oldId));

      if (duplicateExists) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text_Widget(
                text:
                    "This location already exists in the selected region and route",
                fontSize: 16),
            // backgroundColor: Colors.red,
          ),
        );
        return; // stop adding duplicate
      }

      if (from == "NEW") {
        id = DateTime.now().microsecondsSinceEpoch.toString();
        addLoc["LOCATION_ID"] = "L$id";
        addLoc["ADDED_DATE"] = DateTime.now();
      }

      addLoc["LOCATION_NAME"] = locationName;
      // addLoc["LOCATION_NAME_LOWER_CASE"] = locationName.toLowerCase();
      addLoc["LOCATION_REGION"] = _selectedLocRegion;
      addLoc["LOCATION_REGION_ID"] = _selectedLocationRegionId;
      addLoc["LOCATION_ROUTE"] = _selectedLocRoute;
      addLoc["LOCATION_ROUTE_ID"] = _selectedLocationRouteId;
      addLoc["ADDED_BY"] = addedBy;

      // Use async/await to ensure proper synchronization
      await db
          .collection("LOCATIONS")
          .doc(id)
          .set(addLoc, SetOptions(merge: true));
      session.trackWrite('LOCATIONS', 'doc', 1);
      final newLocation = LocationsModel(
          id,
          locationNameController.text.trim(),
          _selectedLocRegion,
          _selectedLocationRegionId,
          _selectedLocationRouteId,
          _selectedLocRoute,
          DateTime.now());
      if (from == "NEW") {
        // locationsModelList.insert(0, newLocation);
        // Only insert in filtered list if it matches current region filter
        if (_selectedRegions == "All" ||
            _selectedRegions == _selectedLocRegion) {
          _filteredLocationsModelList.insert(0, newLocation);
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            "Location added successfully",
          ),
          // backgroundColor: Colors.green,
        ));
      } else {
        await db
            .collection("LOCATIONS")
            .doc(oldId)
            .collection("LOGS")
            .doc(DateTime.now().microsecondsSinceEpoch.toString())
            .set({
          "EDITED_BY": addedBy,
          "EDITED_TIME": DateTime.now(),
        }, SetOptions(merge: true));
        session.trackWrite('LOCATIONS', 'doc', 1);

        // Update local list instead of fetching entire collection
        final index =
            locationsModelList.indexWhere((e) => e.locationId == oldId);
        if (index != -1) {
          locationsModelList[index] = newLocation;
        }
        final filteredIndex = _filteredLocationsModelList
            .indexWhere((e) => e.locationId == oldId);
        if (filteredIndex != -1) {
          _filteredLocationsModelList[filteredIndex] = newLocation;
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("Location edited successfully"),
          // backgroundColor: Colors.green,
        ));
      }

      back(context);
      if (from == "NEW") {
        _selectedRegions = "All";
      }
      clearLocationsForAdmin();

      notifyListeners();
    } catch (e) {
      print("❌ Error in addLocationsForAdmin: $e");
    } finally {
      isLoadingAddLocation = false;
      notifyListeners();
      session.end();
    }
  }

  bool isLoadingServiceAgreements = false;
  bool isUsingAlgoliaForAgreements = false;
  bool hasActiveAgreementFilters({
    String? queryText,
    String? regionQuery,
    String? salesManQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
    String? productName,
    String? staffType,
    String? serviceAgreementType,
  }) {
    return [
      queryText,
      regionQuery,
      salesManQuery,
      customerTypeQuery,
      serviceDayQuery,
      routeNumber,
      fromDate,
      toDate,
      productName,
      staffType,
      serviceAgreementType,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  String? selectedActivityRegionn;
  String? selectedActivityComplaintt;

  int pendingTaskPageSize = 10;

  DocumentSnapshot? pendingTaskLastDocument;
  List<List<DocumentSnapshot>> pendingTaskPages = [];
  int pendingTaskCurrentPageIndex = 0;
  bool isLoadingFetchPendingTask = false;
  int pendingTaskDocCount = 0;
  int serviceAgreementPageSize = 10;
  int serviceAgreementCurrentPageIndex = 0;
  int serviceAgreementTotalPages = 0;
  int serviceAgreementDocCount = 0;
  void _processFetchedDataForServiceAgreements(
      List<ServiceAgreementModel> results) {
    serviceAgreementReportList = results;
    filterServiceAgreementReportList =
        List<ServiceAgreementModel>.from(results);
    notifyListeners();
  }

  ///search customers

  static final SearchClient _client = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'f164031d32ef57a50209bebddca37df1',
  );
  static final SearchClient _staff = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'b0a95d704430d7df9e154265557d347f',
  );

  static final SearchClient _service = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
  );
  void clearServiceAgreementReports() {
    selectedCustomerTypeForReport = "Customer Type";
    agreementSearchController.clear();
    selectedRegionForCustomerReport = "Region";
    _selectedRouteNoForReport = 'Route';
    selectedServiceDayForReport = "Service Day";
    selectedStaffTypeReport = 'Staff Type';
    fromCustomerReportDate = DateTime.now();
    toCustomerReportDate = DateTime.now();
    _selectedServiceAgreementFilter = "NEW";

    notifyListeners();
  }

  List<String> getUniqueProductNames(List<ServiceAgreementModel> list) {
    final Set<String> productNames = {};
    for (var model in list) {
      if ((model.fiveGallonBottle?['DEPOSIT'] ?? 0) > 0) {
        productNames.add("Five Gallon - Deposit");
      }
      if ((model.fiveGallonBottle?['FACILITY'] ?? 0) > 0) {
        productNames.add("Five Gallon - Facility");
      }
      if ((model.fiveGallonBottle?['TOTAL_COUNT'] ?? 0) > 0) {
        productNames.add("Five Gallon - Sales");
      }
      if (model.products != null) {
        model.products!.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            final String name = value['NAME']?.toString() ?? key;
            final int quantity = value['QUANTITY'] ?? 0;
            if (quantity > 0) {
              productNames.add(name);
            }
          }
        });
      }
    }
    return productNames.toList()..sort();
  }

  int getProductQuantity(ServiceAgreementModel model, String productName) {
    if (productName == "Five Gallon - Deposit") {
      return model.fiveGallonBottle?['DEPOSIT'] ?? 0;
    }
    if (productName == "Five Gallon - Facility") {
      return model.fiveGallonBottle?['FACILITY'] ?? 0;
    }
    if (productName == "Five Gallon - Sales") {
      return model.fiveGallonBottle?['TOTAL_COUNT'] ?? 0;
    }
    if (model.products != null) {
      for (var entry in model.products!.entries) {
        final value = entry.value;
        if (value is Map<String, dynamic>) {
          final String name = value['NAME']?.toString() ?? entry.key;
          if (name == productName) {
            return value['QUANTITY'] ?? 0;
          }
        }
      }
    }
    return 0;
  }

  Future<void> downloadFilteredServiceAgreementReportAsExcelForNew() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Service Agreement Report';
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        .value = 'Agreement Type: New';

    final uniqueProducts =
        getUniqueProductNames(filterServiceAgreementReportList);

    final headers = [
      'Region',
      'Route',
      'Date & Time',
      'Staff',
      'Staff Type',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      ...uniqueProducts,
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    var row = 4;
    for (var settlement in filterServiceAgreementReportList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.route;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.addedByDateMillis !=
              null
          ? DateFormat('dd/MM/yyyy hh:mm a').format(
              DateTime.fromMillisecondsSinceEpoch(settlement.addedByDateMillis))
          : '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.addedByName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.addedByType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.customerType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.customerId;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.serviceDay;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = settlement.dsrBottle;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = settlement.streetName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
          .value = settlement.floorNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
          .value = settlement.roomNumber;

      for (var i = 0; i < uniqueProducts.length; i++) {
        customSheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 16 + i, rowIndex: row))
            .value = getProductQuantity(settlement, uniqueProducts[i]);
      }

      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        // final blob = html.Blob([
        //   bytes
        // ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", "allcustomers_report.xlsx")
        //   ..click();
        // html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {}
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  void updateSelectedSalesManValue(String value) {
    selectedSalesMan = value;
    notifyListeners();
  }

  String buildProductAndQuantityString(ServiceAgreementModel model) {
    final List<String> productLines = [];

    /// Five Gallon (Deposit / Facility / Sales)
    if ((model.fiveGallonBottle?['DEPOSIT'] ?? 0) > 0) {
      productLines
          .add("Five Gallon - Deposit : ${model.fiveGallonBottle?['DEPOSIT']}");
    }
    if ((model.fiveGallonBottle?['FACILITY'] ?? 0) > 0) {
      productLines.add(
          "Five Gallon - Facility : ${model.fiveGallonBottle?['FACILITY']}");
    }
    if ((model.fiveGallonBottle?['TOTAL_COUNT'] ?? 0) > 0) {
      productLines.add(
          "Five Gallon - Sales : ${model.fiveGallonBottle?['TOTAL_COUNT']}");
    }

    /// Other Products
    // if ((model.products?['HOT_COOL_DISPENSER'] ?? 0) > 0) {
    //   productLines.add("Hot & Cool Dispenser : ${model.products?['HOT_COOL_DISPENSER']}");
    // }
    // if ((model.products?['BOTTLE_RACK'] ?? 0) > 0) {
    //   productLines.add("Bottle Rack : ${model.products?['BOTTLE_RACK']}");
    // }
    // if ((model.products?['MINI_DISPENSER'] ?? 0) > 0) {
    //   productLines.add("Mini Dispenser : ${model.products?['MINI_DISPENSER']}");
    // }
    if (model.products != null) {
      model.products!.forEach((key, value) {
        if (value is Map<String, dynamic>) {
          final String name = value['NAME']?.toString() ?? key;
          final int quantity = value['QUANTITY'] ?? 0;
          if (quantity > 0) {
            productLines.add("$name : $quantity");
          }
        }
      });
    }

    return productLines.join(", ");
  }

  Future<void> downloadFilteredServiceAgreementReportAsExcelForExtra() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Service Agreement Report';
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        .value = 'Agreement Type: Extra';

    final uniqueProducts =
        getUniqueProductNames(filterServiceAgreementReportList);

    final headers = [
      'Region',
      'Route',
      'Extra bottles',
      'Date & Time',
      'Staff',
      'Staff Type',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      ...uniqueProducts,
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    var row = 4;
    for (var settlement in filterServiceAgreementReportList) {
      final dateTimeStr = settlement.addedByDateMillis != null
          ? DateFormat('dd/MM/yyyy hh:mm a').format(
              DateTime.fromMillisecondsSinceEpoch(settlement.addedByDateMillis))
          : '';

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.route;
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
              .value =
          (settlement.extraDeposit + settlement.extraFacility).toString();
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = dateTimeStr;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.addedByName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.addedByType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.customerType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.customerId;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = settlement.serviceDay;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = settlement.dsrBottle;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = settlement.streetName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
          .value = settlement.floorNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
          .value = settlement.roomNumber;

      for (var i = 0; i < uniqueProducts.length; i++) {
        customSheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 17 + i, rowIndex: row))
            .value = getProductQuantity(settlement, uniqueProducts[i]);
      }

      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        // final blob = html.Blob([
        //   bytes
        // ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", "allcustomers_report.xlsx")
        //   ..click();
        // html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {}
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  Future<void> downloadFilteredServiceAgreementReportAsExcelForReturn() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Service Agreement Report';
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        .value = 'Agreement Type: Return';

    final uniqueProducts =
        getUniqueProductNames(filterServiceAgreementReportList);

    final headers = [
      'Region',
      'Route',
      'Date & Time',
      'Returned Bottles',
      'Remarks',
      'Staff',
      'Staff Type',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      ...uniqueProducts,
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    var row = 4;
    for (var settlement in filterServiceAgreementReportList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.route;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.addedByDateMillis !=
              null
          ? DateFormat('dd/MM/yyyy hh:mm a').format(
              DateTime.fromMillisecondsSinceEpoch(settlement.addedByDateMillis))
          : '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.requiredBottle;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.remark;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.addedByName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.addedByType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.customerType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.customerId;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = settlement.serviceDay;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = settlement.dsrBottle;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
          .value = settlement.streetName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
          .value = settlement.floorNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row))
          .value = settlement.roomNumber;

      for (var i = 0; i < uniqueProducts.length; i++) {
        customSheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 18 + i, rowIndex: row))
            .value = getProductQuantity(settlement, uniqueProducts[i]);
      }

      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        // final blob = html.Blob([
        //   bytes
        // ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", "allcustomers_report.xlsx")
        //   ..click();
        // html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {}
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  Future<void> downloadFilteredServiceAgreementReportAsExcelForLost() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Service Agreement Report';
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        .value = 'Agreement Type: Lost';

    final uniqueProducts =
        getUniqueProductNames(filterServiceAgreementReportList);

    final headers = [
      'Region',
      'Route',
      'Date & Time',
      'Lost Bottles',
      'Remarks',
      'Staff',
      'Staff Type',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      ...uniqueProducts,
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    var row = 4;
    for (var settlement in filterServiceAgreementReportList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.route;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.addedByDateMillis !=
              null
          ? DateFormat('dd/MM/yyyy hh:mm a').format(
              DateTime.fromMillisecondsSinceEpoch(settlement.addedByDateMillis))
          : '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.requiredBottle;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.remark;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.addedByName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.addedByType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.customerType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.customerId;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = settlement.serviceDay;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = settlement.dsrBottle;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
          .value = settlement.streetName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
          .value = settlement.floorNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row))
          .value = settlement.roomNumber;

      for (var i = 0; i < uniqueProducts.length; i++) {
        customSheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 18 + i, rowIndex: row))
            .value = getProductQuantity(settlement, uniqueProducts[i]);
      }

      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        // final blob = html.Blob([
        //   bytes
        // ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", "allcustomers_report.xlsx")
        //   ..click();
        // html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {}
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  Future<void>
      downloadFilteredServiceAgreementReportAsExcelForCancelled() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Service Agreement Report';
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
        .value = 'Agreement Type: Cancelled';

    final uniqueProducts =
        getUniqueProductNames(filterServiceAgreementReportList);

    final headers = [
      'Region',
      'Route',
      'Date & Time',
      'Cancelled Bottles',
      'Remarks',
      'Staff',
      'Staff Type',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      ...uniqueProducts,
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    var row = 4;
    for (var settlement in filterServiceAgreementReportList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.route;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.addedByDateMillis !=
              null
          ? DateFormat('dd/MM/yyyy hh:mm a').format(
              DateTime.fromMillisecondsSinceEpoch(settlement.addedByDateMillis))
          : '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.requiredBottle;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.remark;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.addedByName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.addedByType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.customerType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.customerId;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = settlement.serviceDay;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = settlement.dsrBottle;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
          .value = settlement.streetName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
          .value = settlement.floorNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row))
          .value = settlement.roomNumber;

      for (var i = 0; i < uniqueProducts.length; i++) {
        customSheet
            .cell(
                CellIndex.indexByColumnRow(columnIndex: 18 + i, rowIndex: row))
            .value = getProductQuantity(settlement, uniqueProducts[i]);
      }

      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        // final blob = html.Blob([
        //   bytes
        // ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", "allcustomers_report.xlsx")
        //   ..click();
        // html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {}
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  Future<void> getDownLoadExcelForFilter(String filter, BuildContext context) {
    switch (filter) {
      case 'NEW':
        return downloadFilteredServiceAgreementReportAsExcelForNew();
      case 'EXTRA':
        return downloadFilteredServiceAgreementReportAsExcelForExtra();
      case 'RETURN':
        return downloadFilteredServiceAgreementReportAsExcelForReturn();
      case 'LOST':
        return downloadFilteredServiceAgreementReportAsExcelForLost();
      case 'CANCEL':
        return downloadFilteredServiceAgreementReportAsExcelForCancelled();
      default:
        return downloadFilteredServiceAgreementReportAsExcelForNew();
    }
  }

  List<ServiceAgreementModel> serviceAgreementReportList = [];
  List<ServiceAgreementModel> filterServiceAgreementReportList = [];
  Future<void> fetchInitialServiceAgreements({
    String? queryText,
    String? regionQuery,
    String? salesManQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? productName,
    String? routeNumber,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? serviceAgreementType,
  }) async {
    fromDate ??= fromCustomerReportDate;
    toDate ??= toCustomerReportDate;

    isLoadingServiceAgreements = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveAgreementFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        salesManQuery: salesManQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
        productName: productName,
        staffType: staffType,
        serviceAgreementType: serviceAgreementType,
      );

      if (fromDate == null || toDate == null) {
        isUsingAlgoliaForAgreements = false;
        serviceAgreementReportList.clear();
        filterServiceAgreementReportList.clear();
        serviceAgreementCurrentPageIndex = 0;
        serviceAgreementTotalPages = 0;
        serviceAgreementDocCount = 0;
      } else {
        isUsingAlgoliaForAgreements = true;
        serviceAgreementCurrentPageIndex = 0;

        final results = await searchAllServiceAgreements(
          queryText: queryText,
          regionQuery: regionQuery,
          // salesManQuery: salesManQuery,
          customerTypeQuery: customerTypeQuery,
          serviceDayQuery: serviceDayQuery,
          routeNumber: routeNumber,
          productName: productName,
          staffType: staffType,
          fromDate: fromDate,
          toDate: toDate,
          serviceAgreementType: serviceAgreementType,
          page: 0,
        );

        assignSerialNumbersAgreements(results, start: 1);
        _processFetchedDataForServiceAgreements(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialServiceAgreements: $e\n$st");
    } finally {
      isLoadingServiceAgreements = false;
      notifyListeners();
    }
  }

  Future<void> fetchServiceAgreementsAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? salesManQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? productName,
    String? routeNumber,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? serviceAgreementType,
  }) async {
    if (pageIndex < 0 || pageIndex >= serviceAgreementTotalPages) return;

    fromDate ??= fromCustomerReportDate;
    toDate ??= toCustomerReportDate;

    isLoadingServiceAgreements = true;
    notifyListeners();

    try {
      final results = await searchAllServiceAgreements(
        page: pageIndex,
        queryText: queryText,
        regionQuery: regionQuery,
        // salesManQuery: salesManQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDayQuery: serviceDayQuery,
        routeNumber: routeNumber,
        productName: productName,
        staffType: staffType,
        fromDate: fromDate,
        toDate: toDate,
        serviceAgreementType: serviceAgreementType,
      );

      assignSerialNumbersAgreements(
        results,
        start: pageIndex * serviceAgreementPageSize + 1,
      );

      serviceAgreementCurrentPageIndex = pageIndex;
      _processFetchedDataForServiceAgreements(results);
    } catch (e) {
      print("Error fetching service agreements page $pageIndex: $e");
    } finally {
      isLoadingServiceAgreements = false;
      notifyListeners();
    }
  }

  Future<List<ServiceAgreementModel>> searchAllServiceAgreements({
    String? queryText,
    String? regionQuery,
    String? salesManQuery,
    String? customerTypeQuery,
    String? serviceDayQuery,
    String? productName,
    String? routeNumber,
    String? staffType,
    DateTime? fromDate,
    DateTime? toDate,
    String? serviceAgreementType,
    int page = 0,
  }) async {
    try {
      final filterableFields = {
        'AGREEMENT_TYPE':
            (serviceAgreementType == null || serviceAgreementType == "")
                ? null
                : serviceAgreementType,
        'ROUTE_NUMBER': (routeNumber == null || routeNumber == "Route")
            ? null
            : routeNumber,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'ADDED_BY_NAME': (salesManQuery == null || salesManQuery == "Salesman")
            ? null
            : salesManQuery,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
        'DELIVERY_DAY':
            (serviceDayQuery == null || serviceDayQuery == "Service Day")
                ? null
                : serviceDayQuery,
        'ADDED_ADMIN_TYPE':
            (staffType == null || staffType == "Staff Type") ? null : staffType,
        'PRODUCT_IDS': (productName == null || productName == "Products")
            ? null
            : productName,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        final startOfDay =
            "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 00:00:00";
        final endOfDay =
            "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')} 23:59:59";
        filtersList.add(
          'ADDED_BY_DATE >= "$startOfDay" AND ADDED_BY_DATE <= "$endOfDay"',
        );
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("⚠️ No filters and no queryText — skipping Algolia request.");
        return [];
      }
      print(queryText);
      print("queryTextqueryTextqueryTextqueryText");
      final searchParams = SearchForHits(
        indexName: 'service agreement in report admin',
        query: queryText?.trim() ?? "",
        hitsPerPage: serviceAgreementPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _service.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );
      print(response);

      final result = response.results.first;
      final hits = result['hits'] as List;

      // Pagination meta
      serviceAgreementDocCount = result['nbHits'] ?? hits.length;
      serviceAgreementTotalPages = result['nbPages'] ?? 1;
      serviceAgreementCurrentPageIndex = result['page'] ?? 0;
      print(hits.first);
      print("xjkbhbfg");
      // Map safely
      return hits.asMap().entries.map((entry) {
        final index = entry.key;
        final hit = entry.value as Map;
        return ServiceAgreementModel.fromMap(
            Map<String, dynamic>.from(hit), index);
      }).toList();
    } catch (e, st) {
      print("Algolia search error: $e\n$st");
      return [];
    }
  }

  void onRegionNewEnquiryChanged(String region) {
    selectedRegionForCustomerReport = region;
    fetchAndAddSalesExecutiveAndSalesmanNames();
    notifyListeners();
    print('$selectedRegionForCustomerReport regionnnn');
  }

  Future<void> fetchAndAddSalesExecutiveAndSalesmanNames() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAndAddSalesExecutiveAndSalesmanNames',
    );
    try {
      Query query = FirebaseFirestore.instance.collection('STAFF_DETAILS');

      if (selectedRegionForCustomerReport != 'Region' &&
          selectedRegionForCustomerReport != 'All') {
        query = query.where('STAFF_REGION',
            isEqualTo: selectedRegionForCustomerReport);
      }

      query = query
          .where('STAFF_JOB_ROLE', whereIn: ['Sales Executive', "Salesman"]);

      final querySnapshot = await query.get();
      session.trackRead('STAFF_DETAILS', 'query', querySnapshot.docs.length);

      salesExecutiveNames = [
        'Staff Name',
        ...querySnapshot.docs
            .map((doc) => doc['STAFF_NAME']?.toString() ?? '')
            .where((name) => name.isNotEmpty)
      ];
      notifyListeners();
    } catch (e) {
      print('Error fetching filtered sales Man and executives: $e');
      salesExecutiveNames = [];
    } finally {
      session.end();
    }
  }

  bool isLoadingCustomerConsumptionReport = false;
  bool isUsingAlgoliaForCustomerConsumptionReport = false;
  List<CustomerConsumptionReportModel> customerConsumptionReportList = [];
  List<CustomerConsumptionReportModel> filterCustomerConsumptionReportList = [];
  TextEditingController customerConsumptionReportSearchQuery =
      TextEditingController();
  bool hasActiveCustomerConsumptionReportFilters({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
    bool? consumptionStatus,
  }) {
    return [
      queryText,
      regionQuery,
      routeQuery,
      customerTypeQuery,
      serviceDay,
      fromDate,
      toDate,
      consumptionStatus,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  int customerConsumptionReportPageSize = 10;
  int customerConsumptionReportCurrentPageIndex = 0;
  int customerConsumptionReportTotalPages = 0;
  int customerConsumptionReportDocCount = 0;
  Future<List<CustomerConsumptionReportModel>>
      searchAllCustomerConsumptionReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
    bool? consumptionStatus,
    int page = 0,
  }) async {
    try {
      final filterableFields = {
        'ROUTE_NUMBER':
            (routeQuery == null || routeQuery == "Route") ? null : routeQuery,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
        'DELIVERY_DAY': (serviceDay == null || serviceDay == "Service Day")
            ? null
            : serviceDay,
        'CONSUMPTION_STATUS': (consumptionStatus == true) ? 'LOW' : null,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        filtersList.add(
          'ADDED_BY_DATE >= ${fromDate.millisecondsSinceEpoch} AND ADDED_BY_DATE <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      if (filtersList.isNotEmpty ||
          (queryText != null && queryText.trim().isNotEmpty)) {
        filtersList.insert(0, 'STATUS :"COMPLETED"');
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("No filters and no queryText — skipping Algolia request.");
        return [];
      }

      final searchParams = SearchForHits(
        indexName: 'deposit report in report admin',
        query: queryText?.trim() ?? "",
        hitsPerPage: customerConsumptionReportPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _customerConsumptionReport.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );
      print(response);

      final result = response.results.first;
      final hits = result['hits'] as List;

      customerConsumptionReportDocCount = result['nbHits'] ?? hits.length;
      customerConsumptionReportTotalPages = result['nbPages'] ?? 1;
      customerConsumptionReportCurrentPageIndex = result['page'] ?? 0;
      return hits
          .map((hit) => CustomerConsumptionReportModel.fromMap(
              Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      debugPrint(
          "Algolia search error for CustomerConsumptionReportModel: $e\n$st");
      return [];
    }
  }

  static final SearchClient _customerConsumptionReport = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
  );
  void assignSerialNumbersCustomerConsumptionReport(
      List<CustomerConsumptionReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  void _processFetchedDataForCustomerConsumptionReport(
      List<CustomerConsumptionReportModel> results) {
    customerConsumptionReportList = results;
    filterCustomerConsumptionReportList =
        List<CustomerConsumptionReportModel>.from(results);
    notifyListeners();
  }

  void clearCustomerConsumptionReportModelReports() {
    selectedCustomerTypeForReport = "Customer Type";
    customerConsumptionReportSearchQuery.clear();
    selectedRegionForCustomerReport = "Region";
    _selectedRouteNoForReport = 'Route';
    selectedComplaintTypeForReport = null;
    fromCustomerReportDate = null;
    selectedServiceDayForReport = 'Service Day';
    toCustomerReportDate = null;
    showConsumptionStatus = false;
    filterCustomerConsumptionReportList.clear();
    notifyListeners();
  }

  Future<void>
      downloadFilteredCustomerConsumptionReportModelReportAsExcel() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Customer Counsumption Report';
    final headers = [
      'Region',
      'Route',
      'Total Consumption',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Mobile Number',
      'Service Day',
      'DSR Bottles',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Active Date'
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    var row = 4;
    for (var settlement in filterCustomerConsumptionReportList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.region;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.route;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.totalConsumption.toString();
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.customerType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.customerID;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.serviceDay;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.dsrBottles.toString();
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = settlement.floor;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = settlement.roomNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
          .value = settlement.activeDate ?? '';
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        // final blob = html.Blob([
        //   bytes
        // ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", "customerConsume_report.xlsx")
        //   ..click();
        // html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {}
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  bool showConsumptionStatus = false;
  void setLowConsumptionButtonClicked() {
    showConsumptionStatus = !showConsumptionStatus;
    fetchInitialCustomerConsumptionReport(
      queryText: customerConsumptionReportSearchQuery.text,
      customerTypeQuery: selectedCustomerTypeForReport,
      regionQuery: selectedRegionForCustomerReport,
      routeQuery: selectedRouteNoForReport,
      serviceDay: selectedServiceDayForReport,
      fromDate: fromCustomerReportDate,
      toDate: toCustomerReportDate,
      consumptionStatus: showConsumptionStatus,
    );
    notifyListeners();
  }

  Future<void> fetchInitialCustomerConsumptionReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
    bool? consumptionStatus,
  }) async {
    isLoadingCustomerConsumptionReport = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveCustomerConsumptionReportFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDay: serviceDay,
        fromDate: fromDate,
        toDate: toDate,
        consumptionStatus: consumptionStatus,
      );

      if (!hasFilters) {
        isUsingAlgoliaForCustomerConsumptionReport = false;
        customerConsumptionReportList.clear();
        filterCustomerConsumptionReportList.clear();
        customerConsumptionReportCurrentPageIndex = 0;
        customerConsumptionReportTotalPages = 0;
        customerConsumptionReportDocCount = 0;
      } else {
        isUsingAlgoliaForCustomerConsumptionReport = true;
        customerConsumptionReportCurrentPageIndex = 0;

        final results = await searchAllCustomerConsumptionReport(
          queryText: queryText,
          regionQuery: regionQuery,
          routeQuery: routeQuery,
          customerTypeQuery: customerTypeQuery,
          fromDate: fromDate,
          toDate: toDate,
          serviceDay: serviceDay,
          consumptionStatus: consumptionStatus,
          page: 0,
        );

        assignSerialNumbersCustomerConsumptionReport(results, start: 1);
        _processFetchedDataForCustomerConsumptionReport(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialCustomerConsumption: $e\n$st");
    } finally {
      isLoadingCustomerConsumptionReport = false;
      notifyListeners();
    }
  }

  Future<void> fetchCustomerConsumptionReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
    bool? consumptionStatus,
  }) async {
    if (!isUsingAlgoliaForCustomerConsumptionReport) return;
    if (pageIndex < 0 || pageIndex >= customerConsumptionReportTotalPages)
      return;

    isLoadingCustomerConsumptionReport = true;
    notifyListeners();

    try {
      final results = await searchAllCustomerConsumptionReport(
        page: pageIndex,
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        serviceDay: serviceDay,
        customerTypeQuery: customerTypeQuery,
        fromDate: fromDate,
        toDate: toDate,
        consumptionStatus: consumptionStatus,
      );

      assignSerialNumbersCustomerConsumptionReport(
        results,
        start: pageIndex * customerConsumptionReportPageSize + 1,
      );

      customerConsumptionReportCurrentPageIndex = pageIndex;
      _processFetchedDataForCustomerConsumptionReport(results);
    } catch (e) {
      print("Error fetching CustomerConsumption report page $pageIndex: $e");
    } finally {
      isLoadingCustomerConsumptionReport = false;
      notifyListeners();
    }
  }

  bool isLoadingDepositReport = false;

  bool hasActiveDepositReportFilters({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      routeQuery,
      customerTypeQuery,
      serviceDay,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  List<DepositReportModel> depositReportList = [];
  List<DepositReportModel> filterDepositReportList = [];
  TextEditingController depositReportSearchQuery = TextEditingController();
  bool isUsingAlgoliaForDepositReport = false;
  int depositReportPageSize = 10;
  int depositReportCurrentPageIndex = 0;
  int depositReportTotalPages = 0;
  int depositReportDocCount = 0;
  Future<List<DepositReportModel>> searchAllDepositReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      final filterableFields = {
        'ROUTE_NUMBER':
            (routeQuery == null || routeQuery == "Route") ? null : routeQuery,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
        'DELIVERY_DAY': (serviceDay == null || serviceDay == "Service Day")
            ? null
            : serviceDay,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        filtersList.add(
          'ADDED_BY_DATE >= ${fromDate.millisecondsSinceEpoch} AND ADDED_BY_DATE <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      if (filtersList.isNotEmpty ||
          (queryText != null && queryText.trim().isNotEmpty)) {
        // filtersList.insert(0, 'STATUS:"COMPLETED" AND (AGREEMENT_TYPE:"NEW" OR AGREEMENT_TYPE:"EXTRA")');
        final baseFilter =
            'STATUS:"COMPLETED" AND (AGREEMENT_TYPE:"NEW" OR AGREEMENT_TYPE:"EXTRA") AND FIVE_GALLON_BOTTLE.DEPOSIT > 0';
        filtersList.insert(0, baseFilter);
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("No filters and no queryText — skipping Algolia request.");
        return [];
      }

      final searchParams = SearchForHits(
        indexName: 'deposit report in report admin',
        query: queryText?.trim() ?? "",
        hitsPerPage: depositReportPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _depositReport.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );
      print(response);

      final result = response.results.first;
      final hits = result['hits'] as List;

      depositReportDocCount = result['nbHits'] ?? hits.length;
      depositReportTotalPages = result['nbPages'] ?? 1;
      depositReportCurrentPageIndex = result['page'] ?? 0;

      return hits
          .map((hit) =>
              DepositReportModel.fromMap(Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      debugPrint(
          "Algolia search error for CustomerConsumptionReportModel: $e\n$st");
      return [];
    }
  }

  void assignSerialNumbersDepositReport(List<DepositReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  void clearDepositReportModelReports() {
    selectedCustomerTypeForReport = "Customer Type";
    depositReportSearchQuery.clear();
    selectedRegionForCustomerReport = "Region";
    _selectedRouteNoForReport = 'Route';
    selectedComplaintTypeForReport = null;
    fromCustomerReportDate = null;
    selectedServiceDayForReport = 'Service Day';
    toCustomerReportDate = null;
    filterDepositReportList.clear();
    notifyListeners();
  }

  Future<void> fetchDepositReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (!isUsingAlgoliaForDepositReport) return;
    if (pageIndex < 0 || pageIndex >= depositReportTotalPages) return;

    isLoadingDepositReport = true;
    notifyListeners();

    try {
      final results = await searchAllDepositReport(
        page: pageIndex,
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        serviceDay: serviceDay,
        customerTypeQuery: customerTypeQuery,
        fromDate: fromDate,
        toDate: toDate,
      );

      assignSerialNumbersDepositReport(
        results,
        start: pageIndex * depositReportPageSize + 1,
      );

      depositReportCurrentPageIndex = pageIndex;
      _processFetchedDataForDepositReport(results);
    } catch (e) {
      print("Error fetching Deposit report page $pageIndex: $e");
    } finally {
      isLoadingDepositReport = false;
      notifyListeners();
    }
  }

  void _processFetchedDataForDepositReport(List<DepositReportModel> results) {
    depositReportList = results;
    filterDepositReportList = List<DepositReportModel>.from(results);
    notifyListeners();
  }

  ///date filter
  DateTime? fromEnquiryReportDate;
  DateTime? toEnquiryReportDate;

  /// Select "From Date"
  Future<void> selectFromDateEnquiryReport(BuildContext context) async {
    final picked = await pickDate(
      context,
      initialDate: fromEnquiryReportDate ?? DateTime.now(),
    );

    if (picked == null) return;

    final normalizedFrom =
        DateTime(picked.year, picked.month, picked.day, 0, 0, 0);

    if (toEnquiryReportDate != null &&
        normalizedFrom.isAfter(toEnquiryReportDate!)) {
      _showError(context, 'From date cannot be after To date');
      return;
    }

    fromEnquiryReportDate = normalizedFrom;
    notifyListeners();
  }

  TextEditingController enquirySearchController = TextEditingController();
  static final SearchClient _depositReport = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
  );
  Future<void> fetchInitialNewEnquiryReport({
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingEnquiry = true;
    notifyListeners();

    try {
      final hasFilters = hasNewEnquiryActiveFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        salesExecutiveQuery: salesExecutiveQuery,
        customerTypeQuery: customerTypeQuery,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingNewEnquiryAlgolia = false;
        newEnquiryReportList.clear();
        filterNewEnquiryReportList.clear();
        newEnquiryCurrentPageIndex = 0;
        newEnquiryTotalPages = 0;
        newEnquiryDocCount = 0;
      } else {
        isUsingNewEnquiryAlgolia = true;
        newEnquiryCurrentPageIndex = 0;

        final results = await searchNewEnquiry(
          queryText: queryText,
          regionQuery: regionQuery,
          salesExecutiveQuery: salesExecutiveQuery,
          customerTypeQuery: customerTypeQuery,
          routeNumber: routeNumber,
          fromDate: fromDate,
          toDate: toDate,
          page: 0,
        );
        assignNewEnquirySerialNumbers(results,
            start: newEnquiryCurrentPageIndex * newEnquiryPageSize + 1);
        _processFetchedDataForNewEnquiry(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialNewEnquiryReport: $e\n$st");
    } finally {
      isLoadingEnquiry = false;
      notifyListeners();
    }
  }

  bool hasNewEnquiryActiveFilters({
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      salesExecutiveQuery,
      customerTypeQuery,
      routeNumber,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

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

//enquiry search and filter function
  Future<List<NewEnquiryReportModel>> searchNewEnquiry({
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      //  Step 1: Build filters
      final filterableFields = {
        'ROUTE_NUMBER': (routeNumber == null || routeNumber == "Route")
            ? null
            : routeNumber,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'ADDED_BY_NAME':
            (salesExecutiveQuery == null || salesExecutiveQuery == 'Staff Name')
                ? null
                : salesExecutiveQuery,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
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
        filtersList.add('ENQUIRY_DATE >= $from AND ENQUIRY_DATE <= $to');
      }
      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print(
            "⚠️ No filters and no queryText — skipping Enquiry Algolia request.");
        return [];
      }

      print("📌 Final Filters sent to Enquiry Algolia: $filters");

      //  Step 3: Build request
      final searchParams = SearchForHits(
        indexName: 'new enquiries report in report admin',
        query: queryText?.trim() ?? "",
        hitsPerPage: newEnquiryPageSize,
        page: page,
        filters: filters,
      );

      final response = await _enquiry.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;
      print(hits);
      print("sssssssssssssssssssssss");
      //  Step 4: Pagination meta
      newEnquiryDocCount = result['nbHits'] ?? hits.length;
      newEnquiryTotalPages = result['nbPages'] ?? 1;
      newEnquiryCurrentPageIndex = result['page'] ?? 0;

      //  Step 5: Map results safely
      return hits
          .map((hit) => NewEnquiryReportModel.fromMap(
              Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      print("Algolia Enquiry search error: $e\n$st");
      return [];
    }
  }

  void _processFetchedDataForNewEnquiry(List<NewEnquiryReportModel> results) {
    newEnquiryReportList = results;
    filterNewEnquiryReportList = List<NewEnquiryReportModel>.from(results);
    notifyListeners();
  }

  void assignNewEnquirySerialNumbers(List<NewEnquiryReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }

  static final SearchClient _enquiry = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
  );

  ///new enquiry report section
  /// Reusable snackBar
  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  List<NewEnquiryReportModel> newEnquiryReportList = [];
  List<NewEnquiryReportModel> filterNewEnquiryReportList = [];
  int newEnquiryPageSize = 10;
  int newEnquiryCurrentPageIndex = 0;
  int newEnquiryTotalPages = 0;
  int newEnquiryDocCount = 0;
  bool isUsingNewEnquiryAlgolia = false;
  bool isLoadingEnquiry = false;
  void refreshNewEnquiryReport() {
    selectedRegionForCustomerReport = '';
    _selectedRouteNoForReport = '';
    selectedValueforreport = '';
    selectedCustomerTypeForReport = '';
    fromEnquiryReportDate = null;
    toEnquiryReportDate = null;
    enquirySearchController.clear();
    newEnquiryReportList.clear();
    filterNewEnquiryReportList.clear();
    newEnquiryCurrentPageIndex = 0;
    newEnquiryTotalPages = 0;
    newEnquiryDocCount = 0;
    isUsingNewEnquiryAlgolia = false;
    notifyListeners();
  }

  Future<void> fetchInitialDepositReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? serviceDay,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingDepositReport = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveDepositReportFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        serviceDay: serviceDay,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingAlgoliaForDepositReport = false;
        depositReportList.clear();
        filterDepositReportList.clear();
        depositReportCurrentPageIndex = 0;
        depositReportTotalPages = 0;
        depositReportDocCount = 0;
      } else {
        isUsingAlgoliaForDepositReport = true;
        depositReportCurrentPageIndex = 0;

        final results = await searchAllDepositReport(
          queryText: queryText,
          regionQuery: regionQuery,
          routeQuery: routeQuery,
          customerTypeQuery: customerTypeQuery,
          fromDate: fromDate,
          toDate: toDate,
          serviceDay: serviceDay,
          page: 0,
        );

        assignSerialNumbersDepositReport(results, start: 1);
        _processFetchedDataForDepositReport(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialCustomerConsumption: $e\n$st");
    } finally {
      isLoadingDepositReport = false;
      notifyListeners();
    }
  }

  Future<void> downloadFilteredDepositReportModelReportAsExcel() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Deposit Report';
    final headers = [
      'Region',
      'Route',
      'Deposit Amount',
      'Quantity',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Mobile Number',
      'Service Day',
      'DSR Bottles',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
      'Active Date'
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }
    int safeInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    var row = 4;
    for (var settlement in filterDepositReportList) {
      int depositQty = safeInt(settlement.fiveGallonBottle?["DEPOSIT"]);
      int depositPrice = safeInt(settlement.fiveGallonBottle?["DEPOSIT_PRICE"]);
      int totalDepositAmount = depositQty * depositPrice;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.region;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.route;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = "${totalDepositAmount.toString()} AED";

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = depositQty.toString();
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.customerType;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.customerID;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.serviceDay;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.dsrBottles.toString();
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = settlement.floor;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
          .value = settlement.roomNumber;
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
              .value =
          settlement.activeDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.activeDate!)
              : '';
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        // final blob = html.Blob([
        //   bytes
        // ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", "deposit_report.xlsx")
        //   ..click();
        // html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {}
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  Future<void> downloadFilteredNewEnquiryAsExcelWeb(
    List<NewEnquiryReportModel> enquiryList,
    DateTime? fromEnquiryReportDate,
    DateTime? toEnquiryReportDate,
  ) async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    // Report Title
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'New Enquiries Report';

    // Date Range
    customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
            .value =
        'Date Range: ${fromEnquiryReportDate != null && toEnquiryReportDate != null ? '${DateFormat('dd/MM/yyyy').format(fromEnquiryReportDate)} - ${DateFormat('dd/MM/yyyy').format(toEnquiryReportDate)}' : '-'}';

    // Headers
    final headers = [
      'Region',
      'Route',
      'Date&Time',
      'Staff Type',
      'Staff Name',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Phone Number',
      'Service Day',
      'DSR Bottles',
      'Address',
      'Building Name',
      'Building Number',
      'Floor',
      'Room Number',
    ];

    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];

      // Style headers
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .cellStyle = CellStyle(
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        backgroundColorHex: "#D9D9D9",
      );

      // Autofit column
      customSheet.setColAutoFit(i);
    }

    // Fill Data
    var row = 4;
    for (var enquiry in enquiryList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = enquiry.region ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = enquiry.route ?? '-';
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
              .value =
          enquiry.dateTime != null
              ? DateFormat('dd/MM/yyyy hh:mm a').format(enquiry.dateTime)
              : '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = enquiry.staff ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = enquiry.salesExecutive ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = enquiry.customerType ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = enquiry.customerName ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = enquiry.customerId ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = enquiry.phoneNumber ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = enquiry.serviceDay ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = enquiry.dsrBottles.toString() ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = enquiry.address ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = enquiry.buildingName ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
          .value = enquiry.buildingNumber ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
          .value = enquiry.floor ?? '-';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
          .value = enquiry.roomNumber ?? '-';
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final fileName =
            "new_enquiry_report_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.xlsx";

        // final blob = html.Blob(
        //   [bytes],
        //   'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        // );
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", fileName)
        //   ..click();
        // html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('❌ Error generating Excel: $e');
    }
  }

  /// Select "To Date"
  Future<void> selectToDateEnquiryReport(BuildContext context) async {
    final picked = await pickDate(
      context,
      initialDate: toEnquiryReportDate ?? DateTime.now(),
    );
    if (picked == null) return;

    final normalizedTo =
        DateTime(picked.year, picked.month, picked.day, 23, 59, 59, 999);

    if (fromEnquiryReportDate != null &&
        normalizedTo.isBefore(fromEnquiryReportDate!)) {
      _showError(context, 'To date cannot be before From date');
      return;
    }

    toEnquiryReportDate = normalizedTo;
    notifyListeners();
  }

  Future<void> fetchNewEnquiryReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? salesExecutiveQuery,
    String? customerTypeQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (!isUsingNewEnquiryAlgolia) return;
    if (pageIndex < 0 || pageIndex >= newEnquiryTotalPages) return;

    isLoadingEnquiry = true;
    notifyListeners();

    try {
      final results = await searchNewEnquiry(
        page: pageIndex,
        queryText: queryText,
        routeNumber: routeNumber,
        regionQuery: regionQuery,
        salesExecutiveQuery: salesExecutiveQuery,
        customerTypeQuery: customerTypeQuery,
        fromDate: fromDate,
        toDate: toDate,
      );
      assignNewEnquirySerialNumbers(
        results,
        start: pageIndex * newEnquiryPageSize + 1,
      );
      newEnquiryCurrentPageIndex = pageIndex;
      _processFetchedDataForNewEnquiry(results);
    } catch (e) {
      print("Error fetching Enquiry Algolia page $pageIndex: $e");
    } finally {
      isLoadingEnquiry = false;
      notifyListeners();
    }
  }

  List<ComplaintsReportModel> complaintReportList = [];
  List<ComplaintsReportModel> filterComplaintReportList = [];
  bool isLoadingComplaintReport = false;
  bool isUsingAlgoliaForComplaintReport = false;

  bool hasActiveComplaintReportFilters({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? complaintType,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      routeQuery,
      customerTypeQuery,
      complaintType,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  TextEditingController complaintReportSearchQuery = TextEditingController();
  Future<void> fetchInitialComplaintReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? complaintType,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingComplaintReport = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveComplaintReportFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        customerTypeQuery: customerTypeQuery,
        complaintType: complaintType,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingAlgoliaForComplaintReport = false;
        complaintReportList.clear();
        filterComplaintReportList.clear();
        complaintReportCurrentPageIndex = 0;
        complaintReportTotalPages = 0;
        complaintReportDocCount = 0;
      } else {
        isUsingAlgoliaForComplaintReport = true;
        complaintReportCurrentPageIndex = 0;

        final results = await searchAllComplaintReport(
          queryText: queryText,
          regionQuery: regionQuery,
          routeQuery: routeQuery,
          customerTypeQuery: customerTypeQuery,
          fromDate: fromDate,
          toDate: toDate,
          complaintType: complaintType,
          page: 0,
        );

        assignSerialNumbersComplaintReport(results, start: 1);
        _processFetchedDataForComplaintReport(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialServiceAgreements: $e\n$st");
    } finally {
      isLoadingComplaintReport = false;
      notifyListeners();
    }
  }

  void clearComplaintsReports() {
    selectedCustomerTypeForReport = "Customer Type";
    complaintReportSearchQuery.clear();
    selectedRegionForCustomerReport = "Region";
    _selectedRouteNoForReport = 'Route';
    selectedComplaintTypeForReport = null;
    fromCustomerReportDate = null;
    toCustomerReportDate = null;
    filterComplaintReportList.clear();
    notifyListeners();
  }

  // 🔹 Pagination State
  List<List<DocumentSnapshot>> serviceRequestPages = [];
  int serviceRequestCurrentPageIndex = 0;
  DocumentSnapshot? serviceRequestLastDocument;
  int serviceRequestDocCount = 0;
  final int serviceRequestPageSize = 10;

  bool isLoadingServiceRequest = false;

  TextEditingController serviceRequestSearchQuery = TextEditingController();

  List<ServiceRequestModel> serviceRequestReportList = [];

  Future<void> fetchInitialServiceRequests() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchInitialServiceRequests',
    );
    isLoadingServiceRequest = true;
    notifyListeners();

    try {
      Query query = db
          .collection("SERVICE_REQUEST")
          .orderBy("CREATED_AT", descending: true)
          .limit(serviceRequestPageSize);

      Query<Map<String, dynamic>> countQuery = db
          .collection("SERVICE_REQUEST")
          .orderBy("CREATED_AT", descending: true);

      if (selectedRegionForCustomerReport != null &&
          selectedRegionForCustomerReport != "Region") {
        query =
            query.where("REGION", isEqualTo: selectedRegionForCustomerReport);
        countQuery = countQuery.where("REGION",
            isEqualTo: selectedRegionForCustomerReport);
      }

      if (selectedRouteNoForReport != null &&
          selectedRouteNoForReport != "Route") {
        query =
            query.where("ROUTE_NUMBER", isEqualTo: selectedRouteNoForReport);
        countQuery = countQuery.where("ROUTE_NUMBER",
            isEqualTo: selectedRouteNoForReport);
      }

      if (selectedCustomerTypeForReport != null &&
          selectedCustomerTypeForReport.isNotEmpty &&
          selectedCustomerTypeForReport != "Customer Type") {
        query = query.where("CUSTOMER_CATEGORY",
            isEqualTo: selectedCustomerTypeForReport);
        countQuery = countQuery.where("CUSTOMER_CATEGORY",
            isEqualTo: selectedCustomerTypeForReport);
      }

      if (selectedComplaintTypeForReport != null &&
          selectedComplaintTypeForReport!.isNotEmpty) {
        query = query.where("MAIN_ISSUE",
            isEqualTo: selectedComplaintTypeForReport);
        countQuery = countQuery.where("MAIN_ISSUE",
            isEqualTo: selectedComplaintTypeForReport);
      }

      if (fromCustomerReportDate != null && toCustomerReportDate != null) {
        query = query
            .where("CREATED_AT",
                isGreaterThanOrEqualTo:
                    Timestamp.fromDate(fromCustomerReportDate!))
            .where("CREATED_AT",
                isLessThanOrEqualTo: Timestamp.fromDate(toCustomerReportDate!));
        countQuery = countQuery
            .where("CREATED_AT",
                isGreaterThanOrEqualTo:
                    Timestamp.fromDate(fromCustomerReportDate!))
            .where("CREATED_AT",
                isLessThanOrEqualTo: Timestamp.fromDate(toCustomerReportDate!));
      }

      if (serviceRequestSearchQuery.text.isNotEmpty) {
        final keyword = serviceRequestSearchQuery.text.toLowerCase();
        query = query.where('SEARCHABLE_FIELD', arrayContains: keyword);
        countQuery =
            countQuery.where('SEARCHABLE_FIELD', arrayContains: keyword);
      }

      final snapshot = await query.get();
      session.trackRead('SERVICE_REQUEST', 'query', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        serviceRequestPages = [snapshot.docs];
        serviceRequestCurrentPageIndex = 0;
        serviceRequestLastDocument = snapshot.docs.last;
        processServiceRequestDocs(snapshot.docs);
      } else {
        serviceRequestReportList.clear();
      }

      final countSnapshot = await countQuery.count().get();
      session.trackRead('SERVICE_REQUEST', 'query', 1);
      serviceRequestDocCount = countSnapshot.count!;
    } catch (e) {
      debugPrint("Error fetching service requests: $e");
    } finally {
      isLoadingServiceRequest = false;
      notifyListeners();
      session.end();
    }
    // print(serviceRequestDocCount);
    // print(serviceRequestReportList.length);
    // print("dsghdfgvdfv");
  }

  Future<void> downloadFilteredComplaintReportAsExcel() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    // Title Row
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Complaints Report';

    if (fromCustomerReportDate != null && toCustomerReportDate != null) {
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
              .value =
          'Date Range: ${DateFormat('dd/MM/yyyy').format(fromCustomerReportDate!)} - ${DateFormat('dd/MM/yyyy').format(toCustomerReportDate!)}';
    }

    final headers = [
      'Sl',
      'Region',
      'Route',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Mobile Number',
      'Ticket Raised Date',
      'Complaint Category',
      'Assigned Staff',
      'Staff Name',
      'Complaint Brief',
      'Status',
    ];

    // Style headers
    for (var i = 0; i < headers.length; i++) {
      final cell = customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3));
      cell.value = headers[i];
      cell.cellStyle = CellStyle(
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        backgroundColorHex: "#D9D9D9",
      );
    }

    // Fill Data
    var row = 4;
    for (int idx = 0; idx < filterComplaintReportList.length; idx++) {
      final settlement = filterComplaintReportList[idx];

      final raisedDate = settlement.ticketRaisedDate != null
          ? DateFormat('dd/MM/yyyy hh:mm a')
              .format(settlement.ticketRaisedDate!)
          : '';

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = (idx + 1).toString();
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.region ?? '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.routeNumber ?? '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.customerType ?? '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.customerName ?? '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.customerId ?? '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.customerPhone ?? '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = raisedDate;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.complaintCategory ?? '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.assignedStaff ?? '';
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
              .value =
          settlement.assignedToStaffName.isNotEmpty
              ? settlement.assignedToStaffName.join('; ')
              : '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = settlement.complaintBrief ?? '';
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = settlement.status ?? '';

      row++;
    }

    // Auto-fit column widths to prevent truncation and "###" symbols in Excel
    for (int i = 0; i < headers.length; i++) {
      customSheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.encode();
      if (kIsWeb && bytes != null) {
        final fileName =
            "complaint_report_${DateFormat('ddMMyyyy_HHmm').format(DateTime.now())}.xlsx";
        final blob = html.Blob([
          bytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  void processServiceRequestDocs(List<DocumentSnapshot> docs) {
    serviceRequestReportList = docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      return ServiceRequestModel.fromMap(data);
    }).toList();

    for (int i = 0; i < serviceRequestReportList.length; i++) {
      serviceRequestReportList[i].serialNumber =
          serviceRequestCurrentPageIndex * serviceRequestPageSize + i + 1;
    }

    debugPrint(
        "✅ Processed ${serviceRequestReportList.length} service requests");
    notifyListeners();
  }

  Future<void> downloadFilteredServiceReportAsExcel() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Service Report';
    final headers = [
      'Product',
      'Product Type',
      'Complaint',
      'Complaint Brief',
      'Customer Name',
      'Customer ID',
      'Region',
      'Route',
      'Salesman',
      'Pickup Date',
      'Pending Date',
      'Postponed Date',
      'Returned Date',
      'Serviced Date',
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    var row = 4;
    for (var settlement in serviceRequestReportList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = settlement.products['PRODUCT_NAME'] ?? "";

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.products['SALE_TYPE'] ?? "";
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.complaint;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.complaintBrief;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.customerId;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.route;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.salesMan;
      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
              .value =
          settlement.pickupDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.pickupDate!)
              : '';

      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
              .value =
          settlement.pendingDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.pendingDate!)
              : '';

      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
              .value =
          settlement.postponedDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.postponedDate!)
              : '';

      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
              .value =
          settlement.returnedDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.returnedDate!)
              : '';

      customSheet
              .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
              .value =
          settlement.servicedDate != null
              ? DateFormat('dd/MM/yyyy').format(settlement.servicedDate!)
              : '';
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        // final blob = html.Blob([
        //   bytes
        // ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", "service_report.xlsx")
        //   ..click();
        // html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {}
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  List<String> complaintTypesList = [];

  Future<void> fetchComplaintTypes() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchComplaintTypes',
    );
    complaintTypesList.clear();
    try {
      final docSnapshot =
          await db.collection('DEFAULTS').doc('COMPLAINTS').get();
      session.trackRead('DEFAULTS', 'query', 1);

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        if (data != null && data['COMPLAINTS'] != null) {
          complaintTypesList = List<String>.from(data['COMPLAINTS']);
        }
      }
    } catch (e) {
      debugPrint("Error fetching complaints: $e");
      complaintTypesList = [];
    } finally {
      session.end();
    }
    notifyListeners();
  }

  void clearServiceRequestReports() {
    selectedCustomerTypeForReport = "Customer Type";
    serviceRequestSearchQuery.clear();
    selectedRegionForCustomerReport = "Region";
    _selectedRouteNoForReport = 'Route';
    selectedComplaintTypeForReport = null;
    fromCustomerReportDate = null;
    toCustomerReportDate = null;
    serviceRequestReportList.clear();
    fetchInitialServiceRequests();
    notifyListeners();
  }

  int complaintReportPageSize = 10;
  int complaintReportCurrentPageIndex = 0;
  int complaintReportTotalPages = 0;
  int complaintReportDocCount = 0;

  void assignSerialNumbersComplaintReport(List<ComplaintsReportModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  void _processFetchedDataForComplaintReport(
      List<ComplaintsReportModel> results) {
    complaintReportList = results;
    filterComplaintReportList = List<ComplaintsReportModel>.from(results);
    notifyListeners();
  }

  Future<List<ComplaintsReportModel>> searchAllComplaintReport({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? complaintType,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      final filterableFields = {
        'MAIN_ISSUE': (complaintType == null || complaintType == "")
            ? null
            : complaintType,
        'ROUTE_NUMBER':
            (routeQuery == null || routeQuery == "Route") ? null : routeQuery,
        'REGION': (regionQuery == null || regionQuery == "Region")
            ? null
            : regionQuery,
        'CUSTOMER_CATEGORY':
            (customerTypeQuery == null || customerTypeQuery == "Customer Type")
                ? null
                : customerTypeQuery,
      };

      List<String> filtersList = [];
      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        filtersList.add(
          'CREATED_AT >= ${fromDate.millisecondsSinceEpoch} AND CREATED_AT <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      if (filtersList.isNotEmpty ||
          (queryText != null && queryText.trim().isNotEmpty)) {
        filtersList.insert(0, 'CALL_TYPE:"TICKET"');
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');
      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print("⚠️ No filters and no queryText — skipping Algolia request.");
        return [];
      }

      final searchParams = SearchForHits(
        indexName: 'shifted customer report search',
        query: queryText?.trim() ?? "",
        hitsPerPage: complaintReportPageSize,
        page: page,
        filters: filters,
      );
      final SearchClient _complaintReport = SearchClient(
        appId: 'Z1LKBOALVV',
        apiKey: 'a636b6e723c7180ead590d0fc1ef3bc9',
      );
      SearchResponses response = await _complaintReport.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );
      print(response);

      final result = response.results.first;
      final hits = result['hits'] as List;

      complaintReportDocCount = result['nbHits'] ?? hits.length;
      complaintReportTotalPages = result['nbPages'] ?? 1;
      complaintReportCurrentPageIndex = result['page'] ?? 0;
      return hits
          .map((hit) => ComplaintsReportModel.fromMap(
              Map<String, dynamic>.from(hit as Map)))
          .toList();
    } catch (e, st) {
      debugPrint("Algolia search error for complaintReport: $e\n$st");
      return [];
    }
  }

  Future<void> fetchComplaintReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? customerTypeQuery,
    String? complaintType,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (!isUsingAlgoliaForComplaintReport) return;
    if (pageIndex < 0 || pageIndex >= complaintReportTotalPages) return;

    isLoadingComplaintReport = true;
    notifyListeners();

    try {
      final results = await searchAllComplaintReport(
        page: pageIndex,
        queryText: queryText,
        regionQuery: regionQuery,
        routeQuery: routeQuery,
        complaintType: complaintType,
        customerTypeQuery: customerTypeQuery,
        fromDate: fromDate,
        toDate: toDate,
      );

      assignSerialNumbersComplaintReport(
        results,
        start: pageIndex * complaintReportPageSize + 1,
      );

      complaintReportCurrentPageIndex = pageIndex;
      _processFetchedDataForComplaintReport(results);
    } catch (e) {
      print("Error fetching complaint report page $pageIndex: $e");
    } finally {
      isLoadingComplaintReport = false;
      notifyListeners();
    }
  }

  int? notificationsCount;
  int? employeeCount;
  int? totalCount;
  int? missingAdjustmentCount;
  int? lostAdjustmentCount;
  int? customersCount;

  bool isReportSidebarVisible = true;

  void toggleReportSidebarVisibility() {
    isReportSidebarVisible = !isReportSidebarVisible;
    notifyListeners();
  }

  int _selectedReportIndex = 0;

  int get selectedReportIndex => _selectedReportIndex;

  void setSelectedReportIndex(int index) {
    _selectedReportIndex = index;
    notifyListeners();
  }

  String _currentServiceTab = 'New';
  String get currentServiceTab => _currentServiceTab;

  void updateServiceTab(String item) {
    _currentServiceTab = item;
    notifyListeners();
  }

  String _currentCustomerTab = 'Active Customers';
  String get currentCustomerTab => _currentCustomerTab;

  void updateCustomerTab(String item) {
    _currentCustomerTab = item;
    notifyListeners();
  }

  void clearDateBM() {
    fromDateExecutiveReport = null;
    toDateExecutiveReport = null;
    fromDateCurrentReportRoute = null;
    toDateCurrentReportRoute = null;
    notifyListeners();
  }

  void clearRegionFilter() {
    selectedRegionId = null;
    _selectedRegionName = 'null';
    notifyListeners();
  }

  Future<void> downloadStoreReportAsExcel() async {
    try {
      final filterType = selectedFilter;

      // Fetch ALL data for the selected filter (bypass pagination)
      List<List<String>> rows = await _fetchAllRowsForExcel(filterType);

      // Check if there's data to download
      if (rows.isEmpty) {
        throw Exception('No data available to download');
      }

      // Get filter parameters
      final params = _getFilterParameters(filterType);

      // Create Excel
      final excel = Excel.createExcel();
      final sheet = excel['Sheet1'];

      // Add title
      String title = _getReportTitle(filterType);
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
          .value = title;
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
          .cellStyle = CellStyle(
        bold: true,
        fontSize: 16,
      );

      // Add metadata
      int currentRow = 1;
      if (params['fromDate'] != null && params['toDate'] != null) {
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: 0, rowIndex: currentRow))
            .value = 'Period: ${params['fromDate']} to ${params['toDate']}';
        currentRow++;
      }

      if (params['selectedProduct'] != null &&
          params['selectedProduct']!.isNotEmpty) {
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: 0, rowIndex: currentRow))
            .value = 'Product: ${params['selectedProduct']}';
        currentRow++;
      }
      if (params['selectedRoute'] != null &&
          params['selectedRoute']!.isNotEmpty) {
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: 0, rowIndex: currentRow))
            .value = 'Route: ${params['selectedRoute']}';
        currentRow++;
      }
      if (params['selectedExecutive'] != null &&
          params['selectedExecutive']!.isNotEmpty) {
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: 0, rowIndex: currentRow))
            .value = 'Executive: ${params['selectedExecutive']}';
        currentRow++;
      }

      currentRow++; // Empty row

      // Add headers
      List<String> headers = _getHeaders(filterType);
      for (var i = 0; i < headers.length; i++) {
        var cell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: i, rowIndex: currentRow));
        cell.value = headers[i];
        cell.cellStyle = CellStyle(
          bold: true,
          horizontalAlign: HorizontalAlign.Center,
          verticalAlign: VerticalAlign.Center,
          backgroundColorHex: "#3F9DE0",
          fontColorHex: "#FFFFFF",
        );
        // sheet.setColAutoFit(i);
        sheet.setColWidth(0, 6); // SL
        sheet.setColWidth(1, 15); // Date
        sheet.setColWidth(2, 12); // Time
        sheet.setColWidth(3, 25); // Particulars
        sheet.setColWidth(4, 20); // Product
        sheet.setColWidth(5, 10); // Qty
        sheet.setColWidth(6, 20); // From
        sheet.setColWidth(7, 20);
      }

      currentRow++;

      // Add data rows
      int serialNumber = 1;
      for (var rowData in rows) {
        sheet
            .cell(CellIndex.indexByColumnRow(
                columnIndex: 0, rowIndex: currentRow))
            .value = serialNumber;

        for (var i = 0; i < rowData.length && i < headers.length - 1; i++) {
          var cell = sheet.cell(CellIndex.indexByColumnRow(
              columnIndex: i + 1, rowIndex: currentRow));
          cell.value = rowData[i];

          if (i >= 3) {
            cell.cellStyle = CellStyle(
              horizontalAlign: HorizontalAlign.Center,
            );
          }
        }

        serialNumber++;
        currentRow++;
      }

      // Add summary
      _addSummaryRows(sheet, filterType, rows, currentRow);

      // Save and download
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        final fileName = _getFileName(filterType);
        // final blob = html.Blob(
        //   [bytes],
        //   'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        // );
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", fileName)
        //   ..click();
        // html.Url.revokeObjectUrl(url);

        debugPrint('✅ Excel downloaded successfully: $fileName');
      }
    } catch (e) {
      debugPrint(' Error generating Excel: $e');
      rethrow;
    }
  }

  // Add a method to reset pagination state
  void resetPaginationState() {
    currentPage = 1;
    currentPageRoute = 1;
    currentPageExecutive = 1;
    currentPageWareHouse = 1;
    currentPageStoreManager = 1;

    lastDocument = null;
    lastInventoryReportDoc = null;
    lastRouteDoc = null;
    lastExecutiveDoc = null;

    pageSnapshots.clear();
    inventoryInPageSnapshots.clear();
    inventoryOutPageSnapshots.clear();
    routePageSnapshots.clear();
    executivePageSnapshots.clear();

    hasMore = true;
    hasMoreInventoryReports = true;
    hasMoreRouteDocs = true;
    hasMoreExecutiveDocs = true;

    notifyListeners();
  }

  // Future<void> applyAllFiltersUniformly() async {
  //   String currentFilter = selectedFilter;
  //
  //   // Get all current filter values
  //   String? regionId = selectedRegionId;
  //   DateTime? fromDate;
  //   DateTime? toDate;
  //   String? productId;
  //   String? routeId = selectedRouteForCurrentReport;
  //   String? executiveId = selectedExecutiveForCurrentReport;
  //   String? productionUnitId; // NEW: Production Unit
  //
  //
  //   // Get dates based on current filter
  //   switch (currentFilter) {
  //     case 'Inventory In':
  //       fromDate = fromDateCurrentReportInventoryIn;
  //       toDate = toDateCurrentReportInventoryIn;
  //       productId = selectedProductInventoryIn;
  //       productionUnitId = selectedProductionUnitInventoryIn; // NEW
  //
  //       break;
  //     case 'Inventory Out':
  //       fromDate = fromDateCurrentReportInventoryOut;
  //       toDate = toDateCurrentReportInventoryOut;
  //       productId = selectedProductInventoryOut;
  //       productionUnitId = selectedProductionUnitInventoryOut; // NEW
  //
  //       break;
  //     case 'Route':
  //       fromDate = fromDateCurrentReportRoute;
  //       toDate = toDateCurrentReportRoute;
  //       productId = selectedRouteProduct;
  //       break;
  //     case 'SalesExecutive':
  //       fromDate = fromDateExecutiveReport;
  //       toDate = toDateExecutiveReport;
  //       productId = selectedSalesExecutiveProduct;
  //       break;
  //     case 'Warehouse':
  //       fromDate = fromDateCurrentReportWareHouse;
  //       toDate = toDateCurrentReportWareHouse;
  //       productId = selectedWarehouseProduct;
  //       break;
  //     case 'All':
  //       fromDate = transferAlReporFromDate;
  //       toDate = transferAlReporToDate;
  //       productId = selectedProductAllTransfer;
  //       break;
  //   }
  //
  //   print('=== APPLYING FILTERS ===');
  //   print('Filter: $currentFilter');
  //   print('Region: $regionId');
  //   print('Product: $productId');
  //   print('Production Unit: $productionUnitId'); // NEW
  //   print('From Date: $fromDate');
  //   print('To Date: $toDate');
  //   print('Route: $routeId');
  //   print('Executive: $executiveId');
  //
  //   // Reset to page 1
  //   // currentPage = 1;
  //   // currentPageRoute = 1;
  //   // currentPageExecutive = 1;
  //   // currentPageWareHouse = 1;
  //   resetPaginationState();
  //
  //
  //   // Apply filters based on current tab
  //   switch (currentFilter) {
  //     case 'Inventory In':
  //       await calculateTotalPagesInvetry('Inventory In', regionId: regionId,productionUnitId: productionUnitId,
  //         productId: productId,  // PASS PRODUCT ID
  //       );
  //       await getInventoryInOutReports(
  //         'Inventory In',
  //         regionId: regionId,
  //         productId: productId,
  //         fromDate: fromDate,
  //         toDate: toDate,
  //         productionUnitId: productionUnitId,
  //
  //       );
  //       break;
  //
  //     case 'Inventory Out':
  //       await calculateTotalPagesInvetry('OUT', regionId: regionId,productionUnitId: productionUnitId,
  //         productId: productId,  // PASS PRODUCT ID
  //       );
  //       await getInventoryInOutReports(
  //           'OUT',
  //           regionId: regionId,
  //           productId: productId,
  //           fromDate: fromDate,
  //           toDate: toDate,
  //           productionUnitId: productionUnitId
  //       );
  //       break;
  //
  //     case 'Route':
  //       await calculateTotalPagesRouteReports(regionId: regionId);
  //       await getRouteTransferReports(
  //         regionId: regionId,
  //         productId: productId,
  //         fromDate: fromDate,
  //         toDate: toDate,
  //       );
  //       // Apply route filter if selected
  //       if (routeId != null && routeId.isNotEmpty) {
  //         applyRouteReportFilters();
  //       }
  //       break;
  //
  //     case 'SalesExecutive':
  //       await calculateTotalPagesExecutiveReports(regionId: regionId);
  //       await getExecutiveTransferReports(
  //         regionId: regionId,
  //         productId: productId,
  //         fromDate: fromDate,
  //         toDate: toDate,
  //       );
  //       // Apply executive filter if selected
  //       if (executiveId != null && executiveId.isNotEmpty) {
  //         applyExecutiveReportFilters();
  //       }
  //       break;
  //
  //     case 'Warehouse':
  //       await calculateTotalPagesWareHouseReports(regionId: regionId);
  //       await getWareHouseTransferReports(
  //         regionId: regionId,
  //         productId: productId,
  //         fromDate: fromDate,
  //         toDate: toDate,
  //       );
  //       break;
  //
  //     case 'All':
  //       await calculateTotalPages(regionId: regionId);
  //       await fetchAllStoreTransferReport(
  //         regionId: regionId,
  //         productId: productId,
  //         fromDate: fromDate,
  //         toDate: toDate,
  //       );
  //       break;
  //   }
  //
  //   notifyListeners();
  // }

  List<RegionModel> _regionsList = [];

  List<RegionModel> get regionsList => _regionsList;

  /// Fetch ALL rows for Excel (no pagination limit)
  Future<List<List<String>>> _fetchAllRowsForExcel(String filterType) async {
    switch (filterType) {
      case 'Inventory In':
        return await _fetchAllInventoryInRows();
      case 'Inventory Out':
        return await _fetchAllInventoryOutRows();
      case 'Route':
        return await _fetchAllRouteRows();
      case 'SalesExecutive':
        return await _fetchAllExecutiveRows();
      case 'Warehouse':
        return await _fetchAllWarehouseRows();
      case 'All':
        return await _fetchAllTransferRows();
      default:
        return [];
    }
  }

  /// Fetch ALL transfer rows (for "All" filter) - NO LIMIT

  /// Fetch ALL transfer rows (for "All" filter) - NO PAGINATION
  Future<List<List<String>>> _fetchAllTransferRows() async {
    List<List<String>> tempRows = [];

    try {
      DateTime day = DateTime.now();
      DateTime queryFromDate =
          transferAlReporFromDate ?? DateTime(day.year, day.month, day.day);
      DateTime queryToDate = transferAlReporToDate != null
          ? DateTime(transferAlReporToDate!.year, transferAlReporToDate!.month,
              transferAlReporToDate!.day, 23, 59, 59)
          : DateTime(day.year, day.month, day.day, 23, 59, 59);

      String? productId = selectedProductAllTransfer;

      // Query for transfers - NO LIMIT
      Query transferQuery = db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .orderBy('ADDED_DATE', descending: true);

      // Query for inventory - NO LIMIT
      Query inventoryQuery = db
          .collection('STOCK_TRANSFER')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .where('INVENTORY_STATUS', whereIn: [
        "Inventory In",
        'Inventory Out',
        "OUT"
      ]).orderBy('ADDED_DATE', descending: true);

      final transferSnapshot = await transferQuery.get();
      final inventorySnapshot = await inventoryQuery.get();

      String? selectedProductName;
      bool isFiveGallonBottleProduct = false;
      bool isFilledBottle = false;
      bool isEmptyBottle = false;

      if (productId != null) {
        try {
          final product =
              allProducts.firstWhere((p) => p.productId == productId);
          selectedProductName = product.productName;
          isFiveGallonBottleProduct =
              selectedProductName.toLowerCase().contains("five gallon") ||
                  selectedProductName.toLowerCase().contains("5 gallon");
          isFilledBottle = selectedProductName.toLowerCase().contains("filled");
          isEmptyBottle = selectedProductName.toLowerCase().contains("empty");
        } catch (e) {
          print('Error finding product: $e');
        }
      }

      // Process transfer documents
      for (var element in transferSnapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
        DateTime date = dataMap['ADDED_DATE'] != null
            ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
        String transferType = dataMap['TRANSFER_TYPE'] ?? '';
        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        // Empty bottles logic
        if (emptyBottles > 0) {
          bool shouldAdd =
              productId == null || (isFiveGallonBottleProduct && isEmptyBottle);
          if (shouldAdd) {
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '$addedByType - EMPTY BOTTLES',
              emptyBottles.toString(),
              '0',
            ]);
          }
        }

        // Filled bottles logic
        if (filledBottles > 0) {
          bool shouldAdd = productId == null ||
              (isFiveGallonBottleProduct && isFilledBottle);
          if (shouldAdd) {
            String inventryIn =
                transferType == 'LOADED' ? filledBottles.toString() : '0';
            String inventryOut =
                transferType == 'UNLOADED' ? filledBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '$addedByType - FILLED BOTTLES',
              inventryIn,
              inventryOut,
            ]);
          }
        }

        // Other products logic
        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = product['productName'] ?? 'Unknown';
              String quantity = product['quantity']?.toString() ?? '0';
              String productIdFromData = product['productId'] ?? '';

              bool shouldAdd = productId == null ||
                  (!isFiveGallonBottleProduct &&
                      productIdFromData == productId);
              if (shouldAdd) {
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  '$addedByType - $productName',
                  quantity,
                  '0',
                ]);
              }
            }
          }
        }
      }

      // Process inventory documents
      for (var element in inventorySnapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
        DateTime date = dataMap['ADDED_DATE'] != null
            ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
        String inventoryStatus = dataMap['INVENTORY_STATUS'] ?? '';
        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        // Empty bottles
        if (emptyBottles > 0) {
          bool shouldAdd =
              productId == null || (isFiveGallonBottleProduct && isEmptyBottle);
          if (shouldAdd) {
            String inventryIn = inventoryStatus == 'Inventory In'
                ? emptyBottles.toString()
                : '0';
            String inventryOut =
                (inventoryStatus == 'Inventory Out' || inventoryStatus == 'OUT')
                    ? emptyBottles.toString()
                    : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '$addedByType - EMPTY BOTTLES ($inventoryStatus)',
              inventryIn,
              inventryOut,
            ]);
          }
        }

        // Filled bottles
        if (filledBottles > 0) {
          bool shouldAdd = productId == null ||
              (isFiveGallonBottleProduct && isFilledBottle);
          if (shouldAdd) {
            String inventryIn = inventoryStatus == 'Inventory In'
                ? filledBottles.toString()
                : '0';
            String inventryOut =
                (inventoryStatus == 'Inventory Out' || inventoryStatus == 'OUT')
                    ? filledBottles.toString()
                    : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '$addedByType - FILLED BOTTLES ($inventoryStatus)',
              inventryIn,
              inventryOut,
            ]);
          }
        }

        // Other products
        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = product['productName'] ?? 'Unknown';
              String quantity = product['quantity']?.toString() ?? '0';
              String productIdFromData = product['productId'] ?? '';

              bool shouldAdd = productId == null ||
                  (!isFiveGallonBottleProduct &&
                      productIdFromData == productId);
              if (shouldAdd) {
                String inventryIn =
                    inventoryStatus == 'Inventory In' ? quantity : '0';
                String inventryOut = (inventoryStatus == 'Inventory Out' ||
                        inventoryStatus == 'OUT')
                    ? quantity
                    : '0';
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  '$addedByType - $productName ($inventoryStatus)',
                  inventryIn,
                  inventryOut,
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} total rows for Excel (All filter)');
    } catch (e) {
      print('❌ Error fetching all transfer rows: $e');
    }

    return tempRows;
  }

  /// Fetch ALL inventory in rows - NO PAGINATION
  Future<List<List<String>>> _fetchAllInventoryInRows() async {
    List<List<String>> tempRows = [];

    try {
      DateTime day = DateTime.now();
      DateTime queryFromDate = fromDateCurrentReportInventoryIn ??
          DateTime(day.year, day.month, day.day);
      DateTime queryToDate = fromDateCurrentReportInventoryIn != null
          ? DateTime(
              toDateCurrentReportInventoryIn!.year,
              toDateCurrentReportInventoryIn!.month,
              toDateCurrentReportInventoryIn!.day,
              23,
              59,
              59)
          : DateTime(day.year, day.month, day.day, 23, 59, 59);

      String? productId = selectedProductInventoryIn;

      // Query WITHOUT .limit()
      Query query = db
          .collection('STOCK_TRANSFER')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .where('INVENTORY_STATUS', isEqualTo: 'Inventory In')
          .orderBy('ADDED_DATE', descending: true);

      final snapshot = await query.get();

      for (var element in snapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
        DateTime date = (dataMap['ADDED_DATE'] as Timestamp).toDate();
        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        // Apply product filter if needed
        bool matchesFilter = productId == null;

        if (emptyBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'empty')) {
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              'EMPTY BOTTLES',
              emptyBottles.toString(),
            ]);
          }
        }

        if (filledBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'filled')) {
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              'FILLED BOTTLES',
              filledBottles.toString(),
            ]);
          }
        }

        // Other products
        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productIdFromData = product['productId'] ?? '';
              if (matchesFilter || productIdFromData == productId) {
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  addedByType,
                  product['productName'] ?? 'Unknown',
                  product['quantity']?.toString() ?? '0',
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} Inventory In rows for Excel');
    } catch (e) {
      print('❌ Error fetching inventory in rows: $e');
    }

    return tempRows;
  }

  /// Fetch ALL inventory out rows - NO PAGINATION
  Future<List<List<String>>> _fetchAllInventoryOutRows() async {
    List<List<String>> tempRows = [];

    try {
      DateTime day = DateTime.now();
      DateTime queryFromDate = fromDateCurrentReportInventoryOut ??
          DateTime(day.year, day.month, day.day);
      DateTime queryToDate = toDateCurrentReportInventoryOut != null
          ? DateTime(
              toDateCurrentReportInventoryOut!.year,
              toDateCurrentReportInventoryOut!.month,
              toDateCurrentReportInventoryOut!.day,
              23,
              59,
              59)
          : DateTime(day.year, day.month, day.day, 23, 59, 59);

      String? productId = selectedProductInventoryOut;

      // Query WITHOUT .limit()
      Query query = db
          .collection('STOCK_TRANSFER')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .where('INVENTORY_STATUS', whereIn: ['Inventory Out', 'OUT']).orderBy(
              'ADDED_DATE',
              descending: true);

      final snapshot = await query.get();

      for (var element in snapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
        DateTime date = (dataMap['ADDED_DATE'] as Timestamp).toDate();
        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        bool matchesFilter = productId == null;

        if (emptyBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'empty')) {
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              'EMPTY BOTTLES',
              emptyBottles.toString(),
            ]);
          }
        }

        if (filledBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'filled')) {
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              'FILLED BOTTLES',
              filledBottles.toString(),
            ]);
          }
        }

        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productIdFromData = product['productId'] ?? '';
              if (matchesFilter || productIdFromData == productId) {
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  addedByType,
                  product['productName'] ?? 'Unknown',
                  product['quantity']?.toString() ?? '0',
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} Inventory Out rows for Excel');
    } catch (e) {
      print('❌ Error fetching inventory out rows: $e');
    }

    return tempRows;
  }

  /// Fetch ALL route rows - NO PAGINATION
  Future<List<List<String>>> _fetchAllRouteRows() async {
    List<List<String>> tempRows = [];

    try {
      DateTime day = DateTime.now();
      DateTime queryFromDate =
          fromDateCurrentReportRoute ?? DateTime(day.year, day.month, day.day);
      DateTime queryToDate = toDateCurrentReportRoute != null
          ? DateTime(
              toDateCurrentReportRoute!.year,
              toDateCurrentReportRoute!.month,
              toDateCurrentReportRoute!.day,
              23,
              59,
              59)
          : DateTime(day.year, day.month, day.day, 23, 59, 59);

      String? productId = selectedRouteProduct;
      String? routeId = selectedForStock;

      // Query WITHOUT .limit()
      Query query = db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .orderBy('ADDED_DATE', descending: true);

      final snapshot = await query.get();

      for (var element in snapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

        // Apply route filter
        String transferToId = dataMap['TRANSFER_TO_ID'] ?? '';
        if (routeId != null && transferToId != routeId) continue;

        DateTime date = (dataMap['ADDED_DATE'] as Timestamp).toDate();
        String routeName = dataMap['TRANSFER_TO'] ?? '';
        String transferType = dataMap['TRANSFER_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        bool matchesFilter = productId == null;

        if (emptyBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'empty')) {
            String loaded =
                transferType == 'LOADED' ? emptyBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? emptyBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              routeName,
              'EMPTY BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (filledBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'filled')) {
            String loaded =
                transferType == 'LOADED' ? filledBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? filledBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              routeName,
              'FILLED BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productIdFromData = product['productId'] ?? '';
              if (matchesFilter || productIdFromData == productId) {
                String quantity = product['quantity']?.toString() ?? '0';
                String loaded = transferType == 'LOADED' ? quantity : '0';
                String unloaded = transferType == 'UNLOADED' ? quantity : '0';
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  routeName,
                  product['productName'] ?? 'Unknown',
                  loaded,
                  unloaded,
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} Route rows for Excel');
    } catch (e) {
      print('❌ Error fetching route rows: $e');
    }

    return tempRows;
  }

  /// Fetch ALL executive rows - NO PAGINATION
  Future<List<List<String>>> _fetchAllExecutiveRows() async {
    List<List<String>> tempRows = [];

    try {
      DateTime day = DateTime.now();
      DateTime queryFromDate =
          fromDateExecutiveReport ?? DateTime(day.year, day.month, day.day);
      DateTime queryToDate = toDateExecutiveReport != null
          ? DateTime(toDateExecutiveReport!.year, toDateExecutiveReport!.month,
              toDateExecutiveReport!.day, 23, 59, 59)
          : DateTime(day.year, day.month, day.day, 23, 59, 59);

      String? productId = selectedSalesExecutiveProduct;
      String? executiveId = selectedExecutiveForCurrentReport;

      // Query WITHOUT .limit()
      Query query = db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .orderBy('ADDED_DATE', descending: true);

      final snapshot = await query.get();

      for (var element in snapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

        // Apply executive filter
        String transferToId = dataMap['TRANSFER_TO_ID'] ?? '';
        if (executiveId != null && transferToId != executiveId) continue;

        DateTime date = (dataMap['ADDED_DATE'] as Timestamp).toDate();
        String executiveName = dataMap['TRANSFER_TO'] ?? '';
        String transferType = dataMap['TRANSFER_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        bool matchesFilter = productId == null;

        if (emptyBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'empty')) {
            String loaded =
                transferType == 'LOADED' ? emptyBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? emptyBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              executiveName,
              'EMPTY BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (filledBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'filled')) {
            String loaded =
                transferType == 'LOADED' ? filledBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? filledBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              executiveName,
              'FILLED BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productIdFromData = product['productId'] ?? '';
              if (matchesFilter || productIdFromData == productId) {
                String quantity = product['quantity']?.toString() ?? '0';
                String loaded = transferType == 'LOADED' ? quantity : '0';
                String unloaded = transferType == 'UNLOADED' ? quantity : '0';
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  executiveName,
                  product['productName'] ?? 'Unknown',
                  loaded,
                  unloaded,
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} Executive rows for Excel');
    } catch (e) {
      print('❌ Error fetching executive rows: $e');
    }

    return tempRows;
  }

  /// Fetch ALL warehouse rows - NO PAGINATION
  Future<List<List<String>>> _fetchAllWarehouseRows() async {
    List<List<String>> tempRows = [];

    try {
      DateTime day = DateTime.now();
      DateTime queryFromDate = fromDateCurrentReportWareHouse ??
          DateTime(day.year, day.month, day.day);
      DateTime queryToDate = toDateCurrentReportWareHouse != null
          ? DateTime(
              toDateCurrentReportWareHouse!.year,
              toDateCurrentReportWareHouse!.month,
              toDateCurrentReportWareHouse!.day,
              23,
              59,
              59)
          : DateTime(day.year, day.month, day.day, 23, 59, 59);

      String? productId = selectedWarehouseProduct;

      // Query WITHOUT .limit()
      Query query = db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .where('ADDED_BY_TYPE', isEqualTo: 'WAREHOUSE')
          .orderBy('ADDED_DATE', descending: true);

      final snapshot = await query.get();

      for (var element in snapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
        DateTime date = (dataMap['ADDED_DATE'] as Timestamp).toDate();
        String particulars = dataMap['TRANSFER_TO'] ?? '';
        String transferType = dataMap['TRANSFER_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        bool matchesFilter = productId == null;

        if (emptyBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'empty')) {
            String loaded =
                transferType == 'LOADED' ? emptyBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? emptyBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              particulars,
              'EMPTY BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (filledBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'filled')) {
            String loaded =
                transferType == 'LOADED' ? filledBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? filledBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              particulars,
              'FILLED BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productIdFromData = product['productId'] ?? '';
              if (matchesFilter || productIdFromData == productId) {
                String quantity = product['quantity']?.toString() ?? '0';
                String loaded = transferType == 'LOADED' ? quantity : '0';
                String unloaded = transferType == 'UNLOADED' ? quantity : '0';
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  particulars,
                  product['productName'] ?? 'Unknown',
                  loaded,
                  unloaded,
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} Warehouse rows for Excel');
    } catch (e) {
      print('❌ Error fetching warehouse rows: $e');
    }

    return tempRows;
  }

  /// Helper method to check if product matches filter
  bool _matchesProductFilter(String? productId, String bottleType) {
    if (productId == null) return true;

    try {
      final product = allProducts.firstWhere((p) => p.productId == productId);
      String productName = product.productName.toLowerCase();
      bool isFiveGallon = productName.contains("five gallon") ||
          productName.contains("5 gallon");

      if (!isFiveGallon) return false;

      if (bottleType == 'empty') {
        return productName.contains("empty");
      } else if (bottleType == 'filled') {
        return productName.contains("filled");
      }
    } catch (e) {
      print('Error in product filter: $e');
    }

    return false;
  }

  /// Get filter parameters based on filter type
  Map<String, String?> _getFilterParameters(String filterType) {
    final dateFormatter = DateFormat('dd/MM/yyyy');

    switch (filterType) {
      case 'Inventory In':
        return {
          'fromDate': fromDateCurrentReportInventoryIn != null
              ? dateFormatter.format(fromDateCurrentReportInventoryIn!)
              : null,
          'toDate': toDateCurrentReportInventoryIn != null
              ? dateFormatter.format(toDateCurrentReportInventoryIn!)
              : null,
          'selectedProduct': selectedProductInventoryIn,
          'selectedRoute': null,
          'selectedExecutive': null,
        };

      case 'Inventory Out':
        return {
          'fromDate': fromDateCurrentReportInventoryOut != null
              ? dateFormatter.format(fromDateCurrentReportInventoryOut!)
              : null,
          'toDate': toDateCurrentReportInventoryOut != null
              ? dateFormatter.format(toDateCurrentReportInventoryOut!)
              : null,
          'selectedProduct': selectedProductInventoryOut,
          'selectedRoute': null,
          'selectedExecutive': null,
        };

      case 'Route':
        return {
          'fromDate': fromDateCurrentReportRoute != null
              ? dateFormatter.format(fromDateCurrentReportRoute!)
              : null,
          'toDate': toDateCurrentReportRoute != null
              ? dateFormatter.format(toDateCurrentReportRoute!)
              : null,
          'selectedProduct': selectedRouteProduct,
          'selectedRoute': selectedForStock,
          'selectedExecutive': null,
        };

      case 'SalesExecutive':
        return {
          'fromDate': fromDateExecutiveReport != null
              ? dateFormatter.format(fromDateExecutiveReport!)
              : null,
          'toDate': toDateExecutiveReport != null
              ? dateFormatter.format(toDateExecutiveReport!)
              : null,
          'selectedProduct': selectedSalesExecutiveProduct,
          'selectedRoute': null,
          'selectedExecutive': selectedExecutiveForCurrentReport,
        };

      case 'Warehouse':
        return {
          'fromDate': fromDateCurrentReportWareHouse != null
              ? dateFormatter.format(fromDateCurrentReportWareHouse!)
              : null,
          'toDate': toDateCurrentReportWareHouse != null
              ? dateFormatter.format(toDateCurrentReportWareHouse!)
              : null,
          'selectedProduct': selectedWarehouseProduct,
          'selectedRoute': null,
          'selectedExecutive': null,
        };

      case 'All':
        return {
          'fromDate': transferAlReporFromDate != null
              ? dateFormatter.format(transferAlReporFromDate!)
              : null,
          'toDate': transferAlReporToDate != null
              ? dateFormatter.format(transferAlReporToDate!)
              : null,
          'selectedProduct': selectedProductAllTransfer,
          'selectedRoute': null,
          'selectedExecutive': null,
        };

      default:
        return {
          'fromDate': null,
          'toDate': null,
          'selectedProduct': null,
          'selectedRoute': null,
          'selectedExecutive': null,
        };
    }
  }

  /// Get report title based on filter type
  String _getReportTitle(String filterType) {
    switch (filterType) {
      case 'Inventory In':
        return 'Store Report - Inventory In';
      case 'Inventory Out':
        return 'Store Report - Inventory Out';
      case 'Route':
        return 'Store Report - Route Transfer';
      case 'SalesExecutive':
        return 'Store Report - Sales Executive Transfer';
      case 'Warehouse':
        return 'Store Report - Warehouse Transfer';
      case 'All':
        return 'Store Report - All Transactions';
      default:
        return 'Store Report';
    }
  }

  /// Get headers based on filter type
  List<String> _getHeaders(String filterType) {
    switch (filterType) {
      case 'Inventory In':
        return ['SL', 'Date', 'Time', 'Particulars', 'Products', 'Count'];
      case 'Inventory Out':
        return ['SL', 'Date', 'Time', 'Particulars', 'Products', 'Count'];
      case 'Route':
        return [
          'SL',
          'Date',
          'Time',
          'Routes',
          'Products',
          'Loaded',
          'Unloaded'
        ];
      case 'SalesExecutive':
        return [
          'SL',
          'Date',
          'Time',
          'Executive',
          'Products',
          'Loaded',
          'Unloaded'
        ];
      case 'Warehouse':
        return [
          'SL',
          'Date',
          'Time',
          'Particulars',
          'Products',
          'Loaded',
          'Unloaded'
        ];
      case 'All':
        return [
          'SL',
          'Date',
          'Time',
          'Particulars',
          'Inventory In',
          'Inventory Out'
        ];
      default:
        return ['SL', 'Date', 'Time', 'Particulars', 'Details'];
    }
  }

  /// Get filename based on filter type
  String _getFileName(String filterType) {
    final dateStr = DateFormat('ddMMyyyy_HHmmss').format(DateTime.now());
    final filterName = filterType.toLowerCase().replaceAll(' ', '_');
    return 'store_report_${filterName}_$dateStr.xlsx';
  }

  /// Add summary rows
  void _addSummaryRows(
      Sheet sheet, String filterType, List<List<String>> rows, int startRow) {
    if (rows.isEmpty) return;

    startRow++;

    switch (filterType) {
      case 'Inventory In':
      case 'Inventory Out':
        int totalCount = 0;
        for (var row in rows) {
          if (row.length > 4 && row[4].isNotEmpty) {
            totalCount += int.tryParse(row[4]) ?? 0;
          }
        }

        var cell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: startRow));
        cell.value = 'Total Count:';
        cell.cellStyle = CellStyle(bold: true);

        var countCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: startRow));
        countCell.value = totalCount;
        countCell.cellStyle =
            CellStyle(bold: true, backgroundColorHex: "#FFFACD");
        break;

      case 'Route':
      case 'SalesExecutive':
      case 'Warehouse':
        int totalLoaded = 0;
        int totalUnloaded = 0;

        for (var row in rows) {
          if (row.length > 4 && row[4].isNotEmpty) {
            totalLoaded += int.tryParse(row[4]) ?? 0;
          }
          if (row.length > 5 && row[5].isNotEmpty) {
            totalUnloaded += int.tryParse(row[5]) ?? 0;
          }
        }

        var labelCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: startRow));
        labelCell.value = 'Total:';
        labelCell.cellStyle = CellStyle(bold: true);

        var loadedCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: startRow));
        loadedCell.value = totalLoaded;
        loadedCell.cellStyle =
            CellStyle(bold: true, backgroundColorHex: "#FFFACD");

        var unloadedCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: startRow));
        unloadedCell.value = totalUnloaded;
        unloadedCell.cellStyle =
            CellStyle(bold: true, backgroundColorHex: "#FFFACD");
        break;

      case 'All':
        int totalIn = 0;
        int totalOut = 0;

        for (var row in rows) {
          if (row.length > 3 && row[3].isNotEmpty) {
            totalIn += int.tryParse(row[3]) ?? 0;
          }
          if (row.length > 4 && row[4].isNotEmpty) {
            totalOut += int.tryParse(row[4]) ?? 0;
          }
        }

        var labelCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: startRow));
        labelCell.value = 'Total:';
        labelCell.cellStyle = CellStyle(bold: true);

        var inCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: startRow));
        inCell.value = totalIn;
        inCell.cellStyle = CellStyle(bold: true, backgroundColorHex: "#FFFACD");

        var outCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: startRow));
        outCell.value = totalOut;
        outCell.cellStyle =
            CellStyle(bold: true, backgroundColorHex: "#FFFACD");
        break;
    }
  }

  String? selectedProductionUnitInventoryIn;
  String? selectedProductionUnitInventoryOut;

  //
//  // ── Price Request Report ──────────────────
// ============================================================
// BRANCH MANAGER PROVIDER — PAGINATION + PET BOTTLE FOC FIX
// Replace only the fields/methods shown below inside your
// existing BranchManagerProvider class.
// ============================================================

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ─── PRICE REQUEST FIELDS (BIGQUERY) ─────────────────────
  String _priceRequestType = 'WATER_PRICE';
  String _priceRequestStatus = 'PENDING';
  String _priceRequestSearchText = '';
  DateTime? _priceReqFromDate;
  DateTime? _priceReqToDate;
  String _priceReqRoute = 'All';
  String _priceReqRegion = 'Region';
  String _priceReqStaffType = 'Staff Type';
  String _priceReqStaffName = 'Staff';

  bool _isLoadingPriceRequests = false;
  bool _isPriceRequestFetched = false;

  int priceReportTotalCount = 0;
  int priceReportTotalPages = 1;
  int priceReportCurrentPageIndex = 0;
  int priceReportPageSize = 50;

  List<String> _priceReqRouteList = [];

  List<WaterPriceRequestModel> waterPriceRequestList = [];
  List<PetBottlePriceRequestModel> petBottleRequestList = [];

  bool _isDownloadingPriceExcel = false;
  double _priceExcelProgress = 0.0;

  // Getters
  String get priceRequestType => _priceRequestType;
  String get priceRequestStatus => _priceRequestStatus;
  String get priceRequestSearchText => _priceRequestSearchText;
  DateTime? get priceReqFromDate => _priceReqFromDate;
  DateTime? get priceReqToDate => _priceReqToDate;
  String get priceReqRoute => _priceReqRoute;
  String get priceReqRegion => _priceReqRegion;
  String get priceReqStaffType => _priceReqStaffType;
  String get priceReqStaffName => _priceReqStaffName;
  bool get isLoadingPriceRequests => _isLoadingPriceRequests;
  bool get isPriceRequestFetched => _isPriceRequestFetched;
  List<String> get priceReqRouteList => _priceReqRouteList;
  bool get isDownloadingPriceExcel => _isDownloadingPriceExcel;
  double get priceExcelProgress => _priceExcelProgress;

  bool get hasPriceFilterSelected {
    final hasRegion = _priceReqRegion != 'Region' &&
        _priceReqRegion != 'All' &&
        _priceReqRegion.trim().isNotEmpty;
    final hasRoute = _priceReqRoute != 'Route' &&
        _priceReqRoute != 'All' &&
        _priceReqRoute.trim().isNotEmpty;
    final hasDate = _priceReqFromDate != null || _priceReqToDate != null;
    final hasStaffType = _priceReqStaffType != 'Staff Type' &&
        _priceReqStaffType != 'All' &&
        _priceReqStaffType.trim().isNotEmpty;
    final hasStaffName = _priceReqStaffName != 'Staff' &&
        _priceReqStaffName != 'All' &&
        _priceReqStaffName.trim().isNotEmpty;
    return hasRegion || hasRoute || hasDate || hasStaffType || hasStaffName;
  }

  // Setters
  void setPriceRequestType(String type) {
    _priceRequestType = type;
    notifyListeners();
  }

  void setPriceRequestStatus(String status) {
    _priceRequestStatus = status;
    notifyListeners();
  }

  void setPriceReqSearchText(String text) {
    _priceRequestSearchText = text;
    notifyListeners();
  }

  void setPriceReqFromDate(DateTime? date) {
    _priceReqFromDate = date;
    notifyListeners();
  }

  void setPriceReqToDate(DateTime? date) {
    _priceReqToDate = date;
    notifyListeners();
  }

  void setPriceReqRoute(String route) {
    _priceReqRoute = route;
    notifyListeners();
  }

  void setPriceReqRegion(String region) {
    _priceReqRegion = region;
    notifyListeners();
  }

  void setPriceReqStaffType(String staffType) {
    _priceReqStaffType = staffType;
    notifyListeners();
  }

  void setPriceReqStaffName(String staffName) {
    _priceReqStaffName = staffName;
    notifyListeners();
  }

  void clearPriceRequestFilters({String? defaultRegion}) {
    _priceRequestType = 'WATER_PRICE';
    _priceRequestStatus = 'PENDING';
    _priceRequestSearchText = '';
    _priceReqFromDate = null;
    _priceReqToDate = null;
    _priceReqRoute = 'All';
    if (defaultRegion != null &&
        defaultRegion.isNotEmpty &&
        defaultRegion != 'All' &&
        defaultRegion != 'Region') {
      _priceReqRegion = defaultRegion;
    } else {
      _priceReqRegion = 'Region';
    }
    _priceReqStaffType = 'Staff Type';
    _priceReqStaffName = 'Staff';
    _isLoadingPriceRequests = false;
    _isPriceRequestFetched = false;
    priceReportTotalCount = 0;
    priceReportTotalPages = 1;
    priceReportCurrentPageIndex = 0;
    waterPriceRequestList.clear();
    petBottleRequestList.clear();
    notifyListeners();
  }

  void refreshPriceRequestReport({String? defaultRegion}) {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
    clearPriceRequestFilters(defaultRegion: defaultRegion);
    fetchPriceRequestReport(
      page: 0,
      region: defaultRegion,
      fromDate: todayStart,
      toDate: todayEnd,
    );
  }

  // ─── FOC REQUEST FIELDS (BIGQUERY) ─────────────────────
  String _focRequestType = 'FOC';
  String _focRequestStatus = 'PENDING';
  DateTime? _focReqFromDate;
  DateTime? _focReqToDate;
  String _focReqRoute = 'All';
  String _focReqRegion = 'Region';
  String _focReqStaffType = 'Staff Type';
  String _focReqStaffName = 'Staff';

  bool _isLoadingFOCReport = false;
  bool _isFocReportFetched = false;

  int focReportTotalCount = 0;
  int focReportTotalPages = 1;
  int focReportCurrentPageIndex = 0;
  int focReportPageSize = 50;

  List<FOCCombinedModel> focRequestList = [];
  List<FOCCombinedModel> marketingFOCList = [];
  List<FOCCombinedModel> petBottleFOCList = [];

  bool _isDownloadingFOCExcel = false;
  double _focExcelProgress = 0.0;

  // Getters
  String get focRequestType => _focRequestType;
  String get focRequestStatus => _focRequestStatus;
  DateTime? get focReqFromDate => _focReqFromDate;
  DateTime? get focReqToDate => _focReqToDate;
  String get focReqRoute => _focReqRoute;
  String get focReqRegion => _focReqRegion;
  String get focReqStaffType => _focReqStaffType;
  String get focReqStaffName => _focReqStaffName;
  bool get isLoadingFOCReport => _isLoadingFOCReport;
  bool get isFocReportFetched => _isFocReportFetched;
  List<String> get focReqRouteList => _priceReqRouteList;
  bool get isDownloadingFOCExcel => _isDownloadingFOCExcel;
  double get focExcelProgress => _focExcelProgress;

  bool get hasFocFilterSelected {
    final hasRegion = _focReqRegion != 'Region' &&
        _focReqRegion != 'All' &&
        _focReqRegion.trim().isNotEmpty;
    final hasRoute = _focReqRoute != 'Route' &&
        _focReqRoute != 'All' &&
        _focReqRoute.trim().isNotEmpty;
    final hasDate = _focReqFromDate != null || _focReqToDate != null;
    final hasStaffType = _focReqStaffType != 'Staff Type' &&
        _focReqStaffType != 'All' &&
        _focReqStaffType.trim().isNotEmpty;
    final hasStaffName = _focReqStaffName != 'Staff' &&
        _focReqStaffName != 'All' &&
        _focReqStaffName.trim().isNotEmpty;
    return hasRegion || hasRoute || hasDate || hasStaffType || hasStaffName;
  }

  // Setters
  void setFOCRRequestType(String type) {
    _focRequestType = type;
    notifyListeners();
  }

  void setFOCRRequestStatus(String status) {
    _focRequestStatus = status;
    notifyListeners();
  }

  void setFOCRRequestFromDate(DateTime? date) {
    _focReqFromDate = date;
    notifyListeners();
  }

  void setFOCRRequestToDate(DateTime? date) {
    _focReqToDate = date;
    notifyListeners();
  }

  void setFOCRRequestRoute(String route) {
    _focReqRoute = route;
    notifyListeners();
  }

  void setFOCRRequestRegion(String region) {
    _focReqRegion = region;
    notifyListeners();
  }

  void setFOCRRequestStaffType(String staffType) {
    _focReqStaffType = staffType;
    notifyListeners();
  }

  void setFOCRRequestStaffName(String staffName) {
    _focReqStaffName = staffName;
    notifyListeners();
  }

  void clearFOCRFilters({String? defaultRegion}) {
    _focRequestType = 'FOC';
    _focRequestStatus = 'PENDING';
    _focReqFromDate = null;
    _focReqToDate = null;
    _focReqRoute = 'All';
    if (defaultRegion != null &&
        defaultRegion.isNotEmpty &&
        defaultRegion != 'All' &&
        defaultRegion != 'Region') {
      _focReqRegion = defaultRegion;
    }
    _focReqStaffType = 'Staff Type';
    _focReqStaffName = 'Staff';
    _isLoadingFOCReport = false;
    _isFocReportFetched = false;
    focReportTotalCount = 0;
    focReportTotalPages = 1;
    focReportCurrentPageIndex = 0;
    focRequestList.clear();
    marketingFOCList.clear();
    petBottleFOCList.clear();
    notifyListeners();
  }

  void refreshFOCReport({String? defaultRegion}) {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
    clearFOCRFilters(defaultRegion: defaultRegion);
    fetchFOCReport(
      page: 0,
      region: defaultRegion,
      fromDate: todayStart,
      toDate: todayEnd,
    );
  }

  // ─── FOC FETCH (BIGQUERY) ─────────────────────────
  Future<void> fetchFOCReport({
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
      _isLoadingFOCReport = true;
      _isFocReportFetched = true;
      focRequestList.clear();
      marketingFOCList.clear();
      petBottleFOCList.clear();
      notifyListeners();

      final limit = pageSize ?? focReportPageSize;
      String targetRegion = (region ?? _focReqRegion).trim();

      if (targetRegion == 'Region' ||
          targetRegion == 'All' ||
          targetRegion.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        final storedRegion = prefs.getString('region');
        if (storedRegion != null &&
            storedRegion.trim().isNotEmpty &&
            storedRegion != 'All' &&
            storedRegion != 'Region') {
          targetRegion = storedRegion.trim();
        }
      }
      if (targetRegion.isNotEmpty &&
          targetRegion != 'Region' &&
          targetRegion != 'All') {
        _focReqRegion = targetRegion;
      }

      // Branch Manager must never query across all regions
      if (targetRegion.isEmpty ||
          targetRegion == 'Region' ||
          targetRegion == 'All') {
        debugPrint(
            "⚠️ No branch region specified for BM FOC report. Request blocked.");
        _isLoadingFOCReport = false;
        notifyListeners();
        return;
      }

      final targetRoute = (route ?? _focReqRoute).trim();

      final Map<String, String> queryParams = {
        'region': targetRegion,
        'type': _focRequestType,
        'status': _focRequestStatus,
        'page': page.toString(),
        'pageSize': limit.toString(),
      };
      if (route != null &&
          route != 'Route' &&
          route != 'All' &&
          route.isNotEmpty) {
        _focReqRoute = route.trim();
        queryParams['route'] = _focReqRoute;
      } else {
        _focReqRoute = 'All';
      }

      if (staffType != null &&
          staffType != 'Staff Type' &&
          staffType != 'All' &&
          staffType.trim().isNotEmpty) {
        _focReqStaffType = staffType.trim();
        queryParams['staffType'] = _focReqStaffType;
      } else {
        _focReqStaffType = 'Staff Type';
      }

      if (staffName != null &&
          staffName != 'Staff' &&
          staffName != 'All' &&
          staffName.trim().isNotEmpty) {
        _focReqStaffName = staffName.trim();
        queryParams['staffName'] = _focReqStaffName;
      } else {
        _focReqStaffName = 'Staff';
      }

      _focReqFromDate = fromDate;
      _focReqToDate = toDate;
      if (fromDate != null) {
        queryParams['startDate'] =
            "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
      }
      if (toDate != null) {
        queryParams['endDate'] =
            "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}";
      }
      if (queryText != null && queryText.trim().isNotEmpty) {
        queryParams['queryText'] = queryText.trim();
      }

      final uri = Uri.parse(
              '$backendUrl/api/branch-manager/foc-request-report-bigquery')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        if (decoded is Map && decoded['success'] == false) {
          final errorMsg = decoded['message']?.toString() ??
              "Failed to fetch FOC report data";
          debugPrint("❌ Failed to fetch BM FOC Report BigQuery: $errorMsg");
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
          focReportTotalCount = decoded['totalCount'] is int
              ? decoded['totalCount']
              : int.tryParse(decoded['totalCount']?.toString() ?? '') ??
                  list.length;
          focReportTotalPages = decoded['totalPages'] is int
              ? decoded['totalPages']
              : ((focReportTotalCount / limit).ceil().clamp(1, 1 << 31));
          focReportCurrentPageIndex = page;
        } else {
          focReportTotalCount = list.length;
          focReportTotalPages = 1;
          focReportCurrentPageIndex = page;
        }

        for (var rawItem in list) {
          if (rawItem is Map<String, dynamic>) {
            final model = FOCCombinedModel.fromData(
              id: (rawItem['id'] ??
                      rawItem['ID'] ??
                      rawItem['CUSTOMER_ID'] ??
                      '')
                  .toString(),
              focData: rawItem,
              filterByApprovalStatus:
                  _focRequestStatus != 'ALL' ? _focRequestStatus : null,
            );

            if (_focRequestType == 'FOC') {
              if (!focRequestList.any((e) => e.id == model.id)) {
                focRequestList.add(model);
              }
            } else if (_focRequestType == 'MARKETING_FOC') {
              if (!marketingFOCList.any((e) => e.id == model.id)) {
                marketingFOCList.add(model);
              }
            } else if (_focRequestType == 'PET_BOTTLE_FOC') {
              if (!petBottleFOCList.any((e) => e.id == model.id)) {
                petBottleFOCList.add(model);
              }
            }
          }
        }
      } else {
        debugPrint(
            "❌ Failed to fetch BM FOC Report (Status: ${response.statusCode})");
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
      debugPrint("❌ Error in fetchFOCReport BigQuery: $e\n$st");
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
      _isLoadingFOCReport = false;
      notifyListeners();
    }
  }

  // ─── DOWNLOAD BM FOC REPORT AS EXCEL ───────────────
  Future<void> downloadExcelFOCReport([BuildContext? context]) async {
    try {
      _isDownloadingFOCExcel = true;
      _focExcelProgress = 0.0;
      notifyListeners();

      if (_focReqRegion.isEmpty ||
          _focReqRegion == 'Region' ||
          _focReqRegion == 'All') {
        final prefs = await SharedPreferences.getInstance();
        final storedRegion = prefs.getString('region');
        if (storedRegion != null &&
            storedRegion.trim().isNotEmpty &&
            storedRegion != 'All' &&
            storedRegion != 'Region') {
          _focReqRegion = storedRegion.trim();
        }
      }

      if (_focReqRegion.isEmpty ||
          _focReqRegion == 'Region' ||
          _focReqRegion == 'All') {
        debugPrint(
            "⚠️ No branch region specified for BM FOC excel download. Request blocked.");
        _isDownloadingFOCExcel = false;
        notifyListeners();
        return;
      }

      final Map<String, String> queryParams = {
        'region': _focReqRegion,
        'type': _focRequestType,
        'status': _focRequestStatus,
        'route': _focReqRoute,
      };

      if (_focReqStaffType != 'Staff Type' &&
          _focReqStaffType != 'All' &&
          _focReqStaffType.trim().isNotEmpty) {
        queryParams['staffType'] = _focReqStaffType.trim();
      }
      if (_focReqStaffName != 'Staff' &&
          _focReqStaffName != 'All' &&
          _focReqStaffName.trim().isNotEmpty) {
        queryParams['staffName'] = _focReqStaffName.trim();
      }

      if (_focReqFromDate != null) {
        queryParams['fromDate'] = _focReqFromDate!.toIso8601String();
        queryParams['startDate'] =
            "${_focReqFromDate!.year}-${_focReqFromDate!.month.toString().padLeft(2, '0')}-${_focReqFromDate!.day.toString().padLeft(2, '0')}";
      }

      if (_focReqToDate != null) {
        queryParams['toDate'] = DateTime(_focReqToDate!.year,
                _focReqToDate!.month, _focReqToDate!.day, 23, 59, 59)
            .toIso8601String();
        queryParams['endDate'] =
            "${_focReqToDate!.year}-${_focReqToDate!.month.toString().padLeft(2, '0')}-${_focReqToDate!.day.toString().padLeft(2, '0')}";
      }

      final bigQueryUri = Uri.parse(
              '$backendUrl/api/branch-manager/foc-request-report-bigquery/excel')
          .replace(queryParameters: queryParams);
      final fallbackUri =
          Uri.parse('$backendUrl/api/price-foc/foc-report/excel-direct')
              .replace(queryParameters: queryParams);

      final client = http.Client();
      http.Request request = http.Request('GET', bigQueryUri);
      http.StreamedResponse streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        debugPrint(
            "⚠️ BigQuery excel endpoint returned ${streamedResponse.statusCode}, falling back to $fallbackUri");
        request = http.Request('GET', fallbackUri);
        streamedResponse = await client.send(request);
      }

      if (streamedResponse.statusCode != 200) {
        final errMsg =
            'BM FOC report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context != null && context.mounted) {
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
          _focExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _focExcelProgress = (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      if (kIsWeb) {
        final typeStr =
            _focRequestType.toLowerCase().replaceAll('petbottle', 'pet_bottle');
        final statusStr = _focRequestStatus.toLowerCase();
        String fileName = "foc_report_bm_${typeStr}_${statusStr}.xlsx";

        final contentDisposition =
            streamedResponse.headers['content-disposition'];
        if (contentDisposition != null) {
          final match =
              RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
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
      debugPrint('downloadExcelFOCReport error: $e');
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isDownloadingFOCExcel = false;
      _focExcelProgress = 0.0;
      notifyListeners();
    }
  }

  // ─── PRICE REQUEST FETCH (BIGQUERY) ─────────────────────
  Future<void> fetchPriceRequestReport({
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
      _isLoadingPriceRequests = true;
      _isPriceRequestFetched = true;
      waterPriceRequestList.clear();
      petBottleRequestList.clear();
      notifyListeners();

      final limit = pageSize ?? priceReportPageSize;
      String targetRegion = (region ?? _priceReqRegion).trim();

      if (targetRegion == 'Region' ||
          targetRegion == 'All' ||
          targetRegion.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        final storedRegion = prefs.getString('region');
        if (storedRegion != null &&
            storedRegion.trim().isNotEmpty &&
            storedRegion != 'All' &&
            storedRegion != 'Region') {
          targetRegion = storedRegion.trim();
        }
      }
      if (targetRegion.isNotEmpty &&
          targetRegion != 'Region' &&
          targetRegion != 'All') {
        _priceReqRegion = targetRegion;
      }

      // Branch Manager must never query across all regions
      if (targetRegion.isEmpty ||
          targetRegion == 'Region' ||
          targetRegion == 'All') {
        debugPrint(
            "⚠️ No branch region specified for BM Price Request report. Request blocked.");
        _isLoadingPriceRequests = false;
        notifyListeners();
        return;
      }

      final targetRoute = (route ?? _priceReqRoute).trim();

      final Map<String, String> queryParams = {
        'region': targetRegion,
        'type': _priceRequestType,
        'status': _priceRequestStatus,
        'page': page.toString(),
        'pageSize': limit.toString(),
      };
      if (targetRoute != 'Route' &&
          targetRoute != 'All' &&
          targetRoute.isNotEmpty) {
        queryParams['route'] = targetRoute;
      }
      _priceReqFromDate = fromDate;
      _priceReqToDate = toDate;
      _priceReqStaffType = staffType ?? '';
      _priceReqStaffName = staffName ?? '';

      if (staffType != null &&
          staffType != 'Staff Type' &&
          staffType != 'All' &&
          staffType.trim().isNotEmpty) {
        queryParams['staffType'] = staffType.trim();
      }
      if (staffName != null &&
          staffName != 'Staff' &&
          staffName != 'All' &&
          staffName.trim().isNotEmpty) {
        queryParams['staffName'] = staffName.trim();
      }
      final startDt = fromDate;
      if (startDt != null) {
        queryParams['startDate'] =
            "${startDt.year}-${startDt.month.toString().padLeft(2, '0')}-${startDt.day.toString().padLeft(2, '0')}";
      }
      final endDt = toDate;
      if (endDt != null) {
        queryParams['endDate'] =
            "${endDt.year}-${endDt.month.toString().padLeft(2, '0')}-${endDt.day.toString().padLeft(2, '0')}";
      }
      final search = (queryText ?? _priceRequestSearchText).trim();
      if (search.isNotEmpty) {
        queryParams['searchText'] = search;
        queryParams['queryText'] = search;
      }

      final uri = Uri.parse(
              '$backendUrl/api/branch-manager/price-request-report-bigquery')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        if (decoded is Map && decoded['success'] == false) {
          final errorMsg = decoded['message']?.toString() ??
              "Failed to fetch Price Request report data";
          debugPrint(
              "❌ Failed to fetch BM Price Request Report BigQuery: $errorMsg");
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
          priceReportTotalCount = decoded['totalCount'] is int
              ? decoded['totalCount']
              : int.tryParse(decoded['totalCount']?.toString() ?? '') ??
                  list.length;
          priceReportTotalPages = decoded['totalPages'] is int
              ? decoded['totalPages']
              : ((priceReportTotalCount / limit).ceil().clamp(1, 1 << 31));
          priceReportCurrentPageIndex = page;
        } else {
          priceReportTotalCount = list.length;
          priceReportTotalPages = 1;
          priceReportCurrentPageIndex = page;
        }

        for (var rawItem in list) {
          if (rawItem is Map<String, dynamic>) {
            if (_priceRequestType == 'WATER_PRICE') {
              final model = WaterPriceRequestModel.fromMap(
                (rawItem['id'] ?? rawItem['ID'] ?? rawItem['CUSTOMER_ID'] ?? '')
                    .toString(),
                rawItem,
              );
              waterPriceRequestList.add(model);
            } else {
              final productKey =
                  (rawItem['productKey'] ?? rawItem['PRODUCT_KEY'] ?? '')
                      .toString();
              final model = PetBottlePriceRequestModel.fromMap(
                (rawItem['docId'] ?? rawItem['id'] ?? '').toString(),
                rawItem,
                productKey,
              );
              petBottleRequestList.add(model);
            }
          }
        }
      } else {
        debugPrint(
            "❌ Failed to fetch BM Price Request Report (Status: ${response.statusCode})");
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
      debugPrint("❌ Error in fetchPriceRequestReport BigQuery: $e\n$st");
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
      _isLoadingPriceRequests = false;
      notifyListeners();
    }
  }

  // ─── DOWNLOAD BM PRICE REQUEST REPORT AS EXCEL ─────────
  Future<void> downloadExcelPriceReport([BuildContext? context]) async {
    try {
      _isDownloadingPriceExcel = true;
      _priceExcelProgress = 0.0;
      notifyListeners();

      if (_priceReqRegion.isEmpty ||
          _priceReqRegion == 'Region' ||
          _priceReqRegion == 'All') {
        final prefs = await SharedPreferences.getInstance();
        final storedRegion = prefs.getString('region');
        if (storedRegion != null &&
            storedRegion.trim().isNotEmpty &&
            storedRegion != 'All' &&
            storedRegion != 'Region') {
          _priceReqRegion = storedRegion.trim();
        }
      }

      if (_priceReqRegion.isEmpty ||
          _priceReqRegion == 'Region' ||
          _priceReqRegion == 'All') {
        debugPrint(
            "⚠️ No branch region specified for BM Price Request excel download. Request blocked.");
        _isDownloadingPriceExcel = false;
        notifyListeners();
        return;
      }

      final Map<String, String> queryParams = {
        'region': _priceReqRegion,
        'type': _priceRequestType,
        'status': _priceRequestStatus,
        'route': _priceReqRoute,
      };

      if (_priceReqStaffType != 'Staff Type' &&
          _priceReqStaffType != 'All' &&
          _priceReqStaffType.trim().isNotEmpty) {
        queryParams['staffType'] = _priceReqStaffType.trim();
      }
      if (_priceReqStaffName != 'Staff' &&
          _priceReqStaffName != 'All' &&
          _priceReqStaffName.trim().isNotEmpty) {
        queryParams['staffName'] = _priceReqStaffName.trim();
      }

      if (_priceReqFromDate != null) {
        queryParams['fromDate'] = _priceReqFromDate!.toIso8601String();
        queryParams['startDate'] =
            "${_priceReqFromDate!.year}-${_priceReqFromDate!.month.toString().padLeft(2, '0')}-${_priceReqFromDate!.day.toString().padLeft(2, '0')}";
      }

      if (_priceReqToDate != null) {
        queryParams['toDate'] = DateTime(_priceReqToDate!.year,
                _priceReqToDate!.month, _priceReqToDate!.day, 23, 59, 59)
            .toIso8601String();
        queryParams['endDate'] =
            "${_priceReqToDate!.year}-${_priceReqToDate!.month.toString().padLeft(2, '0')}-${_priceReqToDate!.day.toString().padLeft(2, '0')}";
      }

      if (_priceRequestSearchText.trim().isNotEmpty) {
        queryParams['searchText'] = _priceRequestSearchText.trim();
        queryParams['queryText'] = _priceRequestSearchText.trim();
      }

      final bigQueryUri = Uri.parse(
              '$backendUrl/api/branch-manager/price-request-report-bigquery/excel')
          .replace(queryParameters: queryParams);
      final fallbackUri = Uri.parse(
              '$backendUrl/api/price-foc/price-request-report/excel-direct')
          .replace(queryParameters: queryParams);

      final client = http.Client();
      http.Request request = http.Request('GET', bigQueryUri);
      http.StreamedResponse streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        debugPrint(
            "⚠️ BigQuery excel endpoint returned ${streamedResponse.statusCode}, falling back to $fallbackUri");
        request = http.Request('GET', fallbackUri);
        streamedResponse = await client.send(request);
      }

      if (streamedResponse.statusCode != 200) {
        final errMsg =
            'BM Price request report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context != null && context.mounted) {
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
          _priceExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _priceExcelProgress = (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      if (kIsWeb) {
        final typeStr = _priceRequestType
            .toLowerCase()
            .replaceAll('petbottle', 'pet_bottle');
        final statusStr = _priceRequestStatus.toLowerCase();
        String fileName =
            "price_request_report_bm_${typeStr}_${statusStr}.xlsx";

        final contentDisposition =
            streamedResponse.headers['content-disposition'];
        if (contentDisposition != null) {
          final match =
              RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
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
      debugPrint('downloadExcelPriceReport error: $e');
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isDownloadingPriceExcel = false;
      _priceExcelProgress = 0.0;
      notifyListeners();
    }
  }

  // ─── ROUTES ─────────────────────────────────────────────
  Future<void> fetchBMRoutes() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBMRoutes',
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      final regionId = prefs.getString('regionId');
      if (regionId == null || regionId.isEmpty) return;

      final snapshot = await _db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();
      session.trackRead('ROUTES', 'query', snapshot.docs.length);

      _priceReqRouteList = snapshot.docs
          .map((d) => d.data()['ROUTE_NO']?.toString() ?? '')
          .where((r) => r.isNotEmpty)
          .toList();

      notifyListeners();
    } catch (e) {
      debugPrint('fetchBMRoutes error: $e');
    } finally {
      session.end();
    }
  }

  // ─── DATE PICKERS ────────────────────────────────────────
  Future<void> selectPriceReqFromDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _priceReqFromDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) setPriceReqFromDate(picked);
  }

  Future<void> selectPriceReqToDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _priceReqToDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) setPriceReqToDate(picked);
  }

  // ─── INVENTORY REPORT EXCEL EXPORT ───────────────────────────
  bool _isDownloadingInventoryExcel = false;
  bool get isDownloadingInventoryExcel => _isDownloadingInventoryExcel;

  double _inventoryExcelProgress = 0.0;
  double get inventoryExcelProgress => _inventoryExcelProgress;

  Future<void> downloadInventoryReportExcel(
      [BuildContext? context, String? regionId]) async {
    if (_isDownloadingInventoryExcel) return;
    _isDownloadingInventoryExcel = true;
    _inventoryExcelProgress = 0.0;
    notifyListeners();

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String staffRegionId = (regionId != null && regionId.isNotEmpty)
          ? regionId
          : (prefs.getString('regionId') ??
              prefs.getString('staffRegionId') ??
              '');

      final filter = selectedFilter;
      DateTime fromDate;
      DateTime toDate;
      String? productId;
      String? route;
      String? executive;

      if (filter == 'Inventory In') {
        fromDate = fromDateCurrentReportInventoryIn ?? DateTime.now();
        toDate = toDateCurrentReportInventoryIn ?? DateTime.now();
        productId = selectedProductInventoryIn;
      } else if (filter == 'Inventory Out') {
        fromDate = fromDateCurrentReportInventoryOut ?? DateTime.now();
        toDate = toDateCurrentReportInventoryOut ?? DateTime.now();
        productId = selectedProductInventoryOut;
      } else if (filter == 'Route') {
        fromDate = fromDateCurrentReportRoute ?? DateTime.now();
        toDate = toDateCurrentReportRoute ?? DateTime.now();
        productId = selectedRouteProduct;
        route = selectedRoute.isNotEmpty
            ? selectedRoute
            : ((selectedRouteForCurrentReport != null &&
                    selectedRouteForCurrentReport!.isNotEmpty)
                ? selectedRouteForCurrentReport
                : null);
      } else if (filter == 'SalesExecutive' || filter == 'Executive') {
        fromDate = fromDateExecutiveReport ?? DateTime.now();
        toDate = toDateExecutiveReport ?? DateTime.now();
        productId = selectedSalesExecutiveProduct;
        executive = selectedExecutiveForCurrentReport;
      } else if (filter == 'Warehouse') {
        fromDate = fromDateCurrentReportWareHouse ?? DateTime.now();
        toDate = toDateCurrentReportWareHouse ?? DateTime.now();
        productId = selectedWarehouseProduct;
      } else {
        fromDate = transferAlReporFromDate ?? DateTime.now();
        toDate = transferAlReporToDate ?? DateTime.now();
        productId = selectedProductAllTransfer;
      }

      String productName = '';
      if (productId != null && productId.isNotEmpty && productId != 'All') {
        try {
          final matched =
              allProducts.firstWhere((p) => p.productId == productId);
          productName = matched.productName;
        } catch (_) {}
      }

      final fromStr =
          "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}";
      final toStr =
          "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}";

      final baseUri = Uri.parse(
          '$backendUrl/api/branch-manager/inventory-report/excel-direct');

      final Map<String, String> queryParams = {
        'filterType': filter,
        'fromDate': fromStr,
        'toDate': toStr,
      };

      if (staffRegionId.isNotEmpty) {
        queryParams['regionId'] = staffRegionId;
      }
      if (productId != null && productId.isNotEmpty && productId != 'All') {
        queryParams['productId'] = productId;
      }
      if (productName.isNotEmpty) {
        queryParams['productName'] = productName;
      }
      if (route != null &&
          route.isNotEmpty &&
          route != 'No assigned routes' &&
          route != 'All') {
        queryParams['route'] = route;
      }
      if (executive != null && executive.isNotEmpty && executive != 'All') {
        queryParams['executive'] = executive;
      }

      final uri = baseUri.replace(queryParameters: queryParams);
      debugPrint("📡 Calling API for BM Inventory Report Excel: $uri");

      final client = http.Client();
      final request = http.Request('GET', uri);
      final streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        final errMsg =
            'BM Inventory Report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Excel download failed. Server unavailable"),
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
          _inventoryExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _inventoryExcelProgress =
              (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      final safeFilterName = filter.toLowerCase().replaceAll(' ', '_');
      final fileName =
          "inventory_report_${safeFilterName}_${fromStr}_to_${toStr}.xlsx";

      if (kIsWeb) {
        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..style.display = 'none';

        html.document.body?.children.add(anchor);
        anchor.click();
        anchor.remove();
        html.Url.revokeObjectUrl(url);

        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  "Inventory Report ($filter) Excel successfully downloaded!"),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e, st) {
      debugPrint('downloadInventoryReportExcel error: $e\n$st');
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isDownloadingInventoryExcel = false;
      _inventoryExcelProgress = 0.0;
      notifyListeners();
    }
  }
}
