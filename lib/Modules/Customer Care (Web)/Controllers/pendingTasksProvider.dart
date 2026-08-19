import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ant_design_flutter/ant_design_flutter.dart' as ant
    hide DropdownButton;
// import 'package:universal_html/html.dart' as web_file show Url;
// import 'package:universal_html/html.dart';

// import '../../../Models/newProductModel.dart';
import '../../../utils/api_urls.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../modalClass/Ticket.dart';
import '../modalClass/activityModel.dart';
import '../modalClass/modals.dart';
import 'CustomerCareWebMainProvider.dart';
import 'package:universal_html/html.dart' as html;
// import 'dart:typed_data';

import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;

// import 'package:universal_html/html.dart' as web_file;
class PendingTasksProvider with ChangeNotifier {
  Timestamp getUAETimestamp() {
    final now = DateTime.now().toUtc();
    final uaeTime = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour + 4,
      now.minute,
      now.second,
      0,
      0,
    );
    return Timestamp.fromMillisecondsSinceEpoch(
      uaeTime.millisecondsSinceEpoch,
    );
  }

  DateTime getUAEDateTime() {
    final now = DateTime.now().toUtc();
    return DateTime(
      now.year,
      now.month,
      now.day,
      now.hour + 4,
      now.minute,
      now.second,
      0,
      0,
    );
  }

  TextEditingController pendingSearchController = TextEditingController();

  PendingTasksProvider() {
    print("its working here 33333333333");

    selectedWeek = "Select Week";
    selectedActivityMonth = "Select Month";
    _generateDateRangesForCurrentMonth();
    getRegionsForAdmin();
  }

  ValueNotifier<String?> selectedPendingTaskRegion =
      ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedPendingTaskRoute =
      ValueNotifier<String?>(null);

  // ValueNotifier<ProductSelection?> selectedProductName = ValueNotifier(null);

  List<String> routeList = [];

  bool isDownloadingActivitiesExcel = false;
  double activitiesExcelProgress = 0.0;

  /// Fetch routes based on the selected region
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
      session.trackRead('ROUTES', 'get', querySnapshot.docs.length);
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
    } finally {
      session.end();
    }
  }

  List<RegionModel> regionModelList = [];
  Future<void> getRegionsForAdmin() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRegionsForAdmin',
    );
    db
        .collection("REGIONS")
        .orderBy("ADDED_DATE", descending: true)
        .get()
        .then((value) {
      session.trackRead('REGIONS', 'get', value.docs.length);
      if (value.docs.isNotEmpty) {
        regionModelList.clear();
        for (var element in value.docs) {
          Map<String, dynamic> reg = element.data();
          regionModelList.add(RegionModel(
              element.id, reg["REGION_NAME"].toString() ?? "", false));
        }
      }
    }).catchError((e) {
      print("Error fetching regions: $e");
    }).whenComplete(() {
      session.end();
    });
  }

  int pendingTaskPageSize = 50;
  DocumentSnapshot? pendingTaskLastDocument;
  List<List<DocumentSnapshot>> pendingTaskPages = [];
  int pendingTaskCurrentPageIndex = 0;
  bool isLoadingFetchpendingTask = false;
  int pendingTaskDocCount = 0;
  List<ActivityModel> pendingTaskList = [];
  List<ActivityModel> filterpendingTaskList = [];
  final FirebaseFirestore db = FirebaseFirestore.instance;

  // Filter variables
  DateTime? fromDate;
  DateTime? toDate;
  String? selectedWeek;
  String? selectedMonth;
  String? selectedRegion;
  String? selectedRoute;

  String? selectedActivityMonth;

  // Additional filter variables
  String? selectedChannelFilter;
  String? selectedAgentFilter;

  // Date range for week/month filters
  DateTime? weekStart;
  DateTime? weekEnd;
  DateTime? monthStart;
  DateTime? monthEnd;

  void setSelectedMonth(String? month, {DateTime? start, DateTime? end}) {
    selectedActivityMonth = month;
    monthStart = start;
    monthEnd = end;
    notifyListeners();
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
    selectedActivityMonth = "Select Month";

    notifyListeners();
  }

  void monthClear() {
    selectedWeek = "Select Week";

    notifyListeners();
  }

  // Firestore instance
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

  void setSelectedRegion(String? region) {
    selectedRegion = region;
    notifyListeners();
  }

  void setSelectedRoute(String? route) {
    selectedPendingTaskRoute.value = route;

    selectedRoute = route;
    notifyListeners();
  }

  // Methods to set additional filter values
  void setChannelFilter(String? channel) {
    selectedChannelFilter = channel;
    notifyListeners();
  }

  void setAgentFilter(String? agent) {
    selectedAgentFilter = agent;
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

  List<String> dateRanges = [];
  String? _selectedDateRange;

  String? get selectedDateRange => _selectedDateRange;

  void _generateDateRangesForCurrentMonth() {
    DateTime now = fromDate ?? DateTime.now();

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

    _generateDateRangesForCurrentMonth();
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

  // void fetchInitalPendingTasks(String callType)async{
  //   print("Activity fetch started for call type: $callType");
  //   isLoadingFetchpendingTask=true;
  //   notifyListeners();
  //   try{
  //
  //    dynamic collectionRef=db.collection("CUSTOMER_CARE_PENDING_TASKS").where("CALL_TYPE",isEqualTo: callType);
  //     dynamic query =db.collection("CUSTOMER_CARE_PENDING_TASKS")
  //         .where("CALL_TYPE",isEqualTo: callType)
  //         .orderBy("CREATED_AT",descending: true)
  //         .limit(pendingTaskPageSize);
  //
  //     print("Total documents found: ${pendingTaskDocCount}");
  //     final countQuery = collectionRef.count();
  //     final snapshot = await countQuery.get();
  //     pendingTaskDocCount=snapshot.count!;
  //     notifyListeners();
  //
  //     final value1 = await query.get();
  //     if(value1.docs.isNotEmpty){
  //       print("uuuuuuuuuuuuuuuuu");
  //       pendingTaskPages.clear();
  //       pendingTaskList.clear();
  //       filterpendingTaskList.clear();
  //       pendingTaskPages=[value1.docs];
  //       pendingTaskCurrentPageIndex=1;
  //       pendingTaskLastDocument=value1.docs.last;
  //       processFetchedActivities(value1.docs);
  //       print("Fetched ${value1.docs.length} documents");
  //
  //     }
  //     else {
  //        p e
  //   pendingTaskList.
  // clear();
  //       filterpendingTaskList.clear();
  //       print("No documents found for CALL_TYPE: $callType");
  //     }
  //   }
  //   catch(e){
  //     print("Unable to fetch the activites $e");
  //   }
  //   finally{
  //     isLoadingFetchpendingTask=false;
  //     notifyListeners();
  //   }
  // }

  // Future<void> setPendingTaskTypeForDownload(String type) async{
  //    if(type=="Phone Orders"){
  //      type="PHONEORDER";
  //    }
  //    else if( type=="Tickets Raised"){
  //      type="TICKET";
  //    }
  //    else if( type=="Location Shifted"){
  //      type="SHIFT_LOCATION";
  //    }
  //    else if( type=="Return Product"){
  //      type="PRODUCT RETURN";
  //    }
  //    else if( type=="Service Request"){
  //      type="SERVICE_REQUEST";
  //    }
  //    else if( type=="New Customer"){
  //      type="NEW CUSTOMER";
  //    }
  //    else if( type=="New Connection"){
  //      type="NEW_CONNECTION";
  //    }
  //    else if( type=="Other"){
  //      type="OTHERCALL";
  //    }
  //    else if( type=="On Vacation"){
  //      type="MARK VACATION";
  //    }
  //    notifyListeners();
  //  }

  bool isPendingTskFilterActive = false;

  Future<void> fetchInitalPendingTasks(
      String type, BuildContext context) async {
    // Set some initial filter values
    print("hrer reachedddddd calltype= $type");
// Convert display names to internal call types
    const Map<String, String> typeMap = {
      "Phone Orders": "PHONEORDER",
      "Phone Order": "PHONEORDER",
      "Tickets Raised": "TICKET",
      "Location Shifted": "SHIFT_LOCATION",
      "Return Product": "PRODUCT RETURN",
      "Service Request": "SERVICE_REQUEST",
      "New Customer": "NEW CUSTOMER",
      "Existing Customer": "EXISTING CUSTOMER",
      "New Connection": "NEW_CONNECTION",
      "Other": "OTHERCALL",
      "On Vacation": "MARK VACATION",
      "Cancelled Orders": "Cancelled",
      "Rescheduled Orders": "Rescheduled",
      "Call Back": "CALL_BACK",
    };

    // ✅ Convert type (fast)
    final mappedType = typeMap[type] ?? type;
    selectedCallTypeNotifier.value = mappedType;
    // Apply the filter and fetch data
    applyInitialPendingFilter(mappedType, context);
  }

  int totalCallBackCount = 0;
  int totalAssignToCallCenterCount = 0;
  int totalCancelledOrdersCount = 0;
  int ticketRaisedCount = 0;
  int phoneOrdersCount = 0;
  int locationShiftedCount = 0;
  int onVacationCount = 0;
  int existingCustomerCount = 0;
  int serviceRequestCount = 0;
  int otherCallCount = 0;
  int productReturnCount = 0;
  int totalallCount = 0;

  Future<void> getPendingTasksHeaderCountOld() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getPendingTasksHeaderCountOld',
    );
    try {
      // Reset counts

      ticketRaisedCount = 0;
      phoneOrdersCount = 0;
      locationShiftedCount = 0;
      onVacationCount = 0;
      existingCustomerCount = 0;
      serviceRequestCount = 0;
      otherCallCount = 0;
      totalCallBackCount = 0;
      totalAssignToCallCenterCount = 0;
      totalCancelledOrdersCount = 0;

      final assignTypes = [
        'MARK VACATION', // → onVacationCount
        'TICKET', // → ticketRaisedCount
        'OTHERCALL', // → otherCallCount
        'SHIFT_LOCATION', // → locationShiftedCount
        'PHONEORDER', // → phoneOrdersCount
        'EXISTING CUSTOMER', // → existingCustomerCount
        'SERVICE_REQUEST', // → serviceRequestCount
      ];

      final assignTypeFutures = assignTypes.map((type) {
        return FirebaseFirestore.instance
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .where("CALL_TYPE", isEqualTo: type)
            .count()
            .get();
      }).toList();

      assignTypeFutures.addAll([
        FirebaseFirestore.instance
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .where("CALL_TYPE", isEqualTo: 'CALL_BACK')
            .count()
            .get(),
        FirebaseFirestore.instance
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .where("CALL_TYPE", isEqualTo: 'CANCELLED_ORDER')
            .count()
            .get(),
      ]);

      final results = await Future.wait(assignTypeFutures);

      for (var result in results) {
        session.trackRead(
            'CUSTOMER_CARE_PENDING_TASKS', 'count', result.count ?? 0);
      }

      // Assign based on the order of assignTypes
      onVacationCount = results[0].count!;
      ticketRaisedCount = results[1].count!;
      otherCallCount = results[2].count!;
      locationShiftedCount = results[3].count!;
      phoneOrdersCount = results[4].count!;
      existingCustomerCount = results[5].count!;
      serviceRequestCount = results[6].count!;

      totalCallBackCount = results[7].count!;

      totalCancelledOrdersCount = results[8].count!;

      print("................... counts.....................");

      print(onVacationCount);
      print(ticketRaisedCount);
      print(otherCallCount);
      print(locationShiftedCount);
      print(phoneOrdersCount);
      print(existingCustomerCount);
      print(serviceRequestCount);
      print(totalCallBackCount);
      print(totalCancelledOrdersCount);
      totalAssignToCallCenterCount = results
          .take(assignTypes.length)
          .map((r) => r.count ?? 0)
          .reduce((a, b) => a + b);
      totalallCount = onVacationCount +
          ticketRaisedCount +
          otherCallCount +
          locationShiftedCount +
          productReturnCount +
          phoneOrdersCount +
          existingCustomerCount +
          serviceRequestCount +
          totalCallBackCount +
          totalCancelledOrdersCount +
          totalAssignToCallCenterCount;

      print(totalallCount.toString() + "fdddddddddddddwwwee");
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching pending task counts: $e');
      }
    } finally {
      session.end();
    }
  }

  Map<String, int> callTypeCounts = {};

  // Future<void> getPendingTasksHeaderCount() async {
  //   try {
  //     final callTypes = [
  //       'MARK VACATION',
  //       'TICKET',
  //       'OTHERCALL',
  //       'SHIFT_LOCATION',
  //       'PHONEORDER',
  //       'EXISTING CUSTOMER',
  //       'SERVICE_REQUEST',
  //       'CALL_BACK',
  //       'CANCELLED_ORDER',
  //       'NEW CUSTOMER',
  //       'NEW_CONNECTION',
  //     ];
  //
  //     final futures = callTypes.map((type) {
  //       return FirebaseFirestore.instance
  //           .collection("CUSTOMER_CARE_PENDING_TASKS")
  //           .where("CALL_TYPE", isEqualTo: type)
  //           .count()
  //           .get();
  //     }).toList();
  //
  //     final results = await Future.wait(futures);
  //
  //     for (int i = 0; i < callTypes.length; i++) {
  //       callTypeCounts[callTypes[i]] = results[i].count ?? 0;
  //     }
  //
  //     // Assign calculated totals
  //     totalAssignToCallCenterCount = callTypeCounts.entries
  //         .where((e) =>
  //     e.key != 'CALL_BACK' &&
  //         e.key != 'CANCELLED_ORDER')
  //         .map((e) => e.value)
  //         .fold(0, (a, b) => a + b);
  //
  //     totalallCount = callTypeCounts.values.fold(0, (a, b) => a + b);
  //
  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("Error in getPendingTasksHeaderCount: $e");
  //   }
  // }

  // Future<void> getPendingTasksHeaderCount() async {
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     String userID = prefs.getString('id') ?? 'Unknown';
  //
  //     final callTypes = [
  //       'MARK VACATION',
  //       'TICKET',
  //       'OTHERCALL',
  //       'SHIFT_LOCATION',
  //       'PHONEORDER',
  //       'EXISTING CUSTOMER',
  //       'SERVICE_REQUEST',
  //       'CALL_BACK',
  //       'CANCELLED_ORDER',
  //       'NEW CUSTOMER',
  //       'NEW_CONNECTION',
  //     ];
  //
  //     final futures = callTypes
  //         .where((type) => type != 'CALL_BACK')
  //         .map((type) {
  //       return FirebaseFirestore.instance
  //           .collection("CUSTOMER_CARE_PENDING_TASKS")
  //           .where("CALL_TYPE", isEqualTo: type)
  //
  //
  //           .count()
  //           .get();
  //     }).toList();
  //
  //     final results = await Future.wait(futures);
  //
  //     int resultIndex = 0;
  //     for (String type in callTypes) {
  //       if (type == 'CALL_BACK') {
  //         // ✅ Custom logic for CALL_BACK
  //         final snapshot = await FirebaseFirestore.instance
  //             .collection("CUSTOMER_CARE_PENDING_TASKS")
  //             .where("CALL_TYPE", isEqualTo: 'CALL_BACK').where("CALLED_STATUS",isNotEqualTo: "Completed")
  //             .get();
  //
  //         final filteredDocs = snapshot.docs.where((doc) {
  //           final data = doc.data();
  //           if (!data.containsKey("SPECIFIED_ASSIGNED_ID")) return true;
  //           final ids = data["SPECIFIED_ASSIGNED_ID"];
  //           return ids is List && ids.contains(userID);
  //         }).toList();
  //
  //         callTypeCounts['CALL_BACK'] = filteredDocs.length;
  //       } else {
  //         callTypeCounts[type] = results[resultIndex].count ?? 0;
  //         resultIndex++;
  //       }
  //     }
  //
  //     // Calculate totals
  //     totalAssignToCallCenterCount = callTypeCounts.entries
  //         .where((e) => e.key != 'CALL_BACK' && e.key != 'CANCELLED_ORDER')
  //         .map((e) => e.value)
  //         .fold(0, (a, b) => a + b);
  //
  //     totalallCount = callTypeCounts.values.fold(0, (a, b) => a + b);
  //
  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("Error in getPendingTasksHeaderCount: $e");
  //   }
  // }
  bool isLoadingHeaderCount = false;
  Future<void> getPendingTasksHeaderCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getPendingTasksHeaderCount',
    );
    isLoadingHeaderCount = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      String userID = prefs.getString('id') ?? 'Unknown';

      // Construct backend API endpoint URL matching selectAllCustomersIdApi pattern
      final uri = Uri.parse('$backendUrl/api/pending-tasks-header-count');

      final body = {
        'userID': userID,
      };

      // Execute HTTP POST request to BigQuery backend service
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      print(response.statusCode);

      if (response.statusCode != 200) {
        debugPrint(
            'getPendingTasksHeaderCount failed: ${response.statusCode} ${response.body}');
        isLoadingHeaderCount = false;
        notifyListeners();
        return;
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;

      if (decoded['success'] != true) {
        debugPrint(
            'getPendingTasksHeaderCount error: ${decoded['message'] ?? decoded['error']}');
        isLoadingHeaderCount = false;
        notifyListeners();
        return;
      }

      final data = decoded['data'] as Map<String, dynamic>?;

      if (data != null) {
        final Map<String, dynamic> rawCounts =
        Map<String, dynamic>.from(data['callTypeCounts'] ?? {});

        // Populate callTypeCounts map
        rawCounts.forEach((key, value) {
          callTypeCounts[key] = (value as num).toInt();
        });

        // Set totals calculated by BigQuery backend
        totalAssignToCallCenterCount =
            (data['totalAssignToCallCenterCount'] as num?)?.toInt() ?? 0;

        totalallCount = (data['totalallCount'] as num?)?.toInt() ?? 0;

        print(
            "Cancelled & Rescheduled Phone Orders Count: ${callTypeCounts['Cancelled & Rescheduled Phone Orders']}");
        print("Cancelled Count: ${callTypeCounts['Cancelled']}");
        print("Rescheduled Count: ${callTypeCounts['Rescheduled']}");
        print("OTHERCALL Count: ${callTypeCounts['OTHERCALL']}");
      }

      notifyListeners();
    } catch (e, st) {
      debugPrint("Error in getPendingTasksHeaderCount: $e");
      print(e);
      print(st);
    } finally {
      isLoadingHeaderCount = false;
      notifyListeners();
      session.end();
    }
  }
  // Future<void> getPendingTasksHeaderCount() async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'getPendingTasksHeaderCount',
  //   );
  //   isLoadingHeaderCount = true;
  //   notifyListeners();
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     String userID = prefs.getString('id') ?? 'Unknown';
  //
  //     final callTypes = [
  //       'MARK VACATION',
  //       'TICKET',
  //       'OTHERCALL',
  //       'SHIFT_LOCATION',
  //       'PHONEORDER',
  //       'EXISTING CUSTOMER',
  //       'SERVICE_REQUEST',
  //       'CALL_BACK',
  //       'CANCELLED_ORDER',
  //       'NEW CUSTOMER',
  //       'NEW_CONNECTION',
  //       'PRODUCT RETURN',
  //     ];
  //
  //     // Optimized: Use count queries for types that don't need document-level filtering
  //     // PHONEORDER and CALL_BACK need to fetch documents for filtering
  //     final countFutures = <String, Future<int>>{};
  //     Future<QuerySnapshot>? callBackFuture;
  //     Future<QuerySnapshot>? phoneOrderFuture;
  //
  //     for (String type in callTypes) {
  //       if (type == "PHONEORDER") {
  //         // PHONEORDER needs to filter by both PHONE_ORDER_STATUS and CALLED_STATUS
  //         // Since we can't use whereNotIn with isNotEqualTo, fetch documents and filter in memory
  //         phoneOrderFuture = FirebaseFirestore.instance
  //             .collection("CUSTOMER_CARE_PENDING_TASKS")
  //             .where("CALL_TYPE", isEqualTo: "PHONEORDER")
  //             .where("PHONE_ORDER_STATUS",
  //                 whereNotIn: ["CANCELLED", "Rescheduled"]).get();
  //       } else if (type == 'CALL_BACK') {
  //         // CALL_BACK needs to fetch documents to check SPECIFIED_ASSIGNED_ID array
  //         callBackFuture = FirebaseFirestore.instance
  //             .collection("CUSTOMER_CARE_PENDING_TASKS")
  //             .where("CALL_TYPE", isEqualTo: "CALL_BACK")
  //             .where("CALLED_STATUS", isNotEqualTo: "Completed")
  //             .get();
  //       } else {
  //         // Use count query for all other types
  //         countFutures[type] = FirebaseFirestore.instance
  //             .collection("CUSTOMER_CARE_PENDING_TASKS")
  //             .where("CALL_TYPE", isEqualTo: type)
  //             // .where("CALLED_STATUS", isNotEqualTo: "Completed")
  //             .count()
  //             .get()
  //             .then((snapshot) => snapshot.count ?? 0);
  //       }
  //     }
  //
  //     // Add cancelled and rescheduled count queries
  //     final cancelledCountFuture = FirebaseFirestore.instance
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where("CALL_TYPE", isEqualTo: "PHONEORDER")
  //         .where("PHONE_ORDER_STATUS", isEqualTo: "CANCELLED")
  //         .where("CANCELLED_BY_DESIGNATION", isNotEqualTo: "Customer Care")
  //         .count()
  //         .get()
  //         .then((snapshot) => snapshot.count ?? 0);
  //
  //     final rescheduledCountFuture = FirebaseFirestore.instance
  //         .collection("CUSTOMER_CARE_LOGS")
  //         .where("CALLED_STATUS", isEqualTo: "Rescheduled")
  //         .count()
  //         .get()
  //         .then((snapshot) => snapshot.count ?? 0);
  //
  //     // Execute all queries in parallel
  //     final allFutures = <Future>[];
  //     allFutures.addAll(countFutures.values);
  //     if (callBackFuture != null) {
  //       allFutures.add(callBackFuture);
  //     }
  //     if (phoneOrderFuture != null) {
  //       allFutures.add(phoneOrderFuture);
  //     }
  //     allFutures.addAll([cancelledCountFuture, rescheduledCountFuture]);
  //
  //     await Future.wait(allFutures);
  //
  //     // Process count results - all futures are already resolved
  //     for (String type in callTypes) {
  //       if (type == 'PHONEORDER') {
  //         // Process PHONEORDER documents to filter out Completed status
  //         final snapshot = await phoneOrderFuture!;
  //         session.trackRead(
  //             'CUSTOMER_CARE_PENDING_TASKS', 'get', snapshot.docs.length);
  //         final filteredDocs = snapshot.docs.where((doc) {
  //           final data = doc.data() as Map<String, dynamic>?;
  //           if (data == null) return false;
  //           final calledStatus = data['CALLED_STATUS'];
  //           // return calledStatus != 'Completed';
  //           return true;
  //         }).toList();
  //         callTypeCounts[type] = filteredDocs.length;
  //       } else if (type == 'CALL_BACK') {
  //         // Process CALL_BACK documents to check SPECIFIED_ASSIGNED_ID
  //         final snapshot = await callBackFuture!;
  //         session.trackRead(
  //             'CUSTOMER_CARE_PENDING_TASKS', 'get', snapshot.docs.length);
  //         final filteredDocs = snapshot.docs.where((doc) {
  //           final data = doc.data() as Map<String, dynamic>?;
  //           if (data == null || !data.containsKey("SPECIFIED_ASSIGNED_ID"))
  //             return true;
  //           final ids = data["SPECIFIED_ASSIGNED_ID"];
  //           return ids is List && ids.contains(userID);
  //         }).toList();
  //         callTypeCounts[type] = filteredDocs.length;
  //       } else {
  //         // Get count from already-resolved future
  //         callTypeCounts[type] = await countFutures[type]!;
  //         session.trackRead(
  //             'CUSTOMER_CARE_PENDING_TASKS', 'count', callTypeCounts[type]!);
  //       }
  //     }
  //
  //     // Get cancelled and rescheduled counts (already resolved)
  //     final cancelledCount = await cancelledCountFuture;
  //     session.trackRead('CUSTOMER_CARE_LOGS', 'count', cancelledCount);
  //     final rescheduledCount = await rescheduledCountFuture;
  //     session.trackRead('CUSTOMER_CARE_LOGS', 'count', rescheduledCount);
  //
  //     // Set combined count
  //     callTypeCounts['Cancelled & Rescheduled Phone Orders'] =
  //         cancelledCount + rescheduledCount;
  //     print(
  //         "Cancelled & Rescheduled Phone Orders Count: ${callTypeCounts['Cancelled & Rescheduled Phone Orders']}");
  //
  //     // Set individual counts for dashboard
  //     callTypeCounts['Cancelled'] = cancelledCount;
  //     callTypeCounts['Rescheduled'] = rescheduledCount;
  //     print("Cancelled Count: ${callTypeCounts['Cancelled']}");
  //     print("Rescheduled Count: ${callTypeCounts['Rescheduled']}");
  //
  //     // Calculate totals
  //     totalAssignToCallCenterCount = callTypeCounts.entries
  //         .where((e) =>
  //             e.key != 'CALL_BACK' &&
  //             e.key != 'CANCELLED_ORDER' &&
  //             e.key != 'CANCELLED_ORDER' &&
  //             e.key != 'Cancelled & Rescheduled Phone Orders')
  //         .map((e) => e.value)
  //         .fold(0, (a, b) => a + b);
  //     print(callTypeCounts['OTHERCALL']);
  //     print("callTypeCounts['Cancelled']");
  //     totalallCount = callTypeCounts.entries
  //         .where((e) =>
  //             // e.key != 'CALL_BACK' &&
  //             //     e.key != 'CANCELLED_ORDER' &&
  //             e.key != 'Cancelled' &&
  //             e.key != 'Rescheduled' &&
  //             e.key != 'Cancelled & Rescheduled Phone Orders')
  //         .map((e) => e.value)
  //         .fold(0, (a, b) => a + b);
  //     // totalallCount = callTypeCounts.values.fold(0, (a, b) => a + b);
  //
  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("Error in getPendingTasksHeaderCount: $e");
  //   } finally {
  //     isLoadingHeaderCount = false;
  //     notifyListeners();
  //     session.end();
  //   }
  // }

  int getCountForCallType(String type) => callTypeCounts[type] ?? 0;

  int getCancelledAndRescheduledCount() =>
      callTypeCounts['Cancelled & Rescheduled Phone Orders'] ?? 0;

  // Fetch all status counts for dashboard
  Future<void> fetchAllStatusCounts() async {
    try {
      await Future.wait([
        fetchAllPendingCallBackCount(),
        fetchAllPendingTaskTicketRaisedCount(),
        fetchAllPendingTaskPhoneOrderCount(),
        fetchAllPendingTaskLocationShiftedCount(),
        fetchAllPendingTaskNewCustomerCount(),
        fetchAllPendingTaskExistingCustomerCount(),
        fetchAllPendingServiceRequestCount(),
        fetchAllPendingOtherCallCount(),
        fetchAllPendingReturnProductCount(),
        fetchAllPendingNewConnectionCount(),
        fetchCancelledOrdersStatusCounts(),
        fetchRescheduledOrdersStatusCounts(),
      ]);
      print("All status counts fetched successfully");
    } catch (e) {
      print("Error fetching status counts: $e");
    }
  }

  // Future<void> getPendingTasksHeaderCount() async {
  //   try {
  //     // Reset counts using a map
  //     final callTypeCounters = {
  //       'MARK VACATION': 0,
  //       'TICKET': 0,
  //       'OTHERCALL': 0,
  //       'SHIFT_LOCATION': 0,
  //       'PHONEORDER': 0,
  //       'EXISTING CUSTOMER': 0,
  //       'SERVICE_REQUEST': 0,
  //       'CALL_BACK': 0,
  //       'CANCELLED_ORDER': 0,
  //     };
  //
  //     // Create list of futures for each call type
  //     final futures = callTypeCounters.keys.map((type) {
  //       return FirebaseFirestore.instance
  //           .collection("CUSTOMER_CARE_PENDING_TASKS")
  //           .where("CALL_TYPE", isEqualTo: type)
  //           .count()
  //           .get();
  //     }).toList();
  //
  //     final results = await Future.wait(futures);
  //
  //     // Assign the fetched counts back to the map
  //     int index = 0;
  //     for (final type in callTypeCounters.keys) {
  //       callTypeCounters[type] = results[index++].count ?? 0;
  //     }
  //
  //     // Assign values to respective variables (if needed individually)
  //     onVacationCount = callTypeCounters['MARK VACATION']!;
  //     ticketRaisedCount = callTypeCounters['TICKET']!;
  //     otherCallCount = callTypeCounters['OTHERCALL']!;
  //     locationShiftedCount = callTypeCounters['SHIFT_LOCATION']!;
  //     phoneOrdersCount = callTypeCounters['PHONEORDER']!;
  //     existingCustomerCount = callTypeCounters['EXISTING CUSTOMER']!;
  //     serviceRequestCount = callTypeCounters['SERVICE_REQUEST']!;
  //     totalCallBackCount = callTypeCounters['CALL_BACK']!;
  //     totalCancelledOrdersCount = callTypeCounters['CANCELLED_ORDER']!;
  //
  //     // Compute totals
  //     totalAssignToCallCenterCount = callTypeCounters.entries
  //         .where((e) => e.key != 'CALL_BACK' && e.key != 'CANCELLED_ORDER')
  //         .map((e) => e.value)
  //         .fold(0, (a, b) => a + b);
  //
  //     totalallCount = callTypeCounters.values.fold(0, (a, b) => a + b);
  //
  //     // Debug print
  //     print('Total All Count: $totalallCount');
  //     notifyListeners();
  //   } catch (e) {
  //     if (kDebugMode) {
  //       print('Error fetching pending task counts: $e');
  //     }
  //   }
  // }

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
//       var baseQuery = db
//           .collection("CUSTOMER_CARE_PENDING_TASKS")
//           .where("CALL_TYPE", isEqualTo: callType);
//
//       if (callType == "CALL_BACK") {
//         print("hreererereree");
//         baseQuery = baseQuery.where("SPECIFIED_ASSIGNED_ID", isEqualTo: userID);
//       }
//
//       // Filters
//       if (pendingSearchController.text.isNotEmpty) {
//         baseQuery = baseQuery.where("SEARCHABLE_FIELD", arrayContainsAny: [pendingSearchController.text]);
//       }
//       if (fromDate != null) {
//         baseQuery = baseQuery.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
//       }
//       if (toDate != null) {
//         DateTime endOfDay = DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
//         baseQuery = baseQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
//       }
//       if (selectedPendingTaskRegion.value != null &&
//           selectedPendingTaskRegion.value != "Select Region") {
//         baseQuery = baseQuery.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
//       }
//       if (selectedPendingTaskRoute.value != null &&
//           selectedPendingTaskRoute.value != "Select Route") {
//         baseQuery = baseQuery.where("ROUTE", isEqualTo: selectedPendingTaskRoute.value);
//       }
//
//       // Count
//       final countSnap = await baseQuery.count().get();
//       pendingTaskDocCount = countSnap.count ?? 0;
//
//
//       print("Total documents found with filters: $pendingTaskDocCount");
//
//       // First page
//       var  firstPageQuery = baseQuery
//           .orderBy("CREATED_AT", descending: true)
//           .limit(pendingTaskPageSize);
//
//       final snapshot = await firstPageQuery.get();
//
//       if (snapshot.docs.isNotEmpty) {
//         print("Fetched ${snapshot.docs.length} documents with initial filters");
//         pendingTaskPages = [snapshot.docs];
//         pendingTaskCurrentPageIndex = 0;
//         pendingTaskLastDocument = snapshot.docs.last;
//         processFetchedActivities(snapshot.docs);
//       } else {
//         pendingTaskPages.clear();
//         pendingTaskList.clear();
//         filterpendingTaskList.clear();
//         pendingTaskCurrentPageIndex = -1;
//       }
//     } catch (e) {
//       print("Error fetching initial pending tasks: $e");
//     } finally {
//       isLoadingFetchpendingTask = false;
//       notifyListeners();
//     }
//   }

