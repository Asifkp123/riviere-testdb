import 'dart:async';

import 'package:algolia_client_search/algolia_client_search.dart';
import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart' as firestore;
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Models/newProductModel.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Cashier(Web)/models/cashSettleMentModel.dart';
import '../../Customer Care (Web)/modalClass/activityModel.dart';
import '../../Customer Care (Web)/modalClass/modals.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as web_file;

import '../views/CRM/Model/vacationCustomer_model.dart';

class BranchManagerProvider extends ChangeNotifier{

  final FirebaseFirestore db = FirebaseFirestore.instance;
  final outputFormat = DateFormat('dd-MM-yyyy');
  List<String> customerCategoriesList = ["Residence Customer", "Watchman", "Corporate Customer", "Shop"];

  int activityBranchPageSize = 10;
  DocumentSnapshot? activityBranchLastDocument;
  List<List<DocumentSnapshot>> activityBranchpages = [];
  int activityBranchCurrentPageIndex = -1;
  bool isLoadingBranchFetchActivity = false;
  int activityBranchDocCount = 0;
  List<ActivityModel> activityBranchList = [];
  List<ActivityModel> completeBranchActivityList = [];

  List<ActivityModel> filterBranchActivityList = [];

  TextEditingController activityBranchSearchController = TextEditingController();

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
String vacationCustomerRegion="Region";
String vacationCustomerRoute="Route";
  TextEditingController vacationCustomerSearchCt = TextEditingController();
  List<VacationCustomerReportModel> vacationCustomersReportList = [];
  List<VacationCustomerReportModel> filterVacationCustomersReportList = [];
selectedRegionForVacationCustomer(String region){
  vacationCustomerRoute='Route';
  vacationCustomerRegion=region;
  notifyListeners();
}

selectedRouteForVacationCustomer(String route){
    vacationCustomerRoute=route;
  notifyListeners();
}


