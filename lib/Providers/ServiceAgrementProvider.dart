import 'dart:async';

import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;

import '../Modules/Admin(web)/models/adminModels.dart';
import '../Modules/Customer Care (Web)/Controllers/activityLogsProvider.dart';

import '../Modules/Customer Care (Web)/Controllers/backup.dart';
import '../Modules/Customer Care (Web)/Controllers/home_screen_provider.dart';
import '../Modules/Customer Care (Web)/modalClass/modals.dart';

class ServiceAgreementProvider with ChangeNotifier {
  ServiceAgreementProvider() {
    getRegionsForAdmin();

    _generateDateRangesForCurrentMonth();
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;

  // Filter variables - defaults to today
  static DateTime get todayStart {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day, 0, 0, 0);
  }
  static DateTime get todayEnd {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
  }

  DateTime? fromDate = todayStart;
  DateTime? toDate = todayEnd;
  String? selectedWeek;
  String? selectedActivityMonth;

  void setDefaultTodayDate() {
    fromDate = todayStart;
    toDate = todayEnd;
    notifyListeners();
  }

  // Date range for week/month filters
  DateTime? weekStart;
  DateTime? weekEnd;
  DateTime? monthStart;
  DateTime? monthEnd;

  String? selectedMonth;
  String? selectedRegion;
  String? selectedRoute;
  // int activityPageSize = 6;

  int pendingTaskPageSize = 50;

  DocumentSnapshot? pendingTaskLastDocument;
  List<List<DocumentSnapshot>> pendingTaskPages = [];
  int pendingTaskCurrentPageIndex = -1;
  bool isLoadingFetchpendingTask = false;
  int pendingTaskDocCount = 0;
  List<ServiceAgreementModel> pendingTaskList = [];
  List<ServiceAgreementModel> filterpendingTaskList = [];

  List<ServiceAgreementModel> filterActivityList = [];

  TextEditingController activitySearchController = TextEditingController();
  TextEditingController pendingSearchController = TextEditingController();

  List<RegionModel> activityRegionList = [];
  List<String> routeList = [];
  ValueNotifier<String?> selectedActivityRegion = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityRoute = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedPendingTaskRegion =
      ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedPendingTaskRoute =
      ValueNotifier<String?>(null);

  ValueNotifier<String?> selectedActivityComplaint =
      ValueNotifier<String?>(null);

  String? selectedActivityRegionn;
  String? selectedActivityRoutee;
  String? selectedActivityComplaintt;

  final Map<String, bool> _downloadStatus = {};

  bool isDownloading(String id) => _downloadStatus[id] ?? false;

  void setDownloading(String id, bool value) {
    _downloadStatus[id] = value;
    notifyListeners();
  }

  void fetchActivityRegions() {
    db.collection("REGIONS").get().then((snapshot) {
      if (snapshot.docs.isNotEmpty) {
        regionModelList.clear();
        for (var doc in snapshot.docs) {
          Map<String, dynamic> regionData = doc.data();
          regionModelList.add(
            RegionModel(
                doc.id, regionData["REGION_NAME"]?.toString() ?? "", false),
          );
          // print("activity region: ${regionData}");
        }
      }
      notifyListeners();
    });
  }

  ValueNotifier<String?> SelectedNewStatus =
      ValueNotifier<String?>("Select Status");

  void setFromDate(DateTime? date) {
    fromDate = date;
    notifyListeners();
  }

  void setToDate(DateTime date) {
    if (fromDate != null && date.isBefore(fromDate!)) {
      // Optionally show an error message or ignore the date
      return;
    }
    toDate = date;
    notifyListeners(); // Assuming you're using Provider
  }

  int currentPage = 1;
  int totalPages = 10;

  void previousPage() {
    if (currentPage > 1) {
      currentPage--;
      notifyListeners();
    }
  }

  void nextPage() {
    if (currentPage < totalPages) {
      currentPage++;
      notifyListeners();
    }
  }

  // Firestore instance
  void setActivityAllDate(dynamic args) {
    fromDate = args.value.startDate;

    if (args.value.endDate == null) {
      // If only one date is selected, make toDate the end of that same day
      toDate = DateTime(
        args.value.startDate.year,
        args.value.startDate.month,
        args.value.startDate.day,
        23,
        59,
        59,
        999,
      );
    } else {
      // If a range is selected, take the endDate but also push it to the end of the day
      toDate = DateTime(
        args.value.endDate.year,
        args.value.endDate.month,
        args.value.endDate.day,
        23,
        59,
        59,
        999,
      );
    }

    notifyListeners();
  }

  // void setActivityAllDate(dynamic args) {
  //
  //   fromDate = args.value.startDate;
  //   if(args.value.endDate == null)
  //     {
  //       toDate = args.value.startDate;
  //     }
  //   else{
  //     toDate = args.value.endDate;
  //   }
  //
  //   notifyListeners();
  // }
  void setActivityAllDateClear() {
    fromDate = todayStart;
    toDate = todayEnd;
    selectedWeek = "Select Week";
    selectedMonth = "Select Month";
    pendingSearchController.clear();
    notifyListeners();
  }

  Future<void> fetchNextActivity(String callType) async {
    print("Next activity fetch started");
    print("pendingTaskDocCount: $pendingTaskDocCount");
    print("pendingTaskPageSize: $pendingTaskPageSize");

    int totalPages = (pendingTaskDocCount / pendingTaskPageSize).ceil();
    print(
        "Total pages: $totalPages, Current page: $pendingTaskCurrentPageIndex");
    if (pendingTaskCurrentPageIndex >= totalPages) {
      print("Reached end of pages");
      return;
    }

    isLoadingFetchpendingTask = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      String userID = prefs.getString('id') ?? 'Unknown';
      print("User ID: $userID");

      dynamic query;
      if (callType != 'ALL') {
        query = db
            .collection("SERVICE_AGREEMENTS")
            .where("AGREEMENT_TYPE", isEqualTo: callType);
      } else {
        query = db.collection("SERVICE_AGREEMENTS");
      }
      // .where("SPECIFIED_ASSIGNED_ID", isEqualTo: userID);

      if (pendingSearchController.text.isNotEmpty) {
        query = query.where("SEARCHABLE_FIELD",
            arrayContainsAny: [pendingSearchController.text.toLowerCase()]);
        print("Applied search filter: ${pendingSearchController.text}");
      }

      if (fromDate != null) {
        query = query.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
        print("Applied fromDate filter: $fromDate");
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59, 999);
        query = query.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
        print("Applied toDate filter: $endOfDay");
      }

      if (selectedPendingTaskRegion.value != null &&
          selectedPendingTaskRegion.value!.isNotEmpty &&
          selectedPendingTaskRegion.value != "Select Region") {
        query =
            query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
        print("Applied region filter: ${selectedPendingTaskRegion.value}");
      }

      if (selectedPendingTaskRoute.value != null &&
          selectedPendingTaskRoute.value!.isNotEmpty &&
          selectedPendingTaskRoute.value != "Select Route") {
        query = query.where("ROUTE_NUMBER", isEqualTo: selectedPendingTaskRoute.value);
        print("Applied route filter: ${selectedPendingTaskRoute.value}");
      }

      query = query
          .orderBy("ADDED_BY_DATE", descending: true)
          .startAfterDocument(pendingTaskLastDocument!)
          .limit(pendingTaskPageSize);

      final value = await query.get();
      List<QueryDocumentSnapshot> matchedDocs = value.docs;
      print("Fetched ${matchedDocs.length} documents");

