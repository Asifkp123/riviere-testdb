import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../Models/ComplaintTypeModel.dart';
import '../../../Models/callBackModel.dart';
import '../../../Models/newProductModel.dart';
import '../../../Models/productModel.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../modalClass/activityModel.dart';
import '../modalClass/modals.dart';

class AllCallTypeProviderCustomerCareManager with ChangeNotifier {
  AllCallTypeProviderCustomerCareManager() {
    _generateDateRangesForCurrentMonth();
  }

  // Helper function to safely parse int from dynamic values
  int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      final parsed = int.tryParse(value);
      if (parsed != null) return parsed;
      final parsedDouble = double.tryParse(value);
      if (parsedDouble != null) return parsedDouble.toInt();
    }
    return 0;
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;

  // ========== STATE MANAGEMENT ==========
  ValueNotifier<String> thisPage = ValueNotifier<String>('listing');
  bool isCollapsed = false;
  String selectedCategory = 'Tickets Raised';

  void changeThisPageValue(String value) {
    thisPage.value = value;
    notifyListeners();
  }

  void toggleCollapse() {
    isCollapsed = !isCollapsed;
    notifyListeners();
  }

  void selectCategory(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  // ========== FILTER VARIABLES ==========
  DateTime? fromDate;
  DateTime? toDate;
  String? selectedWeek;
  String? selectedActivityMonth;

  // Date range for week/month filters
  DateTime? weekStart;
  DateTime? weekEnd;
  DateTime? monthStart;
  DateTime? monthEnd;

  // Filter controllers and values
  TextEditingController activitySearchNewController = TextEditingController();
  TextEditingController activitySearchController = TextEditingController();

  List<RegionModel> activityRegionList = [];
  List<String> routeList = [];
  ValueNotifier<String?> selectedActivityRegion = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityRoute = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityComplaint = ValueNotifier<String?>(null);

  String? selectedActivityRegionn;
  String? selectedActivityRoutee;
  String? selectedActivityComplaintt;

  // Additional filter variables
  String? selectedChannelFilter;
  String? selectedAgentFilter;
  ValueNotifier<ProductSelection?> selectedProductName = ValueNotifier(null);
  ValueNotifier<ComplaintType?> selectedComplaintType = ValueNotifier(null);

  List<ComplaintType> complaintTypes = [];
  List<Callbackmodel> agentsList = [];

  bool isActivityFilterActive = false;

  // ========== TICKET DATA ==========
  int ticketRaised_ResolvedCount = 0;
  int ticketRaised_PendingCount = 0;

  // ========== PAGINATION ==========
  int activityPageSize = 10;
  DocumentSnapshot? activityLastDocument;
  List<List<DocumentSnapshot>> activityPages = [];
  int activityCurrentPageIndex = -1;
  bool isLoadingFetchActivity = false;
  int activityDocCount = 0;
  List<ActivityModel> activityList = [];
  List<ActivityModel> filterActivityList = [];
  int selectedActivityIndex = -1;

  // ========== DATE METHODS ==========
  void setActivityAllDate(dynamic args) {
    fromDate = args.value.startDate;
    if (args.value.endDate == null) {
      toDate = args.value.startDate;
    } else {
      toDate = args.value.endDate;
    }
    notifyListeners();
  }

  void setActivityAllDateClear() {
    fromDate = null;
    toDate = null;
    notifyListeners();
  }

  void selectCusWeekDate(String option) {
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
    notifyListeners();
  }

  void weekClear() {
    selectedActivityMonth = "Select Month";
    notifyListeners();
  }

  void monthClear() {
    selectedWeek = "Select Week";
    notifyListeners();
  }

  void selectMonth(String month) {
    selectedActivityMonth = month;
    if (selectedActivityMonth == "Select Month") {
      fromDate = null;
      toDate = null;
    } else {
      int monthIndex = _getMonthIndex(month);
      fromDate = DateTime(DateTime.now().year, monthIndex, 1);
      toDate = DateTime(DateTime.now().year, monthIndex + 1, 0);
    }
    notifyListeners();
  }

  int _getMonthIndex(String month) {
    List<String> months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months.indexOf(month) + 1;
  }

  List<String> dateRanges = [];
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

  // ========== FILTER METHODS ==========
  void setChannelFilter(String? channel) {
    selectedChannelFilter = channel;
    notifyListeners();
  }

  void setAgentFilter(String? agent) {
    selectedAgentFilter = agent;
    notifyListeners();
  }

  void clearActivityController() {
    activitySearchNewController.clear();
    activitySearchController.clear();
    notifyListeners();
  }

  void selectActivityIndex(int index) {
    selectedActivityIndex = index;
    notifyListeners();
  }

  // ========== FETCH METHODS ==========
  Future<void> fetchActivityRegions() async {
    try {
      final snapshot = await db.collection("REGIONS").get();
      if (snapshot.docs.isNotEmpty) {
        activityRegionList.clear();
        for (var doc in snapshot.docs) {
          Map<String, dynamic> regionData = doc.data();
          activityRegionList.add(
            RegionModel(
              doc.id,
              regionData["REGION_NAME"].toString() ?? "",
              false,
            ),
          );
        }
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching regions: $e");
    }
  }

  Future<void> fetchRoutesByRegion(String regionName) async {
    if (regionName.isEmpty) {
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

      selectedActivityRoute.value = null;
      notifyListeners();
    } catch (e) {
      print("Error fetching routes for region $regionName: $e");
    }
  }

  Future<void> fetchComplaintTypes() async {
    try {
      QuerySnapshot snapshot = await db.collection('COMPLAINT_TYPES').get();
      complaintTypes =
          snapshot.docs.map((doc) => ComplaintType.fromFirestore(doc)).toList();
      notifyListeners();
    } catch (e) {
      print('Error fetching complaint types: $e');
    }
  }

  Future<void> fetchAgents() async {
    try {
      final snapshot = await db.collection("STAFF_DETAILS").get();
      agentsList.clear();
      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data();
        agentsList.add(
          Callbackmodel(
            agentID: doc.id,
            agentName: data["STAFF_NAME"] ?? "",
            agentPhone: data["STAFF_PHONE"] ?? "",
          ),
        );
      }
      notifyListeners();
    } catch (e) {
      print("Error fetching agents: $e");
    }
  }

  // ========== TICKET FETCH METHODS ==========
  Future<void> fetchTicketsCountsFromTicketsCollection() async {
    try {
      // Get resolved count from CUSTOMER_LOGS collection
      final resolvedQuery = db
          .collection("CUSTOMER_LOGS")
          .where("CALL_TYPE", isEqualTo: "TICKET")
          .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")
          .count();
      final resolvedSnapshot = await resolvedQuery.get();
      ticketRaised_ResolvedCount = resolvedSnapshot.count!;

      // Get pending count from CUSTOMER_LOGS collection
      final pendingQuery = db
          .collection("CUSTOMER_LOGS")
          .where("CALL_TYPE", isEqualTo: "TICKET")
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .count();
      final pendingSnapshot = await pendingQuery.get();
      ticketRaised_PendingCount = pendingSnapshot.count!;
    } catch (e) {
      print("Unable to fetch ticket counts from CUSTOMER_LOGS collection: $e");
    } finally {
      notifyListeners();
    }
  }

  Future<void> fetchInitalTickets() async {
    print("Ticket fetch started from CUSTOMER_LOGS collection");
    activityPages.clear();
    activityList.clear();
    filterActivityList.clear();
    activityCurrentPageIndex = 0;
    isLoadingFetchActivity = true;
    notifyListeners();

    try {
      final collectionRef = db
          .collection("CUSTOMER_LOGS")
          .where("CALL_TYPE", isEqualTo: "TICKET");

      final countQuery = collectionRef.count();
      final snapshot = await countQuery.get();
      activityDocCount = snapshot.count!;
      print("Total tickets count: $activityDocCount");
      notifyListeners();

      // Fetch query
      final query = collectionRef
          .orderBy("CREATED_AT", descending: true)
          .limit(activityPageSize);

      final querySnapshot = await query.get();

      // Process results
      if (querySnapshot.docs.isNotEmpty) {
        List<QueryDocumentSnapshot> results = querySnapshot.docs;
        activityPages = [results];
        activityCurrentPageIndex = 0;
        activityLastDocument = results.isNotEmpty ? results.last : null;
        processFetchedTickets(results);
      } else {
        activityList.clear();
        filterActivityList.clear();
        print("No tickets found in CUSTOMER_LOGS collection");
      }
    } catch (e) {
      print("Error fetching tickets: $e");
    } finally {
      isLoadingFetchActivity = false;
      notifyListeners();
    }
  }

  Future<void> applyInitialTicketsFilter() async {
    print("Applying initial tickets filter from CUSTOMER_LOGS collection");
    isLoadingFetchActivity = true;
    notifyListeners();

    try {
      Query baseQuery = db
          .collection("CUSTOMER_LOGS")
          .where("CALL_TYPE", isEqualTo: "TICKET");

      if (activitySearchNewController.text.isNotEmpty) {
        baseQuery = baseQuery.where("SEARCHABLE_FIELD",
            arrayContainsAny: [activitySearchNewController.text.toLowerCase()]);
        isActivityFilterActive = true;
      }

      if (selectedProductName.value != null &&
          selectedProductName.value?.productName != "Product") {
        baseQuery = baseQuery.where("PRODUCTS_IDS",
            arrayContains: selectedProductName.value?.productId!);
        isActivityFilterActive = true;
      }

      if (selectedComplaintType.value != null &&
          selectedComplaintType.value?.name != "Complaint") {
        baseQuery = baseQuery.where("MAIN_ISSUE_ID",
            isEqualTo: selectedComplaintType.value?.id!);
        isActivityFilterActive = true;
      }

      if (fromDate != null) {
        baseQuery = baseQuery.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
        isActivityFilterActive = true;
      }

      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        baseQuery = baseQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
        isActivityFilterActive = true;
      }

      if (selectedActivityRegionn != null &&
          selectedActivityRegionn!.isNotEmpty &&
          selectedActivityRegionn != "Select Region") {
        baseQuery = baseQuery.where("REGION", isEqualTo: selectedActivityRegionn);
        isActivityFilterActive = true;
      }

      if (selectedChannelFilter != null && selectedChannelFilter != "Channel") {
        baseQuery = baseQuery.where("SELECTED_CHANNEL",
            isEqualTo: selectedChannelFilter);
        isActivityFilterActive = true;
      }

      if (selectedAgentFilter != null && selectedAgentFilter != "Agent") {
        baseQuery = baseQuery.where("ADDED_BY_NAME", isEqualTo: selectedAgentFilter);
        isActivityFilterActive = true;
      }

      if (selectedActivityRoute.value != null &&
          selectedActivityRoute.value!.isNotEmpty &&
          selectedActivityRoute.value != "Select Route") {
        baseQuery = baseQuery.where("ROUTE_NUMBER",
            isEqualTo: selectedActivityRoute.value);
        isActivityFilterActive = true;
      }

      if (selectedActivityComplaint.value != null) {
        baseQuery = baseQuery.where("ISSUE",
            isEqualTo: selectedActivityComplaint.value);
        isActivityFilterActive = true;
      }

      // Get total document count
      final countQuery = baseQuery.count();
      final snapshot = await countQuery.get();
      activityDocCount = snapshot.count ?? 0;
      print("Total tickets found with filters: $activityDocCount");
      notifyListeners();

      // Execute final query with ordering and pagination
      var finalQuery = baseQuery
          .orderBy("CREATED_AT", descending: true)
          .limit(activityPageSize);

      final querySnapshot = await finalQuery.get();

      // Process results
      if (querySnapshot.docs.isNotEmpty) {
        activityPages.clear();
        activityList.clear();
        filterActivityList.clear();

        List<QueryDocumentSnapshot> results = querySnapshot.docs;

        activityPages = [results];
        activityCurrentPageIndex = 0;
        activityLastDocument = results.isNotEmpty ? results.last : null;
        processFetchedTickets(results);
      } else {
        activityList.clear();
        filterActivityList.clear();
        print("No tickets found with the applied filters");
      }
    } catch (e) {
      print("Error fetching tickets with filters: $e");
    } finally {
      isLoadingFetchActivity = false;
      notifyListeners();
    }
    notifyListeners();
  }

  Future<void> processFetchedTickets(List<DocumentSnapshot> docs) async {
    print("Processing tickets from CUSTOMER_LOGS collection");
    activityList.clear();
    filterActivityList.clear();

    // Correctly calculate the start serial number
    int startSerialNumber = activityCurrentPageIndex * activityPageSize + 1;

    for (int i = 0; i < docs.length; i++) {
      try {
        var doc = docs[i];
        Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

        String dsrCount = '-';
        if (map['DSR_BOTTLES'] != null) {
          dsrCount = map['DSR_BOTTLES'].toString();
        }

        String callType = "TICKET";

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
            formattedTime = map["TIME"];
          }
        }

        String formattedDate = "-";
        if (map["DATE"] != null) {
          if (map["DATE"] is Timestamp) {
            formattedDate = DateFormat('dd MMMM yyyy')
                .format((map["DATE"] as Timestamp).toDate());
          } else if (map["DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["DATE"]);
              formattedDate = DateFormat('dd MMMM yyyy').format(parsedDate);
            } catch (e) {
              formattedDate = map["DATE"];
            }
          }
        }

        // Handle CREATED_AT as DateTime
        DateTime createdAtDateTime = DateTime.now();
        if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
          createdAtDateTime = (map["CREATED_AT"] as Timestamp).toDate();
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

        // Handle image
        Uint8List? imageBytes;
        dynamic imageData = map["image"];
        if (imageData != null) {
          try {
            if (imageData is Blob) {
              imageBytes = (imageData as Blob).bytes;
            }
          } catch (e) {
            print("Error handling image data: $e");
          }
        }

        String custMessage = "";
        if (map["CUSTOMER_MESSAGE"] != null) {
          custMessage = map["CUSTOMER_MESSAGE"].toString();
        }

        // Get customer status from CALL_TYPE_STATUS or CUSTOMER_STATUS (CUSTOMER_LOGS collection)
        String customerStatus = map["CALL_TYPE_STATUS"] ??
            map["COMPLAINT_STATUS"] ??
            map["CUSTOMER_STATUS"] ??
            "PENDING";

        // Add to activity list
        activityList.add(ActivityModel(
          startSerialNumber + i,
          doc.id,
          callType,
          map["COMPLAINT_BRIEF"] ?? "-",
          createdAt,
          map["CUSTOMER_ID"] ?? "-",
          custMessage,
          map["CUSTOMER_NAME"] ?? "-",
          map["CUSTOMER_WHATSAP"] ?? "-",
          map["CUSTOMER_PHONE_NUMBERS"] ?? [],
          map["REGION"] ?? "-",
          map["ROUTE"] ?? map["ROUTE_NUMBER"]?.toString() ?? "-",
          formattedDate,
          map["FORWARDED_BY_ID"] ?? "-",
          map["ADDED_BY_NAME"] ?? "-",
          map["ISSUE"] ?? "-",
          map["ROLE"] ?? "-",
          formattedTime,
          map["BUILDING_NAME"] ?? "-",
          map["CUSTOMER_CATEGORY"] ?? "-",
          map["DELIVERY_DAY"] ?? "-",
          map["FLOOR"]?.toString() ?? "-",
          map["ROOM_NUMBER"]?.toString() ?? "-",
          "-", // vacationFromDate
          "-", // vacationToDate
          null, // vacationTo
          map["ASSIGNED_TO"] ?? "-",
          List<String>.from(map["ASSIGNED_STAFF_NAME"] ?? []),
          List<String>.from(map["DELIVERY_DAYS"] ?? []),

          map["DELIVERY_DAY"] ?? "-",
          map["DSR_IN_SHIFT"] ?? "-",
          map["LAND_MARK"] ?? "-",
          "-", // shiftedDate
          "-", // shiftedBuildingName
          "-", // shiftedBuildingNumber
          "-", // shiftedFloor
          "-", // shiftedLandmark
          "-", // shiftedRoomNo
          "-", // shiftedStreet
          "-", // shiftedRegion
          "-", // shiftedRoute
          dsrCount,
          map["LOCATION"] ?? "-",
          map["STREET_NAME"] ?? "-",
          map["MAIN_ROAD"] ?? "-",
          "0", // fiveGallon
          "0", // minidispenser
          "0", // bottleRack
          "0", // hotcoolDispenser
          "-", // deliveryDate
          customerStatus, // customerStatus from CALL_TYPE_STATUS
          "-", // customerNextDeliveryDate
          imageBytes,
          map["PAYMENT_TYPE"] ?? "-",
          0, // requiredBottles
          "-", // newRegion
          "-", // newRoute
          "-", // newCustomerCategory
          "-", // newBuildingName
          "-", // newCustomerName
          [], // productModel
          false, // urgentOrder
          "-", // phoneOrderDeliveryDate
          calledStatus,
          calledBy,
          calledDate,
          calledTime,
          subIssue,
          subDetaiIssue,
          mainIssue,
          createdAtDateTime,
          "-", // phoneOrderDeliveryStatus
          "-", // phoneOrderTransactionStatus
          map["CUSTOMER_PHONE"] ?? "-",
          "-", // shiftingLocation
          "-", // cancellationReason
          0.0, // shiftedLocLat
          0.0, // shiftedLocLong
          "-", // shiftedStatus
          "-", // addedByRegion
          "-", // addedByRoute
          "-", // addedByCustomerType
          "-", // addedByCustomerName
          "-", // addedByBuildingName
          "-", // vacationStatus
          customerStatus, // complaintStatus
          "-", // rescheduledDate
          map["DSR_BOTTLES"] ?? 0,
          "-", // attendedByName
          "-", // cancelledOrderStatus
          "-", // assignedRoute
          "-", // returnStatus
          null, // productReturnData
          customerStatus, // callTypeStatus
          null, // transactionBytes
          null, // returnDate
          map["remark"]?.toString() ?? "-",
          map["SELECTED_CHANNEL"]?.toString() ?? "-",
          {}, // orderedProducts
          map["BUILDING_NUMBER"]?.toString() ?? "-",
          map["BUILDING_LOCATION"]?.toString() ?? "-",
          map["EMAIL_ID"]?.toString() ?? "-",
          _parseToInt(map["CUSTOMER_PRICE"]),
          "-", // dndStatus
          "-", // currentSupplier
          0, // addedByDsr
          "-", // newConnectionAddedBy
          map["CUSTOMER_PHONE"]?.toString() ?? "-", // addedByCustomerPhone
          map["FLOOR"]?.toString() ?? "-", // addedByFloorNumber
          map["ROOM_NUMBER"]?.toString() ?? "-", // addedByRoomNumber
          map["DELIVERY_DAY"]?.toString() ?? "-", // addedByRoomNumber
          "-", // weeklyConsumption
          "-", // addedByBuildingLocation
          map["ADDED_ADMIN_TYPE"]?.toString() ?? "-",
          "-", // creditLimit
          "-", // paymentTerm
          "-", // paymentMode
          "-", // creditCustomer
        ));
      } catch (e, stacktrace) {
        print("Unable to fetch ticket data: $e");
        print("Stack trace: $stacktrace");
      }
    }

    filterActivityList = List.from(activityList);
    print('${filterActivityList.length} tickets processed from CUSTOMER_LOGS collection');
    notifyListeners();
  }

  Future<void> fetchAllTicketsCountFromTicketsCollection() async {
    ticketRaised_ResolvedCount = 0;
    ticketRaised_PendingCount = 0;

    try {
      final collection = FirebaseFirestore.instance
          .collection("CUSTOMER_LOGS")
          .where("CALL_TYPE", isEqualTo: "TICKET");

      final completedCountFuture = collection
          .where("CALL_TYPE_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get();

      final pendingCountFuture = collection
          .where("CALL_TYPE_STATUS", isEqualTo: 'PENDING')
          .count()
          .get();

      final results =
          await Future.wait([completedCountFuture, pendingCountFuture]);

      ticketRaised_ResolvedCount = results[0].count ?? 0;
      ticketRaised_PendingCount = results[1].count ?? 0;
    } catch (e) {
      print("Error fetching ticket counts from CUSTOMER_LOGS collection: $e");
    } finally {
      notifyListeners();
    }
  }

  // ========== FETCH METHODS FOR CUSTOMER_LOGS COLLECTION ==========
  // Generic fetch function for all call types from CUSTOMER_LOGS collection
  Future<void> fetchInitalActivitiesFromCustomerLogs(String callType) async {
    print("Fetching $callType from CUSTOMER_LOGS collection");
    activityPages.clear();
    activityList.clear();
    filterActivityList.clear();
    activityCurrentPageIndex = 0;
    isLoadingFetchActivity = true;
    notifyListeners();

    try {
      Query baseQuery = db.collection("CUSTOMER_LOGS");

      // Apply call type filter
      if (callType.isNotEmpty && callType != "Pending") {
        if (callType == "MARK VACATION") {
          baseQuery = baseQuery
              .where("CALL_TYPE", isEqualTo: "MARK VACATION")
              .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
        } else {
          baseQuery = baseQuery.where("CALL_TYPE", isEqualTo: callType);
        }
      }

      // Get count
      final countQuery = baseQuery.count();
      final snapshot = await countQuery.get();
      activityDocCount = snapshot.count!;
      print("Total $callType count: $activityDocCount");
      notifyListeners();

      // Fetch query
      Query query = baseQuery.orderBy("CREATED_AT", descending: true).limit(activityPageSize);
      final querySnapshot = await query.get();

      // Process results
      if (querySnapshot.docs.isNotEmpty) {
        List<QueryDocumentSnapshot> results = querySnapshot.docs;
        activityPages = [results];
        activityCurrentPageIndex = 0;
        activityLastDocument = results.isNotEmpty ? results.last : null;
        processFetchedActivitiesFromCustomerLogs(results, callType);
      } else {
        activityList.clear();
        filterActivityList.clear();
        print("No $callType found in CUSTOMER_LOGS collection");
      }
    } catch (e) {
      print("Error fetching $callType: $e");
    } finally {
      isLoadingFetchActivity = false;
      notifyListeners();
    }
  }

  // Process fetched activities from CUSTOMER_LOGS collection
  Future<void> processFetchedActivitiesFromCustomerLogs(
      List<DocumentSnapshot> docs, String callType) async {
    print("Processing $callType from CUSTOMER_LOGS collection");
    activityList.clear();
    filterActivityList.clear();

    int startSerialNumber = activityCurrentPageIndex * activityPageSize + 1;

    for (int i = 0; i < docs.length; i++) {
      try {
        var doc = docs[i];
        Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

        String dsrCount = '-';
        if (map['DSR_BOTTLES'] != null) {
          dsrCount = map['DSR_BOTTLES'].toString();
        }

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
            formattedTime = map["TIME"];
          }
        }

        String formattedDate = "-";
        if (map["DATE"] != null) {
          if (map["DATE"] is Timestamp) {
            formattedDate = DateFormat('dd MMMM yyyy')
                .format((map["DATE"] as Timestamp).toDate());
          } else if (map["DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["DATE"]);
              formattedDate = DateFormat('dd MMMM yyyy').format(parsedDate);
            } catch (e) {
              formattedDate = map["DATE"];
            }
          }
        }

        DateTime createdAtDateTime = DateTime.now();
        if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
          createdAtDateTime = (map["CREATED_AT"] as Timestamp).toDate();
        }

        // Helper function to safely format dates from Timestamp or String
        String formatDateField(dynamic dateField) {
          if (dateField == null) return "-";
          if (dateField is Timestamp) {
            return DateFormat('dd-MM-yyyy').format(dateField.toDate());
          } else if (dateField is String) {
            try {
              // Try parsing common date formats
              DateTime parsedDate;
              if (dateField.contains('-')) {
                // Handle formats like "05-01-2026" (dd-MM-yyyy)
                List<String> parts = dateField.split('-');
                if (parts.length == 3) {
                  parsedDate = DateTime.parse('${parts[2]}-${parts[1]}-${parts[0]}');
                } else {
                  parsedDate = DateTime.parse(dateField);
                }
              } else {
                parsedDate = DateTime.parse(dateField);
              }
              return DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              return dateField.toString();
            }
          }
          return "-";
        }

        // Helper function to safely convert date field to DateTime
        DateTime? parseDateFieldToDateTime(dynamic dateField) {
          if (dateField == null) return null;
          if (dateField is Timestamp) {
            return dateField.toDate();
          } else if (dateField is String) {
            try {
              if (dateField.contains('-')) {
                List<String> parts = dateField.split('-');
                if (parts.length == 3) {
                  return DateTime.parse('${parts[2]}-${parts[1]}-${parts[0]}');
                } else {
                  return DateTime.parse(dateField);
                }
              } else {
                return DateTime.parse(dateField);
              }
            } catch (e) {
              return null;
            }
          }
          return null;
        }

        String subIssue = map["SUB_ISSUE"] ?? "-";
        String subDetaiIssue = map["SUB_DETAILS_ISSUE"] ?? "-";
        String mainIssue = map["MAIN_ISSUE"] ?? "-";
        String calledStatus = map["CALLED_STATUS"] ?? "-";
        String calledBy = map["CALLED_BY"] ?? "-";
        String calledDate = map["CALLED_DATE"] ?? "-";
        String calledTime = map["CALLED_TIME"] ?? "-";

        // Handle image
        Uint8List? imageBytes;
        dynamic imageData = map["image"];
        if (imageData != null) {
          try {
            if (imageData is Blob) {
              imageBytes = (imageData as Blob).bytes;
            }
          } catch (e) {
            print("Error handling image data: $e");
          }
        }

        String custMessage = "";
        if (map["CUSTOMER_MESSAGE"] != null) {
          custMessage = map["CUSTOMER_MESSAGE"].toString();
        }

        String customerStatus = map["CUSTOMER_STATUS"] ??
            map["COMPLAINT_STATUS"] ??
            map["CALL_TYPE_STATUS"] ??
            "PENDING";

        // Add to activity list
        activityList.add(ActivityModel(
          startSerialNumber + i,
          doc.id,
          callType,
          map["COMPLAINT_BRIEF"] ?? "-",
          createdAt,
          map["CUSTOMER_ID"] ?? "-",
          custMessage,
          map["CUSTOMER_NAME"] ?? "-",
          map["CUSTOMER_WHATSAP"] ?? "-",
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
          map["DELIVARY_DAY"] ?? map["DELIVERY_DAY"] ?? "-",
          map["FLOOR"]?.toString() ?? "-",
          map["ROOM_NUMBER"]?.toString() ?? "-",
          formatDateField(map["VACATION_FROM"]),
          formatDateField(map["VACATION_TO"]),
          parseDateFieldToDateTime(map["VACATION_TO"]),
          map["ASSIGNED_TO"] ?? "-",
          List<String>.from(map["ASSIGNED_STAFF_NAME"] ?? []),
          List<String>.from(map["DELIVERY_DAYS"] ?? []),

          map["DELIVERY_DAY"] ?? "-",
          map["DSR_IN_SHIFT"] ?? "-",
          map["LAND_MARK"] ?? "-",
          formatDateField(map["SHIFTING_DATE"]),
          map["SHIFTED_BUILDING_NAME"] ?? "-",
          map["SHIFTED_BUILDING_NUMBER"] ?? "-",
          map["SHIFTED_FLOOR"] ?? "-",
          map["SHIFTED_LAND_MARK"] ?? "-",
          map["SHIFTED_ROOM_NUMBER"] ?? "-",
          map["SHIFTED_STREET_NAME"] ?? "-",
          map["SHIFTED_REGION"] ?? "-",
          map["SHIFTED_ROUTE"] ?? "-",
          dsrCount,
          map["LOCATION"] ?? "-",
          map["STREET_NAME"] ?? "-",
          map["MAIN_ROAD"] ?? "-",
          "0",
          "0",
          "0",
          "0",
          map["DELIVARY_DATE"] ?? "-",
          customerStatus,
          formatDateField(map["VACATION_NEXT_DELIVERY_DATE"]),
          imageBytes,
          map["PAYMENT_TYPE"] ?? "-",
          0,
          map["NEW_REGION"] ?? "-",
          map["NEW_ROUTE"] ?? "-",
          map["NEW_CUSTOMERCATEGORY"] ?? "-",
          map["NEW_BUILDINGNAME"] ?? "-",
          map["NEW_CUSTOMERNAME"] ?? "-",
          [],
          false,
          parseDateFieldToDateTime(map["PHONE_ORDER_DELIVERY_DATE"])?.toString() ?? "-",
          calledStatus,
          calledBy,
          calledDate,
          calledTime,
          subIssue,
          subDetaiIssue,
          mainIssue,
          createdAtDateTime,
          map["PHONE_ORDER_STATUS"] ?? "-",
          map["PHONE_ORDER_PAYMENT_STATUS"] ?? "-",
          map["CUSTOMER_PHONE"] ?? "-",
          map["SHIFTING_LOCATION"] ?? "-",
          map["CANCELLATION_REASON"] ?? "-",
          (map["SHIFTED_STREET_LAT"] ?? 0).toDouble(),
          (map["SHIFTED_STREET_LONG"] ?? 0).toDouble(),
          map["SHIFTED_STATUS"] ?? "-",
          map["ADDED_BY_REGION"] ?? "-",
          map["ADDED_BY_ROUTE"] ?? "-",
          map["ADDED_BY_CUSTOMER_TYPE"] ?? "-",
          map["ADDED_BY_CUSTOMER_NAME"] ?? "-",
          map["ADDED_BY_BUILDING_NAME"] ?? "-",
          map["VACATION_STATUS"] ?? "-",
          customerStatus,
          formatDateField(map["PHONE_ORDER_SCHEDULED_DATE"]),
          map["DSR_BOTTLES"] ?? 0,
          map["ATTENDED_BY_NAME"] ?? "-",
          map["CANCELLED_ORDER_STATUS"] ?? "-",
          map["ASSIGNED_ROUTE"] ?? "-",
          map["RETURN_STATUS"] ?? "-",
          null,
          customerStatus,
          null,
          null,
          map["remark"]?.toString() ?? "-",
          map["SELECTED_CHANNEL"]?.toString() ?? "-",
          {},
          map["BUILDING_NUMBER"]?.toString() ?? "-",
          map["BUILDING_LOCATION"]?.toString() ?? "-",
          map["EMAIL_ID"]?.toString() ?? "-",
          _parseToInt(map["CUSTOMER_PRICE"]),
          map["DND_STATUS"] ?? "-",
          map["CURRENT_SUPPLIER"] ?? "-",
          0,
          map["NEW_CONNECTION_ADDED_BY"] ?? "-",
          map["ADDED_BY_CUSTOMER_PHONE"]?.toString() ?? "-",
          map["ADDED_BY_FLOOR_NUMBER"]?.toString() ?? "-",
          map["ADDED_BY_ROOM_NUMBER"]?.toString() ?? "-",
          map["ADDED_BY_SERVICE_DAY"]?.toString() ?? "-",
          map["WEEKLY_CONSUMPTION"]?.toString() ?? "-",
          map["ADDED_BY_BUILDING_LOCATION"]?.toString() ?? "-",
          map["ADDED_ADMIN_TYPE"]?.toString() ?? "-",
          map["CREDIT_LIMIT"]?.toString() ?? "-",
          map["PAYMENT_TERM"]?.toString() ?? "-",
          map["PAYMENT_MODE"]?.toString() ?? "-",
          map["CREDIT_CUSTOMER"]?.toString() ?? "-",
        ));
      } catch (e, stacktrace) {
        print("Unable to fetch activity data: $e");
        print("Stack trace: $stacktrace");
      }
    }

    filterActivityList = List.from(activityList);
    print('${filterActivityList.length} $callType processed from CUSTOMER_LOGS collection');
    notifyListeners();
  }

  // Count functions for each call type
  Future<void> fetchAllActivitiesPhoneOrderCount() async {
    try {
      final collection = db.collection("CUSTOMER_LOGS");
      final snapshot = await collection
          .where("CALL_TYPE", isEqualTo: "PHONEORDER")
          .count()
          .get();
      // You can add specific counts here if needed
      notifyListeners();
    } catch (e) {
      print("Error fetching phone order count: $e");
    }
  }
  // Future<void> fetchNextPhoneOrderActivity(String callType) async {
  //   if (pendingTaskCurrentPageIndex + 1 >= (pendingTaskDocCount / pendingTaskPageSize).ceil()) {
  //     print("No more pages to fetch. Total pages: ${(pendingTaskDocCount / pendingTaskPageSize).ceil()}");
  //     return;
  //   }
  //
  //   isLoadingFetchpendingTask = true;
  //   notifyListeners();
  //
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     String userID = prefs.getString('id') ?? 'Unknown';
  //     print(userID+"FDDFDFFDFFF");
  //
  //     var baseQuery;
  //     // Handle "ALL" call type - fetch all documents without CALL_TYPE filter
  //     if (callType == "ALL") {
  //       baseQuery = db.collection("CUSTOMER_CARE_PENDING_TASKS");
  //     }
  //     else {
  //       baseQuery = db
  //           .collection("CUSTOMER_CARE_PENDING_TASKS")
  //           .where("CALL_TYPE", isEqualTo: callType);
  //     }
  //
  //     // if( callType == "Cancelled") {
  //     //   print("reeree11reeree11000000000000000");
  //     //
  //     //   print("Cancelled call type selected");
  //     //   baseQuery = db
  //     //       .collection("CUSTOMER_CARE_LOGS")
  //     //       .where("CALL_TYPE", isEqualTo: "PHONEORDER").
  //     //   where("PHONE_ORDER_STATUS",isEqualTo: "CANCELLED").
  //     //   where("CANCELLED_BY_DESIGNATION",isNotEqualTo: "Customer Care")
  //     //       .orderBy("RESCHEDULED_BY_DESIGNATION")
  //     //       .orderBy("CREATED_AT", descending: true).limit(pendingTaskPageSize);
  //     //
  //     // }
  //     // else if(callType == "Rescheduled") {
  //     //   print("reeree11reeree11");
  //     //   baseQuery = db
  //     //       .collection("CUSTOMER_CARE_LOGS")
  //     //       .where("CALL_TYPE", isEqualTo: "PHONEORDER").
  //     //   where("PHONE_ORDER_STATUS",isEqualTo: "Rescheduled")
  //     //       .where("RESCHEDULED_BY_DESIGNATION",isNotEqualTo: "Customer Care")
  //     //       .orderBy("RESCHEDULED_BY_DESIGNATION")
  //     //       .orderBy("CREATED_AT", descending: true).limit(pendingTaskPageSize);
  //     // }
  //     // else   if( callType == "PHONEORDER") {
  //     //   baseQuery = db
  //     //       .collection("CUSTOMER_CARE_PENDING_TASKS")
  //     //       .where("CALL_TYPE", isEqualTo: "PHONEORDER")
  //     //       .orderBy("CREATED_AT", descending: true).limit(pendingTaskPageSize);
  //     //   // .where("PHONE_ORDER_STATUS", whereNotIn: ["CANCELLED", "Rescheduled"]);
  //     //
  //     //
  //     // }
  //     // else   if( callType == "ALL" || callType =="All") {
  //     //   baseQuery = db
  //     //       .collection("CUSTOMER_CARE_PENDING_TASKS")
  //     //       .orderBy("CREATED_AT", descending: true).limit(pendingTaskPageSize);
  //     // }
  //     //
  //     // else{
  //     //
  //     //   baseQuery = db
  //     //       .collection("CUSTOMER_CARE_PENDING_TASKS")
  //     //       .where("CALL_TYPE", isEqualTo: callType);
  //     //
  //     // }
  //
  //     // if (callType == "CALL_BACK") {
  //     //   baseQuery = baseQuery.where("SPECIFIED_ASSIGNED_ID", isEqualTo: userID);
  //     // }
  //
  //     if (pendingSearchController.text.isNotEmpty) {
  //       baseQuery = baseQuery.where("SEARCHABLE_FIELD", arrayContainsAny: [pendingSearchController.text]);
  //     }
  //     if (fromDate != null) {
  //       baseQuery = baseQuery.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
  //     }
  //     if (toDate != null) {
  //       DateTime endOfDay = DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
  //       baseQuery = baseQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
  //     }
  //     if (selectedPendingTaskRegion.value != null &&
  //         selectedPendingTaskRegion.value != "Select Region") {
  //       baseQuery = baseQuery.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
  //     }
  //     if (selectedPendingTaskRoute.value != null &&
  //         selectedPendingTaskRoute.value != "Select Route") {
  //       baseQuery = baseQuery.where("ROUTE_NUMBER", isEqualTo: selectedPendingTaskRoute.value);
  //     }
  //
  //     var query = baseQuery.orderBy("CREATED_AT", descending: true).limit(pendingTaskPageSize);
  //
  //     if (pendingTaskLastDocument != null) {
  //       print("Fetching after document: ${pendingTaskLastDocument!.id}");
  //       query = query.startAfterDocument(pendingTaskLastDocument!);
  //     } else {
  //       print("Fetching first page");
  //     }
  //
  //     final snapshot = await query.get();
  //     print("Query filters: CALL_TYPE=$callType, USER_ID=$userID, SEARCH=${pendingSearchController.text}, "
  //         "FROM_DATE=$fromDate, TO_DATE=$toDate, REGION=${selectedPendingTaskRegion.value}, ROUTE=${selectedPendingTaskRoute.value}");
  //
  //     // if (snapshot.docs.isNotEmpty) {
  //     //   print("Fetched ${snapshot.docs.length} documents for page ${pendingTaskPages.length + 1}: ${snapshot.docs.map((doc) => doc.id).toList()}");
  //     //   pendingTaskPages.add(snapshot.docs);
  //     //   pendingTaskLastDocument = snapshot.docs.last;
  //     //   print("Updated last document: ${pendingTaskLastDocument!.id}");
  //     // }
  //     if (snapshot.docs.isNotEmpty) {
  //       print("Fetched ${snapshot.docs.length} documents for page ${pendingTaskPages.length + 1}");
  //
  //       List<QueryDocumentSnapshot> filteredDocs;
  //
  //       if (callType == "CALL_BACK") {
  //         filteredDocs = snapshot.docs.where((doc) {
  //           final data = doc.data();
  //           // Case 1: Key is missing
  //           if (!data.containsKey("SPECIFIED_ASSIGNED_ID")) return true;
  //
  //           // Case 2: Key exists and contains userID
  //           final ids = data["SPECIFIED_ASSIGNED_ID"];
  //           return ids is List && ids.contains(userID);
  //         }).toList();
  //       } else {
  //         filteredDocs = snapshot.docs;
  //       }
  //
  //       if (filteredDocs.isNotEmpty) {
  //         pendingTaskPages.add(filteredDocs);
  //         pendingTaskLastDocument = snapshot.docs.last; // pagination continues from raw list
  //         print("Filtered and added ${filteredDocs.length} docs. Updated last document: ${pendingTaskLastDocument!.id}");
  //       } else {
  //         print("No matching CALL_BACK docs found in fetched batch.");
  //       }
  //     }
  //
  //     else {
  //       print("No documents fetched for page ${pendingTaskPages.length + 1}. Check query filters or Firestore data.");
  //     }
  //   } catch (e) {
  //     print("Error fetching next pending task page: $e");
  //   } finally {
  //     isLoadingFetchpendingTask = false;
  //     notifyListeners();
  //   }
  // }
  // Future<void> fetchPhoneOrderActivityAtPage(int pageIndex, String callType) async {
  //   print("Requested pageIndex: $pageIndex");
  //   print("Current page count: ${pendingTaskPages.length}");
  //   final totalPages = (pendingTaskDocCount / pendingTaskPageSize).ceil();
  //
  //   // Validate page index
  //   if (pageIndex < 0 || pageIndex >= totalPages) {
  //     print("Invalid page index: $pageIndex, total pages: $totalPages");
  //     isLoadingFetchpendingTask = false;
  //     notifyListeners();
  //     throw Exception("Invalid page index: $pageIndex. Total pages: $totalPages");
  //   }
  //
  //   isLoadingFetchpendingTask = true;
  //   notifyListeners();
  //
  //   try {
  //     // Use cached page if available and not empty
  //     if (pageIndex < pendingTaskPages.length && pendingTaskPages[pageIndex].isNotEmpty) {
  //       print("Using cached page. Setting current index to $pageIndex");
  //       pendingTaskCurrentPageIndex = pageIndex;
  //       processFetchedActivities(pendingTaskPages[pageIndex]);
  //       isLoadingFetchpendingTask = false;
  //       notifyListeners();
  //       return;
  //     } else if (pageIndex < pendingTaskPages.length) {
  //       // Clear only the requested page if it’s empty or invalid
  //       print("Clearing invalid or empty page at index $pageIndex");
  //       pendingTaskPages[pageIndex] = [];
  //     }
  //
  //     // Reset pagination only if fetching from the start
  //     if (pageIndex == 0) {
  //       print("Resetting for fetch from start");
  //       pendingTaskPages.clear();
  //       pendingTaskLastDocument = null;
  //     }
  //
  //     // Fetch missing pages up to the requested index
  //     for (int i = pendingTaskPages.length; i <= pageIndex; i++) {
  //       await fetchNextActivity(callType);
  //       if (pendingTaskPages.length <= i || pendingTaskPages[i].isEmpty) {
  //         print("Failed to fetch page $i or page is empty");
  //         break;
  //       }
  //     }
  //
  //     // Check if the requested page is available
  //     if (pageIndex < pendingTaskPages.length && pendingTaskPages[pageIndex].isNotEmpty) {
  //       print("After fetching, setting current index to $pageIndex");
  //       pendingTaskCurrentPageIndex = pageIndex;
  //       processFetchedActivities(pendingTaskPages[pageIndex]);
  //     } else {
  //       print("Page $pageIndex not available or empty. Current page count: ${pendingTaskPages.length}");
  //       pendingTaskList.clear();
  //       filterpendingTaskList.clear();
  //     }
  //   } catch (e) {
  //     print("Error in fetchActivityAtPage: $e");
  //     pendingTaskList.clear();
  //     filterpendingTaskList.clear();
  //   } finally {
  //     isLoadingFetchpendingTask = false;
  //     notifyListeners();
  //   }
  // }
  Future<void> fetchAllActivitiesLocationShiftedCount() async {
    try {
      final collection = db.collection("CUSTOMER_LOGS");
      final snapshot = await collection
          .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
          .count()
          .get();
      notifyListeners();
    } catch (e) {
      print("Error fetching location shifted count: $e");
    }
  }

  Future<void> fetchAllActivitiesNewCustomerCount() async {
    try {
      final collection = db.collection("CUSTOMER_LOGS");
      final snapshot = await collection
          .where("CALL_TYPE", isEqualTo: "NEW CUSTOMER")
          .count()
          .get();
      notifyListeners();
    } catch (e) {
      print("Error fetching new customer count: $e");
    }
  }

  Future<void> fetchAllActivitiesOtherCount() async {
    try {
      final collection = db.collection("CUSTOMER_LOGS");
      final snapshot = await collection
          .where("CALL_TYPE", isEqualTo: "OTHERCALL")
          .count()
          .get();
      notifyListeners();
    } catch (e) {
      print("Error fetching other call count: $e");
    }
  }

  Future<void> fetchAllVacationCount() async {
    try {
      final collection = db.collection("CUSTOMER_LOGS");
      final snapshot = await collection
          .where("CALL_TYPE", isEqualTo: "MARK VACATION")
          .where("VACATION_STATUS", isEqualTo: "ON_VACATION")
          .count()
          .get();
      notifyListeners();
    } catch (e) {
      print("Error fetching vacation count: $e");
    }
  }

  // Filter function for CUSTOMER_LOGS
  Future<void> applyInitialActivitiesFilterFromCustomerLogs(String callType) async {
    print("Applying filter for $callType from CUSTOMER_LOGS collection");
    isLoadingFetchActivity = true;
    notifyListeners();

    try {
      Query baseQuery = db.collection("CUSTOMER_LOGS");

      if (callType.isNotEmpty && callType != "Pending") {
        if (callType == "MARK VACATION") {
          baseQuery = baseQuery
              .where("CALL_TYPE", isEqualTo: "MARK VACATION")
              .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
        } else {
          baseQuery = baseQuery.where("CALL_TYPE", isEqualTo: callType);
        }
      }

      if (activitySearchNewController.text.isNotEmpty) {
        baseQuery = baseQuery.where("SEARCHABLE_FIELD",
            arrayContainsAny: [activitySearchNewController.text.toLowerCase()]);
        isActivityFilterActive = true;
      }

      if (fromDate != null) {
        baseQuery = baseQuery.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
        isActivityFilterActive = true;
      }

      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        baseQuery = baseQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
        isActivityFilterActive = true;
      }

      if (selectedActivityRegionn != null &&
          selectedActivityRegionn!.isNotEmpty &&
          selectedActivityRegionn != "Select Region") {
        baseQuery = baseQuery.where("REGION", isEqualTo: selectedActivityRegionn);
        isActivityFilterActive = true;
      }

      if (selectedChannelFilter != null && selectedChannelFilter != "Channel") {
        baseQuery = baseQuery.where("SELECTED_CHANNEL",
            isEqualTo: selectedChannelFilter);
        isActivityFilterActive = true;
      }

      if (selectedAgentFilter != null && selectedAgentFilter != "Agent") {
        baseQuery = baseQuery.where("ADDED_BY_NAME", isEqualTo: selectedAgentFilter);
        isActivityFilterActive = true;
      }

      if (selectedActivityRoute.value != null &&
          selectedActivityRoute.value!.isNotEmpty &&
          selectedActivityRoute.value != "Select Route") {
        baseQuery = baseQuery.where("ROUTE",
            isEqualTo: selectedActivityRoute.value);
        isActivityFilterActive = true;
      }

      // Get total document count
      final countQuery = baseQuery.count();
      final snapshot = await countQuery.get();
      activityDocCount = snapshot.count ?? 0;
      print("Total $callType found with filters: $activityDocCount");
      notifyListeners();

      // Execute final query with ordering and pagination
      var finalQuery = baseQuery
          .orderBy("CREATED_AT", descending: true)
          .limit(activityPageSize);

      final querySnapshot = await finalQuery.get();

      // Process results
      if (querySnapshot.docs.isNotEmpty) {
        activityPages.clear();
        activityList.clear();
        filterActivityList.clear();

        List<QueryDocumentSnapshot> results = querySnapshot.docs;

        activityPages = [results];
        activityCurrentPageIndex = 0;
        activityLastDocument = results.isNotEmpty ? results.last : null;
        processFetchedActivitiesFromCustomerLogs(results, callType);
      } else {
        activityList.clear();
        filterActivityList.clear();
        print("No $callType found with the applied filters");
      }
    } catch (e) {
      print("Error fetching $callType with filters: $e");
    } finally {
      isLoadingFetchActivity = false;
      notifyListeners();
    }
    notifyListeners();
  }

  // ========== RESET METHODS ==========
  void resetActivityFilters() {
    activitySearchNewController.clear();
    activitySearchController.clear();
    fromDate = null;
    toDate = null;
    selectedWeek = "Select Week";
    selectedActivityMonth = "Select Month";
    selectedActivityRegionn = null;
    selectedActivityRoutee = null;
    selectedActivityComplaintt = null;
    selectedActivityRegion.value = null;
    selectedActivityRoute.value = null;
    selectedActivityComplaint.value = null;
    selectedChannelFilter = null;
    selectedAgentFilter = null;
    selectedProductName.value = null;
    selectedComplaintType.value = null;
    isActivityFilterActive = false;
    notifyListeners();
  }
}

