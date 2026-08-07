// main_provider.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Services/firestore_logger.dart';

class PaginationProviderTest with ChangeNotifier {
  List<ServiceRequest> pendingTasks = [];
  List<ServiceRequest> filteredTasks = [];
  String selectedPTCategory = "TICKET";
  int currentPage = 1;
  int totalPages = 1;
  final int itemsPerPage = 10;

  // Filter variables
  DateTime cusFromDate = DateTime.now();
  DateTime cusToDate = DateTime.now();
  DateTime cusWeek = DateTime.now();
  DateTime cusMonth = DateTime.now();
  String searchQuery = '';
  ValueNotifier<String?> selectedRegionNotifier = ValueNotifier(null);
  ValueNotifier<String?> selectedRouteNotifier = ValueNotifier(null);

  final FirebaseFirestore db = FirebaseFirestore.instance;

  String get formattedCusFromDate =>
      "${cusFromDate.day}/${cusFromDate.month}/${cusFromDate.year}";
  String get formattedCusToDate =>
      "${cusToDate.day}/${cusToDate.month}/${cusToDate.year}";
  String get formattedCusWeek =>
      "${cusWeek.day}/${cusWeek.month}/${cusWeek.year}";
  String get formattedCusMonth =>
      "${cusMonth.day}/${cusMonth.month}/${cusMonth.year}";

  Future<void> fetchPendingTasks() async {
      final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPendingTasks',
    );
    try {
      Query query = db.collection('CUSTOMER_CARE_PENDING_TASKS')
          .orderBy('CREATED_AT', descending: true);
      print(selectedPTCategory+"asdasdasd");

        query = query.where('CALL_TYPE', isEqualTo: selectedPTCategory);

      final snapshot = await query.get();
      session.trackRead('CUSTOMER_CARE_PENDING_TASKS', 'get', snapshot.docs.length);
      pendingTasks = snapshot.docs
          .map((doc) => ServiceRequest.fromJson(doc.data() as Map<String, dynamic>, doc.id))
          .toList();

      applyFilters();
    } catch (e) {
      print('Error fetching pending tasks: $e');
    }
    finally{
      session.end();
    }
  }

  void applyFilters() {
    filteredTasks = pendingTasks.where((task) {
      DateTime taskDate = DateTime.parse(task.date);
      bool dateMatch = taskDate.isAfter(cusFromDate.subtract(Duration(days: 1))) &&
          taskDate.isBefore(cusToDate.add(Duration(days: 1)));
      bool searchMatch = searchQuery.isEmpty ||
          task.customerName.toLowerCase().contains(searchQuery.toLowerCase()) ||
          task.customerId.toLowerCase().contains(searchQuery.toLowerCase());
      bool regionMatch = selectedRegionNotifier.value == null ||
          task.customerRegion == selectedRegionNotifier.value;
      bool routeMatch = selectedRouteNotifier.value == null ||
          task.customerRoute == selectedRouteNotifier.value;

      return dateMatch && searchMatch && regionMatch && routeMatch;
    }).toList();

    totalPages = (filteredTasks.length / itemsPerPage).ceil();
    if (currentPage > totalPages) currentPage = totalPages > 0 ? totalPages : 1;
    notifyListeners();
  }

  List<ServiceRequest> get paginatedTasks {
    final startIndex = (currentPage - 1) * itemsPerPage;
    final endIndex = startIndex + itemsPerPage;
    return filteredTasks
        .skip(startIndex)
        .take(itemsPerPage)
        .toList();
  }

  void setSearchQuery(String query) {
    searchQuery = query;
    currentPage = 1;
    applyFilters();
  }

  void setSelectedCategory(String category) {
    selectedPTCategory = category;
    currentPage = 1;
    fetchPendingTasks();
  }

  void nextPage() {
    if (currentPage < totalPages) {
      currentPage++;
      notifyListeners();
    }
  }

  void previousPage() {
    if (currentPage > 1) {
      currentPage--;
      notifyListeners();
    }
  }

  void goToPage(int page) {
    if (page >= 1 && page <= totalPages) {
      currentPage = page;
      notifyListeners();
    }
  }

  void rePlayCus() {
    currentPage = 1;
    cusFromDate = DateTime.now();
    cusToDate = DateTime.now();
    cusWeek = DateTime.now();
    cusMonth = DateTime.now();
    searchQuery = '';
    selectedRegionNotifier.value = null;
    selectedRouteNotifier.value = null;
    applyFilters();
  }

  void selectCusFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: cusFromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != cusFromDate) {
      cusFromDate = picked;
      currentPage = 1;
      applyFilters();
    }
  }

  void selectCusToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: cusToDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != cusToDate) {
      cusToDate = picked;
      currentPage = 1;
      applyFilters();
    }
  }

  void selectCusWeekDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: cusWeek,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != cusWeek) {
      cusWeek = picked;
      currentPage = 1;
      applyFilters();
    }
  }

  void selectCusMonthDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: cusMonth,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != cusMonth) {
      cusMonth = picked;
      currentPage = 1;
      applyFilters();
    }
  }

  void setRegion(String? region) {
    selectedRegionNotifier.value = region;
    currentPage = 1;
    applyFilters();
  }

  void setRoute(String? route) {
    selectedRouteNotifier.value = route;
    currentPage = 1;
    applyFilters();
  }
}

  // service_request.dart
  class ServiceRequest {
    final String id;
    final String customerId;
    final String customerName;
    final String customerPhone;
    final String customerRegion;
    final String customerRoute;
    final String date;
    final String time;
    final String forwardedById;
    final String forwardedByName;
    final String issue;
    final String role;
    final String complaintBrief;
    final String customerMessage;
    final DateTime createdAt;
    final String callType;
    final String roomNumber;
    final String floorNumber;
    final String buildingName;

    ServiceRequest({
      required this.id,
      required this.customerId,
      required this.customerName,
      required this.customerPhone,
      required this.customerRegion,
      required this.customerRoute,
      required this.date,
      required this.time,
      required this.forwardedById,
      required this.forwardedByName,
      required this.issue,
      required this.role,
      required this.complaintBrief,
      required this.customerMessage,
      required this.createdAt,
      required this.callType,
      required this.roomNumber,
      required this.floorNumber,
      required this.buildingName,
    });

    factory ServiceRequest.fromJson(Map<String, dynamic> json, String id) {
      return ServiceRequest(
        id: id,
        customerId: json['CUSTOMER_ID'],
        customerName: json['CUSTOMER_NAME'],
        customerPhone: json['CUSTOMER_PHONE_NUMBER'],
        customerRegion: json['CUSTOMER_REGION'],
        customerRoute: json['CUSTOMER_ROUTE'],
        date: json['DATE'],
        time: json['TIME'],
        forwardedById: json['FORWARDED_BY_ID'],
        forwardedByName: json['FORWARDED_BY_NAME'],
        issue: json['ISSUE'],
        role: json['ROLE'],
        complaintBrief: json['COMPLAINT_BRIEF'],
        customerMessage: json['CUSTOMER_MESSAGE'],
        createdAt: (json['CREATED_AT'] as Timestamp).toDate(),
        callType: json['CALL_TYPE'],
        buildingName: json['CUSTOMER_BUILDING_NAME'],
        floorNumber: json['CUSTOMER_FLOOR_NO'],
        roomNumber: json['CUSTOMER_ROOM_NUMBER'],
      );
    }
  }