//   Future<void> applyInitialPendingFilter(String callType, BuildContext context) async {
//     print("Started applyInitialPendingFilter calltype = $callType");
//     isLoadingFetchpendingTask = true;
//     notifyListeners();
//     CustomerCareWebMainProvider pro =
//     Provider.of<CustomerCareWebMainProvider>(context, listen: false);
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       String userID = prefs.getString('id') ?? 'Unknown';
//       print("User ID: $userID");
//       var baseQuery;
//       // Base query: fetch all documents where CALL_TYPE matches
//       if( callType == "Cancelled") {
//         print("reeree11reeree11000000000000000");
//
//         print("Cancelled call type selected");
//         baseQuery = db
//             .collection("CUSTOMER_CARE_LOGS")
//             .where("CALL_TYPE", isEqualTo: "PHONEORDER").
//         where("PHONE_ORDER_STATUS",isEqualTo: "CANCELLED").
//         where("CANCELLED_BY_DESIGNATION",isNotEqualTo: "Customer Care");
//
//       }
//       else if(callType == "Rescheduled") {
//         print("reeree11reeree11");
//         baseQuery = db
//             .collection("CUSTOMER_CARE_LOGS")
//             .where("CALL_TYPE", isEqualTo: "PHONEORDER").
//         where("PHONE_ORDER_STATUS",isEqualTo: "Rescheduled").where("RESCHEDULED_BY_DESIGNATION",isNotEqualTo: "Customer Care");
//       }
//       else   if( callType == "PHONEORDER") {
//         baseQuery = db
//             .collection("CUSTOMER_CARE_PENDING_TASKS")
//             .where("CALL_TYPE", isEqualTo: "PHONEORDER");
//             // .where("PHONE_ORDER_STATUS", whereNotIn: ["CANCELLED", "Rescheduled"]);
//
//
//       }
//       else   if( callType == "ALL" || callType =="All") {
//         baseQuery = db
//             .collection("CUSTOMER_CARE_PENDING_TASKS");
//       }
//
//       else{
//
//         baseQuery = db
//             .collection("CUSTOMER_CARE_PENDING_TASKS")
//             .where("CALL_TYPE", isEqualTo: callType);
//
//       }
//
//       // Additional filters
//       if (pendingSearchController.text.isNotEmpty) {
//         baseQuery = baseQuery.where(
//           "SEARCHABLE_FIELD",
//           arrayContainsAny: [pendingSearchController.text.toLowerCase()],
//         );
//         isPendingTskFilterActive = true;
//       }
//       print(selectedChannelFilter);
//       print("selectedChannelFilter");
//       if(selectedChannelFilter != null && selectedChannelFilter != "Channel" ){
//
//         baseQuery = baseQuery.where("SELECTED_CHANNEL", isEqualTo: selectedChannelFilter);
//         isPendingTskFilterActive = true;
//       }
//
//       if (pro.selectedProductName.value != null &&
//           pro. selectedProductName.value?.productName != "Product") {
//         baseQuery = baseQuery.where("PRODUCTS_IDS",
//             arrayContains:  pro.selectedProductName.value?.productId!);
//         isPendingTskFilterActive = true;
//       }
//
//       if (fromDate != null) {
//         baseQuery = baseQuery.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
//         isPendingTskFilterActive = true;
//       }
//
//       if (toDate != null) {
//         DateTime endOfDay = DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
//         baseQuery = baseQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
//         isPendingTskFilterActive = true;
//       }
//
//       if (selectedPendingTaskRegion.value != null &&
//           selectedPendingTaskRegion.value != "Select Region") {
//         baseQuery = baseQuery.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
//         isPendingTskFilterActive = true;
//       }
//
//       if (selectedPendingTaskRoute.value != null && selectedPendingTaskRoute.value != "Select Route") {
//         print("route filter callled");
//         if(callType =="SHIFT_LOCATION") {
//           baseQuery = baseQuery.where(
//               "SHIFTED_ROUTE", isEqualTo: selectedPendingTaskRoute.value);
//         }else{
//           baseQuery = baseQuery.where(
//               "ROUTE_NUMBER", isEqualTo: selectedPendingTaskRoute.value);
//         }
//         isPendingTskFilterActive = true;
//       }
//       if(pro.selectedComplaintType.value != null && pro.selectedComplaintType.value?.name != "Complaint"){
//
//         print("pro.selectedComplaintType");
//         baseQuery = baseQuery.where("MAIN_ISSUE_ID", isEqualTo: pro.selectedComplaintType.value?.id!);
//         isPendingTskFilterActive = true;
//       }
//       if(pro.selectedStatusFilter != null && pro.selectedStatusFilter != "Status" ){
//
//         baseQuery = baseQuery.where("CALLED_STATUS", isEqualTo: pro.selectedStatusFilter);
//         isPendingTskFilterActive = true;
//       }
//
//
//
//
//       // Count total documents
//       final countSnap = await baseQuery.count().get();
//       pendingTaskDocCount = countSnap.count ?? 0;
//
//       // Get first page of results
//       var firstPageQuery = baseQuery
//           .orderBy("CREATED_AT", descending: false)
//           .limit(pendingTaskPageSize);
//
//       final snapshot = await firstPageQuery.get();
//
//       final List<QueryDocumentSnapshot> rawDocs = snapshot.docs;
//
//       if (rawDocs.isEmpty) {
//         print("No documents found.");
//         pendingTaskPages.clear();
//         pendingTaskList.clear();
//         filterpendingTaskList.clear();
//         pendingTaskCurrentPageIndex = -1;
//         return;
//       }
//
//       print("Fetched ${rawDocs.length} documents with initial filters");
//
// // 🔒 PHONEORDER ONLY
//       if (callType == "PHONEORDER") {
//         final filteredDocs = rawDocs.where((doc) {
//           final data = doc.data() as Map<String, dynamic>;
//           final status = data["PHONE_ORDER_STATUS"];
//           return status != "CANCELLED" && status != "Rescheduled";
//         }).toList();
//
//         if (filteredDocs.isEmpty) return;
//
//         pendingTaskPages = [filteredDocs];
//         pendingTaskCurrentPageIndex = 0;
//         pendingTaskLastDocument = filteredDocs.last;
//         processFetchedActivities(filteredDocs);
//         return;
//       }
//
// // 🔒 CALL_BACK ONLY
//       if (callType == "CALL_BACK") {
//         final assignedDocs = rawDocs.where((doc) {
//           final data = doc.data() as Map<String, dynamic>;
//           if (!data.containsKey("SPECIFIED_ASSIGNED_ID")) return true;
//
//           final ids = data["SPECIFIED_ASSIGNED_ID"];
//           return ids is List && ids.contains(userID);
//         }).toList();
//
//         if (assignedDocs.isEmpty) return;
//
//         pendingTaskPages = [assignedDocs];
//         pendingTaskCurrentPageIndex = 0;
//         pendingTaskLastDocument = assignedDocs.last;
//         processFetchedActivities(assignedDocs);
//         return;
//       }
//
// // 🔒 ALL OTHER CALL TYPES (INCLUDING PRODUCT RETURN)
//       pendingTaskPages = [rawDocs];
//       pendingTaskCurrentPageIndex = 0;
//       pendingTaskLastDocument = rawDocs.last;
//       processFetchedActivities(rawDocs);
//
//
//       // if (snapshot.docs.isNotEmpty) {
//       //   print("Fetched ${snapshot.docs.length} documents with initial filters");
//       //
//       //   // ✅ Only separate assigned tasks if CALL_TYPE is CALL_BACK
//       //   List<QueryDocumentSnapshot> userAssignedDocs = [];
//       //   print("dfgmmmmmmmmmmmmmmmm $userID");
//       //   if (callType == "CALL_BACK") {
//       //     // userAssignedDocs = snapshot.docs
//       //     //     .where((doc) =>
//       //     // doc.data().containsKey("SPECIFIED_ASSIGNED_ID") && (doc["SPECIFIED_ASSIGNED_ID"] as List).contains(userID)
//       //     // ).toList();
//       //     // doc.data().containsKey("SPECIFIED_ASSIGNED_ID") &&
//       //     //     doc["SPECIFIED_ASSIGNED_ID"] == userID)
//       //     //     .toList();
//       //
//       //     userAssignedDocs = snapshot.docs.where((doc) {
//       //       final data = doc.data();
//       //
//       //       // Case 1: Key doesn't exist
//       //       if (!data.containsKey("SPECIFIED_ASSIGNED_ID")) return true;
//       //
//       //       // Case 2: Key exists and contains userID
//       //       final ids = data["SPECIFIED_ASSIGNED_ID"];
//       //       return ids is List && ids.contains(userID);
//       //     }).toList();
//       //
//       //     print("CALL_BACK assigned to current user: ${userAssignedDocs.length}");
//       //     pendingTaskPages = [userAssignedDocs];
//       //     pendingTaskCurrentPageIndex = 0;
//       //     pendingTaskLastDocument = userAssignedDocs.last;
//       //     processFetchedActivities(userAssignedDocs);
//       //   }
//       //   else{
//       //     // Continue with normal flow
//       //     pendingTaskPages = [snapshot.docs];
//       //     pendingTaskCurrentPageIndex = 0;
//       //     pendingTaskLastDocument = snapshot.docs.last;
//       //     processFetchedActivities(snapshot.docs);
//       //   }
//       //
//       //
//       // } else {
//       //   print("No documents found.");
//       //   pendingTaskPages.clear();
//       //   pendingTaskList.clear();
//       //   filterpendingTaskList.clear();
//       //   pendingTaskCurrentPageIndex = -1;
//       // }
//     } catch (e) {
//       print("Error fetching initial pending tasks: $e");
//     } finally {
//       isLoadingFetchpendingTask = false;
//       notifyListeners();
//     }
//   }

  Future<void> applyInitialPendingFilter(
    String callType,
    BuildContext context,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'applyInitialPendingFilter',
    );
    isLoadingFetchpendingTask = true;
    notifyListeners();

    final pro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    try {
      final prefs = await SharedPreferences.getInstance();
      final String userID = prefs.getString('id') ?? 'Unknown';
      print("User ID: $userID");

      Query baseQuery;

      // ---------------- BASE QUERY ----------------
      if (callType == "Cancelled") {
        print(callType);
        print("callTyp11111111e");
        baseQuery = db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALL_TYPE", isEqualTo: "PHONEORDER")
            .where("PHONE_ORDER_STATUS", isEqualTo: "CANCELLED")
            .where("CANCELLED_BY_DESIGNATION", isNotEqualTo: "Customer Care");
      } else if (callType == "Rescheduled") {
        baseQuery = db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALLED_STATUS", isEqualTo: "Rescheduled");
      } else if (callType == "PHONEORDER") {
        baseQuery = db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .where("CALL_TYPE", isEqualTo: "PHONEORDER")
            .where("PHONE_ORDER_STATUS", isEqualTo: 'PENDING');
      } else if (callType == "ALL" || callType == "All") {
        baseQuery = db.collection("CUSTOMER_CARE_PENDING_TASKS");
      } else {
        baseQuery = db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .where("CALL_TYPE", isEqualTo: callType);
      }

      // ---------------- EXTRA FILTERS ----------------
      if (pendingSearchController.text.isNotEmpty) {
        baseQuery = baseQuery.where(
          "SEARCHABLE_FIELD",
          arrayContainsAny: [pendingSearchController.text.toLowerCase()],
        );
        isPendingTskFilterActive = true;
      }

      if (selectedChannelFilter != null && selectedChannelFilter != "Channel") {
        baseQuery = baseQuery.where(
          "SELECTED_CHANNEL",
          isEqualTo: selectedChannelFilter == 'Wati'
              ? 'WhatsApp'
              : selectedChannelFilter,
        );
        isPendingTskFilterActive = true;
      }

      if (pro.selectedProductName.value != null &&
          pro.selectedProductName.value?.productName != "Product") {
        baseQuery = baseQuery.where(
          "PRODUCTS_IDS",
          arrayContains: pro.selectedProductName.value!.productId,
        );
        isPendingTskFilterActive = true;
      }

      if (fromDate != null) {
        baseQuery = baseQuery.where(
          "CREATED_AT",
          isGreaterThanOrEqualTo: fromDate,
        );
        isPendingTskFilterActive = true;
      }

      if (toDate != null) {
        final endOfDay = DateTime(
          toDate!.year,
          toDate!.month,
          toDate!.day,
          23,
          59,
          59,
        );
        baseQuery = baseQuery.where(
          "CREATED_AT",
          isLessThanOrEqualTo: endOfDay,
        );
        isPendingTskFilterActive = true;
      }
      if (selectedAgentFilter != null && selectedAgentFilter != "Agent") {
        baseQuery =
            baseQuery.where('ADDED_BY_NAME', isEqualTo: selectedAgentFilter);
        isPendingTskFilterActive = true;
      }
      if (selectedPendingTaskRegion.value != null &&
          selectedPendingTaskRegion.value != "Select Region") {
        baseQuery = baseQuery.where(
          "REGION",
          isEqualTo: selectedPendingTaskRegion.value,
        );
        isPendingTskFilterActive = true;
      }

      if (selectedPendingTaskRoute.value != null &&
          selectedPendingTaskRoute.value != "Select Route") {
        if (callType == "SHIFT_LOCATION") {
          baseQuery = baseQuery.where(
            "SHIFTED_ROUTE",
            isEqualTo: selectedPendingTaskRoute.value,
          );
        } else {
          baseQuery = baseQuery.where(
            "ROUTE_NUMBER",
            isEqualTo: selectedPendingTaskRoute.value,
          );
        }
        isPendingTskFilterActive = true;
      }

      if (pro.selectedComplaintType.value != null &&
          pro.selectedComplaintType.value?.name != "Complaint") {
        baseQuery = baseQuery.where(
          "MAIN_ISSUE_ID",
          isEqualTo: pro.selectedComplaintType.value!.id,
        );
        isPendingTskFilterActive = true;
      }

      if (pro.selectedStatusFilter != null &&
          pro.selectedStatusFilter != "Status") {
        baseQuery = baseQuery.where(
          "CALLED_STATUS",
          whereIn: [
            pro.selectedStatusFilter,
            pro.selectedStatusFilter?.toUpperCase()
          ],
        );
        isPendingTskFilterActive = true;
      }
      final countFuture = baseQuery.count().get();
      // ---------------- FETCH ALL (FOR COUNT) ----------------
      final dataFuture =
          baseQuery.orderBy("CREATED_AT", descending: false).get();
      final snapshot = await dataFuture;
      session.trackRead(
          'CUSTOMER_CARE_PENDING_TASKS', 'get', snapshot.docs.length);
      List<QueryDocumentSnapshot> docs = snapshot.docs;

      // ---------------- CLIENT FILTERS ----------------
      // if (callType == "PHONEORDER") {
      //   docs = docs.where((doc) {
      //     final data = doc.data() as Map<String, dynamic>;
      //     final status = data["PHONE_ORDER_STATUS"];
      //     return status != "CANCELLED" &&
      //         status != "Rescheduled";
      //   }).toList();
      // }

      if (callType == "ALL" || callType == "All") {
        docs = docs.where((doc) {
          final data = doc.data() as Map<String, dynamic>;

          final callType = data["CALL_TYPE"];

          if (callType == "PHONEORDER") {
            final status = data["PHONE_ORDER_STATUS"];

            return status == null ||
                status.toString().trim().isEmpty ||
                status.toString().toUpperCase() == "PENDING";
          } else if (callType == null) {
            final status = data["PHONE_ORDER_STATUS"];
            return status == null ||
                status.toString().trim().isEmpty ||
                status.toString().toUpperCase() == "PENDING";
          } else if (callType == "CALL_BACK") {
            final ids = data["SPECIFIED_ASSIGNED_ID"];
            if (ids == null) return true;
            return ids is List && ids.contains(userID);
          } else {
            return true;
          }
        }).toList();
      }
      if (callType == "CALL_BACK") {
        docs = docs.where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          if (!data.containsKey("SPECIFIED_ASSIGNED_ID")) return true;
          final ids = data["SPECIFIED_ASSIGNED_ID"];
          return ids is List && ids.contains(userID);
        }).toList();
      }

      // ---------------- FINAL COUNT ----------------

      // ---------------- FIRST PAGE ----------------
      final firstPageDocs = docs.take(pendingTaskPageSize).toList();

      if (firstPageDocs.isEmpty) {
        pendingTaskList.clear();
        filterpendingTaskList.clear();
        pendingTaskPages.clear();
        pendingTaskCurrentPageIndex = -1;
      } else {
        pendingTaskPages = [firstPageDocs];
        pendingTaskCurrentPageIndex = 0;
        pendingTaskLastDocument = firstPageDocs.last;
        processFetchedActivities(firstPageDocs);
      }

      isLoadingFetchpendingTask = false;
      notifyListeners();

      // ---------------- BACKGROUND COUNT ----------------
      final countSnapshot = await countFuture;
      session.trackRead(
          'CUSTOMER_CARE_PENDING_TASKS', 'count', countSnapshot.count ?? 0);

      pendingTaskDocCount = docs.length ?? 0;
      print(
          "////////////////////////////count$pendingTaskDocCount///////////////////");
      notifyListeners(); // update count later
    } catch (e) {
      print("Error fetching initial pending tasks: $e");
      isLoadingFetchpendingTask = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> fetchNextActivity(String callType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchNextActivity',
    );
    if (pendingTaskCurrentPageIndex + 1 >=
        (pendingTaskDocCount / pendingTaskPageSize).ceil()) {
      print(
          "No more pages to fetch. Total pages: ${(pendingTaskDocCount / pendingTaskPageSize).ceil()}");
      return;
    }

    isLoadingFetchpendingTask = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      String userID = prefs.getString('id') ?? 'Unknown';
      print(userID + "FDDFDFFDFFF");

      var baseQuery;
      // Handle "ALL" call type - fetch all documents without CALL_TYPE filter
      // if (callType == "ALL") {
      //   baseQuery = db.collection("CUSTOMER_CARE_PENDING_TASKS");
      // }
      // else {
      //   baseQuery = db
      //       .collection("CUSTOMER_CARE_PENDING_TASKS")
      //       .where("CALL_TYPE", isEqualTo: callType);
      // }

      // if( callType == "Cancelled") {
      //   print("reeree11reeree11000000000000000");
      //
      //   print("Cancelled call type selected");
      //   baseQuery = db
      //       .collection("CUSTOMER_CARE_LOGS")
      //       .where("CALL_TYPE", isEqualTo: "PHONEORDER").
      //   where("PHONE_ORDER_STATUS",isEqualTo: "CANCELLED").
      //   where("CANCELLED_BY_DESIGNATION",isNotEqualTo: "Customer Care")
      //       .orderBy("RESCHEDULED_BY_DESIGNATION")
      //       .orderBy("CREATED_AT", descending: true).limit(pendingTaskPageSize);
      //
      // }
      // else if(callType == "Rescheduled") {
      //   print("reeree11reeree11");
      //   baseQuery = db
      //       .collection("CUSTOMER_CARE_LOGS")
      //       .where("CALL_TYPE", isEqualTo: "PHONEORDER").
      //   where("PHONE_ORDER_STATUS",isEqualTo: "Rescheduled")
      //       .where("RESCHEDULED_BY_DESIGNATION",isNotEqualTo: "Customer Care")
      //       .orderBy("RESCHEDULED_BY_DESIGNATION")
      //       .orderBy("CREATED_AT", descending: true).limit(pendingTaskPageSize);
      // }
      // else   if( callType == "PHONEORDER") {
      //   baseQuery = db
      //       .collection("CUSTOMER_CARE_PENDING_TASKS")
      //       .where("CALL_TYPE", isEqualTo: "PHONEORDER")
      //       .orderBy("CREATED_AT", descending: true).limit(pendingTaskPageSize);
      //   // .where("PHONE_ORDER_STATUS", whereNotIn: ["CANCELLED", "Rescheduled"]);
      //
      //
      // }
      // else   if( callType == "ALL" || callType =="All") {
      //   baseQuery = db
      //       .collection("CUSTOMER_CARE_PENDING_TASKS")
      //       .orderBy("CREATED_AT", descending: true).limit(pendingTaskPageSize);
      // }
      //
      // else{
      //
      //   baseQuery = db
      //       .collection("CUSTOMER_CARE_PENDING_TASKS")
      //       .where("CALL_TYPE", isEqualTo: callType);
      //
      // }

      // if (callType == "CALL_BACK") {
      //   baseQuery = baseQuery.where("SPECIFIED_ASSIGNED_ID", isEqualTo: userID);
      // }
      if (callType == "Cancelled") {
        print(callType);
        print("callTyp11111111e");
        baseQuery = db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALL_TYPE", isEqualTo: "PHONEORDER")
            .where("PHONE_ORDER_STATUS", isEqualTo: "CANCELLED")
            .where("CANCELLED_BY_DESIGNATION", isNotEqualTo: "Customer Care");
      } else if (callType == "Rescheduled") {
        baseQuery = db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CALLED_STATUS", isEqualTo: "Rescheduled");
      } else if (callType == "PHONEORDER") {
        baseQuery = db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .where("CALL_TYPE", isEqualTo: "PHONEORDER")
            .where("PHONE_ORDER_STATUS", isEqualTo: 'PENDING');
      } else if (callType == "ALL" || callType == "All") {
        baseQuery = db.collection("CUSTOMER_CARE_PENDING_TASKS");
      } else {
        baseQuery = db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .where("CALL_TYPE", isEqualTo: callType);
      }
      if (pendingSearchController.text.isNotEmpty) {
        baseQuery = baseQuery.where("SEARCHABLE_FIELD",
            arrayContainsAny: [pendingSearchController.text.toLowerCase()]);
      }
      if (fromDate != null) {
        baseQuery =
            baseQuery.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        baseQuery =
            baseQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
      }
      if (selectedPendingTaskRegion.value != null &&
          selectedPendingTaskRegion.value != "Select Region") {
        baseQuery = baseQuery.where("REGION",
            isEqualTo: selectedPendingTaskRegion.value);
      }
      if (selectedPendingTaskRoute.value != null &&
          selectedPendingTaskRoute.value != "Select Route") {
        baseQuery = baseQuery.where("ROUTE_NUMBER",
            isEqualTo: selectedPendingTaskRoute.value);
      }

      var query = baseQuery.orderBy("CREATED_AT", descending: false);

      if (pendingTaskLastDocument != null) {
        print("Fetching after document: ${pendingTaskLastDocument!.id}");
        query = query.startAfterDocument(pendingTaskLastDocument!);
      } else {
        print("Fetching first page");
      }

      final snapshot = await query.get();
      session.trackRead(
          'CUSTOMER_CARE_PENDING_TASKS', 'get', snapshot.docs.length);
      print(
          "Query filters: CALL_TYPE=$callType, USER_ID=$userID, SEARCH=${pendingSearchController.text}, "
          "FROM_DATE=$fromDate, TO_DATE=$toDate, REGION=${selectedPendingTaskRegion.value}, ROUTE=${selectedPendingTaskRoute.value}");

      // if (snapshot.docs.isNotEmpty) {
      //   print("Fetched ${snapshot.docs.length} documents for page ${pendingTaskPages.length + 1}: ${snapshot.docs.map((doc) => doc.id).toList()}");
      //   pendingTaskPages.add(snapshot.docs);
      //   pendingTaskLastDocument = snapshot.docs.last;
      //   print("Updated last document: ${pendingTaskLastDocument!.id}");
      // }
      if (snapshot.docs.isNotEmpty) {
        print(
            "Fetched ${snapshot.docs.length} documents for page ${pendingTaskPages.length + 1}");

        List<QueryDocumentSnapshot> filteredDocs;
        if (callType == "ALL" || callType == "All") {
          filteredDocs = snapshot.docs.where((doc) {
            final data = doc.data() as Map<String, dynamic>;
            final callType = data["CALL_TYPE"];

            if (callType == "PHONEORDER" || callType == null) {
              final status = data["PHONE_ORDER_STATUS"];
              return status == null ||
                  status.toString().trim().isEmpty ||
                  status.toString().toUpperCase() == "PENDING";
            } else if (callType == "CALL_BACK") {
              final ids = data["SPECIFIED_ASSIGNED_ID"];
              if (ids == null) return true;
              return ids is List && ids.contains(userID);
            } else {
              return true;
            }
          }).toList();
        } else if (callType == "CALL_BACK") {
          // ✅ use else if
          filteredDocs = snapshot.docs.where((doc) {
            final data = doc.data();

            if (!data.containsKey("SPECIFIED_ASSIGNED_ID")) return true;

            final ids = data["SPECIFIED_ASSIGNED_ID"];
            return ids is List && ids.contains(userID);
          }).toList();
        } else {
          filteredDocs = snapshot.docs;
        }
        final nextPageDocs = filteredDocs.take(pendingTaskPageSize).toList();

        if (nextPageDocs.isNotEmpty) {
          pendingTaskPages.add(nextPageDocs);
          pendingTaskLastDocument =
              nextPageDocs.last; // pagination continues from raw list
          print(
              "Filtered and added ${nextPageDocs.length} docs. Updated last document: ${pendingTaskLastDocument!.id}");
        } else {
          print("No matching CALL_BACK docs found in fetched batch.");
        }
      } else {
        print(
            "No documents fetched for page ${pendingTaskPages.length + 1}. Check query filters or Firestore data.");
      }
    } catch (e) {
      print("Error fetching next pending task page: $e");
    } finally {
      isLoadingFetchpendingTask = false;
      notifyListeners();
    }
  }

  Future<void> _fetchPagesUntil(int targetPage, String callType) async {
    for (int i = pendingTaskPages.length; i <= targetPage; i++) {
      await fetchNextActivity(callType);

      if (pendingTaskPages.length <= i || pendingTaskPages[i].isEmpty) {
        print("Stopping fetch at page $i");
        break;
      }
    }
  }

  bool _isValidPage(int index) {
    return index < pendingTaskPages.length &&
        pendingTaskPages[index].isNotEmpty;
  }

  Future<void> fetchActivityAtPage(int pageIndex, String callType) async {
    print("Requested pageIndex: $pageIndex");

    final totalPages = (pendingTaskDocCount / pendingTaskPageSize).ceil();

    // ✅ Validate page index (early return instead of throw)
    if (pageIndex < 0 || pageIndex >= totalPages) {
      print("Invalid page index: $pageIndex / $totalPages");
      isLoadingFetchpendingTask = false;
      notifyListeners();
      return;
    }

    // ✅ Avoid multiple rebuilds
    if (!isLoadingFetchpendingTask) {
      isLoadingFetchpendingTask = true;
      notifyListeners();
    }

    try {
      /// ✅ 1. USE CACHE (FAST PATH)
      if (_isValidPage(pageIndex)) {
        print("Using cached page: $pageIndex");

        pendingTaskCurrentPageIndex = pageIndex;
        processFetchedActivities(pendingTaskPages[pageIndex]);
        return;
      }

      /// ✅ 2. RESET ONLY IF FIRST PAGE
      if (pageIndex == 0) {
        print("Reset pagination");

        pendingTaskPages.clear();
        pendingTaskLastDocument = null;
      }

      /// ✅ 3. FETCH ONLY REQUIRED PAGES
      await _fetchPagesUntil(pageIndex, callType);

      /// ✅ 4. FINAL CHECK
      if (_isValidPage(pageIndex)) {
        print("Page ready after fetch: $pageIndex");

        pendingTaskCurrentPageIndex = pageIndex;
        processFetchedActivities(pendingTaskPages[pageIndex]);
      } else {
        print("Page not available: $pageIndex");

        pendingTaskList.clear();
        filterpendingTaskList.clear();
      }
    } catch (e) {
      print("Error in fetchActivityAtPage: $e");

      pendingTaskList.clear();
      filterpendingTaskList.clear();
    } finally {
      isLoadingFetchpendingTask = false;
      notifyListeners();
    }
  }
  // Future<void> fetchActivityAtPage(int pageIndex, String callType) async {
  //   print("Requested pageIndex: $pageIndex");
  //   print("Current page count: ${pendingTaskPages.length}");
  //   final totalPages = (pendingTaskDocCount / pendingTaskPageSize).ceil();
  //   if (pageIndex < 0 || pageIndex >= totalPages) {
  //     print("Invalid page index: $pageIndex, total pages: $totalPages");
  //     return;
  //   }
  //
  //   isLoadingFetchpendingTask = true;
  //   notifyListeners();
  //
  //   // Use cached page if available and not empty
  //   if (pageIndex < pendingTaskPages.length && pendingTaskPages[pageIndex].isNotEmpty) {
  //     print("Using cached page. Setting current index to $pageIndex");
  //     pendingTaskCurrentPageIndex = pageIndex;
  //     processFetchedActivities(pendingTaskPages[pageIndex]);
  //     isLoadingFetchpendingTask = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   // Clear pages and reset last document if fetching a non-sequential page
  //   if (pageIndex < pendingTaskPages.length) {
  //     print("Clearing pages for non-sequential fetch to page $pageIndex");
  //     pendingTaskPages.clear();
  //     pendingTaskLastDocument = null;
  //   }
  //
  //   // Fetch pages up to the requested index
  //   for (int i = pendingTaskPages.length; i <= pageIndex; i++) {
  //     await fetchNextActivity(callType);
  //   }
  //
  //   // Check if the requested page is available
  //   if (pageIndex < pendingTaskPages.length && pendingTaskPages[pageIndex].isNotEmpty) {
  //     print("After fetching, setting current index to $pageIndex");
  //     pendingTaskCurrentPageIndex = pageIndex;
  //     processFetchedActivities(pendingTaskPages[pageIndex]);
  //   } else {
  //     print("Page $pageIndex not available after fetch or is empty. Current page count: ${pendingTaskPages.length}");
  //   }
  //
  //   isLoadingFetchpendingTask = false;
  //   notifyListeners();
  // }

  ///********************************* old pending fetch changed for pagination
  Future<void> applyInitialPendingFilterOld(
      String callType, BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'applyInitialPendingFilterOld',
    );
    CustomerCareWebMainProvider pro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    print("callTypeeeeeeeeeeeeeee: $callType");
    final prefs = await SharedPreferences.getInstance();
    String userID = prefs.getString('id') ?? 'Unknown';
    print("User ID: $userID");
    print("fromDate: $fromDate");
    print("toDate: $toDate");
    print("selectedRegion: ${selectedPendingTaskRegion.value}");
    print("selectedRoute: ${selectedPendingTaskRoute.value}");
    print("searchText: ${pendingSearchController.text}");

    print("Applying initial pending filter for call type: $callType");
    isLoadingFetchpendingTask = true;
    notifyListeners();

    try {
      // Base query
      var baseQuery = db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .where("CALL_TYPE", isEqualTo: callType);

      // Build query with filters
      var query = baseQuery;
      if (callType == "CALL_BACK") {
        query = baseQuery.where("SPECIFIED_ASSIGNED_ID", isEqualTo: userID);
        print("Initial query with SPECIFIED_ASSIGNED_ID: $userID");
      }

      // Apply search filter
      if (pendingSearchController.text.isNotEmpty) {
        query = query.where("SEARCHABLE_FIELD",
            arrayContainsAny: [pendingSearchController.text]);
        print("Applied search filter: ${pendingSearchController.text}");
      }

      // Apply date range filters
      if (fromDate != null) {
        query = query.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
        print("Applied fromDate filter: $fromDate");
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        query = query.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
        print("Applied toDate filter: $endOfDay");
      }

      // Apply region filter
      if (selectedPendingTaskRegion.value != null &&
          selectedPendingTaskRegion.value!.isNotEmpty &&
          selectedPendingTaskRegion.value != "Select Region") {
        query =
            query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
        print("Applied region filter: ${selectedPendingTaskRegion.value}");
      }

      if (pro.selectedProductName != null &&
          pro.selectedProductName != "Product") {
        query = query.where("PRODUCTS_IDS",
            arrayContains: pro.selectedProductName.value?.productId!);
      }
      print(pro.selectedComplaintType);
      print("pro.selectedComplaintType");
      if (pro.selectedComplaintType != null &&
          pro.selectedComplaintType != "Complaint") {
        print(pro.selectedComplaintType);
        print("pro.selectedComplaintType");
        query = query.where("MAIN_ISSUE_ID",
            isEqualTo: pro.selectedComplaintType.value?.id!);
      }

      // Apply route filter
      if (selectedPendingTaskRoute.value != null &&
          selectedPendingTaskRoute.value!.isNotEmpty &&
          selectedPendingTaskRoute.value != "Select Route") {
        query = query.where("ROUTE", isEqualTo: selectedPendingTaskRoute.value);
        print("Applied route filter: ${selectedPendingTaskRoute.value}");
      }

      // Get total count of matching documents
      final countQuery = baseQuery.count();
      final countSnapshot = await countQuery.get();
      session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'get',
          countSnapshot.query.toString() as int);
      int totalDocs = countSnapshot.count ?? 0;
      print("Total documents found: $totalDocs");

      // Final query with ordering and pagination
      query = query
          .orderBy("CREATED_AT", descending: true)
          .limit(pendingTaskPageSize);

      // Execute initial query
      final value1 = await query.get();
      session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'get', value1.size);
      List<QueryDocumentSnapshot> matchedDocs = value1.docs;
      print("Fetched ${matchedDocs.length} documents with initial filters");

      // For CALL_BACK, try fallback query if no documents are found
      if (callType == "CALL_BACK" && matchedDocs.isEmpty) {
        print("Retrying query without SPECIFIED_ASSIGNED_ID filter");
        var fallbackQuery = baseQuery;

        // Apply search filter
        if (pendingSearchController.text.isNotEmpty) {
          fallbackQuery = fallbackQuery.where("SEARCHABLE_FIELD",
              arrayContainsAny: [pendingSearchController.text]);
          print(
              "Applied search filter on retry: ${pendingSearchController.text}");
        }

        // Apply date range filters
        if (fromDate != null) {
          fallbackQuery = fallbackQuery.where("CREATED_AT",
              isGreaterThanOrEqualTo: fromDate);
          print("Applied fromDate filter on retry: $fromDate");
        }
        if (toDate != null) {
          DateTime endOfDay =
              DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
          fallbackQuery =
              fallbackQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
          print("Applied toDate filter on retry: $endOfDay");
        }

        // Apply region filter
        if (selectedPendingTaskRegion.value != null &&
            selectedPendingTaskRegion.value!.isNotEmpty &&
            selectedPendingTaskRegion.value != "Select Region") {
          fallbackQuery = fallbackQuery.where("REGION",
              isEqualTo: selectedPendingTaskRegion.value);
          print(
              "Applied region filter on retry: ${selectedPendingTaskRegion.value}");
        }

        // Apply route filter
        if (selectedPendingTaskRoute.value != null &&
            selectedPendingTaskRoute.value!.isNotEmpty &&
            selectedPendingTaskRoute.value != "Select Route") {
          fallbackQuery = fallbackQuery.where("ROUTE",
              isEqualTo: selectedPendingTaskRoute.value);
          print(
              "Applied route filter on retry: ${selectedPendingTaskRoute.value}");
        }

        fallbackQuery = fallbackQuery
            .orderBy("CREATED_AT", descending: true)
            .limit(pendingTaskPageSize);

        final valueFallback = await fallbackQuery.get();
        session.trackRead(
            'CUSTOMER_CARE_PENDING_TASKS', 'get', valueFallback.size);
        List<QueryDocumentSnapshot> fallbackDocs = valueFallback.docs;
        print(
            "Fetched ${fallbackDocs.length} documents without SPECIFIED_ASSIGNED_ID filter");

        // Combine matched and fallback documents, removing duplicates
        Set<String> docIds = matchedDocs.map((doc) => doc.id).toSet();
        List<QueryDocumentSnapshot> allDocs = [...matchedDocs];
        for (var doc in fallbackDocs) {
          if (!docIds.contains(doc.id)) {
            allDocs.add(doc);
            docIds.add(doc.id);
          }
        }

        if (allDocs.isNotEmpty) {
          print("Fetched ${allDocs.length} total documents for initial page");
          pendingTaskPages.clear();
          pendingTaskList.clear();
          filterpendingTaskList.clear();
          pendingTaskPages = [
            allDocs.sublist(0, pendingTaskPageSize.clamp(0, allDocs.length))
          ];
          pendingTaskCurrentPageIndex = 1;
          pendingTaskLastDocument =
              allDocs[pendingTaskPageSize.clamp(0, allDocs.length) - 1];
          pendingTaskDocCount = totalDocs; // Use the total count
          processFetchedActivities(pendingTaskPages.last);
        } else {
          pendingTaskList.clear();
          filterpendingTaskList.clear();
          print(
              "No documents found after combining filters for CALL_TYPE: $callType");
        }
      } else {
        if (matchedDocs.isNotEmpty) {
          print("Fetched ${matchedDocs.length} documents with applied filters");
          pendingTaskPages.clear();
          pendingTaskList.clear();
          filterpendingTaskList.clear();
          pendingTaskPages = [matchedDocs];
          pendingTaskCurrentPageIndex = 1;
          pendingTaskLastDocument = matchedDocs.last;
          pendingTaskDocCount = totalDocs; // Use the total count
          processFetchedActivities(matchedDocs);
        } else {
          pendingTaskList.clear();
          filterpendingTaskList.clear();
          print(
              "No documents found with the applied filters for CALL_TYPE: $callType");
        }
      }
    } catch (e) {
      print("Unable to fetch the activities with filters: $e");
      pendingTaskList.clear();
      filterpendingTaskList.clear();
    } finally {
      isLoadingFetchpendingTask = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchActivityAtPageOld(int pageIndex, String callType) async {
    if (pageIndex < 0 ||
        pageIndex >= (pendingTaskDocCount / pendingTaskPageSize).ceil()) {
      return;
    }
    isLoadingFetchpendingTask = true;
    notifyListeners();

    if (pageIndex < pendingTaskPages.length) {
      pendingTaskCurrentPageIndex = pageIndex;
      processFetchedActivities(pendingTaskPages[pageIndex]);
      isLoadingFetchpendingTask = false;
      notifyListeners();
      return;
    }

    for (int i = pendingTaskPages.length; i <= pageIndex; i++) {
      await fetchNextActivity(callType);
    }

    if (pageIndex < pendingTaskPages.length) {
      pendingTaskCurrentPageIndex = pageIndex;
      processFetchedActivities(pendingTaskPages[pageIndex]);
    }
    isLoadingFetchpendingTask = false;
    notifyListeners();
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
  Future<void> fetchNextActivityOld(String callType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchNextActivityOld',
    );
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

      var baseQuery = db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .where("CALL_TYPE", isEqualTo: callType);

      var query = baseQuery;
      if (callType == "CALL_BACK") {
        query = baseQuery.where("SPECIFIED_ASSIGNED_ID", isEqualTo: userID);
        print("Initial query with SPECIFIED_ASSIGNED_ID: $userID");
      }

      if (pendingSearchController.text.isNotEmpty) {
        query = query.where("SEARCHABLE_FIELD",
            arrayContainsAny: [pendingSearchController.text]);
        print("Applied search filter: ${pendingSearchController.text}");
      }

      if (fromDate != null) {
        query = query.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
        print("Applied fromDate filter: $fromDate");
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        query = query.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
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
        query = query.where("ROUTE", isEqualTo: selectedPendingTaskRoute.value);
        print("Applied route filter: ${selectedPendingTaskRoute.value}");
      }

      query = query
          .orderBy("CREATED_AT", descending: true)
          .startAfterDocument(pendingTaskLastDocument!)
          .limit(pendingTaskPageSize);

      final value1 = await query.get();
      session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'get', value1.size);
      List<QueryDocumentSnapshot> matchedDocs = value1.docs;
      print(
          "Fetched ${matchedDocs.length} documents with SPECIFIED_ASSIGNED_ID filter");

      List<QueryDocumentSnapshot> allDocs = [...matchedDocs];

      if (callType == "CALL_BACK" && matchedDocs.isEmpty) {
        print("Retrying query without SPECIFIED_ASSIGNED_ID filter");
        var fallbackQuery = baseQuery
            .orderBy("CREATED_AT", descending: true)
            .startAfterDocument(pendingTaskLastDocument!)
            .limit(pendingTaskPageSize);

        if (pendingSearchController.text.isNotEmpty) {
          fallbackQuery = fallbackQuery.where("SEARCHABLE_FIELD",
              arrayContainsAny: [pendingSearchController.text]);
          print(
              "Applied search filter on retry: ${pendingSearchController.text}");
        }

        if (fromDate != null) {
          fallbackQuery = fallbackQuery.where("CREATED_AT",
              isGreaterThanOrEqualTo: fromDate);
          print("Applied fromDate filter on retry: $fromDate");
        }
        if (toDate != null) {
          DateTime endOfDay =
              DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
          fallbackQuery =
              fallbackQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
          print("Applied toDate filter on retry: $endOfDay");
        }

        if (selectedPendingTaskRegion.value != null &&
            selectedPendingTaskRegion.value!.isNotEmpty &&
            selectedPendingTaskRegion.value != "Select Region") {
          fallbackQuery = fallbackQuery.where("REGION",
              isEqualTo: selectedPendingTaskRegion.value);
          print(
              "Applied region filter on retry: ${selectedPendingTaskRegion.value}");
        }

        if (selectedPendingTaskRoute.value != null &&
            selectedPendingTaskRoute.value!.isNotEmpty &&
            selectedPendingTaskRoute.value != "Select Route") {
          fallbackQuery = fallbackQuery.where("ROUTE",
              isEqualTo: selectedPendingTaskRoute.value);
          print(
              "Applied route filter on retry: ${selectedPendingTaskRoute.value}");
        }

        final valueFallback = await fallbackQuery.get();
        session.trackRead(
            'CUSTOMER_CARE_PENDING_TASKS', 'get', valueFallback.size);
        List<QueryDocumentSnapshot> fallbackDocs = valueFallback.docs;
        print(
            "Fetched ${fallbackDocs.length} documents without SPECIFIED_ASSIGNED_ID filter");

        Set<String> docIds = matchedDocs.map((doc) => doc.id).toSet();
        for (var doc in fallbackDocs) {
          if (!docIds.contains(doc.id)) {
            allDocs.add(doc);
            docIds.add(doc.id);
          }
        }
      }

      if (allDocs.isNotEmpty) {
        // Limit to page size and append as new page
        // int startIdx = (currentPage - 1) * pendingTaskPageSize;
        // int endIdx = startIdx + pendingTaskPageSize.clamp(0, allDocs.length - startIdx);
        // List<QueryDocumentSnapshot> pageDocs = allDocs.sublist(startIdx, endIdx);
        List<QueryDocumentSnapshot> pageDocs = allDocs;
        pendingTaskPages.add(pageDocs);
        pendingTaskLastDocument = pageDocs.last;
        pendingTaskCurrentPageIndex++;
        processFetchedActivities(pageDocs);
        print(
            "Fetched ${pageDocs.length} documents for page $pendingTaskCurrentPageIndex");
      } else {
        print("No more documents to load");
      }
    } catch (error) {
      print("Failed to fetch next activity: $error");
    } finally {
      isLoadingFetchpendingTask = false;
      notifyListeners();
      session.end();
    }
  }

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

  String convertTo12HourFormat(String time24) {
    final DateFormat inputFormat = DateFormat("HH:mm");
    final DateFormat outputFormat = DateFormat("h:mm a");
    final DateTime dateTime = inputFormat.parse(time24);
    return outputFormat.format(dateTime);
  }

  String convertDate(String inputDate) {
    final inputFormat = DateFormat('yyyy-MM-dd');
    final outputFormat = DateFormat('dd-MM-yyyy');
    final dateTime = inputFormat.parse(inputDate);
    return outputFormat.format(dateTime);
  }

