import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../modalClass/customerSearch.dart';

class HomeScreenProviderForCC with ChangeNotifier {
  String selectedStatus = 'Active'; // Initial selected value

  List<String> statusItems = ['Active', 'Inactive', 'Pending'];

  void updateSelectedStatus(String newStatus) {
    selectedStatus = newStatus;
    notifyListeners();
  }

  List<String> options; // List of options for the dropdown
  String selectedValue;

  HomeScreenProviderForCC({
    List<String>? options,
    String? initialValue,
  })  : options =
            options ?? ['Option 1', 'Option 2', 'Option 3'], // Default options
        selectedValue = initialValue ?? 'Option 1'; // Default initia

  // Method to update the selected value
  void updateSelectedValue(String value) {
    selectedValue = value;
    notifyListeners(); // Notify listeners about the change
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

  static const int itemsPerPage = 5;
  int _currentPage = 1;
  int _totalItems = 0;

  int get currentPage => _currentPage;
  int get totalPages => (_totalItems / itemsPerPage).ceil();
  int get startIndex => (_currentPage - 1) * itemsPerPage;
  int get endIndex => startIndex + itemsPerPage;

  void setTotalItems(int total) {
    _totalItems = total;
    notifyListeners();
  }

  void nextPage() {
    if (_currentPage < totalPages) {
      _currentPage++;
      notifyListeners();
    }
  }

  void previousPage() {
    if (_currentPage > 1) {
      _currentPage--;
      notifyListeners();
    }
  }

  void resetPagination() {
    _currentPage = 1;
    notifyListeners();
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;
  String agentName = "";
  String agentPhone = "";
  String agentId = "";
  Future<void> fetchProfileDetails() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchProfileDetails',
    );
    try {
      final pref = await SharedPreferences.getInstance();
      agentId =
          pref.getString("id") ?? "Unknown"; // ✅ assigning to class variable
      agentName = pref.getString("user_name") ?? "Unknown";
      agentPhone = pref.getString("phone") ?? "Unknown";

      final docSnapshot =
          await db.collection("STAFF_DETAILS").doc(agentId).get();
      session.trackRead('STAFF_DETAILS', 'get', 1);

      if (docSnapshot.exists) {
        Map<String, dynamic> profileData =
            docSnapshot.data() as Map<String, dynamic>;
        String userName = (profileData["STAFF_USER_NAME"] ?? "").toString().trim();
        String firstName = (profileData["FIRST_NAME"] ?? "").toString().trim();
        if (userName.isNotEmpty) {
          agentName = userName;
        } else if (firstName.isNotEmpty) {
          agentName = firstName;
        }
        notifyListeners();
      } else {
        print("No staff details found for ID: $agentId");
      }
    } catch (e) {
      print("Error fetching profile details: $e");
    } finally {
      session.end();
    }
  }
}
