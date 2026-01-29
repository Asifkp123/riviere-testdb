import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Models/newProductModel.dart';
import '../../../Models/productModel.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../modalClass/activityModel.dart';
import '../modalClass/modals.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;

import 'CustomerCareWebMainProvider.dart';
// import 'dart:html' as html;

class ActivityLogsProvider with ChangeNotifier {

  ActivityLogsProvider(){
  _generateDateRangesForCurrentMonth();
  getRegionsForAdmin();
  fetchActivityRegions();
  getAllProducts("");

  }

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

  TextEditingController activityLogsSearchController = TextEditingController();

  String? selectedActivityComplaintt;
  ValueNotifier<String?> selectedActivityComplaint =
  ValueNotifier<String?>(null);

  List<ComplaintModel> complaintCategoryList = [];

  Future<void> getComplaintCategory() async {
    db
        .collection("COMPLAINT_CATEGORY")
        .orderBy("ADDED_DATE", descending: true)
        .get()
        .then(
          (value) {
        if (value.docs.isNotEmpty) {
          complaintCategoryList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> complaint = element.data();
            complaintCategoryList.add(ComplaintModel(
                element.id, complaint["COMPLAINT"].toString() ?? "", false));
          }
          notifyListeners();
        }
      },
    );
  }



  /// Fetch regions
  List<RegionModel> activityRegionList = [];
  List<String> routeList = [];
  ValueNotifier<String?> selectedActivityRegion = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityRoute = ValueNotifier<String?>(null);

  String? selectedActivityRegionn;
  String? selectedActivityRoutee;

  void fetchActivityRegions() {
    db.collection("REGIONS").get().then((snapshot) {
      if (snapshot.docs.isNotEmpty) {
        activityRegionList.clear();
        for (var doc in snapshot.docs) {
          Map<String, dynamic> regionData = doc.data();
          activityRegionList.add(
            RegionModel(
                doc.id, regionData["REGION_NAME"].toString() ?? "", false),
          );
          // print("activity region: ${regionData}");
        }
      }
      notifyListeners();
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
      selectedActivityRoute.value = null;
      notifyListeners(); // Update the UI
    } catch (e) {
      print("Error fetching routes for region $regionName: $e");
    }
  }
  String selectedComplaint = "";
  int activityLogsPageSize=8;
  DocumentSnapshot? activityLogsLastDocument;
  List<List<DocumentSnapshot>>activityLogsPages=[];
  int activityLogsCurrentPageIndex=-1;
  bool isLoadingFetchactivityLogs=false;
  int activityLogsDocCount=0;
  List<ActivityModel>activityLogsList=[];
  List<ActivityModel> filteractivityLogsList=[];
  List<ActivityModel> ThreeitemfilteractivityLogsList=[];
  final FirebaseFirestore db = FirebaseFirestore.instance;




  ValueNotifier<String?> selectedActivityLogsRegion = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityLogsRoute = ValueNotifier<String?>(null);


  // Filter variables
  DateTime? fromDate;
  DateTime? toDate;
  String? selectedWeek;
  String? selectedMonth;
  String? selectedRegion;
  String? selectedRoute;

  // Date range for week/month filters
  DateTime? weekStart;
  DateTime? weekEnd;
  DateTime? monthStart;
  DateTime? monthEnd;

  void setActivityAllDate(dynamic args) {
    fromDate = args.value.startDate;
    toDate = args.value.endDate;
    notifyListeners();
  }
  void setActivityAllDateClear() {
    fromDate = null;
    toDate = null;
    notifyListeners();
  }


  // Firestore instance

  // Methods to set filter values
  void setFromDate(DateTime? date) {
    fromDate = date;
    notifyListeners();
  }
  void setToDate(DateTime? date) {
    toDate = date;
    notifyListeners();
  }
  void setSelectedWeek(String? week, {DateTime? start, DateTime? end}) {
    selectedWeek = week;
    weekStart = start;
    weekEnd = end;
    notifyListeners();
  }
  void setSelectedMonth(String? month, {DateTime? start, DateTime? end}) {
    selectedMonth = month;
    monthStart = start;
    monthEnd = end;
    notifyListeners();
  }
  void setSelectedRegion(String? region) {
    selectedRegion = region;
    notifyListeners();
  }
  void setSelectedRoute(String? route) {
    selectedRoute = route;
    notifyListeners();
  }
  // Date picker methods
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
  List<String> months = [
    "Select Month",
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];
  Future<void> selectCusToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: toDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setToDate(picked);
    }
  }
  void selectCusWeekDate(String option) {
    print(option);
    selectedWeek = option;
    if(selectedWeek !="Select Week") {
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

    }else{
      fromDate = null;
      toDate = null;
    }
    print(fromDate);
    print(toDate);
    print("wifhwfweuwe");
    notifyListeners();
    // fetchInitialCustomerReports();
  }
  void weekClear() {
    selectedMonth = "Select Month";

    notifyListeners();
  }
  void monthClear() {
    selectedWeek = "Select Week";

    notifyListeners();
  }

  List<String> dateRanges = [];
  String? _selectedDateRange;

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

  void selectMonth(String month) {
    selectedMonth = month;
    if (selectedMonth == "Select Month") {
      fromDate = null;
      toDate = null;
    } else {
      int monthIndex = _getMonthIndex(month);
      fromDate = DateTime(DateTime.now().year, monthIndex, 1);
      toDate = DateTime(DateTime.now().year, monthIndex + 1, 0);

    }

    // showSelectedDate1=formatter.format(startDate!);
    // showSelectedDate2=formatter.format(endDate!);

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

  Future<void> selectCusMonthDate(BuildContext context) async {
    // Define months
    final months = [
      "January", "February", "March", "April", "May", "June",
      "July", "August", "September", "October", "November", "December"
    ];
    final now = DateTime.now();
    final year = now.year;
    List<String> monthOptions = [];
    List<Map<String, DateTime>> monthRanges = [];

    // Generate month options up to the current month
    for (int i = 0; i < months.length; i++) {
      DateTime monthStart = DateTime(year, i + 1, 1);
      DateTime monthEnd = DateTime(year, i + 2, 0); // Last day of the month

      // Only include months up to the current month
      if (monthStart.isBefore(now) || monthStart.month == now.month) {
        monthOptions.add("${months[i]} $year");
        monthRanges.add({
          'start': monthStart,
          'end': monthEnd,
        });
      }
    }

    // Show dialog with dropdown
    String? selected = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            String? tempSelectedMonth;
            return AlertDialog(
              title: const Text("Select Month"),
              content: DropdownButton<String>(
                value: tempSelectedMonth,
                hint: const Text("Select a month"),
                isExpanded: true,
                items: monthOptions.map((String month) {
                  return DropdownMenuItem<String>(
                    value: month,
                    child: Text(month),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    tempSelectedMonth = newValue;
                  });
                },
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(tempSelectedMonth);
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      },
    );

    if (selected != null) {
      int monthIndex = monthOptions.indexOf(selected);
      setSelectedMonth(
        selected,
        start: monthRanges[monthIndex]['start'],
        end: monthRanges[monthIndex]['end'],
      );
    }
  }

String selectedCustomerID="";
String selectedCustomerRegion="";
String selectedCustomerRouteId="";
String selectedCustomerRouteNO="";
String selectedCustomerRouteName="";
String selectedCustomerPrice="";
int selectedCustomerDsrBottles=0;

  getCustomerDsrCount(String custId) async{
    try {
      final doc = await FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .doc(custId) // Pass the document ID of the customer
          .get();

      if (doc.exists) {
        final data = doc.data();
        if (data != null && data.containsKey('DSR_BOTTLES')) {
          selectedCustomerDsrBottles =  (data['DSR_BOTTLES'] as num).toInt();
        }
      }

    } catch (e) {
      print("Error fetching DSR_BOTTLES: $e");

    }
    notifyListeners();
  }
  bool isActivityLogsFilterActive = false;

  Future<void> applyInitalActivityLogs(String callType) async {

    print("activity logs function called" + callType);
    print("toDate: $toDate");
      print("selectedRegion: $selectedRegion");
    print("selectedRoute: $selectedRoute");

    isLoadingFetchactivityLogs = true;
    notifyListeners();

    try {
      // Base query for the collection
      Query<Map<String, dynamic>> collectionRef = db.collection("CUSTOMER_LOGS");


  if (callType != "") {
   collectionRef = collectionRef.where("CALL_TYPE", isEqualTo: callType);
  }

  if(callType == "MARK VACATION"){
    collectionRef = collectionRef.where("VACATION_STATUS", isNotEqualTo: "CANCELLED");
  }


  if (selectedCustomerID != "") {
    print("customer id indd");
    print(selectedCustomerID);
   collectionRef = collectionRef.where("CUSTOMER_ID", isEqualTo: selectedCustomerID);
  }


      if (activityLogsSearchController.text.isNotEmpty) {
        String searchText = activityLogsSearchController.text.trim().toLowerCase();
        print("Applying search filter for: $searchText");
        collectionRef = collectionRef.where(
          "SEARCHABLE_FIELD",
          arrayContainsAny: [searchText],
        );
        isActivityLogsFilterActive = true;
      }

      // Apply date range filters if they exist
      if (fromDate != null) {
        print("Applying search filter for:11111111");

      collectionRef =
            collectionRef.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
        isActivityLogsFilterActive = true;

      }
      if (toDate != null) {
        print("Applying search filter for:222222222");

        // Ensure toDate includes the full day by setting it to 23:59:59
        DateTime endOfDay =
        DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        collectionRef =
            collectionRef.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
        isActivityLogsFilterActive = true;

      }

      // Apply region filter if set
      // Apply region filter if set
      if (selectedPendingTaskRegion.value != null && selectedPendingTaskRegion.value!.isNotEmpty && selectedPendingTaskRegion.value != "Select Region") {

        collectionRef = collectionRef.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
        isActivityLogsFilterActive = true;
        print("Applying search filter for:333333333333");

      }

      // Apply route filter if set
      if (selectedPendingTaskRoute.value != null && selectedPendingTaskRoute.value!.isNotEmpty && selectedPendingTaskRoute.value != "Select Route") {
        collectionRef = collectionRef.where("ROUTE", isEqualTo: selectedPendingTaskRoute.value);
        isActivityLogsFilterActive = true;
        print("Applying search filter for:4444444");

      }


      // Final query with ordering and pagination
      var query = collectionRef
          .orderBy("CREATED_AT", descending: true)
          .limit(activityLogsPageSize);

      // Get the total count of documents matching the filter
      final countQuery = collectionRef.count();
      final snapshot = await countQuery.get();
      activityLogsDocCount = snapshot.count!;
      print("Total documents found with filters ACTIVITY: $activityLogsDocCount");
      notifyListeners();

      // Execute the query
      final value1 = await query.get();
      if (value1.docs.isNotEmpty) {
        print("Fetched ${value1.docs.length} documents with applied filters");
        activityLogsPages.clear();
        activityLogsList.clear();
        filteractivityLogsList.clear();
        activityLogsPages = [value1.docs];
        activityLogsCurrentPageIndex = 1;
        activityLogsLastDocument = value1.docs.last;
        processFetchedActivities(value1.docs);
      } else {
        activityLogsList.clear();
        filteractivityLogsList.clear();


        print("No documents found with the applied filters");
      }
    }
    catch (e) {
      print("Unable to fetch the activities with filters: $e");
    } finally {
      isLoadingFetchactivityLogs = false;
      notifyListeners();
    }
  }
  Future<void> applyInitalActivityLogsAll() async {



    isLoadingFetchactivityLogs = true;
    notifyListeners();

    try {
      // Base query for the collection
      Query<Map<String, dynamic>> collectionRef = db.collection("CUSTOMER_LOGS");




      if (selectedCustomerID != "") {
        print("customer id indd");
        print(selectedCustomerID);
        collectionRef = collectionRef.where("CUSTOMER_ID", isEqualTo: selectedCustomerID);
      }


      if (activityLogsSearchController.text.isNotEmpty) {
        String searchText = activityLogsSearchController.text.trim().toLowerCase();
        print("Applying search filter for: $searchText");
        collectionRef = collectionRef.where(
          "SEARCHABLE_FIELD",
          arrayContainsAny: [searchText],
        );
      }

      // Apply date range filters if they exist
      if (fromDate != null) {
        collectionRef =
            collectionRef.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
      }
      if (toDate != null) {
        // Ensure toDate includes the full day by setting it to 23:59:59
        DateTime endOfDay =
        DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        collectionRef =
            collectionRef.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
      }

      // Apply region filter if set
      // Apply region filter if set
      if (selectedPendingTaskRegion.value != null && selectedPendingTaskRegion.value!.isNotEmpty && selectedPendingTaskRegion.value != "Select Region") {
        collectionRef = collectionRef.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
      }

      // Apply route filter if set
      if (selectedPendingTaskRoute.value != null && selectedPendingTaskRoute.value!.isNotEmpty && selectedPendingTaskRoute.value != "Select Route") {
        collectionRef = collectionRef.where("ROUTE", isEqualTo: selectedPendingTaskRoute.value);
      }


      // Final query with ordering and pagination
      var query = collectionRef
          .orderBy("CREATED_AT", descending: true)
          .limit(activityLogsPageSize);

      // Get the total count of documents matching the filter
      final countQuery = collectionRef.count();
      final snapshot = await countQuery.get();
      activityLogsDocCount = snapshot.count!;
      print("Total documents found with filters ACTIVITY: $activityLogsDocCount");
      notifyListeners();

      // Execute the query
      final value1 = await query.get();
      if (value1.docs.isNotEmpty) {
        print("Fetched ${value1.docs.length} documents with applied filters");
        activityLogsPages.clear();
        activityLogsList.clear();
        filteractivityLogsList.clear();
        activityLogsPages = [value1.docs];
        activityLogsCurrentPageIndex = 1;
        activityLogsLastDocument = value1.docs.last;
        processFetchedActivities(value1.docs);
      } else {
        activityLogsList.clear();
        filteractivityLogsList.clear();


        print("No documents found with the applied filters");
      }
    }
    catch (e) {
      print("Unable to fetch the activities with filters: $e");
    } finally {
      isLoadingFetchactivityLogs = false;
      notifyListeners();
    }
  }
  Future<void> fetchActivityAtPage(int pageIndex, String callType) async {
    if (pageIndex < 0 ||
        pageIndex >= (activityLogsDocCount / activityLogsPageSize).ceil()) {
      return;
    }
    isLoadingFetchactivityLogs = true;
    notifyListeners();

    if (pageIndex < activityLogsPages.length) {
      activityLogsCurrentPageIndex = pageIndex;
      processFetchedActivities(activityLogsPages[pageIndex]);
      isLoadingFetchactivityLogs = false;
      notifyListeners();
      return;
    }

    for (int i = activityLogsPages.length; i <= pageIndex; i++) {
      await fetchNextActivity(callType);
    }

    if (pageIndex < activityLogsPages.length) {
      activityLogsCurrentPageIndex = pageIndex;
      processFetchedActivities(activityLogsPages[pageIndex]);
    }
    isLoadingFetchactivityLogs = false;
    notifyListeners();
  }

  // Future<void> fetchNextActivity(String callType) async {
  //   print("Next activity fetch started");
  //
  //   // Check if we've reached the total number of pages
  //   int totalPages = (activityLogsDocCount / activityLogsPageSize).ceil();
  //   if (activityLogsCurrentPageIndex >= totalPages) {
  //     print("Reached end of pages");
  //     return;
  //   }
  //
  //   isLoadingFetchactivityLogs = true;
  //   notifyListeners();
  //
  //   try {
  //     // Use startAfterDocument to ensure we get the next set of documents
  //     dynamic query = db
  //         .collection("CUSTOMER_LOGS")
  //         .where("CALL_TYPE", isEqualTo: callType)
  //         .orderBy("CREATED_AT", descending: true)
  //         .startAfterDocument(activityLogsLastDocument!)
  //         .limit(activityLogsPageSize);
  //
  //     final value1 = await query.get();
  //
  //     if (value1.docs.isNotEmpty) {
  //       // Add the new page of documents to activityLogsPages
  //       activityLogsPages.add(value1.docs);
  //
  //       // Update the last document for subsequent pagination
  //       activityLogsLastDocument = value1.docs.last;
  //
  //       // Increment current page index
  //       activityLogsCurrentPageIndex++;
  //
  //       // Process the new documents, replacing the existing data
  //       processFetchedActivities(value1.docs);
  //
  //       print(
  //           "Fetched ${value1.docs.length} documents for page $activityLogsCurrentPageIndex");
  //     } else {
  //       print("No more documents to load");
  //     }
  //   } catch (error) {
  //     print("Failed to fetch next activity: $error");
  //   } finally {
  //     isLoadingFetchactivityLogs = false;
  //     notifyListeners();
  //   }
  // }
  Future<void> fetchNextActivity(String callType) async {
    print("Fetching next activity for page ${activityLogsCurrentPageIndex + 1}, callType: $callType");
    int totalPages = (activityLogsDocCount / activityLogsPageSize).ceil();
    print("Total pages: $totalPages, Doc count: $activityLogsDocCount, Page size: $activityLogsPageSize");

    if (activityLogsCurrentPageIndex >= totalPages) {
      print("Reached end of pages");
      return;
    }

    isLoadingFetchactivityLogs = true;
    notifyListeners();

    try {
      dynamic query = db
          .collection("CUSTOMER_LOGS")
          .where("CALL_TYPE", isEqualTo: callType);
      if(callType == "MARK VACATION"){
        query = query.where("VACATION_STATUS", isNotEqualTo: "CANCELLED");
      }
      query = query.orderBy("CREATED_AT", descending: true)
          .startAfterDocument(activityLogsLastDocument!)
          .limit(activityLogsPageSize);

      final value1 = await query.get();
      print("Fetched ${value1.docs.length} documents");

      if (value1.docs.isNotEmpty) {
        activityLogsPages.add(value1.docs);
        activityLogsLastDocument = value1.docs.last;
        activityLogsCurrentPageIndex++;
        print("Updated page index: $activityLogsCurrentPageIndex, Last document: ${activityLogsLastDocument!.id}");
        processFetchedActivities(value1.docs);
      } else {
        print("No more documents to load");
      }
    } catch (error) {
      print("Failed to fetch next activity: $error");
    } finally {
      isLoadingFetchactivityLogs = false;
      notifyListeners();
    }
  }
  void fetchPreviousActivity() {
    print("Previous activity");

    // Ensure we don't go below the first page
    if (activityLogsCurrentPageIndex <= 1) return;

    // Decrement page index
    activityLogsCurrentPageIndex--;

    // Clear existing list
    activityLogsList.clear();
    filteractivityLogsList.clear();

    // If we have the page in our loaded pages, use it
    if (activityLogsPages.isNotEmpty &&
        activityLogsCurrentPageIndex - 1 < activityLogsPages.length) {
      // Update last document to the last document of the previous page
      activityLogsLastDocument = activityLogsPages[activityLogsCurrentPageIndex - 1].last;

      // Process the documents for this page, replacing existing data
      processFetchedActivities(activityLogsPages[activityLogsCurrentPageIndex - 1]);
    }

    notifyListeners();
  }
  // void processFetchedActivities(List<DocumentSnapshot> docs) {
  //
  //   activityLogsList.clear();
  //   filteractivityLogsList.clear();
  //
  //   // Calculate the start serial number
  //   int startSerialNumber = (activityLogsCurrentPageIndex - 1) * activityLogsPageSize + 1;
  //
  //   for (int i = 0; i < docs.length; i++) {
  //     print("Processing document ${i + 1}/${docs.length}");
  //     var doc = docs[i];
  //     Map<String, dynamic> map = doc.data() as Map<String, dynamic>;
  //
  //     // Handle CREATED_AT
  //     String createdAt = "-";
  //     if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
  //       createdAt = (map["CREATED_AT"] as Timestamp).toDate().toString();
  //     }
  //     // Handle CREATED_AT as DateTime
  //     DateTime createdAtDateTime = DateTime.now(); // Default to current time if null
  //     if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
  //       createdAtDateTime = (map["CREATED_AT"] as Timestamp).toDate();
  //     }
  //
  //     // Handle TIME
  //     String formattedTime = "-";
  //     if (map["TIME"] != null && map["TIME"] is String) {
  //       try {
  //         DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
  //         formattedTime = DateFormat('hh:mm a').format(parsedTime);
  //       } catch (e) {
  //         formattedTime = map["TIME"];
  //       }
  //     }
  //
  //     // Handle DATE
  //     String formattedDate = "-";
  //     if (map["DATE"] != null) {
  //       if (map["DATE"] is Timestamp) {
  //         formattedDate = DateFormat('dd-MM-yyyy').format((map["DATE"] as Timestamp).toDate());
  //       } else if (map["DATE"] is String) {
  //         try {
  //           DateTime parsedDate = DateTime.parse(map["DATE"]);
  //           formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //         } catch (e) {
  //           formattedDate = map["DATE"];
  //         }
  //       }
  //     }
  //
  //     // Handle VACATION_FROM
  //     String formattedVacationFromDate = "-";
  //     if (map["VACATION_FROM"] != null) {
  //       if (map["VACATION_FROM"] is Timestamp) {
  //         formattedVacationFromDate = DateFormat('dd-MM-yyyy').format((map["VACATION_FROM"] as Timestamp).toDate());
  //       } else if (map["VACATION_FROM"] is String) {
  //         try {
  //           DateTime parsedDate = DateTime.parse(map["VACATION_FROM"]);
  //           formattedVacationFromDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //         } catch (e) {
  //           formattedVacationFromDate = map["VACATION_FROM"];
  //         }
  //       }
  //     }
  //
  //     // Handle VACATION_TO
  //     String formattedVacationToDate = "-";
  //     if (map["VACATION_TO"] != null) {
  //       if (map["VACATION_TO"] is Timestamp) {
  //         formattedVacationToDate =
  //             DateFormat('dd-MM-yyyy').format((map["VACATION_TO"] as Timestamp).toDate());
  //       } else if (map["VACATION_TO"] is String) {
  //         try {
  //           DateTime parsedDate = DateTime.parse(map["VACATION_TO"]);
  //           formattedVacationToDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //         } catch (e) {
  //           formattedVacationToDate = map["VACATION_TO"];
  //         }
  //       }
  //     }
  //
  //     // Handle SHIFTING_DATE
  //     String shiftedDate = "-";
  //     if (map["SHIFTING_DATE"] != null) {
  //       if (map["SHIFTING_DATE"] is Timestamp) {
  //         shiftedDate = DateFormat('dd-MM-yyyy').format((map["SHIFTING_DATE"] as Timestamp).toDate());
  //       } else if (map["SHIFTING_DATE"] is String) {
  //         try {
  //           DateTime parsedDate = DateTime.parse(map["SHIFTING_DATE"]);
  //           shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //         } catch (e) {
  //           shiftedDate = map["SHIFTING_DATE"];
  //         }
  //       }
  //     }
  //
  //     String formattedNextDeliveryDate = "-";
  //     if (map["VACATION_NEXT_DELIVERY_DATE"] != null) {
  //       if (map["VACATION_NEXT_DELIVERY_DATE"] is Timestamp) {
  //         formattedNextDeliveryDate = DateFormat('dd-MM-yyyy')
  //             .format((map["VACATION_NEXT_DELIVERY_DATE"] as Timestamp).toDate());
  //       } else if (map["VACATION_NEXT_DELIVERY_DATE"] is String) {
  //         try {
  //           DateTime parsedDate = DateTime.parse(map["VACATION_NEXT_DELIVERY_DATE"]);
  //           formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //         } catch (e) {
  //           formattedNextDeliveryDate = map["VACATION_NEXT_DELIVERY_DATE"]; // Fallback if parsing fails
  //         }
  //       }
  //     }
  //
  //
  //     // Counters for products
  //     int newCustomerFiveGallonTotal = 0;
  //     int existingCustomerFiveGallonTotal = 0;
  //     int newCustomerMiniDispenserTotal = 0;
  //     int existingCustomerMiniDispenserTotal = 0;
  //     int bottleRack = 0;
  //     int hotcoolDispenser = 0;
  //     int miniDispenserCount = 0;
  //
  //     // Get customer status
  //     String callType = map["CALL_TYPE"]?.toString().toUpperCase() ?? "EXISTING CUSTOMER";
  //
  //     // Handle FIVE_GALLON_BOTTLE
  //     int fiveGallonCount = 0;
  //     if (map.containsKey("FIVE_GALLON_BOTTLE") && map["FIVE_GALLON_BOTTLE"] is Map) {
  //       var fiveGallonData = map["FIVE_GALLON_BOTTLE"] as Map;
  //       fiveGallonCount = int.tryParse(fiveGallonData["TOTAL_COUNT"]?.toString() ?? "0") ?? 0;
  //       if (callType == "NEW CUSTOMER") {
  //         newCustomerFiveGallonTotal += fiveGallonCount;
  //       } else {
  //         existingCustomerFiveGallonTotal += fiveGallonCount;
  //       }
  //     }
  //
  //     // Handle PRODUCTS
  //     if (map.containsKey("PRODUCTS") && map["PRODUCTS"] is Map) {
  //       var products = map["PRODUCTS"] as Map;
  //       products.forEach((key, value) {
  //         String lowerKey = key.toString().toLowerCase();
  //         if (value is Map && value.containsKey("QUANTITY")) {
  //           int quantity = int.tryParse(value["QUANTITY"]?.toString() ?? "0") ?? 0;
  //
  //           // Mini Dispenser
  //           if (lowerKey.contains("mini") && lowerKey.contains("dispenser")) {
  //             miniDispenserCount = quantity;
  //             if (callType == "NEW CUSTOMER") {
  //               newCustomerMiniDispenserTotal += quantity;
  //             } else {
  //               existingCustomerMiniDispenserTotal += quantity;
  //             }
  //           }
  //           // Hot and Cool Dispenser
  //           else if (lowerKey.contains("hot") && lowerKey.contains("cool")) {
  //             hotcoolDispenser = quantity;
  //           }
  //           // Bottle Rack
  //           else if (lowerKey.contains("bottle") && lowerKey.contains("rack")) {
  //             bottleRack = quantity;
  //           }
  //         }
  //       });
  //     }
  //
  //     // Handle DELIVERY_DATE
  //     String deliveryDate = "-";
  //     if (map["DELIVERY_DATE"] != null) {
  //       deliveryDate = map["DELIVERY_DATE"]?.toString() ?? "-"; // Fixed typo: DELIVARY_DATE
  //     }
  //
  //     // Handle URGENT_ORDER
  //     bool isUrgentOrder = map["URGENT_ORDER"]?.toString().toLowerCase() == "yes";
  //
  //     // Handle PRODUCTS for SelectedProduct
  //     List<SelectedProduct> selectedProductsForCC = [];
  //     if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
  //       Map<String, dynamic> productsMap = Map<String, dynamic>.from(map["PRODUCTS"]);
  //       productsMap.forEach((productId, productData) {
  //         if (productData is Map) {
  //           selectedProductsForCC.add(
  //             SelectedProduct.fromMap(productId, Map<String, dynamic>.from(productData)),
  //           );
  //         }
  //       });
  //     }
  //
  //     // Handle image
  //     String? imageUrl;
  //     Uint8List? imageBytes;
  //     if (map["image"] != null) {
  //       try {
  //         if (map["image"] is Blob) {
  //           imageBytes = (map["image"] as Blob).bytes;
  //         } else if (map["image"] is String) {
  //           imageUrl = map["image"];
  //         }
  //       } catch (e) {
  //         print("Error handling image data: $e");
  //       }
  //     }
  //
  //     // Handle PHONE_ORDER_DELIVERY_DATE
  //     String phoneOrderDeliveryDate = "-";
  //     if (map["PHONE_ORDER_DELIVERY_DATE"] != null && map["PHONE_ORDER_DELIVERY_DATE"] is Timestamp) {
  //       phoneOrderDeliveryDate = (map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp).toDate().toString();
  //     }
  //
  //     // Handle other fields with null safety
  //     String calledStatus = map["CALLED_STATUS"]?.toString() ?? "-";
  //     String calledBy = map["CALLED_BY"]?.toString() ?? "-";
  //     String calledDate = map["CALLED_DATE"]?.toString() ?? "-";
  //     String calledTime = map["CALLED_TIME"]?.toString() ?? "-";
  //     String subIssue = map["SUB_ISSUE"]?.toString() ?? "-";
  //     String subDetaiIssue = map["SUB_DETAILS_ISSUE"]?.toString() ?? "-";
  //     String mainIssue = map["MAIN_ISSUE"]?.toString() ?? "-";
  //     String phoneOrderStatus = map["PHONE_ORDER_STATUS"]?.toString() ?? "-";
  //     String phoneOrderPaymentStatus = map["PHONE_ORDER_PAYMENT_STATUS"]?.toString() ?? "-";
  //     double shiftLocLat =(map["SHIFTED_STREET_LAT"]) ??0;
  //     double shiftLocLong =(map["SHIFTED_STREET_LONG"]) ??0;
  //     String shiftedStatus = map["SHIFTED_STATUS"]?.toString() ?? "-";
  //     String addedByRegion = map["ADDED_BY_REGION"]?.toString() ?? "-";
  //     String addedByRoute = map["ADDED_BY_ROUTE"]?.toString() ?? "-";
  //     String addedByCustomerType = map["ADDED_BY_CUSTOMER_TYPE"]?.toString() ?? "-";
  //     String addedByCustomerName = map["ADDED_BY_CUSTOMER_NAME"]?.toString() ?? "-";
  //     String addedByBuildingName = map["ADDED_BY_BUILDING_NAME"]?.toString() ?? "-";
  //
  //
  //     print(phoneOrderPaymentStatus+"assssssssdddwwwwwwwwwwwwww");
  //
  //     // Add to activityLogsList
  //     activityLogsList.add(ActivityModel(
  //       startSerialNumber + i,
  //       doc.id,
  //       map["CALL_TYPE"]?.toString() ?? "-",
  //       map["COMPLAINT_BRIEF"]?.toString() ?? "-",
  //       createdAt,
  //       map["CUSTOMER_ID"]?.toString() ?? "-",
  //       map["CUSTOMER_MESSAGE"]?.toString() ?? "-",
  //       map["CUSTOMER_NAME"]?.toString() ?? "-",
  //         map["CUSTOMER_PHONE_NUMBERS"],
  //       map["REGION"]?.toString() ?? "-",
  //       map["ROUTE"]?.toString() ?? "-",
  //       formattedDate,
  //       map["FORWARDED_BY_ID"]?.toString() ?? "-",
  //       map["ADDED_BY_NAME"]?.toString() ?? "-",
  //       map["ISSUE"]?.toString() ?? "-",
  //       map["ROLE"]?.toString() ?? "-",
  //       formattedTime,
  //       map["BUILDING_NAME"]?.toString() ?? "-",
  //       map["CUSTOMER_CATEGORY"]?.toString() ?? "-",
  //       map["DELIVARY_DAY"]?.toString() ?? "-",
  //       map["FLOOR"]?.toString() ?? "-",
  //       map["ROOM_NUMBER"]?.toString() ?? "-",
  //       formattedVacationFromDate,
  //       formattedVacationToDate,
  //       map["ASSIGNED_TO"]?.toString() ?? "-",
  //       map["DELIVERY_DAY"]?.toString() ?? "-",
  //       map["DSR_IN_SHIFT"]?.toString() ?? "-",
  //       map["LAND_MARK"]?.toString() ?? "-",
  //       shiftedDate,
  //       map["SHIFTED_BUILDING_NAME"]?.toString() ?? "-",
  //       map["SHIFTED_BUILDING_NUMBER"]?.toString() ?? "-",
  //       map["SHIFTED_FLOOR"]?.toString() ?? "-",
  //       map["SHIFTED_LAND_MARK"]?.toString() ?? "-",
  //       map["SHIFTED_ROOM_NUMBER"]?.toString() ?? "-",
  //       map["SHIFTED_STREET_NAME"]?.toString() ?? "-",
  //       map["SHIFTED_REGION"]?.toString() ?? "-",
  //       map["SHIFTED_ROUTE"]?.toString() ?? "-",
  //       map["DSR_BOTTLES"]?.toString() ?? "-",
  //       map["LOCATION"]?.toString() ?? "-",
  //       map["STREET_NAME"]?.toString() ?? "-",
  //       map["MAIN_ROAD"]?.toString() ?? "-",
  //       fiveGallonCount.toString(),
  //       miniDispenserCount.toString(),
  //       bottleRack.toString(),
  //       hotcoolDispenser.toString(),
  //       deliveryDate,
  //       map["CUSTOMER_STATUS"]?.toString() ?? "-",
  //         formattedNextDeliveryDate,
  //       imageBytes,
  //       map["PAYMENT_TYPE"]?.toString() ?? "-",
  //       map["REQUIRED_BOTTLES"] ?? 0,
  //       map["NEW_REGION"]?.toString() ?? "-",
  //       map["NEW_ROUTE"]?.toString() ?? "-",
  //       map["NEW_CUSTOMERCATEGORY"]?.toString() ?? "-",
  //       map["NEW_BUILDINGNAME"]?.toString() ?? "-",
  //       map["NEW_CUSTOMERNAME"]?.toString() ?? "-",
  //       selectedProductsForCC,
  //       isUrgentOrder,
  //       phoneOrderDeliveryDate,
  //       calledStatus,
  //       calledBy,
  //       calledDate,
  //       calledTime,
  //       subIssue,
  //       subDetaiIssue,
  //       mainIssue,
  //         createdAtDateTime,
  //         phoneOrderStatus,
  //         phoneOrderPaymentStatus,
  //       map["CUSTOMER_PHONE"],
  //       map["SHIFTING_LOCATION"]?.toString()??"No Location selected",
  //       map["CANCELLATION_REASON"]??"",
  //       shiftLocLat,
  //       shiftLocLong,
  //         shiftedStatus,
  //       addedByRegion,
  //       addedByRoute,
  //       addedByCustomerType,
  //       addedByCustomerName,
  //       addedByBuildingName,
  //       map["VACATION_STATUS"]?.toString()??"",
  //
  //
  //
  //     ));
  //     final data = doc.data();
  //     print("Document ID: ${doc.id}, CUSTOMER_PHONE_NUMBERS: ${data != null ? map['CUSTOMER_PHONE_NUMBERS'] ?? 'null' : 'no data'}");
  //     print("Processed document: ${map["CUSTOMER_ID"] ?? "Unknown"}");
  //   }
  //
  //   filteractivityLogsList = List.from(activityLogsList);
  //
  //   //
  //   // print(ThreeitemfilteractivityLogsList.length.toString()+"1111111111111111111111");
  //   notifyListeners();
  // }
  void processFetchedActivities(List<DocumentSnapshot> docs) {
    print("Processing ${docs.length} documents for page $activityLogsCurrentPageIndex");
    activityLogsList.clear();
    filteractivityLogsList.clear();

    int startSerialNumber = (activityLogsCurrentPageIndex - 1) * activityLogsPageSize + 1;

    for (int i = 0; i < docs.length; i++) {
      print("Processing document ${i + 1}/${docs.length}, ID: ${docs[i].id}");
      var doc = docs[i];
      final data = doc.data() as Map<String, dynamic>?;

      if (data == null) {
        print("Document ${doc.id} has no data, skipping...");
        continue;
      }

      try {
        // Handle CREATED_AT
        String createdAt = "-";
        if (data["CREATED_AT"] != null && data["CREATED_AT"] is Timestamp) {
          createdAt = (data["CREATED_AT"] as Timestamp).toDate().toString();
        }
        DateTime createdAtDateTime = DateTime.now();
        if (data["CREATED_AT"] != null && data["CREATED_AT"] is Timestamp) {
          createdAtDateTime = (data["CREATED_AT"] as Timestamp).toDate();
        }

        // Handle CUSTOMER_PHONE_NUMBERS
        List<String> customerPhoneNumbers = [];
        final phoneNumbers = data["CUSTOMER_PHONE_NUMBERS"];
        print("CUSTOMER_PHONE_NUMBERS: $phoneNumbers, Type: ${phoneNumbers.runtimeType}");
        if (phoneNumbers != null) {
          if (phoneNumbers is List) {
            customerPhoneNumbers = List<String>.from(phoneNumbers.map((e) => e.toString()));
          } else if (phoneNumbers is String) {
            customerPhoneNumbers = phoneNumbers.isNotEmpty ? [phoneNumbers] : [];
          }
        }

        // Handle other fields (e.g., TIME, DATE, etc.)
        String formattedTime = "-";
        if (data["TIME"] != null && data["TIME"] is String) {
          try {
            DateTime parsedTime = DateTime.parse("2000-01-01 ${data["TIME"]}");
            formattedTime = DateFormat('hh:mm a').format(parsedTime);
          } catch (e) {
            formattedTime = data["TIME"].toString();
          }
        }

        String formattedDate = "-";
        if (data["DATE"] != null) {
          if (data["DATE"] is Timestamp) {
            formattedDate = DateFormat('dd-MM-yyyy').format((data["DATE"] as Timestamp).toDate());
          } else if (data["DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(data["DATE"]);
              formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedDate = data["DATE"].toString();
            }
          }
        }

        // Handle VACATION_FROM
        String formattedVacationFromDate = "-";
        if (data["VACATION_FROM"] != null) {
          if (data["VACATION_FROM"] is Timestamp) {
            formattedVacationFromDate = DateFormat('dd-MM-yyyy').format((data["VACATION_FROM"] as Timestamp).toDate());
          } else if (data["VACATION_FROM"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(data["VACATION_FROM"]);
              formattedVacationFromDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedVacationFromDate = data["VACATION_FROM"].toString();
            }
          }
        }

        // Handle VACATION_TO
        String formattedVacationToDate = "-";
        DateTime? vacationTo;
        if (data["VACATION_TO"] != null) {
          if (data["VACATION_TO"] is Timestamp) {
            vacationTo = (data["VACATION_TO"] as Timestamp).toDate();
            formattedVacationToDate = DateFormat('dd-MM-yyyy').format((data["VACATION_TO"] as Timestamp).toDate());
          } else if (data["VACATION_TO"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(data["VACATION_TO"]);
              vacationTo = parsedDate;
              formattedVacationToDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedVacationToDate = data["VACATION_TO"].toString();
            }
          }
        }

        // Handle SHIFTING_DATE
        String shiftedDate = "-";
        if (data["SHIFTING_DATE"] != null) {
          if (data["SHIFTING_DATE"] is Timestamp) {
            shiftedDate = DateFormat('dd-MM-yyyy').format((data["SHIFTING_DATE"] as Timestamp).toDate());
          } else if (data["SHIFTING_DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(data["SHIFTING_DATE"]);
              shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              shiftedDate = data["SHIFTING_DATE"].toString();
            }
          }
        }

        DateTime? returnDate;
        if (data["RETURN_DATE"] != null) {
          if (data["RETURN_DATE"] is Timestamp) {
            returnDate = (data["RETURN_DATE"] as Timestamp).toDate();
          } else if (data["RETURN_DATE"] is String) {
            try {
              returnDate = DateTime.parse(data["RETURN_DATE"]);
            } catch (e) {
              returnDate = null;
            }
          }
        }


        String formattedNextDeliveryDate = "-";
        if (data["VACATION_NEXT_DELIVERY_DATE"] != null) {
          if (data["VACATION_NEXT_DELIVERY_DATE"] is Timestamp) {
            formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format((data["VACATION_NEXT_DELIVERY_DATE"] as Timestamp).toDate());
          } else if (data["VACATION_NEXT_DELIVERY_DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(data["VACATION_NEXT_DELIVERY_DATE"]);
              formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedNextDeliveryDate = data["VACATION_NEXT_DELIVERY_DATE"].toString();
            }
          }
        }

        // Handle products and counters
        int newCustomerFiveGallonTotal = 0;
        int existingCustomerFiveGallonTotal = 0;
        int newCustomerMiniDispenserTotal = 0;
        int existingCustomerMiniDispenserTotal = 0;
        int bottleRack = 0;
        int hotcoolDispenser = 0;
        int miniDispenserCount = 0;

        String callType = data["CALL_TYPE"]?.toString().toUpperCase() ?? "EXISTING CUSTOMER";

        int fiveGallonCount = 0;
        if (data.containsKey("FIVE_GALLON_BOTTLE") && data["FIVE_GALLON_BOTTLE"] is Map) {
          var fiveGallonData = data["FIVE_GALLON_BOTTLE"] as Map;
          fiveGallonCount = int.tryParse(fiveGallonData["TOTAL_COUNT"]?.toString() ?? "0") ?? 0;
          if (callType == "NEW CUSTOMER") {
            newCustomerFiveGallonTotal += fiveGallonCount;
          } else {
            existingCustomerFiveGallonTotal += fiveGallonCount;
          }
        }

        if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
          var products = data["PRODUCTS"] as Map;
          products.forEach((key, value) {
            String lowerKey = key.toString().toLowerCase();
            if (value is Map && value.containsKey("QUANTITY")) {
              int quantity = int.tryParse(value["QUANTITY"]?.toString() ?? "0") ?? 0;
              if (lowerKey.contains("mini") && lowerKey.contains("dispenser")) {
                miniDispenserCount = quantity;
                if (callType == "NEW CUSTOMER") {
                  newCustomerMiniDispenserTotal += quantity;
                } else {
                  existingCustomerMiniDispenserTotal += quantity;
                }
              } else if (lowerKey.contains("hot") && lowerKey.contains("cool")) {
                hotcoolDispenser = quantity;
              } else if (lowerKey.contains("bottle") && lowerKey.contains("rack")) {
                bottleRack = quantity;
              }
            }
          });
        }

        String deliveryDate = data["DELIVERY_DATE"]?.toString() ?? "-";
        bool isUrgentOrder = data["URGENT_ORDER"]?.toString().toLowerCase() == "yes";

        List<SelectedProduct> selectedProductsForCC = [];
        if (data["PRODUCTS"] != null && data["PRODUCTS"] is Map) {
          Map<String, dynamic> productsMap = Map<String, dynamic>.from(data["PRODUCTS"]);
          productsMap.forEach((productId, productData) {
            if (productData is Map) {
              selectedProductsForCC.add(
                SelectedProduct.fromMap(productId, Map<String, dynamic>.from(productData)),
              );
            }
          });
        }

        String? imageUrl;
        Uint8List? imageBytes;
        if (data["image"] != null) {
          try {
            if (data["image"] is Blob) {
              imageBytes = (data["image"] as Blob).bytes;
            } else if (data["image"] is String) {
              imageUrl = data["image"];
            }
          } catch (e) {
            print("Error handling image data: $e");
          }
        }

        String phoneOrderDeliveryDate = "-";
        if (data["PHONE_ORDER_DELIVERY_DATE"] != null && data["PHONE_ORDER_DELIVERY_DATE"] is Timestamp) {
          phoneOrderDeliveryDate = (data["PHONE_ORDER_DELIVERY_DATE"] as Timestamp).toDate().toString();
        }


        // Handle SCHEDULED DATE
        String rescheduledDate = "-";
        if (data["PHONE_ORDER_SCHEDULED_DATE"] != null && data["PHONE_ORDER_SCHEDULED_DATE"] != null) {
          if (data["PHONE_ORDER_SCHEDULED_DATE"] is Timestamp) {
            rescheduledDate = DateFormat('dd-MM-yyyy')
                .format((data["PHONE_ORDER_SCHEDULED_DATE"] as Timestamp).toDate());
          } else if (data["PHONE_ORDER_SCHEDULED_DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(data["PHONE_ORDER_SCHEDULED_DATE"]);
              rescheduledDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              rescheduledDate = data["PHONE_ORDER_SCHEDULED_DATE"];
            }
          }
        }
        String cancelledOrderStatus = data["CANCELLED_ORDER_STATUS"]?.toString() ?? "-";

        Map<String, dynamic>? productReturnData;
        if (data["PRODUCT_RETURN_DATA"] != null && data["PRODUCT_RETURN_DATA"] is Map) {
          productReturnData = Map<String, dynamic>.from(data["PRODUCT_RETURN_DATA"]);
          // Ensure nested structure is preserved
          if (productReturnData!['fiveGallonBottle'] != null && productReturnData!['fiveGallonBottle'] is Map) {
            productReturnData!['fiveGallonBottle'] = Map<String, dynamic>.from(productReturnData!['fiveGallonBottle']);
          }
          if (productReturnData!['products'] != null && productReturnData!['products'] is Map) {
            productReturnData!['products'] = Map<String, dynamic>.from(productReturnData!['products']);
          }
        }

        // Handle image
        Uint8List? transactionBytes;
        if (data["TRANSACTION_IMAGE"] != null) {
          try {
            if (data["TRANSACTION_IMAGE"] is Blob) {
              transactionBytes = (data["TRANSACTION_IMAGE"] as Blob).bytes;
            }
          } catch (e) {
            print("Error handling image data: $e");
          }
        }

        // Add to activityLogsList
        activityLogsList.add(ActivityModel(
          startSerialNumber + i,
          doc.id,
          callType,
          data["COMPLAINT_BRIEF"]?.toString() ?? "-",
          createdAt,
          data["CUSTOMER_ID"]?.toString() ?? "-",
          data["CUSTOMER_MESSAGE"]?.toString() ?? "-",
          data["CUSTOMER_NAME"]?.toString() ?? "-",
          data["CUSTOMER_WHATSAP"]?.toString() ?? "-",
          customerPhoneNumbers,
          data["REGION"]?.toString() ?? "-",
          data["ROUTE"]?.toString() ?? "-",
          formattedDate,
          data["FORWARDED_BY_ID"]?.toString() ?? "-",
          data["ADDED_BY_NAME"]?.toString() ?? "-",
          data["ISSUE"]?.toString() ?? "-",
          data["ROLE"]?.toString() ?? "-",
          formattedTime,
          data["BUILDING_NAME"]?.toString() ?? "-",
          data["CUSTOMER_CATEGORY"]?.toString() ?? "-",
          data["DELIVARY_DATE"]?.toString() ?? "-",
          data["FLOOR"]?.toString() ?? "-",
          data["ROOM_NUMBER"]?.toString() ?? "-",
          formattedVacationFromDate,
          formattedVacationToDate,
            vacationTo,
          data["ASSIGNED_TO"]?.toString() ?? "-",
          List<String>.from(data["ASSIGNED_STAFF_NAME"] ?? []),
          List<String>.from(data["DELIVERY_DAYS"] ?? []),

          data["DELIVERY_DAY"]?.toString() ?? "-",
          data["DSR_IN_SHIFT"]?.toString() ?? "-",
          data["LAND_MARK"]?.toString() ?? "-",
          shiftedDate,
          data["SHIFTED_BUILDING_NAME"]?.toString() ?? "-",
          data["SHIFTED_BUILDING_NUMBER"]?.toString() ?? "-",
          data["SHIFTED_FLOOR"]?.toString() ?? "-",
          data["SHIFTED_LAND_MARK"]?.toString() ?? "-",
          data["SHIFTED_ROOM_NUMBER"]?.toString() ?? "-",
          data["SHIFTED_STREET_NAME"]?.toString() ?? "-",
          data["SHIFTED_REGION"]?.toString() ?? "-",
          data["SHIFTED_ROUTE"]?.toString() ?? "-",
          data["DSR_BOTTLES"]?.toString() ?? "-",
          data["LOCATION"]?.toString() ?? "-",
          data["STREET_NAME"]?.toString() ?? "-",
          data["MAIN_ROAD"]?.toString() ?? "-",
          fiveGallonCount.toString(),
          miniDispenserCount.toString(),
          bottleRack.toString(),
          hotcoolDispenser.toString(),
          deliveryDate,
          data["CUSTOMER_STATUS"]?.toString() ?? "-",
          formattedNextDeliveryDate,
          imageBytes,
          data["PAYMENT_TYPE"]?.toString() ?? "-",
          _parseToInt(data["REQUIRED_BOTTLES"]),
          data["NEW_REGION"]?.toString() ?? "-",
          data["NEW_ROUTE"]?.toString() ?? "-",
          data["NEW_CUSTOMERCATEGORY"]?.toString() ?? "-",
          data["NEW_BUILDINGNAME"]?.toString() ?? "-",
          data["NEW_CUSTOMERNAME"]?.toString() ?? "-",
          selectedProductsForCC,
          isUrgentOrder,
          phoneOrderDeliveryDate,
          data["CALLED_STATUS"]?.toString() ?? "-",
          data["CALLED_BY"]?.toString() ?? "-",
          data["CALLED_DATE"]?.toString() ?? "-",
          data["CALLED_TIME"]?.toString() ?? "-",
          data["SUB_ISSUE"]?.toString() ?? "-",
          data["SUB_DETAILS_ISSUE"]?.toString() ?? "-",
          data["MAIN_ISSUE"]?.toString() ?? "-",
          createdAtDateTime,
          data["PHONE_ORDER_STATUS"]?.toString() ?? "-",
          data["PHONE_ORDER_PAYMENT_STATUS"]?.toString() ?? "-",
          data["CUSTOMER_PHONE"]?.toString() ?? "-",
          data["SHIFTING_LOCATION"]?.toString() ?? "No Location selected",
          data["CANCELLATION_REASON"]?.toString() ?? "",
          data["SHIFTED_STREET_LAT"] ?? 0.0,
          data["SHIFTED_STREET_LONG"] ?? 0.0,
          data["SHIFTED_STATUS"]?.toString() ?? "-",
          data["ADDED_BY_REGION"]?.toString() ?? "-",
          data["ADDED_BY_ROUTE"]?.toString() ?? "-",
          data["ADDED_BY_CUSTOMER_TYPE"]?.toString() ?? "-",
          data["ADDED_BY_CUSTOMER_NAME"]?.toString() ?? "-",
          data["ADDED_BY_BUILDING_NAME"]?.toString() ?? "-",
          data["ADDED_BY_BUILDING_NUMBER"]?.toString() ?? "-",
          data["VACATION_STATUS"]?.toString() ?? "",
          data["COMPLAINT_STATUS"]?.toString() ?? "",
            rescheduledDate,
            data["DSR_BOTTLES"]??0,
            data["ATTENDED_BY"]??"",
            cancelledOrderStatus,


          data["ASSIGNED_ROUTE"]?.toString() ?? "",
          data["RETURN_STATUS"]?.toString() ?? "PENDING",
            productReturnData,
          data['CALL_TYPE_STATUS'] ?? "PENDING",
            transactionBytes,
            returnDate,
          data["remark"]?.toString() ??"-",
          data["SELECTED_CHANNEL"]?.toString() ??"-",
            data["ORDERED_PRODUCTS"] ?? {},
          data["BUILDING_NUMBER"]?.toString() ??"-",
          data["BUILDING_LOCATION"]?.toString() ??"-",
          data["EMAIL_ID"]?.toString() ??"-",
          data["CUSTOMER_PRICE"] ??0,

          data["DND_STATUS"]?.toString() ?? "-",
          data["CURRENT_SUPPLIER"]?.toString() ?? "-",
          data["ADDED_BY_DSR"] ??0,
          data["NEW_CONNECTION_ADDED_BY"]?.toString() ??"-",
          data["ADDED_BY_CUSTOMER_PHONE"]?.toString() ??"-",
          data["ADDED_BY_FLOOR_NUMBER"]?.toString() ??"-",
          data["ADDED_BY_ROOM_NUMBER"]?.toString() ??"-",
          data["ADDED_BY_SERVICE_DAY"]?.toString() ??"-",

          data["WEEKLY_CONSUMPTION"]?.toString() ??"-",
          data["ADDED_BY_BUILDING_LOCATION"]?.toString() ??"-",
          data["ADDED_ADMIN_TYPE"]?.toString() ??"-",

          data["CREDIT_LIMIT"]?.toString() ??"-",
          data["PAYMENT_TERM"]?.toString() ??"-",
          data["PAYMENT_MODE"]?.toString() ??"-",
          data["CREDIT_CUSTOMER"]?.toString() ??"-",








        ));

        print("Processed document: ${data["CUSTOMER_ID"] ?? "Unknown"}");
      } catch (e) {
        print("Error processing document ${doc.id}: $e");
        continue; // Continue processing other documents
      }
    }

    filteractivityLogsList = List.from(activityLogsList);
    print("Processed ${activityLogsList.length} activities");
    notifyListeners();
  }

