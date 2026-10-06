import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Services/firestore_logger.dart';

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
  ValueNotifier<String?> selectedActivityComplaint =
      ValueNotifier<String?>(null);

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
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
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
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchActivityRegions',
    );
    try {
      final snapshot = await db.collection("REGIONS").get();
      session.trackRead('REGIONS', 'get', snapshot.docs.length);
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
    } finally {
      session.end();
    }
  }

  Future<void> fetchRoutesByRegion(String regionName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegion',
    );
    if (regionName.isEmpty) {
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

      selectedActivityRoute.value = null;
      notifyListeners();
    } catch (e) {
      print("Error fetching routes for region $regionName: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchComplaintTypes() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchComplaintTypes',
    );
    try {
      QuerySnapshot snapshot = await db.collection('COMPLAINT_TYPES').get();
      session.trackRead('COMPLAINT_TYPES', 'get', snapshot.docs.length);
      complaintTypes =
          snapshot.docs.map((doc) => ComplaintType.fromFirestore(doc)).toList();
      notifyListeners();
    } catch (e) {
      print('Error fetching complaint types: $e');
    } finally {
      session.end();
    }
  }

  List<Callbackmodel>? _cachedCallManagementAgents;

  void clearCallManagementAgentsCache() {
    _cachedCallManagementAgents = null;
  }

  Future<void> fetchAgents({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedCallManagementAgents != null && _cachedCallManagementAgents!.isNotEmpty) {
      agentsList = List.from(_cachedCallManagementAgents!);
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAgents',
    );
    try {
      final snapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Customer Care")
          .get();
      session.trackRead('STAFF_DETAILS', 'get', snapshot.docs.length);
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
      _cachedCallManagementAgents = List.from(agentsList);
      notifyListeners();
    } catch (e) {
      print("Error fetching agents: $e");
    } finally {
      session.end();
    }
  }

  // ========== TICKET FETCH METHODS ==========
  Future<void> fetchTicketsCountsFromTicketsCollection() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTicketsCountsFromTicketsCollection',
    );
    try {
      // Get resolved count from CUSTOMER_LOGS collection
      final resolvedQuery = db
          .collection("CUSTOMER_LOGS")
          .where("CALL_TYPE", isEqualTo: "TICKET")
          .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")
          .count();
      final resolvedSnapshot = await resolvedQuery.get();
      session.trackRead('CUSTOMER_LOGS', 'count', resolvedSnapshot.count!);
      ticketRaised_ResolvedCount = resolvedSnapshot.count!;

      // Get pending count from CUSTOMER_LOGS collection
      final pendingQuery = db
          .collection("CUSTOMER_LOGS")
          .where("CALL_TYPE", isEqualTo: "TICKET")
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
          .count();
      final pendingSnapshot = await pendingQuery.get();
      session.trackRead('CUSTOMER_LOGS', 'count', pendingSnapshot.count!);
      ticketRaised_PendingCount = pendingSnapshot.count!;
    } catch (e) {
      print("Unable to fetch ticket counts from CUSTOMER_LOGS collection: $e");
    } finally {
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchInitalTickets() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchInitalTickets',
    );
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
      session.trackRead('CUSTOMER_LOGS', 'count', snapshot.count!);
      activityDocCount = snapshot.count!;
      print("Total tickets count: $activityDocCount");
      notifyListeners();

      // Fetch query
      final query = collectionRef
          .orderBy("CREATED_AT", descending: true)
          .limit(activityPageSize);

      final querySnapshot = await query.get();
      session.trackRead('CUSTOMER_LOGS', 'get', querySnapshot.docs.length);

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
      session.end();
    }
  }

  Future<void> applyInitialTicketsFilter() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'applyInitialTicketsFilter',
    );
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
        baseQuery =
            baseQuery.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
        isActivityFilterActive = true;
      }

      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        baseQuery =
            baseQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
        isActivityFilterActive = true;
      }

      if (selectedActivityRegionn != null &&
          selectedActivityRegionn!.isNotEmpty &&
          selectedActivityRegionn != "Select Region") {
        baseQuery =
            baseQuery.where("REGION", isEqualTo: selectedActivityRegionn);
        isActivityFilterActive = true;
      }

      if (selectedChannelFilter != null && selectedChannelFilter != "Channel") {
        baseQuery = baseQuery.where("SELECTED_CHANNEL",
            isEqualTo: selectedChannelFilter);
        isActivityFilterActive = true;
      }

      if (selectedAgentFilter != null && selectedAgentFilter != "Agent") {
        baseQuery =
            baseQuery.where("ADDED_BY_NAME", isEqualTo: selectedAgentFilter);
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
      session.trackRead('CUSTOMER_LOGS', 'count', snapshot.count!);
      activityDocCount = snapshot.count ?? 0;
      print("Total tickets found with filters: $activityDocCount");
      notifyListeners();

      // Execute final query with ordering and pagination
      var finalQuery = baseQuery
          .orderBy("CREATED_AT", descending: true)
          .limit(activityPageSize);

      final querySnapshot = await finalQuery.get();
      session.trackRead('CUSTOMER_LOGS', 'get', querySnapshot.docs.length);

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
    session.end();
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

        // Add to activity list
        activityList.add(ActivityModel.fromMap(map,
            sl: startSerialNumber + i, docId: doc.id));
      } catch (e, stacktrace) {
        print("Unable to fetch ticket data: $e");
        print("Stack trace: $stacktrace");
      }
    }

    filterActivityList = List.from(activityList);
    print(
        '${filterActivityList.length} tickets processed from CUSTOMER_LOGS collection');
    notifyListeners();
  }

  Future<void> fetchAllTicketsCountFromTicketsCollection() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllTicketsCountFromTicketsCollection',
    );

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

      session.trackRead('CUSTOMER_LOGS', 'count',
          (results[0].count ?? 0) + (results[1].count ?? 0));

      ticketRaised_ResolvedCount = results[0].count ?? 0;
      ticketRaised_PendingCount = results[1].count ?? 0;
    } catch (e) {
      print("Error fetching ticket counts from CUSTOMER_LOGS collection: $e");
    } finally {
      notifyListeners();
      session.end();
    }
  }

  // ========== FETCH METHODS FOR CUSTOMER_LOGS COLLECTION ==========
  // Generic fetch function for all call types from CUSTOMER_LOGS collection
  Future<void> fetchInitalActivitiesFromCustomerLogs(String callType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchInitalActivitiesFromCustomerLogs',
    );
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
      if (callType.isNotEmpty && callType != "Pending" && callType != "ALL") {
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
      session.trackRead('CUSTOMER_LOGS', 'count', snapshot.count!);
      activityDocCount = snapshot.count!;
      print("Total $callType count: $activityDocCount");
      notifyListeners();

      // Fetch query
      Query query = baseQuery
          .orderBy("CREATED_AT", descending: true)
          .limit(activityPageSize);
      final querySnapshot = await query.get();
      session.trackRead('CUSTOMER_LOGS', 'get', querySnapshot.docs.length);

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
      session.end();
    }
  }

  // Process fetched activities from CUSTOMER_LOGS collection
  Future<void> processFetchedActivitiesFromCustomerLogs(
      List<DocumentSnapshot> docs, String callType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'processFetchedActivitiesFromCustomerLogs',
    );
    print("Processing $callType from CUSTOMER_LOGS collection");
    activityList.clear();
    filterActivityList.clear();

    int startSerialNumber = activityCurrentPageIndex * activityPageSize + 1;

    for (int i = 0; i < docs.length; i++) {
      try {
        var doc = docs[i];
        Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

        // Add to activity list
        activityList.add(ActivityModel.fromMap(map,
            sl: startSerialNumber + i, docId: doc.id));
      } catch (e, stacktrace) {
        print("Unable to fetch activity data: $e");
        print("Stack trace: $stacktrace");
      }
    }

    filterActivityList = List.from(activityList);
    print(
        '${filterActivityList.length} $callType processed from CUSTOMER_LOGS collection');
    notifyListeners();
  }

  // Count functions for each call type
  Future<void> fetchAllActivitiesPhoneOrderCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllActivitiesPhoneOrderCount',
    );
    try {
      final collection = db.collection("CUSTOMER_LOGS");
      final snapshot = await collection
          .where("CALL_TYPE", isEqualTo: "PHONEORDER")
          .count()
          .get();
      session.trackRead('CUSTOMER_LOGS', 'count', snapshot.count!);
      // You can add specific counts here if needed
      notifyListeners();
    } catch (e) {
      print("Error fetching phone order count: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchNextPhoneOrderActivity(String callType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchNextPhoneOrderActivity',
    );

    final totalPages = (activityDocCount / activityPageSize).ceil();

    if (activityCurrentPageIndex + 1 >= totalPages) {
      print("No more pages to fetch");
      return;
    }

    if (activityLastDocument == null) return;

    isLoadingFetchActivity = true;
    notifyListeners();

    try {
      Query baseQuery = _buildBaseActivityQuery(callType);

      final querySnapshot = await baseQuery
          .orderBy("CREATED_AT", descending: true)
          .startAfterDocument(activityLastDocument!)
          .limit(activityPageSize)
          .get();
      session.trackRead('CUSTOMER_LOGS', 'get', querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        activityPages.add(querySnapshot.docs);
        activityLastDocument = querySnapshot.docs.last;
        activityCurrentPageIndex++;
        processFetchedActivitiesFromCustomerLogs(querySnapshot.docs, callType);
      }
    } catch (e) {
      print("Pagination error: $e");
    } finally {
      isLoadingFetchActivity = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchPhoneOrderActivityAtPage(
    int pageIndex,
    String callType,
  ) async {
    final totalPages = (activityDocCount / activityPageSize).ceil();

    if (pageIndex < 0 || pageIndex >= totalPages) return;

    /// Cached page
    if (pageIndex < activityPages.length) {
      activityCurrentPageIndex = pageIndex;
      processFetchedActivitiesFromCustomerLogs(
          activityPages[pageIndex], callType);
      notifyListeners();
      return;
    }

    /// Fetch until required page
    while (activityPages.length <= pageIndex) {
      await fetchNextPhoneOrderActivity(callType);
    }
  }

  Query _buildBaseActivityQuery(String callType) {
    Query baseQuery = db.collection("CUSTOMER_LOGS");

    if (callType.isNotEmpty && callType != "Pending" && callType != "ALL") {
      if (callType == "MARK VACATION") {
        baseQuery = baseQuery
            .where("CALL_TYPE", isEqualTo: "MARK VACATION")
            .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
      } else {
        baseQuery = baseQuery.where("CALL_TYPE", isEqualTo: callType);
      }
    }

    if (activitySearchNewController.text.isNotEmpty) {
      baseQuery = baseQuery.where(
        "SEARCHABLE_FIELD",
        arrayContainsAny: [activitySearchNewController.text.toLowerCase()],
      );
    }

    if (fromDate != null) {
      baseQuery =
          baseQuery.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
    }

    if (toDate != null) {
      final endOfDay =
          DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
      baseQuery = baseQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
    }

    if (selectedActivityRegionn != null &&
        selectedActivityRegionn != "Select Region") {
      baseQuery = baseQuery.where("REGION", isEqualTo: selectedActivityRegionn);
    }

    if (selectedChannelFilter != null && selectedChannelFilter != "Channel") {
      baseQuery =
          baseQuery.where("SELECTED_CHANNEL", isEqualTo: selectedChannelFilter);
    }

    if (selectedAgentFilter != null && selectedAgentFilter != "Agent") {
      baseQuery =
          baseQuery.where("ADDED_BY_NAME", isEqualTo: selectedAgentFilter);
    }

    if (selectedActivityRoute.value != null &&
        selectedActivityRoute.value != "Select Route") {
      baseQuery =
          baseQuery.where("ROUTE", isEqualTo: selectedActivityRoute.value);
    }

    return baseQuery;
  }

  Future<void> fetchAllActivitiesLocationShiftedCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllActivitiesLocationShiftedCount',
    );
    try {
      final collection = db.collection("CUSTOMER_LOGS");
      final snapshot = await collection
          .where("CALL_TYPE", isEqualTo: "SHIFT_LOCATION")
          .count()
          .get();
      session.trackRead('CUSTOMER_LOGS', 'count', snapshot.count!);
      notifyListeners();
    } catch (e) {
      print("Error fetching location shifted count: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchAllActivitiesNewCustomerCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllActivitiesNewCustomerCount',
    );
    try {
      final collection = db.collection("CUSTOMER_LOGS");
      final snapshot = await collection
          .where("CALL_TYPE", isEqualTo: "NEW CUSTOMER")
          .count()
          .get();
      session.trackRead('CUSTOMER_LOGS', 'count', snapshot.count!);
      notifyListeners();
    } catch (e) {
      print("Error fetching new customer count: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchAllActivitiesOtherCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllActivitiesOtherCount',
    );
    try {
      final collection = db.collection("CUSTOMER_LOGS");
      final snapshot = await collection
          .where("CALL_TYPE", isEqualTo: "OTHERCALL")
          .count()
          .get();
      session.trackRead('CUSTOMER_LOGS', 'count', snapshot.count!);
      notifyListeners();
    } catch (e) {
      print("Error fetching other call count: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchAllVacationCount() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllVacationCount',
    );
    try {
      final collection = db.collection("CUSTOMER_LOGS");
      final snapshot = await collection
          .where("CALL_TYPE", isEqualTo: "MARK VACATION")
          .where("VACATION_STATUS", isEqualTo: "ON_VACATION")
          .count()
          .get();
            session.trackRead('CUSTOMER_LOGS', 'count', snapshot.count!);
      notifyListeners();
    } catch (e) {
      print("Error fetching vacation count: $e");
    } finally {
      session.end();
    }
  }

  // Filter function for CUSTOMER_LOGS
  Future<void> applyInitialActivitiesFilterFromCustomerLogs(
      String callType) async {
       final session = FirestoreLogger.I.startSession(
      functionName: 'applyInitialActivitiesFilterFromCustomerLogs',
    );
    print("Applying filter for $callType from CUSTOMER_LOGS collection");
    isLoadingFetchActivity = true;
    notifyListeners();

    try {
      Query baseQuery = db.collection("CUSTOMER_LOGS");

      if (callType.isNotEmpty && callType != "Pending" && callType != "ALL") {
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
        baseQuery =
            baseQuery.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
        isActivityFilterActive = true;
      }

      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        baseQuery =
            baseQuery.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
        isActivityFilterActive = true;
      }

      if (selectedActivityRegionn != null &&
          selectedActivityRegionn!.isNotEmpty &&
          selectedActivityRegionn != "Select Region") {
        baseQuery =
            baseQuery.where("REGION", isEqualTo: selectedActivityRegionn);
        isActivityFilterActive = true;
      }

      if (selectedChannelFilter != null && selectedChannelFilter != "Channel") {
        baseQuery = baseQuery.where("SELECTED_CHANNEL",
            isEqualTo: selectedChannelFilter);
        isActivityFilterActive = true;
      }

      if (selectedAgentFilter != null && selectedAgentFilter != "Agent") {
        baseQuery =
            baseQuery.where("ADDED_BY_NAME", isEqualTo: selectedAgentFilter);
        isActivityFilterActive = true;
      }

      if (selectedActivityRoute.value != null &&
          selectedActivityRoute.value!.isNotEmpty &&
          selectedActivityRoute.value != "Select Route") {
        baseQuery =
            baseQuery.where("ROUTE", isEqualTo: selectedActivityRoute.value);
        isActivityFilterActive = true;
      }

      // Get total document count
      final countQuery = baseQuery.count();
      final snapshot = await countQuery.get();
      session.trackRead('CUSTOMER_LOGS', 'count', snapshot.count!);
      activityDocCount = snapshot.count ?? 0;
      print("Total $callType found with filters: $activityDocCount");
      notifyListeners();

      // Execute final query with ordering and pagination
      var finalQuery = baseQuery
          .orderBy("CREATED_AT", descending: true)
          .limit(activityPageSize);

      final querySnapshot = await finalQuery.get();session.trackRead('CUSTOMER_LOGS', 'get', querySnapshot.docs.length);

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
    notifyListeners();session.end();
  }

  // ========== RESET METHODS ==========
  void resetActivityFilters() {
    activitySearchNewController.clear();
    activitySearchController.clear();
    fromDate = null;
    toDate = null;
    selectedWeek = "Select Week";
    ticketRaised_PendingCount = 0;
    ticketRaised_ResolvedCount = 0;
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