      if (matchedDocs.isNotEmpty) {
        pendingTaskPages.add(matchedDocs);
        pendingTaskLastDocument = matchedDocs.last;
        pendingTaskCurrentPageIndex++;
        processFetchedActivities(matchedDocs);
        print(
            "Fetched ${matchedDocs.length} documents for page $pendingTaskCurrentPageIndex");
      } else {
        print("No more documents to load");
      }
    } catch (error) {
      print("Failed to fetch next activity: $error");
    } finally {
      isLoadingFetchpendingTask = false;
      notifyListeners();
    }
  }

  Future<void> selectCusFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: fromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setFromDate(picked);
    }
  }

  // Future<void> selectCusToDate(BuildContext context) async {
  //   final DateTime? picked = await showDatePicker(
  //     context: context,
  //     initialDate: toDate ?? DateTime.now(),
  //     firstDate: DateTime(2000),
  //     lastDate: DateTime.now(),
  //   );
  //   if (picked != null) {
  //     setToDate(picked);
  //   }
  // }
  Future<void> selectCusToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: toDate ?? DateTime.now(),
      firstDate: fromDate ?? DateTime(2000), // Use fromDate as the minimum date
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setToDate(picked);
    }
  }

  void selectCusWeekDate(String option) {
    print(option);
    selectedWeek = option;
    if (selectedWeek != "Select Week") {
      List<String> dates = selectedWeek!.split(" To ");
      DateFormat dateFormat = DateFormat("dd-MM-yyyy");
      fromDate = dateFormat.parse(dates[0]);
      DateTime parsedEndDate = dateFormat.parse(dates[1]);
      toDate = DateTime(
        parsedEndDate.year,
        parsedEndDate.month,
        parsedEndDate.day,
        23,
        59,
        59,
      );
    } else {
      fromDate = todayStart;
      toDate = todayEnd;
    }
    print(fromDate);
    print(toDate);
    print("wifhwfweuwe");
    notifyListeners();
    // fetchInitialCustomerReports();
  }

  List<String> dateRanges = [];
  String? _selectedDateRange;

  void weekClear() {
    // selectedMonth = "Select Month";

    notifyListeners();
  }

  List<String> _dateRanges = ["Select Week"];
  List<String> get dateRangesdd => _dateRanges;
  void updateWeeksForMonth(String? month) {
    print("monthhhhhhhhhhhhhhhhhhh $month");
    if (month == null || month == "Select Month") {
      _dateRanges = ["Select Week"];
      selectedWeek = "Select Week";
    } else {
      // Get the month index and year
      int monthIndex = _getMonthIndex(month);
      int year =
          DateTime.now().year; // Use current year or allow user to select year
      DateTime firstDayOfMonth = DateTime(year, monthIndex, 1);
      DateTime lastDayOfMonth = DateTime(year, monthIndex + 1, 0);

      // Initialize date ranges list
      _dateRanges = ["Select Week"];
      DateFormat dateFormat = DateFormat("dd-MM-yyyy");

      // Calculate weeks
      DateTime currentWeekStart = firstDayOfMonth;
      while (currentWeekStart.isBefore(lastDayOfMonth) ||
          currentWeekStart.isAtSameMomentAs(lastDayOfMonth)) {
        // Calculate the end of the week (6 days after the start, or last day of the month)
        DateTime weekEnd = currentWeekStart.add(Duration(days: 6));
        if (weekEnd.isAfter(lastDayOfMonth)) {
          weekEnd = lastDayOfMonth;
        }

        // Format the date range
        String weekRange =
            "${dateFormat.format(currentWeekStart)} To ${dateFormat.format(weekEnd)}";
        _dateRanges.add(weekRange);

        // Move to the next week
        currentWeekStart = weekEnd.add(Duration(days: 1));
      }

      print("kjhgfgffkkddddddddddddddd $_dateRanges");
      print("kjhgfgffkkdddddddddddddddwwwwwww $dateRangesdd");
      selectedWeek = "Select Week"; // Reset week selection when month changes
    }
    notifyListeners();
  }

  void monthClear() {
    selectedWeek = "Select Week";

    notifyListeners();
  }

  // void selectMonth(String month) {
  //   selectedMonth = month;
  //   if (selectedMonth == "Select Month") {
  //     fromDate = null;
  //     toDate = null;
  //   } else {
  //     int monthIndex = _getMonthIndex(month);
  //     fromDate = DateTime(DateTime
  //         .now()
  //         .year, monthIndex, 1);
  //     toDate = DateTime(DateTime
  //         .now()
  //         .year, monthIndex + 1, 0);
  //   }
  //
  //
  //   notifyListeners();
  // }

  void selectMonth(String month) {
    print("kkkkkkkkkkkkkjjghghgg $month");
    selectedMonth = month;

    if (selectedMonth == "Select Month") {
      fromDate = todayStart;
      toDate = todayEnd;
    } else {
      int monthIndex = _getMonthIndex(month); // 1 = Jan, 12 = Dec
      DateTime now = DateTime.now();
      int currentYear = now.year;

      // Case 1: if selected month is upcoming → shift to previous year
      if (monthIndex > now.month) {
        currentYear = currentYear - 1;
      }

      // Case 2: assign fromDate
      fromDate = DateTime(currentYear, monthIndex, 1);

      // Case 3: if current month → limit to today
      if (monthIndex == now.month && currentYear == now.year) {
        toDate = now; // up to today only
      } else {
        // last day of selected month
        toDate = DateTime(currentYear, monthIndex + 1, 0);
      }
    }

    notifyListeners();
  }

  int _getMonthIndex(String month) {
    List<String> months = [
      // "Select Month",
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months.indexOf(month) + 1;
  }

  List<RegionModel> regionModelList = [];

  Future<void> getRegionsForAdmin() async {
    db
        .collection("REGIONS")
        .orderBy("ADDED_BY_DATE", descending: true)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        regionModelList.clear();
        for (var element in value.docs) {
          Map<String, dynamic> reg = element.data();
          regionModelList.add(RegionModel(
              element.id, reg["REGION_NAME"]?.toString() ?? "", false));
        }
      }
    });
  }

  /// Fetch routes based on the selected region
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
      selectedPendingTaskRoute.value = null;
      notifyListeners(); // Update the UI
    } catch (e) {
      print("Error fetching routes for region $regionName: $e");
    }
  }

   fetchInitalPendingTasks(
      String type, String fromwhere, BuildContext context) async {
    // Set some initial filter values

    // Apply the filter and fetch data
   await applyInitialPendingFilter(type, fromwhere, context);
  }

  // Future<void> applyInitialPendingFilter(String callType) async {
  //   print("callType: $callType");
  //   print("fromDate: $fromDate");
  //   print("toDate: $toDate");
  //   print("selectedRegion: $selectedRegion");
  //   print("selectedRoute: $selectedRoute");
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   String userID = prefs.getString('id') ?? 'Unknown';
  //
  //   print("Applying initial pending filter for call type: $callType");
  //   isLoadingFetchpendingTask = true;
  //   notifyListeners();
  //
  //   try {
  //     // Base query for the collection
  //     var collectionRef = db.collection("CUSTOMER_CARE_PENDING_TASKS")
  //         .where("CALL_TYPE", isEqualTo: callType);
  //     // Extra filter if it's a callback
  //     if (callType == "CALL_BACK") {
  //       collectionRef = collectionRef.where("SPECIFIED_ASSIGNED_ID", isEqualTo: userID);
  //     }
  //
  //     // Apply search filter (NAME, CUSTOMER_ID, PHONE)
  //     if (pendingSearchController.text.isNotEmpty) {
  //       collectionRef = collectionRef.where("SEARCHABLE_FIELD", arrayContainsAny: [
  //         pendingSearchController.text
  //       ]);
  //     }
  //
  //     // Apply date range filters if they exist
  //     if (fromDate != null) {
  //       collectionRef = collectionRef.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
  //     }
  //     if (toDate != null) {
  //       // Ensure toDate includes the full day by setting it to 23:59:59
  //       DateTime endOfDay = DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
  //       collectionRef = collectionRef.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
  //     }
  //
  //     // Apply region filter if set
  //     if (selectedPendingTaskRegion.value != null && selectedPendingTaskRegion.value!.isNotEmpty && selectedPendingTaskRegion.value != "Select Region") {
  //       collectionRef = collectionRef.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
  //     }
  //
  //     // Apply route filter if set
  //     if (selectedPendingTaskRoute.value != null && selectedPendingTaskRoute.value!.isNotEmpty && selectedPendingTaskRoute.value != "Select Route") {
  //       collectionRef = collectionRef.where("ROUTE", isEqualTo: selectedPendingTaskRoute.value);
  //     }
  //
  //     // Final query with ordering and pagination
  //     var query = collectionRef
  //         .orderBy("CREATED_AT", descending: true)
  //         .limit(pendingTaskPageSize);
  //
  //     // Get the total count of documents matching the filter
  //     final countQuery = collectionRef.count();
  //     final snapshot = await countQuery.get();
  //     pendingTaskDocCount = snapshot.count!;
  //     print("Total documents found with filters: $pendingTaskDocCount");
  //     notifyListeners();
  //
  //     // Execute the query
  //     final value1 = await query.get();
  //     if (value1.docs.isNotEmpty) {
  //       print("Fetched ${value1.docs.length} documents with applied filters");
  //       pendingTaskPages.clear();
  //       pendingTaskList.clear();
  //       filterpendingTaskList.clear();
  //       pendingTaskPages = [value1.docs];
  //       pendingTaskCurrentPageIndex = 1;
  //       pendingTaskLastDocument = value1.docs.last;
  //       processFetchedActivities(value1.docs);
  //     } else {
  //       pendingTaskList.clear();
  //       filterpendingTaskList.clear();
  //       print("No documents found with the applied filters for CALL_TYPE: $callType");
  //     }
  //   } catch (e) {
  //     print("Unable to fetch the activities with filters: $e");
  //   } finally {
  //     isLoadingFetchpendingTask = false;
  //     notifyListeners();
  //   }
  // }

  int totalAgreementsCount = 0;
  bool isAgreementFilterBool = false;

  Future<void> fetchCountOfTotalAgreements(String callType, String fromWhere, BuildContext context) async {
    if (isLoadingFetchpendingTask) {
      print("Already loading, skipping count fetch for $callType");
      return;
    }

    print("Fetching count of total agreements for call type: $callType");
    totalAgreementsCount = 0;
    
    // Clear cache when fetching new count as filters might have changed
    pendingTaskPages.clear();
    pendingTaskCurrentPageIndex = -1;

    // var query = db
    //     .collection("SERVICE_AGREEMENTS")
    //     .where("AGREEMENT_TYPE", isEqualTo: callType);
    //
    // if (fromDate != null) {
    //   query = query.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
    //   isAgreementFilterBool = true;
    //   print("Applied fromDate filter............: $fromDate");
    // }
    // if (toDate != null) {
    //   DateTime endOfDay =
    //       DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
    //   query = query.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
    //   isAgreementFilterBool = true;
    //   print("Applied toDate filter...........: $endOfDay");
    // }
    //
    // final countQuery1 = query.count();
    // final countSnapshot1 = await countQuery1.get();
    // print("countSnapshot1.count ${countSnapshot1.count}");
    //
    // if (selectedPendingTaskRegion.value != null &&
    //     selectedPendingTaskRegion.value!.isNotEmpty &&
    //     selectedPendingTaskRegion.value != "Select Region") {
    //   query = query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
    //   isAgreementFilterBool = true;
    //   print("Applied region filter: ${selectedPendingTaskRegion.value}");
    // }
    //
    // if (selectedPendingTaskRoute.value != null &&
    //     selectedPendingTaskRoute.value!.isNotEmpty &&
    //     selectedPendingTaskRoute.value != "Select Route") {
    //   query = query.where("ROUTE_NUMBER",
    //       isEqualTo: selectedPendingTaskRoute.value);
    //   isAgreementFilterBool = true;
    //   print("Applied route filter: ${selectedPendingTaskRoute.value}");
    // }
    ///
    dynamic query;
    if(callType !='ALL') {
      query = db
          .collection("SERVICE_AGREEMENTS")
          .where("AGREEMENT_TYPE", isEqualTo: callType);
    }
    else{
      query = db.collection("SERVICE_AGREEMENTS");
    }
    // .where("SPECIFIED_ASSIGNED_ID", isEqualTo: userID);
    // print("Initial query with SPECIFIED_ASSIGNED_ID: $userID");

    // query.get().then((value) {
    //   print("Fetched ${value.docs.length} documents with applied filters callType $callType");
    // });

    if (fromWhere != "home") {
      final activityLogsPro =
      Provider.of<ActivityLogsProvider>(context, listen: false);

      print("heree" + activityLogsPro.selectedCustomerID.toString());

      query = query.where(
        "CUSTOMER_ID",
        isEqualTo: activityLogsPro.selectedCustomerID,
      );
    }
    // Apply search filter
    // if (pendingSearchController.text.isNotEmpty) {
    //   query = query.where("SEARCHABLE_FIELD",
    //       arrayContainsAny: [pendingSearchController.text]);
    //   print("Applied search filter: ${pendingSearchController.text}");
    // }

    // Apply date range filters

    if (fromDate != null) {
      query = query.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
      isAgreementFilterBool = true;
      print("Applied fromDate filter............: $fromDate");
    }
    if (toDate != null) {
      DateTime endOfDay =
      DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
      query = query.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      isAgreementFilterBool = true;
      print("Applied toDate filter...............: $endOfDay");
    }
    if (pendingSearchController.text.isNotEmpty) {
      isAgreementFilterBool = true;
      query = query.where("SEARCHABLE_FIELD",
          arrayContainsAny: [pendingSearchController.text.toLowerCase()]);
      print("Applied search filter: ${pendingSearchController.text}");
    }

    // Apply region filter
    if (selectedPendingTaskRegion.value != null &&
        selectedPendingTaskRegion.value!.isNotEmpty &&
        selectedPendingTaskRegion.value != "Select Region") {
      query =
          query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
      isAgreementFilterBool = true;
      print("Applied region filter: ${selectedPendingTaskRegion.value}");
    }

    // Apply route filter
    if (selectedPendingTaskRoute.value != null &&
        selectedPendingTaskRoute.value!.isNotEmpty &&
        selectedPendingTaskRoute.value != "Select Route") {
      query = query.where("ROUTE_NUMBER",
          isEqualTo: selectedPendingTaskRoute.value);
      isAgreementFilterBool = true;
      print("Applied route filter: ${selectedPendingTaskRoute.value}");
    }

    // Get total count of matching documents
    print("pendingTaskPageSize: $pendingTaskPageSize");
    final countQuery = query.count();
    final countSnapshot = await countQuery.get();
    print("countSnapshot.count ${countSnapshot.count}");
    totalAgreementsCount = countSnapshot.count ?? 0;
    pendingTaskDocCount = totalAgreementsCount; // Sync the counts
    print("Total documents found: $totalAgreementsCount");
    notifyListeners();
  }


  bool isServiceAgreementFilterApplied=false;

  Future<void> applyInitialPendingFilter(
      String callType, String fromWhere, BuildContext context) async {
    print("callType: $callType");
    callType = callType.toUpperCase();
    final prefs = await SharedPreferences.getInstance();
    String userID = prefs.getString('id') ?? 'Unknown';
    print("User ID: $userID");
    print("fromWhere: $fromWhere");
    print("fromDate: $fromDate");
    print("toDate: $toDate");
    print("selectedRegion: ${selectedPendingTaskRegion.value}");
    print("selectedRoute: ${selectedPendingTaskRoute.value}");
    print("searchText: ${pendingSearchController.text}");

    print("Applying initial pending filter for call type: $callType");

    if (isLoadingFetchpendingTask) return;

    isLoadingFetchpendingTask = true;
    notifyListeners();

    try {
      // Base query
      dynamic query;
      if(callType !='ALL') {
        query = db
            .collection("SERVICE_AGREEMENTS")
            .where("AGREEMENT_TYPE", isEqualTo: callType);
      }
      else{
        query = db.collection("SERVICE_AGREEMENTS");
      }
      // .where("SPECIFIED_ASSIGNED_ID", isEqualTo: userID);
      print("Initial query with SPECIFIED_ASSIGNED_ID: $userID");

      // query.get().then((value) {
      //   print("Fetched ${value.docs.length} documents with applied filters callType $callType");
      // });

      if (fromWhere != "home") {
        final activityLogsPro =
            Provider.of<ActivityLogsProvider>(context, listen: false);

        print("heree" + activityLogsPro.selectedCustomerID.toString());

        query = query.where(
          "CUSTOMER_ID",
          isEqualTo: activityLogsPro.selectedCustomerID,
        );
      }
      // Apply search filter
      if (pendingSearchController.text.isNotEmpty) {
        query = query.where("SEARCHABLE_FIELD",
            arrayContainsAny: [pendingSearchController.text.toLowerCase()]);
        print("Applied search filter: ${pendingSearchController.text}");
      }

      // Apply date range filters

      if (fromDate != null) {
        query = query.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
        isAgreementFilterBool = true;
        print("Applied fromDate filter: $fromDate");
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        query = query.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
        isAgreementFilterBool = true;
        print("Applied toDate filter: $endOfDay");
      }

      // Apply region filter
      if (selectedPendingTaskRegion.value != null &&
          selectedPendingTaskRegion.value!.isNotEmpty &&
          selectedPendingTaskRegion.value != "Select Region") {
        query =
            query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
        isAgreementFilterBool = true;
        print("Applied region filter: ${selectedPendingTaskRegion.value}");
      }

      // Apply route filter
      if (selectedPendingTaskRoute.value != null &&
          selectedPendingTaskRoute.value!.isNotEmpty &&
          selectedPendingTaskRoute.value != "Select Route") {
        query = query.where("ROUTE_NUMBER",
            isEqualTo: selectedPendingTaskRoute.value);
        isAgreementFilterBool = true;
        print("Applied route filter: ${selectedPendingTaskRoute.value}");
      }
      print("pendingTaskPageSize: $pendingTaskPageSize");
      // Get total count of matching documents
      final countQuery = query.count();
      final countSnapshot = await countQuery.get();
      totalAgreementsCount = countSnapshot.count ?? 0;
      pendingTaskDocCount = totalAgreementsCount;
      notifyListeners();
      int totalDocs = countSnapshot.count ?? 0;
      print("Total documents found:........... $totalDocs");

      Future.microtask(() async {
        try {

          final pageQuery = query.orderBy("ADDED_BY_DATE", descending: true)
              .limit(pendingTaskPageSize);
          final value = await pageQuery.get();
          final matchedDocs = value.docs;
          print("wwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwww count ${value.docs.length}");
          // process matchedDocs (see next section: offload heavy parsing)
          // update provider lists and notifyListeners();
          if (matchedDocs.isNotEmpty) {
            pendingTaskPages.clear();
            pendingTaskList.clear();
            filterpendingTaskList.clear();
            pendingTaskPages = [matchedDocs];
            pendingTaskCurrentPageIndex = 0;
            pendingTaskLastDocument = matchedDocs.last;
            // pendingTaskDocCount = totalAgreementsCount;
            // pendingTaskDocCount = 100;
            processFetchedActivities(matchedDocs);
          } else {
            pendingTaskList.clear();
            filterpendingTaskList.clear();
            print(
                "No documents found with the applied filters for CALL_TYPE: $callType");
          }
        } catch (e) {
          // handle
          print("Errorrrrr : MatchedDoc error : $e");
        }
      });




      // Final query with ordering and pagination
      // query = query
      //     .orderBy("ADDED_BY_DATE", descending: true)
      //     .limit(pendingTaskPageSize);
      //
      // // Execute query
      // final value = await query.get();
      // List<QueryDocumentSnapshot> matchedDocs = value.docs;
      // print("Fetched ${matchedDocs.length} documents with applied filters");


    } catch (e) {
      print("Unable to fetch the activities with filters: $e");
      pendingTaskList.clear();
      filterpendingTaskList.clear();
    } finally {
      isLoadingFetchpendingTask = false;
      notifyListeners();
    }
  }

  int selectedTabIndex = 0;

  final List<Map<String, dynamic>> tabOptions = [];

  bool _isTabOptionsInitialized = false;
  Timer? _tabActionDebounce;
  bool _isExecutingTabAction = false;

  void initializeTabOptions(BuildContext context, String fromWhere) {
    print("checking dropdown initialized.. _isTabOptionsInitialized $_isTabOptionsInitialized   ${tabOptions.isNotEmpty}");
    // Prevent re-initialization if already done
    if (_isTabOptionsInitialized && tabOptions.isNotEmpty) {
      return;
    }

    fromDate ??= todayStart;
    toDate ??= todayEnd;

    print(fromWhere);
    print("fromWherefromWhere");

    tabOptions.clear();
    tabOptions.addAll([
      {
        'label': 'All',
        'action': (BuildContext ctx, String source) => executeTabActionImmediate("All", source, ctx),
      },
      {
        'label': 'New',
        'action': (BuildContext ctx, String source) => executeTabActionImmediate("New", source, ctx),
      },
      {
        'label': 'Extra',
        'action': (BuildContext ctx, String source) => executeTabActionImmediate("Extra", source, ctx),
      },
      {
        'label': 'Return',
        'action': (BuildContext ctx, String source) =>
            executeTabActionImmediate("Return", source, ctx),
      },
      {
        'label': 'Lost',
        'action': (BuildContext ctx, String source) =>
            executeTabActionImmediate("Lost", source, ctx),
      },
      {
        'label': 'Cancel',
        'action': (BuildContext ctx, String source) =>
            executeTabActionImmediate("Cancel", source, ctx),
      },
    ]);

    _isTabOptionsInitialized = true;

    // Preload regions in background without blocking UI
    if (regionModelList.isEmpty) {
      Future.microtask(() => fetchActivityRegions());
    }

    notifyListeners();
  }

  Future<void> _executeTabAction(
      String agreementType, String source, BuildContext ctx) async {
    print("$agreementType function called timesssssss");

    // Prevent multiple simultaneous executions
    if (_isExecutingTabAction || isLoadingFetchpendingTask) {
      print(
          "Already executing tab action, skipping duplicate call for $agreementType");
      return;
    }

    _isExecutingTabAction = true;

    try {
      // Execute operations in parallel where possible
      final futures = <Future>[];

      // Add count fetch
      futures.add(fetchCountOfTotalAgreements(agreementType, source, ctx));

      // Add regions fetch (only if not already loaded)
      if (regionModelList.isEmpty) {
        futures.add(Future(() => fetchActivityRegions()));
      }

      // Wait for parallel operations to complete
      await Future.wait(futures);

      // Then fetch initial tasks
      fetchInitalPendingTasks(agreementType, source, ctx);
    } finally {
      _isExecutingTabAction = false;
    }
  }

  // Safe immediate method with proper null checks
  void executeTabActionImmediate(
      String agreementType, String source, BuildContext ctx) {
    print("$agreementType immediate function called");

    // Prevent multiple simultaneous executions
    if (_isExecutingTabAction || isLoadingFetchpendingTask) {
      print(
          "Already executing tab action, skipping immediate call for $agreementType");
      return;
    }

    try {
      // Only update the tab index immediately, defer all heavy operations
      final tabIndex =
          tabOptions.indexWhere((tab) => tab['label'] == agreementType);
      if (tabIndex != -1) {
        selectedTabIndex = tabIndex;
        notifyListeners();
      }

      // Execute heavy operations in next frame with proper error handling
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 50), () async {
          try {
            await _executeTabAction(agreementType, source, ctx);
          } catch (e) {
            print("Error in background execution: $e");
          }
        });
      });
    } catch (e) {
      print("Error in immediate execution: $e");
      // Fallback to safe execution
      Future.delayed(Duration.zero, () async {
        try {
          await _executeTabAction(agreementType, source, ctx);
        } catch (e) {
          print("Error in fallback execution: $e");
        }
      });
    }
  }

  Future<void> fetchActivityAtPage(int pageIndex, String callType) async {
    // Validate pageIndex
    if (pageIndex < 0 ||
        pageIndex >= (pendingTaskDocCount / pendingTaskPageSize).ceil()) {
      print("Invalid pageIndex: $pageIndex, max pages: ${(pendingTaskDocCount / pendingTaskPageSize).ceil()}");
      return;
    }

    print("Fetching page: $pageIndex, PageSize: $pendingTaskPageSize, CallType: $callType");

    // Check if the page is already cached and has data
    if (pageIndex < pendingTaskPages.length && 
        pendingTaskPages[pageIndex].isNotEmpty) {
      print("Using cached page $pageIndex");
      isLoadingFetchpendingTask = true;
      notifyListeners();
      pendingTaskCurrentPageIndex = pageIndex;
      await processFetchedActivities(pendingTaskPages[pageIndex]);
      isLoadingFetchpendingTask = false;
      notifyListeners();
      return;
    } else if (pageIndex < pendingTaskPages.length && 
               pendingTaskPages[pageIndex].isEmpty) {
      print("Cached page $pageIndex is empty, refetching...");
      // Remove the empty cached page so it gets refetched
      pendingTaskPages[pageIndex] = [];
    }

    // Prevent concurrent fetches
    if (isLoadingFetchpendingTask) {
      print("Fetch skipped: Already loading for page $pageIndex");
      return;
    }

    isLoadingFetchpendingTask = true;
    notifyListeners();

    try {
      // Fetch the specific page directly
      await fetchSpecificPage(pageIndex, callType);

      // Check if the page was successfully fetched
      if (pageIndex < pendingTaskPages.length) {
        pendingTaskCurrentPageIndex = pageIndex;
        await processFetchedActivities(pendingTaskPages[pageIndex]);
      } else {
        print("Failed to fetch page $pageIndex: Not added to pendingTaskPages");
      }
    } catch (e) {
      print("Error fetching page $pageIndex: $e");
    } finally {
      isLoadingFetchpendingTask = false;
      notifyListeners();
    }
  }

  Future<void> fetchSpecificPage(int pageIndex, String callType) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String userID = prefs.getString('id') ?? 'Unknown';
      print("Fetching specific page: $pageIndex for callType: $callType");

      // Build the base query with all filters (same as fetchNextActivity)
      dynamic query;
      if (callType != 'ALL') {
        query = db
            .collection("SERVICE_AGREEMENTS")
            .where("AGREEMENT_TYPE", isEqualTo: callType);
      } else {
        query = db.collection("SERVICE_AGREEMENTS");
      }

      // Apply search filter
      if (pendingSearchController.text.isNotEmpty) {
        query = query.where("SEARCHABLE_FIELD",
            arrayContainsAny: [pendingSearchController.text.toLowerCase()]);
      }

      // Apply date filters
      if (fromDate != null) {
        query = query.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59, 999);
        query = query.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      }

      // Apply region filter
      if (selectedPendingTaskRegion.value != null &&
          selectedPendingTaskRegion.value!.isNotEmpty &&
          selectedPendingTaskRegion.value != "Select Region") {
        query =
            query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
      }

      // Apply route filter
      if (selectedPendingTaskRoute.value != null &&
          selectedPendingTaskRoute.value!.isNotEmpty &&
          selectedPendingTaskRoute.value != "Select Route") {
        query = query.where("ROUTE_NUMBER", isEqualTo: selectedPendingTaskRoute.value);
      }

      // Order by date descending
      query = query.orderBy("ADDED_BY_DATE", descending: true);

      // For direct page navigation, we need to skip to the specific page
      // Calculate how many documents to skip
      int documentsToSkip = pageIndex * pendingTaskPageSize;
      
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
      query = query.limit(pendingTaskPageSize);

      // Execute the query
      final snapshot = await query.get();
      final documents = snapshot.docs;
      print("Fetched ${documents.length} documents for page $pageIndex");

      // Ensure pendingTaskPages has enough slots
      while (pendingTaskPages.length <= pageIndex) {
        pendingTaskPages.add([]); // Add empty lists for unfetched pages
      }

      // Store the fetched documents
      pendingTaskPages[pageIndex] = documents;
    } catch (e) {
      print("Error fetching specific page $pageIndex: $e");
      throw e;
    }
  }
  // Future<void> fetchNextActivity(String callType) async {
  //   print("Next activity fetch started");
  //   print(pendingTaskDocCount);
  //   print(pendingTaskPageSize);
  //
  //   // Check if we've reached the total number of pages
  //   int totalPages = (pendingTaskDocCount / pendingTaskPageSize).ceil();
  //   if (pendingTaskCurrentPageIndex >= totalPages) {
  //     print("Reached end of pages");
  //     return;
  //   }
  //
  //   isLoadingFetchpendingTask = true;
  //   notifyListeners();
  //
  //   try {
  //     // Use startAfterDocument to ensure we get the next set of documents
  //     dynamic query = db.collection("CUSTOMER_CARE_PENDING_TASKS")
  //         .where("CALL_TYPE", isEqualTo: callType)
  //         .orderBy("CREATED_AT", descending: true)
  //         .startAfterDocument(pendingTaskLastDocument!)
  //         .limit(pendingTaskPageSize);
  //
  //     final value1 = await query.get();
  //
  //     if (value1.docs.isNotEmpty) {
  //       // Clear the existing activity list instead of appending
  //       // activityList.clear();
  //       // filterActivityList.clear();
  //
  //       // Add the new page of documents to activityPages
  //       pendingTaskPages.add(value1.docs);
  //
  //       // Update the last document for subsequent pagination
  //       pendingTaskLastDocument = value1.docs.last;
  //
  //       // Increment current page index
  //       pendingTaskCurrentPageIndex++;
  //
  //       // Process the new documents, replacing the existing data
  //       processFetchedActivities(value1.docs);
  //
  //       print("Fetched ${value1.docs.length} documents for page $pendingTaskCurrentPageIndex");
  //     } else {
  //       print("No more documents to load");
  //     }
  //   } catch (error) {
  //     print("Failed to fetch next activity: $error");
  //   } finally {
  //     isLoadingFetchpendingTask = false;
  //     notifyListeners();
  //   }
  // }

  void fetchPreviousActivity() {
    print("Previous activity");

    // Ensure we don't go below the first page
    if (pendingTaskCurrentPageIndex <= 1) return;

    // Decrement page index
    pendingTaskCurrentPageIndex--;

    // Clear existing list
    pendingTaskList.clear();
    filterpendingTaskList.clear();

    // If we have the page in our loaded pages, use it
    if (pendingTaskPages.isNotEmpty &&
        pendingTaskCurrentPageIndex - 1 < pendingTaskPages.length) {
      // Update last document to the last document of the previous page
      pendingTaskLastDocument =
          pendingTaskPages[pendingTaskCurrentPageIndex - 1].last;

      // Process the documents for this page, replacing existing data
      processFetchedActivities(
          pendingTaskPages[pendingTaskCurrentPageIndex - 1]);
    }

    notifyListeners();
  }


  // List<Map<String, dynamic>> _parseAgreementsIsolate(Map<String, dynamic> message) {
  //   final docsData = (message['docs'] as List).cast<Map<String, dynamic>>();
  //   final startSerial = message['startSerial'] as int;
  //   final List<Map<String, dynamic>> parsed = [];
  //   for (var i = 0; i < docsData.length; i++) {
  //     final map = docsData[i];
  //     final modelMap = <String, dynamic>{
  //       'id': map['_id'] ?? '',
  //       'customerName': map['CUSTOMER_NAME'] ?? '',
  //       'customerMobile': map['CUSTOMER_MOBILE'] ?? '',
  //       // add fields needed by ServiceAgreementModel.fromMap
  //       'serialNumber': startSerial + i,
  //       'raw': map, // keep the raw map for any nested fields
  //     };
  //     parsed.add(modelMap);
  //   }
  //   return parsed;
  // }

  Future<void> processFetchedActivities(List<DocumentSnapshot> docs ) async {
    print("=== processFetchedActivities called ===");
    print("processFetchedActivities running...  docs=${docs.length}");

    if (docs.isEmpty) {
      pendingTaskLastDocument = null;
      pendingTaskList = [];
      filterpendingTaskList = [];
      // Don't reset pendingTaskDocCount here as it might be a cached empty page
      // The count should only be reset during fresh fetches
      isLoadingFetchpendingTask = false;
      notifyListeners();
      return;
    }

    try {
      // convert DocumentSnapshot -> Map (serializable)
      final docsData = docs.map((d) {
        final data = (d.data() as Map<String, dynamic>).map(
              (k, v) => MapEntry(k.toString(), v),
        );
        data['_id'] = d.id;
        return data;
      }).toList();

        // starting serial number
        final startSerial = pendingTaskCurrentPageIndex * pendingTaskPageSize + 1;
        print("startSerial calculation: $startSerial (pageIndex: $pendingTaskCurrentPageIndex, pageSize: $pendingTaskPageSize)");
      // offload heavy parsing to isolate
      final parsedData = await compute(
        _parseAgreementsIsolate,
        {
          'docs': docsData,
          'startSerial': startSerial,
        },
      );

      // convert back into models on main thread (cheap)
      final newList = parsedData
          .asMap()
          .entries
          .map((entry) {
            final index = startSerial - 1 + entry.key;
            print("fromMap: entry.key=${entry.key}, index=$index, startSerial=$startSerial");
            print("fromMap: map serialNumber=${entry.value['serialNumber']}");
            final model = ServiceAgreementModel.fromMap(entry.value, index);
            print("fromMap: model serialNumber=${model.serialNumber}");
            return model;
          })
          .toList();

      pendingTaskList = newList;
      filterpendingTaskList = List.from(newList);

      // update last doc for pagination
      pendingTaskLastDocument = docs.isNotEmpty ? docs.last : null;

      // done
      isLoadingFetchpendingTask = false;
      notifyListeners();
    } catch (e, st) {
      print("Error in processFetchedActivities: $e\n$st");
      isLoadingFetchpendingTask = false;
      notifyListeners();
    }
  }

  // Top-level isolate parser (must be outside any class)
  List<Map<String, dynamic>> _parseAgreementsIsolate(Map<String, dynamic> message) {
    final docsData = (message['docs'] as List).cast<Map<String, dynamic>>();
    final startSerial = message['startSerial'] as int;
    print("Isolate: startSerial = $startSerial, docs count = ${docsData.length}");

    final List<Map<String, dynamic>> parsed = [];
    for (var i = 0; i < docsData.length; i++) {
      final map = Map<String, dynamic>.from(docsData[i]);
      map['serialNumber'] = startSerial + i; // add serial number
      print("Isolate: serialNumber for item $i = ${startSerial + i}");
      print("Isolate: map serialNumber = ${map['serialNumber']}");
      parsed.add(map);
    }
    return parsed;
  }



  Future<void> processFetchedActivitiesOld(List<DocumentSnapshot> docs) async {
    pendingTaskList.clear();
    filterpendingTaskList.clear();

     int startSerialNumber = pendingTaskCurrentPageIndex * pendingTaskPageSize + 1;
    print(pendingTaskPageSize.toString() + "pagesize111111111111111111");
    print(pendingTaskCurrentPageIndex.toString() + "pagesize222222222222222");
    // You can build the list directly from docs here
    for (int i = 0; i < docs.length; i++) {
      var doc = docs[i];
      Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

      // Build model directly from doc
      Map<String, dynamic> fiveGallonBottleData = {};
      if (map["FIVE_GALLON_BOTTLE"] is Map) {
        final bottleData = map["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>;
        if (bottleData.containsKey("DEPOSIT")) {
          fiveGallonBottleData["DEPOSIT"] = bottleData["DEPOSIT"];
        }
        if (bottleData.containsKey("FACILITY")) {
          fiveGallonBottleData["FACILITY"] = bottleData["FACILITY"];
        }
        if (bottleData.containsKey("DEPOSIT_PRICE")) {
          fiveGallonBottleData["DEPOSIT_PRICE"] = bottleData["DEPOSIT_PRICE"];
        }
        if (bottleData.containsKey("FACILITY_PRICE")) {
          fiveGallonBottleData["FACILITY_PRICE"] = bottleData["FACILITY_PRICE"];
        }
        if (bottleData.containsKey("TOTAL_PRICE")) {
          fiveGallonBottleData["TOTAL_PRICE"] = bottleData["TOTAL_PRICE"];
        }
        if (bottleData.containsKey("TOTAL_COUNT")) {
          fiveGallonBottleData["TOTAL_COUNT"] = bottleData["TOTAL_COUNT"];
        }
      }

      final model = ServiceAgreementModel(
        filledFiveGallonBottle: map['FILLED_FIVE_GALLON_BOTTLE'] is int
            ? map['FILLED_FIVE_GALLON_BOTTLE']
            : int.tryParse(map['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0') ?? 0,
        roomNumber: map['ROOM_NUMBER']?.toString() ?? "",
        floorNumber: map['FLOOR']?.toString() ?? "",
        agreementId: map["AGREEMENT_ID"]?.toString() ?? "",
        agreementType: map["AGREEMENT_TYPE"]?.toString() ?? "",
        customerId: map["CUSTOMER_ID"]?.toString() ?? "",
        customerCode: map["CUSTOMER_CODE"]?.toString() ?? "",
        customerName: map["CUSTOMER_NAME"]?.toString() ?? "",
        customerPhone: map["CUSTOMER_PHONE"]?.toString() ?? "",
        customerEmail: map["EMAIL_ID"]?.toString() ?? "",
        customerType: map["CUSTOMER_CATEGORY"]?.toString() ?? "",
        route: map["ROUTE_NUMBER"]?.toString() ?? "",
        region: map["REGION"]?.toString() ?? "",
        buildingName: map["BUILDING_NAME"]?.toString() ?? "",
        buildingNumber: map["BUILDING_NUMBER"]?.toString() ?? "",
        addedById: map["ADDED_BY_ID"]?.toString() ?? "",
        addedByName: map["ADDED_BY_NAME"]?.toString() ?? "",
        totalPrice: (map["TOTAL_PRICE"] as num?)?.toDouble() ?? 0.0,
        addedByDateMillis: map["ADDED_BY_DATE_MILLIS"] as int? ?? 0,
        products: (map["PRODUCTS"] as Map<String, dynamic>?) ?? {},
        fiveGallonBottle: fiveGallonBottleData,
        dsrBottle: map["DSR_BOTTLES"] ?? 0,
        requiredBottle: (map["REQUIRED_BOTTLES"] is int)
            ? map["REQUIRED_BOTTLES"] as int
            : int.tryParse(map["REQUIRED_BOTTLES"]?.toString() ?? "") ?? 0,
        serialNumber: startSerialNumber + i,
        remark: map["CANCELLED_REMARKS"]?.toString() ?? "",
        addedByPhone: map['ADDED_BY_PHONE']?.toString() ?? "",
        serviceDay: map['DELIVERY_DAY'] is List
            ? (map['DELIVERY_DAY'] as List).join(', ')
            : map['DELIVERY_DAY']?.toString() ?? "",
        streetName: map['STREET']?.toString() ?? "",
        addedByType: map['ADDED_ADMIN_TYPE']?.toString() ?? "",
      );

      pendingTaskList.add(model);
      filterpendingTaskList.add(model);
    }

    notifyListeners();
  }

   resetPendingFilters() {
    print("======= RESETTING FILTERS =======");

    // Set date filters to today's start and end time
    fromDate = todayStart;
    toDate = todayEnd;
    selectedWeek = "Select Week";
    selectedMonth = "Select Month";
    isAgreementFilterBool = false;
    // Reset region and route selections
    selectedPendingTaskRegion.value = null;
    selectedPendingTaskRoute.value = null;
    routeList.clear();

    // Clear search text
    pendingSearchController.clear();

    // Reset pagination
    pendingTaskLastDocument = null;
    pendingTaskPages.clear();
    pendingTaskCurrentPageIndex = -1;

    // Reset counters
    pendingTaskDocCount = 0;

    // Clear lists
    pendingTaskList.clear();
    filterpendingTaskList.clear();

    // selectedTabIndex = 0;

    print("All activity filters have been reset");

    // Print the state after reset

    // Notify listeners to update UI
    notifyListeners();
    print("======= RESET COMPLETE =======");
  }

  Future<void> resetAndFetchPendingTaskProvider(
      String callType, String fromwhere, BuildContext context) async {
    await resetPendingFilters();
    await fetchCountOfTotalAgreements(callType, fromwhere, context);

    fetchInitalPendingTasks(callType, fromwhere, context);
  }

  String? get selectedDateRange => _selectedDateRange;

  void _generateDateRangesForCurrentMonth() {
    DateTime now = DateTime.now();
    int daysInMonth = DateTime(now.year, now.month + 1, 0).day;

    dateRanges = [];
    for (int i = 1; i <= daysInMonth; i += 7) {
      DateTime customerStartDate = DateTime(now.year, now.month, i);
      DateTime customerEndDate = DateTime(
        now.year,
        now.month,
        (i + 6 > daysInMonth) ? daysInMonth : i + 6,
      );
      dateRanges.add(
        '${DateFormat('dd-MM-yyyy').format(customerStartDate)} To ${DateFormat('dd-MM-yyyy').format(customerEndDate)}',
      );
    }
    dateRanges.insert(0, "Select Week");
    notifyListeners();
  }

  @override
  void dispose() {
    _tabActionDebounce?.cancel();
    super.dispose();
  }

  // Cache map: agreementType -> List<ServiceAgreementModel>
  final Map<String, List<ServiceAgreementModel>> _cache = {};

  Future<void> prefetchAllAgreementTypes(BuildContext context) async {
    CustomerCareWebProvider backupPro = Provider.of<CustomerCareWebProvider>(context, listen: false);
    print("dfdfsdfsdfsdf _cache$_cache");
    for (final option in tabOptions) {
      final type = option['label'];
      if (!_cache.containsKey(type)) {
        backupPro.fetchServiceAgreementsByType(type); // runs once in background
      }
    }
  }

  Future<void> useCachedOrFetch(
      String type, String fromWhere, BuildContext context) async {
    print("fffffffffdfdfdfd type $type");
    print("dfdfsdfsdfsdf _cache$_cache");
    // _cache.forEach((e,n)=> print("dsddddddd $e"));
    CustomerCareWebProvider backupPro = Provider.of<CustomerCareWebProvider>(context, listen: false);
    if (_cache.containsKey(type)) {
      pendingTaskList = _cache[type]!;
      notifyListeners();
    } else {
      print("dfdsfdddddddddddddddddddd");
      final results = await backupPro.fetchServiceAgreementsByType(type);
      _cache[type] = results;
    }
  }

  void setSelectedTabIndex(int index) {
    selectedTabIndex = index;
    notifyListeners();
  }

  List<ServiceAgreementModel> serviceAgreements = [];

  void setServiceAgreements(List<ServiceAgreementModel> agreements) {
    serviceAgreements = agreements;
    notifyListeners();
  }
  bool isExportingExcel = false;

  Future<void> exportServiceAgreementExcel(
      String selectedLabel,
      BuildContext context, {
      String fromWhere = '',
      List<ServiceAgreementModel>? agreements,
      }) async {
    if (isExportingExcel) return;
    isExportingExcel = true;
    notifyListeners();

    try {
      List<ServiceAgreementModel> allAgreements = [];

      // -----------------------------
      // FETCH COMPLETE DATA BASED ON APPLIED FILTER
      // -----------------------------
      dynamic query;
      if (selectedLabel != 'ALL') {
        query = db
            .collection("SERVICE_AGREEMENTS")
            .where("AGREEMENT_TYPE", isEqualTo: selectedLabel);
      } else {
        query = db.collection("SERVICE_AGREEMENTS");
      }

      if (fromWhere != "home" && fromWhere.isNotEmpty) {
        final activityLogsPro =
            Provider.of<ActivityLogsProvider>(context, listen: false);
        if (activityLogsPro.selectedCustomerID != null &&
            activityLogsPro.selectedCustomerID!.isNotEmpty) {
          query = query.where(
            "CUSTOMER_ID",
            isEqualTo: activityLogsPro.selectedCustomerID,
          );
        }
      }

      // Apply search filter
      if (pendingSearchController.text.isNotEmpty) {
        query = query.where("SEARCHABLE_FIELD",
            arrayContainsAny: [pendingSearchController.text.toLowerCase()]);
      }

      // Apply date range filters
      if (fromDate != null) {
        query = query.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59, 999);
        query = query.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      }

      // Apply region filter
      if (selectedPendingTaskRegion.value != null &&
          selectedPendingTaskRegion.value!.isNotEmpty &&
          selectedPendingTaskRegion.value != "Select Region") {
        query =
            query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
      }

      // Apply route filter
      if (selectedPendingTaskRoute.value != null &&
          selectedPendingTaskRoute.value!.isNotEmpty &&
          selectedPendingTaskRoute.value != "Select Route") {
        query = query.where("ROUTE_NUMBER",
            isEqualTo: selectedPendingTaskRoute.value);
      }

      // Order by date descending
      query = query.orderBy("ADDED_BY_DATE", descending: true);

      // Execute query without pagination limit to get full data
      final snapshot = await query.get();
      print("Exporting ${snapshot.docs.length} service agreements to Excel...");

      for (int i = 0; i < snapshot.docs.length; i++) {
        final doc = snapshot.docs[i];
        final data = doc.data() as Map<String, dynamic>;
        data['_id'] = doc.id;
        data['serialNumber'] = i + 1;
        allAgreements.add(ServiceAgreementModel.fromMap(data, i));
      }

      final newProvider =
          Provider.of<CustomerCareWebProvider>(context, listen: false);

      var filteredAgreements = allAgreements;
      if (newProvider.searchQuery?.isNotEmpty ?? false) {
        final queryStr = newProvider.searchQuery!.toLowerCase();
        filteredAgreements = filteredAgreements.where((agreement) {
          return agreement.customerName.toLowerCase().contains(queryStr) ||
              agreement.customerId.toLowerCase().contains(queryStr) ||
              agreement.customerCode.toLowerCase().contains(queryStr) ||
              agreement.customerPhone.toLowerCase().contains(queryStr) ||
              agreement.addedByName.toLowerCase().contains(queryStr) ||
              agreement.customerType.toLowerCase().contains(queryStr) ||
              agreement.region.toLowerCase().contains(queryStr) ||
              agreement.route.toLowerCase().contains(queryStr);
        }).toList();
      }

      if (filteredAgreements.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("No data found for the applied filter to export"),
            // backgroundColor: Colors.orange,
          ),
        );
        return;
      }

    // -----------------------------
    // HEADERS
    // -----------------------------
    final headers = _getExcelHeaders(selectedLabel);

    final workbook = xlsio.Workbook();
    final sheet = workbook.worksheets[0];
    sheet.name = "Service Agreements";

    // TITLE
    sheet.getRangeByIndex(1, 1, 1, headers.length).merge();
    final title = sheet.getRangeByIndex(1, 1);
    title.setText("Service Agreement Report - $selectedLabel");
    title.cellStyle.bold = true;
    title.cellStyle.fontSize = 18;
    title.cellStyle.hAlign = xlsio.HAlignType.center;

    // HEADER ROW
    for (int i = 0; i < headers.length; i++) {
      final cell = sheet.getRangeByIndex(2, i + 1);
      cell.setText(headers[i]);
      cell.cellStyle.bold = true;
      cell.cellStyle.backColor = '#D9EAF7';
      cell.cellStyle.hAlign = xlsio.HAlignType.center;
      sheet.setColumnWidthInPixels(i + 1, 160);
    }

    // -----------------------------
    // DATA
    // -----------------------------
    int rowIndex = 3;
    int serial = 1;

    for (final agreement in filteredAgreements) {
      final dateTime =
      DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis);

      final date = DateFormat('dd/MM/yyyy').format(dateTime);
      final time = DateFormat('hh:mm a').format(dateTime);

      // -----------------------------
      // PRODUCTS (NO JOIN)
      // -----------------------------
      final List<Map<String, String>> products = [];

      void addProduct(String name, String qty, String type) {
        products.add({
          "name": name,
          "qty": qty,
          "type": type,
        });
      }

      if (agreement.fiveGallonBottle != null) {
        final deposit = agreement.fiveGallonBottle!['DEPOSIT'];
        final facility = agreement.fiveGallonBottle!['FACILITY'];

        if ((double.tryParse(deposit?.toString() ?? "0") ?? 0) > 0) {
          addProduct("Five Gallon (Deposit)", deposit.toString(), "Deposit");
        }

        if ((double.tryParse(facility?.toString() ?? "0") ?? 0) > 0) {
          addProduct("Five Gallon (Facility)", facility.toString(), "Facility");
        }
      }

      if (agreement.products != null) {
        agreement.products!.forEach((_, p) {
          final name = p['NAME'] ?? '';
          final qty = p['QUANTITY']?.toString() ?? '0';
          final type = p['PLAN'] ?? '';

          if (name.isNotEmpty && qty != "0") {
            addProduct(name, qty, type);
          }
        });
      }

      if (products.isEmpty) {
        addProduct("", "", "");
      }

      // -----------------------------
      // WRITE GROUPED ROWS
      // -----------------------------
      for (int p = 0; p < products.length; p++) {
        final isFirst = p == 0;
        final product = products[p];

        final row = rowIndex++;

        final rowData = _buildGroupedExcelRow(
          selectedLabel,
          agreement,
          serial,
          date,
          time,
          product["name"]!,
          product["qty"]!,
          product["type"]!,
          isFirst,
        );

        for (int c = 0; c < headers.length; c++) {
          final cell = sheet.getRangeByIndex(row, c + 1);
          cell.setText(rowData[c]);
          cell.cellStyle.hAlign = xlsio.HAlignType.center;
          cell.cellStyle.vAlign = xlsio.VAlignType.center;
          cell.cellStyle.wrapText = true;
        }
      }

      serial++;
    }

    final bytes = workbook.saveAsStream();
    workbook.dispose();

    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);

    html.AnchorElement(href: url)
      ..setAttribute('download', 'Service_Agreement_$selectedLabel.xlsx')
      ..click();

    html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Error exporting Excel: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating Excel: $e"),
          // backgroundColor: Colors.red,
        ),
      );
    } finally {
      isExportingExcel = false;
      notifyListeners();
    }
  }
  List<String> _getExcelHeaders(String type) {
    switch (type) {

      case "NEW":
        return [
          "SL.No",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Route",
          "Region",
          "Customer Type",
          "Salesman",
          "DSR",
          "Product",
          "Bottle Count",
          "Sale Type",
          "Amount",
          'Agreement Type',
          "Date of Agreement",
          "Time of Agreement"
        ];

      case "EXTRA":
        return [
          "SL.No",
          "Emirates",
          "Route",
          "Date",
          "Time",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "DSR",
          "Product",
          'Agreement Type',
          "Extra",
          "SalesMan",
          "Sale Type",
          "Amount"
        ];

      case "RETURN":
        return [
          "SL.No",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Route",
          "Region",
          "DSR",
          "Product",
          "Return",
          "SalesMan",
          "Sale Type",
          "Return Amount",
          'Agreement Type',
          "Date of Agreement",
          "Time of Agreement"
        ];

      case "LOST":
        return [
          "SL.No",
          "Emirates",
          "Route",
          "Date",
          "Time",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "DSR",
          "Product",
          "Lost",
          'Agreement Type',
          "SalesMan",
          "Sale Type",
          "Penalty Amount"
        ];

      case "CANCEL":
        return [
          "SL.No",
          "Emirates",
          "Route",
          "Date",
          "Time",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "DSR",
          "Product",
          "Cancel",
          'Agreement Type',
          "SalesMan",
          "Sale Type",
          "Return Amount"
        ];

      default: // ALL
        return [
          "SL.No",
          "Customer Name",
          "Customer Code/ID",
          "Mobile Number",
          "Route",
          "Region",
          "Customer Type",
          "Salesman",
          "DSR",
          "Product",
          "Bottle Count",
          "Sale Type",
          "Amount",
          'Agreement Type',
          "Date of Agreement",
          "Time of Agreement"
        ];
    }
  }
  List<String> _buildGroupedExcelRow(
      String type,
      ServiceAgreementModel agreement,
      int serial,
      String date,
      String time,
      String product,
      String qty,
      String saleType,
      bool isFirst,
      ) {
    switch (type) {

      case "NEW":
        return [
          isFirst ? serial.toString() : "",
          isFirst ? agreement.customerName : "",
          isFirst ? agreement.customerId : "",
          isFirst ? agreement.customerPhone : "",
          isFirst ? agreement.route : "",
          isFirst ? agreement.region : "",
          isFirst ? agreement.customerType : "",
          isFirst ? agreement.addedByName : "",
          isFirst ? agreement.dsrBottle.toString() : "",
          product,
          qty,
          saleType,
          isFirst ? agreement.totalPrice.toString() : "",
          isFirst?agreement.agreementType:"",
          isFirst ? date : "",
          isFirst ? time : ""
        ];

      case "EXTRA":
        return [
          isFirst ? serial.toString() : "",
          isFirst ? agreement.region : "",
          isFirst ? agreement.route : "",
          isFirst ? date : "",
          isFirst ? time : "",
          isFirst ? agreement.customerType : "",
          isFirst ? agreement.customerName : "",
          isFirst ? agreement.customerId : "",
          isFirst ? agreement.customerPhone : "",
          isFirst ? agreement.dsrBottle.toString() : "",
          product,
          isFirst?agreement.agreementType:"",
          qty,
          isFirst ? agreement.addedByName : "",
          saleType,
          isFirst ? agreement.totalPrice.toString() : ""
        ];

      case "RETURN":
        return [
          isFirst ? serial.toString() : "",
          isFirst ? agreement.customerName : "",
          isFirst ? agreement.customerId : "",
          isFirst ? agreement.customerPhone : "",
          isFirst ? agreement.route : "",
          isFirst ? agreement.region : "",
          isFirst ? agreement.dsrBottle.toString() : "",
          product,
          qty,
          isFirst ? agreement.addedByName : "",
          saleType,
          isFirst ? agreement.totalPrice.toString() : "",
          isFirst?agreement.agreementType:"",
          isFirst ? date : "",
          isFirst ? time : ""
        ];

      case "LOST":
      case "CANCEL":
        return [
          isFirst ? serial.toString() : "",
          isFirst ? agreement.region : "",
          isFirst ? agreement.route : "",
          isFirst ? date : "",
          isFirst ? time : "",
          isFirst ? agreement.customerType : "",
          isFirst ? agreement.customerName : "",
          isFirst ? agreement.customerId : "",
          isFirst ? agreement.customerPhone : "",
          isFirst ? agreement.dsrBottle.toString() : "",
          product,
          qty,
          isFirst?agreement.agreementType:"",
          isFirst ? agreement.addedByName : "",
          saleType,
          isFirst ? agreement.totalPrice.toString() : ""
        ];

      default:
        return [
          isFirst ? serial.toString() : "",
          isFirst ? agreement.customerName : "",
          isFirst ? agreement.customerCodeOrId : "",
          isFirst ? agreement.customerPhone : "",
          isFirst ? agreement.route : "",
          isFirst ? agreement.region : "",
          isFirst ? agreement.customerType : "",
          isFirst ? agreement.addedByName : "",
          isFirst ? agreement.dsrBottle.toString() : "",
          product,
          qty,
          saleType,
          isFirst ? agreement.totalPrice.toString() : "",
          isFirst?agreement.agreementType:"",
          isFirst ? date : "",
          isFirst ? time : ""
        ];
    }
  }
}


