import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Admin(web)/models/adminModels.dart';
import '../modalClass/activityModel.dart';
import '../modalClass/modals.dart';

class ActivityLogsProvider with ChangeNotifier {

  ActivityLogsProvider(){
  applyInitalActivityLogs("");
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
          print("activity region: ${regionData}");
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
  int activityLogsPageSize=10;
  DocumentSnapshot? activityLogsLastDocument;
  List<List<DocumentSnapshot>>activityLogsPages=[];
  int activityLogsCurrentPageIndex=-1;
  bool isLoadingFetchactivityLogs=false;
  int activityLogsDocCount=0;
  List<ActivityModel>activityLogsList=[];
  List<ActivityModel> filteractivityLogsList=[];
  final FirebaseFirestore db = FirebaseFirestore.instance;
  TextEditingController ActivityLogsSearchController=TextEditingController();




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



  Future<void> applyInitalActivityLogs(String callType) async {
    print("fromDate: $fromDate");
    print("toDate: $toDate");
    print("selectedRegion: $selectedRegion");
    print("selectedRoute: $selectedRoute");
    final prefs = await SharedPreferences.getInstance();

    String userID = prefs.getString('id') ?? 'Unknown';

    isLoadingFetchactivityLogs = true;
    notifyListeners();

    try {
      // Base query for the collection
      Query<Map<String, dynamic>> collectionRef = db.collection("CUSTOMER_CARE_PENDING_TASKS");

      if (callType != "") {
        collectionRef = collectionRef .where("CALL_TYPE", isEqualTo: callType);
      }

      // Apply search filter (NAME, CUSTOMER_ID, PHONE)
      if (ActivityLogsSearchController.text.isNotEmpty) {
        collectionRef = collectionRef.where("SEARCHABLE_FIELD",
            arrayContainsAny: [ActivityLogsSearchController.text]);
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
      if (selectedActivityLogsRegion.value != null &&
          selectedActivityLogsRegion.value!.isNotEmpty &&
          selectedActivityLogsRegion.value != "Select Region") {
        collectionRef = collectionRef.where("REGION",
            isEqualTo: selectedActivityLogsRegion.value);
      }

      // Apply route filter if set
      if (selectedActivityLogsRoute.value != null &&
          selectedActivityLogsRoute.value!.isNotEmpty &&
          selectedActivityLogsRoute.value != "Select Route") {
        collectionRef = collectionRef.where("ROUTE",
            isEqualTo: selectedActivityLogsRoute.value);
      }

      // Final query with ordering and pagination
      var query = collectionRef
          .orderBy("CREATED_AT", descending: true)
          .limit(activityLogsPageSize);

      // Get the total count of documents matching the filter
      final countQuery = collectionRef.count();
      final snapshot = await countQuery.get();
      activityLogsDocCount = snapshot.count!;
      print("Total documents found with filters: $activityLogsDocCount");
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
    } catch (e) {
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

  Future<void> fetchNextActivity(String callType) async {
    print("Next activity fetch started");

    // Check if we've reached the total number of pages
    int totalPages = (activityLogsDocCount / activityLogsPageSize).ceil();
    if (activityLogsCurrentPageIndex >= totalPages) {
      print("Reached end of pages");
      return;
    }

    isLoadingFetchactivityLogs = true;
    notifyListeners();

    try {
      // Use startAfterDocument to ensure we get the next set of documents
      dynamic query = db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .where("CALL_TYPE", isEqualTo: callType)
          .orderBy("CREATED_AT", descending: true)
          .startAfterDocument(activityLogsLastDocument!)
          .limit(activityLogsPageSize);

      final value1 = await query.get();

      if (value1.docs.isNotEmpty) {
        // Add the new page of documents to activityLogsPages
        activityLogsPages.add(value1.docs);

        // Update the last document for subsequent pagination
        activityLogsLastDocument = value1.docs.last;

        // Increment current page index
        activityLogsCurrentPageIndex++;

        // Process the new documents, replacing the existing data
        processFetchedActivities(value1.docs);

        print(
            "Fetched ${value1.docs.length} documents for page $activityLogsCurrentPageIndex");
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
  void processFetchedActivities(List<DocumentSnapshot> docs) {
    activityLogsList.clear();
    filteractivityLogsList.clear();

    // Calculate the start serial number
    int startSerialNumber = (activityLogsCurrentPageIndex - 1) * activityLogsPageSize + 1;

    for (int i = 0; i < docs.length; i++) {
      print("Processing document ${i + 1}/${docs.length}");
      var doc = docs[i];
      Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

      // Handle CREATED_AT
      String createdAt = "-";
      if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
        createdAt = (map["CREATED_AT"] as Timestamp).toDate().toString();
      }
      // Handle CREATED_AT as DateTime
      DateTime createdAtDateTime = DateTime.now(); // Default to current time if null
      if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
        createdAtDateTime = (map["CREATED_AT"] as Timestamp).toDate();
      }

      // Handle TIME
      String formattedTime = "-";
      if (map["TIME"] != null && map["TIME"] is String) {
        try {
          DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
          formattedTime = DateFormat('hh:mm a').format(parsedTime);
        } catch (e) {
          formattedTime = map["TIME"];
        }
      }

      // Handle DATE
      String formattedDate = "-";
      if (map["DATE"] != null) {
        if (map["DATE"] is Timestamp) {
          formattedDate = DateFormat('dd-MM-yyyy').format((map["DATE"] as Timestamp).toDate());
        } else if (map["DATE"] is String) {
          try {
            DateTime parsedDate = DateTime.parse(map["DATE"]);
            formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
          } catch (e) {
            formattedDate = map["DATE"];
          }
        }
      }

      // Handle VACATION_FROM
      String formattedVacationFromDate = "-";
      if (map["VACATION_FROM"] != null) {
        if (map["VACATION_FROM"] is Timestamp) {
          formattedVacationFromDate =
              DateFormat('dd-MM-yyyy').format((map["VACATION_FROM"] as Timestamp).toDate());
        } else if (map["VACATION_FROM"] is String) {
          try {
            DateTime parsedDate = DateTime.parse(map["VACATION_FROM"]);
            formattedVacationFromDate = DateFormat('dd-MM-yyyy').format(parsedDate);
          } catch (e) {
            formattedVacationFromDate = map["VACATION_FROM"];
          }
        }
      }

      // Handle VACATION_TO
      String formattedVacationToDate = "-";
      if (map["VACATION_TO"] != null) {
        if (map["VACATION_TO"] is Timestamp) {
          formattedVacationToDate =
              DateFormat('dd-MM-yyyy').format((map["VACATION_TO"] as Timestamp).toDate());
        } else if (map["VACATION_TO"] is String) {
          try {
            DateTime parsedDate = DateTime.parse(map["VACATION_TO"]);
            formattedVacationToDate = DateFormat('dd-MM-yyyy').format(parsedDate);
          } catch (e) {
            formattedVacationToDate = map["VACATION_TO"];
          }
        }
      }

      // Handle SHIFTING_DATE
      String shiftedDate = "-";
      if (map["SHIFTING_DATE"] != null) {
        if (map["SHIFTING_DATE"] is Timestamp) {
          shiftedDate = DateFormat('dd-MM-yyyy').format((map["SHIFTING_DATE"] as Timestamp).toDate());
        } else if (map["SHIFTING_DATE"] is String) {
          try {
            DateTime parsedDate = DateTime.parse(map["SHIFTING_DATE"]);
            shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
          } catch (e) {
            shiftedDate = map["SHIFTING_DATE"];
          }
        }
      }

      // Counters for products
      int newCustomerFiveGallonTotal = 0;
      int existingCustomerFiveGallonTotal = 0;
      int newCustomerMiniDispenserTotal = 0;
      int existingCustomerMiniDispenserTotal = 0;
      int bottleRack = 0;
      int hotcoolDispenser = 0;
      int miniDispenserCount = 0;

      // Get customer status
      String callType = map["CALL_TYPE"]?.toString().toUpperCase() ?? "EXISTING CUSTOMER";

      // Handle FIVE_GALLON_BOTTLE
      int fiveGallonCount = 0;
      if (map.containsKey("FIVE_GALLON_BOTTLE") && map["FIVE_GALLON_BOTTLE"] is Map) {
        var fiveGallonData = map["FIVE_GALLON_BOTTLE"] as Map;
        fiveGallonCount = int.tryParse(fiveGallonData["TOTAL_COUNT"]?.toString() ?? "0") ?? 0;
        if (callType == "NEW CUSTOMER") {
          newCustomerFiveGallonTotal += fiveGallonCount;
        } else {
          existingCustomerFiveGallonTotal += fiveGallonCount;
        }
      }

      // Handle PRODUCTS
      if (map.containsKey("PRODUCTS") && map["PRODUCTS"] is Map) {
        var products = map["PRODUCTS"] as Map;
        products.forEach((key, value) {
          String lowerKey = key.toString().toLowerCase();
          if (value is Map && value.containsKey("QUANTITY")) {
            int quantity = int.tryParse(value["QUANTITY"]?.toString() ?? "0") ?? 0;

            // Mini Dispenser
            if (lowerKey.contains("mini") && lowerKey.contains("dispenser")) {
              miniDispenserCount = quantity;
              if (callType == "NEW CUSTOMER") {
                newCustomerMiniDispenserTotal += quantity;
              } else {
                existingCustomerMiniDispenserTotal += quantity;
              }
            }
            // Hot and Cool Dispenser
            else if (lowerKey.contains("hot") && lowerKey.contains("cool")) {
              hotcoolDispenser = quantity;
            }
            // Bottle Rack
            else if (lowerKey.contains("bottle") && lowerKey.contains("rack")) {
              bottleRack = quantity;
            }
          }
        });
      }

      // Handle DELIVERY_DATE
      String deliveryDate = "-";
      if (map["DELIVERY_DATE"] != null) {
        deliveryDate = map["DELIVERY_DATE"]?.toString() ?? "-"; // Fixed typo: DELIVARY_DATE
      }

      // Handle URGENT_ORDER
      bool isUrgentOrder = map["URGENT_ORDER"]?.toString().toLowerCase() == "yes";

      // Handle PRODUCTS for SelectedProduct
      List<SelectedProduct> selectedProductsForCC = [];
      if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
        Map<String, dynamic> productsMap = Map<String, dynamic>.from(map["PRODUCTS"]);
        productsMap.forEach((productId, productData) {
          if (productData is Map) {
            selectedProductsForCC.add(
              SelectedProduct.fromMap(productId, Map<String, dynamic>.from(productData)),
            );
          }
        });
      }

      // Handle image
      String? imageUrl;
      Uint8List? imageBytes;
      if (map["image"] != null) {
        try {
          if (map["image"] is Blob) {
            imageBytes = (map["image"] as Blob).bytes;
          } else if (map["image"] is String) {
            imageUrl = map["image"];
          }
        } catch (e) {
          print("Error handling image data: $e");
        }
      }

      // Handle PHONE_ORDER_DELIVERY_DATE
      String phoneOrderDeliveryDate = "-";
      if (map["PHONE_ORDER_DELIVERY_DATE"] != null && map["PHONE_ORDER_DELIVERY_DATE"] is Timestamp) {
        phoneOrderDeliveryDate = (map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp).toDate().toString();
      }

      // Handle other fields with null safety
      String calledStatus = map["CALLED_STATUS"]?.toString() ?? "-";
      String calledBy = map["CALLED_BY"]?.toString() ?? "-";
      String calledDate = map["CALLED_DATE"]?.toString() ?? "-";
      String calledTime = map["CALLED_TIME"]?.toString() ?? "-";
      String subIssue = map["SUB_ISSUE"]?.toString() ?? "-";
      String subDetaiIssue = map["SUB_DETAILS_ISSUE"]?.toString() ?? "-";
      String mainIssue = map["MAIN_ISSUE"]?.toString() ?? "-";

      // Add to activityLogsList
      activityLogsList.add(ActivityModel(
        startSerialNumber + i,
        doc.id,
        map["CALL_TYPE"]?.toString() ?? "-",
        map["COMPLAINT_BRIEF"]?.toString() ?? "-",
        createdAt,
        map["CUSTOMER_ID"]?.toString() ?? "-",
        map["CUSTOMER_MESSAGE"]?.toString() ?? "-",
        map["NAME"]?.toString() ?? "-",
        map["PHONE"]?.toString() ?? "-",
        map["REGION"]?.toString() ?? "-",
        map["ROUTE"]?.toString() ?? "-",
        formattedDate,
        map["FORWARDED_BY_ID"]?.toString() ?? "-",
        map["ADDED_BY_NAME"]?.toString() ?? "-",
        map["ISSUE"]?.toString() ?? "-",
        map["ROLE"]?.toString() ?? "-",
        formattedTime,
        map["BUILDING_NAME"]?.toString() ?? "-",
        map["CUSTOMER_CATEGORY"]?.toString() ?? "-",
        map["DELIVARY_DAY"]?.toString() ?? "-",
        map["FLOOR"]?.toString() ?? "-",
        map["ROOM_NUMBER"]?.toString() ?? "-",
        formattedVacationFromDate,
        formattedVacationToDate,
        map["ASSIGNED_TO"]?.toString() ?? "-",
        map["DELIVERY_DAY"]?.toString() ?? "-",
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
        map["WEEKLY_CONSUMPTION"]?.toString() ?? "-",
        map["LOCATION"]?.toString() ?? "-",
        map["STREET_NAME"]?.toString() ?? "-",
        map["MAIN_ROAD"]?.toString() ?? "-",
        fiveGallonCount.toString(),
        miniDispenserCount.toString(),
        bottleRack.toString(),
        hotcoolDispenser.toString(),
        deliveryDate,
        map["CUSTOMER_STATUS"]?.toString() ?? "-",
        map["VACATION_NEXT_DELIVERY_DATE"]?.toString() ?? "-",
        imageBytes,
        map["PAYMENT_TYPE"]?.toString() ?? "-",
        map["REQUIRED_BOTTLES"]?.toString() ?? "-",
        map["NEW_REGION"]?.toString() ?? "-",
        map["NEW_ROUTE"]?.toString() ?? "-",
        map["NEW_CUSTOMERCATEGORY"]?.toString() ?? "-",
        map["NEW_BUILDINGNAME"]?.toString() ?? "-",
        map["NEW_CUSTOMERNAME"]?.toString() ?? "-",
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
          createdAtDateTime
      ));

      print("Processed document: ${map["CUSTOMER_ID"] ?? "Unknown"}");
    }

    filteractivityLogsList = List.from(activityLogsList);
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

    // Print the state after reset

    // Notify listeners to update UI
    notifyListeners();
    print("======= RESET COMPLETE =======");
  }

  // Reschedule order in Firestore
  Future<void> rescheduleOrder(String logId, String newDate, String message) async {
    try {
      await db
          .collection('CUSTOMER_CARE_PENDING_TASKS').doc(logId)
          .set({
        'RESCHEDULED_DATE': newDate,
        'CUSTOMER_MESSAGE': message,
        // 'customerStatus': 'Rescheduled',
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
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
          .collection('CUSTOMER_CARE_PENDING_TASKS') // Adjust collection name as per your schema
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
}