//   void processFetchedActivities(List<DocumentSnapshot> docs) {
//     print("Processing ${docs.length} fetched documents for page $pendingTaskCurrentPageIndex");
//
//     pendingTaskList.clear();
//     filterpendingTaskList.clear();
//     print(pendingTaskPageSize);
//     print("pendingTaskPageSize");
//
//     // print("Processing page $pendingTaskCurrentPageIndex with ${docs.length} documents");
//     // int startSerialNumber = pendingTaskCurrentPageIndex * pendingTaskPageSize + 1;
//     int startSerialNumber = pendingTaskCurrentPageIndex * pendingTaskPageSize + 1;
//     // Track processed document IDs to avoid duplicates
//     Set<String> processedDocIds = {};
//
//     for (int i = 0; i < docs.length; i++) {
//       if (processedDocIds.contains(docs[i].id)) {
//         print("Skipping duplicate document ID: ${docs[i].id}");
//         continue;
//       }
//       processedDocIds.add(docs[i].id);
//       // print("Processing document ${i + 1} of page $pendingTaskCurrentPageIndex, ID: ${docs[i].id}");
//       var doc = docs[i];
//       Map<String, dynamic> map = doc.data() as Map<String, dynamic>;
//
//       // Rest of the code remains unchanged (date formatting, product processing, etc.)
//       String createdAt = "-";
//       if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
//         createdAt = (map["CREATED_AT"] as Timestamp).toDate().toString();
//       }
//       String formattedTime = "-";
//       if (map["TIME"] != null && map["TIME"] is String) {
//         try {
//           DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
//           formattedTime = DateFormat('hh:mm a').format(parsedTime);
//         } catch (e) {
//           formattedTime = map["TIME"];
//         }
//       }
//       String formattedDate = "-";
//       if (map["DATE"] != null) {
//         if (map["DATE"] is Timestamp) {
//           formattedDate = DateFormat('dd-MM-yyyy').format((map["DATE"] as Timestamp).toDate());
//         } else if (map["DATE"] is String) {
//           try {
//             DateTime parsedDate = DateTime.parse(map["DATE"]);
//             formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//           } catch (e) {
//             formattedDate = map["DATE"];
//           }
//         }
//       }
//       String formattedVacationFromDate = "-";
//       if (map["VACATION_FROM"] != null) {
//         if (map["VACATION_FROM"] is Timestamp) {
//           formattedVacationFromDate = DateFormat('dd-MM-yyyy').format((map["VACATION_FROM"] as Timestamp).toDate());
//         } else if (map["VACATION_FROM"] is String) {
//           try {
//             DateTime parsedDate = DateTime.parse(map["VACATION_FROM"]);
//             formattedVacationFromDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//           } catch (e) {
//             formattedVacationFromDate = map["VACATION_FROM"];
//           }
//         }
//       }
//       String formattedNextDeliveryDate = "-";
//       if (map["VACATION_NEXT_DELIVERY_DATE"] != null) {
//         if (map["VACATION_NEXT_DELIVERY_DATE"] is Timestamp) {
//           formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format((map["VACATION_NEXT_DELIVERY_DATE"] as Timestamp).toDate());
//         } else if (map["VACATION_NEXT_DELIVERY_DATE"] is String) {
//           try {
//             DateTime parsedDate = DateTime.parse(map["VACATION_NEXT_DELIVERY_DATE"]);
//             formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//           } catch (e) {
//             formattedNextDeliveryDate = map["VACATION_NEXT_DELIVERY_DATE"];
//           }
//         }
//       }
//       // Handle SCHEDULED DATE
//       String scheduledDate = "";
//       if (map["PHONE_ORDER_RESCHEDULED_DATE"] != null && map["PHONE_ORDER_RESCHEDULED_DATE"] != null) {
//         if (map["PHONE_ORDER_RESCHEDULED_DATE"] is Timestamp) {
//           scheduledDate = DateFormat('dd-MM-yyyy')
//               .format((map["PHONE_ORDER_RESCHEDULED_DATE"] as Timestamp).toDate());
//         } else if (map["PHONE_ORDER_RESCHEDULED_DATE"] is String) {
//           try {
//             DateTime parsedDate = DateTime.parse(map["PHONE_ORDER_RESCHEDULED_DATE"]);
//             scheduledDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//           } catch (e) {
//             scheduledDate = map["PHONE_ORDER_RESCHEDULED_DATE"];
//           }
//         }
//       }
//       String formattedVacationToDate = "-";
//       if (map["VACATION_TO"] != null) {
//         if (map["VACATION_TO"] is Timestamp) {
//           formattedVacationToDate = DateFormat('dd-MM-yyyy').format((map["VACATION_TO"] as Timestamp).toDate());
//         } else if (map["VACATION_TO"] is String) {
//           try {
//             DateTime parsedDate = DateTime.parse(map["VACATION_TO"]);
//             formattedVacationToDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//           } catch (e) {
//             formattedVacationToDate = map["VACATION_TO"];
//           }
//         }
//       }
//       String shiftedDate = "-";
//       if (map["SHIFTING_DATE"] != null) {
//         if (map["SHIFTING_DATE"] is Timestamp) {
//           shiftedDate = DateFormat('dd-MM-yyyy').format((map["SHIFTING_DATE"] as Timestamp).toDate());
//         } else if (map["SHIFTING_DATE"] is String) {
//           try {
//             DateTime parsedDate = DateTime.parse(map["SHIFTING_DATE"]);
//             shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//           } catch (e) {
//             shiftedDate = map["SHIFTING_DATE"];
//           }
//         }
//       }
//
//       int fiveGallonCount = 0;
//       int miniDispenserCount = 0;
//       int bottleRack = 0;
//       int hotcoolDispenser = 0;
//
//       if (map.containsKey("PRODUCTS")) {
//         var products = map["PRODUCTS"];
//         if (products is Map) {
//           products.forEach((key, value) {
//             String lowerKey = key.toString().toLowerCase();
//             if (lowerKey.contains("mini") && lowerKey.contains("dispenser")) {
//               if (value is Map && value.containsKey("QUANTITY")) {
//                 miniDispenserCount = int.tryParse(value["QUANTITY"].toString()) ?? 0;
//               }
//             } else if (lowerKey.contains("hot") && lowerKey.contains("cool")) {
//               if (value is Map && value.containsKey("QUANTITY")) {
//                 hotcoolDispenser = int.tryParse(value["QUANTITY"].toString()) ?? 0;
//               }
//             } else if (lowerKey.contains("bottle") && lowerKey.contains("rack")) {
//               if (value is Map && value.containsKey("QUANTITY")) {
//                 bottleRack = int.tryParse(value["QUANTITY"].toString()) ?? 0;
//               }
//             }
//           });
//         }
//       }
//
//       String deliveryDate = map["DELIVERY_DATE"]?.toString() ?? "-";
//       bool isUrgentOrder = map["URGENT_ORDER"]?.toString().toLowerCase() == "yes";
//
//       List<SelectedProduct> selectedProductsForCC = [];
//       if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
//         Map<String, dynamic> productsMap = Map<String, dynamic>.from(map["PRODUCTS"]);
//         productsMap.forEach((productId, productData) {
//           selectedProductsForCC.add(
//             SelectedProduct.fromMap(productId, Map<String, dynamic>.from(productData)),
//           );
//         });
//       }
//
//       String? imageUrl;
//       Uint8List? imageBytes;
//       if (map["image"] != null) {
//         try {
//           if (map["image"] is Blob) {
//             imageBytes = (map["image"] as Blob).bytes;
//           } else if (map["image"] is String) {
//             imageUrl = map["image"];
//           }
//         } catch (e) {
//           print("Error handling image data: $e");
//         }
//       }
//
//       String phoneOrderDeliveryDate = "-";
//       if (map["PHONE_ORDER_DELIVERY_DATE"] != null) {
//         phoneOrderDeliveryDate = (map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp).toDate().toString();
//       }
//
//
//
//
//       String calledStatus = map["CALLED_STATUS"]?.toString() ?? "-";
//       String calledBy = map["CALLED_BY"]?.toString() ?? "-";
//       String calledDate = map["CALLED_DATE"] != null ? convertDate(map["CALLED_DATE"]) : "-";
//       String calledTime = map["CALLED_TIME"] != null ? convertTo12HourFormat(map["CALLED_TIME"]) : "-";
//       String subIssue = map["SUB_ISSUE"]?.toString() ?? "-";
//       String subDetaiIssue = map["SUB_DETAILS_ISSUE"]?.toString() ?? "-";
//       String phoneOrderStatus = map["PHONE_ORDER_STATUS"]?.toString() ?? "-";
//       String phoneOrderPaymentStatus = map["PHONE_ORDER_PAYMENT_STATUS"]?.toString() ?? "-";
//       String shiftedStatus = map["SHIFTED_STATUS"]?.toString() ?? "-";
//       String addedByRegion = map["ADDED_BY_REGION"]?.toString() ?? "-";
//       String addedByRoute = map["ADDED_BY_ROUTE_NUMBER"]?.toString() ?? "-";
//       String addedByCustomerType = map["ADDED_BY_CUSTOMER_CATEGORY"]?.toString() ?? "-";
//       String addedByCustomerName = map["ADDED_BY_CUSTOMER_NAME"]?.toString() ?? "-";
//       String addedByBuildingName = map["ADDED_BY_BUILDING_NAME"]?.toString() ?? "-";
//       String mainIssue = map["MAIN_ISSUE"]?.toString() ?? "-";
//
//       DateTime createdAtDateTime = map["CREATED_AT"] is Timestamp
//           ? (map["CREATED_AT"] as Timestamp).toDate()
//           : DateTime.now();
//
//       List<dynamic> customerPhoneNumbers = [];
//       if (map.containsKey("CUSTOMER_PHONE_NUMBERS")) {
//         var phoneNumbers = map["CUSTOMER_PHONE_NUMBERS"];
//         if (phoneNumbers is List) {
//           customerPhoneNumbers = List<dynamic>.from(phoneNumbers);
//         } else {
//           print("Warning: CUSTOMER_PHONE_NUMBERS is not a List for document ${doc.id}");
//         }
//       } else {
//         print("Warning: CUSTOMER_PHONE_NUMBERS not found for document ${doc.id}");
//       }
//
//       Map<String, dynamic>? productReturnData;
//       if (map["PRODUCT_RETURN_DATA"] != null && map["PRODUCT_RETURN_DATA"] is Map) {
//         productReturnData = Map<String, dynamic>.from(map["PRODUCT_RETURN_DATA"]);
//         // Ensure nested structure is preserved
//         if (productReturnData!['fiveGallonBottle'] != null && productReturnData!['fiveGallonBottle'] is Map) {
//           productReturnData!['fiveGallonBottle'] = Map<String, dynamic>.from(productReturnData!['fiveGallonBottle']);
//         }
//         if (productReturnData!['products'] != null && productReturnData!['products'] is Map) {
//           productReturnData!['products'] = Map<String, dynamic>.from(productReturnData!['products']);
//         }
//       }
//
//       // Handle image
//       Uint8List? transactionBytes;
//       if (map["TRANSACTION_IMAGE"] != null) {
//         try {
//           if (map["TRANSACTION_IMAGE"] is Blob) {
//             transactionBytes = (map["TRANSACTION_IMAGE"] as Blob).bytes;
//           }
//         } catch (e) {
//           print("Error handling image data: $e");
//         }
//       }
//
//
//       double shiftLocLat = map["SHIFTED_STREET_LAT"]?.toDouble() ?? 0;
//       double shiftLocLong = map["SHIFTED_STREET_LONG"]?.toDouble() ?? 0;
//       String cancelledOrderStatus = map["CANCELLED_ORDER_STATUS"]?.toString() ?? "-";
//
//       Uint8List? transactionImage;
//       if (map["TRANSACTION_IMAGE"] != null) {
//         try {
//           if (map["TRANSACTION_IMAGE"] is Blob) {
//             transactionImage = (map["TRANSACTION_IMAGE"] as Blob).bytes;
//           }
//         } catch (e) {
//           print("Error handling image data: $e");
//         }
//       }
//       DateTime? returnDate;
//       if (map["RETURN_DATE"] != null) {
//         print("Raw RETURN_DATE for doc ${doc.id}: ${map["RETURN_DATE"]} (${map["RETURN_DATE"].runtimeType})");
//         if (map["RETURN_DATE"] is Timestamp) {
//           returnDate = (map["RETURN_DATE"] as Timestamp).toDate();
//         } else if (map["RETURN_DATE"] is String) {
//           try {
//             returnDate = DateTime.parse(map["RETURN_DATE"]);
//           } catch (e) {
//             returnDate = null;
//           }
//         }
//       }
// print(startSerialNumber);
// print("startSerialNumber");
// print(i);
//       int serialNumber = startSerialNumber + i;
//       pendingTaskList.add(ActivityModel(
//         serialNumber,
//         doc.id,
//         map["CALL_TYPE"]?.toString() ?? "-",
//         map["COMPLAINT_BRIEF"]?.toString() ?? "-",
//         createdAt,
//         map["CUSTOMER_ID"]?.toString() ?? "-",
//         map["CUSTOMER_MESSAGE"]?.toString() ?? "-",
//         map["CUSTOMER_NAME"]?.toString() ?? "-",
//         customerPhoneNumbers,
//         map["REGION"]?.toString() ?? "-",
//         map["ROUTE_NUMBER"]?.toString() ?? "-",
//         formattedDate,
//         map["FORWARDED_BY_ID"]?.toString() ?? "-",
//         map["ADDED_BY_NAME"]?.toString() ?? "-",
//         map["ISSUE"]?.toString() ?? "-",
//         map["ROLE"]?.toString() ?? "-",
//         formattedTime,
//         map["BUILDING_NAME"]?.toString() ?? "-",
//         map["CUSTOMER_CATEGORY"]?.toString() ?? "-",
//         map["DELIVARY_DAY"]?.toString() ?? "-",
//         map["FLOOR"]?.toString() ?? "-",
//         map["ROOM_NUMBER"]?.toString() ?? "-",
//         formattedVacationFromDate,
//         formattedVacationToDate,
//         map["ASSIGNED_TO"]?.toString() ?? "-",
//         map["DELIVERY_DAY"]?.toString() ?? "-",
//         map["DSR_IN_SHIFT"]?.toString() ?? "-",
//         map["LAND_MARK"]?.toString() ?? "-",
//         shiftedDate,
//         map["SHIFTED_BUILDING_NAME"]?.toString() ?? "-",
//         map["SHIFTED_BUILDING_NUMBER"]?.toString() ?? "-",
//         map["SHIFTED_FLOOR"]?.toString() ?? "-",
//         map["SHIFTED_LAND_MARK"]?.toString() ?? "-",
//         map["SHIFTED_ROOM_NUMBER"]?.toString() ?? "-",
//         map["SHIFTED_STREET_NAME"]?.toString() ?? "-",
//         map["SHIFTED_REGION"]?.toString() ?? "-",
//         map["SHIFTED_ROUTE"]?.toString() ?? "-",
//         map["WEEKLY_CONSUMPTION"]?.toString() ?? "-",
//         map["LOCATION"]?.toString() ?? "-",
//         map["STREET_NAME"]?.toString() ?? "-",
//         map["MAIN_ROAD"]?.toString() ?? "-",
//         fiveGallonCount.toString(),
//         miniDispenserCount.toString(),
//         bottleRack.toString(),
//         hotcoolDispenser.toString(),
//         deliveryDate,
//         map["COMPLAINT_STATUS"]?.toString() ?? map["CUSTOMER_STATUS"]?.toString() ?? "-",
//         formattedNextDeliveryDate,
//         imageBytes,
//         map["PAYMENT_TYPE"]?.toString() ?? "-",
//         map["REQUIRED_BOTTLES"]?.toInt() ?? 0,
//         map["NEW_REGION"]?.toString() ?? "-",
//         map["NEW_ROUTE"]?.toString() ?? "-",
//         map["NEW_CUSTOMERCATEGORY"]?.toString() ?? "-",
//         map["NEW_BUILDINGNAME"]?.toString() ?? "-",
//         map["NEW_CUSTOMERNAME"]?.toString() ?? "-",
//         selectedProductsForCC,
//         isUrgentOrder,
//         phoneOrderDeliveryDate,
//         calledStatus,
//         calledBy,
//         calledDate,
//         calledTime,
//         subIssue,
//         subDetaiIssue,
//         mainIssue,
//         createdAtDateTime,
//         phoneOrderStatus,
//         phoneOrderPaymentStatus,
//         map["CUSTOMER_PHONE"]?.toString() ?? "",
//         map["SHIFTING_LOCATION"]?.toString() ?? "No Location selected",
//         map["CANCELLATION_REASON"]?.toString() ?? "",
//         shiftLocLat,
//         shiftLocLong,
//         shiftedStatus,
//         addedByRegion,
//         addedByRoute,
//         addedByCustomerType,
//         addedByCustomerName,
//         addedByBuildingName,
//           map["VACATION_STATUS"]?.toString() ??"",
//           map["COMPLAINT_STATUS"]?.toString() ??"",
//           scheduledDate,
//         map["DSR_BOTTLES"]??0,
//         map["ATTENDED_BY"]??"",
//           cancelledOrderStatus,
//
//           map["ASSIGNED_ROUTE"]?.toString() ??"",
//           map["RETURN_STATUS"]?.toString() ??"PENDING",
//           productReturnData,
//           map['CALL_TYPE_STATUS'] ?? "PENDING",
//           transactionBytes,
//           returnDate,
//         map["remark"]?.toString() ??"-",
//         // DateTime.now()
//       ));
//     }
//
//     filterpendingTaskList = List.from(pendingTaskList);
//     notifyListeners();
//   }

  void processFetchedActivities(List<DocumentSnapshot> docs) {
    print(
        "Processing ${docs.length} fetched documents for page $pendingTaskCurrentPageIndex");
    pendingTaskList.clear();
    filterpendingTaskList.clear();
    print(pendingTaskPageSize);
    print("pendingTaskPageSize");

    int startSerialNumber =
        pendingTaskCurrentPageIndex * pendingTaskPageSize + 1;
    print(
        "Start serial number for page $pendingTaskCurrentPageIndex: $startSerialNumber");

    Set<String> processedDocIds = {};

    for (int i = 0; i < docs.length; i++) {
      if (processedDocIds.contains(docs[i].id)) {
        print("Skipping duplicate document ID: ${docs[i].id}");
        continue;
      }
      processedDocIds.add(docs[i].id);
      print(processedDocIds);
      print("processedDocIds");
      var doc = docs[i];
      Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

      // Rest of the code remains unchanged (date formatting, product processing, etc.)
      String callType = map["CALL_TYPE"]?.toString() ?? "-";
      String phoneOrderStatus = map["PHONE_ORDER_STATUS"]?.toString() ?? "-";
      int serialNumber = startSerialNumber + i;

      // ✅ FIX: Skip cancelled/rescheduled phone orders when viewing "All"
      // These orders should only appear in their specific categories
      // if ((selectedCallTypeNotifier.value == "ALL" || selectedCallTypeNotifier.value == "All" || selectedCallTypeNotifier.value == null) &&
      //     callType.toUpperCase() == "PHONEORDER" &&
      //     (phoneOrderStatus.toUpperCase() == "CANCELLED" || phoneOrderStatus.toUpperCase() == "RESCHEDULED")) {
      // print(phoneOrderStatus.toUpperCase());
      // print(selectedCallTypeNotifier.value);
      //  print("⏭️ Skipping cancelled/rescheduled phone order in 'All' view: ${doc.id}");
      //   continue; // Skip this document
      // }

      pendingTaskList
          .add(ActivityModel.fromMap(map, sl: serialNumber, docId: doc.id));
    }

    const Map<String, int> statusOrder = {
      'Pending': 0,
      'Attending': 1,
      'Completed': 2,
    };
    pendingTaskList.sort((a, b) {
      final aOrder = statusOrder[a.calledStatus] ?? 3;
      final bOrder = statusOrder[b.calledStatus] ?? 3;
      return aOrder.compareTo(bOrder);
    });

    filterpendingTaskList = List.from(pendingTaskList);
    notifyListeners();
  }

  Future<void> updateStatus(String id, String newStatus) async {
    try {
      final activityIndex = pendingTaskList.indexWhere((task) => task.id == id);
      if (activityIndex != -1) {
        ActivityModel activity = pendingTaskList[activityIndex];

        // Update local state
        activity.customerStatus = newStatus;

        // Handle ATTENDING case
        if (newStatus == "ATTENDING") {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          String? userName = prefs.getString('user_name');
          if (userName != null && userName.isNotEmpty) {
            // Set attentingBy to a single user, replacing any existing value
            activity.attentingBy = userName;

            // Update Firestore
            await FirebaseFirestore.instance
                .collection('activities')
                .doc(id)
                .update({
              'customerStatus': newStatus,
              'attentingBy': userName, // Store as a single string
            });
          }
        } else {
          // Update only customerStatus for other statuses
          await FirebaseFirestore.instance
              .collection('activities')
              .doc(id)
              .update({
            'customerStatus': newStatus,
          });
        }

        // Notify listeners after update
        notifyListeners();
      }
    } catch (e) {
      print("Error updating status: $e");
      // Optionally, show a snackbar or handle error in UI
    }
  }

  int _pageIndex = 0;

  int get pageIndex => _pageIndex; // Define the getter

  void setPageIndex(int index) {
    // Define the method
    _pageIndex = index;
    notifyListeners(); // Notify listeners to update UI
  }

  Future<void> updateCancelledandScheduledStatus(
      String id, String newStatus) async {
    try {
      final activityIndex = pendingTaskList.indexWhere((task) => task.id == id);
      if (activityIndex != -1) {
        ActivityModel activity = pendingTaskList[activityIndex];
        print("activityIndex: $activityIndex");

        activity.cancelledOrderStatus = newStatus;

        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? userName = prefs.getString('user_name');
        String? userId = prefs.getString('id');

        final docRef =
            FirebaseFirestore.instance.collection('CUSTOMER_CARE_LOGS').doc(id);

        if (newStatus == "ATTENDING") {
          if (userName != null && userId != null) {
            activity.attentingBy = userName;
            activity.calledStatus = "Attending";

            await docRef.update({
              'CANCELLED_ORDER_STATUS': newStatus,
              'ATTENDED_BY': userName,
              'ATTENDED_BY_ID': userId,
              'CANCELLED_BY_NAME': userName,
              'CANCELLED_BY_ID': userId,
              // Optional: clear caller info
              'CALLED_BY_NAME': FieldValue.delete(),
              'CALLED_BY_ID': FieldValue.delete(),
              "CALLED_STATUS": "Attending",
            });
          }
        } else if (newStatus == "CALLED") {
          if (userName != null && userId != null) {
            activity.attentingBy = userName;
            activity.calledStatus = "Called";

            await docRef.update({
              // 'CANCELLED_ORDER_STATUS': newStatus,
              'CALLED_BY_NAME': userName,
              'CALLED_BY_ID': userId,
              'CANCELLED_BY_NAME': userName,
              'CANCELLED_BY_ID': userId,
              // Optional: clear attended info
              'ATTENDED_BY': FieldValue.delete(),
              'ATTENDED_BY_ID': FieldValue.delete(),
              "CALLED_STATUS": "Called",
            });
          }
        } else if (newStatus == "PENDING") {
          // Reset both attended and called info
          activity.attentingBy = "";
          activity.calledBy = "";
          activity.calledStatus = "Pending";

          await docRef.update({
            'CANCELLED_ORDER_STATUS': newStatus,
            'ATTENDED_BY': FieldValue.delete(),
            'ATTENDED_BY_ID': FieldValue.delete(),
            'CALLED_BY_NAME': FieldValue.delete(),
            'CALLED_BY_ID': FieldValue.delete(),
            "CALLED_STATUS": "Pending",
          });
        }

        notifyListeners();
      }
    } catch (e) {
      print("Error updating status: $e");
    }
  }

  Future<void> updatePhoneOrderStatus(String id, String newStatus) async {
    try {
      print("Updating phone order status for id: $id to newStatus: $newStatus");
      final activityIndex = pendingTaskList.indexWhere((task) => task.id == id);
      if (activityIndex != -1) {
        ActivityModel activity = pendingTaskList[activityIndex];
        print("activityIndex: $activityIndex");

        activity.calledStatus = newStatus;

        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? userName = prefs.getString('user_name');
        String? userId = prefs.getString('id');

        final docRef = FirebaseFirestore.instance
            .collection('CUSTOMER_CARE_PENDING_TASKS')
            .doc(id);

        if (newStatus == "ATTENDING") {
          if (userName != null && userId != null) {
            activity.attentingBy = userName;

            await docRef.update({
              'CALLED_STATUS': 'Attending',
              'COMPLETED_BY_ID': userId,
              // Optional: clear caller info
            });
          }
        } else if (newStatus == "PENDING") {
          // Reset both attended and called info
          activity.attentingBy = "";
          activity.calledBy = "";

          await docRef.update({
            'CALLED_STATUS': 'Pending',
            'CHANGED_BY': userId,
            'PENDING_BY_NAME': userName,
            'PENDING_BY': FieldValue.delete(),
            'PENDING_BY_ID': FieldValue.delete(),
            'CALLED_BY_NAME': FieldValue.delete(),
            'CALLED_BY_ID': FieldValue.delete(),
          });
        }
        // else if (newStatus == "COMPLETED") {
        //   // Reset both attended and called info
        //   activity.attentingBy = "";
        //   activity.calledBy = "";
        //
        //   await docRef.update({
        //       'CALLED_STATUS': 'Completed',
        //     'CHANGED_BY':userId,
        //     'CHANGED_BY_NAME':userName,
        //     'COMPLETED_BY': FieldValue.delete(),
        //     'COMPLETED_BY_ID': FieldValue.delete(),
        //     'CALLED_BY_NAME': FieldValue.delete(),
        //     'CALLED_BY_ID': FieldValue.delete(),
        //   });
        // }

        notifyListeners();
      }
    } catch (e) {
      print("Error updating status: $e");
    }
  }

  Future<void> changeCallingStatusForPhoneorder(
      String currentStatus, String docId,
      {String? remark}) async {
    final prefs = await SharedPreferences.getInstance();
    String userID = prefs.getString('id') ?? 'Unknown';
    String userName = prefs.getString('user_name') ?? 'Unknown';

    final now = DateTime.now().toLocal();
    final dateFormatter = DateFormat('yyyy-MM-dd');
    final timeFormatter = DateFormat('HH:mm:ss');

    if (currentStatus == "PENDING") {
      currentStatus = 'Pending';
    } else if (currentStatus == "Attending") {
      currentStatus = 'ATTENDING';
    }

    String newStatus = currentStatus;

    final taskIndex = pendingTaskList.indexWhere((task) => task.id == docId);
    if (taskIndex == -1) return;
    final task = pendingTaskList[taskIndex];

    Map<String, dynamic> ticketData = {
      "CALLED_STATUS": newStatus,
    };

    if (newStatus == "Attending") {
      ticketData.addAll({
        "ATTENDED_BY": userName,
        "ATTENDED_BY_ID": userID,
        "ATTENDED_DATE": dateFormatter.format(now),
        "ATTENDED_TIME": timeFormatter.format(now),
      });

      task.attentingBy = userName;
      task.calledBy = "";
      task.calledStatus = newStatus;
    } else if (newStatus == "PENDING") {
      ticketData.addAll({
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
      });

      task.calledBy = "";
      task.attentingBy = "";
      task.calledDate = "";
      task.calledTime = "";
    } else if (newStatus == "Completed") {
      ticketData.addAll({
        "CALLED_BY": userName,
        "CALLED_BY_ID": userID,
        "COMPLETED_BY_NAME": userName,
        "COMPLETED_BY_ID": userID,
        "CALLED_DATE": dateFormatter.format(now),
        "CALLED_TIME": timeFormatter.format(now),
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
      });

      task.calledBy = userName;
      task.calledDate = dateFormatter.format(now);
      task.calledTime = timeFormatter.format(now);
      task.calledStatus = newStatus;
      task.completedBy = userName;
      task.completedById = userID;

      if (remark != null && remark.isNotEmpty) {
        task.remarks = remark;
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
    }

    notifyListeners();

    try {
      await _updateCompletionDataAcrossCollections(
          docId, "PHONEORDER", ticketData);
      fetchAllPendingTaskPhoneOrderCount();
      fetchAllPendingCallBackCount();
      getPendingTasksHeaderCount();
      print("Status updated to $newStatus for docId: $docId");
    } catch (error) {
      print("Failed to update Firestore: $error");
      task.calledStatus = currentStatus;
      notifyListeners();
    }
  }

  Future<void> exportActivityReportToExcel(
      String callType, BuildContext context) async {
    print("ioiioioi $callType");
    if (callType == "Phone Orders") {
      callType = "PHONEORDER";
    } else if (callType == "Tickets Raised") {
      callType = "TICKET";
    } else if (callType == "Location Shifted") {
      callType = "SHIFT_LOCATION";
    } else if (callType == "Return Product") {
      callType = "PRODUCT RETURN";
    } else if (callType == "Service Request") {
      callType = "SERVICE_REQUEST";
    } else if (callType == "New Customer") {
      callType = "NEW CUSTOMER";
    } else if (callType == "New Connection") {
      callType = "NEW_CONNECTION";
    } else if (callType == "Other") {
      callType = "OTHERCALL";
    } else if (callType == "On Vacation") {
      callType = "MARK VACATION";
    } else if (callType == "Cancelled Orders" || callType == "Cancelled") {
      callType = "CANCELLED_ORDER";
    } else if (callType == "Rescheduled Orders") {
      callType = "RESCHEDULED";
    } else if (callType == "Call Back") {
      callType = "CALL_BACK";
    }
    // Define headers and field mappings for each call type
    Map<String, dynamic> callTypeConfigurations = {
      "All": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Customer Message"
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
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage",
        }
      },
      "PENDING": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Customer Message"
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
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage",
        }
      },
      "TICKET": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor Number",
          "Room Number",
          "Ticket Raised Date",
          "Ticket Raised Time",
          "Customer Message",
          "Complaint Category",
          "Complaint Type",
          "Category of Issue",
          "Complaint Brief",
          "Assigned To",
          "Follow Up By",
          "Called By",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Type": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor Number": "customerFloorNo",
          "Room Number": "customerRoomNo",
          "Ticket Raised Date": "date",
          "Ticket Raised Time": "time",
          "Customer Message": "customerMessage",
          "Complaint Category": "mainIssue",
          "Complaint Type": "subIssue",
          "Category of Issue": "subDetailIssue",
          "Complaint Brief": "complaintBrief",
          "Assigned To": "assignedTo",
          "Follow Up By": "attentingBy",
          "Called By": "calledBy",
          "Status": "calledStatus",
        }
      },
      "MARK VACATION": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Vacation Start Date",
          "Vacation End Date",
          "Next Delivery Date",
          "Assigned To",
          "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Type": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "Date": "date",
          "Time": "time",
          "Vacation Start Date": "vacationFromDate",
          "Vacation End Date": "vacationToDate",
          "Next Delivery Date": "nextDeliveryDate",
          "Assigned To": "assignedTo",
          "Customer Message": "customerMessage"
        }
      },
      "OTHERCALL": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Customer Message",
          "Follow up By",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Type": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage",
          "Follow up By": "attentingBy",
          "Status": "calledStatus",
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
          "Follow up by",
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
          "Follow up by": "attentingBy",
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
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "Previous Region",
          "Previous Route",
          "Previous Building",
          "Previous Floor",
          "Previous Room",
          "Date",
          "Time",
          "Shifted Region",
          "Shifted Route",
          // "Address",
          "Location",
          "Shifted Building",
          "Shifted Floor",
          "Shifted Room",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Customer Type": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "DSR Bottles": "dsrShift",
          "Previous Region": "region",
          "Previous Route": "route",
          "Previous Building": "customerBuildingName",
          "Previous Floor": "customerFloorNo",
          "Previous Room": "customerRoomNo",
          "Date": "date",
          "Time": "time",
          "Shifted Region": "shiftedRegion",
          "Shifted Route": "shiftedRoute",
          // "Address": "address",
          "Location": "location",
          "Shifted Building": "shiftedBuildingName",
          "Shifted Floor": "shiftedFloor",
          "Shifted Room": "shiftedRoomNo",
          "Assigned To": "assignedTo",
          "Customer Status": "calledStatus"
        }
      },
      "PHONEORDER": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "Building Name",
          "Floor Number",
          "Room Number",
          "Products",
          "Quantity",
          "Payment Type",
          "Urgent Order",
          "Date of Order",
          "Time of Order",
          "Customer Message",
          "Assigned To",
          "Date of Delivery"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Type": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "DSR Bottles": "dsrBottles",
          "Building Name": "customerBuildingName",
          "Floor Number": "customerFloorNo",
          "Room Number": "customerRoomNo",
          "Products": "products",
          "Quantity": "quantity",
          "Payment Type": "paymentType",
          "Urgent Order": "urgentOrder",
          "Date of Order": "date",
          "Time of Order": "time",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Date of Delivery": "phoneOrderDeliveryDate",
        }
      },
      "CANCELLED_ORDER": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "Building Name",
          "Floor Number",
          "Room Number",
          "Products",
          "Quantity",
          "Payment Type",
          "Urgent Order",
          "Date of Order",
          "Time of Order",
          "Customer Message",
          "Assigned To",
          "Cancelled By",
          "Date of Delivery"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Type": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "DSR Bottles": "dsrBottles",
          "Building Name": "customerBuildingName",
          "Floor Number": "customerFloorNo",
          "Room Number": "customerRoomNo",
          "Products": "products",
          "Quantity": "quantity",
          "Payment Type": "paymentType",
          "Urgent Order": "urgentOrder",
          "Date of Order": "date",
          "Time of Order": "time",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Cancelled By": "cancelledByName",
          "Date of Delivery": "phoneOrderDeliveryDate",
        }
      },
      "PRODUCT RETURN": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "Building Name",
          "Floor Number",
          "Room Number",
          "Payment Type",
          "Urgent Order",
          "Date of Order",
          "Time of Order",
          "Customer Message",
          "Assigned To",
          "Date of Delivery",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Type": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "DSR Bottles": "dsrBottles",
          "Building Name": "customerBuildingName",
          "Floor Number": "customerFloorNo",
          "Room Number": "customerRoomNo",
          // "Products": "products",
          // "Quantity": "quantity",
          "Payment Type": "paymentType",
          "Urgent Order": "urgentOrder",
          "Date Of Order": "date",
          "Time Of Order": "time",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Date Of Delivery": "phoneOrderDeliveryDate",
          "Delivery Status": "returnStatus",
        }
      },
      "SERVICE_REQUEST": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor Number",
          "Room Number",
          "Requested Date",
          "Requested Time",
          "Complaint Category",
          "Complaint",
          "Assigned To",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Type": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor Number": "customerFloorNo",
          "Room Number": "customerRoomNo",
          "Requested Date": "date",
          "Requested Time": "time",
          "Complaint Category": "mainIssue",
          "Complaint": "complaintBrief",
          "Assigned To": "assignedTo",
          "Status": "customerStatus"
        }
      },
      "NEW_CONNECTION": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "New Region",
          "New Route",
          "New Customer Type",
          "New Customer Name",
          "Service Day",
          "New Building Name",
          "Floor Number",
          "Room Number",
          "Date",
          "Time",
          "Assigned To",
          "Follow up By",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "customerRegion",
          "Route": "customerRoute",
          "Agent Name": "agentName",
          "Customer Type": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "New Region": "addedByRegion",
          "New Route": "addedByRoute",
          "New Customer Type": "addedByCustomerType",
          "New Customer Name": "addedByCustomerName",
          "Service Day": "deliveryDay",
          "New Building Name": "addedByBuildingName",
          "Floor Number": "customerFloorNo",
          "Room Number": "customerRoomNo",
          "Date": "date",
          "Time": "time",
          "Assigned To": "assignedTo",
          "Follow up By": "attentingBy",
          "Status": "customerStatus"
        }
      },
      "CALL_BACK": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Date",
          "Time",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Date": "date",
          "Time": "time",
          "Status": "customerStatus"
        }
      },
      "RESCHEDULED": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Type",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor Number",
          "Room Number",
          "Date",
          "Time",
          "Customer Message",
          "Rescheduled By",
          "Rescheduled Date",
          "Rescheduled Remark",
          "Follow Up By",
          "calledStatus"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Type": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor Number": "customerFloorNo",
          "Room Number": "customerRoomNo",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage",
          "Rescheduled By": "rescheduledByName",
          "Rescheduled Date": "rescheduledDate",
          "Rescheduled Remark": "rescheduledRemark",
          "Follow Up By": "attentingBy",
          "Status": "calledStatus",
        }
      },
    };

    // Get configuration for the specific call type
    var config = callTypeConfigurations[callType];
    if (config == null) {
      print("Invalid call type: $callType");
      return;
    }

    List<String> headers = List<String>.from(config["headers"]);
    Map<String, String> fieldMapping =
        Map<String, String>.from(config["fieldMapping"]);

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
      sheet.setColumnWidthInPixels(
          i + 1, 150); // Set each column to 200 pixels wide
    }

    // Populate data rows dynamically
    for (int i = 0; i < pendingTaskList.length; i++) {
      final rowData = pendingTaskList[i];
      final rowIndex = i + 3;

      for (int j = 0; j < headers.length; j++) {
        String headerName = headers[j];
        String modelField = fieldMapping[headerName] ?? "";

        // Use reflection to get the value dynamically
        dynamic value = _getValueByFieldName(rowData, modelField, context);

        if (value is num) {
          sheet.getRangeByIndex(rowIndex, j + 1).setNumber(value.toDouble());
        } else {
          sheet
              .getRangeByIndex(rowIndex, j + 1)
              .setText(value?.toString() ?? "");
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

  dynamic _getValueByFieldName(
      ActivityModel model, String fieldName, BuildContext context) {
    CustomerCareWebMainProvider pro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    switch (fieldName) {
      case 'products':
        if (model.callType == 'PHONEORDER') {
          List<String> productNames = [];

          // Same logic as table
          for (var product in pro.accessoriesListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              productNames.add(product.productName ?? '');
            }
          }
          for (var product in pro.petBottlesListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              productNames.add(product.productName ?? '');
            }
          }
          for (var product in pro.fiveGallonListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              productNames.add(product.productName ?? '');
            }
          }

          return productNames.join('\n');
        }

        if (model.callType == 'PRODUCT RETURN') {
          List<String> productNames = [];

          final productReturnData = model.productReturnData;
          if (productReturnData != null) {
            // 5 Gallon Bottle
            final fiveGallonReturn =
                productReturnData['fiveGallonBottle']?['return'];
            if (fiveGallonReturn != null && fiveGallonReturn > 0) {
              productNames.add('5 Gallon Bottle');
            }

            // Other products
            final productsMap =
                productReturnData['products'] as Map<String, dynamic>? ?? {};
            productsMap.forEach((productName, productData) {
              final quantity = productData['return'];
              if (quantity != null && quantity > 0) {
                productNames.add(productName);
              }
            });
          }

          return productNames.isNotEmpty
              ? productNames.join('\n')
              : 'No Products';
        }
        return '';

      case 'quantity':
        if (model.callType == 'PHONEORDER') {
          List<String> quantities = [];

          // Same logic as table
          for (var product in pro.accessoriesListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              quantities.add(matchedProduct.quantity.toString());
            }
          }
          for (var product in pro.petBottlesListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              quantities.add(matchedProduct.quantity.toString());
            }
          }
          for (var product in pro.fiveGallonListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              quantities.add(matchedProduct.quantity.toString());
            }
          }

          return quantities.join('\n');
        }

        if (model.callType == 'PRODUCT RETURN') {
          List<String> quantities = [];

          final productReturnData = model.productReturnData;
          if (productReturnData != null) {
            // 5 Gallon Bottle
            final fiveGallonReturn =
                productReturnData['fiveGallonBottle']?['return'];
            if (fiveGallonReturn != null && fiveGallonReturn > 0) {
              quantities.add(fiveGallonReturn.toString());
            }

            // Other products
            final productsMap =
                productReturnData['products'] as Map<String, dynamic>? ?? {};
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

      case 'returnDate':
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
      case 'sl':
        return model.sl;
      case 'id':
        return model.id;
      case 'callType':
        return model.callType;
      case 'complaintBrief':
        return model.complaintBrief;
      case 'createdAt':
        return model.createdAt;
      case 'customerCode':
      case 'customerId':
        if (model.customerCode != null && model.customerCode.isNotEmpty) {
          return model.customerCode;
        }
        return model.customerId;
      case 'effectiveDate':
        if (model.effectiveDate != null && model.effectiveDate.year != 1970) {
          return DateFormat('dd-MM-yyyy').format(model.effectiveDate);
        }
        return "-";
      case 'dayTime':
        String d = model.date;
        String t = model.time;
        if (d.isNotEmpty && t.isNotEmpty) {
          return "$d $t";
        } else if (d.isNotEmpty) {
          return d;
        } else {
          return t;
        }
      case 'customerMessage':
        return model.customerMessage;
      case 'customerName':
        return model.customerName;
      case 'customerPhoneNumber':
        if (model.customerPhoneNumber != null &&
            model.customerPhoneNumber.isNotEmpty) {
          return "+ ${model.customerPhoneNumber[0]}";
        }
        return "";
      // return model.customerPhoneNumber;
      case 'region':
        return model.customerRegion;
      case 'route':
        return model.customerRoute;
      case 'date':
        return model.date;
      case 'forwardedById':
        return model.forwardedById;
      case 'agentName':
        return model.agentName;
      case 'issue':
        return model.issue;
      case 'mainIssue':
        return model.mainIssue;
      case 'subIssue':
        return model.subIssue;
      case 'subDetailIssue':
        return model.subDetailIssue;
      case 'role':
        return model.role;
      case 'time':
        return model.time;
      case 'customerBuildingName':
        return model.customerBuildingName;
      case 'customerCategory':
        return model.customerCategory;
      case 'customerDeliveryDay':
        return model.customerDeliveryDay;
      case 'customerFloorNo':
        return model.customerFloorNo;
      case 'customerRoomNo':
        return model.customerRoomNo;
      case 'vacationFromDate':
        return model.vacationFromDate;
      case 'vacationToDate':
        return model.vacationToDate;
      case 'assignedTo':
        return model.assignedTo;
      case 'deliveryDay':
        return model.deliveryDay;
      case 'dsrShift':
        return model.dsrShift;
      case 'dsrBottles':
        return model.dsrBottles;
      case 'address':
        return "${model.streetName},${model.mainRoad},${model.landMark}";
      case 'followUpDate':
        return model.deliveryDate;
      case 'fiveGallonBottle':
        return model.fiveGallon;
      case 'minidispenser':
        return model.minidispenser;
      case 'customerStatus':
        return model.customerStatus;
      case 'newCustomerName':
        return model.newCustomerName;
      case 'shiftedRegion':
        return model.shiftedRegion;
      case 'shiftedRoute':
        return model.shiftedRoute;
      case 'shiftedBuildingName':
        return model.shiftedBuildingName;
      case 'shiftedFloor':
        return model.shiftedFloor;
      case 'shiftedRoomNo':
        return model.shiftedRoomNo;
      case 'attentingBy':
        return model.attentingBy;
      case 'calledBy':
        return model.calledBy;
      case 'calledStatus':
        return model.calledStatus;
      case 'location':
        return model.location;
      case 'urgentOrder':
        return model.urgentOrder;
      case 'paymentType':
        return model.paymentType;
      case 'phoneOrderDeliveryDate':
        return model.deliveryDate;
      case 'acknowledgedBy':
        return model.acknowledgedBy;
      case 'deliveryTime':
        return model.deliveryTime;
      case 'completedBy':
        return model.completedBy;
      case 'remarks':
        return model.remarks;
      case 'phoneOrderDeliveryStatus':
        return model.phoneOrderDeliveryStatus;
      case 'cancelledByName':
        return model.cancelledByName;
      case 'rescheduledByName':
        return model.rescheduledByName;
      case 'rescheduledById':
        return model.rescheduledById;
      case 'rescheduledDate':
        return model.phoneOrderRescheduledDate; // already formatted string
      case 'rescheduledRemark':
        return "-";
      default:
        return "";
    }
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

  Future<TicketResult> addCustomerMessageToFirestore(
      {required String customerId,
      String? complaintBrief,
      String? customerMessage,
      required BuildContext context}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addCustomerMessageToFirestore',
    );
    print("1111111");

    String key = DateTime.now().microsecondsSinceEpoch.toString();

    try {
      // Fetch customer details from Firestore
      DocumentSnapshot customerDoc =
          await db.collection("CUSTOMERS").doc(customerId).get();
      session.trackRead('CUSTOMERS', 'get', 1);

      if (!customerDoc.exists) {
        return TicketResult(
            success: false,
            message: 'Customer not found in the database bbbbb');
      }

      CustomerCareWebMainProvider pro =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      String message = pro.messageController.text.trim();

      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      // Retrieve forwarded user details from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      String forwardedById = prefs.getString('id') ?? 'Unknown';
      String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
      String designationID = prefs.getString('Designation_id') ?? 'Unknown';
      print("asdasdasdasasdasd");
      final ticketData = {
        'CUSTOMER_ID': customerId,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? [],
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'ROUTE': customerData['ROUTE'] ?? '',
        'ADDED_BY_NAME': forwardedByName,
        'SEARCHABLE_FIELD': [
          customerData['CUSTOMER_NAME']?.toLowerCase(),
          customerData['CUSTOMER_PHONE'],
          customerId.toLowerCase()
        ],

        'DATE': getUAEDateTime().toString().split(' ')[0],
        'TIME': getUAEDateTime().toString().split(' ')[1],
        'FORWARDED_BY_ID': forwardedById,
        'FORWARDED_BY_NAME': forwardedByName,
        'CUSTOMER_MESSAGE': message,
        // 'ISSUE': selectedComplaint,
        // 'ROLE': selectedRole,
        // 'ASSIGNED_TO': selectedRole,

        'CREATED_AT': getUAETimestamp(),
        'CALL_TYPE': "CALL_BACK",
        'CALLED_STATUS': "Pending",
      };

      print("asdasdadsasd");
      print(key);

      db
          .collection("CALL_BACK")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));

      // if(designationID==selectedJobRollID){
      db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));

      // }else{
      db
          .collection("CUSTOMER_CARE_LOGS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));
      finish(context);
      // }
      return TicketResult(success: true, message: 'Ticket raised successfully');
    } catch (e) {
      return TicketResult(
          success: false, message: 'Failed to raise ticket: $e');
    }
  }

  Future<void> _updateCompletionDataAcrossCollections(
      String docId, String callType, Map<String, dynamic> updateData) async {
    final db = FirebaseFirestore.instance;
    WriteBatch batch = db.batch();

    // 1. Universal Collections
    List<String> universalCollections = [
      'CUSTOMER_LOGS',
      'CUSTOMER_CARE_PENDING_TASKS',
      'CUSTOMER_CARE_LOGS',
    ];

    for (String coll in universalCollections) {
      batch.set(
        db.collection(coll).doc(docId),
        updateData,
        SetOptions(merge: true),
      );
    }

    // 2. Call-Type Specific Collections
    String type = callType.trim().toUpperCase();

    if (type == "TICKET") {
      batch.set(db.collection("TICKETS").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "PHONEORDER") {
      batch.set(db.collection("PHONE_ORDERS").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "OTHERCALL") {
      batch.set(db.collection("OTHERCALL").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "SERVICE_REQUEST") {
      batch.set(db.collection("SERVICE_REQUEST").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "PRODUCT RETURN") {
      batch.set(db.collection("PRODUCT RETURN").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "CALL_BACK") {
      batch.set(db.collection("CALL_BACK").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "MARK VACATION") {
      batch.set(db.collection("MARK VACATION").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "NEW_CONNECTION" || type == "NEW CUSTOMER") {
      batch.set(db.collection("ENQUIRIES").doc(docId), updateData,
          SetOptions(merge: true));
      batch.set(db.collection("FOC_REQUESTS").doc(docId), updateData,
          SetOptions(merge: true));
      batch.set(db.collection("CUSTOMERS").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "SHIFT_LOCATION") {
      batch.set(db.collection("SHIFT_LOCATION").doc(docId), updateData,
          SetOptions(merge: true));
    }

    await batch.commit();
  }

  Future<void> changeCallingStatus(String currentStatus, String docId,
      {String? remark}) async {
    print("Document ID for Ticket Raised: $docId, Remark: $remark");
    final prefs = await SharedPreferences.getInstance();
    String userID = prefs.getString('id') ?? 'Unknown';
    String userName = prefs.getString('user_name') ?? 'Unknown';

    final now = DateTime.now().toLocal();
    final dateFormatter = DateFormat('yyyy-MM-dd');
    final timeFormatter = DateFormat('HH:mm:ss');

    String newStatus = currentStatus;

    print(newStatus);
    final taskIndex = pendingTaskList.indexWhere((task) => task.id == docId);
    if (taskIndex == -1) return;
    final task = pendingTaskList[taskIndex];
    Map<String, dynamic> customerComplaint = {};
    Map<String, dynamic> ticketData = {
      "CALLED_STATUS": newStatus,
    };

    if (newStatus == "Attending") {
      ticketData.addAll({
        "ATTENDED_BY": userName,
        "ATTENDED_BY_ID": userID,
        "ATTENDED_DATE": dateFormatter.format(now),
        "ATTENDED_TIME": timeFormatter.format(now),
      });

      task.attentingBy = userName;
      task.calledBy = "";
      task.calledStatus = newStatus;
    } else if (newStatus == "Completed") {
      ticketData.addAll({
        "CALLED_BY": userName,
        "CALLED_BY_ID": userID,
        "COMPLETED_BY_NAME": userName,
        "COMPLETED_BY_ID": userID,
        "CALLED_DATE": dateFormatter.format(now),
        "CALLED_TIME": timeFormatter.format(now),
        "CALL_TYPE_STATUS": "COMPLETED",
      });
      customerComplaint.addAll({
        "COMPLETED_BY_DATE": DateTime.now(),
        "COMPLETED_BY_NAME": userName,
        "COMPLETED_BY_ID": userID,
        "CALL_TYPE_STATUS": "COMPLETED",
        "STATUS": "COMPLETED",
      });

      task.calledBy = userName;
      task.calledDate = dateFormatter.format(now);
      task.calledTime = timeFormatter.format(now);
      task.calledStatus = newStatus;
      task.completedBy = userName;
      task.completedById = userID;

      if (remark != null && remark.isNotEmpty) {
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
        customerComplaint["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
    } else if (newStatus == "Pending") {
      ticketData.addAll({
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
      });

      customerComplaint.addAll({
        "COMPLETED_BY_DATE": null,
        "COMPLETED_BY_NAME": '',
        "COMPLETED_BY_ID": '',
        "CALL_TYPE_STATUS": "PENDING",
        "STATUS": "PENDING",
      });

      task.calledBy = "";
      task.attentingBy = "";
      task.calledDate = "";
      task.calledTime = "";
      task.calledStatus = newStatus;
      task.completedBy = "";
      task.completedById = "";
    }

    notifyListeners();
    String complaintId = 'Complaint$docId';
    try {
      await _updateCompletionDataAcrossCollections(docId, "TICKET", ticketData);
      fetchAllPendingTaskTicketRaisedCount();
      fetchAllPendingCallBackCount();
      getPendingTasksHeaderCount();
      print("Status updated to $newStatus for docId: $docId");
    } catch (error) {
      print("Failed to update Firestore: $error");
      task.calledStatus = currentStatus;
      notifyListeners();
    }
  }

  Future<void> changeCallingStatusForOtherCall(
      String newStatus, String docId, BuildContext context,
      {String? remark}) async {
    print("Document ID for Other Call: $docId, Remark: $remark");
    final prefs = await SharedPreferences.getInstance();
    String userID = prefs.getString('id') ?? 'Unknown';
    String userName = prefs.getString('user_name') ?? 'Unknown';

    final now = DateTime.now().toLocal();
    final dateFormatter = DateFormat('yyyy-MM-dd');
    final timeFormatter = DateFormat('HH:mm:ss');

    final taskIndex = pendingTaskList.indexWhere((task) => task.id == docId);
    if (taskIndex == -1) {
      print("Task with docId: $docId not found in pendingTaskList");
      return;
    }
    final task = pendingTaskList[taskIndex];
    final oldStatus = task.calledStatus; // Store old status for rollback

    // Update local task immediately for UI responsiveness
    task.calledStatus = newStatus;
    if (newStatus == "Attending") {
      task.attentingBy = userName;
      task.calledBy = "";
      task.calledDate = "";
      task.calledTime = "";
    } else if (newStatus == "Pending") {
      task.calledBy = "";
      task.attentingBy = "";
      task.calledDate = "";
      task.calledTime = "";
      task.completedBy = "";
      task.completedById = "";
    } else if (newStatus == "Completed") {
      task.calledBy = userName;
      task.calledDate = dateFormatter.format(now);
      task.calledTime = timeFormatter.format(now);
      task.attentingBy = "";
      task.completedBy = userName;
      task.completedById = userID;
      if (remark != null && remark.isNotEmpty) {
        task.remarks = remark;
      }
    }

    notifyListeners(); // Notify UI of local changes

    // Prepare Firestore data
    Map<String, dynamic> ticketData = {
      "CALLED_STATUS": newStatus,
    };

    if (newStatus == "Attending") {
      ticketData.addAll({
        "ATTENDED_BY": userName,
        "ATTENDED_BY_ID": userID,
        "ATTENDED_DATE": dateFormatter.format(now),
        "ATTENDED_TIME": timeFormatter.format(now),
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
      });
      if (remark != null && remark.isNotEmpty) {
        task.remarks = remark;
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
    } else if (newStatus == "Pending") {
      ticketData.addAll({
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
      });
    } else if (newStatus == "Completed") {
      ticketData.addAll({
        "CALLED_BY": userName,
        "CALLED_BY_ID": userID,
        "COMPLETED_BY_NAME": userName,
        "COMPLETED_BY_ID": userID,
        "CALLED_DATE": dateFormatter.format(now),
        "CALLED_TIME": timeFormatter.format(now),
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
      });
    }

    try {
      await _updateCompletionDataAcrossCollections(
          docId, "OTHERCALL", ticketData);
      fetchAllPendingOtherCallCount();
      print("Status updated to $newStatus for docId: $docId");
    } catch (error) {
      print("Failed to update Firestore: $error");
      // Roll back local changes
      task.calledStatus = oldStatus;
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to update status: $error"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> changeCallingStatusForNewCustomer(
      String newStatus, String docId, BuildContext context,
      {String? remark}) async {
    print("Document ID for New Customer: $docId, Remark: $remark");
    final prefs = await SharedPreferences.getInstance();
    String userID = prefs.getString('id') ?? 'Unknown';
    String userName = prefs.getString('user_name') ?? 'Unknown';

    final now = DateTime.now().toLocal();
    final dateFormatter = DateFormat('yyyy-MM-dd');
    final timeFormatter = DateFormat('HH:mm:ss');

    final taskIndex = pendingTaskList.indexWhere((task) => task.id == docId);
    if (taskIndex == -1) {
      print("Task with docId: $docId not found in pendingTaskList");
      return;
    }
    final task = pendingTaskList[taskIndex];
    final oldStatus = task.calledStatus; // Store old status for rollback

    // Update local task immediately for UI responsiveness
    task.calledStatus = newStatus;
    if (newStatus == "Attending") {
      task.attentingBy = userName;
      // task.attendedById = userID;
      // task.attendedDate = dateFormatter.format(now);
      // task.attendedTime = timeFormatter.format(now);
      task.calledBy = "";
    } else if (newStatus == "Pending") {
      task.calledBy = "";
      task.attentingBy = "";
      task.calledDate = "";
      task.calledTime = "";
      task.completedBy = "";
      task.completedById = "";
      // task.attendedById = "";
      // task.attendedDate = "";
      // task.attendedTime = "";
    } else if (newStatus == "Completed") {
      task.calledBy = userName;
      task.calledDate = dateFormatter.format(now);
      task.calledTime = timeFormatter.format(now);
      task.attentingBy = "";
      task.completedBy = userName;
      task.completedById = userID;
    }
    notifyListeners(); // Notify UI of local changes

    // Prepare Firestore data
    Map<String, dynamic> ticketData = {
      "CALLED_STATUS": newStatus,
    };

    if (newStatus == "Attending") {
      ticketData.addAll({
        "ATTENDED_BY": userName,
        "ATTENDED_BY_ID": userID,
        "ATTENDED_DATE": dateFormatter.format(now),
        "ATTENDED_TIME": timeFormatter.format(now),
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
      });
      if (remark != null && remark.isNotEmpty) {
        task.remarks = remark;
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
    } else if (newStatus == "Pending") {
      ticketData.addAll({
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
        "COMPLETED_BY_NAME": FieldValue.delete(),
        "COMPLETED_BY_ID": FieldValue.delete(),
      });
    } else if (newStatus == "Completed") {
      ticketData.addAll({
        "CALLED_BY": userName,
        "CALLED_BY_ID": userID,
        "CALLED_DATE": dateFormatter.format(now),
        "CALLED_TIME": timeFormatter.format(now),
        "COMPLETED_BY_NAME": userName,
        "COMPLETED_BY_ID": userID,
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
      });
      if (remark != null && remark.isNotEmpty) {
        task.remarks = remark;
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
    }

    try {
      await _updateCompletionDataAcrossCollections(
          docId, "NEW CUSTOMER", ticketData);
      fetchAllPendingTaskNewCustomerCount();
      print("Status updated to $newStatus for docId: $docId");
    } catch (error) {
      print("Failed to update Firestore: $error");
      // Roll back local changes
      task.calledStatus = oldStatus;
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to update status: $error"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> changeCallingStatusForServiceRequest(
      String newStatus, String docId, BuildContext context,
      {String? remark}) async {
    print("Document ID for Service Request: $docId, Remark: $remark");
    final prefs = await SharedPreferences.getInstance();
    String userID = prefs.getString('id') ?? 'Unknown';
    String userName = prefs.getString('user_name') ?? 'Unknown';

    final now = DateTime.now().toLocal();
    final dateFormatter = DateFormat('yyyy-MM-dd');
    final timeFormatter = DateFormat('HH:mm:ss');

    final taskIndex = pendingTaskList.indexWhere((task) => task.id == docId);
    if (taskIndex == -1) {
      print("Task with docId: $docId not found in pendingTaskList");
      return;
    }
    final task = pendingTaskList[taskIndex];
    final oldStatus = task.calledStatus; // Store old status for rollback

    // Update local task immediately for UI responsiveness
    task.calledStatus = newStatus;
    if (newStatus == "Attending") {
      task.attentingBy = userName;
      // task.attendedById = userID;
      // task.attendedDate = dateFormatter.format(now);
      // task.attendedTime = timeFormatter.format(now);
      task.calledBy = "";
    } else if (newStatus == "Pending") {
      task.calledBy = "";
      task.attentingBy = "";
      task.calledDate = "";
      task.calledTime = "";
      task.completedBy = "";
      task.completedById = "";
      // task.attendedById = "";
      // task.attendedDate = "";
      // task.attendedTime = "";
    } else if (newStatus == "Completed") {
      task.calledBy = userName;
      task.calledDate = dateFormatter.format(now);
      task.calledTime = timeFormatter.format(now);
      task.attentingBy = "";
      task.completedBy = userName;
      task.completedById = userID;
    }
    notifyListeners(); // Notify UI of local changes

    // Prepare Firestore data
    Map<String, dynamic> ticketData = {
      "CALLED_STATUS": newStatus,
    };

    if (newStatus == "Attending") {
      ticketData.addAll({
        "ATTENDED_BY": userName,
        "ATTENDED_BY_ID": userID,
        "ATTENDED_DATE": dateFormatter.format(now),
        "ATTENDED_TIME": timeFormatter.format(now),
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
      });
      if (remark != null && remark.isNotEmpty) {
        task.remarks = remark;
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
    } else if (newStatus == "Pending") {
      ticketData.addAll({
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
        "COMPLETED_BY_NAME": FieldValue.delete(),
        "COMPLETED_BY_ID": FieldValue.delete(),
      });
    } else if (newStatus == "Completed") {
      ticketData.addAll({
        "CALLED_BY": userName,
        "CALLED_BY_ID": userID,
        "CALLED_DATE": dateFormatter.format(now),
        "CALLED_TIME": timeFormatter.format(now),
        "COMPLETED_BY_NAME": userName,
        "COMPLETED_BY_ID": userID,
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
      });
      if (remark != null && remark.isNotEmpty) {
        task.remarks = remark;
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
    }

    try {
      await _updateCompletionDataAcrossCollections(
          docId, "NEW CUSTOMER", ticketData);
      fetchAllPendingServiceRequestCount();

      print("Status updated to $newStatus for docId: $docId");
    } catch (error) {
      print("Failed to update Firestore: $error");
      // Roll back local changes
      task.calledStatus = oldStatus;
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to update status: $error"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> changeCallingStatusForShiftLocation(
      String newStatus, String docId, BuildContext context,
      {String? remark}) async {
    print("Document ID for Shift Location: $docId, Remark: $remark");
    final prefs = await SharedPreferences.getInstance();
    String userID = prefs.getString('id') ?? 'Unknown';
    String userName = prefs.getString('user_name') ?? 'Unknown';

    final now = DateTime.now().toLocal();
    final dateFormatter = DateFormat('yyyy-MM-dd');
    final timeFormatter = DateFormat('HH:mm:ss');

    final taskIndex = pendingTaskList.indexWhere((task) => task.id == docId);
    if (taskIndex == -1) {
      print("Task with docId: $docId not found in pendingTaskList");
      return;
    }
    final task = pendingTaskList[taskIndex];
    final oldStatus = task.calledStatus; // Store old status for rollback

    // Update local task immediately for UI responsiveness
    task.calledStatus = newStatus;
    print(newStatus);
    print("newStatusnewStatusnewStatus");
    if (newStatus == "Attending") {
      task.attentingBy = userName;
      // task.attendedById = userID;
      // task.attendedDate = dateFormatter.format(now);
      // task.attendedTime = timeFormatter.format(now);
      task.calledBy = "";
    } else if (newStatus == "Pending") {
      task.calledBy = "";
      task.attentingBy = "";
      task.calledDate = "";
      task.calledTime = "";
      task.completedBy = "";
      task.completedById = "";
      // task.attendedById = "";
      // task.attendedDate = "";
      // task.attendedTime = "";
    } else if (newStatus == "Completed") {
      task.calledBy = userName;
      task.calledDate = dateFormatter.format(now);
      task.calledTime = timeFormatter.format(now);
      task.attentingBy = "";
      task.completedBy = userName;
      task.completedById = userID;
    }
    notifyListeners(); // Notify UI of local changes

    // Prepare Firestore data
    Map<String, dynamic> ticketData = {
      "CALLED_STATUS": newStatus,
    };

    if (newStatus == "Attending") {
      ticketData.addAll({
        "ATTENDED_BY": userName,
        "ATTENDED_BY_ID": userID,
        "ATTENDED_DATE": dateFormatter.format(now),
        "ATTENDED_TIME": timeFormatter.format(now),
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
      });
      if (remark != null && remark.isNotEmpty) {
        task.remarks = remark;
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
    } else if (newStatus == "Pending") {
      ticketData.addAll({
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
        "COMPLETED_BY_NAME": FieldValue.delete(),
        "COMPLETED_BY_ID": FieldValue.delete(),
      });
    } else if (newStatus == "Completed") {
      ticketData.addAll({
        "CALLED_BY": userName,
        "CALLED_BY_ID": userID,
        "CALLED_DATE": dateFormatter.format(now),
        "CALLED_TIME": timeFormatter.format(now),
        "COMPLETED_BY_NAME": userName,
        "COMPLETED_BY_ID": userID,
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
      });
      if (remark != null && remark.isNotEmpty) {
        task.remarks = remark;
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
    }

    try {
      await _updateCompletionDataAcrossCollections(
          docId, "SHIFT_LOCATION", ticketData);
      print("Status updated to $newStatus for docId: $docId");
      fetchAllPendingTaskLocationShiftedCount();
    } catch (error) {
      print("Failed to update Firestore: $error");
      // Roll back local changes
      task.calledStatus = oldStatus;
      notifyListeners();
      // ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to update status: $error"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> changeCallingStatusCancelledOrder(String newStatus, String docId,
      {String? remark}) async {
    print("Document ID for Cancelled/Rescheduled Order: $docId");
    // Retrieve forwarded user details from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    String calledByID = prefs.getString('id') ?? 'Unknown';
    String calledBYName = prefs.getString('user_name') ?? 'Unknown';
    String designationID = prefs.getString('Designation_id') ?? 'Unknown';

    print("Doc ID: $docId, New Status: $newStatus");

    // Define date and time formatters
    final dateFormatter = DateFormat('yyyy-MM-dd'); // e.g., 2025-04-14
    final timeFormatter = DateFormat('HH:mm:ss'); // e.g., 14:30:45
    final hour12Format = DateFormat('h:mm:ss a'); // e.g., 14:30:45
    final now = DateTime.now().toLocal();

    // Prepare ticketData based on status
    Map<String, dynamic> ticketData = {};
    ticketData["CALLED_STATUS"] = newStatus;

    String? tempCalledBy;
    String? tempCalledDate;
    String? tempCalledTime;
    String? tempCalledComplaintBrief;
    String? tempAttendingBy;
// asdasd
    if (newStatus == "Attending") {
      // Set fields when status is Attending
      ticketData["ATTENDED_BY"] = calledBYName;
      ticketData["ATTENDED_DATE"] = dateFormatter.format(now);
      ticketData["ATTENDED_BY_ID"] = calledByID;
      ticketData["ATTENDED_TIME"] = timeFormatter.format(now);
      // Clear called fields
      ticketData["CALLED_BY"] = FieldValue.delete();
      ticketData["CALLED_BY_ID"] = FieldValue.delete();
      ticketData["CALLED_TIME"] = FieldValue.delete();
      ticketData["CALLED_DATE"] = FieldValue.delete();
      tempAttendingBy = calledBYName;
      tempCalledBy = "";
      tempCalledDate = "";
      tempCalledTime = "";
      tempCalledComplaintBrief = "";
    } else if (newStatus == "Completed") {
      // Set fields when status is Completed
      ticketData["COMPLETED_BY_NAME"] = calledBYName;
      ticketData["COMPLETED_BY_ID"] = calledByID;

      ticketData["COMPLETED_TIME"] =
          hour12Format.format(DateTime.now().toLocal());
      ticketData["COMPLETED_DATE"] =
          outputDateFormat.format(DateTime.now().toLocal());
      // ticketData["COMPLAINT_BRIEF"] = cancelledAlertCT.text;
      tempCalledBy = calledBYName;
      tempCalledDate = dateFormatter.format(DateTime.now().toLocal());
      tempCalledTime = timeFormatter.format(DateTime.now().toLocal());
      tempCalledComplaintBrief = remark ?? cancelledAlertCT.text;
      if (remark != null && remark.isNotEmpty) {
        ticketData["COMPLAINT_BRIEF"] = remark;
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
      tempAttendingBy = "";
    } else {
      // Clear fields when status is Pending
      ticketData["ATTENDED_BY"] = FieldValue.delete();
      ticketData["ATTENDED_DATE"] = FieldValue.delete();
      ticketData["ATTENDED_BY_ID"] = FieldValue.delete();
      ticketData["ATTENDED_TIME"] = FieldValue.delete();

      ticketData["CALLED_BY"] = FieldValue.delete();
      ticketData["CALLED_BY_ID"] = FieldValue.delete();
      ticketData["CALLED_TIME"] = FieldValue.delete();
      ticketData["CALLED_DATE"] = FieldValue.delete();
      ticketData["COMPLETED_BY_ID"] = FieldValue.delete();
      ticketData["COMPLETED_BY_NAME"] = FieldValue.delete();
      tempCalledBy = "";
      tempCalledDate = "";
      tempCalledTime = "";
      tempCalledComplaintBrief = "";
      tempAttendingBy = "";
    }
    // Update local state first
    final taskIndex = pendingTaskList.indexWhere((task) => task.id == docId);
    if (taskIndex != -1) {
      // Update the task's status in the local list
      pendingTaskList[taskIndex].calledStatus = newStatus;
      pendingTaskList[taskIndex].calledBy = tempCalledBy;
      pendingTaskList[taskIndex].calledDate = tempCalledDate;
      pendingTaskList[taskIndex].calledTime = tempCalledTime;
      pendingTaskList[taskIndex].complaintBrief = tempCalledComplaintBrief;
      pendingTaskList[taskIndex].attentingBy = tempAttendingBy ?? "";
      if (newStatus == "Completed") {
        pendingTaskList[taskIndex].completedBy = calledBYName;
        pendingTaskList[taskIndex].completedById = calledByID;
      } else if (newStatus == "Pending") {
        pendingTaskList[taskIndex].completedBy = "";
        pendingTaskList[taskIndex].completedById = "";
      }
      notifyListeners(); // Update UI immediately
    } else {
      print("Task with ID $docId not found in current pendingTaskList");
      return; // Exit if task not found to avoid unnecessary Firestore calls
    }

    // Update Firestore in the background
    try {
      await _updateCompletionDataAcrossCollections(
          docId, "CANCELLED_ORDER", ticketData);
      print("Status successfully updated in Firestore for docId: $docId");

      // Refresh counts after successful update
      await Future.wait([
        fetchCancelledOrdersStatusCounts(),
        fetchRescheduledOrdersStatusCounts(),
        getPendingTasksHeaderCount(),
      ]);
    } catch (error) {
      print("Failed to update status in Firestore: $error");
      // Revert local state on error
      if (taskIndex != -1) {
        // We don't have the original status here, so just notify listeners
        // The optimistic update might show wrong status briefly
        notifyListeners();
      }
    }
  }

  TextEditingController cancelledAlertCT = TextEditingController();
  void cancelledOrderAlert(
      BuildContext context, String currentStatus, String docId) {
    cancelledAlertCT.clear();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.blue.shade50, // Changed to blue theme
          title: const Row(
            children: [
              Icon(Icons.edit, color: Colors.blue, size: 28),
              SizedBox(width: 10),
              Text(
                'Complaint brief',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: cancelledAlertCT,
                decoration: InputDecoration(
                  labelText: 'Your Input',
                  labelStyle: const TextStyle(color: Colors.blue),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide:
                        const BorderSide(color: Colors.blueAccent, width: 2),
                  ),
                  prefixIcon: const Icon(Icons.text_fields, color: Colors.blue),
                ),
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  changeCallingStatusCancelledOrder("Completed", docId,
                      remark:
                          cancelledAlertCT.text.trim()); // Mark as completed
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                  shadowColor: Colors.blueAccent.withOpacity(0.5),
                ),
                child: const Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> resetAndFetchPendingTaskProvider(
      String callType, BuildContext context,
      {bool resetDate = false}) async {
    resetPendingFilters(context, resetDate: resetDate);
    _generateDateRangesForCurrentMonth();
    await fetchInitalPendingTasks(callType, context);
  }

  void resetPendingFilters(BuildContext context, {bool resetDate = true}) {
    CustomerCareWebMainProvider pro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    print("======= RESETTING FILTERS =======");
    pro.selectedProductName.value = null; // Reset selected product name
    pro.selectedComplaintType.value = null;
    pro.setStatusFilter(null);
    // Reset date filters
    if (resetDate) {
      fromDate = null;
      toDate = null;
      selectedWeek = "Select Week";
      selectedMonth = "Select Month";
    }
    isPendingTskFilterActive = false;

    // Reset additional filters
    selectedChannelFilter = null;
    selectedAgentFilter = null;
    // Reset region and route selections
    if (selectedPendingTaskRegion != null) {
      selectedPendingTaskRegion.value = null;
    }
    if (selectedPendingTaskRoute != null) {
      selectedPendingTaskRoute.value = null;
    }
    routeList ??= []; // Initialize if null
    routeList.clear();

    // Clear search text
    pendingSearchController ??= TextEditingController(); // Initialize if null
    pendingSearchController.clear();

    // Reset pagination
    pendingTaskLastDocument = null;
    pendingTaskPages ??= []; // Initialize if null
    pendingTaskPages.clear();
    pendingTaskCurrentPageIndex = -1;

    // Reset counters
    pendingTaskDocCount = 0;

    // Clear lists
    pendingTaskList ??= []; // Initialize if null
    pendingTaskList.clear();
    filterpendingTaskList ??= []; // Initialize if null
    filterpendingTaskList.clear();

    print("All activity filters have been reset");

    // Notify listeners to update UI
    // notifyListeners();
    print("======= RESET COMPLETE =======");
  }

  ValueNotifier<String?> selectedCallTypeNotifier =
      ValueNotifier<String?>(null);

  void callTypeSelection(String category) {
    // print(category);
    switch (category) {
      case "Call Back":
        selectedCallTypeNotifier.value = "CALL_BACK";
        break;
      case "Assigned to Call Center":
        selectedCallTypeNotifier.value = "TICKET";
        break;
      case "Cancelled & Rescheduled\n Phone Orders":
        selectedCallTypeNotifier.value = "Cancelled";
        break;

      case "Tickets Raised":
        selectedCallTypeNotifier.value = "TICKET";
        break;

      case "Phone Orders":
        selectedCallTypeNotifier.value = "PHONEORDER";
        break;
      case "Location Shifted":
        selectedCallTypeNotifier.value = "SHIFT_LOCATION";
        break;
      case "On vacation":
        selectedCallTypeNotifier.value = "MARK VACATION";
        break;
      case "Other":
        selectedCallTypeNotifier.value = "OTHERCALL";
        break;
      case "New Customer":
        selectedCallTypeNotifier.value = "NEW CUSTOMER";
        break;
      case "Existing Customer":
        selectedCallTypeNotifier.value = "EXISTING CUSTOMER";
        break;
      case "Service Request":
        selectedCallTypeNotifier.value = "SERVICE_REQUEST";
        break;
      case "New Connection":
        selectedCallTypeNotifier.value = "NEW_CONNECTION";
        break;

      default:
        selectedCallTypeNotifier.value = "UNKNOWN"; // Handle unexpected input
        break;
    }

    notifyListeners();
  }

  void setCallBackAsselectedCallTypeNotifier() {
    selectedCallTypeNotifier.value = "CALL_BACK";
    notifyListeners();
  }

  changeTicketRaisedStatusCount(String newStatus) {
    if (newStatus == "COMPLETED") {
      ticketRaised_ResolvedCount++;
      ticketRaised_PendingCount--;
    } else {
      ticketRaised_ResolvedCount--;
      ticketRaised_PendingCount++;
    }
    notifyListeners();
  }

  ///Pending task call back counts
  int callBack_ResolvedCount = 0;
  int callBack_PendingCount = 0;
  int callBack_TotalCount = 0;
  int callBack_AttendinglCount = 0;

  ///Pending task ticket raised counts
  int ticketRaised_ResolvedCount = 0;
  int ticketRaised_PendingCount = 0;
  int ticketRaised_AttendingCount = 0;

  ///Pending task phone orders counts
  int phoneOrders_DeliveredCount = 0;
  int phoneOrders_PendingCount = 0;
  int phoneOrders_CancelledCount = 0;
  int phoneOrders_AttendingCount = 0;

  ///Pending task location shifted counts
  int locationShifted_VerifiedCount = 0;
  int locationShifted_PendingCount = 0;
  int locationShifted_AttentingCount = 0;

  ///Pending task new customer counts
  int newCustomer_ActiveCount = 0;
  int newCustomer_PendingCount = 0;
  int newCustomer_AttendingCount = 0;

  ///Pending task existing customer counts
  int existingCustomer_ActiveCount = 0;
  int existingCustomer_PendingCount = 0;
  int existingCustomer_AttendingCount = 0;

  ///Pending task service request counts
  int serviceRequest_ResolvedCount = 0;
  int serviceRequest_PendingCount = 0;
  int serviceRequest_AttendingCount = 0;

  ///Pending task othercall counts
  int otherCall_PendingCount = 0;
  int otherCall_AttentingCount = 0;
  int otherCall_CompletedCount = 0;

  ///Pending task return counts
  int returnProduct_PendingCount = 0;
  int returnProduct_AttentingCount = 0;
  int returnProduct_CompletedCount = 0;

  ///Pending task cancelled orders counts
  int cancelledOrders_PendingCount = 0;
  int cancelledOrders_AttendingCount = 0;
  int cancelledOrders_CompletedCount = 0;
  int cancelledOrders_TotalCount = 0;

  ///Pending task rescheduled orders counts
  int rescheduledOrders_PendingCount = 0;
  int rescheduledOrders_AttendingCount = 0;
  int rescheduledOrders_CompletedCount = 0;
  int rescheduledOrders_TotalCount = 0;

  final assignTypes = [
    'MARK VACATION', // → onVacationCount
    'TICKET', // → ticketRaisedCount
    'OTHERCALL', // → otherCallCount
    'SHIFT_LOCATION', // → locationShiftedCount
    'PHONEORDER', // → phoneOrdersCount
    'EXISTING CUSTOMER', // → existingCustomerCount
    'SERVICE_REQUEST', // → serviceRequestCount
  ];

  Future<void> fetchAllPendingCallBackCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllPendingCallBackCount',
    );
    final prefs = await SharedPreferences.getInstance();
    final String userID = prefs.getString('id') ?? 'Unknown';
    callBack_AttendinglCount = 0;
    callBack_PendingCount = 0;
    callBack_ResolvedCount = 0;
    callBack_TotalCount =
        0; // Add a new variable for the total (initialize it here or in your class)

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_PENDING_TASKS");

    final completedCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'CALL_BACK')
        .where("SPECIFIED_ASSIGNED_ID", arrayContains: userID)
        .where("CALLED_STATUS", isEqualTo: 'Completed')
        .count()
        .get();
    final pendingCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'CALL_BACK')
        .where("SPECIFIED_ASSIGNED_ID", arrayContains: userID)
        .where("CALLED_STATUS", isEqualTo: 'Pending')
        .count()
        .get();

    final totalCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'CALL_BACK')
        .where("SPECIFIED_ASSIGNED_ID", arrayContains: userID)
        .count()
        .get();
    final attendinCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'CALL_BACK')
        .where("SPECIFIED_ASSIGNED_ID", arrayContains: userID)
        .where("CALLED_STATUS", isEqualTo: 'Attending')
        .count()
        .get();

    final results = await Future.wait([
      completedCountFuture,
      pendingCountFuture,
      totalCountFuture,
      attendinCountFuture
    ]);

    callBack_ResolvedCount = results[0].count ?? 0;
    callBack_PendingCount = results[1].count ?? 0;
    callBack_TotalCount = results[2].count ?? 0; // Assign the total count
    callBack_AttendinglCount = results[3].count ?? 0; // Assign the total count

    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', callBack_ResolvedCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', callBack_PendingCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', callBack_TotalCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', callBack_AttendinglCount);

    notifyListeners();
    session.end();
  }

  Future<void> fetchAllPendingTaskTicketRaisedCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllPendingTaskTicketRaisedCount',
    );
    ticketRaised_ResolvedCount = 0;
    ticketRaised_PendingCount = 0;
    ticketRaisedCount =
        0; // Add a new variable for the total (initialize it here or in your class)

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_PENDING_TASKS");

    final completedCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'TICKET')
        .where("CALLED_STATUS", isEqualTo: 'Completed')
        .count()
        .get();

    final pendingCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'TICKET')
        .where("CALLED_STATUS", isEqualTo: 'Pending')
        .count()
        .get();

    final totalCountFuture =
        collection.where("CALL_TYPE", isEqualTo: 'TICKET').count().get();

    final attendingCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'TICKET')
        .where("CALLED_STATUS", isEqualTo: 'Attending')
        .count()
        .get();

    final results = await Future.wait([
      completedCountFuture,
      pendingCountFuture,
      totalCountFuture,
      attendingCountFuture
    ]);

    ticketRaised_ResolvedCount = results[0].count ?? 0;
    ticketRaised_PendingCount = results[1].count ?? 0;
    ticketRaisedCount = results[2].count ?? 0; // Assign the total count
    ticketRaised_AttendingCount = results[3].count ?? 0;

    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', ticketRaised_ResolvedCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', ticketRaised_PendingCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', ticketRaisedCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', ticketRaised_AttendingCount);

    notifyListeners();
    session.end();
  }

  Future<void> fetchAllPendingTaskPhoneOrderCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllPendingTaskPhoneOrderCount',
    );
    phoneOrders_DeliveredCount = 0;
    phoneOrders_PendingCount = 0;
    phoneOrders_CancelledCount = 0;
    phoneOrders_AttendingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_PENDING_TASKS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'PENDING')
          .where("CALLED_STATUS", isEqualTo: 'Pending')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'CANCELLED')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'PENDING')
          .where("CALLED_STATUS", isEqualTo: 'ATTENDING')
          .count()
          .get(),
    ]);

    phoneOrders_DeliveredCount = results[0].count ?? 0;
    phoneOrders_PendingCount = results[1].count ?? 0;
    phoneOrders_CancelledCount = results[2].count ?? 0;
    phoneOrders_AttendingCount = results[3].count ?? 0;

    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', phoneOrders_DeliveredCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', phoneOrders_PendingCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', phoneOrders_CancelledCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', phoneOrders_AttendingCount);

    notifyListeners();
    session.end();
  }

  Future<void> fetchAllPendingTaskLocationShiftedCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllPendingTaskLocationShiftedCount',
    );
    locationShifted_VerifiedCount = 0;
    locationShifted_PendingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_PENDING_TASKS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
          .where("CALLED_STATUS", isEqualTo: 'Attending')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
          .where("CALLED_STATUS", isEqualTo: 'Pending')
          .count()
          .get(),
    ]);

    locationShifted_AttentingCount = results[0].count ?? 0;
    locationShifted_PendingCount = results[1].count ?? 0;

    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', locationShifted_AttentingCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', locationShifted_PendingCount);

    notifyListeners();
    session.end();
  }

  Future<void> fetchAllPendingTaskNewCustomerCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllPendingTaskNewCustomerCount',
    );
    newCustomer_PendingCount = 0;
    newCustomer_AttendingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_PENDING_TASKS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER')
          .where("CALLED_STATUS", isEqualTo: 'Pending')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER')
          .where("CALLED_STATUS", isEqualTo: 'Attending')
          .count()
          .get(),
    ]);

    newCustomer_PendingCount = results[0].count ?? 0;
    newCustomer_AttendingCount = results[1].count ?? 0;

    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', newCustomer_PendingCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', newCustomer_AttendingCount);

    notifyListeners();
    session.end();
  }

  Future<void> fetchAllPendingTaskExistingCustomerCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllPendingTaskExistingCustomerCount',
    );
    existingCustomer_PendingCount = 0;
    existingCustomer_AttendingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_PENDING_TASKS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'EXISTING CUSTOMER')
          .where("CALLED_STATUS", isEqualTo: 'Pending')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'EXISTING CUSTOMER')
          .where("CALLED_STATUS", isEqualTo: 'Attending')
          .count()
          .get(),
    ]);

    existingCustomer_PendingCount = results[0].count ?? 0;
    existingCustomer_AttendingCount = results[1].count ?? 0;
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', existingCustomer_PendingCount);
    session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'count',
        existingCustomer_AttendingCount);

    notifyListeners();
    session.end();
  }

  Future<void> fetchAllPendingServiceRequestCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllPendingServiceRequestCount',
    );
    serviceRequest_PendingCount = 0;
    serviceRequest_AttendingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_PENDING_TASKS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'SERVICE_REQUEST')
          .where("CALLED_STATUS", isEqualTo: 'Pending')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'SERVICE_REQUEST')
          .where("CALLED_STATUS", isEqualTo: 'Attending')
          .count()
          .get(),
    ]);

    serviceRequest_PendingCount = results[0].count ?? 0;
    serviceRequest_AttendingCount = results[1].count ?? 0;
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', serviceRequest_PendingCount);
    session.trackRead(
        'CUSTOMER_CARE_PENDING_TASKS', 'count', serviceRequest_AttendingCount);
    print(serviceRequest_PendingCount);
    print(serviceRequest_AttendingCount);
    print("serviceRequest_AttendingCount");
    notifyListeners();
    session.end();
  }

  Future<void> fetchAllPendingOtherCallCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllPendingOtherCallCount',
    );
    otherCall_AttentingCount = 0;
    otherCall_PendingCount = 0;
    otherCall_CompletedCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_PENDING_TASKS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'OTHERCALL')
          .where("CALLED_STATUS", isEqualTo: 'Pending')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'OTHERCALL')
          .where("CALLED_STATUS", isEqualTo: 'Attending')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'OTHERCALL')
          .where("CALLED_STATUS", isEqualTo: 'Completed')
          .count()
          .get(),
    ]);

    otherCall_PendingCount = results[0].count ?? 0;
    otherCall_AttentingCount = results[1].count ?? 0;
    otherCall_CompletedCount = results[2].count ?? 0;

    session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'count', otherCall_PendingCount);
    session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'count', otherCall_AttentingCount);
    session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'count', otherCall_CompletedCount);

    notifyListeners();
    session.end();
  }

  Future<void> fetchAllPendingReturnProductCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllPendingReturnProductCount',
    );
    returnProduct_PendingCount = 0;
    returnProduct_AttentingCount = 0;
    returnProduct_CompletedCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_PENDING_TASKS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'PRODUCT RETURN')
          .where("CALLED_STATUS", isEqualTo: 'Pending')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'PRODUCT RETURN')
          .where("CALLED_STATUS", isEqualTo: 'Attending')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'PRODUCT RETURN')
          .where("CALLED_STATUS", isEqualTo: 'Completed')
          .count()
          .get(),
    ]);

    returnProduct_PendingCount = results[0].count ?? 0;
    returnProduct_AttentingCount = results[1].count ?? 0;
    returnProduct_CompletedCount = results[2].count ?? 0;
    
    print("pending,......................." +
        returnProduct_PendingCount.toString());
    print(
        "attent,,,,,,,,,,,,,,,,,,," + returnProduct_AttentingCount.toString());

    session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'count', returnProduct_PendingCount);
    session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'count', returnProduct_AttentingCount);
    session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'count', returnProduct_CompletedCount);

    notifyListeners();
    session.end();
  }

  int newConnection_PendingCount = 0;
  int newConnection_AttentingCount = 0;

  Future<void> fetchAllPendingNewConnectionCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllPendingNewConnectionCount',
    );
    newConnection_PendingCount = 0;
    newConnection_AttentingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_PENDING_TASKS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW_CONNECTION')
          .where("CALLED_STATUS", isEqualTo: 'Pending')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW_CONNECTION')
          .where("CALLED_STATUS", isEqualTo: 'Attending')
          .count()
          .get(),
    ]);

    newConnection_PendingCount = results[0].count ?? 0;
    newConnection_AttentingCount = results[1].count ?? 0;

    session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'count', newConnection_PendingCount);
    session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'count', newConnection_AttentingCount);

    notifyListeners();
    session.end();
  }

  Future<void> fetchCancelledOrdersStatusCounts() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCancelledOrdersStatusCounts',
    );
    try {
      final uri = Uri.parse('$backendUrl/api/admin/cancelled-orders-status-counts');
      final response = await http.get(uri);
      if (response.statusCode != 200) {
        debugPrint(
            'fetchCancelledOrdersStatusCounts failed: ${response.statusCode} ${response.body}');
        isLoadingHeaderCount = false;
        notifyListeners();
        return;
      }
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true && decoded['data'] != null) {
          final data = decoded['data'] as Map<String, dynamic>;
          cancelledOrders_PendingCount = (data['cancelledOrders_PendingCount'] as num?)?.toInt() ?? 0;
          cancelledOrders_AttendingCount = (data['cancelledOrders_AttendingCount'] as num?)?.toInt() ?? 0;
          cancelledOrders_CompletedCount = (data['cancelledOrders_CompletedCount'] as num?)?.toInt() ?? 0;
          cancelledOrders_TotalCount = (data['cancelledOrders_TotalCount'] as num?)?.toInt() ?? 0;
        }
      }
      notifyListeners();
    } catch (e) {
      debugPrint("Error in fetchCancelledOrdersStatusCounts: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchRescheduledOrdersStatusCounts() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRescheduledOrdersStatusCounts',
    );
    try {
      final uri = Uri.parse('$backendUrl/api/admin/rescheduled-orders-status-counts');
      final response = await http.get(uri);
      if (response.statusCode != 200) {
        debugPrint(
            'fetchRescheduledOrdersStatusCounts failed: ${response.statusCode} ${response.body}');
        isLoadingHeaderCount = false;
        notifyListeners();
        return;
      }
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true && decoded['data'] != null) {
          final data = decoded['data'] as Map<String, dynamic>;
          rescheduledOrders_PendingCount = (data['rescheduledOrders_PendingCount'] as num?)?.toInt() ?? 0;
          rescheduledOrders_AttendingCount = (data['rescheduledOrders_AttendingCount'] as num?)?.toInt() ?? 0;
          rescheduledOrders_CompletedCount = (data['rescheduledOrders_CompletedCount'] as num?)?.toInt() ?? 0;
          rescheduledOrders_TotalCount = (data['rescheduledOrders_TotalCount'] as num?)?.toInt() ?? 0;
        }
      }
      notifyListeners();
    } catch (e) {
      debugPrint("Error in fetchRescheduledOrdersStatusCounts: $e");
    } finally {
      session.end();
    }
  }

  String? _phoneOrderStatusSelectionForTable =
      "Cancelled"; // Renamed from _selectedStatus

  String? get phoneOrderStatusSelectionForTable =>
      _phoneOrderStatusSelectionForTable;

  ValueNotifier<String> selectedPhoneOrderCancelledScheduledNotifier =
      ValueNotifier(""); // Initialize as needed

  void setStatusFilterForPhoneOrder(String status) {
    _phoneOrderStatusSelectionForTable = status;
    selectedPhoneOrderCancelledScheduledNotifier.value = status;
    print(selectedPhoneOrderCancelledScheduledNotifier.value);
    notifyListeners();
  }

  int selectedTaskIndex = 0;

  onItemTap(int index) {
    selectedTaskIndex = index;
    notifyListeners();
  }