  static final SearchClient credential = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'f164031d32ef57a50209bebddca37df1',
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
        assignSerialNumbers(results, start: vacationCustomersCurrentPageIndex * vacationCustomersPageSize + 1);
        _processFetchedDataForCustomers(results);
      }
    } catch (e, st) {
      print("Error in fetchInitialCustomersReport: $e\n$st");
    } finally {
      isLoadingVacationCustomers = false;
      notifyListeners();
    }
  }

  void  assignSerialNumbers(List<VacationCustomerReportModel> list, {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }

  void _processFetchedDataForCustomers(List<VacationCustomerReportModel> results) {
    vacationCustomersReportList = results;
    filterVacationCustomersReportList = List<VacationCustomerReportModel>.from(results);
    notifyListeners();
  }
  void assignSerialNumbersAgreements(List<ServiceAgreementModel> list, {int start = 1}) {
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
        'ROUTE_NUMBER': (routeNumber == null || routeNumber == "Route") ? null : routeNumber,
        'REGION': (regionQuery == null || regionQuery == "Region") ? null : regionQuery,
        'ADDED_BY_NAME': (salesExecutiveQuery == null || salesExecutiveQuery == "Sales Executive") ? null : salesExecutiveQuery,
        'CUSTOMER_CATEGORY': (customerTypeQuery == null || customerTypeQuery == "Customer Type") ? null : customerTypeQuery,
        'DELIVERY_DAY': (serviceDayQuery == null || serviceDayQuery == "Service Day") ? null : serviceDayQuery,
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
        indexName: 'customer care advanced search',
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
      return hits.map((hit) =>
          VacationCustomerReportModel.fromMap(Map<String, dynamic>.from(hit as Map))
      ).toList();

    } catch (e, st) {
      print("Algolia search error: $e\n$st");
      return [];
    }
  }
  Future<void> fetchVacationCustomersReportAtPage(
      int pageIndex,{
        String? queryText,
        String? regionQuery,
        String? salesExecutiveQuery,
        String? customerTypeQuery,
        String? serviceDayQuery,
        String? statusQuery,
        String? routeNumber, String? dsrBottlesQuery,
        DateTime? fromDate,
        DateTime? toDate,}
      ) async {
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

      assignSerialNumbers(results, start: pageIndex * vacationCustomersPageSize + 1,);
      vacationCustomersCurrentPageIndex = pageIndex;
      _processFetchedDataForCustomers(results);

    } catch (e) {
      print("Error fetching Algolia page $pageIndex: $e");
    } finally {
      isLoadingVacationCustomers = false;
      notifyListeners();
    }
  }

  List<String> regionListForRepost = [];

  Future<void> fetchRegions() async {
    try {
      final snapshot = await db.collection('REGIONS').get();
      regionListForRepost = [];
      if(snapshot.docs.isNotEmpty){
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
    }
  }
  List<String> routesListForRepost = [];
  void fetchRoutes(String regionName) async {
    try {
      final snapshot = await db.collection('ROUTES').where("REGION_NAME",isEqualTo:regionName).get();
      routesListForRepost = [];
      if(snapshot.docs.isNotEmpty){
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
    }
  }




  Future<void> fetchBranchInitalActivities(String callType) async {
    print("Activity fetch started for call type: $callType");
    activityBranchpages.clear();
    activityBranchList.clear();
    filterBranchActivityList.clear();
    activityBranchCurrentPageIndex = 0;
    isLoadingBranchFetchActivity = true;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();
    notifyListeners();

    print(regionID+' RFMRKFRMF ');

    try {
      // -------------------------------
      // Base Query for Count + Fetch
      // -------------------------------
      Query baseQuery = db.collection("CUSTOMER_CARE_LOGS")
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
      if (selectedActivityRoutee != null && selectedActivityRoutee!.isNotEmpty) {
        baseQuery = baseQuery.where("ROUTE", isEqualTo: selectedActivityRoutee);
        print("Filtering by ROUTE_NUMBER: $selectedActivityRoutee");
      }

      // ✅ Apply CATEGORY filter
      if (selectedCategory != null && selectedCategory!.isNotEmpty) {
        baseQuery = baseQuery.where("CUSTOMER_CATEGORY", isEqualTo: selectedCategory);
        print("Filtering by CUSTOMER_CATEGORY: $selectedCategory");
      }

      // -------------------------------
      // Count Query
      // -------------------------------
      final countQuery = baseQuery.count();
      final snapshot = await countQuery.get();
      activityBranchDocCount = snapshot.count!;
      print("Total count: $activityBranchDocCount");
      notifyListeners();

      // -------------------------------
      // Build Fetch Query (with sorting & limit)
      // -------------------------------
      Query query = baseQuery.orderBy("CREATED_AT", descending: true)
          .limit(activityBranchPageSize);

      // -------------------------------
      // Apply Date Filters
      // -------------------------------
      if (_selectedFromDate != null && _selectedToDate != null) {
        DateTime startDate = DateTime(_selectedFromDate!.year, _selectedFromDate!.month, _selectedFromDate!.day, 0, 0, 0);
        DateTime endDate = DateTime(_selectedToDate!.year, _selectedToDate!.month, _selectedToDate!.day, 23, 59, 59);
        query = query.where("CREATED_AT", isGreaterThanOrEqualTo: startDate)
            .where("CREATED_AT", isLessThanOrEqualTo: endDate);
      } else if (_selectedFromDate != null) {
        print(_selectedFromDate.toString()+' RKFRKFRFRF ');
        DateTime startOfDay = DateTime(_selectedFromDate!.year, _selectedFromDate!.month, _selectedFromDate!.day, 0, 0, 0);
        DateTime endOfDay = startOfDay.add(const Duration(days: 1));
        query = query.where("CREATED_AT", isGreaterThanOrEqualTo: startOfDay)
            .where("CREATED_AT", isLessThan: endOfDay);
      } else if (_selectedWeekStartDate != null) {
        DateTime startOfWeek = DateTime(_selectedWeekStartDate!.year, _selectedWeekStartDate!.month, _selectedWeekStartDate!.day, 0, 0, 0);
        DateTime endOfWeek = startOfWeek.add(const Duration(days: 7));
        query = query.where("CREATED_AT", isGreaterThanOrEqualTo: startOfWeek)
            .where("CREATED_AT", isLessThan: endOfWeek);
      } else if (_selectedMonthDate != null) {
        DateTime startOfMonth = DateTime(_selectedMonthDate!.year, _selectedMonthDate!.month, 1, 0, 0, 0);
        DateTime endOfMonth = DateTime(_selectedMonthDate!.year, _selectedMonthDate!.month + 1, 1);
        query = query.where("CREATED_AT", isGreaterThanOrEqualTo: startOfMonth)
            .where("CREATED_AT", isLessThan: endOfMonth);
      }

      // -------------------------------
      // Fetch Results
      // -------------------------------
      final value1 = await query.get();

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
    }
  }

  Future<void> processFetchedActivities(List<DocumentSnapshot> docs) async {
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
        print(doc.id+' FOKMRFKMRFR ');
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
        String rescheduledDate = "-";
        if (map["PHONE_ORDER_SCHEDULED_DATE"] != null &&
            map["PHONE_ORDER_SCHEDULED_DATE"] != null) {
          if (map["PHONE_ORDER_SCHEDULED_DATE"] is Timestamp) {
            rescheduledDate = DateFormat('dd-MM-yyyy').format(
                (map["PHONE_ORDER_SCHEDULED_DATE"] as Timestamp).toDate());
          } else if (map["PHONE_ORDER_SCHEDULED_DATE"] is String) {
            try {
              DateTime parsedDate =
              DateTime.parse(map["PHONE_ORDER_SCHEDULED_DATE"]);
              rescheduledDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              rescheduledDate = map["PHONE_ORDER_SCHEDULED_DATE"];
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
          if (productReturnData!['fiveGallonBottle'] != null &&
              productReturnData!['fiveGallonBottle'] is Map) {
            productReturnData!['fiveGallonBottle'] = Map<String, dynamic>.from(
                productReturnData!['fiveGallonBottle']);
          }
          if (productReturnData!['products'] != null &&
              productReturnData!['products'] is Map) {
            productReturnData!['products'] =
            Map<String, dynamic>.from(productReturnData!['products']);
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
        print(map["CUSTOMER_ID"].toString()+' KMFRFMRFNRF ');
        // Add to activity list
        activityBranchList.add(ActivityModel(
          startSerialNumber + i,
          // Correct serial number calculation
          doc.id,
          map["CALL_TYPE"] ?? "-",
          map["COMPLAINT_BRIEF"] ?? "-",
          createdAt,
          map["CUSTOMER_ID"] ?? "-",
          custMessage,
          map["CUSTOMER_NAME"] ?? "-",
          map["CUSTOMER_PHONE_NUMBERS"] ?? [],
          map["REGION"] ?? "-",
          map["ROUTE"] ?? map["ROUTE_NUMBER"] ?? "-",
          formattedDate,
          map["FORWARDED_BY_ID"] ?? "-",
          map["ADDED_BY_NAME"] ?? "-",
          map["ISSUE"] ?? "-",
          map["ROLE"] ?? "-",
          formattedTime,
          map["BUILDING_NAME"] ?? "-",
          map["CUSTOMER_CATEGORY"] ?? "-",
          map["DELIVARY_DAY"] ?? "-",
          map["FLOOR"] ?? "-",
          map["ROOM_NUMBER"] ?? "-",
          formattedVacationFromDate,
          formattedVacationToDate,
          vacationTo,
          map["ASSIGNED_TO"] ?? "-",
          map["DELIVERY_DAY"] ?? "-",
          map["DSR_IN_SHIFT"] ?? "-",
          map["LAND_MARK"] ?? "-",
          shiftedDate,
          map["SHIFTED_BUILDING_NAME"] ?? "-",
          map["SHIFTED_BUILDING_NUMBER"] ?? "-",
          map["SHIFTED_FLOOR"] ?? "-",
          map["SHIFTED_LAND_MARK"] ?? "-",
          map["SHIFTED_ROOM_NUMBER"] ?? "-",
          map["SHIFTED_STREET_NAME"] ?? "-",
          map["SHIFTED_REGION"] ?? "-",
          map["SHIFTED_ROUTE"] ?? "-",
          //map["WEEKLY_CONSUMPTION"] ?? "-",
          dsrCount,
          map["LOCATION"] ?? "-",
          map["STREET_NAME"] ?? "-",
          map["MAIN_ROAD"] ?? "-",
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
          map["PAYMENT_TYPE"] ?? "-",
          map["REQUIRED_BOTTLES"] ?? 0,
          map["NEW_REGION"] ?? "-",
          map["NEW_ROUTE"] ?? "-",
          map["NEW_CUSTOMERCATEGORY"] ?? "-",
          map["NEW_BUILDINGNAME"] ?? "-",
          map["NEW_CUSTOMERNAME"] ?? "-",
          selectedProductsForCC,
          isUrgentOrder,
          phoneOrderDeliveryDate,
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
          map["CUSTOMER_PHONE"],
          map["SHIFTING_LOCATION"]?.toString() ?? "No Location selected",
          map["CANCELLATION_REASON"] ?? "",
          shiftLocLat,
          shiftLocLong,
          shiftedStatus,
          addedByRegion,
          addedByRoute,
          addedByCustomerType,
          addedByCustomerName,
          addedByBuildingName,
          map["VACATION_STATUS"] ?? "",
          map["COMPLAINT_STATUS"] ?? "",
          rescheduledDate,
          map["DSR_BOTTLES"] ?? 0,
          map["ATTENDED_BY_NAME"] ?? "",
          cancelledOrderStatus,
          map["ASSIGNED_ROUTE"] ?? "",
          map["RETURN_STATUS"] ?? "PENDING",
          productReturnData,
          map['CALL_TYPE_STATUS'] ?? "PENDING",
          transactionBytes,
          returnDate,
          map["remark"]?.toString() ??"-",
          map["SELECTED_CHANNEL"]?.toString() ??"-",

        ));
      } catch (e, stacktrace) {
        print("Unable to fetch activity data: $e");
        print("Stack trace: $stacktrace");
      }
    }

    filterBranchActivityList = List.from(activityBranchList);
    print('${filterBranchActivityList.length} filterActivityList LIST LENGTH');
    notifyListeners();
  }

  bool isFetching=false;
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
      activityBranchLastDocument = activityBranchpages[activityBranchCurrentPageIndex - 1].last;

      // Process the documents for this page, replacing existing data
      processFetchedActivities(activityBranchpages[activityBranchCurrentPageIndex - 1]);
    }

    notifyListeners();
  }

  bool _isBranchFetching = false;

  bool get isBranchFetching => _isBranchFetching;

  Future<void> fetchNextActivity(String callType) async {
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

    String regionID= prefs.getString('regionId').toString();
    isLoadingBranchFetchActivity = true;
    notifyListeners();

    try {
      // Use startAfterDocument to ensure we get the next set of documents
      dynamic query = db
          .collection("CUSTOMER_CARE_LOGS")
          .where('REGION_ID',isEqualTo: regionID)
          .where("CALL_TYPE", isEqualTo: callType)
          .orderBy("CREATED_AT", descending: true)
          .startAfterDocument(activityBranchLastDocument!)
          .limit(activityBranchPageSize);

      final value1 = await query.get();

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
    }
  }

  Future<void> fetchActivityAtPage(int pageIndex, String callType) async {
    if (pageIndex < 0 ||
        pageIndex >= (activityBranchDocCount / activityBranchPageSize).ceil()) {
      print("Invalid pageIndex: $pageIndex, max pages: ${(activityBranchDocCount / activityBranchPageSize).ceil()}");
      return;
    }

    print("Fetching page: $pageIndex, PageSize: $activityBranchPageSize, CallType: $callType");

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
        print("Failed to fetch page $pageIndex: Not added to activityBranchpages");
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
  ValueNotifier<String?> selectedActivityCategory = ValueNotifier<String?>(null);

  Future<void> fetchSpecificActivityPage(int pageIndex, String callType) async {
    try {
      print("Fetching specific activity page: $pageIndex for callType: $callType");
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String regionID= prefs.getString('regionId').toString();
      // Build the base query with filters
      firestore.Query<Map<String, dynamic>> query = db.collection("CUSTOMER_CARE_LOGS").where('REGION_ID',isEqualTo: regionID);

      // Apply call type filter
      if (callType == "Pending") {
        // No additional filter for pending
      } else if (callType == "MARK VACATION") {
        query = query
            .where('REGION_ID',isEqualTo: regionID)
            .where("CALL_TYPE", isEqualTo: "MARK VACATION")
            .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
      } else if (callType == "PRODUCT RETURN") {
        query = query.where("CALL_TYPE", isEqualTo: "PRODUCT RETURN").where('REGION_ID',isEqualTo: regionID);
      } else {
        query = query.where("CALL_TYPE", isEqualTo: callType).where('REGION_ID',isEqualTo: regionID);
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
    }
  }

  int ticketRaisedBranchResolvedCount = 0;
  int ticketRaisedBranchPendingCount = 0;
  int totalTicketsRaisedBranchWise = 0;
  Future<void> fetchAllActivitiesTicketRaisedCount() async {
    ticketRaisedBranchResolvedCount = 0;
    ticketRaisedBranchPendingCount = 0;
    totalTicketsRaisedBranchWise = 0;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID= prefs.getString('regionId').toString();

    final collection = FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS").where('REGION_ID',isEqualTo: regionID);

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

    final totalCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'TICKET')
        .count()
        .get();

    // ✅ Execute in parallel
    final results = await Future.wait([
      totalCountFuture,
      pendingCountFuture,
      completedCountFuture,
    ]);

    // ✅ Assign values safely
    totalTicketsRaisedBranchWise  = results[0].count ?? 0;
    ticketRaisedBranchPendingCount  = results[1].count ?? 0;
    ticketRaisedBranchResolvedCount = results[2].count ?? 0;


    notifyListeners();
  }


  void excelForBranchTickets(List<ActivityModel> payedList,String from) async {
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
        "${element.customerPhoneNumber[0]?? '-'}",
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

      var blob = web_file.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          'native');


      var anchorElement = web_file.AnchorElement(
        href: web_file.Url.createObjectUrlFromBlob(blob).toString(),
      )
        ..setAttribute("download", "Branch_${from}.xlsx")
        ..click();

      /// comment end
    }
  }
  void generateTicketExcel(List<ActivityModel> ticketsList,String from){
    excelForBranchTickets(ticketsList,from);
  }

  void searchBranchActivities(String query) {
    print(query+' RL FRMF ');
    if (query.isEmpty) {
      // If search box is empty, reset to full list
      filterBranchActivityList = List.from(activityBranchList);
    } else {
      query = query.toLowerCase();

      filterBranchActivityList = activityBranchList.where((activity) {
        // Convert phone list to string for searching
        final phoneNumbers = activity.customerPhoneNumber.join(",").toLowerCase();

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
    phoneOrdersBranchDeliveredCount = 0;
    phoneOrdersBranchPendingCount = 0;
    phoneOrdersBranchCancelledCount = 0;
    phoneOrdersBranchRecheduledCount = 0;
    totalBranchPhoneOrders = 0;


    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID= prefs.getString('regionId').toString();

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
    notifyListeners();
  }


  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;
  DateTime? _selectedWeekStartDate;
  DateTime? _selectedMonthDate;

  String fromDateTextView='From Date';
  String toDateTextView='To Date';
  String selectedMonth='Select Month';
  String selectedWeek='Select Week';

  void clearDate(String classType){
    selectedActivityCategory.value=null;
    selectedCategory=null;
    selectedActivityRoutee=null;
    selectedActivityRoute.value=null;
    selectedMonth='Select Month';
    selectedWeek='Select Week';
    _selectedWeekStartDate=null;
    _selectedMonthDate=null;
    _selectedFromDate=null;
    _selectedToDate=null;
    fromDateTextView='From Date';
    toDateTextView='To Date';

    switch (classType){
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

  void clearRouteFilter(String from){
    if(from=='Category'){
      selectedActivityRoute.value=null;
      selectedActivityRoutee=null;
    }else{
      selectedActivityCategory.value=null;
      selectedCategory=null;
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
      fromDateTextView=outputFormat.format(_selectedFromDate!).toString();
      toDateTextView='To Date';
      _selectedToDate=null;
      selectedMonth='Select Month';
      _selectedMonthDate=null;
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
      toDateTextView=outputFormat.format(_selectedToDate!).toString();
      _selectedWeekStartDate=null;
      _selectedMonthDate=null;
      selectedMonth='Select Month';
      selectedWeek='Select Week';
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


      _selectedMonthDate=null;
      selectedMonth='Select Month';
      _selectedWeekStartDate = startOfWeek;
      selectedWeek=getWeekWithMonthYear(_selectedWeekStartDate!);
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
      selectedWeek='Select Week';
      _selectedWeekStartDate=null;
      _selectedMonthDate = pickedDate;
      selectedMonth= DateFormat('MMM').format(_selectedMonthDate!);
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
    if (regionName.isEmpty) {
      print("No region selected, no routes to display");
      return;
    }
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();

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



  ///activities location shifted counts
  int locationShiftedBranchVerifiedCount = 0;
  int locationShiftedBranchPendingCount = 0;
  int locationShiftedBranchTotalCount = 0;
  Future<void> fetchAllActivitiesLocationShiftedCount() async {
    locationShiftedBranchVerifiedCount = 0;
    locationShiftedBranchPendingCount = 0;
    locationShiftedBranchTotalCount = 0;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    print(regionID+' KFMKMFRKFRF ');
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
      collection
          .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
          .count()
          .get(),
    ]);

    // ✅ Assign safely (avoid nulls)
    locationShiftedBranchVerifiedCount = results[0].count ?? 0;
    locationShiftedBranchPendingCount = results[1].count ?? 0;
    locationShiftedBranchTotalCount = results[2].count ?? 0;

    notifyListeners();
  }


  ///Branch activities new customer counts
  int newCustomerBranchActiveCount = 0;
  int newCustomerBranchPendingCount = 0;
  int totalBracnhWiseNewCustomer = 0;
  Future<void> fetchAllActivitiesNewCustomerCount() async {
    newCustomerBranchActiveCount = 0;
    newCustomerBranchPendingCount = 0;
    totalBracnhWiseNewCustomer = 0;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    final collection =
    FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS")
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
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER').count()
          .get(),
    ]);

    newCustomerBranchActiveCount = results[0].count ?? 0;
    newCustomerBranchPendingCount = results[1].count ?? 0;
    totalBracnhWiseNewCustomer = results[2].count ?? 0;

    notifyListeners();
  }





  /// fetch settlement report.......

  void resetAndFetchPendingTaskProvider() {
    print("cliked............");
    resetPendingFilters();
    fetchSettlements(isRefresh: true,);
    fetchTotalDocCount();
  }
  final TextEditingController searchController = TextEditingController();

  void resetPendingFilters() {

    _searchQuery = '';
    _filterDate = null;
    _filterCashier = null;
    _lastDocument = null;
    _hasMoreData = true;
    _currentPageIndex = 1;
    searchController.clear();
    _settlements.clear();
    _settlementPages.clear();
    notifyListeners();
  }
  String? _selectedRouteNo;
  List<Map<String, dynamic>> _routes = [];

  String? get selectedRouteNo => _selectedRouteNo;
  List<Map<String, dynamic>> get routes => _routes;

  void setSelectedRouteNo(String? routeNo) {
    _selectedRouteNo = routeNo;
    notifyListeners();
  }
  Timer? _debounceTimer;
  void setSearchQuery(String query) {
    _searchQuery = query;

    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer!.cancel();
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      fetchSettlements(isRefresh: true);
      fetchTotalDocCount();
    });

    notifyListeners();
  }
  void _processFetchedSettlements(List<DocumentSnapshot> docs) {
    _settlements.clear();
    _settlements.addAll(docs.map((doc) {
      return CashierSettlement.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    }).toList());
  }
  Future<void> fetchSettlements({bool isRefresh = false, int? pageNumber,String? from}) async {
    if (_isLoading && !isRefresh) return;
    print("Fetching settlements, isRefresh: $isRefresh, pageNumber: $pageNumber");

    _isLoading = true;
    notifyListeners();

    if (isRefresh) {
      print("Refreshing: Clearing settlements and resetting pagination");
      _settlements.clear();
      _settlementPages.clear();
      _lastDocument = null;
      _hasMoreData = true;
      _currentPageIndex = 1;
    }

    if (pageNumber != null && pageNumber <= _settlementPages.length) {
      print("Using cached page: $pageNumber");
      _currentPageIndex = pageNumber;
      _lastDocument = _settlementPages[pageNumber - 1].isNotEmpty
          ? _settlementPages[pageNumber - 1].last
          : null;
      _hasMoreData = pageNumber < (totalDocs / pageSize).ceil();
      _processFetchedSettlements(_settlementPages[pageNumber - 1]);
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      Query query = _settlementReports;

      // SharedPreferences prefs = await SharedPreferences.getInstance();
      // String? userRegionId = prefs.getString('regionId');
      // print("Region ID: $userRegionId");
      String? userRegionId;

      if (from == "head") {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        userRegionId = prefs.getString('staffRegionId');
      }
      else {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        userRegionId = prefs.getString('regionId');
      }

      if (userRegionId != null && userRegionId.isNotEmpty) {
        query = query.where('REGION_ID', isEqualTo: userRegionId);
      }

      if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
        query = query.where('ROUTE_NUMBER', arrayContains: _selectedRouteNo);
      }

      bool hasDateFilter = _filterDate != null && _filterDate!.isNotEmpty;
      if (hasDateFilter) {
        try {
          List<String> dateParts = _filterDate!.split('/');
          if (dateParts.length == 3) {
            int day = int.parse(dateParts[0]);
            int month = int.parse(dateParts[1]);
            int year = int.parse(dateParts[2]);

            DateTime startDate = DateTime(year, month, day, 0, 0, 0);
            DateTime endDate = DateTime(year, month, day, 23, 59, 59, 999);

            Timestamp startTimestamp = Timestamp.fromDate(startDate);
            Timestamp endTimestamp = Timestamp.fromDate(endDate);

            print("Date filter: $startDate to $endDate");

            query = query
                .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
                .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp)
                .orderBy('ADDED_DATE', descending: true);
          }
        } catch (e) {
          print("Error parsing filterDate: $e");
          hasDateFilter = false;
        }
      }

      bool hasSearchQuery = _searchQuery.isNotEmpty;
      String searchQuery = _searchQuery.trim();

      if (hasSearchQuery && !hasDateFilter) {
        query = query
            .orderBy('CASHIER')
            .where('CASHIER', isGreaterThanOrEqualTo: searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$searchQuery\uf8ff');
      } else if (!hasDateFilter && !hasSearchQuery) {
        query = query.orderBy(FieldPath.documentId, descending: true);
      }

      query = query.limit(_pageSize);
      if (_lastDocument != null && pageNumber == null) {
        query = query.startAfterDocument(_lastDocument!);
      }

      print("Executing query...");
      QuerySnapshot snapshot = await query.get();
      print("Documents fetched: ${snapshot.docs.length}");

      if (snapshot.docs.isEmpty) {
        print("No documents found");
        _hasMoreData = false;
      } else {
        _lastDocument = snapshot.docs.last;

        if (pageNumber == null || pageNumber > _settlementPages.length) {
          _settlementPages.add(snapshot.docs);
          _currentPageIndex = _settlementPages.length;
        }

        _processFetchedSettlements(snapshot.docs);
        _hasMoreData = snapshot.docs.length == _pageSize &&
            _currentPageIndex < (totalDocs / pageSize).ceil();

        print("Current page: $_currentPageIndex, Has more: $_hasMoreData");
      }
    } catch (e) {
      print("Error fetching settlements: $e");
      print("Error details: ${e.toString()}");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> fetchNextPage() async {
    if (_isLoading || !_hasMoreData) return;
    print("Next page fetch started");

    loadingArrowDirection = 'next';
    _isLoading = true;
    notifyListeners();

    try {
      Query query = _settlementReports;

      if (_filterDate != null && _filterDate!.isNotEmpty) {
        try {
          List<String> dateParts = _filterDate!.split('/');
          if (dateParts.length == 3) {
            int day = int.parse(dateParts[0]);
            int month = int.parse(dateParts[1]);
            int year = int.parse(dateParts[2]);
            DateTime startDate = DateTime(year, month, day);
            DateTime endDate = DateTime(year, month, day, 23, 59, 59, 999);
            Timestamp startTimestamp = Timestamp.fromDate(startDate);
            Timestamp endTimestamp = Timestamp.fromDate(endDate);
            query = query.orderBy('ADDED_DATE');
            query = query
                .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
                .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
          }
        } catch (e) {
          print("Error parsing filterDate: $e");
        }
      }

      if (_searchQuery.isNotEmpty) {
        query = query.orderBy('CASHIER');
        query = query
            .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
      } else if (_filterDate == null || _filterDate!.isEmpty) {
        query = query.orderBy(FieldPath.documentId, descending: true);
      }

      query = query.startAfterDocument(_lastDocument!).limit(_pageSize);

      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        _settlementPages.add(snapshot.docs);
        _lastDocument = snapshot.docs.last;
        _currentPageIndex++;
        _processFetchedSettlements(snapshot.docs);
        _hasMoreData = snapshot.docs.length == _pageSize && _currentPageIndex < (totalDocs / pageSize).ceil();
        print("Fetched ${snapshot.docs.length} documents for page $_currentPageIndex");
      } else {
        _hasMoreData = false;
        print("No more documents to load");
      }
    } catch (error) {
      print("Failed to fetch next page: $error");
    } finally {
      _isLoading = false;
      loadingArrowDirection = '';
      notifyListeners();
    }
  }
  final CollectionReference _settlementReports = FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');
  var outputDateFormat = DateFormat('dd-MM-yyyy');
  String loadingArrowDirection = '';
  List<CashierSettlement> _settlements = [];
  bool _isLoading = false;
  bool _hasMoreData = true;
  DocumentSnapshot? _lastDocument;
  final int _pageSize = 6;
  int _currentPageIndex = 1;
  int _totalDocs = 0;
  String _searchQuery = '';
  String? _filterDate;
  String? _filterCashier;
  List<List<DocumentSnapshot>> _settlementPages = [];
  List<CashierSettlement> get settlements => _settlements;
  bool get isLoading => _isLoading;
  bool get hasMoreData => _hasMoreData;
  int get currentPageIndex => _currentPageIndex;
  int get pageSize => _pageSize;
  int get totalDocs => _totalDocs;
  Future<void> fetchTotalDocCount() async {
    Query query = _settlementReports;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userRegionId = prefs.getString('regionId');
    print("region id............"+userRegionId!);

    if (userRegionId != null && userRegionId.isNotEmpty) {
      query = query.where('REGION_ID', isEqualTo: userRegionId);
    }
    if (_filterDate != null && _filterDate!.isNotEmpty) {
      try {
        List<String> dateParts = _filterDate!.split('/');
        if (dateParts.length == 3) {
          int day = int.parse(dateParts[0]);
          int month = int.parse(dateParts[1]);
          int year = int.parse(dateParts[2]);
          DateTime startDate = DateTime(year, month, day);
          DateTime endDate = DateTime(year, month, day, 23, 59, 59, 999);
          Timestamp startTimestamp = Timestamp.fromDate(startDate);
          Timestamp endTimestamp = Timestamp.fromDate(endDate);
          query = query
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
              .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
        }
      } catch (e) {
        print("Error parsing filterDate: $e");
      }
    }

    if (_searchQuery.isNotEmpty) {
      query = query
          .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
          .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
    }
    if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
      query = query.where('ROUTE_NUMBER', arrayContains: _selectedRouteNo);
    }

    AggregateQuerySnapshot snapshot = await query.count().get();
    _totalDocs = snapshot.count ?? 0;
    notifyListeners();
  }
  void setDateFilter(String? date) {
    _filterDate = date;
    fetchSettlements(isRefresh: true);
    fetchTotalDocCount();
  }
  String selectedsettlementdate = '';

  void selectSettlementDate(String date) {
    selectedsettlementdate = date;
    notifyListeners();
  }
  Future<void> generateExcel() async {
    if (_settlements.isEmpty) {
      print("No settlements data to export");
      return;
    }
    await _fetchAllSettlementsForExport();
    final excel = Excel.createExcel();
    final sheet = excel['Settlements'];

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Cashier Settlements Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    final headers = [
      'Doc ID',
      'Credit Limit',
      'Route Number',
      'Region',
      'Region ID',
      'Search Type',
      'Added Date',
      'Added Time',
      'Cashier',
      'Cashier ID',
      'Cashier Phone',
      'Salesman',
      'Penalty',
      'Company Adjustment',
      'Cash Received',
      'Receivable Amount',
      'Credit',
      'Sales by Credit',
      'Sales by Offline Coupon',
      'Sales by Online Coupon',
      'Sales by Cash',
      'Sales by Card',
      'Document ID',
    ];

    for (var i = 0; i < headers.length; i++) {
      final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 2));
      cell.value = headers[i];
      cell.cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    int row = 3;
    for (var settlement in _settlements) {
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
          settlement.docId;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.creditLimit)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
          settlement.routeNumber.join(', ');
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row)).value =
          settlement.region;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row)).value =
          settlement.regionId;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row)).value =
          settlement.searchType;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row)).value =
          DateFormat('dd/MM/yyyy').format(settlement.addedDate);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row)).value =
          settlement.addedTime;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row)).value =
          settlement.cashier;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row)).value =
          settlement.cashierId;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row)).value =
      '+${settlement.cashierPhone}';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row)).value =
          settlement.salesman;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.penalty)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.companyAdjustment)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.cashReceived)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.totalSalesAmount)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.credit)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByCredit)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 18, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByOfflineCoupon)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 19, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByOnlineCoupon)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 20, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByCash)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 21, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByCard)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 22, rowIndex: row)).value =
          settlement.documentId;

      row++;
    }

    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      if (bytes != null) {
      }
    } catch (e) {
      print('Error downloading Excel: $e');
    }
  }
  Future<void> _fetchAllSettlementsForExport() async {
    print("Fetching all settlements for export...");

    try {
      Query query = _settlementReports;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userRegionId = prefs.getString('regionId');
      print("Export - Region ID: $userRegionId");

      if (userRegionId != null && userRegionId.isNotEmpty) {
        query = query.where('REGION_ID', isEqualTo: userRegionId);
      }

      if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
        query = query.where('ROUTE_NUMBER', arrayContains: _selectedRouteNo);
      }

      if (_filterDate != null && _filterDate!.isNotEmpty) {
        try {
          List<String> dateParts = _filterDate!.split('/');
          if (dateParts.length == 3) {
            int day = int.parse(dateParts[0]);
            int month = int.parse(dateParts[1]);
            int year = int.parse(dateParts[2]);
            DateTime startDate = DateTime(year, month, day);
            DateTime endDate = DateTime(year, month, day, 23, 59, 59, 999);
            Timestamp startTimestamp = Timestamp.fromDate(startDate);
            Timestamp endTimestamp = Timestamp.fromDate(endDate);
            query = query.orderBy('ADDED_DATE');
            query = query
                .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
                .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
          }
        } catch (e) {
          print("Error parsing filterDate: $e");
        }
      }

      if (_searchQuery.isNotEmpty) {
        query = query.orderBy('CASHIER');
        query = query
            .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
      } else if (_filterDate == null || _filterDate!.isEmpty) {
        query = query.orderBy(FieldPath.documentId, descending: true);
      }

      QuerySnapshot snapshot = await query.get();

      _settlements.clear();
      _processFetchedSettlements(snapshot.docs);

      print("Fetched ${snapshot.docs.length} documents for export");

    } catch (e) {
      print("Error fetching all settlements for export: $e");
    }
  }
  Future<void> fetchPreviousPage() async {
    if (_currentPageIndex <= 1 || _isLoading) return;
    print("Previous page fetch started");

    loadingArrowDirection = 'previous';
    _isLoading = true;
    notifyListeners();

    try {
      _currentPageIndex--;
      _lastDocument = _settlementPages[_currentPageIndex - 1].isNotEmpty
          ? _settlementPages[_currentPageIndex - 1].last
          : null;
      _processFetchedSettlements(_settlementPages[_currentPageIndex - 1]);
      _hasMoreData = _currentPageIndex < (totalDocs / pageSize).ceil();
    } catch (error) {
      print("Failed to fetch previous page: $error");
    } finally {
      _isLoading = false;
      loadingArrowDirection = '';
      notifyListeners();
    }
  }


  /// fetch driver
  List<StaffDetailsClass> driversListForBm = [];
  List<StaffDetailsClass> filterDriversListForBm = [];
  bool isLoadingDrivers = false;
  loadingDriverLoader(bool value){
    isLoadingDrivers=value;
    notifyListeners();
  }
  int activeDriversCount=0;
  int vacationDriversCount=0;
  Future<void> getDriversForBm(String regionId, {required String statusType}) async {
    loadingDriverLoader(true);

    try {
      driversListForBm.clear();

      // Choose the query based on statusType
      var query = db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Driver")
          .where("STAFF_REGION_ID", isEqualTo: regionId);

      if (statusType == "ACTIVE") {
        query = query.where("STATUS", isEqualTo: "ACTIVE");
      } else if (statusType == "On Vacation") {
        query = query.where("VACATION_STATUS", isEqualTo: "On Vacation");
      }

      var data = await query.get();

      int count = 0;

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
              addedDate = DateFormat('dd-MM-yyyy').format((map['ADDED_TIME'] as Timestamp).toDate());
            } else if (map['ADDED_TIME'] is String) {
              addedDate = map['ADDED_TIME'];
            }
          }

          String vacationFrom = '';
          String vacationTo = '';

          if (map['VACATION_FROM'] != null && map['VACATION_FROM'] is Timestamp) {
            vacationFrom = DateFormat('dd-MM-yyyy').format((map['VACATION_FROM'] as Timestamp).toDate());
          }

          if (map['VACATION_TO'] != null && map['VACATION_TO'] is Timestamp) {
            vacationTo = DateFormat('dd-MM-yyyy').format((map['VACATION_TO'] as Timestamp).toDate());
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
            routes,
            routeIds,
            map["ACTIVE_CUSTOMER"]?.toString() ?? '',
            map['VACATION_STATUS'] ?? '',
            addedDate,
            vacationFrom,
            vacationTo,
            isDeactivated: map["ACTIVE_CUSTOMER"]?.toString() == "NO",
            double.tryParse(map['CREDIT_LIMIT']?.toString() ?? '0') ?? 0.0,
          );

          driversListForBm.add(staff);
          count++;
        }
        filterDriversListForBm=driversListForBm;
      }

      if (statusType == "ACTIVE") {
        activeDriversCount = count;
      } else if (statusType == "On Vacation") {
        vacationDriversCount = count;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching Driver details: $e");
    } finally {
      Future.microtask(() {
        loadingDriverLoader(false);
        notifyListeners();
      });
    }
  }

  late StaffDetailsClass driverItem;
  setSelectedDriverDetails(StaffDetailsClass item){
    driverItem=item;
    notifyListeners();
  }
  void searchDriver(String query) {

    final lowerQuery = query.toLowerCase();
    filterDriversListForBm = driversListForBm.where((staff) {
      final nameMatch = staff.staffName.toLowerCase().contains(lowerQuery);
      final empIdMatch = staff.staffEmployeeId.toLowerCase().contains(lowerQuery);
      return nameMatch || empIdMatch;
    }).toList();
    notifyListeners();
  }


}