import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Admin(web)/models/adminModels.dart';

class DBProviderForStoreManager with ChangeNotifier {
  DBProviderForStoreManager() {
    getAllStoreOperators();
    loadStoreOperators();
  }
  final FirebaseFirestore db = FirebaseFirestore.instance;

  List<StaffDetailsClass> _storeOperators = [];
  List<StaffDetailsClass> get storeOperators => _storeOperators;

  // Add filtered list
  List<StaffDetailsClass> _filteredOperators = [];
  List<StaffDetailsClass> get filteredOperators => _filteredOperators;

  bool isLoading = false;
  TextEditingController searchController = TextEditingController();

  Future<void> loadStoreOperators() async {
    try {
      isLoading = true;
      notifyListeners();

      final querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Store Operator')
          .get();

      _storeOperators = querySnapshot.docs.map((doc) {
        final data = doc.data();
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy').format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy').format((data['VACATION_TO'] as Timestamp).toDate());
        }
// In SalesManagerMainProvider
        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
        return StaffDetailsClass(
            data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
            data['SECTION'] ??'',
            data['TRANSFER_TO_ROUTE_ID'] ??'',
            data['STAFF_JOB_ROLE'] ?? '',
            doc.id,
            data['STAFF_REGION'] ?? '',
            data['STAFF_REGION_ID'] ?? '',
            data['STAFF_EMPLOYEE_ID'] ?? '',
            data['STAFF_EMIRATES_ID'] ?? '',
            data['STAFF_NAME'] ?? '',
            data['STAFF_IMAGE'] ?? '',
            data['STAFF_PHONE_NUMBER']?.toString() ?? '',
            data['STAFF_WHATSAPP_NUMBER']?.toString() ?? '',
            data['STAFF_LATITUDE']?.toString() ?? '',
            data['STAFF_LONGITUDE']?.toString() ?? '',
            List<String>.from(data['STAFF_ROUTE'] ?? []),
            List<String>.from(data['STAFF_ROUTE_ID'] ?? []),
            data['ACTIVE_CUSTOMER']?.toString() ?? '0',
            data['VACATION_STATUS'] ?? '',
            addedDate, vacationFrom,
            vacationTo,
            isDeactivated: data['IS_DEACTIVATED'] ?? false,
          data['CREDIT_LIMIT'] ?? 0,
        );

      }).toList();

      // Initialize filtered list with all operators
      _filteredOperators = List.from(_storeOperators);
    } catch (e) {
      print('Error loading store operators: $e');
      _storeOperators = [];
      _filteredOperators = [];
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getAllStoreOperators() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffRegionId = prefs.getString('staffRegionId');
      isLoading = true;
      notifyListeners();

      final querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Store Operator')
          .where('STAFF_REGION_ID', isEqualTo: staffRegionId)
          .get();

      _storeOperators = querySnapshot.docs.map((doc) {
        final data = doc.data();
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy').format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy').format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy').format((data['VACATION_TO'] as Timestamp).toDate());
        }

// In SalesManagerMainProvider
        final DateFormat dateFormatter = DateFormat('dd-MM-yyyy');
        return StaffDetailsClass(
            data['TRANSFER_TO_ROUTE_NUMBER'] ??'',
            data['SECTION'] ??'',
            data['TRANSFER_TO_ROUTE_ID'] ??'',
            data['STAFF_JOB_ROLE'] ?? '',
            doc.id,
            data['STAFF_REGION'] ?? '',
            data['STAFF_REGION_ID'] ?? '',
            data['STAFF_EMPLOYEE_ID'] ?? '',
            data['STAFF_EMIRATES_ID'] ?? '',
            data['STAFF_NAME'] ?? '',
            data['STAFF_IMAGE'] ?? '',
            data['STAFF_PHONE_NUMBER']?.toString() ?? '',
            data['STAFF_WHATSAPP_NUMBER']?.toString() ?? '',
            data['STAFF_LATITUDE']?.toString() ?? '',
            data['STAFF_LONGITUDE']?.toString() ?? '',
            List<String>.from(data['STAFF_ROUTE'] ?? []),
            List<String>.from(data['STAFF_ROUTE_ID'] ?? []),
            data['ACTIVE_CUSTOMER']?.toString() ?? '',
            data['VACATION_STATUS'] ?? '',
            addedDate, vacationFrom,
            vacationTo,
            isDeactivated: data['IS_DEACTIVATED'] ?? false,
          data['CREDIT_LIMIT'] ?? 0,
        );
      }).toList();
    } catch (e) {
      print('Error getting store operators: $e');
      _storeOperators = [];
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void searchStoreOperators(String query) {
    if (query.isEmpty) {
      _filteredOperators = List.from(_storeOperators);
    } else {
      _filteredOperators = _storeOperators.where((operator) {
        return operator.staffName.toLowerCase().contains(query.toLowerCase()) ||
            operator.staffEmployeeId
                .toLowerCase()
                .contains(query.toLowerCase()) ||
            operator.staffEmiratesId
                .toLowerCase()
                .contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  void clearSearch() {
    searchController.clear();
    _filteredOperators = List.from(_storeOperators);
    notifyListeners();
  }


}
