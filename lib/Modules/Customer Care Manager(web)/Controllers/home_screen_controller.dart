import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

class StaffData {
  final String staffId;
  final String name;
  final String employeeId;
  final String username;
  final String password;
  final String mobileNumber;
  final String whatsappNumber;
  final String emiratesId;
  final String location;
  final String status;
  final String supportType; // "Call", "Whatsapp", "Call or Whatsapp"
  final String customerCareType; // "wati", "telephone", "both" for customer care
  final Uint8List? imageBytes;
  final int ticketHandled;
  final int resolved;
  final int pending;
  final String hoursLogged;
  final String docId;

  StaffData({
    required this.staffId,
    required this.name,
    required this.employeeId,
    required this.username,
    required this.password,
    required this.mobileNumber,
    required this.whatsappNumber,
    required this.emiratesId,
    required this.location,
    required this.status,
    required this.supportType,
    required this.customerCareType,
    this.imageBytes,
    this.ticketHandled = 0,
    this.resolved = 0,
    this.pending = 0,
    this.hoursLogged = "0",
    required this.docId,
  });
}

class HomeScreenProvider with ChangeNotifier {
  String selectedStatus = 'Active'; // Initial selected value

  List<String> statusItems = ['Active', 'Inactive', 'Pending'];

  void updateSelectedStatus(String newStatus) {
    selectedStatus = newStatus;
    notifyListeners();
  }

  List<String> options; // List of options for the dropdown
  String selectedValue;

  HomeScreenProvider({
    List<String>? options,
    String? initialValue,
  })  : options =
            options ?? ['Option 1', 'Option 2', 'Option 3'], // Default options
        selectedValue =
            (initialValue != null && (options?.contains(initialValue) ?? false))
                ? initialValue
                : (options?.first ?? 'Option 1'); // Default initia

  void updateSelectedValue(String value) {
    if (options.contains(value)) {
      selectedValue = value;
      notifyListeners();
    }
  }

  DateTime? _followUpDate;
  DateTime? _selectedMonth;
  DateTime? _selectedWeek;
  DateTime? _selectedDay;

  // Getters for formatted dates
  String get formattedFollowUpDate => _followUpDate != null
      ? "${_followUpDate!.day}/${_followUpDate!.month}/${_followUpDate!.year}"
      : "Select Follow Up Date";

  String get formattedSelectedMonth => _selectedMonth != null
      ? "${_selectedMonth!.month}/${_selectedMonth!.year}"
      : "Select Month";

  String get formattedSelectedWeek {
    if (_selectedWeek == null) return "Select Week";
    // Get the start of the week (Monday)
    final startOfWeek =
        _selectedWeek!.subtract(Duration(days: _selectedWeek!.weekday));
    // Get the end of the week (Sunday)
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    return "${startOfWeek.day} to ${endOfWeek.day}";
  }

  String get formattedSelectedDay => _selectedDay != null
      ? "${_selectedDay!.day}/${_selectedDay!.month}/${_selectedDay!.year}"
      : "Select Day";

