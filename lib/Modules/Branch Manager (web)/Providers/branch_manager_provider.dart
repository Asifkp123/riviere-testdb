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
import 'package:pdf/pdf.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Models/allStoreDetailsModel.dart';
import '../../../Models/newProductModel.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Cashier(Web)/models/cashSettleMentModel.dart';
import '../../Customer Care (Web)/modalClass/activityModel.dart';
import '../../Customer Care (Web)/modalClass/modals.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as web_file;

import '../../Finance Manager(Web)/model/modelClass.dart';
import '../../Head Cashier/model/modelClass.dart';
import '../../SalesManager/modalClass/deliveryOrdelModel.dart';
import '../Models/calss.dart';
import '../views/CRM/Model/vacationCustomer_model.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'dart:typed_data';
import 'package:universal_html/html.dart' as html;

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
          map["ORDERED_PRODUCTS"] ??[],
          map["BUILDING_NUMBER"]?.toString() ??"-",
          map["EMAIL_ID"]?.toString() ??"-",
          map["CUSTOMER_PRICE"] ??0,
          map["DND_STATUS"]?.toString() ?? "-",
          map["CURRENT_SUPPLIER"]?.toString() ?? "-",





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
    fetchRegionsForSettlement();
    fetchSettlements(isRefresh: true,);
    fetchTotalDocCount();
  }


  /// region filtter ....

  List<RegionModelForFc> regionsListForFM = [];
  bool isRegionsLoading = false;
  String selectedRegionTab = 'All';
  void selectRegionTab(String tab) {
    selectedRegionTab = tab;
    notifyListeners();
  }




  Future<void> fetchRegionsForSettlement() async {
    try {
      isRegionsLoading = true;
      notifyListeners();

      QuerySnapshot snapshot = await db.collection('REGIONS').get();
      regionsListForFM = snapshot.docs
          .map((doc) => RegionModelForFc.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      isRegionsLoading = false;
      notifyListeners();
    } catch (e) {
      isRegionsLoading = false;
      print('Error fetching regions: $e');
      notifyListeners();
    }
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
  Future<void> fetchSettlements({bool isRefresh = false, int? pageNumber,String? from, String? regionId,}) async {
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

      if (regionId != null && regionId.isNotEmpty) {
        query = query.where('REGION_ID', isEqualTo: regionId);
      } else if (userRegionId != null && userRegionId.isNotEmpty) {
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



  /// fetch current status..........

  String errorMessage = '';
  bool isLoadingCurrent = false;
  Map<String, int> fiveGallonData = {
    'filled': 0,
    'empty': 0,
    'damaged': 0,
  };
  Map<String, Map<String, dynamic>> petBottlesData = {};
  Map<String, Map<String, dynamic>> accessoriesData = {};
  List<ProductClass> allProducts = [];
  Map<String, Map<String, dynamic>> othersData = {};
  Future<void> fetchCurrentStockStatus() async {
    print("Fetching current stock status...");
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId').toString();
      isLoadingCurrent = true;
      notifyListeners();
      QuerySnapshot warehouseSnapshot = await db
          .collection("STOCKS")
          .where("TYPE", isEqualTo: "WAREHOUSE")
          .where("REGION_ID", isEqualTo: regionID)
          .get();

      if (warehouseSnapshot.docs.isEmpty) {
        errorMessage = "Warehouse not found for your region";
        isLoadingCurrent = false;
        notifyListeners();
        return;
      }

      try {
        String warehouseId = warehouseSnapshot.docs.first.id;
        Map<String, dynamic> warehouseData =
        warehouseSnapshot.docs.first.data() as Map<String, dynamic>;

        fiveGallonData['filled'] =
            warehouseData['FILLED_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;
        fiveGallonData['empty'] =
            warehouseData['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] ?? 0;

        await fetchDamageStock();
        notifyListeners();
        await _setupProductsSubscription(warehouseId);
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
    }
  }
  Future<void> _setupProductsSubscription(String warehouseId) async {
    QuerySnapshot productsSnapshot = await db
        .collection("STOCKS")
        .doc(warehouseId)
        .collection("PRODUCTS")
        .get();

    petBottlesData.clear();
    accessoriesData.clear();
    othersData.clear();

    for (var productDoc in productsSnapshot.docs) {
      Map<String, dynamic> productData =
      productDoc.data() as Map<String, dynamic>;

      String productId = productData['PRODUCT_ID'] ?? '';
      String productName = productData['NAME'] ?? '';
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
  }
  Future<void> fetchDamageStock() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId').toString();
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
      firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot damageSnapshot = await db
          .collection('MARK_DAMAGE')
          .where('REGION_ID', isEqualTo:regionID)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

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

      print("Damage Stock Updated: ${fiveGallonData['damaged']}");
      notifyListeners();
    } catch (e) {
      print("Error setting up damage stock listener: $e");
      fiveGallonData['damaged'] = 0;
    }
  }

  /// fetch current status for routes ..........

  Future<void> fetchCurrentStockStatusRoute(String routeId) async {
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
    }
  }
  Future<void> _setupProductsSubscriptionRoute(String routeId) async {
    QuerySnapshot productsSnapshot = await db
        .collection("STOCKS")
        .doc(routeId)
        .collection("PRODUCTS")
        .get();

    petBottlesData.clear();
    accessoriesData.clear();
    othersData.clear();

    for (var productDoc in productsSnapshot.docs) {
      Map<String, dynamic> productData =
      productDoc.data() as Map<String, dynamic>;

      String productId = productData['PRODUCT_ID'] ?? '';
      String productName = productData['NAME'] ?? '';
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
  }
  Future<void> fetchDamageStockRoute(String routeId) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId').toString();
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
      firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));

      QuerySnapshot damageSnapshot = await db
          .collection('MARK_DAMAGE')
          .where('REGION_ID', isEqualTo:regionID)
          .where('ROUTE_ID', arrayContains:routeId)
          .where('ADDED_BY_TYPE', isEqualTo:"Driver")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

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

      print("Damage Stock Updated: ${fiveGallonData['damaged']}");
      notifyListeners();
    } catch (e) {
      print("Error setting up damage stock listener: $e");
      fiveGallonData['damaged'] = 0;
    }
  }



  /// fetch transfer  report ..........
  int totalPageStoremanager=0;
  int perPageLimit=5;
  List<List<String>> allRows = [];
  List<AllStoreDetailModel> allStoreTransferList=[];
  DocumentSnapshot? lastDocument;
  bool hasMore = true;
  bool loaderBool=false;
  DocumentSnapshot? lastInventoryReportDoc;
  bool hasMoreInventoryReports = true;
  bool isLoadingInventoryReports = false;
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
  void setSelectedRoute(String route,) {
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
    try {
      // print("Clicked getRoutes()");
      // print("REGION ID USED: $regionId");

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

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
    }
  }
  Future<void> calculateTotalPages() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();
    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      final countSnapshot = await db
          .collection('STOCK_TRANSFER')
      // .where('ADDED_BY_TYPE', whereIn: ["Store Manager", 'Store Operator'])
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .count()
          .get();

      int? totalDocs = countSnapshot.count;
      totalPageStoremanager = (totalDocs! / perPageLimit).ceil();

      // print('Total documents: $totalDocs → Total pages: $totalPageStoremanager');
      notifyListeners();
    } catch (e) {
      print('Error getting document count: $e');
    }
  }
  Future<void> calculateTotalPagesInvetry(String status) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();

    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      final countSnapshot = await  db
          .collection('STOCK_TRANSFER')
          .where('INVENTORY_STATUS', isEqualTo: status)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .count()
          .get();

      int? totalDocs = countSnapshot.count;
      totalPageStoremanager = (totalDocs! / perPageLimit).ceil();

      print('📄 Total documents: $totalDocs → Total pages: $totalPageStoremanager');
      notifyListeners();
    } catch (e) {
      print('❌ Error getting document count: $e');
    }
  }
  Future<void> fetchAllStoreTransferReport({
    bool isNextPage = false,
    bool isJump = false,
    DateTime? fromDate,
    DateTime? toDate,
    String? productId,
  })
  async {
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
      queryToDate = DateTime(fromDate.year, fromDate.month, fromDate.day, 23, 59, 59);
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
        .where('INVENTORY_STATUS', whereIn: ["Inventory In", 'Inventory Out', "OUT"])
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

          isFiveGallonBottleProduct = selectedProductName.toLowerCase().contains("five gallon") ||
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
              transferType == 'UNLOADED' ? filledBottles.toString() : (-filledBottles).toString(),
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

        if (dataMap.containsKey('OTHER_PRODUCTS') && dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = product['productName'] ?? 'Unknown';
              String quantity = product['quantity']?.toString() ?? '0';
              String productIdFromData = product['productId'] ?? '';

              bool shouldAddOtherProduct = false;

              if (productId == null) {
                shouldAddOtherProduct = true;
              } else if (!isFiveGallonBottleProduct && productIdFromData == productId) {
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
            } else if (inventoryStatus == 'Inventory Out' || inventoryStatus == 'OUT') {
              inventryOut = emptyBottles.toString();
            }

            final modelEmpty = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              inventoryStatus,
              inventryIn,
              inventryOut,
              inventoryStatus == 'Inventory In' ? emptyBottles.toString() : (-emptyBottles).toString(),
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
            } else if (inventoryStatus == 'Inventory Out' || inventoryStatus == 'OUT') {
              inventryOut = filledBottles.toString();
            }

            final modelFilled = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              inventoryStatus,
              inventryIn,
              inventryOut,
              inventoryStatus == 'Inventory In' ? filledBottles.toString() : (-filledBottles).toString(),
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
        if (dataMap.containsKey('OTHER_PRODUCTS') && dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = product['productName'] ?? 'Unknown';
              String quantity = product['quantity']?.toString() ?? '0';
              String productIdFromData = product['productId'] ?? '';

              bool shouldAddOtherProduct = false;

              if (productId == null) {
                shouldAddOtherProduct = true;
              } else if (!isFiveGallonBottleProduct && productIdFromData == productId) {
                shouldAddOtherProduct = true;
              }

              if (shouldAddOtherProduct) {
                String inventryIn = '0';
                String inventryOut = '0';

                if (inventoryStatus == 'Inventory In') {
                  inventryIn = quantity;
                } else if (inventoryStatus == 'Inventory Out' || inventoryStatus == 'OUT') {
                  inventryOut = quantity;
                }

                final modelOther = AllStoreDetailModel(
                  element.id,
                  date,
                  addedByType,
                  inventoryStatus,
                  inventryIn,
                  inventryOut,
                  inventoryStatus == 'Inventory In' ? quantity : (-int.parse(quantity)).toString(),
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
      String status, {String? productId, DateTime? fromDate, DateTime? toDate, bool isNextPage = false, bool isJump = false,})
  async {
    try {
      isLoadingInventoryReports = true;
      inventoryInRows.clear();
      inventoryOutRows.clear();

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
        return [];
      }


      Query query = db
          .collection('STOCK_TRANSFER')
          .where('INVENTORY_STATUS', isEqualTo: status)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .orderBy('ADDED_DATE', descending: true)
          .limit(perPageLimit);

      List<DocumentSnapshot> pageSnapshotList = status == 'Inventory In'
          ? inventoryInPageSnapshots
          : inventoryOutPageSnapshots;

      if ((isNextPage || isJump) && lastInventoryReportDoc != null) {
        query = query.startAfterDocument(lastInventoryReportDoc!);
      } else if (!isNextPage && isJump && pageSnapshotList.length >= 2) {
        final prevDoc = pageSnapshotList[pageSnapshotList.length - 2];
        query = query.startAtDocument(prevDoc);
      }

      QuerySnapshot querySnapshot = await query.get();
      final docs = querySnapshot.docs;

      if (docs.isEmpty) {
        return [];
      }

      if (docs.isNotEmpty) {
        lastInventoryReportDoc = docs.last;
        if (isNextPage || (!isNextPage && !isJump)) {
          pageSnapshotList.add(docs.first);
        } else if (!isNextPage && isJump && pageSnapshotList.length > 1) {
          pageSnapshotList.removeLast();
        }
      } else {
        hasMoreInventoryReports = false;
      }
      if (status == 'Inventory In') {
        inventoryInRows.clear();
      } else {
        inventoryOutRows.clear();
      }

      List<List<String>> rows = [];
      int docIndex = 0;


      String? selectedProductName;
      String? selectedProductType;
      bool hasAddedRowForDoc = false;
      if (productId != null) {
        try {
          final product = allProducts.firstWhere(
                (product) => product.productId == productId,
          );
          selectedProductName = product.productName;

          if (selectedProductName != null) {
            if (selectedProductName!.toLowerCase().contains('empty') &&
                selectedProductName!.toLowerCase().contains('gallon')) {
              selectedProductType = 'EMPTY_BOTTLE';
            } else if (selectedProductName!.toLowerCase().contains('filled') &&
                selectedProductName!.toLowerCase().contains('gallon')) {
              selectedProductType = 'FILLED_BOTTLE';
            }
          }
        } catch (e) {
          selectedProductName = null;
        }
      }

      for (var doc in docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        DateTime documentDate = (data['ADDED_DATE'] as Timestamp).toDate();
        bool passesDateFilter = true;
        if (fromDate != null) {
          DateTime fromDateStart = DateTime(fromDate.year, fromDate.month, fromDate.day);
          if (documentDate.isBefore(fromDateStart)) {
            passesDateFilter = false;
          }
        }
        if (toDate != null && passesDateFilter) {
          DateTime toDateEnd = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
          if (documentDate.isAfter(toDateEnd)) {
            passesDateFilter = false;
          }
        }

        if (!passesDateFilter) {
          continue;
        }

        docIndex++;
        final timeFormatter = DateFormat('hh:mm a');
        String dateStr = DateFormat('yyyy/MM/dd').format(documentDate);
        String timeStr = timeFormatter.format(documentDate);
        String unitName = data['UNIT_NAME'] ?? '';
        String purchaseFrom = data['PURCHASE_FROM'] ?? '';
        int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        String particulars = unitName;
        if (unitName == 'Purchase' && purchaseFrom.isNotEmpty) {
          particulars = 'Purchase - ($purchaseFrom)';
        }
        //   String? originalProductId = productId;
        //   int rowsAddedForThisDoc = 0;
        //   if (emptyBottles > 0) {
        //
        //     if (selectedProductName == null || selectedProductType == 'EMPTY_BOTTLE') {
        //       rows.add([dateStr, timeStr, unitName, 'Empty 5 Gallon Bottle', emptyBottles.toString(), '0', docIndex.toString()]);
        //       hasAddedRowForDoc = true;
        //     } else {
        //       print('Skipped Empty Bottle - Filter Type: $selectedProductType');
        //     }
        //   }
        //
        //
        //   if (filledBottles > 0) {
        //     if (selectedProductName == null || selectedProductType == 'FILLED_BOTTLE') {
        //       rows.add([dateStr, timeStr, unitName, 'Filled 5 Gallon Bottle', filledBottles.toString(), '0', docIndex.toString()]);
        //       hasAddedRowForDoc = true;
        //     } else {
        //       print('Skipped Filled Bottle - Filter Type: $selectedProductType');
        //     }
        //   }
        // if (data['OTHER_PRODUCTS'] != null) {
        //   List<dynamic> products = data['OTHER_PRODUCTS'];
        //   for (var product in products) {
        //     String currentProductId = product['productId'] ?? '';
        //     if (originalProductId == null || originalProductId == currentProductId) {
        //       String productName = product['productName'] ?? 'Unknown Product';
        //       rows.add([
        //         dateStr,
        //         timeStr,
        //         unitName,
        //         productName,
        //         (product['quantity'] ?? 0).toString(),
        //         '0',
        //         docIndex.toString()
        //       ]);
        //       rowsAddedForThisDoc++;
        //     } else {
        //     }
        //   }
        // }
        String? originalProductId = productId;
        int rowsAddedForThisDoc = 0;
        if (emptyBottles > 0) {

          if (selectedProductName == null || selectedProductType == 'EMPTY_BOTTLE') {
            rows.add([dateStr, timeStr, particulars, 'Empty 5 Gallon Bottle', emptyBottles.toString(), '0', docIndex.toString()]);
            hasAddedRowForDoc = true;
          } else {
            print('Skipped Empty Bottle - Filter Type: $selectedProductType');
          }
        }


        if (filledBottles > 0) {
          if (selectedProductName == null || selectedProductType == 'FILLED_BOTTLE') {
            rows.add([dateStr, timeStr, particulars, 'Filled 5 Gallon Bottle', filledBottles.toString(), '0', docIndex.toString()]);
            hasAddedRowForDoc = true;
          } else {
            print('Skipped Filled Bottle - Filter Type: $selectedProductType');
          }
        }
        if (data['OTHER_PRODUCTS'] != null) {
          List<dynamic> products = data['OTHER_PRODUCTS'];
          for (var product in products) {
            String currentProductId = product['productId'] ?? '';
            if (originalProductId == null || originalProductId == currentProductId) {
              String productName = product['productName'] ?? 'Unknown Product';
              rows.add([
                dateStr,
                timeStr,
                particulars,
                productName,
                (product['quantity'] ?? 0).toString(),
                '0',
                docIndex.toString()
              ]);
              rowsAddedForThisDoc++;
            } else {
            }
          }
        }
      }
      if (status == 'Inventory In') {
        inventoryInRows.addAll(rows);
      } else if (status == 'Inventory Out' || status == 'OUT') {
        inventoryOutRows.addAll(rows);
      }
      notifyListeners();
      return rows;

    } catch (e) {
      print('ERROR in getInventoryInOutReports: $e');
      print('Stack trace: ${StackTrace.current}');
      return [];
    } finally {
      isLoadingInventoryReports = false;
      print("Set isLoadingInventoryReports = false");
    }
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
      0, 0, 0,
    );

    DateTime endDate = DateTime(
      transferAlReporToDate!.year,
      transferAlReporToDate!.month,
      transferAlReporToDate!.day,
      23, 59, 59,
    );

    try {
      final value = await db
          .collection('STOCK_TRANSFER')
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('ADDED_BY_TYPE', whereIn: ["Store Manager",'Store Operator'])
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();

      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          print(element.id+' KFMLERMFR ');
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
    }
  }
  void applyRouteReportFiltersdeliveryOrder() {
    print(
        "Applying route filters: selectedForStock=$selectedForStock, selectedDate=$selectedDate");
    print("Before filtering: ${deliveryOrderList.length} orders");

    // Filter deliveryOrderList based on selectedForStock and selectedDate
    deliveryOrderList = deliveryOrderList.where((order) {
      bool matchesRoute = selectedForStock.isEmpty ||
          order.route == selectedForStock;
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
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
    bool isNextPage = false,
    bool isJump = false,
    bool isPreviousPage = false,
  })
  async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();

    isLoadingRouteReports = true;
    filteredRouteRows.clear();
    try {
      routeRows.clear();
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
        return [];
      }


      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO', isEqualTo: "Route")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('REGION_ID', isEqualTo: staffRegionId)
          .orderBy('ADDED_DATE', descending: true)
          .limit(pageSizeRoute);

      List<DocumentSnapshot> pageSnapshots = routePageSnapshots;

      if (isNextPage && lastRouteDoc != null) {
        query = query.startAfterDocument(lastRouteDoc!);
      } else if (isPreviousPage && pageSnapshots.length >= 2) {
        final prevPageStartDoc = pageSnapshots[pageSnapshots.length - 2];
        query = query.startAtDocument(prevPageStartDoc);
      }

      QuerySnapshot snapshot = await query.get();
      final docs = snapshot.docs;


      if (docs.isNotEmpty) {
        lastRouteDoc = docs.last;

        if (isNextPage || (!isNextPage && !isPreviousPage && !isJump)) {
          routePageSnapshots.add(docs.first);
        } else if (isPreviousPage && pageSnapshots.length > 1) {
          routePageSnapshots.removeLast();
        }
      } else {
        hasMoreRouteDocs = false;
      }

      List<List<String>> rows = [];
      int docIndex = 0;
      String? selectedProductName;
      String? selectedProductType;
      bool hasAddedRowForDoc = false;
      if (productId != null) {
        try {
          final product = allProducts.firstWhere(
                (product) => product.productId == productId,
          );
          selectedProductName = product.productName;

          if (selectedProductName != null) {
            if (selectedProductName!.toLowerCase().contains('empty') &&
                selectedProductName!.toLowerCase().contains('gallon')) {
              selectedProductType = 'EMPTY_BOTTLE';
            } else if (selectedProductName!.toLowerCase().contains('filled') &&
                selectedProductName!.toLowerCase().contains('gallon')) {
              selectedProductType = 'FILLED_BOTTLE';
            }
          }
        } catch (e) {
          selectedProductName = null;
        }
      }

      for (var doc in docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        DateTime addedDate = (data['ADDED_DATE'] as Timestamp).toDate();

        // Date filter
        if (fromDate != null &&
            addedDate.isBefore(
                DateTime(fromDate.year, fromDate.month, fromDate.day))) {
          continue;
        }

        if (toDate != null &&
            addedDate.isAfter(
                DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59))) {

          continue;
        }

        docIndex++;


        String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate);
        String formattedTime = DateFormat('hh:mm a').format(addedDate);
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
        String transferStatus = data['TRANSFER_STATUS'] ?? 'Pending';
        bool isFiveGallon = false;


        if (productId != null) {

          for (var product in allProducts) {
            if (product.productId == productId) {
              isFiveGallon =
                  product.productName.toLowerCase().contains("5 gallon") ||
                      product.productName.toLowerCase().contains("five gallon");
              print('Product found: ${product.productName}, isFiveGallon: $isFiveGallon');
              break;
            }
          }

          if (isFiveGallon) {

            for (var product in allProducts) {
              if (product.productId == productId) {
                if (product.productName.toLowerCase().contains("filled") && filled > 0) {
                  if (selectedProductType == null || selectedProductType == 'FILLED_BOTTLE') {
                    rows.add([
                      formattedDate,
                      formattedTime,
                      routeNumber,
                      product.productName,
                      transferType == 'LOADED' ? filled.toString() : '0',
                      transferType == 'UNLOADED' ? filled.toString() : '0',
                      "0",
                      docIndex.toString()
                    ]);
                  }
                }

                else if (product.productName.toLowerCase().contains("empty") && empty > 0) {
                  if (selectedProductType == null || selectedProductType == 'EMPTY_BOTTLE') {
                    rows.add([
                      formattedDate,
                      formattedTime,
                      routeNumber,
                      product.productName,
                      transferType == 'LOADED' ? empty.toString() : '0',
                      transferType == 'UNLOADED' ? empty.toString() : '0',
                      "0",
                      docIndex.toString()
                    ]);
                  }
                }
                break;
              }
            }
          } else {
            print('Processing Other products...');

            List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
            print('Other products count: ${otherProducts.length}');

            for (var product in otherProducts) {
              print('Checking product: ${product['productId']} vs $productId');
              if (product['productId'] == productId) {
                int quantity = product['quantity'] ?? 0;
                String productTransferType = product['transferType'] ?? transferType;
                if (quantity > 0) {

                  rows.add([
                    formattedDate,
                    formattedTime,
                    routeNumber,
                    product['productName'] ?? 'Unknown Product',
                    productTransferType == 'LOADED' ? quantity.toString() : '0',
                    productTransferType == 'UNLOADED' ? quantity.toString() : '0',
                    "0",
                    docIndex.toString()
                  ]);
                }
              }
            }
          }
        } else {

          if (filled > 0) {

            rows.add([
              formattedDate,
              formattedTime,
              routeNumber,
              "Filled 5 Gallon Bottle",
              transferType == 'LOADED' ? filled.toString() : '0',
              transferType == 'UNLOADED' ? filled.toString() : '0',
              "0",
              docIndex.toString()
            ]);
          }

          if (empty > 0) {

            rows.add([
              formattedDate,
              formattedTime,
              routeNumber,
              "Empty 5 Gallon Bottle",
              transferType == 'LOADED' ? empty.toString() : '0',
              transferType == 'UNLOADED' ? empty.toString() : '0',
              "0",
              docIndex.toString()
            ]);
          }

          List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
          print('Processing ${otherProducts.length} other products');

          for (var product in otherProducts) {
            int quantity = product['quantity'] ?? 0;
            String productTransferType = product['transferType'] ?? transferType;
            if (quantity > 0) {

              rows.add([
                formattedDate,
                formattedTime,
                routeNumber,
                product['productName'] ?? 'Unknown Product',
                productTransferType == 'LOADED' ? quantity.toString() : '0',
                productTransferType == 'UNLOADED' ? quantity.toString() : '0',
                "0",
                docIndex.toString()
              ]);
            }
          }
        }
      }


      for (int i = 0; i < rows.length && i < 5; i++) {
        print('Row $i: ${rows[i]}');
      }

      routeRows.addAll(rows);
      filteredRouteRows.clear();
      filteredRouteRows.addAll(rows);
      notifyListeners();
      return rows;
    } catch (e) {
      print('Error fetching route reports: $e');
      return [];
    } finally {
      isLoadingRouteReports = false;
    }
  }
  Future<List<List<String>>> getExecutiveTransferReports({
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
    bool isNextPage = false,
    bool isJump = false,
    bool isPreviousPage = false,
  })
  async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();
    print("regionId: $staffRegionId");

    isLoadingExecutiveReports = true;

    try {
      executiveRow.clear();
      filteredExecutiveRows.clear();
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
        return [];
      }

      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO', isEqualTo: "Sales Executive")
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .orderBy('ADDED_DATE', descending: true)
          .limit(pageSizeExecutive);

      List<DocumentSnapshot> pageSnapshots = executivePageSnapshots;

      if (isNextPage && lastExecutiveDoc != null) {
        query = query.startAfterDocument(lastExecutiveDoc!);
      } else if (isPreviousPage && pageSnapshots.length >= 2) {
        final prevPageStartDoc = pageSnapshots[pageSnapshots.length - 2];
        query = query.startAtDocument(prevPageStartDoc);
      }

      QuerySnapshot snapshot = await query.get();
      final docs = snapshot.docs;

      if (docs.isNotEmpty) {
        lastExecutiveDoc = docs.last;

        if (isNextPage || (!isNextPage && !isPreviousPage && !isJump)) {
          executivePageSnapshots.add(docs.first);
        } else if (isPreviousPage && pageSnapshots.length > 1) {
          executivePageSnapshots.removeLast();
        }
      } else {
        hasMoreExecutiveDocs = false;
      }

      List<List<String>> rows = [];
      int docIndex = 0;

      for (var doc in docs) {
        docIndex++;
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        DateTime addedDate = (data['ADDED_DATE'] as Timestamp).toDate();
        String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate);
        String formattedTime = DateFormat('hh:mm a').format(addedDate);
        String executiveName = data['SALES_EXECUTIVE_NAME'] ?? '';
        int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        String transferType = data['TRANSFER_TYPE'] ?? 'LOADED';

        // Handle 5-gallon bottles
        if (filled > 0) {
          rows.add([
            formattedDate,
            formattedTime,
            executiveName,
            "Filled 5 Gallon Bottle",
            transferType == 'LOADED' ? filled.toString() : '0',
            transferType == 'UNLOADED' ? filled.toString() : '0',
            "0",
            docIndex.toString()
          ]);
        }
        if (empty > 0) {
          rows.add([
            formattedDate,
            formattedTime,
            executiveName,
            "Empty 5 Gallon Bottle",
            transferType == 'LOADED' ? empty.toString() : '0',
            transferType == 'UNLOADED' ? empty.toString() : '0',
            "0",
            docIndex.toString()
          ]);
        }

        // Handle other products
        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          int quantity = product['quantity'] ?? 0;
          String productTransferType = product['transferType'] ?? transferType;
          if (quantity > 0) {
            rows.add([
              formattedDate,
              formattedTime,
              executiveName,
              product['productName'] ?? 'Unknown Product',
              productTransferType == 'LOADED' ? quantity.toString() : '0',
              productTransferType == 'UNLOADED' ? quantity.toString() : '0',
              "0",
              docIndex.toString()
            ]);
          }
        }
      }

      executiveRow.addAll(rows);
      filteredExecutiveRows = List.from(rows);
      notifyListeners();
      return rows;
    } catch (e) {
      print('Error in getExecutiveTransferReports: $e');
      return [];
    } finally {
      isLoadingExecutiveReports = false;
    }
  }

  Future<List<List<String>>> getWareHouseTransferReports({
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
    bool isNextPage = false,
    bool isJump = false,
    bool isPreviousPage = false,
  })
  async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String staffRegionId = prefs.getString('regionId').toString();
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

      isFiveGallonBottleProduct =
          productName.contains("five gallon") ||
              productName.contains("5 gallon") ||
              productName.contains("5-gallon");

      isFilledBottle = productName.contains("filled");
      isEmptyBottle = productName.contains("empty");
    }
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
      return [];
    }
    Query query = FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
        .where("TYPE", isEqualTo: 'wareHouse');

    QuerySnapshot stockTransferSnapshot = await query.get();
    List combinedDocs = stockTransferSnapshot.docs;
    List<List<String>> wareHouseRow = [];
    int docIndex = 0;

    for (var doc in combinedDocs) {
      docIndex++;
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      DateTime addedDate = data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate()
          : DateTime.tryParse(data['ADDED_DATE']?.toString() ?? DateTime.now().toString()) ?? DateTime.now();

      if (fromDate != null && addedDate.isBefore(fromDate)) {
        continue;
      }

      if (toDate != null) {
        DateTime endDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
        if (addedDate.isAfter(endDate)) {
          continue;
        }
      }

      String transferTo = data['TRANSFER_TO'] ?? '';
      final timeFormatter = DateFormat('hh:mm a');
      String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate);
      String formattedTime = timeFormatter.format(addedDate);

      int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

      // Five gallon bottle filtering logic
      if (productId == null || isFiveGallonBottleProduct) {
        if (loadedFiveGallonBottle > 0) {
          if ((!isFilledBottle && !isEmptyBottle) || isFilledBottle) {
            wareHouseRow.add([
              formattedDate,
              formattedTime,
              transferTo,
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
            wareHouseRow.add([
              formattedDate,
              formattedTime,
              transferTo,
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

          if (productId != null && !isFiveGallonBottleProduct && productId != productID) {
            continue;
          }

          int quantity = product['quantity'] ?? 0;
          String transferType = product['transferType'] ?? '';
          String productName = product['productName'] ?? '';

          if (quantity > 0) {
            wareHouseRow.add([
              formattedDate,
              formattedTime,
              transferTo,
              productName,
              transferType == 'LOADED' ? quantity.toString() : '0',
              transferType == 'UNLOADED' ? quantity.toString() : '0',
              "0",
              docIndex.toString() // SL number added
            ]);
          }
        }
      }
    }

    this.wareHouseRow = wareHouseRow;
    notifyListeners();

    return wareHouseRow;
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
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
    else if (currentFilter == 'Inventory Out') {
      String? productIdFilter = selectedProductInventoryOut;
      DateTime? fromDateFilter = fromDateCurrentReportInventoryOut;
      DateTime? toDateFilter = toDateCurrentReportInventoryOut;

      getInventoryInOutReports('Inventory Out',
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
    else if (currentFilter == 'Route') {
      String? productIdFilter = selectedRouteProduct;
      getRouteTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
    else if (currentFilter == 'SalesExecutive') {
      String? productIdFilter = selectedSalesExecutiveProduct;
      getExecutiveTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
    else if (currentFilter == 'Warehouse') {
      String? productIdFilter = selectedWarehouseProduct;
      DateTime? fromDateFilter = fromDateCurrentReportWareHouse;
      DateTime? toDateFilter = toDateCurrentReportWareHouse;
      getWareHouseTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    }
    else if (currentFilter == 'All') {
      getInventoryInOutReports(
          'Inventory In', fromDate: fromDateFilter, toDate: toDateFilter);
      getInventoryInOutReports(
          'Inventory Out', fromDate: fromDateFilter, toDate: toDateFilter);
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
        toDateCurrentReportRoute != null) {
    }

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

        bool isFiveGallonBottleProduct = productName.toLowerCase().contains("five gallon") ||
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
                    (productNameInRow.contains('gallon') || productNameInRow.contains('5'));
              } else if (isEmptyBottle) {
                return productNameInRow.contains('empty') &&
                    (productNameInRow.contains('gallon') || productNameInRow.contains('5'));
              }
            }
            return false;
          }).toList();
        } else {
          filteredRows = filteredRows.where((row) {
            if (row.length > 3) {
              String productNameInRow = row[3];
              return productNameInRow.toLowerCase() == productName!.toLowerCase();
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
    if(transferAlReporFromDate!=null&&transferAlReporToDate!=null){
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
    transferAlReporFromDate= null;
    transferAlReporToDate= null;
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
  Future<void> goToNextPageForInventoryReports() async {
    if (currentPage < totalPageStoremanager) {
      currentPage++;

      switch (selectedFilter) {
        case 'Inventory In':
          await getInventoryInOutReports('Inventory In', isNextPage: true);
          break;
        case 'Inventory Out':
          await getInventoryInOutReports('OUT', isNextPage: true);
          break;
      }

      notifyListeners();
    }
  }

  Future<void> goToPreviousPageForInventoryReports() async {
    if (currentPage > 1) {
      currentPage--;

      switch (selectedFilter) {
        case 'Inventory In':
          lastInventoryReportDoc = currentPage == 1
              ? null
              : inventoryInPageSnapshots[currentPage - 2];
          await getInventoryInOutReports('Inventory In', isNextPage: true);
          break;
        case 'Inventory Out':
          lastInventoryReportDoc = currentPage == 1
              ? null
              : inventoryOutPageSnapshots[currentPage - 2];
          await getInventoryInOutReports('OUT', isNextPage: true);
          break;
      }

      notifyListeners();
    }
  }
  void jumpToPageForInventoryReports(int page) {
    if (page >= 1 && page <= totalPageStoremanager) {
      currentPage = page;

      switch (selectedFilter) {
        case 'Inventory In':
          lastInventoryReportDoc =
          page == 1 ? null : inventoryInPageSnapshots[page - 2];
          getInventoryInOutReports('Inventory In', isNextPage: true);
          break;
        case 'Inventory Out':
          lastInventoryReportDoc =
          page == 1 ? null : inventoryOutPageSnapshots[page - 2];
          getInventoryInOutReports('Inventory Out', isNextPage: true);
          break;
      }

      notifyListeners();
    }
  }


  int currentPageWareHouse = 1;
  int totalPageWareHouse = 1;

  void setTotalPageWareHouse(int total) {
    totalPageWareHouse = total;
    notifyListeners();
  }

  void goToNextPageForWareHouseReports() {
    if (currentPageWareHouse < totalPageWareHouse) {
      currentPageWareHouse++;
      notifyListeners();
      getWareHouseTransferReports(isNextPage: true);
    }
  }

  void goToPreviousPageForWareHouseReports() {
    if (currentPageWareHouse > 1) {
      currentPageWareHouse--;
      notifyListeners();
      getWareHouseTransferReports(isPreviousPage: true);
    }
  }
  bool isWareHousePaginationReady = false;
  int currentPage = 1;
  int itemsPerPage = 2;
  Future<void> calculateTotalPagesWareHouseReports() async {
    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_BY_TYPE', isEqualTo: 'Store Manager')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('TYPE', isEqualTo: 'wareHouse');

      AggregateQuerySnapshot countSnapshot = await query.count().get();
      int? totalDocs = countSnapshot.count;

      totalPageWareHouse = (totalDocs! / pageSize).ceil();
      isWareHousePaginationReady = true;
      print('🏷️ Total warehouse docs: $totalDocs → Pages: $totalPageWareHouse');

      notifyListeners();
    } catch (e) {
      print('❌ Error counting warehouse reports: $e');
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
        case 'Inventory In':
          await getInventoryInOutReports(
            'Inventory In',
            isNextPage: true,
          );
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
        case 'Inventory In':
          await getInventoryInOutReports(
            'Inventory In',
            isNextPage: true,
          );
          break;
        case 'Inventory Out':
          await getInventoryInOutReports(
            'Inventory Out',
            isNextPage: true,
          );
          break;
      }

      notifyListeners();
    }
  }
  void jumpToPage(int page) {
    if (page >= 1 && page <= totalPageStoremanager) {
      currentPage = page;
      lastDocument = page == 1 ? null : pageSnapshots[page - 2];
      switch(selectedFilter){
        case 'All':
          fetchAllStoreTransferReport(isNextPage: true);
          break;

      }
      notifyListeners();
    }
  }

  int currentPageRoute = 1;
  int totalPageRoute = 1; // update this after each fetch

  void jumpToRoutePage(int pageNumber) {
    if (pageNumber == currentPageRoute) return;
    if (pageNumber < 1 || pageNumber > totalPageRoute) return;

    currentPageRoute = pageNumber;
    getRouteTransferReports(isJump: true);
    notifyListeners();
  }

  void goToNextPageForRouteReports() {
    if (currentPageRoute < totalPageRoute) {
      currentPageRoute++;
      getRouteTransferReports(isNextPage: true);
      notifyListeners();
    }
  }

  void goToPreviousPageForRouteReports() {
    if (currentPageRoute > 1) {
      currentPageRoute--;
      getRouteTransferReports(isPreviousPage: true);
      notifyListeners();
    }
  }


  void jumpToExecutivePage(int pageNumber) {
    if (pageNumber == currentPageExecutive) return;
    if (pageNumber < 1 || pageNumber > totalPageExecutive) return;

    currentPageExecutive = pageNumber;
    getExecutiveTransferReports(isJump: true);
    notifyListeners();
  }

  void goToNextPageForExecutiveReports() {
    if (currentPageExecutive < totalPageExecutive) {
      currentPageExecutive++;
      getExecutiveTransferReports(isNextPage: true);
      notifyListeners();
    }
  }

  void goToPreviousPageForExecutiveReports() {
    if (currentPageExecutive > 1) {
      currentPageExecutive--;
      getExecutiveTransferReports(isPreviousPage: true);
      notifyListeners();
    }
  }


  int currentPageStoreManager = 1;
  void setCurrentPageStoreManager(int page) {
    currentPageStoreManager = page;
    notifyListeners();
    fetchAllStoreTransferReport();
  }
  void setCurrentPageWareHouse(int page) {
    currentPageWareHouse = page;
    notifyListeners();
    getWareHouseTransferReports(isNextPage: false);
  }

  Future<void> calculateTotalPagesRouteReports() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
       String staffRegionId = prefs.getString('regionId').toString();
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('TRANSFER_TO', isEqualTo: 'Route');

      AggregateQuerySnapshot countSnapshot = await query.count().get();

      final int? totalDocs = countSnapshot.count;
      totalPageRoute = (totalDocs! / pageSizeRoute).ceil();
      isRoutePaginationReady = true;

      print('Total Route Transfer docs: $totalDocs → Pages: $totalPageRoute');

      notifyListeners();
    } catch (e, stack) {
      print(' Error counting Route Transfer Reports: $e');
      print(stack);

      // Optional: fallback
      // totalPageRoute = 1;
      isRoutePaginationReady = true;
      notifyListeners();
    }
  }
  Future<void> calculateTotalPagesExecutiveReports() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
     String staffRegionId = prefs.getString('regionId').toString();
    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('REGION_ID', isEqualTo: staffRegionId)
          .where('TRANSFER_TO', isEqualTo: 'Sales Executive');

      AggregateQuerySnapshot countSnapshot = await query.count().get();

      final int? totalDocs = countSnapshot.count;
      totalPageExecutive = (totalDocs! / pageSizeExecutive).ceil();
      isExecutivePaginationReady = true;

      print('Total Executive Transfer docs: $totalDocs → Pages: $totalPageExecutive');

      notifyListeners();
    } catch (e, stack) {
      print('Error counting Executive Transfer Reports: $e');
      print(stack);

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
          String selectedExecutive = selectedExecutiveForCurrentReport!.toLowerCase();
          bool matches = executiveInRow.contains(selectedExecutive);
          return matches;
        }
        return false;
      }).toList();

    }
    if (fromDateExecutiveReport != null && toDateExecutiveReport != null) {

      final fromDate = DateTime(
          fromDateExecutiveReport!.year,
          fromDateExecutiveReport!.month,
          fromDateExecutiveReport!.day);

      final toDate = DateTime(
          toDateExecutiveReport!.year,
          toDateExecutiveReport!.month,
          toDateExecutiveReport!.day, 23, 59, 59);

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
    if (selectedSalesExecutiveProduct != null && selectedSalesExecutiveProduct!.isNotEmpty) {
      String productId = selectedSalesExecutiveProduct!;

      String? productName;
      for (var product in allProducts) {
        if (product.productId == productId) {
          productName = product.productName;
          break;
        }
      }

      if (productName != null) {
        bool isFiveGallonBottleProduct = productName.toLowerCase().contains("five gallon") ||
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
                    (productNameInRow.contains('gallon') || productNameInRow.contains('5'));
              } else if (isEmptyBottle) {
                return productNameInRow.contains('empty') &&
                    (productNameInRow.contains('gallon') || productNameInRow.contains('5'));
              }
            }
            return false;
          }).toList();
        } else {
          filteredRows = filteredRows.where((row) {
            if (row.length > 3) {
              String productNameInRow = row[3];
              return productNameInRow.toLowerCase() == productName!.toLowerCase();
            }
            return false;
          }).toList();
        }

      }
    }

    this.filteredExecutiveRows = filteredRows;
    notifyListeners();
  }
  Future<void> fetchSalesExecutives() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String staffRegionId = prefs.getString('regionId').toString();
      _isLoading = true;
      notifyListeners();

      salesExecutiveNames.clear();
      salesExecutiveIds.clear();

      var snapshot = await FirebaseFirestore.instance.collection(
          "STAFF_DETAILS")
          .where(
          "STAFF_REGION_ID", isEqualTo:staffRegionId)
          .get();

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
    }
  }
  Future<void> fetchAllStoreTransferReportByProduct(String productId, String productName) async {
    print('Fetching All Store Transfer Report for product: $productName (ID: $productId)');

    allStoreTransferList.clear();
    allRows.clear();

    await fetchAllStoreTransferReport(
      productId: productId,
      isNextPage: false,
      isJump: false,
    );
  }
  Future<void> routeWiseFilterStoreTrasnferData(String RoutID) async {
    print('Fetching Store Transfer Reports...');
    allStoreTransferList.clear();
    allRows.clear();

    SharedPreferences prefs = await SharedPreferences.getInstance();
     String staffRegionId = prefs.getString('regionId').toString();

    print(staffRegionId.toString()+' JKFERKFERF ');

    db.collection('STOCK_TRANSFER')
        .where('REGION_ID',isEqualTo: staffRegionId)
        .where('ROUTE_NUMBER',isEqualTo: RoutID)
        .orderBy('ADDED_DATE', descending: true)
        .limit(20)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

          String noOfItemsIn = '0';
          String noOfItemsOut = '0';

          final inventoryStatus = dataMap['INVENTORY_STATUS']?.toString().toUpperCase() ?? '';
          if (inventoryStatus == 'INVENTORY IN') {
            noOfItemsIn = dataMap['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0';
          } else if (inventoryStatus == 'OUT') {
            noOfItemsOut = dataMap['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0';
          }

          final int inCount = int.tryParse(noOfItemsIn) ?? 0;
          final int outCount = int.tryParse(noOfItemsOut) ?? 0;
          String balance ='0';
          if(inCount>0&&outCount>0){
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
                noOfItemsOut,'0'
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
            '0',            // item.balance,
          ]);
        }

        print(allRows.length.toString()+' MFKRFRKFMRKFRKN ');

        notifyListeners();
      } else {
        print('No store transfer records found.');
      }
    }).catchError((error) {
      print('Error fetching store transfers: $error');
    });
  }
  Future<void> getAllProductsForCurrentReport() async {
    try {
      allProducts.clear();
      var productData = await FirebaseFirestore.instance.collection("PRODUCTS")
          .get();

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();
          ProductClass product = ProductClass(
            productMap['PRODUCT_ID'] ?? '',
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
            {},
          );

          allProducts.add(product);
        }
      }
      notifyListeners();
    } catch (error) {
      print("Error fetching products: $error");
    }
  }


  /// fetch storeOperators........
  List<StaffDetailsClass> storeOperators = [];
  List<StaffDetailsClass> filteredOperators = [];
  Future<void> fetchStoreOperators() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffRegionId = prefs.getString('regionId');
      notifyListeners();

      final querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Store Operator')
          .where('STAFF_REGION_ID', isEqualTo: staffRegionId)
          .get();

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

        if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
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

  int get totalRoutes => routeListBm.length;
  bool isLoadingRoutes = false;

  int get closedRoutesCount {
    return routeListBm.where((route) => route.dailyClosing == "YES").length;
  }

  int get pendingRoutesCount {
    return routeListBm.where((route) => route.dailyClosing == "NO").length;
  }

  List<RouteClassBm> routeListBm = [];
  Future<void> fetchRoutesBm() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String regionID = prefs.getString('regionId').toString();
      isLoadingRoutes = true;
      notifyListeners();
      QuerySnapshot querySnapshot = await db
          .collection('ROUTES')
          .where("REGION_ID", isEqualTo: regionID)
          .get();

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
    }
  }
  TextEditingController searchControllerRoute = TextEditingController();

  List<RouteClassBm> filteredRoutes = [];

  void filterRoutes(String query) {
    if (query.isEmpty) {
      filteredRoutes = routeListBm;
    } else {
      filteredRoutes = routeListBm
          .where((route) =>
          route.routeNo.toString().toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void clearRouteSearch() {
    searchControllerRoute.clear();
    filteredRoutes = routeListBm;
    notifyListeners();
  }

  /// fetch shortage data

  List<Map<String, dynamic>> shortageItems = [];
  List<Map<String, dynamic>> excessItems = [];
  bool isLoadingExcessShortage = false;
  Future<void> getExcessShortageData(String routeId) async {
    try {
      print("route........$routeId");
      isLoadingExcessShortage = true;
      notifyListeners();

      shortageItems = [];
      excessItems = [];

      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay = startOfDay.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      final db = FirebaseFirestore.instance;
      final querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThanOrEqualTo: endOfDay)
          .where("ROUTE_ID", arrayContains: routeId)
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .get();

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final type = data['TYPE'] ?? "Excess";
        final products = List<Map<String, dynamic>>.from(data['OTHER_PRODUCTS'] ?? []);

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
    }
  }



    /// fetch head cashier...........

    List<StaffDetailsClass> headCashierList = [];
    String searchText = '';
    bool isLoadingHead = false;
    Future<void> fetchHeadCashiers() async {
    print("Fetching head cashiers...");
    try {
      isLoadingHead = true;
      notifyListeners();

      headCashierList.clear();

      final QuerySnapshot staffSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Head Cashier")
          .get();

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

        if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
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
          staffRoute = (data['STAFF_ROUTE'] as List)
              .map((e) => e.toString())
              .toList();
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
    }
  }


    /// fetch closed amount....
  List<HeadCashierData> cashierDataList = [];
  double totalCashAmount = 0.0;
  Future<void> fetchSettlementForCashier() async {
    try {
      DateTime now = DateTime.now();
      DateTime firstDate = DateTime(now.year, now.month, now.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      final QuerySnapshot cashierSettlementDocs = await FirebaseFirestore.instance
          .collection('CASHIER_SETTLEMENT')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      double totalCashForCashier = 0.0;
      List<Map<String, dynamic>> transactions = [];

      for (var doc in cashierSettlementDocs.docs) {
        Map<String, dynamic> settlementData = doc.data() as Map<String, dynamic>;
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

        print("🧾 Doc ${settlementData['DOC_ID'] ?? 'unknown'}: CASH_RECEIVED = $cashReceived");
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

  Future<void> fetchAllCashiers(String regionId,) async {
    try {
      isLoadingCashiers = true;
      notifyListeners();

      cashierList.clear();

      print("🔍 Fetching all cashiers...");

      final QuerySnapshot cashierSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Cashier")
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();

      print("✅ Found ${cashierSnapshot.docs.length} cashiers");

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
          staffRoute = (data['STAFF_ROUTE'] as List)
              .map((e) => e.toString())
              .toList();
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
    }
  }

  void setSelectedCashier(String cashierName, String cashierId,DateTime startDate, DateTime endDate) {
    selectedCashierName = cashierName;
    selectedCashierId = cashierId;
    selectedCashier = cashierList.firstWhere(
          (cashier) => cashier.staffId == cashierId,
      orElse: () => cashierList.first,
    );

    print("Selected Cashier: $cashierName (ID: $cashierId)");
    fetchCashierSettlementData(cashierId,startDate,endDate);
    notifyListeners();
  }
  void clearSelectedCashier() {
    selectedCashierName = null;
    selectedCashierId = null;
    selectedCashier = null;
    notifyListeners();
  }


  /// get cashier settlement data .................
  bool isFetchingSalesReport = false;
  double totalSalesAmount = 0;
  double totalSalesByCardAmount = 0;
  int totalCountByCard = 0;
  double totalSalesByCashAmount = 0;
  int totalSalesByCashAmountCount = 0;
  double totalCouponBookSaleAmount = 0;
  int totalCouponBookSaleCount = 0;
  double totalSalesByCorporateCustomers = 0;
  int totalSalesByCorporateCustomersCount = 0;
  double totalPenalty = 0;
  int totalPenaltyCount = 0;
  double totalSaleCreditAmount = 0;
  int totalSaleCreditCount = 0;
  int totalSalesCouponCount = 0;
  double totalSalesCouponAmount = 0;
  List<double> cashierSalesReportAmountList = [];
  List<int> cashierSalesReportCountList = [];
  double depositReturnedAmount=0;
  double shortageAmount=0;
  int shortageCount=0;
  int excessCount=0;
  double excessAmount=0;
  double totalCreditCustomerAmount = 0;
  int totalCreditCustomerCount = 0;
  double depositReturnedAmountNew = 0.0;
  int depositReturnedCount = 0;
  Future<void> fetchCashierSettlementData(String cashierId, DateTime startDate, DateTime endDate)
  async {
    print("fetchSeOrRouteSalesReport called with cash id: $cashierId, startDate: $startDate, endDate: $endDate,");
    if (isFetchingSalesReport) {
      return;
    }
    try {

      cashierSalesReportAmountList.clear();
      cashierSalesReportCountList.clear();
      isFetchingSalesReport = true;
      depositReturnedAmount=0;
      totalSalesAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;
      totalSaleCreditAmount = 0;
      totalSaleCreditCount = 0;
      totalSalesCouponAmount = 0;
      totalSalesCouponCount = 0;
      shortageAmount=0;
      shortageCount=0;
      excessCount=0;
      excessAmount=0;
      totalCreditCustomerAmount = 0;
      totalCreditCustomerCount = 0;
      depositReturnedCount = 0;

      final results = await Future.wait([
        // Total Sales Amount
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('TOTAL_SALES_AMOUNT'))
            .get(),
        // Card Payments Amount
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("PAYMENT_TYPE", arrayContains: "CARD")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('CARD'))
            .get(),
        // Card Payments Count
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("CARD", isGreaterThan: 0)
            .count()
            .get(),

        // Corporate Customer Amount
        db.collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),

        // Corporate Customer Count
        db.collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
        // .where("PAYMENT_TYPE", arrayContains: "CASH")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('CASH'))
            .get(),
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),


        // Credit Payments Amount
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("PAYMENT_TYPE", arrayContains: "CREDIT")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('CREDIT'))
            .get(),
        // Credit Payments Count
        db.collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("CREDIT", isGreaterThan: 0)
            .count()
            .get(),

        // lost.....
        db.collection("SERVICE_AGREEMENTS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),
        db.collection("SERVICE_AGREEMENTS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .count()
            .get(),

        db.collection("SERVICE_AGREEMENTS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
            .where("RETURN_AMOUNT", isLessThan: 0)
            .aggregate(sum('RETURN_AMOUNT'))
            .get(),
        /// coupon book sale

        db.collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('COUPON'))
            .get(),
        // Credit Payments Count
        db.collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("COUPON", isGreaterThan: 0)
            .count()
            .get(),

        db.collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('CREDIT'))
            .get(),

        db.collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .count()
            .get(),


        db.collection("SERVICE_AGREEMENTS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
            .where("RETURN_AMOUNT", isLessThan: 0)
            .count()
            .get(),


      ]);

      QuerySnapshot<Map<String, dynamic>> shortageSnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("TYPE", isEqualTo: "Shortage")
          .where("APPROVAL_STATUS", isEqualTo:"PENDING")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      for (var doc in shortageSnapshot.docs) {
        final data = doc.data();
        List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];

        for (var product in otherProducts) {
          int qty = product["quantity"] ?? 0;
          double price = (product["PRICE"] ?? 0.0).toDouble();
          shortageAmount += price * qty;
          shortageCount += qty;
        }
      }


      QuerySnapshot<Map<String, dynamic>> excessSnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("TYPE", isEqualTo: "Excess")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();
      print("Total excess documents: ${excessSnapshot.docs.length}");
      for (var doc in excessSnapshot.docs) {
        final data = doc.data();
        print("=== Document ${doc.id} ===");
        print("Full document: $data");

        List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];

        for (var product in otherProducts) {
          int qty = product["quantity"] ?? 0;
          double price = (product["PRICE"] ?? 0.0).toDouble();
          excessAmount += price * qty;
          excessCount += qty;
        }
      }

      totalSalesAmount = results[0].getSum('TOTAL_SALES_AMOUNT') ?? 0;
      totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
      totalSalesByCorporateCustomersCount = results[4].count ?? 0;
      totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
      totalSalesByCashAmountCount = results[6].count ?? 0;
      totalSaleCreditAmount = results[7].getSum('CREDIT') ?? 0;
      totalSaleCreditCount = results[8].count ?? 0;
      totalPenalty = results[9].getSum('TOTAL_PRICE') ?? 0;
      totalPenaltyCount = results[10].count ?? 0;
      depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
      totalSalesCouponAmount = results[12].getSum('COUPON') ?? 0;
      totalSalesCouponCount = results[13].count ?? 0;
      totalCreditCustomerAmount = results[14].getSum('CREDIT') ?? 0;
      totalCreditCustomerCount = results[15].count ?? 0;
      depositReturnedCount  = results[16].count ?? 0;

      // shortageAmount = results[15].getSum('PRICE') ?? 0;
      // shortageCount  = results[16].count ?? 0;
      // excessAmount   = results[17].getSum('PRICE') ?? 0;
      // excessCount    = results[18].count ?? 0;


      print("totalcreditCount  $totalSaleCreditCount");
      print("totalcreditAmount  $totalSaleCreditAmount");
      print("excessAmount  $excessAmount");


      notifyListeners();
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      isFetchingSalesReport = false;
    }
  }


  /// date filtter ....

    DateTime? _selectedBMDate;
  String displayBMDate = "Today";
  DateTime? selectedDateForBM;

  Future<void> selectDateForBranchManager(BuildContext context) async {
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
        DateTime endDate = DateTime(picked.year, picked.month, picked.day, 23, 59, 59, 999);

        await fetchCashierSettlementData(selectedCashierId!, startDate, endDate);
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


  /// pdf and excell downlode ...............

  Future<void> downloadSettlementExcel(BuildContext context) async {
    // Validation - Only check cashier
    if (selectedCashierId == null) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("Please select a Cashier"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              )
            ],
          );
        },
      );
      return;
    }

    final excel = Excel.createExcel();
    final sheet = excel['Settlement Report'];

    // Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
    'Cashier Settlement Report';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).cellStyle =
        CellStyle(bold: true, fontSize: 16);

    // Date Info
    final dateValue = (displayBMDate == null || displayBMDate == "Today")
        ? DateFormat('dd-MM-yyyy').format(DateTime.now())
        : displayBMDate;

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1)).value =
    'Date: $dateValue';

    // Cashier Info (Staff info removed)
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 2)).value =
    'Cashier Name: ${selectedCashierName ?? ""}';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 3)).value =
    'Cashier ID: ${selectedCashier?.staffEmployeeId ?? ""}';

    // Summary Section
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 5)).value = 'SUMMARY';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 5)).cellStyle =
        CellStyle(bold: true, fontSize: 14);

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 6)).value =
    'Total Sales Amount';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 6)).value =
    '${NumberFormat("#,##0.00").format(totalSalesAmount ?? 0)} AED';

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 7)).value =
    'Total Cash Received';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 7)).value =
    '${NumberFormat("#,##0.00").format(totalSalesByCashAmount ?? 0)} AED';

    double pendingAmount = (totalSalesAmount ?? 0) - (totalSalesByCashAmount ?? 0);
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 8)).value =
    'Pending Amount';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 8)).value =
    '${NumberFormat("#,##0.00").format(pendingAmount)} AED';

    // Detailed Breakdown Section
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 10)).value =
    'DETAILED BREAKDOWN';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 10)).cellStyle =
        CellStyle(bold: true, fontSize: 14);

    // Headers
    final headers = ['Payment Type', 'Count', 'Amount (AED)'];
    for (var i = 0; i < headers.length; i++) {
      final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 11));
      cell.value = headers[i];
      cell.cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    // Data rows
    int row = 12;

    // Sales By Cash
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    'Sales By Cash';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
        totalSalesByCashAmountCount ?? 0;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    '${NumberFormat("#,##0.00").format(totalSalesByCashAmount ?? 0)}';
    row++;

    // Sales By Credit
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    'Sales By Credit';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
        totalSaleCreditCount ?? 0;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    '${NumberFormat("#,##0.00").format(totalSaleCreditAmount ?? 0)}';
    row++;

    // Sales By Coupon
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    'Sales By Coupon';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
        totalSalesCouponCount ?? 0;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    '${NumberFormat("#,##0.00").format(totalSalesCouponAmount ?? 0)}';
    row++;

    // Sales By Card
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    'Sales By Card';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
        totalCountByCard ?? 0;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    '${NumberFormat("#,##0.00").format(totalSalesByCardAmount ?? 0)}';
    row++;

    // Bottle Loss
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    'Bottle Loss';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
        totalPenaltyCount ?? 0;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    '${NumberFormat("#,##0.00").format(totalPenalty ?? 0)}';
    row++;

    // Corporate Customers
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    'Corporate Customers';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
        totalSalesByCorporateCustomersCount ?? 0;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    '${NumberFormat("#,##0.00").format(totalSalesByCorporateCustomers ?? 0)}';
    row++;

    // Shortage
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    'Shortage';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
        shortageCount ?? 0;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    '${NumberFormat("#,##0.00").format(shortageAmount ?? 0)}';
    row++;

    // Excess
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    'Excess';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
        excessCount ?? 0;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    '${NumberFormat("#,##0.00").format(excessAmount ?? 0)}';
    row++;

    // Credit Customers
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    'Credit Customers';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
        totalCreditCustomerCount ?? 0;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    '${NumberFormat("#,##0.00").format(totalCreditCustomerAmount ?? 0)}';
    row++;

    // Deposit Returned
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    'Deposit Returned';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
        depositReturnedCount ?? 0;
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    '${NumberFormat("#,##0.00").format(depositReturnedAmount ?? 0)}';
    row++;

    // Auto column width
    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      if (bytes != null) {
        final blob = html.Blob(
            [bytes],
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download",
              "cashier_settlement_${selectedCashierName}_${DateFormat('dd_MM_yyyy').format(_selectedBMDate ?? DateTime.now())}.xlsx")
          ..style.display = 'none';
        html.document.body?.children.add(anchor);
        anchor.click();
        html.document.body?.children.remove(anchor);
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error downloading Excel: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating Excel file: $e"),
          duration: Duration(seconds: 3),
        ),
      );
    }
  }
  Future<void> downloadSettlementPDF(BuildContext context) async {
    if (selectedCashierId == null) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("Please select a Cashier"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              )
            ],
          );
        },
      );
      return;
    }

    final pdf = pw.Document();
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            // Title
            pw.Header(
              level: 0,
              child: pw.Text(
                'Cashier Settlement Report',
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),

            // Date Info
            pw.Text(
                'Date: ${displayBMDate == "Today" || displayBMDate == null
                    ? DateFormat('dd-MM-yyyy').format(DateTime.now())
                    : displayBMDate}'
            ),

            // Cashier Info (Staff info removed)
            pw.Text('Cashier Name: ${selectedCashierName ?? ""}'),
            pw.Text('Cashier ID: ${selectedCashier?.staffEmployeeId ?? ""}'),

            // Summary Section
            pw.SizedBox(height: 20),
            pw.Text(
              'SUMMARY',
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),

            // Summary Table
            pw.Table(
              border: pw.TableBorder.all(),
              columnWidths: {
                0: pw.FlexColumnWidth(3),
                1: pw.FlexColumnWidth(2),
              },
              children: [
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Total Sales Amount'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesAmount ?? 0)} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Total Cash Received'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesByCashAmount ?? 0)} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Pending Amount'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format((totalSalesAmount ?? 0) - (totalSalesByCashAmount ?? 0))} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Detailed Breakdown Section
            pw.SizedBox(height: 20),
            pw.Text(
              'DETAILED BREAKDOWN',
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),

            // Breakdown Table
            pw.Table(
              border: pw.TableBorder.all(),
              columnWidths: {
                0: pw.FlexColumnWidth(4),
                1: pw.FlexColumnWidth(1),
                2: pw.FlexColumnWidth(2),
              },
              children: [
                // Header
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColors.grey300),
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Payment Type',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Count',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Amount (AED)',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Cash
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Cash'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalSalesByCashAmountCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesByCashAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Credit
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Credit'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalSaleCreditCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSaleCreditAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Coupon
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Coupon'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalSalesCouponCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesCouponAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Card
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Card'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalCountByCard ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesByCardAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Bottle Loss
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Bottle Loss'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalPenaltyCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalPenalty ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Corporate Customers
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Corporate Customers'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalSalesByCorporateCustomersCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesByCorporateCustomers ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Shortage
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Shortage'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${shortageCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(shortageAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Excess
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Excess'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${excessCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(excessAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Credit Customers
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Credit Customers'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalCreditCustomerCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalCreditCustomerAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Deposit Returned
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Deposit Returned'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${depositReturnedCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(depositReturnedAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ];
        },
      ),
    );

    try {
      final bytes = await pdf.save();
      final blob = html.Blob([bytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);

      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download",
            "cashier_settlement_${selectedCashierName}_${DateFormat('dd_MM_yyyy').format(_selectedBMDate ?? DateTime.now())}.pdf")
        ..style.display = 'none';

      html.document.body?.children.add(anchor);
      anchor.click();
      html.document.body?.children.remove(anchor);
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print('Error generating PDF: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating PDF: $e"),
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  /// fetch route pending completed ...

  int totalRouteCount = 0;
  int completedCount = 0;
  int pendingCount = 0;
  int _completedSettlementCount = 0;
  int _pendingSettlementCount = 0;
  int get completedSettlementCount => _completedSettlementCount;
  int get pendingSettlementCount => _pendingSettlementCount;
  int settlementCount=0;
  double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is int) return value.toDouble();
    if (value is double) return value;
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }
  Future fetchHeadCashierRoutesByRegion(String regionId) async {
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo:regionId)
          .get();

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


      print("Total: $totalRouteCount | Completed: $completedCount | Pending: $pendingCount");

      selectedActivityRoute.value = null;
      notifyListeners();
    } catch (e) {
      // print("Error fetching route details for region $region.toString(): $e");
    }
  }
  Future<void> fetchSettlementCountForDate(DateTime startDate, DateTime endDate,String regionId)
  async {
    try {
      final result = await fetchSettlementCountsByRegionAndDate(
        startDate: startDate,
        endDate: endDate,
        regionId: regionId,
      );

      _completedSettlementCount = result['settlementCount']!;
      _pendingSettlementCount = result['pendingSettlementCount']!;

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
  Future<Map<String, int>> fetchSettlementCountsByRegionAndDate({required DateTime startDate, required DateTime endDate, required String regionId,})
  async {

    if (regionId == null || regionId.isEmpty) {
      return {'settlementCount': 0, 'pendingSettlementCount': 0};
    }

    try {
      final querySnapshot = await db
          .collection("CASHIER_SETTLEMENT")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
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


}