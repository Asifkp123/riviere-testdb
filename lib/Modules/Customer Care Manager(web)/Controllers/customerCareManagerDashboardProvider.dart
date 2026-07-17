import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CustomerCareManagerDashboardProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  // Loading state
  bool _isLoadingCounts = false;
  bool get isLoadingCounts => _isLoadingCounts;

  // Cache management
  DateTime? _lastCountFetchTime;
  static const int cacheValidityMinutes = 5;

  // ==================== TICKET RAISED COUNTS (FULL COLLECTION - NO DATE FILTER) ====================
  int ticketRaised_TotalCount = 0;
  int ticketRaised_PendingCount = 0;
  int ticketRaised_CompletedCount = 0;
  int ticketRaised_DeliveredCount = 0;

  // ==================== PHONE ORDERS COUNTS (TODAY ONLY) ====================
  int phoneOrders_TotalCount = 0;
  int phoneOrders_PendingCount = 0;
  int phoneOrders_DeliveredCount = 0;
  int phoneOrders_CancelledCount = 0;
  int phoneOrders_RescheduledCount = 0;

  // ==================== LOCATION SHIFTED COUNTS (TODAY ONLY) ====================
  int locationShifted_TotalCount = 0;
  int locationShifted_PendingCount = 0;
  int locationShifted_CompletedCount = 0;
  int locationShifted_RescheduledCount = 0;

  // ==================== NEW CUSTOMERS COUNTS (TODAY ONLY) ====================
  int newCustomers_TotalCount = 0;
  int newCustomers_PendingCount = 0;
  int newCustomers_ActiveCount = 0;
  int newCustomers_RescheduledCount = 0;

  // ==================== OTHER CALL COUNTS (TODAY ONLY) ====================
  int otherCall_TotalCount = 0;
  int otherCall_PendingCount = 0;
  int otherCall_CompletedCount = 0;
  int otherCall_RescheduledCount = 0;

  // ==================== PENDING TASK COUNTS (TODAY ONLY) ====================
  int pendingTask_TotalCount = 0;
  int pendingTask_PendingCount = 0;
  int pendingTask_CompletedCount = 0;
  int pendingTask_AttendingCount = 0;

  // ==================== AGENTS COUNT ====================
  int agents_TotalCount = 0;
  int agents_CompletedCount = 0;
  int agents_PendingCount = 0;

  // ==================== VACATION COUNTS (TODAY ONLY) ====================
  int vacation_TotalCount = 0;

  // ==================== EXISTING CUSTOMER COUNTS (TODAY ONLY) ====================
  int existingCustomer_TotalCount = 0;
  int existingCustomer_PendingCount = 0;
  int existingCustomer_CompletedCount = 0;
  int existingCustomer_RescheduledCount = 0;

  // ==================== HELPER METHODS ====================

  /// Get today's start and end DateTime
  (DateTime, DateTime) _getTodayDateRange() {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59);
    return (startOfDay, endOfDay);
  }

  /// Check if cache is still valid
  bool _isCacheValid() {
    if (_lastCountFetchTime == null) return false;
    final difference = DateTime.now().difference(_lastCountFetchTime!);
    return difference.inMinutes < cacheValidityMinutes;
  }

  // ==================== TICKET RAISED COUNTS (FULL COLLECTION) ====================

  Future<void> fetchTicketRaisedCounts() async {
    try {
      final collection = db.collection("CUSTOMER_CARE_LOGS");

      // Fetch from TICKETS collection using CALL_TYPE_STATUS field
      // COMPLETED = Resolved, PENDING = Pending, REQUESTED = Requested
      final results = await Future.wait([
        collection
            .where("CALL_TYPE", isEqualTo: 'TICKET')
            .where("CALL_TYPE_STATUS", isEqualTo: "PENDING")
            .count()
            .get(),
        collection
            .where("CALL_TYPE", isEqualTo: 'TICKET')
            .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED")
            .count()
            .get(),
        collection
            .where("CALL_TYPE", isEqualTo: 'TICKET')
            .where("CALL_TYPE_STATUS", isEqualTo: "REQUESTED")
            .count()
            .get(),
      ]);

      ticketRaised_PendingCount = (results[0].count ?? 0) + (results[2].count ?? 0);
      ticketRaised_CompletedCount = results[1].count ?? 0;
      // Total = sum of PENDING + COMPLETED + REQUESTED
      ticketRaised_TotalCount = ticketRaised_PendingCount + ticketRaised_CompletedCount;
      // Delivered count is not used for TICKETS collection
      ticketRaised_DeliveredCount = 0;

      notifyListeners();
    } catch (e) {
      print("Error fetching ticket raised counts: $e");
    }
  }

  // ==================== PHONE ORDERS COUNTS (TODAY ONLY) ====================

  Future<void> fetchPhoneOrdersCountsToday() async {
    try {
      final (startOfDay, endOfDay) = _getTodayDateRange();
      final baseQuery = db.collection("CUSTOMER_CARE_LOGS")
          .where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

      final results = await Future.wait([
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
            .where("PHONE_ORDER_STATUS", isEqualTo: 'PENDING')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
            .where("PHONE_ORDER_STATUS", isEqualTo: 'COMPLETED')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
            .where("PHONE_ORDER_STATUS", isEqualTo: 'CANCELLED')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
            .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
            .count()
            .get(), // Total
      ]);

      phoneOrders_PendingCount = results[0].count ?? 0;
      phoneOrders_DeliveredCount = results[1].count ?? 0;
      phoneOrders_CancelledCount = results[2].count ?? 0;
      phoneOrders_RescheduledCount = results[3].count ?? 0;
      phoneOrders_TotalCount = results[4].count ?? 0;

      notifyListeners();
    } catch (e) {
      print("Error fetching phone orders counts: $e");
    }
  }

  // ==================== LOCATION SHIFTED COUNTS (TODAY ONLY) ====================

  Future<void> fetchLocationShiftedCountsToday() async {
    try {
      final (startOfDay, endOfDay) = _getTodayDateRange();
      final baseQuery = db.collection("CUSTOMER_CARE_LOGS")
          .where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

      final results = await Future.wait([
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
            // .where("CALL_TYPE_STATUS", isEqualTo: 'PENDING')
            .where("SHIFTED_STATUS", isEqualTo: 'PENDING')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
            // .where("CALL_TYPE_STATUS", isEqualTo: 'COMPLETED')
            .where("SHIFTED_STATUS", isEqualTo: 'COMPLETED')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
            .where("SHIFTED_STATUS", isEqualTo: 'Rescheduled')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
            .count()
            .get(), // Total
      ]);

      locationShifted_PendingCount = results[0].count ?? 0;
      locationShifted_CompletedCount = results[1].count ?? 0;
      locationShifted_RescheduledCount = results[2].count ?? 0;
      locationShifted_TotalCount = results[3].count ?? 0;

      notifyListeners();
    } catch (e) {
      print("Error fetching location shifted counts: $e");
    }
  }

  // ==================== NEW CUSTOMERS COUNTS (TODAY ONLY) ====================

  Future<void> fetchNewCustomersCountsToday() async {
    try {
      final (startOfDay, endOfDay) = _getTodayDateRange();
      final baseQuery = db.collection("CUSTOMER_CARE_LOGS")
          .where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

      final results = await Future.wait([
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER')
            .where("CUSTOMER_STATUS", isEqualTo: 'ACTIVE')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER')
            .where("CUSTOMER_STATUS", isEqualTo: 'PENDING')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER')
            .where("CUSTOMER_STATUS", isEqualTo: 'Rescheduled')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER')
            .count()
            .get(), // Total
      ]);

      newCustomers_ActiveCount = results[0].count ?? 0;
      newCustomers_PendingCount = results[1].count ?? 0;
      newCustomers_RescheduledCount = results[2].count ?? 0;
      newCustomers_TotalCount = results[3].count ?? 0;
      // newCustomers_ActiveCount = results[1].count ?? 0;
      // newCustomers_TotalCount = results[2].count ?? 0;

      notifyListeners();
    } catch (e) {
      print("Error fetching new customers counts: $e");
    }
  }

  // ==================== OTHER CALL COUNTS (TODAY ONLY) ====================

  Future<void> fetchOtherCallCountsToday() async {
    try {
      final (startOfDay, endOfDay) = _getTodayDateRange();
      final baseQuery = db.collection("CUSTOMER_CARE_LOGS")
          .where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

      final results = await Future.wait([
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'OTHERCALL')
            .where("CALL_TYPE_STATUS", isEqualTo: 'PENDING')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'OTHERCALL')
            .where("CALL_TYPE_STATUS", isEqualTo: 'COMPLETED')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'OTHERCALL')
            .where("CALL_TYPE_STATUS", isEqualTo: 'Rescheduled')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'OTHERCALL')
            .count()
            .get(), // Total
      ]);

      otherCall_PendingCount = results[0].count ?? 0;
      otherCall_CompletedCount = results[1].count ?? 0;
      otherCall_RescheduledCount = results[2].count ?? 0;
      otherCall_TotalCount = results[3].count ?? 0;

      notifyListeners();
    } catch (e) {
      print("Error fetching other call counts: $e");
    }
  }

  // ==================== PENDING TASK COUNTS (TODAY ONLY) ====================

  Future<void> fetchPendingTaskCountsToday() async {
    try {
      final (startOfDay, endOfDay) = _getTodayDateRange();
      final baseQuery = db.collection("CUSTOMER_CARE_PENDING_TASKS")
          .where("CREATED_AT", isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where("CREATED_AT", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

      final results = await Future.wait([
        baseQuery
            .where("CALLED_STATUS", isEqualTo: 'Pending')
            .count()
            .get(),
        baseQuery
            .where("CALLED_STATUS", isEqualTo: 'Completed')
            .count()
            .get(),
        baseQuery
            .where("CALLED_STATUS", isEqualTo: 'Attending')
            .count()
            .get(),
        baseQuery
            .count()
            .get(), // Total
      ]);

      pendingTask_PendingCount = results[0].count ?? 0;
      pendingTask_CompletedCount = results[1].count ?? 0;
      pendingTask_AttendingCount = results[2].count ?? 0;
      pendingTask_TotalCount = results[3].count ?? 0;

      notifyListeners();
    } catch (e) {
      print("Error fetching pending task counts: $e");
    }
  }

  // ==================== AGENTS COUNT ====================

  Future<void> fetchAgentsCount() async {
    try {
      final results = await Future.wait([
        db.collection("STAFF_DETAILS")
            .where("STAFF_JOB_ROLE", isEqualTo: "Customer Care")
            .count()
            .get(),
        // You can add more agent-related counts here if needed
      ]);

      agents_TotalCount = results[0].count ?? 0;
      // Add more agent counts as needed
      agents_CompletedCount = 0; // Update based on your requirements
      agents_PendingCount = 0; // Update based on your requirements

      notifyListeners();
    } catch (e) {
      print("Error fetching agents count: $e");
    }
  }

  // ==================== VACATION COUNTS (TODAY ONLY) ====================

  Future<void> fetchVacationCountsToday() async {
    try {
      final (startOfDay, endOfDay) = _getTodayDateRange();
      final baseQuery = db.collection("CUSTOMER_CARE_LOGS")
          .where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

      final results = await Future.wait([
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'MARK VACATION')
            // .where("VACATION_STATUS", isEqualTo: 'ON_VACATION')
            .count()
            .get(), // Total
      ]);

      vacation_TotalCount = results[0].count ?? 0;

      notifyListeners();
    } catch (e) {
      print("Error fetching vacation counts: $e");
    }
  }

  // ==================== EXISTING CUSTOMER COUNTS (TODAY ONLY) ====================

  Future<void> fetchExistingCustomerCountsToday() async {
    try {
      final (startOfDay, endOfDay) = _getTodayDateRange();
      final baseQuery = db.collection("CUSTOMER_CARE_LOGS")
          .where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

      final results = await Future.wait([
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'EXISTING CUSTOMER')
            .where("CUSTOMER_STATUS", isEqualTo: 'ACTIVE')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'EXISTING CUSTOMER')
            .where("CUSTOMER_STATUS", isEqualTo: 'PENDING')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'EXISTING CUSTOMER')
            .where("CUSTOMER_STATUS", isEqualTo: 'Rescheduled')
            .count()
            .get(),
        baseQuery
            .where("CALL_TYPE", isEqualTo: 'EXISTING CUSTOMER')
            .count()
            .get(), // Total
      ]);

      existingCustomer_CompletedCount = results[0].count ?? 0;
      existingCustomer_PendingCount = results[1].count ?? 0;
      existingCustomer_RescheduledCount = results[2].count ?? 0;
      existingCustomer_TotalCount = results[3].count ?? 0;

      notifyListeners();
    } catch (e) {
      print("Error fetching existing customer counts: $e");
    }
  }

  // ==================== MASTER METHOD - FETCH ALL COUNTS ====================

  /// Fetches all dashboard counts in parallel
  /// Uses caching to avoid unnecessary requests
  Future<void> fetchAllDashboardCounts({bool forceRefresh = false}) async {
    // Check cache validity
    if (!forceRefresh && _isCacheValid()) {
      print("Using cached dashboard counts");
      return;
    }

    _isLoadingCounts = true;
    notifyListeners();

    try {
      // Fetch all counts in parallel
      await Future.wait([
        fetchTicketRaisedCounts(),        // FULL collection (no date filter)
        fetchPhoneOrdersCountsToday(),     // TODAY only
        fetchLocationShiftedCountsToday(), // TODAY only
        fetchNewCustomersCountsToday(),     // TODAY only
        fetchOtherCallCountsToday(),       // TODAY only
        fetchPendingTaskCountsToday(),     // TODAY only
        fetchAgentsCount(),                // Agents count
        fetchVacationCountsToday(),        // TODAY only
        fetchExistingCustomerCountsToday(), // TODAY only
      ]);

      _lastCountFetchTime = DateTime.now();
      print("All dashboard counts fetched successfully");
    } catch (e) {
      print("Error fetching all dashboard counts: $e");
    } finally {
      _isLoadingCounts = false;
      notifyListeners();
    }
  }

  // ==================== RESET COUNTS ====================

  void resetAllCounts() {
    ticketRaised_TotalCount = 0;
    ticketRaised_PendingCount = 0;
    ticketRaised_CompletedCount = 0;
    ticketRaised_DeliveredCount = 0;

    phoneOrders_TotalCount = 0;
    phoneOrders_PendingCount = 0;
    phoneOrders_DeliveredCount = 0;
    phoneOrders_CancelledCount = 0;
    phoneOrders_RescheduledCount = 0;

    locationShifted_TotalCount = 0;
    locationShifted_PendingCount = 0;
    locationShifted_CompletedCount = 0;
    locationShifted_RescheduledCount = 0;

    newCustomers_TotalCount = 0;
    newCustomers_PendingCount = 0;
    newCustomers_ActiveCount = 0;
    newCustomers_RescheduledCount = 0;

    otherCall_TotalCount = 0;
    otherCall_PendingCount = 0;
    otherCall_CompletedCount = 0;
    otherCall_RescheduledCount = 0;

    pendingTask_TotalCount = 0;
    pendingTask_PendingCount = 0;
    pendingTask_CompletedCount = 0;
    pendingTask_AttendingCount = 0;

    agents_TotalCount = 0;
    agents_CompletedCount = 0;
    agents_PendingCount = 0;

    vacation_TotalCount = 0;

    existingCustomer_TotalCount = 0;
    existingCustomer_PendingCount = 0;
    existingCustomer_CompletedCount = 0;
    existingCustomer_RescheduledCount = 0;

    _lastCountFetchTime = null;
    notifyListeners();
  }
}