  // Method to select follow-up date
  Future<void> selectFollowUpDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _followUpDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _followUpDate = pickedDate;
      notifyListeners();
    }
  }

  // Method to select month
  Future<void> selectMonth(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: _selectedMonth ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedMonth = pickedDate;
      _activeDateFilter = 'month';
      notifyListeners();
    }
  }

  // Method to select week (you can customize this as needed)
  Future<void> selectWeek(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedWeek ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedWeek = pickedDate; // This could be the start of the week
      _activeDateFilter = 'week';
      notifyListeners();
    }
  }

  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;

  DateTime? get selectedFromDate => _selectedFromDate;
  DateTime? get selectedToDate => _selectedToDate;

  String get formattedSelectedFromDate => _selectedFromDate != null
      ? "${_selectedFromDate!.day}/${_selectedFromDate!.month}/${_selectedFromDate!.year}"
      : "From Date";

  String get formattedSelectedToDate => _selectedToDate != null
      ? "${_selectedToDate!.day}/${_selectedToDate!.month}/${_selectedToDate!.year}"
      : "To Date";

  Future<void> selectFromDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedFromDate = pickedDate;
      _activeDateFilter = 'range';
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedToDate = pickedDate;
      _activeDateFilter = 'range';
      notifyListeners();
    }
  }

  // Method to select day
  Future<void> selectDay(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDay ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedDay = pickedDate;
      notifyListeners();
    }
  }

  String _selectedRole = "Both";

  String get selectedRole => _selectedRole;

  void selectRole(String role) {
    _selectedRole = role;
    notifyListeners();
  }

  String _selectedCategory = "New";

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;

    notifyListeners();
  }

  String _selectedCallLoggTabCategory = "Incoming";

  String get selectedCallLoggTabCategory => _selectedCallLoggTabCategory;

  void selectCallLoggTabCategory(String category) {
    _selectedCallLoggTabCategory = category;
    notifyListeners();
  }

  // Active date filter type
  String _activeDateFilter = ''; // '', 'range', 'week', 'month'

  // Get filtered date range based on active filter
  DateTimeRange? getActiveDateRange() {
    switch (_activeDateFilter) {
      case 'range':
        if (_selectedFromDate != null && _selectedToDate != null) {
          return DateTimeRange(
              start: _selectedFromDate!, end: _selectedToDate!);
        }
        break;
      case 'week':
        if (_selectedWeek != null) {
          // Get start and end of week
          final startOfWeek = _selectedWeek!
              .subtract(Duration(days: _selectedWeek!.weekday - 1));
          final endOfWeek = startOfWeek.add(const Duration(days: 6));
          return DateTimeRange(start: startOfWeek, end: endOfWeek);
        }
        break;
      case 'month':
        if (_selectedMonth != null) {
          // Get start and end of month
          final startOfMonth =
              DateTime(_selectedMonth!.year, _selectedMonth!.month, 1);
          final endOfMonth =
              DateTime(_selectedMonth!.year, _selectedMonth!.month + 1, 0);
          return DateTimeRange(start: startOfMonth, end: endOfMonth);
        }
        break;
    }
    return null;
  }

  // Clear all date filters
  void clearDateFilters() {
    _selectedFromDate = null;
    _selectedToDate = null;
    _selectedWeek = null;
    _selectedMonth = null;
    _activeDateFilter = '';
    notifyListeners();
  }

  // Check if date falls within active filter range
  bool isDateInRange(DateTime date) {
    final activeRange = getActiveDateRange();
    if (activeRange == null) return true;

    return date.isAfter(activeRange.start.subtract(const Duration(days: 1))) &&
        date.isBefore(activeRange.end.add(const Duration(days: 1)));
  }

  // ========== STAFF DATA FETCHING ==========
  final FirebaseFirestore db = FirebaseFirestore.instance;
  List<StaffData> staffList = [];
  List<StaffData> filteredStaffList = [];
  bool isLoadingStaff = false;
  TextEditingController staffSearchController = TextEditingController();
  String? selectedJobRoleFilter;
  String? selectedLocationFilter;
  String? selectedStatusFilter;

  Future<void> fetchCustomerCareStaff() async {
    isLoadingStaff = true;
    notifyListeners();

    try {
      final snapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Customer Care")
          .get();

      staffList.clear();

      for (var doc in snapshot.docs) {
        final data = doc.data();

        // Decode image if available
        Uint8List? imageBytes;
        if (data["STAFF_IMAGE_BASE64"] != null &&
            data["STAFF_IMAGE_BASE64"].toString().isNotEmpty) {
          try {
            imageBytes = base64Decode(data["STAFF_IMAGE_BASE64"].toString());
          } catch (e) {
            print("Error decoding image for ${data["STAFF_NAME"]}: $e");
          }
        }

        // Determine support type based on job role or section
        String supportType = "Call";
        String section = data["SECTION"]?.toString() ?? "";
        if (section.toLowerCase().contains("whatsapp") &&
            section.toLowerCase().contains("telephone")) {
          supportType = "Call or Whatsapp";
        } else if (section.toLowerCase().contains("whatsapp")) {
          supportType = "Whatsapp";
        } else if (section.toLowerCase().contains("telephone") ||
            section.toLowerCase().contains("call")) {
          supportType = "Call";
        }

        String customerCareType = data["CUSTOMER_CARE_TYPE"]?.toString() ?? "";

        // Determine status
        String status = "Active";
        if (data["ACTIVE_CUSTOMER"]?.toString() == "NO") {
          status = "Resigned";
        } else if (data["VACATION_STATUS"]?.toString() == "On Vacation") {
          status = "On Vacation";
        } else if (data["VACATION_STATUS"]?.toString() == "Leave") {
          status = "Leave";
        }

        // Fetch ticket counts for this staff member
        final ticketCounts = await _fetchStaffTicketCounts(
          data["STAFF_ID"]?.toString() ?? doc.id,
          data["STAFF_NAME"]?.toString() ?? "",
        );

        staffList.add(StaffData(
          staffId: data["STAFF_ID"]?.toString() ?? doc.id,
          name: data["STAFF_NAME"]?.toString() ?? "",
          employeeId: data["STAFF_EMPLOYEE_ID"]?.toString() ?? "",
          username: data["STAFF_NAME"]?.toString() ?? "",
          password: data["STAFF_PASSWORD"]?.toString() ?? "",
          mobileNumber: data["STAFF_PHONE_NUMBER"]?.toString() ?? "",
          whatsappNumber: data["STAFF_WHATSAPP_NUMBER"]?.toString() ?? "",
          emiratesId: data["STAFF_EMIRATES_ID"]?.toString() ?? "",
          location: data["STAFF_REGION"]?.toString() ?? "",
          status: status,
          supportType: supportType,
          customerCareType: customerCareType,
          imageBytes: imageBytes,
          ticketHandled: ticketCounts['total'] ?? 0,
          resolved: ticketCounts['resolved'] ?? 0,
          pending: ticketCounts['pending'] ?? 0,
          hoursLogged: ticketCounts['hours'] ?? "0",
          docId: doc.id,
        ));
      }

      // Sort by name
      staffList.sort((a, b) => a.name.compareTo(b.name));
      filteredStaffList = List.from(staffList);

      isLoadingStaff = false;
      notifyListeners();
    } catch (e) {
      print("Error fetching customer care staff: $e");
      isLoadingStaff = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> _fetchStaffTicketCounts(
      String staffId, String staffName) async {
    try {
      // Query CUSTOMER_LOGS collection for tickets handled by this staff
      // Try both ADDED_BY_ID and ADDED_BY_NAME as fallback
      Query totalQuery = db
          .collection("CUSTOMER_LOGS")
          .where("ADDED_BY_ID", isEqualTo: staffId);

      Query resolvedQuery = db
          .collection("CUSTOMER_LOGS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED");

      Query pendingQuery = db
          .collection("CUSTOMER_LOGS")
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("CALL_TYPE_STATUS", isEqualTo: "PENDING");

      final results = await Future.wait([
        totalQuery.count().get(),
        resolvedQuery.count().get(),
        pendingQuery.count().get(),
      ]);

      int total = results[0].count ?? 0;
      int resolved = results[1].count ?? 0;
      int pending = results[2].count ?? 0;

      // If no results found by ID, try by name
      if (total == 0 && staffName.isNotEmpty) {
        try {
          final nameTotalQuery = db
              .collection("CUSTOMER_LOGS")
              .where("ADDED_BY_NAME", isEqualTo: staffName);

          final nameResolvedQuery = db
              .collection("CUSTOMER_LOGS")
              .where("ADDED_BY_NAME", isEqualTo: staffName)
              .where("CALL_TYPE_STATUS", isEqualTo: "COMPLETED");

          final namePendingQuery = db
              .collection("CUSTOMER_LOGS")
              .where("ADDED_BY_NAME", isEqualTo: staffName)
              .where("CALL_TYPE_STATUS", isEqualTo: "PENDING");

          final nameResults = await Future.wait([
            nameTotalQuery.count().get(),
            nameResolvedQuery.count().get(),
            namePendingQuery.count().get(),
          ]);

          total = nameResults[0].count ?? 0;
          resolved = nameResults[1].count ?? 0;
          pending = nameResults[2].count ?? 0;
        } catch (e) {
          print("Error fetching by name for staff $staffName: $e");
        }
      }

      // Calculate hours logged (simplified - you may need to adjust based on your data structure)
      // This is a placeholder - adjust based on your actual hours tracking
      String hoursLogged = "0";

      return {
        'total': total,
        'resolved': resolved,
        'pending': pending,
        'hours': hoursLogged,
      };
    } catch (e) {
      print("Error fetching ticket counts for staff $staffId: $e");
      return {'total': 0, 'resolved': 0, 'pending': 0, 'hours': "0"};
    }
  }

  void filterStaffList() {
    filteredStaffList = staffList.where((staff) {
      // Search filter
      if (staffSearchController.text.isNotEmpty) {
        final searchLower = staffSearchController.text.toLowerCase();
        if (!staff.name.toLowerCase().contains(searchLower) &&
            !staff.employeeId.toLowerCase().contains(searchLower) &&
            !staff.staffId.toLowerCase().contains(searchLower)) {
          return false;
        }
      }

      // Job role filter
      if (selectedJobRoleFilter != null &&
          selectedJobRoleFilter != "Customer Care Type") {
        final currentType = staff.customerCareType.toLowerCase();
        if (selectedJobRoleFilter == "Telephone" && currentType != "telephone") {
          return false;
        }
        if ((selectedJobRoleFilter == "Wati" || selectedJobRoleFilter == "Watti") && currentType != "wati") {
          return false;
        }
        if (selectedJobRoleFilter == "Both" && currentType != "both") {
          return false;
        }
      }

      // Location filter
      if (selectedLocationFilter != null &&
          selectedLocationFilter != "Location") {
        if (staff.location != selectedLocationFilter) {
          return false;
        }
      }

      // Status filter
      if (selectedStatusFilter != null && selectedStatusFilter != "Status") {
        if (staff.status != selectedStatusFilter) {
          return false;
        }
      }

      return true;
    }).toList();

    notifyListeners();
  }

  void updateJobRoleFilter(String? value) {
    selectedJobRoleFilter = value;
    filterStaffList();
  }

  void updateLocationFilter(String? value) {
    selectedLocationFilter = value;
    filterStaffList();
  }

  void updateStatusFilter(String? value) {
    selectedStatusFilter = value;
    filterStaffList();
  }

  void clearStaffFilters() {
    staffSearchController.clear();
    selectedJobRoleFilter = null;
    selectedLocationFilter = null;
    selectedStatusFilter = null;
    filteredStaffList = List.from(staffList);
    notifyListeners();
  }

  List<String> get uniqueLocations {
    Set<String> locations = {'Location'};
    for (var staff in staffList) {
      if (staff.location.isNotEmpty) {
        locations.add(staff.location);
      }
    }
    return locations.toList()..sort();
  }
}