// Export Activities to Excel (uses filterActivityList from CustomerCareWebMainProvider)
  Future<void> exportActivityReportToExcelForActivities(
      String type, BuildContext context) async {
    if (isDownloadingActivitiesExcel) return;

    isDownloadingActivitiesExcel = true;
    activitiesExcelProgress = 0.0;
    notifyListeners();

    CustomerCareWebMainProvider provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    // Convert display names to internal call types
    String resolvedType = type;
    if (type == "All") {
      resolvedType = "ALL";
    } else if (type == "Phone Orders" || type == "Phoneorder") {
      resolvedType = "PHONEORDER";
    } else if (type == "Tickets Raised") {
      resolvedType = "TICKET";
    } else if (type == "Location Shifted") {
      resolvedType = "SHIFT_LOCATION";
    } else if (type == "Return Product") {
      resolvedType = "PRODUCT RETURN";
    } else if (type == "Service Request") {
      resolvedType = "SERVICE_REQUEST";
    } else if (type == "New Customer") {
      resolvedType = "NEW CUSTOMER";
    } else if (type == "New Connection") {
      resolvedType = "NEW_CONNECTION";
    } else if (type == "Other") {
      resolvedType = "OTHERCALL";
    } else if (type == "On Vacation") {
      resolvedType = "MARK VACATION";
    }
    

    try {
      // Define headers and field mappings for each call type
      Map<String, dynamic> callTypeConfigurations = {
        "ALL": {
          "headers": [
            "Sl. No",
            "Region",
            "Route",
            "Agent Name",
            "Customer Type",
            "Customer Name",
            "Customer Code",
            "Service Day",
            "Date",
            "Time",
            "Effective Date",
            "Customer Message",
            "Call Type",
            "Assigned To",
            "Status"
          ],
          "fieldMapping": {
            "Sl. No": "sl",
            "Region": "region",
            "Route": "route",
            "Agent Name": "agentName",
            "Customer Type": "customerCategory",
            "Customer Name": "customerName",
            "Customer Code": "customerCode",
            "Customer ID": "customerId",
            "Mobile Number": "customerPhoneNumber",
            "Service Day": "deliveryDay",
            "Date": "date",
            "Time": "time",
            "Day Time": "dayTime",
            "Effective Date": "effectiveDate",
            "Assigned To": "assignedTo",
            "Customer Message": "customerMessage",
            "Call Type": "callType",
            "Status": "calledStatus",
          }
        },
        "TICKET": {
          "headers": [
            "Sl. No",
            "Region",
            "Route",
            "Agent Name",
            "Customer Type",
            "Customer Name",
            "Customer Code",
            "Mobile Number",
            "Service Day",
            "Building Name",
            "Floor Number",
            "Room Number",
            "Ticket Raised Date",
            "Ticket Raised Time",
            "Effective Date",
            "Complaint Category",
            "Complaint Type",
            "Category of Issue",
            "Complaint Brief",
            "Assigned To",
            "Follow Up By",
            "Called By",
            "Status",
            "Customer Message"
          ],
          "fieldMapping": {
            "Sl. No": "sl",
            "Region": "region",
            "Route": "route",
            "Agent Name": "agentName",
            "Customer Type": "customerCategory",
            "Customer Name": "customerName",
            "Customer Code": "customerCode",
            "Customer ID": "customerId",
            "Mobile Number": "customerPhoneNumber",
            "Service Day": "deliveryDay",
            "Building Name": "customerBuildingName",
            "Floor Number": "customerFloorNo",
            "Room Number": "customerRoomNo",
            "Ticket Raised Date": "date",
            "Ticket Raised Time": "time",
            "Effective Date": "effectiveDate",
            "Complaint Category": "mainIssue",
            "Complaint Type": "subIssue",
            "Category of Issue": "subDetailIssue",
            "Complaint Brief": "complaintBrief",
            "Assigned To": "assignedTo",
            "Follow Up By": "attentingBy",
            "Called By": "calledBy",
            "Status": "calledStatus",
            "Customer Message": "customerMessage",
          }
        },
        "MARK VACATION": {
          "headers": [
            "Sl. No",
            "Region",
            "Route",
            "Agent Name",
            "Customer Type",
            "Customer Name",
            "Customer Code",
            "Mobile Number",
            "Service Day",
            "Date",
            "Time",
            "Effective Date",
            "Vacation Start Date",
            "Vacation End Date",
            "Next Delivery Date",
            "Assigned To",
            "Customer Message"
          ],
          "fieldMapping": {
            "Sl. No": "sl",
            "Region": "region",
            "Route": "route",
            "Agent Name": "agentName",
            "Customer Type": "customerCategory",
            "Customer Name": "customerName",
            "Customer Code": "customerCode",
            "Customer ID": "customerId",
            "Mobile Number": "customerPhoneNumber",
            "Service Day": "customerDeliveryDay",
            "Date": "date",
            "Time": "time",
            "Effective Date": "effectiveDate",
            "Vacation Start Date": "vacationFromDate",
            "Vacation End Date": "vacationToDate",
            "Next Delivery Date": "nextDeliveryDate",
            "Assigned To": "assignedTo",
            "Customer Message": "customerMessage"
          }
        },
        "OTHERCALL": {
          "headers": [
            "Sl. No",
            "Region",
            "Route",
            "Agent Name",
            "Customer Type",
            "Customer Name",
            "Customer Code",
            "Mobile Number",
            "Service Day",
            "Date",
            "Time",
            "Effective Date",
            "Follow up By",
            "Status",
            "Customer Message"
          ],
          "fieldMapping": {
            "Sl. No": "sl",
            "Region": "region",
            "Route": "route",
            "Agent Name": "agentName",
            "Customer Type": "customerCategory",
            "Customer Name": "customerName",
            "Customer Code": "customerCode",
            "Customer ID": "customerId",
            "Mobile Number": "customerPhoneNumber",
            "Service Day": "deliveryDay",
            "Date": "date",
            "Time": "time",
            "Effective Date": "effectiveDate",
            "Follow up By": "attentingBy",
            "Status": "calledStatus",
            "Customer Message": "customerMessage",
          }
        },
        "NEW CUSTOMER": {
          "headers": [
            "Sl. No",
            "Agent Name",
            "Region",
            "Route",
            "Customer Name",
            "Customer Code",
            "Mobile Number",
            "Service Day",
            "DSR Bottles",
            "Address",
            "Building Name",
            "Floor",
            "Room No",
            "Date Of Enquiry",
            "Follow Up Date",
            "Effective Date",
            "5 Gallon Water",
            "Mini dispenser",
            "Assigned To",
            "Follow up by",
            "Customer Status",
            "Customer Message"
          ],
          "fieldMapping": {
            "Sl. No": "sl",
            "Agent Name": "agentName",
            "Region": "region",
            "Route": "route",
            "Customer Name": "customerName",
            "Customer Code": "customerCode",
            "Customer ID": "customerId",
            "Mobile Number": "customerPhoneNumber",
            "Service Day": "customerDeliveryDay",
            "DSR Bottles": "dsrBottles",
            "Address": "address",
            "Building Name": "customerBuildingName",
            "Floor": "customerFloorNo",
            "Room No": "customerRoomNo",
            "Date Of Enquiry": "createdAt",
            "Follow Up Date": "followUpDate",
            "Effective Date": "effectiveDate",
            "5 Gallon Water": "fiveGallon",
            "Mini dispenser": "minidispenser",
            "Assigned To": "assignedTo",
            "Follow up by": "attentingBy",
            "Customer Status": "customerStatus",
            "Customer Message": "customerMessage",
          }
        },
        "SHIFT_LOCATION": {
          "headers": [
            "Sl. No",
            "Agent Name",
            "Customer Type",
            "Customer Name",
            "Customer Code",
            "Mobile Number",
            "Service Day",
            "DSR Bottles",
            "Previous Region",
            "Previous Route",
            "Previous Building",
            "Previous Floor",
            "Previous Room",
            "Date",
            "Time",
            "Effective Date",
            "Shifted Region",
            "Shifted Route",
            "Location",
            "Shifted Building",
            "Shifted Floor",
            "Shifted Room",
            "Assigned To",
            "Customer Status",
            "Customer Message"
          ],
          "fieldMapping": {
            "Sl. No": "sl",
            "Agent Name": "agentName",
            "Customer Type": "customerCategory",
            "Customer Name": "customerName",
            "Customer Code": "customerCode",
            "Customer ID": "customerId",
            "Mobile Number": "customerPhoneNumber",
            "Service Day": "customerDeliveryDay",
            "DSR Bottles": "dsrShift",
            "Previous Region": "region",
            "Previous Route": "route",
            "Previous Building": "customerBuildingName",
            "Previous Floor": "customerFloorNo",
            "Previous Room": "customerRoomNo",
            "Date": "date",
            "Time": "time",
            "Effective Date": "effectiveDate",
            "Shifted Region": "shiftedRegion",
            "Shifted Route": "shiftedRoute",
            "Location": "location",
            "Shifted Building": "shiftedBuildingName",
            "Shifted Floor": "shiftedFloor",
            "Shifted Room": "shiftedRoomNo",
            "Assigned To": "assignedTo",
            "Customer Status": "calledStatus",
            "Customer Message": "customerMessage",
          }
        },
        "PHONEORDER": {
          "headers": [
            "Sl. No",
            "Region",
            "Route",
            "Agent Name",
            "Customer Type",
            "Customer Name",
            "Customer Code",
            "Mobile Number",
            "Service Day",
            "DSR Bottles",
            "Building Name",
            "Floor Number",
            "Room Number",
            "Products",
            "Quantity",
            "Payment Type",
            "Urgent Order",
            "Date of Order",
            "Time of Order",
            "Effective Date",
            "Assigned To",
            "Accepted By",
            "Date of Delivery",
            "Time of Delivery",
            "Delivered By",
            "Remarks",
            "Delivery Status",
            "Customer Message"
          ],
          "fieldMapping": {
            "Sl. No": "sl",
            "Region": "region",
            "Route": "route",
            "Agent Name": "agentName",
            "Customer Type": "customerCategory",
            "Customer Name": "customerName",
            "Customer Code": "customerCode",
            "Customer ID": "customerId",
            "Mobile Number": "customerPhoneNumber",
            "Service Day": "deliveryDay",
            "DSR Bottles": "dsrBottles",
            "Building Name": "customerBuildingName",
            "Floor Number": "customerFloorNo",
            "Room Number": "customerRoomNo",
            "Products": "products",
            "Quantity": "quantity",
            "Payment Type": "paymentType",
            "Urgent Order": "urgentOrder",
            "Date of Order": "date",
            "Time of Order": "time",
            "Effective Date": "effectiveDate",
            "Assigned To": "assignedTo",
            "Accepted By": "acknowledgedBy",
            "Date of Delivery": "phoneOrderDeliveryDate",
            "Time of Delivery": "deliveryTime",
            "Delivered By": "completedBy",
            "Remarks": "remarks",
            "Delivery Status": "phoneOrderDeliveryStatus",
            "Customer Message": "customerMessage",
          }
        },
        "PRODUCT RETURN": {
          "headers": [
            "Sl. No",
            "Region",
            "Route",
            "Agent Name",
            "Customer Type",
            "Customer Name",
            "Customer Code",
            "Mobile Number",
            "Service Day",
            "DSR Bottles",
            "Building Name",
            "Floor Number",
            "Room Number",
            "Payment Type",
            "Urgent Order",
            "Date of Order",
            "Time of Order",
            "Effective Date",
            "Assigned To",
            "Date of Delivery",
            "Status",
            "Customer Message"
          ],
          "fieldMapping": {
            "Sl. No": "sl",
            "Region": "region",
            "Route": "route",
            "Agent Name": "agentName",
            "Customer Type": "customerCategory",
            "Customer Name": "customerName",
            "Customer Code": "customerCode",
            "Customer ID": "customerId",
            "Mobile Number": "customerPhoneNumber",
            "Service Day": "deliveryDay",
            "DSR Bottles": "dsrBottles",
            "Building Name": "customerBuildingName",
            "Floor Number": "customerFloorNo",
            "Room Number": "customerRoomNo",
            "Payment Type": "paymentType",
            "Urgent Order": "urgentOrder",
            "Date of Order": "date",
            "Time of Order": "time",
            "Effective Date": "effectiveDate",
            "Assigned To": "assignedTo",
            "Date of Delivery": "phoneOrderDeliveryDate",
            "Status": "returnStatus",
            "Customer Message": "customerMessage",
          }
        },
        "SERVICE_REQUEST": {
          "headers": [
            "Sl. No",
            "Region",
            "Route",
            "Agent Name",
            "Customer Type",
            "Customer Name",
            "Customer Code",
            "Mobile Number",
            "Service Day",
            "Building Name",
            "Floor Number",
            "Room Number",
            "Requested Date",
            "Requested Time",
            "Effective Date",
            "Complaint Category",
            "Complaint",
            "Assigned To",
            "Status",
            "Customer Message"
          ],
          "fieldMapping": {
            "Sl. No": "sl",
            "Region": "region",
            "Route": "route",
            "Agent Name": "agentName",
            "Customer Type": "customerCategory",
            "Customer Name": "customerName",
            "Customer Code": "customerCode",
            "Customer ID": "customerId",
            "Mobile Number": "customerPhoneNumber",
            "Service Day": "deliveryDay",
            "Building Name": "customerBuildingName",
            "Floor Number": "customerFloorNo",
            "Room Number": "customerRoomNo",
            "Requested Date": "date",
            "Requested Time": "time",
            "Effective Date": "effectiveDate",
            "Complaint Category": "mainIssue",
            "Complaint": "complaintBrief",
            "Assigned To": "assignedTo",
            "Status": "customerStatus",
            "Customer Message": "customerMessage",
          }
        },
        "NEW_CONNECTION": {
          "headers": [
            "Sl. No",
            "Region",
            "Route",
            "Agent Name",
            "Customer Type",
            "Customer Name",
            "Customer Code",
            "Mobile Number",
            "New Region",
            "New Route",
            "New Customer Type",
            "New Customer Name",
            "Service Day",
            "New Building Name",
            "Floor Number",
            "Room Number",
            "Date",
            "Time",
            "Effective Date",
            "Assigned To",
            "Follow up By",
            "Status",
            "Customer Message"
          ],
          "fieldMapping": {
            "Sl. No": "sl",
            "Region": "customerRegion",
            "Route": "customerRoute",
            "Agent Name": "agentName",
            "Customer Type": "customerCategory",
            "Customer Name": "customerName",
            "Customer Code": "customerCode",
            "Customer ID": "customerId",
            "Mobile Number": "customerPhoneNumber",
            "New Region": "addedByRegion",
            "New Route": "addedByRoute",
            "New Customer Type": "addedByCustomerType",
            "New Customer Name": "addedByCustomerName",
            "Service Day": "deliveryDay",
            "New Building Name": "addedByBuildingName",
            "Floor Number": "customerFloorNo",
            "Room Number": "customerRoomNo",
            "Date": "date",
            "Time": "time",
            "Effective Date": "effectiveDate",
            "Assigned To": "assignedTo",
            "Follow up By": "attentingBy",
            "Status": "customerStatus",
            "Customer Message": "customerMessage",
          }
        }
      };

      // Get configuration for the specific call type
      var config = callTypeConfigurations[resolvedType];
      if (config == null) {
        print("Invalid call type for activities: $resolvedType");
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Excel download failed. Server unavailable"),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      List<String> headers = List<String>.from(config["headers"]);
      Map<String, String> fieldMapping =
          Map<String, String>.from(config["fieldMapping"]);

      // Create a new Excel workbook and worksheet
      final workbook = xlsio.Workbook();
      final sheet = workbook.worksheets[0];
      sheet.name = resolvedType; // Name based on callType

      // Main Heading (Merged and Centered)
      sheet.getRangeByIndex(1, 1, 1, headers.length).merge();
      final mainHeading = sheet.getRangeByIndex(1, 1);
      mainHeading.setText('$resolvedType Activities Report');
      mainHeading.cellStyle.fontSize = 20;
      mainHeading.cellStyle.bold = true;
      mainHeading.cellStyle.hAlign = xlsio.HAlignType.center;

      // Header Row in Bold (Row 2)
      final headerRow = sheet.getRangeByIndex(2, 1, 2, headers.length);
      headerRow.cellStyle.bold = true;

      // Set headers dynamically
      for (int i = 0; i < headers.length; i++) {
        sheet.getRangeByIndex(2, i + 1).setText(headers[i]);
        sheet.setColumnWidthInPixels(
            i + 1, 150); // Set each column to 150 pixels wide
      }

      // Populate data rows dynamically from filterActivityList
      for (int i = 0; i < provider.filterActivityList.length; i++) {
        final rowData = provider.filterActivityList[i];
        final rowIndex = i + 3;

        for (int j = 0; j < headers.length; j++) {
          String headerName = headers[j];
          String modelField = fieldMapping[headerName] ?? "";

          // Use reflection to get the value dynamically
          dynamic value = _getValueByFieldName(rowData, modelField, context);

          if (value is num) {
            sheet.getRangeByIndex(rowIndex, j + 1).setNumber(value.toDouble());
          } else {
            sheet
                .getRangeByIndex(rowIndex, j + 1)
                .setText(value?.toString() ?? "");
          }
        }
      }

      // Save and download the Excel file
      final List<int> bytes = workbook.saveAsStream();
      workbook.dispose();

      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute('download', '${resolvedType}_Activities_Report.xlsx')
        ..click();
      html.Url.revokeObjectUrl(url);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                "${type} Activities Report Excel successfully downloaded!"),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      debugPrint("exportActivityReportToExcelForActivities error: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      isDownloadingActivitiesExcel = false;
      notifyListeners();
    }
  }

  Future<void> exportPhoneOrderActivitiesToExcel(
      List<ActivityModel> activityList, String sheetName) async {
    final xlsio.Workbook workbook = xlsio.Workbook();
    final xlsio.Worksheet sheet = workbook.worksheets[0];
    sheet.name = sheetName;

    /// Headers
    final headers = [
      'Sl',
      'Region',
      'Route',
      'Agent Name',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Mobile Number',
      'Service Day',
      'DSR Bottles',
      'Building Name',
      'Floor Number',
      'Room Number',
      'Payment Type',
      'Urgent Order',
      'Date of Order',
      'Time of Order',
      'Customer Message',
      'Assigned To',
      'Accepted By',
      'Date of Delivery',
      'Time of Delivery',
      'Delivered By',
      'Remarks',
      'Delivery Status',
    ];

    /// Header row
    sheet.importList(headers, 1, 1, false);
    sheet.getRangeByIndex(1, 1, 1, headers.length).cellStyle
      ..bold = true
      ..hAlign = xlsio.HAlignType.center;

    int rowIndex = 1;
    int sl = 0;

    for (final activity in activityList) {
      rowIndex++;
      sl++;

      final row = [
        sl,
        activity.customerRegion ?? '-',
        activity.customerRoute ?? '-',
        activity.agentName ?? '-',
        activity.customerCategory ?? '-',
        activity.customerName ?? '-',
        activity.customerId ?? '-',
        activity.customerPhoneNumber ?? '-',
        activity.deliveryDay ?? '-',
        activity.dsrBottles ?? 0,
        activity.customerBuildingName ?? '-',
        activity.customerFloorNo ?? '-',
        activity.customerRoomNo ?? '-',
        activity.paymentType ?? '-',
        activity.urgentOrder ?? '-',
        activity.date ?? '-',
        activity.time ?? '-',
        activity.customerMessage ?? '-',
        activity.assignedTo ?? '-',
        activity.acknowledgedBy ?? '-',
        activity.phoneOrderDeliveryDate ?? '-',
        activity.deliveryTime ?? '-',
        activity.completedBy ?? '-',
        activity.remarks ?? '-',
        activity.phoneOrderDeliveryStatus ?? '-',
      ];

      sheet.importList(row, rowIndex, 1, false);
    }

    /// Column width
    for (int col = 1; col <= headers.length; col++) {
      sheet.getRangeByIndex(1, col).columnWidth = 28;
    }

    sheet.getRangeByIndex(1, 1, rowIndex, headers.length).autoFitColumns();

    /// Save file
    final bytes = workbook.saveAsStream();
    workbook.dispose();

    final blob = html.Blob(
      [bytes],
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    );

    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download", "${sheetName}_Report.xlsx")
      ..click();

    html.Url.revokeObjectUrl(url);
  }
}