clearCancelCt(){
  cancellationReasonCt.clear();
  vacationCancellationReasonCt.clear();
  customerMessageCt.clear();
  notifyListeners();
}
  TextEditingController cancellationReasonCt = TextEditingController();
  TextEditingController vacationCancellationReasonCt = TextEditingController();
  TextEditingController customerMessageCt = TextEditingController();

  Future<void> cancelPhoneOrderByCustomerCare(String docID,int index,BuildContext context) async {
    HashMap<String, Object> phoneOrderMap = HashMap();


    final prefs = await SharedPreferences.getInstance();
    String agentID = prefs.getString('id') ?? 'Unknown';
    String agentName = prefs.getString('user_name') ?? 'Unknown';
    String? agentDesignation = prefs.getString('Designation');

    phoneOrderMap["CANCELLED_BY_ID"]=agentID;
    phoneOrderMap["CANCELLED_BY_NAME"]=agentName;
    phoneOrderMap["CANCELLED_BY_DESIGNATION"]=agentDesignation!;
    phoneOrderMap["PHONE_ORDER_STATUS"]="CANCELLED";
    phoneOrderMap["CANCELLED_DATE"]=DateTime.now();
    // phoneOrderMap["CALL_TYPE"]="CANCELLED_ORDER";
    phoneOrderMap["CANCELLATION_REASON"]=cancellationReasonCt.text;
    phoneOrderMap["REASON"]=cancellationReasonCt.text;
    phoneOrderMap["CUSTOMER_MESSAGE"]=customerMessageCt.text;
    phoneOrderMap["CANCELLED_DATE"]=FieldValue.serverTimestamp();
    phoneOrderMap["CANCELLED_DATE_MILLIS"]=DateTime.now().microsecondsSinceEpoch;
print(docID);
print("docIDdocIDdocID");
    ThreeitemfilteractivityLogsList[index].phoneOrderDeliveryStatus= "CANCELLED" ;
      db.collection("CUSTOMER_LOGS").doc(docID).set(phoneOrderMap,SetOptions(merge: true));
    db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(docID).set(phoneOrderMap,SetOptions(merge: true));
    db.collection("CUSTOMER_CARE_LOGS").doc(docID).set(phoneOrderMap,SetOptions(merge: true));
    db.collection("PHONE_ORDERS").doc(docID).set(phoneOrderMap,SetOptions(merge: true));
    addToCustomerOrders(docID,'cancelled',);
    finish(context);
notifyListeners();

  }

  Future<void> cancelVacationByCustomerCare(String docID,int index,BuildContext context, String customerId) async {
    HashMap<String, Object> phoneOrderMap = HashMap();

    final pro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final prefs = await SharedPreferences.getInstance();
    String agentID = prefs.getString('id') ?? 'Unknown';
    String agentName = prefs.getString('user_name') ?? 'Unknown';
    String? agentDesignation = prefs.getString('Designation');

    phoneOrderMap["CANCELLED_BY_ID"]=agentID;
    phoneOrderMap["CANCELLED_BY_NAME"]=agentName;
    phoneOrderMap["CANCELLED_BY_DESIGNATION"]=agentDesignation!;
    phoneOrderMap["VACATION_STATUS"]="CANCELLED";
    phoneOrderMap["CUSTOMER_STATUS"]="ACTIVE";
    // phoneOrderMap["CALL_TYPE"]="CANCELLED_ORDER";
    phoneOrderMap["CANCELLATION_REASON"]=vacationCancellationReasonCt.text;
    phoneOrderMap["REASON"]=vacationCancellationReasonCt.text;
    // phoneOrderMap["CUSTOMER_MESSAGE"]=customerMessageCt.text;
    phoneOrderMap["CANCELLED_DATE"]=FieldValue.serverTimestamp();
    phoneOrderMap["CANCELLED_DATE_MILLIS"]=DateTime.now().microsecondsSinceEpoch;
print(docID);
print("docIDdocIDdocID");
    ThreeitemfilteractivityLogsList[index].vacationStatus= "CANCELLED" ;
      db.collection("CUSTOMER_LOGS").doc(docID).set(phoneOrderMap,SetOptions(merge: true));
    db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(docID).set(phoneOrderMap,SetOptions(merge: true));
    // Delete from CUSTOMER_CARE_LOGS when vacation is cancelled
    db.collection("CUSTOMER_CARE_LOGS").doc(docID).delete();
    db.collection("CUSTOMERS").doc(customerId).set({"CUSTOMER_STATUS" : "ACTIVE",'VACATION_STATUS': 'NO',},SetOptions(merge: true));
    pro.customerDetailsForExistingCustomer!["CUSTOMER_STATUS"] = "ACTIVE";
    finish(context);
notifyListeners();

  }

  void resetActivityLogsFilters() {
    print("======= RESETTING FILTERS =======");

    // Reset date filters
    fromDate = null;
    toDate = null;
    selectedWeek = "Select Week";
    selectedMonth = "Select Month";

    // Reset region and route selections
    selectedActivityRegion.value = null;
    selectedActivityRoute.value = null;
    selectedPendingTaskRegion.value=null;
    selectedPendingTaskRoute.value=null;
    routeList.clear();

    // Clear search text
    activityLogsSearchController.clear();
    selectedActivityComplaint.value = null;

    // Reset pagination
    activityLogsLastDocument = null;
    activityLogsPages.clear();
    activityLogsCurrentPageIndex = -1;

    // Reset counters
    activityLogsDocCount = 0;

    // Clear lists
    activityLogsList.clear();
    filteractivityLogsList.clear();

    print("All activity filters have been reset");


    notifyListeners();
    print("======= RESET COMPLETE =======");
  }

  // Reschedule order in Firestore
  Future<void> rescheduleOrder(String logId, String newDate, String message,BuildContext context,int index,DateTime parsedDate) async {
    try {
      print(parsedDate);
      print("parsedDateparsedDate");
      Map<String,dynamic>map={};
      final prefs = await SharedPreferences.getInstance();

      String agentID = prefs.getString('id') ?? 'Unknown';
      String agentName = prefs.getString('user_name') ?? 'Unknown';
      String? agentDesignation = prefs.getString('Designation');


      map["PHONE_ORDER_RESCHEDULED_DATE"] = newDate;
      map["PHONE_ORDER_RESCHEDULED_DATE_TIME"] = parsedDate;
      map["CUSTOMER_MESSAGE"] = message;
      map["PHONE_ORDER_STATUS"] = "Rescheduled";
      map["RESCHEDULED_BY"] = agentID;
      map["RESCHEDULED_BY_NAME"] = agentName;
      map["RESCHEDULED_BY_DESIGNATION"] = agentDesignation;

      map['DELIVERY_DATE'] = newDate;
      map['DELIVERY_DATE_MILLIES'] = parsedDate;
      map['PHONE_ORDER_DELIVERY_DATE'] = parsedDate;
      map['updatedAt'] = newDate;


      db.collection('CUSTOMER_LOGS').doc(logId).set(map, SetOptions(merge: true));
      db.collection('CUSTOMER_CARE_LOGS').doc(logId).set(map, SetOptions(merge: true));
      db.collection('CUSTOMER_CARE_PENDING_TASKS').doc(logId).set(map, SetOptions(merge: true));
      db.collection('PHONE_ORDERS').doc(logId).set(map, SetOptions(merge: true));
        ThreeitemfilteractivityLogsList[index].deliveryDate= newDate ;
        ThreeitemfilteractivityLogsList[index].phoneOrderDeliveryStatus= "Rescheduled" ;
      addToCustomerOrders(logId,'Rescheduled');
      finish(context);
      print("Rescheduled log $logId to $newDate with message $message");
    } catch (e) {
      print("Error rescheduling order: $e");
    }
    notifyListeners();
  }

  addToCustomerOrders(String key,String from,) async {
    try {
      HashMap<String, Object> orderMap = HashMap();
      final now = Timestamp.fromDate(DateTime.now());
      if(from == "Rescheduled"){
        orderMap["RESCHEDULED_DATE"] = now;
        orderMap["ORDER_STATUS"] = "Rescheduled";
      }
      else if(from == "cancelled"){
        orderMap["CANCELLED_DATE"] = now;
        orderMap["ORDER_STATUS"] = "CANCELLED";
      }

      await  db.collection("ORDERS").doc(key).set(orderMap, SetOptions(merge: true));
      notifyListeners();
    }
    catch(e){
      debugPrint("failed to add to orders :$e");
      notifyListeners();
    }
  }


  Future<void> rescheduleOrderForTableRechedule(String logId, String newDate, String message,BuildContext context,int index,) async {
    try {
      final pendingTasksProvider = Provider.of<PendingTasksProvider>(context, listen: false);

      print(logId);
      print("logId");
      Map<String,dynamic>map={};
      final prefs = await SharedPreferences.getInstance();

      String agentID = prefs.getString('id') ?? 'Unknown';
      String agentName = prefs.getString('user_name') ?? 'Unknown';
      String? agentDesignation = prefs.getString('Designation');

      print(agentDesignation);
      print("agentDesignation");
      map["PHONE_ORDER_RESCHEDULED_DATE"] = newDate;
      map["CUSTOMER_MESSAGE"] = message;
      map["PHONE_ORDER_STATUS"] = "Rescheduled";
        map["RESCHEDULED_BY"] = agentID;
        map["RESCHEDULED_BY_NAME"] = agentName;
        map["RESCHEDULED_BY_DESIGNATION"] = agentDesignation;
      map["UPDATED_AT"] = FieldValue.serverTimestamp();
      ThreeitemfilteractivityLogsList[index].deliveryDate= newDate ;

      db.collection('CUSTOMER_LOGS').doc(logId).set(map, SetOptions(merge: true));
      db.collection('CUSTOMER_CARE_LOGS').doc(logId).set(map, SetOptions(merge: true));
      pendingTasksProvider.pendingTaskList[index].rescheduledDate= newDate ;
      finish(context);
      print("Rescheduled log $logId to $newDate with message $message");
    } catch (e) {
      print("Error rescheduling order: $e");
    }
    notifyListeners();
  }

  // Cancel order in Firestore
  Future<void> cancelOrder(String logId, String reason, String message) async {
    try {
      await db
          .collection('CUSTOMER_LOGS') // Adjust collection name as per your schema
          .doc(logId)
          .set({
        'CUSTOMER_STATUS': 'CANCELLED',
        'CANCELLED_REASON': reason,
        'UPDATED_AT': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      print("Cancelled log $logId with reason $reason and message $message");
    } catch (e) {
      print("Error cancelling order: $e");
    }
    notifyListeners();
  }
  Future<void> exportActivityReportToExcel(String callType) async {
    print(callType);
    // Define headers and field mappings for each call type
    Map<String, dynamic> callTypeConfigurations = {
      "PENDING": {
        "headers": ["Sl. No", "Region", "Route", "Agent Name", "Customer Category", "Customer Name", "Customer ID",
          "Mobile Number", "Service Day", "Date", "Time", "Customer Message"],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage",
        }
      },
      "All": {
        "headers": [
          "Sl. No", "Region", "Route", "Agent Name",
          "Customer Category", "Customer Name", "Customer ID", "Mobile Number",
          "Service Day", "Building Name", "Floor", "Room", "Ticket Raised Date", "Ticket Raised Time", "Complaint Category", "Complaint",
          "Assigned To"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room": "customerRoomNo",
          "Ticket Raised Date": "ticketRaisedDate",
          "Ticket Raised Time": "ticketRaisedTime",
          "Complaint Category": "issue",
          "Complaint": "complaintBrief",
          "Assigned To": "assignedTo"
        }
      },
      "TICKET": {
        "headers": [
          "Sl. No", "Agent Name",
          "Ticket Raised Date", "Ticket Raised Time", "Complaint Category", "Complaint",
          "Assigned To", "Customer Message" , "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Ticket Raised Date": "date",
          "Ticket Raised Time": "time",
          "Complaint Category": "mainIssue",
          "Complaint": "complaintBrief",
          "Assigned To": "assignedTo",
          "Customer Message" : "customerMessage" ,
          "Status" : "complaintStatus"
        }
      },
      "MARK VACATION": {
        "headers": [
          "Sl. No", "Agent Name",
          "Date", "Time", "Vacation Start Date", "Vacation End Date", "Next Delivery Date",
          "Assigned To", "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Date": "date",
          "Time": "time",
          "Vacation Start Date": "vacationFromDate",
          "Vacation End Date": "vacationToDate",
          "Next Delivery Date": "customerNextDeliveryDate",
          "Assigned To": "assignedTo",
          "Customer Message": "customerMessage"
        }
      },
      "OTHERCALL": {
        "headers": ["Sl. No", "Agent Name", "Date", "Time", "Customer Message"],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage"
        }
      },
      "NEW CUSTOMER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Region",
          "Route",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "Address",
          "Building Name",
          "Floor",
          "Room No",
          "Date Of Enquiry",
          "Follow Up Date",
          "5 Gallon Water",
          "Mini dispenser",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Region": "region",
          "Route": "route",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "DSR Bottles": "dsrBottles",
          "Address": "address",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Date of Enquiry": "createdAt",
          "Follow Up Date": "followUpDate",
          "5 Gallon Water": "fiveGallon",
          "Mini dispenser": "minidispenser",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus",
        }
      },
      "NEW_CONNECTION": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Region",
          "Route",
          "Customer Type",
          "Customer Name",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "Date",
          "Time",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Region": "region",
          "Route": "route",
          "Customer Type": "customerType",
          "Customer Name": "customerName",
          "Service Day": "customerDeliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Date": "date",
          "Time": "time",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus",
        }
      },
      "EXISTING CUSTOMER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Region",
          "Route",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "5 Gallon Bottle",
          "Mini dispenser",
          "Address",
          "Building Name",
          "Floor",
          "Room No",
          "Customer Message",
          "Assigned To",
          "Date",
          "Time",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Region": "region",
          "Route": "route",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "DSR Bottles": "dsrBottles",
          "5 Gallon Bottle": "fiveGallon",
          "Mini dispenser": "minidispenser",
          "Address": "address",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Date": "date",
          "Time": "time",
          "Customer Status": "customerStatus"
        }
      },
      "SPLITACCOUNT": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Existing Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "New Customer Name",
          "Customer Message",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Existing Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "New Customer Name": "newCustomerName",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus"
        }
      },
      "SHIFT_LOCATION": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Date",
          "Time",
          "Shifted Region",
          "Shifted Route",
          "Address",
          "Location",
          "Shifted Building",
          "Shifted Floor",
          "Shifted Room",
          "Assigned To",
          "Customer Message",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Date": "date",
          "Time": "time",
          "Shifted Region": "shiftedRegion",
          "Shifted Route": "shiftedRoute",
          "Address": "address",
          "Location": "location",
          "Shifted Building": "shiftedBuildingName",
          "Shifted Floor": "shiftedFloor",
          "Shifted Room": "shiftedRoomNo",
          "Assigned To": "assignedTo",
          "Customer Message" : "customerMessage" ,
          "Status": "shiftedStatus"
        }
      },
      "PHONEORDER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Product",
          "Quantity",
          "Payment Type",
          "Urgent Order",
          "Date Of Order",
          "Time Of Order",
          "Assigned To",
          "Date Of Delivery",
          "Customer Message",
          "Delivery Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Product" : "product",
          "Quantity" : "quantity",
          "Payment Type": "paymentType",
          "Urgent Order": "urgentOrder",
          "Date Of Order": "date",
          "Time Of Order": "time",
          "Assigned To": "assignedTo",
          "Date Of Delivery": "phoneOrderDeliveryDate",
          "Customer Message": "customerMessage",
          "Delivery Status": "phoneOrderDeliveryStatus"
        }
      },
      "PRODUCT RETURN": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Product",
          "Quantity",
          "Date",
          "Time",
          "Assigned To",
          "Return Date",
          "Customer Message",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Product" : "product",
          "Quantity" : "quantity",
          "Date": "date",
          "Time": "time",
          "Assigned To": "assignedTo",
          "Return Date": "returnDate",
          "Customer Message": "customerMessage",
          "Status": "returnStatus"
        }
      },
      "SERVICE_REQUEST": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Complaint",
          "Complaint Brief",
          "Requested Date",
          "Requested Time",
          "Assigned To",
          "Customer Message",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Complaint": "mainIssue",
          "Complaint Brief": "complaintBrief",
          "Requested Date": "date",
          "Requested Time": "time",
          "Assigned To": "assignedTo",
          "Customer Message": "customerMessage",
          "Status": "customerStatus"
        }
      }
    };

    // Get configuration for the specific call type
    var config = callTypeConfigurations[callType];
    if (config == null) {
      print("Invalid call type: $callType");
      return;
    }

    List<String> headers = List<String>.from(config["headers"]);
    Map<String, String> fieldMapping = Map<String, String>.from(config["fieldMapping"]);

    // Create a new Excel workbook and worksheet
    final workbook = xlsio.Workbook();
    final sheet = workbook.worksheets[0];
    sheet.name = callType; // Name based on callType

    // Main Heading (Merged and Centered)
    sheet.getRangeByIndex(1, 1, 1, headers.length).merge();
    final mainHeading = sheet.getRangeByIndex(1, 1);
    mainHeading.setText('$callType Report');
    mainHeading.cellStyle.fontSize = 20;
    mainHeading.cellStyle.bold = true;
    mainHeading.cellStyle.hAlign = xlsio.HAlignType.center;

    // Header Row in Bold (Row 2)
    final headerRow = sheet.getRangeByIndex(2, 1, 2, headers.length);
    headerRow.cellStyle.bold = true;

    // Set headers dynamically
    for (int i = 0; i < headers.length; i++) {
      sheet.getRangeByIndex(2, i + 1).setText(headers[i]);
      sheet.setColumnWidthInPixels(i + 1, 150); // Set each column to 200 pixels wide

    }

    // Populate data rows dynamically
    for (int i = 0; i < activityLogsList.length; i++) {
      final rowData = activityLogsList[i];
      final rowIndex = i + 3;

      for (int j = 0; j < headers.length; j++) {
        String headerName = headers[j];
        String modelField = fieldMapping[headerName] ?? "";

        // Use reflection to get the value dynamically
        dynamic value = _getValueByFieldName(rowData, modelField);

        if (value is num) {
          sheet.getRangeByIndex(rowIndex, j + 1).setNumber(value.toDouble());
        } else {
          sheet.getRangeByIndex(rowIndex, j + 1).setText(value?.toString() ?? "");
        }
      }
    }

    // Save and download the Excel file
    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();
    //
    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', '${callType}_Report.xlsx')
      ..click();
    html.Url.revokeObjectUrl(url);
  }

  dynamic _getValueByFieldName(ActivityModel model, String fieldName) {
    switch (fieldName) {
      case 'product':
        if (model.callType == 'PHONEORDER' ) {
          List<String> productNames = [];

          // Same logic as table
          for (var product in accessoriesListNew) {
            var matchedProduct = model.productModel.firstWhere(
                  (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null && matchedProduct.quantity > 0) {
              productNames.add(product.productName ?? '');
            }
          }
          for (var product in petBottlesListNew) {
            var matchedProduct = model.productModel.firstWhere(
                  (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null && matchedProduct.quantity > 0) {
              productNames.add(product.productName ?? '');
            }
          }
          for (var product in fiveGallonListNew) {
            var matchedProduct = model.productModel.firstWhere(
                  (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null && matchedProduct.quantity > 0) {
              productNames.add(product.productName ?? '');
            }
          }

          // 🔵 ADD COUPONS: Check productModel directly for coupons
          for (var product in model.productModel) {
            // Check if it's a coupon (category is "coupons" or "coupon" or has couponId)
            String? category = product.productCategory?.toLowerCase();
            bool isCoupon = (category == 'coupons' || category == 'coupon') ||
                            (product.couponId != null && product.couponId!.isNotEmpty);
            
            if (isCoupon && product.quantity != null && product.quantity! > 0) {
              // Only add if not already in the list
              if (!productNames.contains(product.productName)) {
                productNames.add(product.productName);
                print("🟢 Added coupon to table: ${product.productName} (Qty: ${product.quantity}, Category: ${product.productCategory})");
              }
            }
          }

          print("🟡 Total products in table: ${productNames.length}");
          print("🟡 Product names: ${productNames.join(', ')}");
          return productNames.join('\n');
        }

        if (model.callType == 'PRODUCT RETURN') {
          List<String> productNames = [];

          final productReturnData = model.productReturnData;
          if (productReturnData != null) {
            // 5 Gallon Bottle
            final fiveGallonReturn = productReturnData['fiveGallonBottle']?['return'];
            if (fiveGallonReturn != null && fiveGallonReturn > 0) {
              productNames.add('5 Gallon Bottle');
            }

            // Other products
            final productsMap = productReturnData['products'] as Map<String, dynamic>? ?? {};
            productsMap.forEach((productName, productData) {
              final quantity = productData['return'];
              if (quantity != null && quantity > 0) {
                productNames.add(productName);
              }
            });
          }

          return productNames.isNotEmpty ? productNames.join('\n') : 'No Products';
        }
        return '';

      case 'quantity':
        if (model.callType == 'PHONEORDER') {
          List<String> quantities = [];

          // Same logic as table
          for (var product in accessoriesListNew) {
            var matchedProduct = model.productModel.firstWhere(
                  (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null && matchedProduct.quantity > 0) {
              quantities.add(matchedProduct.quantity.toString());
            }
          }
          for (var product in petBottlesListNew) {
            var matchedProduct = model.productModel.firstWhere(
                  (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null && matchedProduct.quantity > 0) {
              quantities.add(matchedProduct.quantity.toString());
            }
          }
          for (var product in fiveGallonListNew) {
            var matchedProduct = model.productModel.firstWhere(
                  (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null && matchedProduct.quantity > 0) {
              quantities.add(matchedProduct.quantity.toString());
            }
          }

          // 🔵 ADD COUPON QUANTITIES: Check productModel directly for coupons
          for (var product in model.productModel) {
            // Check if it's a coupon (category is "coupons" or "coupon" or has couponId)
            String? category = product.productCategory?.toLowerCase();
            bool isCoupon = (category == 'coupons' || category == 'coupon') ||
                            (product.couponId != null && product.couponId!.isNotEmpty);
            
            if (isCoupon && product.quantity != null && product.quantity! > 0) {
              // Find the index in productNames to match the quantity
              // We'll add quantities in the same order as products
              quantities.add(product.quantity.toString());
              print("🟢 Added coupon quantity to table: ${product.productName} (Qty: ${product.quantity}, Category: ${product.productCategory})");
            }
          }

          print("🟡 Total quantities in table: ${quantities.length}");
          return quantities.join('\n');
        }

        if (model.callType == 'PRODUCT RETURN') {
          List<String> quantities = [];

          final productReturnData = model.productReturnData;
          if (productReturnData != null) {
            // 5 Gallon Bottle
            final fiveGallonReturn = productReturnData['fiveGallonBottle']?['return'];
            if (fiveGallonReturn != null && fiveGallonReturn > 0) {
              quantities.add(fiveGallonReturn.toString());
            }

            // Other products
            final productsMap = productReturnData['products'] as Map<String, dynamic>? ?? {};
            productsMap.forEach((productName, productData) {
              final quantity = productData['return'];
              if (quantity != null && quantity > 0) {
                quantities.add(quantity.toString());
              }
            });
          }

          return quantities.isNotEmpty ? quantities.join('\n') : '—';
        }
        return '';

      case 'returnDate' :
        final value = model.productReturnData?['returnDate'];
        if (value == null) return "-";

        if (value is Timestamp) {
          return DateFormat('dd-MM-yyyy').format(value.toDate());
        } else if (value is String) {
          try {
            return DateFormat('dd-MM-yyyy').format(DateTime.parse(value));
          } catch (e) {
            return "-";
          }
        } else {
          return "-";
        }

      case 'sl': return model.sl;
      case 'id': return model.id;
      case 'callType': return model.callType;
      case 'complaintBrief': return model.complaintBrief;
      case 'createdAt': return model.createdAt;
      case 'customerId': return model.customerId;
      case 'customerMessage': return model.customerMessage;
      case 'customerName': return model.customerName;
      case 'customerPhoneNumber': return model.customerPhoneNumber;
      case 'region': return model.customerRegion;
      case 'route': return model.customerRoute;
      case 'date': return model.date;
      case 'forwardedById': return model.forwardedById;
      case 'agentName': return model.agentName;
      case 'issue': return model.issue;
      case 'mainIssue': return model.mainIssue;
      case 'role': return model.role;
      case 'time': return model.time;
      case 'customerBuildingName': return model.customerBuildingName;
      case 'customerCategory': return model.customerCategory;
      case 'customerDeliveryDay': return model.customerDeliveryDay;
      case 'customerFloorNo': return model.customerFloorNo;
      case 'customerRoomNo': return model.customerRoomNo;
      case 'customerType': return model.customerCategory;
      case 'vacationFromDate': return model.vacationFromDate;
      case 'vacationToDate': return model.vacationToDate;
      case 'customerNextDeliveryDate': return model.customerNextDeliveryDate;
      case 'assignedTo': return model.assignedTo;
      case 'deliveryDay': return model.deliveryDay;
      case 'phoneOrderDeliveryDate': return model.deliveryDate;
      case 'dsrShift': return model.dsrShift;
      case 'dsrBottles': return model.dsrBottles;
    case 'address': return "${model.shiftedStreet}, ${model.shiftedLandmark}";
    // case 'followUpDate': return model.followUpDate;
    // case 'fiveGallonBottle': return model.fiveGallonBottle;
    // case 'minidispenser': return model.minidispenser;
      case 'customerStatus': return model.customerStatus;
    // case 'newCustomerName': return model.newCustomerName;
      case 'shiftedRegion': return model.shiftedRegion;
      case 'shiftedRoute': return model.shiftedRoute;
      case 'shiftedBuildingName': return model.shiftedBuildingName;
      case 'shiftedFloor': return model.shiftedFloor;
      case 'shiftedRoomNo': return model.shiftedRoomNo;
      case 'returnStatus': return model.returnStatus;
      case 'complaintStatus': return model.complaintStatus;
      case 'shiftedStatus': return model.shiftedStatus;
      case 'paymentType': return model.paymentType;
      case 'urgentOrder': return model.urgentOrder;
      case 'phoneOrderDeliveryStatus': return model.phoneOrderDeliveryStatus;
      // case "returnDate": return model.productReturnData?['returnDate'];
    case 'location': return convertToDMS(model.shiftedLocLat, model.shiftedLocLong);
      default: return "";
    }
  }

  String convertToDMS(double lat, double lon) {
    String latitude = _convert(lat, isLat: true);
    String longitude = _convert(lon, isLat: false);
    return "$latitude $longitude";
  }

  String _convert(double decimalDegree, {required bool isLat}) {
    final direction = isLat
        ? (decimalDegree >= 0 ? 'N' : 'S')
        : (decimalDegree >= 0 ? 'E' : 'W');

    double absValue = decimalDegree.abs();

    int degrees = absValue.floor();
    double minutesFull = (absValue - degrees) * 60;
    int minutes = minutesFull.floor();
    double seconds = (minutesFull - minutes) * 60;

    // Format with 1 decimal place for seconds
    return "$degrees°${minutes.toString().padLeft(2, '0')}'${seconds.toStringAsFixed(1).padLeft(4, '0')}$direction";
  }
  // dynamic _getValueByFieldNameOld(ActivityModel model, String fieldName) {
  //   switch (fieldName) {
  //     case 'sl': return model.sl;
  //     case 'id': return model.id;
  //     case 'callType': return model.callType;
  //     case 'complaintBrief': return model.complaintBrief;
  //     case 'createdAt': return model.createdAt;
  //     case 'customerId': return model.customerId;
  //     case 'customerMessage': return model.customerMessage;
  //     case 'customerName': return model.customerName;
  //     case 'customerPhoneNumber': return model.customerPhoneNumber;
  //     case 'region': return model.customerRegion;
  //     case 'route': return model.customerRoute;
  //     case 'date': return model.date;
  //     case 'forwardedById': return model.forwardedById;
  //     case 'agentName': return model.agentName;
  //     case 'issue': return model.issue;
  //     case 'role': return model.role;
  //     case 'time': return model.time;
  //     case 'customerBuildingName': return model.customerBuildingName;
  //     case 'customerCategory': return model.customerCategory;
  //     case 'customerDeliveryDay': return model.customerDeliveryDay;
  //     case 'customerFloorNo': return model.customerFloorNo;
  //     case 'customerRoomNo': return model.customerRoomNo;
  //     case 'vacationFromDate': return model.vacationFromDate;
  //     case 'vacationToDate': return model.vacationToDate;
  //     case 'assignedTo': return model.assignedTo;
  //     case 'deliveryDay': return model.deliveryDay;
  //     case 'dsrShift': return model.dsrShift;
  //     case 'dsrBottles': return model.dsrBottles;
  //   // case 'address': return model.address;
  //   // case 'followUpDate': return model.followUpDate;
  //   // case 'fiveGallonBottle': return model.fiveGallonBottle;
  //   // case 'minidispenser': return model.minidispenser;
  //   case 'customerStatus': return model.customerStatus;
  //   // case 'newCustomerName': return model.newCustomerName;
  //     case 'shiftedRegion': return model.shiftedRegion;
  //     case 'shiftedRoute': return model.shiftedRoute;
  //     case 'shiftedbuilding': return model.shiftedBuildingName;
  //     case 'shiftedfloor': return model.shiftedFloor;
  //     case 'shiftedfloor': return model.shiftedRoomNo;
  //     case 'returnStatus': return model.returnStatus;
  //     case "returnDate": return model.productReturnData?['returnDate'];
  //   // case 'location': return model.location;
  //     default: return "";
  //   }
  // }

  ValueNotifier<String?> selectedPendingTaskRegion = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedPendingTaskRoute = ValueNotifier<String?>(null);


  List<RegionModel> regionModelList = [];
  Future<void> getRegionsForAdmin() async {
    db.collection("REGIONS").orderBy("ADDED_DATE", descending: true).get().then(
            (value) {
          if (value.docs.isNotEmpty) {
            regionModelList.clear();
            for (var element in value.docs) {
              Map<String, dynamic> reg = element.data();
              regionModelList.add(
                  RegionModel(
                      element.id, reg["REGION_NAME"].toString() ?? "", false));
            }}});
  }
  void resetAndFetchActivityLogProvider(String callType) {
    isActivityLogsFilterActive = false;

    resetActivityLogsFilters();
    applyInitalActivityLogs(callType);
    // applyInitalActivityLogsAll();
  }




  /// activitiesLoges web tab call type list

  int selectedTabIndex = 0;
  final List<Map<String, dynamic>> tabOptions = [
    ///shib commented
    {
      'label': 'Call Back',
      'Image': 'assets/icons/otherIconBlkColor.png',
      'tab': 'CALL_BACK',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("CALL_BACK");
      },// Replace with actual function
    },
    {
      'label': 'Tickets Raised',
      'Image': 'assets/icons/ticketRaiseBlackColor.png',
      'tab': 'TICKET',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("TICKET");
      },// Replace with actual function
    },
    {
      'label': 'Phone Orders',
      'Image': 'assets/icons/phoneoRDERbLACKcOLOR.png',
      'tab': 'PHONEORDER',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("PHONEORDER");
      },
    },
    {
      'label': 'Location Shifted',
      'Image': 'assets/icons/locationShiftedBlbColor.jpg',
      'tab': 'SHIFT_LOCATION',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("SHIFT_LOCATION");
      },
    },
    {
      'label': 'On vacation',
      'Image': 'assets/icons/onVactionBlkColor.jpg',
      'tab': 'MARK VACATION',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("MARK VACATION");
      },
    },
    {
      'label': 'Return Product',
      'Image': 'assets/icons/return_product_img.png',
      'tab': 'PRODUCT RETURN',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("PRODUCT RETURN");
      },
    },
    {
      'label': 'Other',
      'Image': 'assets/icons/otherIconBlkColor.png',
      'tab': 'OTHERCALL',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("OTHERCALL");
      },
    },
    {
      'label': 'New Connection',
      'Image':'assets/icons/newCustomerBlkColor.png',
      'tab': 'NEW_CONNECTION',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("NEW_CONNECTION");
      },
    },

    {
      'label': 'Service Request',
      'Image':'assets/icons/serviceBlKcOLORIcons.jpg',
      'tab': 'SERVICE_REQUEST',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("SERVICE_REQUEST");
      },
    },


  ];



  void resetFilterActivityLogsFilters() {
    isActivityLogsFilterActive = false;
    toDate = null;
    fromDate = null;
notifyListeners();
  }

  setSecondFilter(int index){
    selectedTabIndex= index;
    selectedWeek='Select Month';

    notifyListeners();

  }
  List<NewProduct> couponsListNew = [];
  List<NewProduct> accessoriesListNew = [];
  List<NewProduct> petBottlesListNew = [];
  List<NewProduct> fiveGallonListNew = [];
  bool isLoadingProducts = false;
  List<SelectedProduct> selectedProductsForCC = [];


  Future<void> getAllProducts(String? religion) async {
    isLoadingProducts = true;
    notifyListeners();

    try {
      QuerySnapshot snapshot = await db.collection('PRODUCTS').get();
      couponsListNew.clear();
      accessoriesListNew.clear();
      petBottlesListNew.clear();
      fiveGallonListNew.clear();
      selectedProductsForCC.clear(); // Clear to avoid duplicates

      for (var doc in snapshot.docs) {
        NewProduct product = NewProduct.fromFirestore(
            doc.data() as Map<String, dynamic>, doc.id);
        switch (product.productCategoryName.toLowerCase()) {
          case 'coupons':
            couponsListNew.add(product);
            break;
          case 'accessories':
            accessoriesListNew.add(product);
            break;
          case 'pet bottles':
            petBottlesListNew.add(product);
            break;
          case 'five gallon bottle':
            fiveGallonListNew.add(product);
            print(product.productName+"nameeeeeee");
            // Assuming we need to pick a price from productPrices
            // For example, using a default region key or first available price
            String price = '0';
            if (product.productPrices.isNotEmpty) {
              // Example: Use first available price or specify a region key
              // Replace 'default' with actual region key or logic to select region
              ProductPrice? selectedPrice = product.productPrices[religion] ??
                  product.productPrices.values.first;
              price = selectedPrice.price.toString();
            }
            selectedProductsForCC.add(SelectedProduct(
              productID: doc.id,
              productName: product.productName,
              productCategory: product.productCategoryName,
              price: price,
              quantity: 1.0, // Default quantity
            ));
            break;
        }
      }

    } catch (e) {
      print('Error fetching products: $e');
    } finally {
      isLoadingProducts = false;
      notifyListeners();
    }
  }


  Future<void> fetchLastThreeActivityLogs(String userID) async {
    ThreeitemfilteractivityLogsList.clear();
    print("fetch staRTT");
    print(userID);
    try {
      // Query the CUSTOMER_LOGS collection
      final querySnapshot = await FirebaseFirestore.instance
          .collection('CUSTOMER_LOGS')
          .where('CUSTOMER_ID', isEqualTo: userID)
          .orderBy('CREATED_AT', descending: true)
          .limit(3)
          .get();

      // Convert documents to ActivityModel objects and update the list
      ThreeitemfilteractivityLogsList = querySnapshot.docs
          .map((doc) => ActivityModel.fromMap(doc.data() as Map<String, dynamic>,docId: doc.id,))
          .toList();

      // Notify listeners if this is part of a ChangeNotifier
      notifyListeners();
    }
    catch (e) {
      print('Error fetching last three activity logs: $e');
      ThreeitemfilteractivityLogsList = [];
      notifyListeners();
    }
    print("fetch ENDED ${ThreeitemfilteractivityLogsList.length}");

    notifyListeners();

  }
  String agentName="";
  void getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    agentName  = prefs.getString('user_name') ?? 'Guest';
    notifyListeners();
  }



}