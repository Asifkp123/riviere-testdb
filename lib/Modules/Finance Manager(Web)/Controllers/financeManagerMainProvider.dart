import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart' as http show get;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:provider/provider.dart';
import 'package:riviere/utils/api_urls.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../../Services/firestore_logger.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Branch Manager (web)/Providers/branch_manager_provider.dart';
import '../../Head Cashier/model/CorpurateCustomerListModel.dart';
import '../../Head Cashier/model/modelClass.dart';
import '../../Sales Executive/models/salesReportModelForSe.dart';
import '../../SalesManager/modalClass/staffModel.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/model/modelClass.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:universal_html/html.dart' as html;
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as excel;
import 'package:algolia_client_search/algolia_client_search.dart';

import 'finance_manager_controllers.dart';
import '../../Head Cashier/Services/head_cash_home_details_excel.dart';
import '../../Head Cashier/Services/cash_sheet/sale_by_cash_sheet_excel.dart';
import 'dashboardScreenController.dart';
// import 'dart:html' as html;
// import 'package:universal_html/html.dart' as html;

import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:io';

/// Auto-inserts slashes for DD/MM/YYYY date input format.
class SettlementDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Strip all slashes to get raw digits only
    String digits = newValue.text.replaceAll('/', '');

    // Limit to 8 digits (DDMMYYYY)
    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    // Build formatted string with auto slashes at positions 2 and 4
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) buffer.write('/');
      buffer.write(digits[i]);
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class FinanaceManagerMainProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<void> _enrichCustomerCodes(List<Map<String, dynamic>> list) async {
    final idsToFetch = <String>{};
    for (var item in list) {
      final code = (item['customer code'] ?? item['CUSTOMER_CODE'] ?? '')
          .toString()
          .trim();
      final id =
          (item['customer id'] ?? item['CUSTOMER_ID'] ?? '').toString().trim();
      if (id.isNotEmpty && (code.isEmpty || code == id || code == '-')) {
        idsToFetch.add(id);
      }
    }

    if (idsToFetch.isEmpty) return;

    final Map<String, String> resolved = {};
    final idList = idsToFetch.toList();

    // Direct document lookups using doc(id).get() in parallel chunks of 20
    for (var i = 0; i < idList.length; i += 20) {
      final chunk =
          idList.sublist(i, (i + 20 > idList.length) ? idList.length : i + 20);
      final results = await Future.wait(
        chunk.map((id) async {
          try {
            final doc = await db.collection("CUSTOMERS").doc(id).get();
            if (doc.exists && doc.data() != null) {
              final data = doc.data()!;
              final code = (data['CUSTOMER_CODE'] ??
                      data['CUSTOMER_NUMBER'] ??
                      data['CUST_CODE'] ??
                      data['customerCode'] ??
                      data['customer_code'] ??
                      '')
                  .toString()
                  .trim();
              if (code.isNotEmpty) {
                return MapEntry(id, code);
              }
            }
          } catch (e) {
            debugPrint("Error fetching customer doc $id: $e");
          }
          return null;
        }),
      );

      for (var entry in results) {
        if (entry != null) {
          resolved[entry.key] = entry.value;
        }
      }
    }

    // Fallback: For any IDs not found by doc id, query by CUSTOMER_ID field
    final remainingIds =
        idList.where((id) => !resolved.containsKey(id)).toList();
    if (remainingIds.isNotEmpty) {
      for (var i = 0; i < remainingIds.length; i += 10) {
        final chunk = remainingIds.sublist(
            i, (i + 10 > remainingIds.length) ? remainingIds.length : i + 10);
        try {
          final snap = await db
              .collection("CUSTOMERS")
              .where("CUSTOMER_ID", whereIn: chunk)
              .get();
          for (var doc in snap.docs) {
            final data = doc.data();
            final custId = (data['CUSTOMER_ID'] ?? doc.id).toString().trim();
            final code = (data['CUSTOMER_CODE'] ??
                    data['CUSTOMER_NUMBER'] ??
                    data['CUST_CODE'] ??
                    data['customerCode'] ??
                    data['customer_code'] ??
                    '')
                .toString()
                .trim();
            if (code.isNotEmpty) {
              resolved[custId] = code;
              resolved[doc.id] = code;
            }
          }
        } catch (e) {
          debugPrint("Error fetching by CUSTOMER_ID in CUSTOMERS: $e");
        }
      }
    }

    // Update list with resolved customer codes
    for (var item in list) {
      final id =
          (item['customer id'] ?? item['CUSTOMER_ID'] ?? '').toString().trim();
      if (resolved.containsKey(id) && resolved[id]!.isNotEmpty) {
        item['customer code'] = resolved[id]!;
        item['CUSTOMER_CODE'] = resolved[id]!;
      } else if (item['customer code'] == id ||
          (item['customer code'] ?? '').toString().trim().isEmpty) {
        item['customer code'] = '-';
        item['CUSTOMER_CODE'] = '-';
      }
    }
  }

  Future<void> _enrichCouponReportCustomerCodes(
      List<SalesReportModelForSe> list) async {
    final idsToFetch = <String>{};
    for (var item in list) {
      final code = item.customerCode.trim();
      final id = item.customerId.trim();
      if (id.isNotEmpty && (code.isEmpty || code == id || code == '-')) {
        idsToFetch.add(id);
      }
    }

    if (idsToFetch.isEmpty) return;

    final Map<String, String> resolved = {};
    final idList = idsToFetch.toList();

    for (var i = 0; i < idList.length; i += 20) {
      final chunk =
          idList.sublist(i, (i + 20 > idList.length) ? idList.length : i + 20);
      final results = await Future.wait(
        chunk.map((id) async {
          try {
            final doc = await db.collection("CUSTOMERS").doc(id).get();
            if (doc.exists && doc.data() != null) {
              final data = doc.data()!;
              final code = (data['CUSTOMER_CODE'] ??
                      data['CUSTOMER_NUMBER'] ??
                      data['CUST_CODE'] ??
                      data['customerCode'] ??
                      data['customer_code'] ??
                      '')
                  .toString()
                  .trim();
              if (code.isNotEmpty) {
                return MapEntry(id, code);
              }
            }
          } catch (e) {
            debugPrint("Error fetching customer doc $id: $e");
          }
          return null;
        }),
      );

      for (var entry in results) {
        if (entry != null) {
          resolved[entry.key] = entry.value;
        }
      }
    }

    final remainingIds =
        idList.where((id) => !resolved.containsKey(id)).toList();
    if (remainingIds.isNotEmpty) {
      for (var i = 0; i < remainingIds.length; i += 10) {
        final chunk = remainingIds.sublist(
            i, (i + 10 > remainingIds.length) ? remainingIds.length : i + 10);
        try {
          final snap = await db
              .collection("CUSTOMERS")
              .where("CUSTOMER_ID", whereIn: chunk)
              .get();
          for (var doc in snap.docs) {
            final data = doc.data();
            final custId = (data['CUSTOMER_ID'] ?? doc.id).toString().trim();
            final code = (data['CUSTOMER_CODE'] ??
                    data['CUSTOMER_NUMBER'] ??
                    data['CUST_CODE'] ??
                    data['customerCode'] ??
                    data['customer_code'] ??
                    '')
                .toString()
                .trim();
            if (code.isNotEmpty) {
              resolved[custId] = code;
              resolved[doc.id] = code;
            }
          }
        } catch (e) {
          debugPrint("Error fetching by CUSTOMER_ID in CUSTOMERS: $e");
        }
      }
    }

    for (var item in list) {
      final id = item.customerId.trim();
      if (resolved.containsKey(id) && resolved[id]!.isNotEmpty) {
        item.customerCode = resolved[id]!;
      } else if (item.customerCode == id || item.customerCode.isEmpty) {
        item.customerCode = '-';
      }
    }
  }

  TextEditingController searchController = TextEditingController();
  String searchQuery = '';

  FinanaceManagerMainProvider() {
    fetchRegions();
    searchController.addListener(() {
      searchQuery = searchController.text;
      filterHeadCashiers();
    });
  }

  /// lode Details............
  bool isLoading = false;
  String errorMessage = 'Error fetching Fm';
  loadCurrentUserHeadCashierData() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'loadCurrentUserHeadCashierData',
    );
    print("🔥 [FM Telemetry] loadCurrentUserHeadCashierData started");
    try {
      isLoading = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedRegionId = prefs.getString('staffRegionId');

      if (savedRegionId == null || savedRegionId.isEmpty) {
        isLoading = false;
        errorMessage = "Region ID missing";
        notifyListeners();
        session.end();
        return;
      }

      session.trackQuery('INITIAL_LOAD', 'regionId: $savedRegionId');
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
      await Future.wait([
        fetchAllSalesCountAndAmounts(firstDate, endDate),
        fetchAllRegionsTotalAmounts(firstDate, endDate: endDate),
      ]);
      await fetchSettlementsForRoute();
      await fetchCorporateCustomer();
      print(
          "✅ [FM Telemetry] loadCurrentUserHeadCashierData completed successfully");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] loadCurrentUserHeadCashierData error: $e");
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
      session.end();
      FirestoreLogger.I.forceFlush();
    }
  }

  /// fetch regions .....

  List<RegionModelForFc> regionsListForFM = [];
  bool isRegionsLoading = false;
  Future<void> fetchRegions() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRegions',
    );
    print("🔥 [FM Telemetry] fetchRegions started");
    try {
      isRegionsLoading = true;
      notifyListeners();
      session.trackQuery('REGIONS');

      QuerySnapshot snapshot = await db.collection('REGIONS').get();
      regionsListForFM = snapshot.docs
          .map((doc) =>
              RegionModelForFc.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
      print(
          "✅ [FM Telemetry] fetchRegions completed: ${regionsListForFM.length} regions fetched");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [FM Telemetry] Error fetching regions: $e');
    } finally {
      isRegionsLoading = false;
      notifyListeners();
      session.end();
    }
  }

  /// get total settled amounts region....

//   Future<double> getRegionTotalAmount(String regionName) async {
//     try {
//       DateTime day = DateTime.now();
//       DateTime firstDate = DateTime(day.year, day.month, day.day);
//       DateTime endDate = firstDate.add( Duration(hours: 23, seconds: 59, minutes: 59));
//       QuerySnapshot snapshot = await db
//           .collection('CASHIER_SETTLEMENT')
//           .where('REGION', isEqualTo: regionName)
//           .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
//           .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
//           .get();
//
//       double totalAmount = 0.0;
//       for (var doc in snapshot.docs) {
//         totalAmount += (doc.data() as Map<String, dynamic>)['TOTAL_SALES_AMOUNT'] ?? 0.0;
//       }
//       return totalAmount;
//     } catch (e) {
//       print('Error: $e');
//       return 0.0;
//     }
// }
  Future<double> getRegionTotalAmount(String regionName, DateTime selectedDate,
      {DateTime? endDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRegionTotalAmount',
    );
    print(
        "🔥 [FM Telemetry] getRegionTotalAmount started (regionName=$regionName)");
    try {
      if (selectedRegionName == regionName && (totalSalesAmount) > 0) {
        print(
            "⚡ [FM Telemetry] getRegionTotalAmount served from BigQuery totalSalesAmount ($regionName): $totalSalesAmount");
        return totalSalesAmount;
      }

      DateTime firstDate =
          DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
      DateTime lastDate = endDate != null
          ? DateTime(endDate.year, endDate.month, endDate.day)
          : firstDate;

      final startOfDay =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";

      final endOfDay =
          "${lastDate.year}-${lastDate.month.toString().padLeft(2, '0')}-${lastDate.day.toString().padLeft(2, '0')} 23:59:59";

      QuerySnapshot snapshot = await db
          .collection('BILLS')
          .where('REGION', isEqualTo: regionName)
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endOfDay)
          .get();

      double totalAmount = 0.0;
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data != null) {
          final val = data['SALES_AMOUNT_TOTAL_ONLY'];
          if (val is num) {
            totalAmount += val.toDouble();
          }
        }
      }
      print("✅ [FM Telemetry] getRegionTotalAmount completed: $totalAmount");
      return totalAmount;
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [FM Telemetry] Error in getRegionTotalAmount: $e');
      return 0.0;
    } finally {
      session.end();
    }
  }

  Map<String, double> regionTotalAmounts = {};
  bool isRegionAmountsLoading = false;

  Future<void> fetchAllRegionsTotalAmounts(
    DateTime startDate, {
    DateTime? endDate,
  }) async {
    isRegionAmountsLoading = true;
    notifyListeners();
    try {
      if (regionsListForFM.isEmpty) {
        await fetchRegions();
      }

      final futures = regionsListForFM.map((region) async {
        final amount = await getRegionTotalAmount(
          region.regionName,
          startDate,
          endDate: endDate,
        );
        return MapEntry(region.regionName, amount);
      });

      final results = await Future.wait(futures);
      regionTotalAmounts = Map.fromEntries(results);
    } catch (e) {
      print("❌ [FM Telemetry] Error in fetchAllRegionsTotalAmounts: $e");
    } finally {
      isRegionAmountsLoading = false;
      notifyListeners();
    }
  }

  /// fetch headCash .....

  List<CashierData> cashierDataList = [];
  bool isCashierDataLoading = false;
  String cashierDataErrorMessage = '';
  double totalCashAmount = 0.0;

  /// Total closed amount.....
  Future<void> fetchSettlementForCashier(
    String cashierId,
  ) async {
    try {
      totalCashAmount = 0.0;
      DateTime now = DateTime.now();
      DateTime firstDate = DateTime(now.year, now.month, now.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      final QuerySnapshot settlementDocs = await db
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: cashierId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      double totalCashForCashier = 0.0;
      List<Map<String, dynamic>> transactions = [];
      for (var doc in settlementDocs.docs) {
        Map<String, dynamic> settlementData =
            doc.data() as Map<String, dynamic>;
        double cashReceived = 0.0;
        if (settlementData['CASH_RECEIVED'] != null) {
          cashReceived = (settlementData['CASH_RECEIVED'] is int)
              ? (settlementData['CASH_RECEIVED'] as int).toDouble()
              : (settlementData['CASH_RECEIVED'] as double);
        }

        totalCashForCashier += cashReceived;

        transactions.add({
          'DOC_ID': settlementData['DOC_ID'] ?? '',
          'DATE': settlementData['DATE'] ?? '',
          'CASH_RECEIVED': cashReceived,
          'CASHIER': settlementData['CASHIER'] ?? '',
          'TOTAL_SALES_AMOUNT': settlementData['TOTAL_SALES_AMOUNT'] ?? 0.0,
        });
      }

      totalCashAmount += totalCashForCashier;
      CashierData cashier = CashierData(
        cashierId: cashierId,
        cashierName: "cashierName",
        cashierPhone: "cashierPhone",
        totalCashReceived: totalCashForCashier,
        transactions: transactions,
      );
      totalCashAmount = totalCashForCashier;

      cashierDataList.add(cashier);
      notifyListeners();
    } catch (e) {
      print("Error fetching settlement data for cashier $cashierId: $e");
    }
  }

  /// get staffs.........

  Future<void> getHeadCashiers(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getHeadCashiers',
    );
    print("🔥 [FM Telemetry] getHeadCashiers started (regionId=$regionId)");
    try {
      isHeadCashiersLoading = true;
      notifyListeners();

      headCashiersList.clear();
      filteredHeadCashiersList.clear();

      session.trackQuery(
          'STAFF_DETAILS', 'jobRole: Head Cashier, regionId: $regionId');
      Query query = db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Head Cashier");
      if (regionId != "All") {
        query = query.where('STAFF_REGION_ID', isEqualTo: regionId);
      }

      final QuerySnapshot staffSnapshot = await query.get();
      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        List<String> routes = [];
        List<String> routeIds = [];

        if (data["STAFF_ROUTE"] is List) {
          routes = List<String>.from(data["STAFF_ROUTE"]);
        } else if (data["STAFF_ROUTE"] != null) {
          routes = [data["STAFF_ROUTE"].toString()];
        }

        if (data["STAFF_ROUTE_ID"] is List) {
          routeIds = List<String>.from(data["STAFF_ROUTE_ID"]);
        } else if (data["STAFF_ROUTE_ID"] != null) {
          routeIds = [data["STAFF_ROUTE_ID"].toString()];
        }
        String addedDate = '';
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            addedDate = DateFormat('dd-MM-yyyy')
                .format((data['ADDED_TIME'] as Timestamp).toDate());
          } else if (data['ADDED_TIME'] is String) {
            addedDate = data['ADDED_TIME'];
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null &&
            data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy')
              .format((data['VACATION_TO'] as Timestamp).toDate());
        }

        StaffDetailsClass staff = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data["STAFF_JOB_ROLE"]?.toString() ?? '',
          data["STAFF_ID"]?.toString() ?? '',
          data["STAFF_REGION"]?.toString() ?? '',
          data["STAFF_REGION_ID"]?.toString() ?? '',
          data["STAFF_EMPLOYEE_ID"]?.toString() ?? '',
          data["STAFF_EMIRATES_ID"]?.toString() ?? '',
          data["STAFF_NAME"]?.toString() ?? '',
          data["STAFF_IMAGE"]?.toString() ?? '',
          data["STAFF_PHONE_NUMBER"]?.toString() ?? '',
          data["STAFF_WHATSAPP_NUMBER"]?.toString() ?? '',
          data["STAFF_LATITUDE"]?.toString() ?? '',
          data["STAFF_LONGITUDE"]?.toString() ?? '',
          routes,
          routeIds,
          data["ACTIVE_CUSTOMER"]?.toString() ?? '',
          data['VACATION_STATUS'] ?? '',
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data["ACTIVE_CUSTOMER"]?.toString() == "NO",
          data['CREDIT_LIMIT'] ?? 0,
        );

        headCashiersList.add(staff);
      }

      filteredHeadCashiersList = List.from(headCashiersList);

      isHeadCashiersLoading = false;
      print(
          "✅ [FM Telemetry] getHeadCashiers completed: ${headCashiersList.length} Head Cashiers");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      isHeadCashiersLoading = false;
      print('❌ [FM Telemetry] Error fetching head cashiers: $e');
      notifyListeners();
    } finally {
      session.end();
    }
  }

  List<StaffDetailsClass> headCashiersList = [];
  List<StaffDetailsClass> filteredHeadCashiersList = [];
  bool isHeadCashiersLoading = false;

  /// Search head cash Function ....
  void filterHeadCashiers() {
    List<StaffDetailsClass> tempList = List.from(headCashiersList);

    if (searchQuery.isNotEmpty) {
      tempList = tempList.where((staff) {
        return staff.staffName
                .toLowerCase()
                .contains(searchQuery.toLowerCase()) ||
            staff.staffId.toLowerCase().contains(searchQuery.toLowerCase()) ||
            staff.staffEmployeeId
                .toLowerCase()
                .contains(searchQuery.toLowerCase()) ||
            staff.staffPhoneNumber
                .toLowerCase()
                .contains(searchQuery.toLowerCase());
      }).toList();
    }
    if (isVacationFilterActive) {
      tempList = tempList.where((staff) {
        return staff.vacationCustomer == "On Vacation" ||
            staff.vacationCustomer == "On Vacation" ||
            staff.vacationCustomer.isNotEmpty;
      }).toList();
    }

    filteredHeadCashiersList = tempList;
    notifyListeners();
  }

  void clearSearch() {
    searchController.clear();
    searchQuery = '';
    filterHeadCashiers();
  }

  /// on vacation filtter .......

  bool isVacationFilterActive = false;
  void toggleVacationFilter() {
    isVacationFilterActive = !isVacationFilterActive;
    filterHeadCashiers();
  }

  void onIndexChanged(int newIndex) {
    if (newIndex != 1 && searchQuery.isNotEmpty) {
      clearSearch();
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  /// Fetch Dashboard counts ............

  bool _loadingDetails = false;
  bool get loadingDetails => _loadingDetails;
  String _errorMessage = '';
  String get errorMessageForD => _errorMessage;
  double? salesByCash = 0.0;
  int? salesByCashCount = 0;
  double? salesByCard = 0.0;
  int? salesByCardCount = 0;
  double? salesByCredit = 0.0;
  int? salesByCreditCount = 0;
  double? salesByOfflineCoupon = 0.0;
  int? salesByOfflineCouponCount = 0;
  double? salesByOnlineCoupon = 0.0;
  double? totalSaleAmount = 0.0;
  int? salesByOnlineCouponCount = 0;
  double? penalty = 0.0;
  int? penaltyCount = 0;
  double? companyAdjustment = 0.0;
  int? companyAdjustmentCount = 0;
  double? corporateCustomerAmount = 0.0;
  int? corporateCustomerCount = 0;
  double? maintenanceChargeAmount = 0.0;
  int? maintenanceChargeCount = 0;
  double? couponBookSaleAmount = 0.0;
  int? couponBookSaleCount = 0;
  double? cashReceived = 0.0;
  double? pendingAmount = 0.0;
  String? cashier = "";
  String? cashierPhone = "";
  String? date = "";

  String? selectedRegionId;
  String? selectedRegionName;

  Future<void> setSelectedRegion(String regionId, String regionName) async {
    selectedRegionId = regionId;
    selectedRegionName = regionName;
    selectedCityRegion = regionId;
    selectedRoute = null;
    routeController.clear();
    clearSelectedStaff();
    if (selectedJobRoll != null &&
        selectedJobRoll!.isNotEmpty &&
        selectedJobRoll != 'Staff Type' &&
        selectedJobRoll != 'Select Staff Type' &&
        selectedJobRoll != 'All') {
      await fetchStaffList(
        region: regionName,
        staffJobRole: selectedJobRoll,
      );
    } else {
      staffListByRole = [];
    }
    notifyListeners();
  }

  void setSelectedSettlementRegion(String regionId, String regionName) {
    selectedRegionId = regionId;
    selectedRegionName = regionName;
    notifyListeners();
  }

  String _selectedTabRegion = "All";

  String get selectedTabRegion => _selectedTabRegion;

  void setSelectedTabRegion(String regionName) {
    _selectedTabRegion = regionName;
    notifyListeners();
  }

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  void resetRegionToAll() {
    selectedRegionId = "All";
    selectedRegionName = "All";
    clearSelectedStaff();
    if (selectedJobRoll != null &&
        selectedJobRoll!.isNotEmpty &&
        selectedJobRoll != 'Staff Type' &&
        selectedJobRoll != 'Select Staff Type' &&
        selectedJobRoll != 'All') {
      fetchStaffList(region: "All", staffJobRole: selectedJobRoll);
    } else {
      staffListByRole = [];
    }
    notifyListeners();
  }

  Future<void> getAllRegionSettlementData(String regionId,
      {DateTime? pickedDate}) async {
    try {
      _loadingDetails = true;
      salesByCash = 0.0;
      salesByCashCount = 0;
      salesByCard = 0.0;
      salesByCardCount = 0;
      salesByCredit = 0.0;
      salesByCreditCount = 0;
      salesByOfflineCoupon = 0.0;
      salesByOfflineCouponCount = 0;
      salesByOnlineCoupon = 0.0;
      salesByOnlineCouponCount = 0;
      totalSaleAmount = 0.0;
      penalty = 0.0;
      penaltyCount = 0;
      companyAdjustment = 0.0;
      companyAdjustmentCount = 0;
      corporateCustomerAmount = 0.0;
      corporateCustomerCount = 0;
      maintenanceChargeAmount = 0.0;
      maintenanceChargeCount = 0;
      couponBookSaleAmount = 0.0;
      couponBookSaleCount = 0;
      cashReceived = 0.0;
      pendingAmount = 0.0;
      cashier = "";
      cashierPhone = "";
      date = "";
      notifyListeners();
      DateTime day = pickedDate ?? DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      // print("Staff ID: $staffId, Cashier ID: $cashierId, Search Type: $searchType");
      Query query = db
          .collection('CASHIER_SETTLEMENT')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      if (regionId != "All" && regionId.isNotEmpty) {
        query = query.where('REGION_ID', isEqualTo: regionId);
      }

      final snapshot = await query.get();

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        salesByCash = (salesByCash ?? 0.0) +
            ((data['SALES_BY_CASH'] as num?)?.toDouble() ?? 0.0);
        salesByCashCount = (salesByCashCount ?? 0) +
            ((data['SALES_BY_CASH_COUNT'] as num?)?.toInt() ?? 0);
        salesByCard = (salesByCard ?? 0.0) +
            ((data['SALES_BY_CARD'] as num?)?.toDouble() ?? 0.0);
        salesByCardCount = (salesByCardCount ?? 0) +
            ((data['SALES_BY_CARD_COUNT'] as num?)?.toInt() ?? 0);
        salesByCredit = (salesByCredit ?? 0.0) +
            ((data['SALES_BY_CREDIT'] as num?)?.toDouble() ?? 0.0);
        salesByCreditCount = (salesByCreditCount ?? 0) +
            ((data['SALES_BY_CREDIT_COUNT'] as num?)?.toInt() ?? 0);
        salesByOfflineCoupon = (salesByOfflineCoupon ?? 0.0) +
            ((data['SALES_BY_OFFLINE_COUPON'] as num?)?.toDouble() ?? 0.0);
        salesByOfflineCouponCount = (salesByOfflineCouponCount ?? 0) +
            ((data['SALES_BY_OFFLINE_COUPON_COUNT'] as num?)?.toInt() ?? 0);
        salesByOnlineCoupon = (salesByOnlineCoupon ?? 0.0) +
            ((data['SALES_BY_ONLINE_COUPON'] as num?)?.toDouble() ?? 0.0);
        salesByOnlineCouponCount = (salesByOnlineCouponCount ?? 0) +
            ((data['SALES_BY_ONLINE_COUPON_COUNT'] as num?)?.toInt() ?? 0);
        totalSaleAmount = (totalSaleAmount ?? 0.0) +
            ((data['SALES_AMOUNT_TOTAL_ONLY'] as num?)?.toDouble() ?? 0.0);
        penalty =
            (penalty ?? 0.0) + ((data['PENALTY'] as num?)?.toDouble() ?? 0.0);
        penaltyCount = (penaltyCount ?? 0) +
            ((data['PENALTY_COUNT'] as num?)?.toInt() ?? 0);
        companyAdjustment = (companyAdjustment ?? 0.0) +
            ((data['COMPANY_ADJUSTMENT'] as num?)?.toDouble() ?? 0.0);
        companyAdjustmentCount = (companyAdjustmentCount ?? 0) +
            ((data['COMPANY_ADJUSTMENT_COUNT'] as num?)?.toInt() ?? 0);
        corporateCustomerAmount = (corporateCustomerAmount ?? 0.0) +
            ((data['CORPORATE_CUSTOMER_AMOUNT'] as num?)?.toDouble() ?? 0.0);
        corporateCustomerCount = (corporateCustomerCount ?? 0) +
            ((data['CORPORATE_CUSTOMER_COUNT'] as num?)?.toInt() ?? 0);
        maintenanceChargeAmount = (maintenanceChargeAmount ?? 0.0) +
            ((data['MAINTENANCE_CHARGE_AMOUNT'] as num?)?.toDouble() ?? 0.0);
        maintenanceChargeCount = (maintenanceChargeCount ?? 0) +
            ((data['MAINTENANCE_CHARGE_COUNT'] as num?)?.toInt() ?? 0);
        couponBookSaleAmount = (couponBookSaleAmount ?? 0.0) +
            ((data['COUPON_BOOK_SALE_AMOUNT'] as num?)?.toDouble() ?? 0.0);
        couponBookSaleCount = (couponBookSaleCount ?? 0) +
            ((data['COUPON_BOOK_SALE_COUNT'] as num?)?.toInt() ?? 0);
        cashReceived = (cashReceived ?? 0.0) +
            ((data['CASH_RECEIVED'] as num?)?.toDouble() ?? 0.0);
        pendingAmount = (pendingAmount ?? 0.0) +
            ((data['PENDING_AMOUNT'] as num?)?.toDouble() ?? 0.0);

        if (cashier?.isEmpty ?? true) {
          cashier = data['CASHIER']?.toString() ?? "";
          cashierPhone = data['CASHIER_PHONE']?.toString() ?? "";
          date = data['DATE']?.toString() ?? "";
        }
      }

      // Print all variables after fetching data
      // print("=============== CASHIER SETTLEMENT DATA ===============");
      // print("salesByCash: $salesByCash");
      // print("salesByCashCount: $salesByCashCount");
      // print("salesByCard: $salesByCard");
      // print("salesByCardCount: $salesByCardCount");
      // print("salesByCredit: $salesByCredit");
      // print("salesByCreditCount: $salesByCreditCount");
      // print("salesByOfflineCoupon: $salesByOfflineCoupon");
      // print("salesByOfflineCouponCount: $salesByOfflineCouponCount");
      // print("salesByOnlineCoupon: $salesByOnlineCoupon");
      // print("salesByOnlineCouponCount: $salesByOnlineCouponCount");
      // print("penalty: $penalty");
      // print("penaltyCount: $penaltyCount");
      // print("companyAdjustment: $companyAdjustment");
      // print("companyAdjustmentCount: $companyAdjustmentCount");
      // print("corporateCustomerAmount: $corporateCustomerAmount");
      // print("corporateCustomerCount: $corporateCustomerCount");
      // print("maintenanceChargeAmount: $maintenanceChargeAmount");
      // print("maintenanceChargeCount: $maintenanceChargeCount");
      // print("couponBookSaleAmount: $couponBookSaleAmount");
      // print("couponBookSaleCount: $couponBookSaleCount");
      // print("cashReceived: $cashReceived");
      // print("pendingAmount: $pendingAmount");
      // print("totalSalseAmount: $totalSaleAmount");
      // print("cashier: $cashier");
      // print("cashierPhone: $cashierPhone");
      // print("date: $date");
      // print("===================================================");
      _loadingDetails = false;
      notifyListeners();
    } catch (e) {
      _loadingDetails = false;
      _errorMessage = e.toString();

      // Print error
      print("Error fetching cashier settlement data: $e");
      notifyListeners();
    }
  }

  /// for head chash..............

  bool _loadingDetailsForHeadCash = false;
  bool get loadingDetailsForHeadCash => _loadingDetailsForHeadCash;
  String _errorMessageForHeadCash = '';
  String get errorMessageForDForHeadCash => _errorMessageForHeadCash;
  double? salesByCashForHeadCash = 0.0;
  int? salesByCashCountForHeadCash = 0;
  double? salesByCardForHeadCash = 0.0;
  int? salesByCardCountForHeadCash = 0;
  double? salesByCreditForHeadCash = 0.0;
  int? salesByCreditCountForHeadCash = 0;
  double? salesByOfflineCouponForHeadCash = 0.0;
  int? salesByOfflineCouponCountForHeadCash = 0;
  double? salesByOnlineCouponForHeadCash = 0.0;
  double? totalSaleAmountForHeadCash = 0.0;
  int? salesByOnlineCouponCountForHeadCash = 0;
  double? penaltyForHeadCash = 0.0;
  int? penaltyCountForHeadCash = 0;
  double? companyAdjustmentForHeadCash = 0.0;
  int? companyAdjustmentCountForHeadCash = 0;
  double? corporateCustomerAmountForHeadCash = 0.0;
  int? corporateCustomerCountForHeadCash = 0;
  double? maintenanceChargeAmountForHeadCash = 0.0;
  int? maintenanceChargeCountForHeadCash = 0;
  double? couponBookSaleAmountForHeadCash = 0.0;
  int? couponBookSaleCountForHeadCash = 0;
  double? cashReceivedForHeadCash = 0.0;
  double? pendingAmountForHeadCash = 0.0;
  String? cashierForHeadCash = "";
  String? cashierPhoneForHeadCash = "";
  String? dateForHeadCash = "";

  Future<void> getSettlementDataForHeadCash(String regionId,
      {DateTime? pickedDate, String? staffName}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSettlementDataForHeadCash',
    );
    print(
        "🔥 [FM Telemetry] getSettlementDataForHeadCash started (regionId=$regionId, staffName=$staffName)");
    try {
      _loadingDetailsForHeadCash = true;
      salesByCashForHeadCash = 0.0;
      salesByCashCountForHeadCash = 0;
      salesByCardForHeadCash = 0.0;
      salesByCardCountForHeadCash = 0;
      salesByCreditForHeadCash = 0.0;
      salesByCreditCountForHeadCash = 0;
      salesByOfflineCouponForHeadCash = 0.0;
      salesByOfflineCouponCountForHeadCash = 0;
      salesByOnlineCouponForHeadCash = 0.0;
      salesByOnlineCouponCountForHeadCash = 0;
      totalSaleAmountForHeadCash = 0.0;
      penaltyForHeadCash = 0.0;
      penaltyCountForHeadCash = 0;
      companyAdjustmentForHeadCash = 0.0;
      companyAdjustmentCountForHeadCash = 0;
      corporateCustomerAmountForHeadCash = 0.0;
      corporateCustomerCountForHeadCash = 0;
      maintenanceChargeAmountForHeadCash = 0.0;
      maintenanceChargeCountForHeadCash = 0;
      couponBookSaleAmountForHeadCash = 0.0;
      couponBookSaleCountForHeadCash = 0;
      cashReceivedForHeadCash = 0.0;
      pendingAmountForHeadCash = 0.0;
      cashierForHeadCash = "";
      cashierPhoneForHeadCash = "";
      dateForHeadCash = "";
      notifyListeners();

      DateTime day = pickedDate ?? DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      session.trackQuery('CASHIER_SETTLEMENT', 'regionId: $regionId');
      Query query = db
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);

      if (staffName != null && staffName.isNotEmpty) {
        query = query.where('STAFF_NAME', isEqualTo: staffName);
      }

      final snapshot = await query.get();

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        salesByCashForHeadCash = (salesByCashForHeadCash ?? 0.0) +
            ((data['SALES_BY_CASH'] as num?)?.toDouble() ?? 0.0);
        salesByCashCountForHeadCash = (salesByCashCountForHeadCash ?? 0) +
            ((data['SALES_BY_CASH_COUNT'] as num?)?.toInt() ?? 0);
        salesByCardForHeadCash = (salesByCardForHeadCash ?? 0.0) +
            ((data['SALES_BY_CARD'] as num?)?.toDouble() ?? 0.0);
        salesByCardCountForHeadCash = (salesByCardCountForHeadCash ?? 0) +
            ((data['SALES_BY_CARD_COUNT'] as num?)?.toInt() ?? 0);
        salesByCreditForHeadCash = (salesByCreditForHeadCash ?? 0.0) +
            ((data['SALES_BY_CREDIT'] as num?)?.toDouble() ?? 0.0);
        salesByCreditCountForHeadCash = (salesByCreditCountForHeadCash ?? 0) +
            ((data['SALES_BY_CREDIT_COUNT'] as num?)?.toInt() ?? 0);
        salesByOfflineCouponForHeadCash =
            (salesByOfflineCouponForHeadCash ?? 0.0) +
                ((data['SALES_BY_OFFLINE_COUPON'] as num?)?.toDouble() ?? 0.0);
        salesByOfflineCouponCountForHeadCash =
            (salesByOfflineCouponCountForHeadCash ?? 0) +
                ((data['SALES_BY_OFFLINE_COUPON_COUNT'] as num?)?.toInt() ?? 0);
        salesByOnlineCouponForHeadCash =
            (salesByOnlineCouponForHeadCash ?? 0.0) +
                ((data['SALES_BY_ONLINE_COUPON'] as num?)?.toDouble() ?? 0.0);
        salesByOnlineCouponCountForHeadCash =
            (salesByOnlineCouponCountForHeadCash ?? 0) +
                ((data['SALES_BY_ONLINE_COUPON_COUNT'] as num?)?.toInt() ?? 0);
        totalSaleAmountForHeadCash = (totalSaleAmountForHeadCash ?? 0.0) +
            ((data['TOTAL_SALE_AMOUNT'] as num?)?.toDouble() ?? 0.0);
        penaltyForHeadCash = (penaltyForHeadCash ?? 0.0) +
            ((data['PENALTY_AMOUNT'] as num?)?.toDouble() ?? 0.0);
        penaltyCountForHeadCash = (penaltyCountForHeadCash ?? 0) +
            ((data['PENALTY_COUNT'] as num?)?.toInt() ?? 0);
        companyAdjustmentForHeadCash = (companyAdjustmentForHeadCash ?? 0.0) +
            ((data['COMPANY_ADJUSTMENT_AMOUNT'] as num?)?.toDouble() ?? 0.0);
        companyAdjustmentCountForHeadCash =
            (companyAdjustmentCountForHeadCash ?? 0) +
                ((data['COMPANY_ADJUSTMENT_COUNT'] as num?)?.toInt() ?? 0);
        corporateCustomerAmountForHeadCash =
            (corporateCustomerAmountForHeadCash ?? 0.0) +
                ((data['CORPORATE_CUSTOMER_AMOUNT'] as num?)?.toDouble() ??
                    0.0);
        corporateCustomerCountForHeadCash =
            (corporateCustomerCountForHeadCash ?? 0) +
                ((data['CORPORATE_CUSTOMER_COUNT'] as num?)?.toInt() ?? 0);
        maintenanceChargeAmountForHeadCash =
            (maintenanceChargeAmountForHeadCash ?? 0.0) +
                ((data['MAINTENANCE_CHARGE_AMOUNT'] as num?)?.toDouble() ??
                    0.0);
        maintenanceChargeCountForHeadCash =
            (maintenanceChargeCountForHeadCash ?? 0) +
                ((data['MAINTENANCE_CHARGE_COUNT'] as num?)?.toInt() ?? 0);
        couponBookSaleAmountForHeadCash =
            (couponBookSaleAmountForHeadCash ?? 0.0) +
                ((data['COUPON_BOOK_SALE_AMOUNT'] as num?)?.toDouble() ?? 0.0);
        couponBookSaleCountForHeadCash = (couponBookSaleCountForHeadCash ?? 0) +
            ((data['COUPON_BOOK_SALE_COUNT'] as num?)?.toInt() ?? 0);
        cashReceivedForHeadCash = (cashReceivedForHeadCash ?? 0.0) +
            ((data['CASH_RECEIVED'] as num?)?.toDouble() ?? 0.0);
        pendingAmountForHeadCash = (pendingAmountForHeadCash ?? 0.0) +
            ((data['PENDING_AMOUNT'] as num?)?.toDouble() ?? 0.0);

        if (cashierForHeadCash?.isEmpty ?? true) {
          cashierForHeadCash = data['CASHIER']?.toString() ?? "";
          cashierPhoneForHeadCash = data['CASHIER_PHONE']?.toString() ?? "";
          dateForHeadCash = data['DATE']?.toString() ?? "";
        }
      }

      _loadingDetailsForHeadCash = false;
      print(
          "✅ [FM Telemetry] getSettlementDataForHeadCash completed successfully");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      _loadingDetailsForHeadCash = false;
      _errorMessageForHeadCash = e.toString();
      print(
          "❌ [FM Telemetry] Error fetching cashier settlement data for Head Cashier: $e");
      notifyListeners();
    } finally {
      session.end();
    }
  }

  /// the details page staff Dropdown .......

  List<String> staffNamesForDropdown = [];
  String selectedStaffName = '';
  bool isLoadingStaffNames = false;
  Map<String, String> staffDetailsMap = {};
  String? selectedStaffId;
  Future<void> getStaffNamesFromSettlement(String regionId) async {
    try {
      isLoadingStaffNames = true;
      staffNamesForDropdown.clear();
      staffDetailsMap.clear();
      notifyListeners();
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      final snapshot = await db
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      Set<String> uniqueStaffNames = {};
      for (var doc in snapshot.docs) {
        String staffName = doc.data()['STAFF_NAME']?.toString() ?? '';
        String staffId = doc.data()['STAFF_ID']?.toString() ?? '';
        if (staffName.isNotEmpty) {
          uniqueStaffNames.add(staffName);
          staffDetailsMap[staffName] = staffId;
        }
      }

      staffNamesForDropdown = uniqueStaffNames.toList();
      isLoadingStaffNames = false;
      notifyListeners();
    } catch (e) {
      isLoadingStaffNames = false;
      print('Error fetching staff names: $e');
      notifyListeners();
    }
  }

  void clearDropdownSelection() {
    selectedStaffName = '';
    staffNamesForDropdown.clear();
    isLoadingStaffNames = false;
  }

  /// Date Filtter ........

  String? selectedCashierId;
  String? fromDateString;
  DateTime selectedDateForCashier = DateTime.now();
  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;
  String displayDate = "Today";
  void clearSelectedDate() {
    _selectedDate = null;
    displayDate = "Today";
    notifyListeners();
  }

  // Future<void> selectCusFromDateForCash(BuildContext context,regionId) async {
  //   final DateTime? picked = await showDatePicker(
  //     context: context,
  //     initialDate: _selectedDate ?? DateTime.now(),
  //     firstDate: DateTime(2020),
  //     lastDate: DateTime.now(),
  //   );
  //
  //   if (picked != null) {
  //     _selectedDate = picked;
  //     selectedDateForCashier=picked;
  //     displayDate = "${picked.day}/${picked.month}/${picked.year}";
  //     fromDateString = displayDate;
  //
  //     notifyListeners();
  //       await getSettlementDataForHeadCash(
  //           regionId!,
  //           pickedDate: picked
  //       );
  // }
  // }

  Future<void> selectCusFromDateForCash(BuildContext context, regionId) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      _selectedDate = picked;
      selectedDateForCashier = picked;
      displayDate = "${picked.day}/${picked.month}/${picked.year}";
      fromDateString = displayDate;

      DateTime endOfDay =
          picked.add(Duration(days: 1)).subtract(Duration(seconds: 1));
      notifyListeners();

      await fetchAllSalesCountAndAmountsForStaff(
          picked, endOfDay, selectedStaffId ?? '');
    }
  }

  /// pdf and word.........

  Future<void> downloadFinanceManagerExcel(BuildContext context,
      {dynamic selectedHeadCashier, String? selectedStaffFromDropdown}) async {
    if (filteredHeadCashiersList.isEmpty) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("No Finance Manager data available"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              )
            ],
          );
        },
      );
      return;
    }

    try {
      // Create a new workbook
      final excel.Workbook workbook = excel.Workbook();
      final excel.Worksheet worksheet = workbook.worksheets[0];
      worksheet.name = 'Finance Manager Report';

      int currentRow = 1;

      // Title
      worksheet.getRangeByIndex(currentRow, 1, currentRow, 6).merge();
      worksheet
          .getRangeByIndex(currentRow, 1)
          .setText('Finance Manager Settlement Report');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.fontSize = 16;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.hAlign =
          excel.HAlignType.center;
      currentRow += 2;

      // Generated Date
      worksheet.getRangeByIndex(currentRow, 1).setText(
          'Generated Date: ${DateFormat('dd-MM-yyyy').format(DateTime.now())}');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      currentRow += 2;

      // Finance Manager Summary Section
      worksheet
          .getRangeByIndex(currentRow, 1)
          .setText('FINANCE MANAGER SUMMARY');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.fontSize = 14;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.backColor = '#D3D3D3';
      currentRow += 1;

      // Summary Table Headers
      worksheet.getRangeByIndex(currentRow, 1).setText('Description');
      worksheet.getRangeByIndex(currentRow, 2).setText('Value');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 2).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.backColor = '#E6E6E6';
      worksheet.getRangeByIndex(currentRow, 2).cellStyle.backColor = '#E6E6E6';
      currentRow += 1;

      // Calculate totals from actual data
      double totalSalesAmount = totalSaleAmountForHeadCash ?? 0.0;
      double totalCashReceived = cashReceivedForHeadCash ?? 0.0;

      // Summary Data
      worksheet.getRangeByIndex(currentRow, 1).setText('Total Sales Amount');
      worksheet
          .getRangeByIndex(currentRow, 2)
          .setText('${NumberFormat("#,##0.00").format(totalSalesAmount)} AED');
      currentRow += 1;

      worksheet.getRangeByIndex(currentRow, 1).setText('Total Cash Received');
      worksheet
          .getRangeByIndex(currentRow, 2)
          .setText('${NumberFormat("#,##0.00").format(totalCashReceived)} AED');
      currentRow += 2;

      // Detailed Sales Breakdown Section
      worksheet
          .getRangeByIndex(currentRow, 1)
          .setText('DETAILED SALES BREAKDOWN');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.fontSize = 14;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.backColor = '#D3D3D3';
      currentRow += 1;

      // Sales Breakdown Table Headers
      worksheet.getRangeByIndex(currentRow, 1).setText('Payment Type');
      worksheet.getRangeByIndex(currentRow, 2).setText('Count');
      worksheet.getRangeByIndex(currentRow, 3).setText('Amount (AED)');

      // Style headers
      for (int col = 1; col <= 3; col++) {
        worksheet.getRangeByIndex(currentRow, col).cellStyle.bold = true;
        worksheet.getRangeByIndex(currentRow, col).cellStyle.backColor =
            '#E6E6E6';
      }
      currentRow += 1;

      // Sales Breakdown Data
      final salesBreakdownData = [
        [
          'Sales By Cash',
          '${salesByCashCountForHeadCash ?? 0}',
          NumberFormat("#,##0.00").format(salesByCashForHeadCash ?? 0.0)
        ],
        [
          'Sales By Credit',
          '${salesByCreditCountForHeadCash ?? 0}',
          NumberFormat("#,##0.00").format(salesByCreditForHeadCash ?? 0.0)
        ],
        [
          'Corporate Customers',
          '${corporateCustomerCountForHeadCash ?? 0}',
          NumberFormat("#,##0.00")
              .format(corporateCustomerAmountForHeadCash ?? 0.0)
        ],
        [
          'Bottle Loose',
          '${penaltyCountForHeadCash ?? 0}',
          NumberFormat("#,##0.00").format(penaltyForHeadCash ?? 0.0)
        ],
      ];

      // Add sales breakdown data to worksheet
      for (List<String> rowData in salesBreakdownData) {
        for (int col = 0; col < rowData.length; col++) {
          worksheet.getRangeByIndex(currentRow, col + 1).setText(rowData[col]);
          // Right align the count and amount columns
          if (col == 1 || col == 2) {
            worksheet.getRangeByIndex(currentRow, col + 1).cellStyle.hAlign =
                excel.HAlignType.right;
          }
        }
        currentRow += 1;
      }

      currentRow += 1;

      // ADD NEW SECTION: Selected Staff Information
      if (selectedStaffFromDropdown != null &&
          selectedStaffFromDropdown.isNotEmpty) {
        worksheet
            .getRangeByIndex(currentRow, 1)
            .setText('SELECTED STAFF INFORMATION');
        worksheet.getRangeByIndex(currentRow, 1).cellStyle.fontSize = 14;
        worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
        worksheet.getRangeByIndex(currentRow, 1).cellStyle.backColor =
            '#D3D3D3';
        currentRow += 1;

        worksheet
            .getRangeByIndex(currentRow, 1)
            .setText('Selected Staff Name: $selectedStaffFromDropdown');
        worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
        currentRow += 2;
      }

      // Head Cashier Information Section
      worksheet
          .getRangeByIndex(currentRow, 1)
          .setText('HEAD CASHIER INFORMATION');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.fontSize = 14;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.backColor = '#D3D3D3';
      currentRow += 1;

      // Head Cashier Details
      if (selectedHeadCashier != null) {
        if (selectedHeadCashier is String) {
          // If selectedHeadCashier is a String (staff name)
          worksheet
              .getRangeByIndex(currentRow, 1)
              .setText('Head Cashier Name: $selectedHeadCashier');
          currentRow += 1;

          // Try to find the staff object from the list
          try {
            final staff = filteredHeadCashiersList.firstWhere(
              (s) => s.staffName == selectedHeadCashier,
              orElse: () => filteredHeadCashiersList.first,
            );

            worksheet
                .getRangeByIndex(currentRow, 1)
                .setText('Region: ${staff.staffRegion ?? ""}');
            currentRow += 1;

            if (staff.staffPhoneNumber?.isNotEmpty ?? false) {
              worksheet
                  .getRangeByIndex(currentRow, 1)
                  .setText('Phone: ${staff.staffPhoneNumber ?? ""}');
              currentRow += 1;
            }
          } catch (e) {
            // Handle error silently
          }
        } else {
          // If selectedHeadCashier is an object
          worksheet.getRangeByIndex(currentRow, 1).setText(
              'Head Cashier Name: ${selectedHeadCashier.staffName ?? ""}');
          currentRow += 1;

          worksheet
              .getRangeByIndex(currentRow, 1)
              .setText('Region: ${selectedHeadCashier.staffRegion ?? ""}');
          currentRow += 1;

          if (selectedHeadCashier.staffPhoneNumber?.isNotEmpty ?? false) {
            worksheet.getRangeByIndex(currentRow, 1).setText(
                'Phone: ${selectedHeadCashier.staffPhoneNumber ?? ""}');
            currentRow += 1;
          }
        }
      } else if (filteredHeadCashiersList.isNotEmpty) {
        // Fallback to first head cashier if no specific selection
        worksheet.getRangeByIndex(currentRow, 1).setText(
            'Head Cashier Name: ${filteredHeadCashiersList.first.staffName ?? ""}');
        currentRow += 1;

        worksheet.getRangeByIndex(currentRow, 1).setText(
            'Region: ${filteredHeadCashiersList.first.staffRegion ?? ""}');
        currentRow += 1;

        if (filteredHeadCashiersList.first.staffPhoneNumber?.isNotEmpty ??
            false) {
          worksheet.getRangeByIndex(currentRow, 1).setText(
              'Phone: ${filteredHeadCashiersList.first.staffPhoneNumber ?? ""}');
          currentRow += 1;
        }
      }

      if (dateForHeadCash?.isNotEmpty ?? false) {
        worksheet
            .getRangeByIndex(currentRow, 1)
            .setText('Settlement Date: ${dateForHeadCash ?? ""}');
        currentRow += 1;
      }

      // Auto-fit columns
      worksheet.autoFitColumn(1);
      worksheet.autoFitColumn(2);
      worksheet.autoFitColumn(3);

      // Save the workbook
      final List<int> bytes = workbook.saveAsStream();
      workbook.dispose();

      // if (kIsWeb) {
      //   // For web platform
      //   final blob = html.Blob([bytes], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //
      //   try {
      //     final anchor = html.document.createElement('a') as html.AnchorElement
      //       ..href = url
      //       ..style.display = 'none'
      //       ..download = "finance_manager_report_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx";
      //
      //     html.document.body?.append(anchor);
      //     anchor.click();
      //     anchor.remove();
      //   } catch (e) {
      //     print('Download approach 1 failed: $e');
      //     html.window.open(url, "_blank");
      //
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(
      //         content: Text("Excel file opened in new tab. Please save it manually."),
      //         duration: Duration(seconds: 5),
      //       ),
      //     );
      //   }
      //
      //   Future.delayed(Duration(seconds: 5), () {
      //     html.Url.revokeObjectUrl(url);
      //   });
      // }
      // else {
      //   // Handle non-web platforms if needed
      //   // You can implement file_saver package for mobile platforms
      // }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Excel file downloaded successfully!"),
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e) {
      print('Error generating Excel: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating Excel: $e"),
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  Future<void> downloadFinanceManagerPDF(BuildContext context,
      {dynamic selectedHeadCashier, String? selectedStaffFromDropdown}) async {
    if (filteredHeadCashiersList.isEmpty) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("No Finance Manager data available"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              )
            ],
          );
        },
      );
      return;
    }

    final pdf = pw.Document();

    // Calculate totals from actual data
    double totalSalesAmount = totalSaleAmountForHeadCash ?? 0.0;
    double totalCashReceived = cashReceivedForHeadCash ?? 0.0;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            // Title
            pw.Header(
              level: 0,
              child: pw.Text(
                'Finance Manager Settlement Report',
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),

            // Date Info
            pw.Text(
                'Generated Date: ${DateFormat('dd-MM-yyyy').format(DateTime.now())}'),
            pw.SizedBox(height: 10),

            // Summary Section
            pw.Text(
              'FINANCE MANAGER SUMMARY',
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),

            // Summary Table
            pw.Table(
              border: pw.TableBorder.all(),
              columnWidths: {
                0: pw.FlexColumnWidth(3),
                1: pw.FlexColumnWidth(2),
              },
              children: [
                // Total Sales Amount
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Total Sales Amount'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesAmount)} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                // Total Cash Received
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Total Cash Received'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalCashReceived)} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Detailed Sales Breakdown Section
            pw.SizedBox(height: 20),
            pw.Text(
              'DETAILED SALES BREAKDOWN',
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),

            // Sales Breakdown Table
            pw.Table(
              border: pw.TableBorder.all(),
              columnWidths: {
                0: pw.FlexColumnWidth(3),
                1: pw.FlexColumnWidth(1.5),
                2: pw.FlexColumnWidth(2),
              },
              children: [
                // Header
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColors.grey300),
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Payment Type',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Count',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Amount (AED)',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                // Sales by Cash
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Cash'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${salesByCashCountForHeadCash ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        NumberFormat("#,##0.00")
                            .format(salesByCashForHeadCash ?? 0.0),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                // Sales by Credit
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Credit'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${salesByCreditCountForHeadCash ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        NumberFormat("#,##0.00")
                            .format(salesByCreditForHeadCash ?? 0.0),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                // Corporate Customers
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Corporate Customers'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${corporateCustomerCountForHeadCash ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        NumberFormat("#,##0.00")
                            .format(corporateCustomerAmountForHeadCash ?? 0.0),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                // Penalty
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Bottle Loose'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${penaltyCountForHeadCash ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        NumberFormat("#,##0.00")
                            .format(penaltyForHeadCash ?? 0.0),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // ADD NEW SECTION: Selected Staff Information
            if (selectedStaffFromDropdown != null &&
                selectedStaffFromDropdown.isNotEmpty) ...[
              pw.SizedBox(height: 20),
              pw.Text(
                'SELECTED STAFF INFORMATION',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Text('Selected Staff Name: $selectedStaffFromDropdown'),
              pw.SizedBox(height: 10),
            ],

            // Additional Info Section - Head Cashier Details
            pw.SizedBox(height: 20),
            pw.Text(
              'HEAD CASHIER INFORMATION',
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),

            // Head Cashier Details
            if (selectedHeadCashier != null) ...[
              // If selectedHeadCashier is a String (staff name)
              if (selectedHeadCashier is String) ...[
                pw.Text('Head Cashier Name: $selectedHeadCashier'),
                // Try to find the staff object from the list
                ...(() {
                  try {
                    final staff = filteredHeadCashiersList.firstWhere(
                      (s) => s.staffName == selectedHeadCashier,
                      orElse: () => filteredHeadCashiersList.first,
                    );
                    return [
                      pw.Text('Region: ${staff.staffRegion ?? ""}'),
                      if (staff.staffPhoneNumber?.isNotEmpty ?? false)
                        pw.Text('Phone: ${staff.staffPhoneNumber ?? ""}'),
                    ];
                  } catch (e) {
                    return <pw.Widget>[];
                  }
                })(),
              ] else ...[
                // If selectedHeadCashier is an object
                pw.Text(
                    'Head Cashier Name: ${selectedHeadCashier.staffName ?? ""}'),
                pw.Text('Region: ${selectedHeadCashier.staffRegion ?? ""}'),
                if (selectedHeadCashier.staffPhoneNumber?.isNotEmpty ?? false)
                  pw.Text(
                      'Phone: ${selectedHeadCashier.staffPhoneNumber ?? ""}'),
              ],
              if (dateForHeadCash?.isNotEmpty ?? false)
                pw.Text('Settlement Date: ${dateForHeadCash ?? ""}'),
            ] else if (filteredHeadCashiersList.isNotEmpty) ...[
              // Fallback to first head cashier if no specific selection
              pw.Text(
                  'Head Cashier Name: ${filteredHeadCashiersList.first.staffName ?? ""}'),
              pw.Text(
                  'Region: ${filteredHeadCashiersList.first.staffRegion ?? ""}'),
              if (filteredHeadCashiersList.first.staffPhoneNumber?.isNotEmpty ??
                  false)
                pw.Text(
                    'Phone: ${filteredHeadCashiersList.first.staffPhoneNumber ?? ""}'),
              if (dateForHeadCash?.isNotEmpty ?? false)
                pw.Text('Settlement Date: ${dateForHeadCash ?? ""}'),
            ],
          ];
        },
      ),
    );

    try {
      final bytes = await pdf.save();
      // if (kIsWeb) {
      //   final blob = html.Blob([bytes], 'application/pdf');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //
      //   try {
      //     final anchor = html.document.createElement('a') as html.AnchorElement
      //       ..href = url
      //       ..style.display = 'none'
      //       ..download = "finance_manager_report_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf";
      //
      //     html.document.body?.append(anchor);
      //     anchor.click();
      //     anchor.remove();
      //   } catch (e) {
      //     print('Download approach 1 failed: $e');
      //     html.window.open(url, "_blank");
      //
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(
      //         content: Text("PDF opened in new tab. Please save it manually."),
      //         duration: Duration(seconds: 5),
      //       ),
      //     );
      //   }
      //
      //   Future.delayed(Duration(seconds: 5), () {
      //     html.Url.revokeObjectUrl(url);
      //   });
      // } else {
      //
      // }
    } catch (e) {
      print('Error generating PDF: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating PDF: $e"),
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  /// fetch settlement for Routes...........
  List<SettlementClassForRoute> settlements = [];
  List<SettlementClassForRoute> filteredSettlements = [];
  TextEditingController settlementSearchController = TextEditingController();
  String settlementSearchQuery = '';

  Future<void> fetchSettlementsForRoute() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSettlementsForRoute',
    );
    print("🔥 [FM Telemetry] fetchSettlementsForRoute started");
    try {
      session.trackQuery('CASHIER_SETTLEMENT');
      final QuerySnapshot snapshot =
          await db.collection('CASHIER_SETTLEMENT').get();

      List<SettlementClassForRoute> fetchedSettlements =
          snapshot.docs.map((doc) {
        return SettlementClassForRoute.fromJson(
            doc.data() as Map<String, dynamic>);
      }).toList();

      settlements = fetchedSettlements;
      filteredSettlements = List.from(settlements);
      print(
          "✅ [FM Telemetry] fetchSettlementsForRoute completed: ${settlements.length} items fetched");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [FM Telemetry] Error fetching cashier settlements: $e');
      settlements = [];
      isLoading = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  /// Search Routes ........

  void initializeSettlements() {
    filteredSettlements = List.from(settlements);
    notifyListeners();
  }

  void searchSettlements(String query) {
    settlementSearchQuery = query;

    if (query.isEmpty) {
      filteredSettlements = List.from(settlements);
    } else {
      filteredSettlements = settlements.where((settlement) {
        bool routeMatch = settlement.routeNumber
            .any((route) => route.toLowerCase().contains(query.toLowerCase()));

        bool staffMatch =
            settlement.staffName.toLowerCase().contains(query.toLowerCase());

        bool cashierMatch =
            settlement.cashier.toLowerCase().contains(query.toLowerCase());

        return routeMatch || staffMatch || cashierMatch;
      }).toList();
    }

    notifyListeners();
  }

  void clearSettlementSearch() {
    settlementSearchController.clear();
    settlementSearchQuery = '';
    filteredSettlements = List.from(settlements);
    notifyListeners();
  }

  /// Date Filtter ........

  DateTime? selectedToDate;
  TextEditingController toDateController = TextEditingController();
  void filterByExactDate() {
    if (startSettlementDate == null || endSettlementDate == null) {
      filteredSettlements = List.from(settlements);
    } else {
      DateTime startDate = DateTime(
        startSettlementDate!.year,
        startSettlementDate!.month,
        startSettlementDate!.day,
      );

      DateTime endDate = DateTime(
        endSettlementDate!.year,
        endSettlementDate!.month,
        endSettlementDate!.day,
      );

      filteredSettlements = settlements.where((settlement) {
        if (settlement.addedDate == null) return false;

        DateTime settlementDate = settlement.addedDate!;

        DateTime dateOnly = DateTime(
          settlementDate.year,
          settlementDate.month,
          settlementDate.day,
        );

        return (dateOnly.isAtSameMomentAs(startDate) ||
                dateOnly.isAfter(startDate)) &&
            (dateOnly.isAtSameMomentAs(endDate) || dateOnly.isBefore(endDate));
      }).toList();
    }

    if (settlementSearchQuery.isNotEmpty) {
      searchSettlements(settlementSearchQuery);
    } else {
      notifyListeners();
    }
    notifyListeners();
  }

  DateTime? startSettlementDate;
  DateTime? endSettlementDate;
  Future<void> selectToDate(BuildContext context) async {
    PickerDateRange? pickedRange;

    final startController = TextEditingController(
        text: startSettlementDate != null
            ? "${startSettlementDate!.day.toString().padLeft(2, '0')}/${startSettlementDate!.month.toString().padLeft(2, '0')}/${startSettlementDate!.year}"
            : "");
    final endController = TextEditingController(
        text: endSettlementDate != null
            ? "${endSettlementDate!.day.toString().padLeft(2, '0')}/${endSettlementDate!.month.toString().padLeft(2, '0')}/${endSettlementDate!.year}"
            : "");

    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (dialogContext) {
        bool isManual = false;
        return StatefulBuilder(
          builder: (dialogCtx, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isManual ? "Enter Dates" : "Select Date Range",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: Icon(isManual ? Icons.calendar_today : Icons.edit,
                        color: Colors.blue),
                    onPressed: () => setDialogState(() => isManual = !isManual),
                  ),
                ],
              ),
              content: SizedBox(
                width: 320,
                height: 300,
                child: isManual
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 20),
                          TextField(
                            controller: startController,
                            keyboardType: TextInputType.datetime,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                              SettlementDateInputFormatter(),
                            ],
                            decoration: InputDecoration(
                              labelText: "From Date (DD/MM/YYYY)",
                              hintText: "DD/MM/YYYY",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: endController,
                            keyboardType: TextInputType.datetime,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                              SettlementDateInputFormatter(),
                            ],
                            decoration: InputDecoration(
                              labelText: "To Date (DD/MM/YYYY)",
                              hintText: "DD/MM/YYYY",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      )
                    : SfDateRangePicker(
                        selectionMode: DateRangePickerSelectionMode.range,
                        initialSelectedRange: startSettlementDate != null &&
                                endSettlementDate != null
                            ? PickerDateRange(
                                startSettlementDate!, endSettlementDate!)
                            : null,
                        minDate: selectedMonth == null
                            ? DateTime(2020)
                            : DateTime(
                                selectedMonth!.year, selectedMonth!.month, 1),
                        maxDate: selectedMonth == null
                            ? DateTime.now()
                            : DateTime(selectedMonth!.year,
                                selectedMonth!.month + 1, 0),
                        onSelectionChanged:
                            (DateRangePickerSelectionChangedArgs args) {
                          setDialogState(() {
                            pickedRange = args.value;
                          });
                        },
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text("Cancel", style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (isManual) {
                      try {
                        List<String> d1 = startController.text.split('/');
                        List<String> d2 = endController.text.split('/');
                        DateTime start = DateTime(int.parse(d1[2]),
                            int.parse(d1[1]), int.parse(d1[0]));
                        DateTime end = DateTime(int.parse(d2[2]),
                            int.parse(d2[1]), int.parse(d2[0]));
                        Navigator.pop(dialogContext);

                        startSettlementDate = start;
                        endSettlementDate = end;
                      } catch (e) {
                        debugPrint("Invalid date format entered");
                      }
                    } else {
                      if (pickedRange != null &&
                          pickedRange!.startDate != null) {
                        final selectedStart = pickedRange!.startDate!;
                        final selectedEnd =
                            pickedRange!.endDate ?? selectedStart;

                        Navigator.pop(dialogContext);

                        startSettlementDate = selectedStart;
                        endSettlementDate = selectedEnd;
                      }
                    }
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      },
    );

    if (startSettlementDate != null && endSettlementDate != null) {
      if (startSettlementDate == endSettlementDate ||
          (startSettlementDate!.year == endSettlementDate!.year &&
              startSettlementDate!.month == endSettlementDate!.month &&
              startSettlementDate!.day == endSettlementDate!.day)) {
        toDateController.text =
            DateFormat('dd MMM yyyy').format(startSettlementDate!);
      } else {
        toDateController.text =
            "${DateFormat('dd MMM yyyy').format(startSettlementDate!)}-${DateFormat('dd MMM yyyy').format(endSettlementDate!)}";
      }
      selectedToDate = startSettlementDate;
    } else {
      toDateController.text = "Select Date";
      selectedToDate = null;
    }
    notifyListeners();
    print("Total settlements: ${settlements.length}");

    if (settlements.isEmpty) {
      await fetchSettlementsForRoute();
    }
    filterByExactDate();

    print("Filtered settlements: ${filteredSettlements.length}");
  }

// Clear filter function
  Future<void> clearDateFilter() async {
    selectedToDate = null;
    startSettlementDate = null;
    endSettlementDate = null;
    toDateController.text = "Select Date";
    notifyListeners();
  }

  var outputDateFormat = DateFormat('dd-MM-yyyy');

  /// fetch settlement for Routes...........

  List<String> _jobRoles = [
    'Salesman',
    'Executive',
    'Driver',
    'Cashier',
  ];

  List<String> get jobRoles => _jobRoles;

  Future<void> fetchJobRoles() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchJobRoles',
    );
    print("🔥 [FM Telemetry] fetchJobRoles started");
    try {
      session.trackQuery('JOBROLLS');
      final snapshot = await db.collection("JOBROLLS").get();

      final allowedRolesMap = {
        'salesman': 'Salesman',
        'sales man': 'Salesman',
        'sales executive': 'Executive',
        'executive': 'Executive',
        'driver': 'Driver',
        'cashier': 'Cashier',
      };

      final Set<String> matchedRoles = {};

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        final title = data['JOBROLL_TITLE']?.toString().trim();

        if (title != null && title.isNotEmpty) {
          final normalized = allowedRolesMap[title.toLowerCase()];
          if (normalized != null) {
            matchedRoles.add(normalized);
          }
        } else {
          debugPrint('Missing JOBROLL_TITLE in doc: ${doc.id}');
        }
      }

      const preferredOrder = ['Salesman', 'Executive', 'Driver', 'Cashier'];
      if (matchedRoles.isNotEmpty) {
        _jobRoles =
            preferredOrder.where((r) => matchedRoles.contains(r)).toList();
        if (_jobRoles.isEmpty) {
          _jobRoles = preferredOrder;
        }
      } else {
        _jobRoles = preferredOrder;
      }
      print(
          "✅ [FM Telemetry] fetchJobRoles completed: ${_jobRoles.length} roles: $_jobRoles");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint('❌ [FM Telemetry] Error fetching job roles: $e');
      _jobRoles = ['Salesman', 'Executive', 'Driver', 'Cashier'];
    } finally {
      session.end();
      notifyListeners();
    }
  }

  TextEditingController staffController = TextEditingController();

  List<StaffModel> staffListByRole = [];

  StaffModel? selectedStaff;

  Future<void> fetchStaffList({String? region, String? staffJobRole}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchStaffList',
    );
    print(
        "🔥 [FM Telemetry] fetchStaffList started (region=$region, staffJobRole=$staffJobRole)");
    try {
      String? effectiveRole = (staffJobRole != null &&
              staffJobRole.isNotEmpty &&
              staffJobRole != 'Staff Type' &&
              staffJobRole != 'Select Staff Type' &&
              staffJobRole != 'All')
          ? staffJobRole
          : selectedJobRoll;

      String effectiveRegion = (region != null &&
              region.isNotEmpty &&
              region != 'All' &&
              region != 'Region')
          ? region
          : ((selectedRegionName != null &&
                  selectedRegionName!.isNotEmpty &&
                  selectedRegionName != 'All' &&
                  selectedRegionName != 'Region')
              ? selectedRegionName!
              : '');

      // Require a specific STAFF_JOB_ROLE
      if (effectiveRole == null ||
          effectiveRole.isEmpty ||
          effectiveRole == 'Staff Type' ||
          effectiveRole == 'Select Staff Type' ||
          effectiveRole == 'All') {
        staffListByRole = [];
        notifyListeners();
        return;
      }

      session.trackQuery(
          'STAFF_DETAILS', 'region: $effectiveRegion, role: $effectiveRole');
      Query query = db.collection("STAFF_DETAILS");

      // Filter by STAFF_REGION if a specific region is selected (when 'All', all STAFF_REGION are used)
      if (effectiveRegion.isNotEmpty &&
          effectiveRegion != 'All' &&
          effectiveRegion != 'Region') {
        query = query.where("STAFF_REGION", isEqualTo: effectiveRegion);
      }

      // Filter by STAFF_JOB_ROLE
      final lower = effectiveRole.toLowerCase().trim();
      if (lower == "executive" || lower == "sales executive") {
        query = query.where("STAFF_JOB_ROLE", whereIn: [
          "Sales Executive",
          "Executive",
          "sales executive",
          "executive",
          "SALES EXECUTIVE",
          "EXECUTIVE"
        ]);
      } else if (lower == "salesman" || lower == "sales man") {
        query = query.where("STAFF_JOB_ROLE", whereIn: [
          "Salesman",
          "Sales Man",
          "salesman",
          "sales man",
          "SALESMAN"
        ]);
      } else if (lower == "driver") {
        query = query
            .where("STAFF_JOB_ROLE", whereIn: ["Driver", "driver", "DRIVER"]);
      } else if (lower == "cashier") {
        query = query.where("STAFF_JOB_ROLE",
            whereIn: ["Cashier", "cashier", "CASHIER"]);
      } else {
        query = query.where("STAFF_JOB_ROLE", isEqualTo: effectiveRole);
      }

      QuerySnapshot querySnapshot;
      try {
        querySnapshot = await query.get();
      } catch (queryErr) {
        debugPrint("Query STAFF_DETAILS error, falling back: $queryErr");
        if (effectiveRegion.isNotEmpty && effectiveRegion != "All") {
          querySnapshot = await db
              .collection("STAFF_DETAILS")
              .where("STAFF_REGION", isEqualTo: effectiveRegion)
              .get();
        } else {
          querySnapshot = await db.collection("STAFF_DETAILS").get();
        }
      }

      staffListByRole.clear();
      final Set<String> seenIds = {};

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final id = (data['STAFF_ID'] ?? doc.id).toString().trim();
        final name =
            (data['STAFF_NAME'] ?? data['NAME'] ?? '').toString().trim();
        final phone = (data['STAFF_PHONE_NUMBER'] ?? data['PHONE_NUMBER'] ?? '')
            .toString()
            .trim();
        final staffRegion =
            (data['STAFF_REGION'] ?? data['REGION'] ?? '').toString().trim();
        final role = (data['STAFF_JOB_ROLE'] ?? data['JOB_ROLE'] ?? '')
            .toString()
            .trim()
            .toLowerCase();

        // Extra in-memory validation for region name
        if (effectiveRegion.isNotEmpty && effectiveRegion != 'All') {
          if (staffRegion.toLowerCase() != effectiveRegion.toLowerCase()) {
            continue;
          }
        }

        // Extra in-memory validation for role
        if (effectiveRole != null &&
            effectiveRole.isNotEmpty &&
            effectiveRole != "All" &&
            effectiveRole != "Staff Type" &&
            effectiveRole != "Select Staff Type") {
          final roleLower = effectiveRole.toLowerCase().trim();
          bool matches = false;
          if (roleLower == 'executive' || roleLower == 'sales executive') {
            matches = role == 'executive' || role == 'sales executive';
          } else if (roleLower == 'salesman' || roleLower == 'sales man') {
            matches = role == 'salesman' || role == 'sales man';
          } else if (roleLower == 'driver') {
            matches = role == 'driver';
          } else if (roleLower == 'cashier') {
            matches = role == 'cashier';
          } else {
            matches = role == roleLower;
          }
          if (!matches) continue;
        }

        if (id.isNotEmpty && name.isNotEmpty && !seenIds.contains(id)) {
          seenIds.add(id);
          staffListByRole.add(StaffModel(
            name: name,
            phoneNumber: phone,
            region: staffRegion,
            id: id,
          ));
        }
      }

      staffListByRole
          .sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      print(
          "✅ [FM Telemetry] fetchStaffList completed: ${staffListByRole.length} staff");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ [FM Telemetry] Error fetching staff: $e");
    } finally {
      session.end();
      notifyListeners();
    }
  }

  Future<void> fetchStaffByJobRole([String? jobRole]) async {
    await fetchStaffList(region: selectedRegionName, staffJobRole: jobRole);
  }

  List<StaffModel> cashierModelList = [];

  StaffModel? selectedCashier;

  void setSelectedCashier(StaffModel val) {
    selectedCashier = val;
    notifyListeners();
  }

  void clearSelectedCashier() {
    selectedCashier = null;
    notifyListeners();
  }

  Future<void> fetchCashiersByJobRole() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCashiersByJobRole',
    );
    print("🔥 [FM Telemetry] fetchCashiersByJobRole started");
    try {
      session.trackQuery('STAFF_DETAILS', 'jobRole: Cashier');
      Query query = db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Cashier");

      if (selectedRegionId != "All") {
        query = query.where("STAFF_REGION_ID", isEqualTo: selectedRegionId);
      }

      final querySnapshot = await query.get();

      cashierModelList.clear();

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        final staff = StaffModel.fromMap(data);
        if (staff.id.isNotEmpty && staff.name.isNotEmpty) {
          cashierModelList.add(staff);
        }
      }
      print(
          "✅ [FM Telemetry] fetchCashiersByJobRole completed: ${cashierModelList.length} cashiers");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ [FM Telemetry] Error fetching cashiers: $e");
    } finally {
      session.end();
      notifyListeners();
    }
  }

  String? selectedJobRoll;

  void setSelectJobRoll(String val) {
    selectedJobRoll = val;
    clearSelectedStaff();
    if (val.isNotEmpty &&
        val != 'Staff Type' &&
        val != 'Select Staff Type' &&
        val != 'All') {
      fetchStaffList(region: selectedRegionName ?? "All", staffJobRole: val);
    } else {
      staffListByRole = [];
    }
    notifyListeners();
  }

  void setSelectedStaff(StaffModel staff) {
    selectedStaff = staff;
    staffController.text = staff.name;
    selectedStaffId = staff.id;
    notifyListeners();
  }

  void clearSelectedStaff() {
    selectedStaff = null;
    selectedStaffId = null;
    staffController.clear();
    notifyListeners();
  }

  final TextEditingController routeController = TextEditingController();

  String selectedCityRegion = 'All';
  List<RouteDetails> routeDetailsList = [];
  String _selectedRegions = 'All';

  String get selectedRegions => _selectedRegions;
  List<String> filteredRoutes = [];

  Future<void> getRouteDetails() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRouteDetails',
    );
    print("🔥 [FM Telemetry] getRouteDetails started");
    try {
      session.trackQuery('ROUTES');
      QuerySnapshot querySnapshot = await db.collection("ROUTES").get();
      if (querySnapshot.docs.isNotEmpty) {
        routeDetailsList.clear(); // ✅ Clear old data

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

          routeDetailsList.add(RouteDetails(
            map["ROUTE_ID"] ?? '',
            map["ROUTE_NO"] ?? '',
            map["REGION_NAME"] ?? '',
            map["REGION_ID"] ?? '',
            map["ROUTE_NAME"] ?? '',
            map["ADDED_BY"] ?? '',
            (map["ADDED_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
          ));
        }
        print(
            "✅ [FM Telemetry] getRouteDetails completed: ${routeDetailsList.length} routes");
        notifyListeners();
      } else {
        print("No routes found in Firestore.");
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] Error fetching routes: $e");
    } finally {
      session.end();
      notifyListeners();
    }
  }

  List<String> getRoutesByRegion(BuildContext context, String regionId) {
    if (regionId == 'All') {
      final allRoutes = routeDetailsList.map((route) => route.routeNo).toList();

      return allRoutes;
    } else if (regionId.isEmpty) {
      return [];
    } else {
      final routes = routeDetailsList
          .where((route) => route.regionId == regionId)
          .map((route) => route.routeNo)
          .toList();

      debugPrint('Filtered Routes: $routes');
      return routes;
    }
  }

  String? selectedRoute;

  Future<void> setSelectedRoute(String? val) async {
    selectedRoute = val;
    notifyListeners();
  }

  DateTime? selectedMonth;

  void setSelectedMonth(DateTime? val) {
    selectedMonth = val;
    if (val != null) {
      // 🔹 First day of month
      startSettlementDate = DateTime(val.year, val.month, 1);

      // 🔹 Last day of month
      endSettlementDate = DateTime(val.year, val.month + 1, 0);
    } else {
      startSettlementDate = null;
      endSettlementDate = null;
    }
    notifyListeners();
  }

  TextEditingController creditSearchController = TextEditingController();
  List<SettlementReportClass> settlementReportList = [];
  List<SettlementReportClass> filteredSettlementReport = [];
  String creditSearchQuery = '';
  bool isSortAscending = true;
  bool hasInitialDataFetch = false;

  // --- Cashier Settlement Pagination State ---
  int settlementPageSize = 100;
  int settlementCurrentPageIndex = 0;
  List<List<DocumentSnapshot>> settlementPages = [];
  DocumentSnapshot? settlementLastDocument;
  int settlementDocCount = 0;

  // --- Cashier Settlement Excel Download State ---
  bool _isDownloadingSettlementExcel = false;
  bool get isDownloadingSettlementExcel => _isDownloadingSettlementExcel;
  double _settlementExcelProgress = 0.0;
  double get settlementExcelProgress => _settlementExcelProgress;

  String? _currentSettlementRegionId;
  String? _currentSettlementRouteNo;
  String? _currentSettlementStaffJobRole;
  String? _currentSettlementStaffId;
  String? _currentSettlementCashierId;
  DateTime? _currentSettlementStartDate;
  DateTime? _currentSettlementEndDate;

  Query<Map<String, dynamic>> _buildSettlementBaseQuery() {
    Query<Map<String, dynamic>> query =
        FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');

    if (_currentSettlementRouteNo != null &&
        _currentSettlementRouteNo!.isNotEmpty &&
        _currentSettlementRouteNo != "All" &&
        _currentSettlementRouteNo != "Select Routes" &&
        _currentSettlementRouteNo != "Route") {
      query =
          query.where('ROUTE_NUMBER', arrayContains: _currentSettlementRouteNo);
    }

    if (_currentSettlementStaffJobRole != null &&
        _currentSettlementStaffJobRole!.isNotEmpty &&
        _currentSettlementStaffJobRole != "All" &&
        _currentSettlementStaffJobRole != "Staff Type") {
      final roleLower = _currentSettlementStaffJobRole!.toLowerCase().trim();
      if (roleLower == 'executive' || roleLower == 'sales executive') {
        query = query.where('STAFF_JOB_ROLE', whereIn: [
          'Sales Executive',
          'Executive',
          'sales executive',
          'executive'
        ]);
      } else if (roleLower == 'salesman' || roleLower == 'sales man') {
        query = query.where('STAFF_JOB_ROLE',
            whereIn: ['Salesman', 'Sales Man', 'salesman', 'sales man']);
      } else if (roleLower == 'driver') {
        query = query.where('STAFF_JOB_ROLE', whereIn: ['Driver', 'driver']);
      } else if (roleLower == 'cashier') {
        query = query.where('STAFF_JOB_ROLE', whereIn: ['Cashier', 'cashier']);
      } else {
        query = query.where('STAFF_JOB_ROLE',
            isEqualTo: _currentSettlementStaffJobRole);
      }
    }

    if (_currentSettlementStaffId != null &&
        _currentSettlementStaffId!.isNotEmpty &&
        _currentSettlementStaffId != "All") {
      query = query.where('STAFF_ID', isEqualTo: _currentSettlementStaffId);
    }

    if (_currentSettlementCashierId != null &&
        _currentSettlementCashierId!.isNotEmpty &&
        _currentSettlementCashierId != "All" &&
        _currentSettlementCashierId != "Select Cashier") {
      query = query.where('CASHIER_ID', isEqualTo: _currentSettlementCashierId);
    }

    if (_currentSettlementStartDate != null &&
        _currentSettlementEndDate != null) {
      final startStr =
          "${_currentSettlementStartDate!.year}-${_currentSettlementStartDate!.month.toString().padLeft(2, '0')}-${_currentSettlementStartDate!.day.toString().padLeft(2, '0')} 00:00:00";
      final endStr =
          "${_currentSettlementEndDate!.year}-${_currentSettlementEndDate!.month.toString().padLeft(2, '0')}-${_currentSettlementEndDate!.day.toString().padLeft(2, '0')} 23:59:59";
      query = query
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: endStr);
    }

    query = query.orderBy('ADDED_DATE', descending: true);
    return query;
  }

  void _processFetchedSettlementDocs(List<DocumentSnapshot> docs) {
    settlementReportList = docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      return SettlementReportClass.fromJson(data);
    }).toList();
    filteredSettlementReport = List.from(settlementReportList);
    clearCreditSettlementSearch();
  }

  Future<void> fetchCashierSettlementReportFirestore({
    String? regionId,
    String? routeNo,
    String? staffJobRole,
    String? staffId,
    String? cashierId,
    DateTime? singleDate,
    DateTime? selectedMonth,
    BuildContext? context,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCashierSettlementReportFirestore',
    );
    print(
        "🔥 [FM Telemetry] fetchCashierSettlementReportFirestore started (regionId=$regionId, routeNo=$routeNo)");
    try {
      hasInitialDataFetch = true;
      notifyListeners();

      _currentSettlementRegionId = regionId;
      _currentSettlementRouteNo = routeNo;
      _currentSettlementStaffJobRole = staffJobRole;
      _currentSettlementStaffId = staffId;
      _currentSettlementCashierId = cashierId;

      if (startSettlementDate != null && endSettlementDate != null) {
        _currentSettlementStartDate = startSettlementDate;
        _currentSettlementEndDate = endSettlementDate;
      } else if (singleDate != null) {
        _currentSettlementStartDate = singleDate;
        _currentSettlementEndDate = singleDate;
      } else if (selectedMonth != null) {
        _currentSettlementStartDate =
            DateTime(selectedMonth.year, selectedMonth.month, 1);
        final lastDay =
            DateTime(selectedMonth.year, selectedMonth.month + 1, 0).day;
        _currentSettlementEndDate =
            DateTime(selectedMonth.year, selectedMonth.month, lastDay);
      } else {
        _currentSettlementStartDate = null;
        _currentSettlementEndDate = null;
      }

      // Reset pagination state
      settlementPages.clear();
      settlementCurrentPageIndex = 0;
      settlementLastDocument = null;

      final baseQuery = _buildSettlementBaseQuery();

      // Count total matching documents
      try {
        final countSnapshot =
            await baseQuery.count().get(source: AggregateSource.server);
        settlementDocCount = countSnapshot.count ?? 0;
      } catch (countError) {
        debugPrint("Count query error: $countError");
        settlementDocCount = 0;
      }

      // Fetch Page 1 (limit 100)
      final snapshot = await baseQuery.limit(settlementPageSize).get();

      if (snapshot.docs.isNotEmpty) {
        settlementPages.add(snapshot.docs);
        settlementLastDocument = snapshot.docs.last;
        _processFetchedSettlementDocs(snapshot.docs);
      } else {
        settlementReportList = [];
        filteredSettlementReport = [];
      }
      print(
          "✅ [FM Telemetry] fetchCashierSettlementReportFirestore completed: ${settlementReportList.length} items (totalCount=$settlementDocCount)");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint(
          "❌ [FM Telemetry] Error in fetchCashierSettlementReportFirestore: $e\n$st");
      settlementReportList = [];
      filteredSettlementReport = [];
      showErrorSnackBar(context, "Error fetching settlement reports: $e");
    } finally {
      hasInitialDataFetch = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchSettlementReportAtPage(int pageIndex) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSettlementReportAtPage',
    );
    print(
        "🔥 [FM Telemetry] fetchSettlementReportAtPage started (pageIndex=$pageIndex)");
    if (pageIndex < 0) return;
    final int totalPages = (settlementDocCount / settlementPageSize).ceil();
    if (totalPages > 0 && pageIndex >= totalPages) return;

    hasInitialDataFetch = true;
    notifyListeners();

    try {
      // 1. If page is already in memory cache
      if (pageIndex < settlementPages.length) {
        settlementCurrentPageIndex = pageIndex;
        _processFetchedSettlementDocs(settlementPages[pageIndex]);
        print(
            "✅ [FM Telemetry] fetchSettlementReportAtPage loaded from cache (pageIndex=$pageIndex)");
        return;
      }

      // 2. Fetch pages sequentially up to pageIndex
      for (int i = settlementPages.length; i <= pageIndex; i++) {
        if (settlementLastDocument == null && settlementPages.isNotEmpty) break;

        Query<Map<String, dynamic>> query =
            _buildSettlementBaseQuery().limit(settlementPageSize);
        if (settlementLastDocument != null) {
          query = query.startAfterDocument(settlementLastDocument!);
        }

        final snapshot = await query.get();
        if (snapshot.docs.isNotEmpty) {
          settlementPages.add(snapshot.docs);
          settlementLastDocument = snapshot.docs.last;
        } else {
          break;
        }
      }

      if (pageIndex < settlementPages.length) {
        settlementCurrentPageIndex = pageIndex;
        _processFetchedSettlementDocs(settlementPages[pageIndex]);
      }
      print(
          "✅ [FM Telemetry] fetchSettlementReportAtPage completed: loaded page $pageIndex");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint(
          "❌ [FM Telemetry] Error in fetchSettlementReportAtPage: $e\n$st");
    } finally {
      hasInitialDataFetch = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchSettlementReport({String? regionId}) async {
    await fetchCashierSettlementReportFirestore(regionId: regionId);
  }

  void showErrorSnackBar(BuildContext? context, String message) {
    if (context == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

// Helper: format DateTime to a lexicographically-sortable ISO string.
// Adjust this to match your actual stored string format exactly.
  String _toIsoDateString(DateTime dt) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${dt.year}-${two(dt.month)}-${two(dt.day)}T${two(dt.hour)}:${two(dt.minute)}:${two(dt.second)}';
  }

  Future<void> fetchCashierSettlementReportAlgolia({
    String? regionId,
    String? routeNo,
    String? staffJobRole,
    String? staffId,
    String? cashierId,
    DateTime? singleDate,
    DateTime? selectedMonth,
  }) async {
    try {
      hasInitialDataFetch = true;
      notifyListeners();
      print("Fetching settlement via Algolia...");
      print(cashierId);
      final filterableFields = {
        'REGION_ID': (regionId == null || regionId == "All") ? null : regionId,
        'ROUTE_NUMBER': (routeNo == null || routeNo == "") ? null : routeNo,
        'STAFF_JOB_ROLE':
            (staffJobRole == null || staffJobRole == "") ? null : staffJobRole,
        'STAFF_ID': (staffId == null || staffId == "") ? null : staffId,
        'CASHIER_ID': (cashierId == null || cashierId == "") ? null : cashierId,
      };

      List<String> filtersList = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      // if (singleDate != null && selectedMonth == null) {
      if (startSettlementDate != null && endSettlementDate != null) {
        final start = DateTime(startSettlementDate!.year,
            startSettlementDate!.month, startSettlementDate!.day, 0, 0, 0);
        final end = DateTime(endSettlementDate!.year, endSettlementDate!.month,
            endSettlementDate!.day, 23, 59, 59);

        filtersList.add(
            'ADDED_DATE:${start.millisecondsSinceEpoch} TO ${end.millisecondsSinceEpoch}');
      } else {
        // 🔹 Default: last 6 months
        final now = DateTime.now();

        final sixMonthsAgo = DateTime(
          now.year,
          now.month - 6,
          now.day,
          0,
          0,
          0,
        );

        final end = DateTime(
          now.year,
          now.month,
          now.day,
          23,
          59,
          59,
        );

        filtersList.add(
          'ADDED_DATE:${sixMonthsAgo.millisecondsSinceEpoch} TO ${end.millisecondsSinceEpoch}',
        );
      }

      // else if (selectedMonth != null) {
      //   final start = DateTime(selectedMonth.year, selectedMonth.month, 1, 0, 0, 0);
      //
      //   final end = DateTime(selectedMonth.year, selectedMonth.month + 1, 1)
      //       .subtract(const Duration(milliseconds: 1));
      //
      //   filtersList.add(
      //       'ADDED_DATE:${start.millisecondsSinceEpoch} TO ${end.millisecondsSinceEpoch}'
      //   );
      // }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      // if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
      //   print(" No filters or queryText — skipping Algolia request.");
      //   return [];
      // }

      final searchParams = SearchForHits(
        indexName: 'cashierSettlementFilters',
        query: "", // no text search
        hitsPerPage: 10000, // fetch all
        page: 0,
        filters: filters,
      );

      SearchResponses response = await cashSettlementFilter.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      print("Algolia settlements found: ${hits.length}");

      settlementReportList = hits.map((hit) {
        final map = Map<String, dynamic>.from(hit);

        return SettlementReportClass.fromJson(map);
      }).toList();

      filteredSettlementReport = settlementReportList;

      clearCreditSettlementSearch();
      hasInitialDataFetch = false;
      notifyListeners();
    } catch (e, st) {
      print("Error in fetchSettlementReportAlgolia: $e\n$st");
      settlementReportList = [];
      hasInitialDataFetch = false;
      notifyListeners();
    }
  }

  static final SearchClient cashSettlementFilter = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: '1324b961eba13b8808b7cc90d93d7961',
  );

  void refreshSettlement() {
    selectedRoute = null;
    selectedRegionId = null;
    selectedRegionName = null;
    selectedJobRoll = null;
    selectedStaffId = null;
    selectedStaff = null;
    selectedCashier = null;
    staffController.clear();
    routeController.clear();
    staffListByRole = [];
    selectedCityRegion = 'All';
    startSettlementDate = null;
    endSettlementDate = null;
    selectedToDate = null;
    toDateController.text = "Select Date";
    selectedMonth = null;
    settlementCurrentPageIndex = 0;
    settlementPages.clear();
    settlementLastDocument = null;
    settlementDocCount = 0;
    creditCurrentPageIndex = 0;
    creditPages.clear();
    creditLastDocument = null;
    creditDocCount = 0;
    notifyListeners();
  }

  void setDefaultTodayDateCredit() {
    final today = DateTime.now();
    startSettlementDate = DateTime(today.year, today.month, today.day);
    endSettlementDate = DateTime(today.year, today.month, today.day);
  }

  // --- Credit Settlement Pagination State ---
  int creditPageSize = 50;
  int creditCurrentPageIndex = 0;
  List<List<DocumentSnapshot>> creditPages = [];
  DocumentSnapshot? creditLastDocument;
  int creditDocCount = 0;

  // --- Credit Settlement Excel Download State ---
  bool _isDownloadingCreditSettlementExcel = false;
  bool get isDownloadingCreditSettlementExcel =>
      _isDownloadingCreditSettlementExcel;
  double _creditSettlementExcelProgress = 0.0;
  double get creditSettlementExcelProgress => _creditSettlementExcelProgress;

  String? _currentCreditRegionId;
  String? _currentCreditRouteNo;
  String? _currentCreditStaffJobRole;
  String? _currentCreditStaffId;
  String? _currentCreditCashierId;
  DateTime? _currentCreditStartDate;
  DateTime? _currentCreditEndDate;

  Query<Map<String, dynamic>> _buildCreditSettlementBaseQuery() {
    Query<Map<String, dynamic>> query = FirebaseFirestore.instance
        .collection('CREDIT_SETTLEMENT')
        .where('TYPE', isEqualTo: 'SETTLED');

    if (_currentCreditRouteNo != null &&
        _currentCreditRouteNo!.isNotEmpty &&
        _currentCreditRouteNo != "All" &&
        _currentCreditRouteNo != "Select Routes" &&
        _currentCreditRouteNo != "Route") {
      query = query.where('ROUTE_NUMBER', arrayContains: _currentCreditRouteNo);
    }

    if (_currentCreditStaffJobRole != null &&
        _currentCreditStaffJobRole!.isNotEmpty &&
        _currentCreditStaffJobRole != "All" &&
        _currentCreditStaffJobRole != "Staff Type") {
      final roleLower = _currentCreditStaffJobRole!.toLowerCase().trim();
      if (roleLower == 'executive' || roleLower == 'sales executive') {
        query = query.where('STAFF_JOB_ROLE', whereIn: [
          'Sales Executive',
          'Executive',
          'sales executive',
          'executive'
        ]);
      } else if (roleLower == 'salesman' || roleLower == 'sales man') {
        query = query.where('STAFF_JOB_ROLE',
            whereIn: ['Salesman', 'Sales Man', 'salesman', 'sales man']);
      } else if (roleLower == 'driver') {
        query = query.where('STAFF_JOB_ROLE', whereIn: ['Driver', 'driver']);
      } else if (roleLower == 'cashier') {
        query = query.where('STAFF_JOB_ROLE', whereIn: ['Cashier', 'cashier']);
      } else {
        query = query.where('STAFF_JOB_ROLE',
            isEqualTo: _currentCreditStaffJobRole);
      }
    }

    if (_currentCreditStaffId != null &&
        _currentCreditStaffId!.isNotEmpty &&
        _currentCreditStaffId != "All") {
      query = query.where('STAFF_ID', isEqualTo: _currentCreditStaffId);
    }

    if (_currentCreditCashierId != null &&
        _currentCreditCashierId!.isNotEmpty &&
        _currentCreditCashierId != "All" &&
        _currentCreditCashierId != "Select Cashier") {
      query = query.where('CASHIER_ID', isEqualTo: _currentCreditCashierId);
    }

    if (_currentCreditStartDate != null && _currentCreditEndDate != null) {
      final startStr =
          "${_currentCreditStartDate!.year}-${_currentCreditStartDate!.month.toString().padLeft(2, '0')}-${_currentCreditStartDate!.day.toString().padLeft(2, '0')} 00:00:00";
      final endStr =
          "${_currentCreditEndDate!.year}-${_currentCreditEndDate!.month.toString().padLeft(2, '0')}-${_currentCreditEndDate!.day.toString().padLeft(2, '0')} 23:59:59";
      query = query
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);
    }

    query = query.orderBy('ADDED_BY_DATE', descending: true);
    return query;
  }

  void _processFetchedCreditDocs(List<DocumentSnapshot> docs) {
    creditSettlementReportList = docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      return SettlementReportClass.fromJson(data);
    }).toList();
    filteredCreditReport = List.from(creditSettlementReportList);
    baseFilteredList = List.from(creditSettlementReportList);
    clearCreditSettlementSearch();
  }

  Future<void> fetchCreditSettlementReportFirestore({
    String? regionId,
    String? routeNo,
    String? staffJobRole,
    String? staffId,
    String? cashierId,
    DateTime? singleDate,
    DateTime? selectedMonth,
    BuildContext? context,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditSettlementReportFirestore',
    );
    print("🔥 [FM Telemetry] fetchCreditSettlementReportFirestore started");
    try {
      hasInitialDataFetchCredit = true;
      notifyListeners();

      _currentCreditRegionId = regionId;
      _currentCreditRouteNo = routeNo;
      _currentCreditStaffJobRole = staffJobRole;
      _currentCreditStaffId = staffId;
      _currentCreditCashierId = cashierId;

      if (startSettlementDate != null && endSettlementDate != null) {
        _currentCreditStartDate = startSettlementDate;
        _currentCreditEndDate = endSettlementDate;
      } else if (singleDate != null) {
        _currentCreditStartDate = singleDate;
        _currentCreditEndDate = singleDate;
      } else if (selectedMonth != null) {
        _currentCreditStartDate =
            DateTime(selectedMonth.year, selectedMonth.month, 1);
        final lastDay =
            DateTime(selectedMonth.year, selectedMonth.month + 1, 0).day;
        _currentCreditEndDate =
            DateTime(selectedMonth.year, selectedMonth.month, lastDay);
      } else {
        _currentCreditStartDate = null;
        _currentCreditEndDate = null;
      }

      // Reset pagination state
      creditPages.clear();
      creditCurrentPageIndex = 0;
      creditLastDocument = null;

      session.trackQuery('CREDIT_SETTLEMENT', 'regionId: $regionId');
      final baseQuery = _buildCreditSettlementBaseQuery();

      // Count total matching documents
      try {
        final countSnapshot =
            await baseQuery.count().get(source: AggregateSource.server);
        creditDocCount = countSnapshot.count ?? 0;
      } catch (countError) {
        debugPrint("Credit Count query error: $countError");
        creditDocCount = 0;
      }

      // Fetch Page 1 (limit 100)
      final snapshot = await baseQuery.limit(creditPageSize).get();

      if (snapshot.docs.isNotEmpty) {
        creditPages.add(snapshot.docs);
        creditLastDocument = snapshot.docs.last;
        _processFetchedCreditDocs(snapshot.docs);
      } else {
        creditSettlementReportList = [];
        filteredCreditReport = [];
        baseFilteredList = [];
      }

      getCreditSettlementCardTotals(
        fromDate: _currentCreditStartDate,
        toDate: _currentCreditEndDate,
        regionId: regionId,
      );
      print(
          "✅ [FM Telemetry] fetchCreditSettlementReportFirestore completed: ${creditSettlementReportList.length} items");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint(
          "❌ [FM Telemetry] Error in fetchCreditSettlementReportFirestore: $e\n$st");
      creditSettlementReportList = [];
      filteredCreditReport = [];
      baseFilteredList = [];
      showErrorSnackBar(
          context, "Error fetching credit settlement reports: $e");
    } finally {
      session.end();
      hasInitialDataFetchCredit = false;
      notifyListeners();
    }
  }

  Future<void> fetchCreditSettlementReportAtPage(int pageIndex) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditSettlementReportAtPage',
    );
    print(
        "🔥 [FM Telemetry] fetchCreditSettlementReportAtPage started (pageIndex=$pageIndex)");
    if (pageIndex < 0) return;
    final int totalPages = (creditDocCount / creditPageSize).ceil();
    if (totalPages > 0 && pageIndex >= totalPages) return;

    hasInitialDataFetchCredit = true;
    notifyListeners();

    try {
      // 1. If page is already in memory cache
      if (pageIndex < creditPages.length) {
        creditCurrentPageIndex = pageIndex;
        _processFetchedCreditDocs(creditPages[pageIndex]);
        print(
            "✅ [FM Telemetry] fetchCreditSettlementReportAtPage loaded from cache (pageIndex=$pageIndex)");
        return;
      }

      // 2. Fetch pages sequentially up to pageIndex
      for (int i = creditPages.length; i <= pageIndex; i++) {
        if (creditLastDocument == null && creditPages.isNotEmpty) break;

        Query<Map<String, dynamic>> query =
            _buildCreditSettlementBaseQuery().limit(creditPageSize);
        if (creditLastDocument != null) {
          query = query.startAfterDocument(creditLastDocument!);
        }

        final snapshot = await query.get();
        if (snapshot.docs.isNotEmpty) {
          creditPages.add(snapshot.docs);
          creditLastDocument = snapshot.docs.last;
        } else {
          break;
        }
      }

      if (pageIndex < creditPages.length) {
        creditCurrentPageIndex = pageIndex;
        _processFetchedCreditDocs(creditPages[pageIndex]);
      }
      print(
          "✅ [FM Telemetry] fetchCreditSettlementReportAtPage completed: page $pageIndex");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint(
          "❌ [FM Telemetry] Error in fetchCreditSettlementReportAtPage: $e\n$st");
    } finally {
      hasInitialDataFetchCredit = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchCreditSettlementReportAlgolia({
    String? regionId,
    String? routeNo,
    String? staffJobRole,
    String? staffId,
    String? cashierId,
    DateTime? singleDate,
    DateTime? selectedMonth,
  }) async {
    try {
      hasInitialDataFetchCredit = true;
      notifyListeners();

      debugPrint("Fetching CREDIT settlement via Algolia...");

      final filterableFields = {
        'REGION_ID': (regionId == null || regionId == "All") ? null : regionId,
        'STAFF_ROUTE': (routeNo == null || routeNo == "") ? null : routeNo,
        'STAFF_JOB_ROLE':
            (staffJobRole == null || staffJobRole == "") ? null : staffJobRole,
        'STAFF_ID': (staffId == null || staffId == "") ? null : staffId,
        'CASHIER_ID': (cashierId == null || cashierId == "") ? null : cashierId,
        'TYPE': 'SETTLED',
      };

      List<String> filtersList = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      // if (singleDate != null && selectedMonth == null) {
      if (startSettlementDate != null && endSettlementDate != null) {
        final start = DateTime(startSettlementDate!.year,
            startSettlementDate!.month, startSettlementDate!.day, 0, 0, 0);
        final end = DateTime(endSettlementDate!.year, endSettlementDate!.month,
            endSettlementDate!.day, 23, 59, 59);

        filtersList.add(
            'SETTLEMENT_DATE:${start.millisecondsSinceEpoch} TO ${end.millisecondsSinceEpoch}');
        // }else {
        //   // 🔹 Default: last 6 months
        //   final now = DateTime.now();
        //
        //   final sixMonthsAgo = DateTime(
        //     now.year,
        //     now.month - 6,
        //     now.day,
        //     0, 0, 0,
        //   );
        //
        //   final end = DateTime(
        //     now.year,
        //     now.month,
        //     now.day,
        //     23, 59, 59,
        //   );
        //
        //   filtersList.add(
        //     'SETTLEMENT_DATE:${sixMonthsAgo.millisecondsSinceEpoch} TO ${end.millisecondsSinceEpoch}',
        //   );
        // }
      } else {
        // ✅ Default: today only
        final now = DateTime.now();
        final todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
        final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);

        filtersList.add(
          'ADDED_DATE:${todayStart.millisecondsSinceEpoch} TO ${todayEnd.millisecondsSinceEpoch}',
        );
      }

      // if (selectedMonth != null) {
      //   final start =
      //   DateTime(selectedMonth.year, selectedMonth.month, 1, 0, 0, 0);
      //
      //   final end = DateTime(selectedMonth.year, selectedMonth.month + 1, 1)
      //       .subtract(const Duration(milliseconds: 1));
      //
      //   filtersList.add(
      //     'SETTLEMENT_DATE:${start.millisecondsSinceEpoch} TO ${end.millisecondsSinceEpoch}',
      //   );
      // }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      final searchParams = SearchForHits(
        indexName: 'creditSettlementFilters',
        query: "",
        hitsPerPage: 10000,
        page: 0,
        filters: filters,
      );

      SearchResponses response = await creditSettlementFilter.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      debugPrint("Algolia CREDIT settlements found: ${hits.length}");

      creditSettlementReportList = hits.map((hit) {
        final map = Map<String, dynamic>.from(hit);
        return SettlementReportClass.fromJson(map);
      }).toList();

      filteredCreditReport = creditSettlementReportList;
      baseFilteredList = creditSettlementReportList;

      clearCreditSettlementSearch();
      getCreditSettlementCardTotals(
        fromDate: startSettlementDate,
        toDate: endSettlementDate,
        regionId: regionId,
      );

      hasInitialDataFetchCredit = false;
      notifyListeners();
    } catch (e, st) {
      debugPrint("Error in fetchCreditSettlementReportAlgolia: $e\n$st");
      creditSettlementReportList = [];
      filteredCreditReport = [];
      baseFilteredList = [];
      hasInitialDataFetchCredit = false;
      notifyListeners();
    }
  }

  static final SearchClient creditSettlementFilter = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: '280dc282839b77d064c967cec936b90c',
  );

  /// Date Filtter for Settlemnt .....

  DateTime? selectedSettlementDate;
  TextEditingController settlementDateController = TextEditingController();

  void filterSettlementByDate() {
    if (selectedSettlementDate == null) {
      filteredSettlementReport = List.from(settlementReportList);
    } else {
      filteredSettlementReport = settlementReportList.where((settlement) {
        DateTime settlementDate = settlement.addedDate ?? DateTime.now();

        bool matches = settlementDate.year == selectedSettlementDate!.year &&
            settlementDate.month == selectedSettlementDate!.month &&
            settlementDate.day == selectedSettlementDate!.day;
        return matches;
      }).toList();
    }

    if (creditSearchQuery.isNotEmpty) {
      searchCreditSettlements(creditSearchQuery);
    } else {
      notifyListeners();
    }
  }

  Future<void> selectSettlementDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedSettlementDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      selectedSettlementDate = picked;
      settlementDateController.text =
          "${picked.day}/${picked.month}/${picked.year}";

      if (settlementReportList.isEmpty) {
        await fetchSettlementReport();
      }

      filterSettlementByDate();
    }
  }

  void clearSettlementDateFilter() {
    selectedSettlementDate = null;
    settlementDateController.clear();
    filteredSettlementReport = List.from(settlementReportList);
    notifyListeners();
  }

  TextEditingController searchSettlementController = TextEditingController();

  void clearSettlementSearchForSettlement() {
    creditSearchQuery = '';
    creditSearchController.clear();
    filterSettlementByDate();
  }

  /// pdf and Exel for Rute.....

  Future<void> downloadRouteReportPDF(
      BuildContext context, FinanaceManagerMainProvider provider) async {
    if (provider.filteredSettlements == null ||
        provider.filteredSettlements!.isEmpty) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("Route Report data is not available"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("Ok"),
              )
            ],
          );
        },
      );
      return;
    }

    try {
      final pdf = pw.Document();

      // Calculate totals
      double totalReceivedAmount = provider.filteredSettlements!.fold(
          0.0, (sum, item) => sum + (item.cashReceived?.toDouble() ?? 0.0));
      double totalCreditAmount = provider.filteredSettlements!.fold(
          0.0, (sum, item) => sum + (item.pendingAmount?.toDouble() ?? 0.0));
      double grandTotal = totalReceivedAmount + totalCreditAmount;

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4.landscape,
          margin: pw.EdgeInsets.all(20),
          build: (pw.Context context) {
            return [
              // Header Title
              pw.Center(
                child: pw.Text(
                  'Finance Route Report',
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 10),

              pw.Text(
                'Generated Date: ${DateFormat('dd-MM-yyyy HH:mm').format(DateTime.now())}',
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.SizedBox(height: 20),

              // Summary Section
              pw.Text(
                'SUMMARY',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),

              // Summary Table
              pw.Table(
                border: pw.TableBorder.all(),
                columnWidths: {
                  0: pw.FlexColumnWidth(2),
                  1: pw.FlexColumnWidth(1.5),
                },
                children: [
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.grey300),
                    children: [
                      pw.Padding(
                        padding: pw.EdgeInsets.all(8),
                        child: pw.Text('Description',
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      ),
                      pw.Padding(
                        padding: pw.EdgeInsets.all(8),
                        child: pw.Text('Amount (AED)',
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      ),
                    ],
                  ),
                  pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text('Total Received Amount')),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(NumberFormat("#,##0.00")
                              .format(totalReceivedAmount))),
                    ],
                  ),
                  pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text('Total Credit Amount')),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(NumberFormat("#,##0.00")
                              .format(totalCreditAmount))),
                    ],
                  ),
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.blue100),
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text('Grand Total',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(
                              NumberFormat("#,##0.00").format(grandTotal),
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold))),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 20),

              // Detailed Records Table
              pw.Text(
                'DETAILED RECORDS',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),

              // Main Data Table
              pw.Table(
                border: pw.TableBorder.all(),
                columnWidths: {
                  0: pw.FlexColumnWidth(0.8), // Sl No
                  1: pw.FlexColumnWidth(1.5), // Routes
                  2: pw.FlexColumnWidth(1.8), // Staff
                  3: pw.FlexColumnWidth(1.5), // Received Amount
                  4: pw.FlexColumnWidth(1.5), // Credit Amount
                  5: pw.FlexColumnWidth(1.5), // Received by
                },
                children: [
                  // Header Row
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.blue100),
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child: pw.Text('Sl No',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 11))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child: pw.Text('Routes',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 11))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child: pw.Text('Staff',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 11))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child: pw.Text('Received Amount',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 11))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child: pw.Text('Credit Amount',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 11))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child: pw.Text('Received by',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 11))),
                    ],
                  ),
                  // Data Rows
                  ...List.generate(provider.filteredSettlements!.length,
                      (index) {
                    final settlement = provider.filteredSettlements![index];
                    return pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color:
                            index.isEven ? PdfColors.white : PdfColors.grey50,
                      ),
                      children: [
                        pw.Padding(
                            padding: pw.EdgeInsets.all(6),
                            child: pw.Text((index + 1).toString(),
                                style: pw.TextStyle(fontSize: 10))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(6),
                            child: pw.Text(
                              settlement.routeNumber.isNotEmpty
                                  ? "Route ${settlement.routeNumber.join(', ')}"
                                  : "No Route",
                              style: pw.TextStyle(fontSize: 10),
                            )),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(6),
                            child: pw.Text(settlement.staffName ?? '',
                                style: pw.TextStyle(fontSize: 10))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(6),
                            child: pw.Text(
                                '${settlement.cashReceived?.toStringAsFixed(1) ?? '0.0'} AED',
                                style: pw.TextStyle(fontSize: 10))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(6),
                            child: pw.Text(
                                '${settlement.pendingAmount?.toStringAsFixed(1) ?? '0.0'} AED',
                                style: pw.TextStyle(fontSize: 10))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(6),
                            child: pw.Text(settlement.cashier ?? '',
                                style: pw.TextStyle(fontSize: 10))),
                      ],
                    );
                  }),
                  // Footer/Total Row
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.blue100),
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child: pw.Text('TOTAL',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 11))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child:
                              pw.Text('', style: pw.TextStyle(fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child:
                              pw.Text('', style: pw.TextStyle(fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child: pw.Text(
                              '${NumberFormat("#,##0.00").format(totalReceivedAmount)} AED',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 11))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child: pw.Text(
                              '${NumberFormat("#,##0.00").format(totalCreditAmount)} AED',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 11))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(6),
                          child:
                              pw.Text('', style: pw.TextStyle(fontSize: 10))),
                    ],
                  ),
                ],
              ),
            ];
          },
        ),
      );

      final bytes = await pdf.save();
      // if (kIsWeb) {
      //   final blob = html.Blob([bytes], 'application/pdf');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //
      //   try {
      //     final anchor = html.document.createElement('a') as html.AnchorElement
      //       ..href = url
      //       ..style.display = 'none'
      //       ..download = "route_report_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf";
      //
      //     html.document.body?.append(anchor);
      //     anchor.click();
      //     anchor.remove();
      //   } catch (e) {
      //     print('Download approach 1 failed: $e');
      //     html.window.open(url, "_blank");
      //
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(
      //         content: Text("PDF opened in a new tab. Please save manually."),
      //         duration: Duration(seconds: 5),
      //       ),
      //     );
      //   }
      //
      //   Future.delayed(Duration(seconds: 5), () {
      //     html.Url.revokeObjectUrl(url);
      //   });
      // }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Route Report PDF successfully downloaded!"),
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e) {
      print('Error generating PDF: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating PDF: $e"),
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  Future<void> downloadRouteReportExcel(
      BuildContext context, FinanaceManagerMainProvider provider) async {
    if (provider.filteredSettlements == null ||
        provider.filteredSettlements!.isEmpty) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("Route Report data is not available"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              ),
            ],
          );
        },
      );
      return;
    }

    try {
      // Create Excel workbook
      final excel.Workbook workbook = excel.Workbook();
      final excel.Worksheet worksheet = workbook.worksheets[0];
      worksheet.name = 'Route Report';

      int currentRow = 1;

      // Title
      worksheet.getRangeByIndex(currentRow, 1, currentRow, 6).merge();
      worksheet.getRangeByIndex(currentRow, 1).setText('Finance Route Report');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.fontSize = 16;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.hAlign =
          excel.HAlignType.center;
      currentRow += 2;

      // Generated Date
      worksheet.getRangeByIndex(currentRow, 1).setText(
          'Generated Date: ${DateFormat('dd-MM-yyyy HH:mm').format(DateTime.now())}');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      currentRow += 2;

      // Calculate totals
      double totalReceivedAmount = provider.filteredSettlements!.fold(
          0.0, (sum, item) => sum + (item.cashReceived?.toDouble() ?? 0.0));
      double totalCreditAmount = provider.filteredSettlements!.fold(
          0.0, (sum, item) => sum + (item.pendingAmount?.toDouble() ?? 0.0));
      double grandTotal = totalReceivedAmount + totalCreditAmount;

      // Summary Section
      worksheet.getRangeByIndex(currentRow, 1).setText('SUMMARY');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.fontSize = 14;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.backColor = '#D3D3D3';
      currentRow += 1;

      // Summary Headers
      worksheet.getRangeByIndex(currentRow, 1).setText('Description');
      worksheet.getRangeByIndex(currentRow, 2).setText('Amount (AED)');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 2).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.backColor = '#E6E6E6';
      worksheet.getRangeByIndex(currentRow, 2).cellStyle.backColor = '#E6E6E6';
      currentRow += 1;

      // Summary Data
      final summaryData = [
        [
          'Total Received Amount',
          NumberFormat("#,##0.00").format(totalReceivedAmount)
        ],
        [
          'Total Credit Amount',
          NumberFormat("#,##0.00").format(totalCreditAmount)
        ],
        ['Grand Total', NumberFormat("#,##0.00").format(grandTotal)],
      ];

      for (int i = 0; i < summaryData.length; i++) {
        List<String> rowData = summaryData[i];
        for (int col = 0; col < rowData.length; col++) {
          worksheet.getRangeByIndex(currentRow, col + 1).setText(rowData[col]);
          if (col == 1) {
            worksheet.getRangeByIndex(currentRow, col + 1).cellStyle.hAlign =
                excel.HAlignType.right;
          }
          // Highlight Grand Total row
          if (i == 2) {
            worksheet.getRangeByIndex(currentRow, col + 1).cellStyle.bold =
                true;
            worksheet.getRangeByIndex(currentRow, col + 1).cellStyle.backColor =
                '#CCE5FF';
          }
        }
        currentRow += 1;
      }

      currentRow += 2;

      // Detailed Records Section
      worksheet.getRangeByIndex(currentRow, 1).setText('DETAILED RECORDS');
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.fontSize = 14;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.bold = true;
      worksheet.getRangeByIndex(currentRow, 1).cellStyle.backColor = '#D3D3D3';
      currentRow += 1;

      // Table Headers
      final headers = [
        'Sl No',
        'Routes',
        'Staff',
        'Received Amount',
        'Credit Amount',
        'Received by'
      ];

      for (int col = 0; col < headers.length; col++) {
        worksheet.getRangeByIndex(currentRow, col + 1).setText(headers[col]);
        worksheet.getRangeByIndex(currentRow, col + 1).cellStyle.bold = true;
        worksheet.getRangeByIndex(currentRow, col + 1).cellStyle.backColor =
            '#E6E6E6';
      }
      currentRow += 1;

      // Table Data
      for (int index = 0;
          index < provider.filteredSettlements!.length;
          index++) {
        final settlement = provider.filteredSettlements![index];

        final rowData = [
          (index + 1).toString(),
          settlement.routeNumber.isNotEmpty
              ? "Route ${settlement.routeNumber.join(', ')}"
              : "No Route",
          settlement.staffName ?? '',
          '${settlement.cashReceived?.toStringAsFixed(1) ?? '0.0'} AED',
          '${settlement.pendingAmount?.toStringAsFixed(1) ?? '0.0'} AED',
          settlement.cashier ?? '',
        ];

        for (int col = 0; col < rowData.length; col++) {
          worksheet.getRangeByIndex(currentRow, col + 1).setText(rowData[col]);
          // Right align amount columns
          if (col == 3 || col == 4) {
            worksheet.getRangeByIndex(currentRow, col + 1).cellStyle.hAlign =
                excel.HAlignType.right;
          }
        }
        currentRow += 1;
      }

      // Total Row
      final totalRowData = [
        'TOTAL',
        '',
        '',
        '${NumberFormat("#,##0.00").format(totalReceivedAmount)} AED',
        '${NumberFormat("#,##0.00").format(totalCreditAmount)} AED',
        ''
      ];

      for (int col = 0; col < totalRowData.length; col++) {
        worksheet
            .getRangeByIndex(currentRow, col + 1)
            .setText(totalRowData[col]);
        worksheet.getRangeByIndex(currentRow, col + 1).cellStyle.bold = true;
        worksheet.getRangeByIndex(currentRow, col + 1).cellStyle.backColor =
            '#D3D3D3';
        // Right align amount columns
        if (col == 3 || col == 4) {
          worksheet.getRangeByIndex(currentRow, col + 1).cellStyle.hAlign =
              excel.HAlignType.right;
        }
      }

      // Auto-fit columns
      for (int i = 1; i <= headers.length; i++) {
        worksheet.autoFitColumn(i);
      }

      // Save Excel file
      final List<int> bytes = workbook.saveAsStream();
      workbook.dispose();

      // if (kIsWeb) {
      //   final blob = html.Blob([bytes], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //
      //   try {
      //     final anchor = html.document.createElement('a') as html.AnchorElement
      //       ..href = url
      //       ..style.display = 'none'
      //       ..download = "route_report_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx";
      //
      //     html.document.body?.append(anchor);
      //     anchor.click();
      //     anchor.remove();
      //   } catch (e) {
      //     print('Download approach 1 failed: $e');
      //     html.window.open(url, "_blank");
      //
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(
      //         content: Text("Excel file opened in a new tab. Please save manually."),
      //         duration: Duration(seconds: 5),
      //       ),
      //     );
      //   }
      //
      //   Future.delayed(Duration(seconds: 5), () {
      //     html.Url.revokeObjectUrl(url);
      //   });
      // }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Route Report Excel successfully downloaded!"),
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e) {
      print('Error generating Excel: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating Excel: $e"),
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  /// Search settlement Report......

  void searchCreditSettlements(String query) {
    creditSearchQuery = query.toLowerCase();
    if (creditSearchQuery.isEmpty) {
      filteredSettlementReport = List.from(settlementReportList);
    } else {
      filteredSettlementReport = settlementReportList.where((settlement) {
        final routeNumber =
            settlement.routeNumber?.join(", ").toLowerCase() ?? '';
        final cashier = settlement.cashier?.toLowerCase() ?? '';
        return routeNumber.contains(creditSearchQuery) ||
            cashier.contains(creditSearchQuery);
      }).toList();
    }
    sortCreditSettlements();
    notifyListeners();
  }

  void clearCreditSettlementSearch() {
    creditSearchQuery = '';
    creditSearchController.clear();
    filteredSettlementReport = List.from(settlementReportList);
    sortCreditSettlements();
    notifyListeners();
  }

  void sortCreditSettlements() {
    filteredSettlementReport.sort((a, b) {
      final timeA = a.addedTime ?? '';
      final timeB = b.addedTime ?? '';
      return isSortAscending ? timeA.compareTo(timeB) : timeB.compareTo(timeA);
    });
    notifyListeners();
  }

  void toggleSortOrder() {
    isSortAscending = !isSortAscending;
    sortCreditSettlements();
    notifyListeners();
  }

  /// exel and pdf For Settlement Report.......

  Future<void> downloadSettlementReportPDF(
      BuildContext context, FinanaceManagerMainProvider provider) async {
    if (provider.filteredSettlementReport.isEmpty) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("Settlement Report data is not available"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("Ok"),
              )
            ],
          );
        },
      );
      return;
    }

    try {
      final pdf = pw.Document();

      double totalSalesByCard = provider.filteredSettlementReport.fold(
          0.0, (sum, item) => sum + (item.salesByCard?.toDouble() ?? 0.0));
      double totalSalesByCredit = provider.filteredSettlementReport.fold(
          0.0, (sum, item) => sum + (item.salesByCredit?.toDouble() ?? 0.0));
      double totalSalesByCash = provider.filteredSettlementReport.fold(
          0.0, (sum, item) => sum + (item.salesByCash?.toDouble() ?? 0.0));
      double totalCredit = provider.filteredSettlementReport.fold(
          0.0, (sum, item) => sum + (item.creditAmount?.toDouble() ?? 0.0));

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4.landscape,
          margin: pw.EdgeInsets.all(20),
          build: (pw.Context context) {
            return [
              // Header Title
              pw.Center(
                child: pw.Text(
                  'Finance Settlement Report',
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 10),

              pw.Text(
                'Generated Date: ${DateFormat('dd-MM-yyyy HH:mm').format(DateTime.now())}',
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.SizedBox(height: 20),

              // Summary Section
              pw.Text(
                'SUMMARY',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),

              // Summary Table
              pw.Table(
                border: pw.TableBorder.all(),
                columnWidths: {
                  0: pw.FlexColumnWidth(2),
                  1: pw.FlexColumnWidth(1.5),
                },
                children: [
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.grey300),
                    children: [
                      pw.Padding(
                        padding: pw.EdgeInsets.all(8),
                        child: pw.Text('Description',
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      ),
                      pw.Padding(
                        padding: pw.EdgeInsets.all(8),
                        child: pw.Text('Amount (AED)',
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      ),
                    ],
                  ),
                  pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text('Total Sales by Card')),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(NumberFormat("#,##0.00")
                              .format(totalSalesByCard))),
                    ],
                  ),
                  pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text('Total Corporate Customer')),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(NumberFormat("#,##0.00")
                              .format(totalSalesByCredit))),
                    ],
                  ),
                  pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text('Total Sales by Cash')),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(NumberFormat("#,##0.00")
                              .format(totalSalesByCash))),
                    ],
                  ),
                  pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text('Total Credit')),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(
                              NumberFormat("#,##0.00").format(totalCredit))),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 20),

              // Detailed Records Table
              pw.Text(
                'DETAILED RECORDS',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),

              // Main Data Table
              pw.Table(
                border: pw.TableBorder.all(),
                columnWidths: {
                  0: pw.FlexColumnWidth(0.8), // Sl No
                  1: pw.FlexColumnWidth(1.2), // Date
                  2: pw.FlexColumnWidth(1), // Time
                  3: pw.FlexColumnWidth(1), // Route
                  4: pw.FlexColumnWidth(1.2), // Cashier
                  5: pw.FlexColumnWidth(1.5), // Staff
                  6: pw.FlexColumnWidth(1.3), // Sales by Card
                  7: pw.FlexColumnWidth(1.5), // Corporate Customer
                  8: pw.FlexColumnWidth(1.3), // Sales by Cash
                  9: pw.FlexColumnWidth(1), // Credit
                  10: pw.FlexColumnWidth(1.2), // Credit Party
                },
                children: [
                  // Header Row
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.blue100),
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Sl No',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Date',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Time',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Route',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Cashier',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Staff',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Sales by Card',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Corporate Customer',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Sales by Cash',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Credit',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Credit Party',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                    ],
                  ),
                  // Data Rows
                  ...List.generate(provider.filteredSettlementReport.length,
                      (index) {
                    final settlement = provider.filteredSettlementReport[index];
                    return pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color:
                            index.isEven ? PdfColors.white : PdfColors.grey50,
                      ),
                      children: [
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text((index + 1).toString(),
                                style: pw.TextStyle(fontSize: 9))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(
                              settlement.addedDate != null
                                  ? provider.outputDateFormat
                                      .format(settlement.addedDate!)
                                  : '',
                              style: pw.TextStyle(fontSize: 9),
                            )),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(settlement.addedTime ?? '',
                                style: pw.TextStyle(fontSize: 9))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(
                                settlement.routeNumber?.join(", ") ?? '',
                                style: pw.TextStyle(fontSize: 9))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(settlement.cashier ?? '',
                                style: pw.TextStyle(fontSize: 9))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(settlement.staffName ?? '',
                                style: pw.TextStyle(fontSize: 9))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(
                                '${settlement.salesByCard ?? 0} AED (${settlement.salesByCardCount ?? 0})',
                                style: pw.TextStyle(fontSize: 9))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(
                                '${settlement.salesByCredit ?? 0} AED (${settlement.salesByCreditCount ?? 0})',
                                style: pw.TextStyle(fontSize: 9))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(
                                '${settlement.salesByCash ?? 0} AED (${settlement.salesByCashCount ?? 0})',
                                style: pw.TextStyle(fontSize: 9))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(
                                '${settlement.pendingAmount ?? 0} AED',
                                style: pw.TextStyle(fontSize: 9))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(settlement.cashier ?? '',
                                style: pw.TextStyle(fontSize: 9))),
                      ],
                    );
                  }),
                  // Footer/Total Row
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.blue100),
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('TOTAL',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text(
                              '${NumberFormat("#,##0.00").format(totalSalesByCard)} AED',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text(
                              '${NumberFormat("#,##0.00").format(totalSalesByCredit)} AED',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text(
                              '${NumberFormat("#,##0.00").format(totalSalesByCash)} AED',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text(
                              '${NumberFormat("#,##0.00").format(totalCredit)} AED',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                    ],
                  ),
                ],
              ),
            ];
          },
        ),
      );

      final bytes = await pdf.save();
      // if (kIsWeb) {
      //   final blob = html.Blob([bytes], 'application/pdf');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //
      //   try {
      //     final anchor = html.document.createElement('a') as html.AnchorElement
      //       ..href = url
      //       ..style.display = 'none'
      //       ..download = "settlement_report_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf";
      //
      //     html.document.body?.append(anchor);
      //     anchor.click();
      //     anchor.remove();
      //   } catch (e) {
      //     print('Download approach 1 failed: $e');
      //     html.window.open(url, "_blank");
      //
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(
      //         content: Text("PDF opened in a new tab. Please save manually."),
      //         duration: Duration(seconds: 5),
      //       ),
      //     );
      //   }
      //
      //   Future.delayed(Duration(seconds: 5), () {
      //     html.Url.revokeObjectUrl(url);
      //   });
      // }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Settlement Report PDF successfully downloaded!"),
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e) {
      print('Error generating PDF: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating PDF: $e"),
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  Future<void> downloadSettlementReportExcel(BuildContext context,
      [FinanaceManagerMainProvider? provider]) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadSettlementReportExcel',
    );
    print("🔥 [FM Telemetry] downloadSettlementReportExcel started");
    if (_isDownloadingSettlementExcel) return;

    try {
      _isDownloadingSettlementExcel = true;
      _settlementExcelProgress = 0.0;
      notifyListeners();

      final queryParams = <String, String>{};

      void addIfPresent(String key, String? value,
          {List<String>? placeholders}) {
        if (value != null && value.trim().isNotEmpty) {
          final v = value.trim();
          if (placeholders == null || !placeholders.contains(v)) {
            queryParams[key] = v;
          }
        }
      }

      final effectiveRegion = (_currentSettlementRegionId != null &&
              _currentSettlementRegionId!.isNotEmpty)
          ? _currentSettlementRegionId
          : selectedRegionId;
      addIfPresent('regionId', effectiveRegion,
          placeholders: ['All', 'Region']);

      final effectiveRoute = (_currentSettlementRouteNo != null &&
              _currentSettlementRouteNo!.isNotEmpty)
          ? _currentSettlementRouteNo
          : selectedRoute;
      addIfPresent('routeNo', effectiveRoute,
          placeholders: ['All', 'Select Routes', 'Route']);

      final effectiveStaffRole = (_currentSettlementStaffJobRole != null &&
              _currentSettlementStaffJobRole!.isNotEmpty)
          ? _currentSettlementStaffJobRole
          : selectedJobRoll;
      addIfPresent('staffJobRole', effectiveStaffRole,
          placeholders: ['All', 'Staff Type']);

      final effectiveStaffId = (_currentSettlementStaffId != null &&
              _currentSettlementStaffId!.isNotEmpty)
          ? _currentSettlementStaffId
          : selectedStaffId;
      addIfPresent('staffId', effectiveStaffId);

      final effectiveCashier = (_currentSettlementCashierId != null &&
              _currentSettlementCashierId!.isNotEmpty)
          ? _currentSettlementCashierId
          : selectedCashier?.id;
      addIfPresent('cashierId', effectiveCashier);

      if (_currentSettlementStartDate != null) {
        queryParams['startDate'] =
            DateFormat('yyyy-MM-dd').format(_currentSettlementStartDate!);
      }
      if (_currentSettlementEndDate != null) {
        queryParams['endDate'] =
            DateFormat('yyyy-MM-dd').format(_currentSettlementEndDate!);
      }

      final uri = Uri.parse('$backendUrl/api/settlement-report/excel-direct')
          .replace(queryParameters: queryParams);

      final request = http.Request('GET', uri);
      final streamedResponse = await request.send();

      if (streamedResponse.statusCode != 200) {
        throw 'Finance Settlement Report excel download failed: ${streamedResponse.statusCode}';
      }

      final contentLength = streamedResponse.contentLength;
      final bytes = <int>[];
      int downloaded = 0;

      await for (final chunk in streamedResponse.stream) {
        bytes.addAll(chunk);
        downloaded += chunk.length;
        if (contentLength != null && contentLength > 0) {
          _settlementExcelProgress = downloaded / contentLength;
          notifyListeners();
        }
      }

      final uint8ListBytes = Uint8List.fromList(bytes);

      if (kIsWeb) {
        final blob = html.Blob([
          uint8ListBytes
        ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        final url = html.Url.createObjectUrlFromBlob(blob);

        final startDateStr = _currentSettlementStartDate != null
            ? DateFormat('yyyy-MM-dd').format(_currentSettlementStartDate!)
            : 'All';
        final endDateStr = _currentSettlementEndDate != null
            ? DateFormat('yyyy-MM-dd').format(_currentSettlementEndDate!)
            : 'All';
        final fileName =
            'Finance_Settlement_Report_${startDateStr}_to_${endDateStr}.xlsx';

        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Settlement Report Excel successfully downloaded!"),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
      print("✅ [FM Telemetry] downloadSettlementReportExcel completed");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint('❌ [FM Telemetry] downloadSettlementReportExcel error: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isDownloadingSettlementExcel = false;
      notifyListeners();
      session.end();
    }
  }

  /// fetch Credit Settlement...........

  List<SettlementReportClass> creditSettlementReportList = [];
  List<SettlementReportClass> filteredCreditReport = [];
  bool hasInitialDataFetchCredit = false;
  List<SettlementReportClass> baseFilteredList = [];
  Future<void> fetchCreditSettlementReport({String? regionId}) async {
    await fetchCreditSettlementReportFirestore(regionId: regionId);
  }

  double totalCreditAmount = 0.0;
  double totalReceivedAmount = 0.0;
  double totalPendingAmount = 0.0;
  double todayCreditAmountOneDayBack = 0.0;
  Future<void> getCreditSettlementCardTotals({
    DateTime? fromDate,
    DateTime? toDate,
    String? regionId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCreditSettlementCardTotals',
    );
    print("🔥 [FM Telemetry] getCreditSettlementCardTotals started");
    try {
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      final bool isAllRegion = regionId == null || regionId == "All";
      print('getCreditSettlementCardTotals caasdsadasdalled');
      print('regionId: $regionId');
      print('isAllRegion: $isAllRegion');
      print('fromDate: $fromDate');
      print('toDate: $toDate');
      session.trackQuery('CREDIT_SETTLEMENT', 'regionId: $regionId');
      Query creditQuery = db.collection("CREDIT_SETTLEMENT");

      Query settledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      Query todayCreditQuery = db.collection("CREDIT_SETTLEMENT");

      Query cashierSettlementQuery = db.collection("CASHIER_SETTLEMENT");

      Query balanceCreditQuery = db.collection("CREDIT_SETTLEMENT");

      Query balanceSettledQuery = db
          .collection("CREDIT_SETTLEMENT")
          .where('IS_CREDIT_SETTLED', isEqualTo: "YES");

      Query balanceCashierQuery = db.collection("CASHIER_SETTLEMENT");

      if (fromDate != null && toDate != null) {
        DateTime start = DateTime(fromDate.year, fromDate.month, fromDate.day);
        DateTime end =
            DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);

        DateTime prevDayEnd =
            DateTime(start.year, start.month, start.day - 1, 23, 59, 59);
        String prevDayEndStr = formatter.format(prevDayEnd);
        String startStr = formatter.format(start);
        String endStr = formatter.format(end);

        print("Querying from: $startStr to $endStr");

        creditQuery = creditQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        settledQuery = settledQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);

        todayCreditQuery = todayCreditQuery.where('ADDED_BY_DATE',
            isLessThanOrEqualTo: prevDayEndStr);

        cashierSettlementQuery = cashierSettlementQuery
            .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
            .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);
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

        Timestamp ts = getUAETimestamp();
        DateTime uaeDate = ts.toDate();
        String uaeTodayDateStr = "${uaeDate.year}-"
            "${uaeDate.month.toString().padLeft(2, '0')}-"
            "${uaeDate.day.toString().padLeft(2, '0')}";
        String startDateStr = "${start.year}-"
            "${start.month.toString().padLeft(2, '0')}-"
            "${start.day.toString().padLeft(2, '0')}";

        final isToday = startDateStr == uaeTodayDateStr;

        if (isToday) {
          print("Balance: today date, fetch all");
          balanceCreditQuery = db.collection("CREDIT_SETTLEMENT");
          balanceSettledQuery = db
              .collection("CREDIT_SETTLEMENT")
              .where('IS_CREDIT_SETTLED', isEqualTo: "YES");
          balanceCashierQuery = db.collection("CASHIER_SETTLEMENT");
        } else {
          balanceCreditQuery = balanceCreditQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);
          balanceSettledQuery = balanceSettledQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);
          balanceCashierQuery = balanceCashierQuery
              .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)
              .where('ADDED_BY_DATE', isLessThanOrEqualTo: endStr);
          print("Balance: other date, filter applied");
        }
      } else {
        print("No date filter - fetching all");
      }

      final results = await Future.wait([
        creditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        settledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(),
        todayCreditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        cashierSettlementQuery.aggregate(sum('CREDIT_SETTLEMENT_AMOUNT')).get(),
        balanceCreditQuery.aggregate(sum('CREDIT_AMOUNT')).get(),
        balanceSettledQuery.aggregate(sum('RECEIVED_AMOUNT')).get(),
        balanceCashierQuery.aggregate(sum('CREDIT_SETTLEMENT_AMOUNT')).get(),
      ]);

      final totalCreditQuery = results[0] as AggregateQuerySnapshot;
      final totalCashQuery = results[1] as AggregateQuerySnapshot;
      final totalTodayCreditQuery = results[2] as AggregateQuerySnapshot;
      final totalCashierSettlementQuery = results[3] as AggregateQuerySnapshot;
      final balanceCreditResult = results[4] as AggregateQuerySnapshot;
      final balanceSettledResult = results[5] as AggregateQuerySnapshot;
      final balanceCashierResult = results[6] as AggregateQuerySnapshot;

      double fetchedCreditAmt = totalCreditQuery.getSum('CREDIT_AMOUNT') ?? 0;
      double totalSettleAmount = totalCashQuery.getSum('RECEIVED_AMOUNT') ?? 0;
      double fetchedTodayCredit =
          totalTodayCreditQuery.getSum('CREDIT_AMOUNT') ?? 0;
      double cashierSettlementAmt =
          totalCashierSettlementQuery.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0;
      double balanceCreditAmt =
          balanceCreditResult.getSum('CREDIT_AMOUNT') ?? 0;
      double balanceSettledAmt =
          balanceSettledResult.getSum('RECEIVED_AMOUNT') ?? 0;
      double balanceCashierAmt =
          balanceCashierResult.getSum('CREDIT_SETTLEMENT_AMOUNT') ?? 0;

      // Card 1
      totalCreditAmount = fetchedCreditAmt;
      // Card 2
      totalReceivedAmount = totalSettleAmount + cashierSettlementAmt;
      // Card 3
      totalPendingAmount =
          (balanceCreditAmt - balanceSettledAmt - balanceCashierAmt)
              .clamp(0, double.infinity);
      // Today Credit one day back
      todayCreditAmountOneDayBack = fetchedTodayCredit;

      print(
          "✅ [FM Telemetry] getCreditSettlementCardTotals completed successfully");
      notifyListeners();
    } catch (e, stack) {
      session.trackError(e.toString(), stack);
      print('❌ [FM Telemetry] Error in getCreditSettlementCardTotals: $e');
      print('STACK: $stack');
      totalCreditAmount = 0.0;
      totalReceivedAmount = 0.0;
      totalPendingAmount = 0.0;
      todayCreditAmountOneDayBack = 0.0;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  /// Date Filtter for Credit Settlement

  DateTime? selectedCreditSettlementDate;
  TextEditingController creditSettlementDateController =
      TextEditingController();

  void filterCreditSettlementByDate() {
    List<SettlementReportClass> listToFilter;

    if (creditSearchQueryReport.isNotEmpty) {
      listToFilter = getSearchFilteredList();
    } else {
      listToFilter = baseFilteredList;
    }

    if (selectedCreditSettlementDate == null) {
      filteredCreditReport = List.from(listToFilter);
    } else {
      filteredCreditReport = listToFilter.where((creditSettlement) {
        DateTime creditSettlementDate =
            creditSettlement.addedByDate ?? DateTime.now();
        bool matches = creditSettlementDate.year ==
                selectedCreditSettlementDate!.year &&
            creditSettlementDate.month == selectedCreditSettlementDate!.month &&
            creditSettlementDate.day == selectedCreditSettlementDate!.day;
        return matches;
      }).toList();
    }

    // calculateTotals();
    notifyListeners();
  }

  List<SettlementReportClass> getSearchFilteredList() {
    if (creditSearchQueryReport.isEmpty) {
      return baseFilteredList;
    } else {
      return baseFilteredList.where((creditSettlement) {
        final routeNumber =
            creditSettlement.routeNumber?.join(", ").toLowerCase() ?? '';
        final cashier = creditSettlement.cashier?.toLowerCase() ?? '';
        final customerName = creditSettlement.staffName?.toLowerCase() ?? '';
        final regionName = creditSettlement.staffName?.toLowerCase() ?? '';

        return routeNumber.contains(creditSearchQueryReport) ||
            cashier.contains(creditSearchQueryReport) ||
            customerName.contains(creditSearchQueryReport) ||
            regionName.contains(creditSearchQueryReport);
      }).toList();
    }
  }

  Future<void> selectCreditSettlementDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedCreditSettlementDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      selectedCreditSettlementDate = picked;
      creditSettlementDateController.text =
          "${picked.day}/${picked.month}/${picked.year}";

      if (creditSettlementReportList.isEmpty) {
        await fetchCreditSettlementReport();
      }

      filterCreditSettlementByDate();
    }
  }

  DateTime? selectedCreditCustomerDate;
  TextEditingController creditCustomerDateController = TextEditingController();

  Future<void> selectCreditCustomerDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedCreditCustomerDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      selectedCreditCustomerDate = picked;
      creditCustomerDateController.text =
          "${picked.day}/${picked.month}/${picked.year}";

      if (corporatesCustomerModelList.isEmpty) {
        await fetchCorporateCustomer(regionId: selectedRegionCustId);
      }

      fetchCorporateCustomer(regionId: selectedRegionCustId);
    }
  }

  void clearCreditCustomerDateFilter(BuildContext context) {
    FinanceManagerProvider financeProviderM =
        Provider.of<FinanceManagerProvider>(context, listen: false);
    selectedCreditCustomerDate = null;
    creditCustomerDateController.clear();
    resetRegionToAll();
    financeProviderM.resetTabToAll();
    financeProviderM.selectTab("All");
    selectedRegionId = "";
    fetchInitialCorporateCustomers();
    notifyListeners();
  }

  void clearCreditSettlementDateFilter() {
    selectedCreditSettlementDate = null;
    creditSettlementDateController.clear();

    if (creditSearchQueryReport.isNotEmpty) {
      filteredCreditReport = getSearchFilteredList();
    } else {
      filteredCreditReport = List.from(baseFilteredList);
    }
    getCreditSettlementCardTotals(
      fromDate: startSettlementDate,
      toDate: endSettlementDate,
    );

    notifyListeners();
  }

  /// Search function for my credit settlement...

  String creditSearchQueryReport = '';
  TextEditingController creditSearchControllerReport = TextEditingController();

  void searchCreditSettlementsReport(String query) {
    creditSearchQueryReport = query.toLowerCase();

    if (selectedCreditSettlementDate != null) {
      filterCreditSettlementByDate();
    } else {
      if (creditSearchQueryReport.isEmpty) {
        filteredCreditReport = List.from(baseFilteredList);
      } else {
        filteredCreditReport = getSearchFilteredList();
      }
      getCreditSettlementCardTotals(
        fromDate: startSettlementDate,
        toDate: endSettlementDate,
      );

      notifyListeners();
    }
  }

  void clearCreditSettlementReportSearch() {
    creditSearchQueryReport = '';
    creditSearchControllerReport.clear();

    if (selectedCreditSettlementDate != null) {
      filterCreditSettlementByDate();
    } else {
      filteredCreditReport = List.from(baseFilteredList);
      getCreditSettlementCardTotals(
        fromDate: startSettlementDate,
        toDate: endSettlementDate,
      );

      notifyListeners();
    }
  }

  /// pdf and excel for creditSettlement Report...

  Future<void> creditSettlementReportPDF(
      BuildContext context, FinanaceManagerMainProvider provider) async {
    if (provider.filteredCreditReport.isEmpty) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("Credit Settlement Report data is not available"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("Ok"),
              )
            ],
          );
        },
      );
      return;
    }

    try {
      final pdf = pw.Document();

      // Calculate totals
      double totalCreditAmount = provider.filteredCreditReport.fold(
          0.0, (sum, item) => sum + (item.totalCredit?.toDouble() ?? 0.0));
      double totalAmountPaid = provider.filteredCreditReport.fold(
          0.0, (sum, item) => sum + (item.receivedAmount?.toDouble() ?? 0.0));
      double totalCreditBalance = provider.filteredCreditReport.fold(
          0.0, (sum, item) => sum + (item.pendingAmount?.toDouble() ?? 0.0));

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4.landscape,
          margin: pw.EdgeInsets.all(20),
          build: (pw.Context context) {
            return [
              // Header Title
              pw.Center(
                child: pw.Text(
                  'Credit Settlement Report',
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 10),

              pw.Text(
                'Generated Date: ${DateFormat('dd-MM-yyyy HH:mm').format(DateTime.now())}',
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.SizedBox(height: 20),

              // Summary Section
              pw.Text(
                'SUMMARY',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),

              // Summary Table
              pw.Table(
                border: pw.TableBorder.all(),
                columnWidths: {
                  0: pw.FlexColumnWidth(2),
                  1: pw.FlexColumnWidth(1.5),
                },
                children: [
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.grey300),
                    children: [
                      pw.Padding(
                        padding: pw.EdgeInsets.all(8),
                        child: pw.Text('Description',
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      ),
                      pw.Padding(
                        padding: pw.EdgeInsets.all(8),
                        child: pw.Text('Amount (AED)',
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      ),
                    ],
                  ),
                  pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text('Total Credit Amount')),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(NumberFormat("#,##0.00")
                              .format(totalCreditAmount))),
                    ],
                  ),
                  pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text('Total Amount Paid')),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(NumberFormat("#,##0.00")
                              .format(totalAmountPaid))),
                    ],
                  ),
                  pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text('Total Credit Balance')),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(NumberFormat("#,##0.00")
                              .format(totalCreditBalance))),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 20),

              // Detailed Records Table
              pw.Text(
                'DETAILED RECORDS',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 10),

              // Main Data Table
              pw.Table(
                border: pw.TableBorder.all(),
                columnWidths: {
                  0: pw.FlexColumnWidth(0.8), // Sl No
                  1: pw.FlexColumnWidth(1.2), // Date
                  2: pw.FlexColumnWidth(1), // Time
                  3: pw.FlexColumnWidth(1.2), // Cashier
                  4: pw.FlexColumnWidth(1), // Route
                  5: pw.FlexColumnWidth(1.5), // Staff
                  6: pw.FlexColumnWidth(1.3), // Credit Amount
                  7: pw.FlexColumnWidth(1.3), // Amount Paid
                  8: pw.FlexColumnWidth(1.3), // Credit Balance
                },
                children: [
                  // Header Row
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.blue100),
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Sl No',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Date',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Time',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Cashier',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Route',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Staff',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Credit Amount',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Amount Paid',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('Credit Balance',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                    ],
                  ),
                  // Data Rows
                  ...List.generate(provider.filteredCreditReport.length,
                      (index) {
                    final settlement = provider.filteredCreditReport[index];
                    return pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color:
                            index.isEven ? PdfColors.white : PdfColors.grey50,
                      ),
                      children: [
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text((index + 1).toString(),
                                style: pw.TextStyle(fontSize: 9))),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(
                              settlement.addedByDate != null
                                  ? provider.outputDateFormat
                                      .format(settlement.addedByDate!)
                                  : '',
                              style: pw.TextStyle(fontSize: 9),
                            )),
                        pw.Padding(
                            padding: pw.EdgeInsets.all(4),
                            child: pw.Text(
                              settlement.addedByDate != null
                                  ? DateFormat.jm()
                                      .format(settlement.addedByDate!)
                                      : '',
                                  style: pw.TextStyle(fontSize: 9),
                                )),
                            pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text(settlement.addedByName ?? '',
                                    style: pw.TextStyle(fontSize: 9))),
                            pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text(settlement.staffRoute ?? '',
                                    style: pw.TextStyle(fontSize: 9))),
                            pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text(settlement.staffName ?? '',
                                    style: pw.TextStyle(fontSize: 9))),
                            pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text('${settlement.totalCredit ?? 0} AED',
                                    style: pw.TextStyle(fontSize: 9))),
                            pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text(
                                    '${settlement.receivedAmount ?? 0} AED',
                                    style: pw.TextStyle(fontSize: 9))),
                            pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text(
                                    '${settlement.pendingAmount ?? 0} AED',
                                    style: pw.TextStyle(fontSize: 9))),
                          ],
                        );
                      }),
                  // Footer/Total Row
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.blue100),
                    children: [
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('TOTAL',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text('', style: pw.TextStyle(fontSize: 9))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text(
                              '${NumberFormat("#,##0.00").format(totalCreditAmount)} AED',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text(
                              '${NumberFormat("#,##0.00").format(totalAmountPaid)} AED',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                      pw.Padding(
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text(
                              '${NumberFormat("#,##0.00").format(totalCreditBalance)} AED',
                              style: pw.TextStyle(
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10))),
                    ],
                  ),
                ],
              ),
            ];
          },
        ),
      );

      final bytes = await pdf.save();
      // if (kIsWeb) {
      //   final blob = html.Blob([bytes], 'application/pdf');
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //
      //   try {
      //     final anchor = html.document.createElement('a') as html.AnchorElement
      //       ..href = url
      //       ..style.display = 'none'
      //       ..download = "credit_settlement_report_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf";
      //
      //     html.document.body?.append(anchor);
      //     anchor.click();
      //     anchor.remove();
      //   } catch (e) {
      //     print('Download approach 1 failed: $e');
      //     html.window.open(url, "_blank");
      //
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(
      //         content: Text("PDF opened in a new tab. Please save manually."),
      //         duration: Duration(seconds: 5),
      //       ),
      //     );
      //   }
      //
      //   Future.delayed(Duration(seconds: 5), () {
      //     html.Url.revokeObjectUrl(url);
      //   });
      // }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text("Credit Settlement Report PDF successfully downloaded!"),
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e) {
      print('Error generating PDF: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating PDF: $e"),
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  Future<void> creditSettlementReportExcel(BuildContext context,
      [FinanaceManagerMainProvider? provider]) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'creditSettlementReportExcel',
    );
    print("🔥 [FM Telemetry] creditSettlementReportExcel started");
    if (_isDownloadingCreditSettlementExcel) return;

    http.Client? client;
    try {
      _isDownloadingCreditSettlementExcel = true;
      _creditSettlementExcelProgress = 0.0;
      notifyListeners();

      final queryParams = <String, String>{};

      void addIfPresent(String key, String? value,
          {List<String>? placeholders}) {
        if (value != null && value.trim().isNotEmpty) {
          final v = value.trim();
          if (placeholders == null || !placeholders.contains(v)) {
            queryParams[key] = v;
          }
        }
      }

      final effectiveRegion =
          (_currentCreditRegionId != null && _currentCreditRegionId!.isNotEmpty)
              ? _currentCreditRegionId
              : selectedRegionId;
      addIfPresent('regionId', effectiveRegion,
          placeholders: ['All', 'Region']);

      final effectiveRoute =
          (_currentCreditRouteNo != null && _currentCreditRouteNo!.isNotEmpty)
              ? _currentCreditRouteNo
              : selectedRoute;
      addIfPresent('routeNo', effectiveRoute,
          placeholders: ['All', 'Select Routes', 'Route']);

      final effectiveStaffRole = (_currentCreditStaffJobRole != null &&
              _currentCreditStaffJobRole!.isNotEmpty)
          ? _currentCreditStaffJobRole
          : selectedJobRoll;
      addIfPresent('staffJobRole', effectiveStaffRole,
          placeholders: ['All', 'Staff Type']);

      final effectiveStaffId =
          (_currentCreditStaffId != null && _currentCreditStaffId!.isNotEmpty)
              ? _currentCreditStaffId
              : (selectedStaff?.id ?? selectedStaffId);
      addIfPresent('staffId', effectiveStaffId, placeholders: ['All']);

      final effectiveCashierId = (_currentCreditCashierId != null &&
              _currentCreditCashierId!.isNotEmpty)
          ? _currentCreditCashierId
          : selectedCashier?.id;
      addIfPresent('cashierId', effectiveCashierId,
          placeholders: ['All', 'Select Cashier']);

      if (_currentCreditStartDate != null && _currentCreditEndDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(_currentCreditStartDate!);
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(_currentCreditEndDate!);
      } else if (startSettlementDate != null && endSettlementDate != null) {
        queryParams['fromDate'] =
            DateFormat('yyyy-MM-dd').format(startSettlementDate!);
        queryParams['toDate'] =
            DateFormat('yyyy-MM-dd').format(endSettlementDate!);
      } else if (selectedToDate != null) {
        queryParams['singleDate'] =
            DateFormat('yyyy-MM-dd').format(selectedToDate!);
      }

      if (selectedMonth != null) {
        queryParams['selectedMonth'] =
            DateFormat('yyyy-MM-dd').format(selectedMonth!);
      }

      if (creditSearchQueryReport.trim().isNotEmpty) {
        queryParams['searchText'] = creditSearchQueryReport.trim();
      }

      final uri =
          Uri.parse('$backendUrl/api/credit-settlement-report/excel-direct')
              .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for Credit Settlement Report Excel: $uri");

      client = http.Client();
      final request = http.Request('GET', uri);
      final streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        final errMsg =
            'Credit Settlement Report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Excel download failed. Server unavailable"),
              backgroundColor: Colors.red,
            ),
          );
        }
        client.close();
        return;
      }

      final totalBytes = streamedResponse.contentLength ?? 0;
      final bytesList = <int>[];
      int receivedBytes = 0;

      await for (final chunk in streamedResponse.stream) {
        bytesList.addAll(chunk);
        receivedBytes += chunk.length;
        if (totalBytes > 0) {
          _creditSettlementExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _creditSettlementExcelProgress =
              (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      if (kIsWeb) {
        String fileName =
            "credit_settlement_report_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";

        final contentDisposition =
            streamedResponse.headers['content-disposition'];
        if (contentDisposition != null) {
          final match =
              RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
          if (match != null && match.group(1) != null) {
            fileName = match.group(1)!;
          }
        }

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                  "Credit Settlement Report Excel successfully downloaded!"),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
      print("✅ [FM Telemetry] creditSettlementReportExcel completed");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint('❌ [FM Telemetry] creditSettlementReportExcel error: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      client?.close();
      _isDownloadingCreditSettlementExcel = false;
      notifyListeners();
      session.end();
    }
  }

  /// Fetch corporate Customer .........

  List<CorporateCustomerModel> corporatesCustomerModelList = [];
  List<CorporateCustomerModel> filteredCorporateCustomerList = [];
  bool corporatesCustomerLoader = false;
  bool hasInitialDataFetchCreditSettle = false;
  String selectedPaymentFilter = 'All';
  bool _isLoadinggg = false;
  bool get isLoadinggg => _isLoadinggg;
  String selectedRegionCustId = "";
  // Future<void> updateMissingAddedDate() async {
  //   final firestore = FirebaseFirestore.instance;
  //
  //   print('🚀 Starting batch ADDED_DATE update');
  //
  //   QuerySnapshot snapshot = await firestore
  //       .collection('CUSTOMERS')
  //       .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: 'YES')
  //       .get();
  //
  //   print('📄 Total documents fetched: ${snapshot.docs.length}');
  //
  //   const int batchLimit = 450; // keep buffer (best practice)
  //   int updatedTotal = 0;
  //
  //   WriteBatch batch = firestore.batch();
  //   int batchCount = 0;
  //
  //   for (int i = 0; i < snapshot.docs.length; i++) {
  //     final doc = snapshot.docs[i];
  //     final data = doc.data() as Map<String, dynamic>;
  //
  //     if (!data.containsKey('ADDED_DATE') || data['ADDED_DATE'] == null) {
  //       batch.set(
  //         doc.reference,
  //         {'ADDED_DATE': FieldValue.serverTimestamp()},
  //         SetOptions(merge: true),
  //       );
  //
  //       batchCount++;
  //       updatedTotal++;
  //
  //       print('Queued update: ${doc.id}');
  //     }
  //
  //     // Commit batch when limit reached
  //     if (batchCount == batchLimit) {
  //       print('📦 Committing batch of $batchCount updates...');
  //       await batch.commit();
  //
  //       batch = firestore.batch(); // start new batch
  //       batchCount = 0;
  //     }
  //   }
  //
  //   // Commit remaining writes
  //   if (batchCount > 0) {
  //     print('📦 Committing final batch of $batchCount updates...');
  //     await batch.commit();
  //   }
  //
  //   print('✅ Total documents updated: $updatedTotal');
  //   print('🏁 Batch update process completed');
  // }
  bool isCorporateLoading = false;

  List<List<DocumentSnapshot>> corporatePages = [];
  DocumentSnapshot? corporateLastDocument;

  int corporateCurrentPageIndex = -1;
  int corporatePageSize = 20;
  int corporateDocCount = 0;

  ///dont remove
  ///
  DocumentSnapshot? _lastCorporateDocument;
  bool _hasMoreCorporateData = true;
  bool isCorporateLoadingMore = false;
  String? _currentRegionFilter;

  Future<void> fetchCorporateCustomer(
      {String? regionId, bool loadMore = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCorporateCustomer',
    );
    print(
        "🔥 [FM Telemetry] fetchCorporateCustomer started (loadMore=$loadMore)");
    try {
      if (loadMore) {
        if (!_hasMoreCorporateData || isCorporateLoadingMore) {
          session.end();
          return;
        }
        isCorporateLoadingMore = true;
        notifyListeners();
      } else {
        corporateDocCount = 0;
        _lastCorporateDocument = null;
        _hasMoreCorporateData = true;
        _currentRegionFilter = regionId;
        _isLoadinggg = true;
        corporatesCustomerModelList.clear();
        filteredCorporateCustomerList.clear();
        corporatesCustomerLoader = true;
        hasInitialDataFetchCreditSettle = true;
        notifyListeners();
      }

      DateTime selected = selectedCreditCustomerDate ?? DateTime.now();
      DateTime firstDate =
          DateTime(selected.year, selected.month, selected.day);
      DateTime endDate =
          firstDate.add(Duration(hours: 23, minutes: 59, seconds: 59));

      session.trackQuery('CUSTOMERS', 'regionId: $regionId');
      Query query = db
          .collection("CUSTOMERS")
          .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES");

      if (_currentRegionFilter != null && _currentRegionFilter != "All") {
        query = query.where("REGION_ID", isEqualTo: _currentRegionFilter);
      }

      Query limitedQuery = _lastCorporateDocument != null
          ? query.startAfterDocument(_lastCorporateDocument!).limit(30)
          : query.limit(30);

      QuerySnapshot snapshot = await limitedQuery.get();

      if (snapshot.docs.isNotEmpty) {
        _lastCorporateDocument = snapshot.docs.last;
        _hasMoreCorporateData = snapshot.docs.length == 30;

        List<String> customerIds = [];
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;
          String customerId = map["CUSTOMER_ID"]?.toString() ?? '';
          if (customerId.isNotEmpty) {
            customerIds.add(customerId);
          }
        }

        Map<String, Map<String, dynamic>> allBillsData =
            await fetchAmountDsrDate(customerIds);

        for (var element in snapshot.docs) {
          try {
            Map<String, dynamic> map = element.data() as Map<String, dynamic>;
            String customerId = map["CUSTOMER_ID"]?.toString() ?? '';

            Map<String, dynamic> billsData = allBillsData[customerId] ??
                {
                  'grandTotal': 0.0,
                  'dsrBottles': 0,
                  'lastServiceDate': null,
                  'dueDate': 'No Due Date',
                };

            double safeParseDouble(dynamic value, {double defaultValue = 0.0}) {
              if (value == null) return defaultValue;
              if (value is double) return value;
              if (value is int) return value.toDouble();
              if (value is String) {
                if (value.trim().isEmpty) return defaultValue;
                return double.tryParse(value) ?? defaultValue;
              }
              return defaultValue;
            }

            int safeParseInt(dynamic value, {int defaultValue = 0}) {
              if (value == null) return defaultValue;
              if (value is int) return value;
              if (value is double) return value.toInt();
              if (value is String) {
                if (value.trim().isEmpty) return defaultValue;
                return int.tryParse(value) ?? defaultValue;
              }
              return defaultValue;
            }

            List<FiveGallonBottleModel> bottleList = [];

            if (map["FIVE_GALLON_BOTTLE"] is Map) {
              var item = map["FIVE_GALLON_BOTTLE"] as Map;
              bottleList.add(
                FiveGallonBottleModel(
                  safeParseDouble(item["DEPOSIT_COUNT"]),
                  safeParseDouble(item["DEPOSIT_PRICE"]),
                  safeParseDouble(item["FACILITY_COUNT"]),
                  safeParseDouble(item["FACILITY_PRICE"]),
                  safeParseDouble(billsData['dsrBottles']),
                  safeParseDouble(billsData['grandTotal']),
                ),
              );
            }

            DateTime timestamp = DateTime.now();
            if (map["timestamp"] != null && map["timestamp"] is Timestamp) {
              timestamp = (map["timestamp"] as Timestamp).toDate();
            }

            DateTime followUpDate = DateTime.now();
            if (map["FOLLOW_UP_DATE"] != null &&
                map["FOLLOW_UP_DATE"] is Timestamp) {
              followUpDate = (map["FOLLOW_UP_DATE"] as Timestamp).toDate();
            }

            DateTime? paymentUpdatedDate;
            if (map["PAYMENT_UPDATED_DATE"] != null &&
                map["PAYMENT_UPDATED_DATE"] is Timestamp) {
              paymentUpdatedDate =
                  (map["PAYMENT_UPDATED_DATE"] as Timestamp).toDate();
            }

            double totalAmount = 0.0;
            if (bottleList.isNotEmpty) {
              totalAmount = bottleList[0].totalPrice;
            } else {
              totalAmount = safeParseDouble(map["TOTAL_PRICE"]);
            }

            int dsrBottles = safeParseInt(map["DSR_BOTTLES"]);

            corporatesCustomerModelList.add(
              CorporateCustomerModel(
                element.id,
                map["EMAIL_ID"]?.toString() ?? '',
                map["ADDED_BY_ID"]?.toString() ?? '',
                map["ADDED_BY_NAME"]?.toString() ?? '',
                map["ADDED_BY_PHONE"]?.toString() ?? '',
                map["ADDED_BY_DATE"]?.toString() ?? '',
                map["ADDED_BY_ADMIN_TYPE"]?.toString() ?? '',
                map["DESIGNATION"]?.toString() ?? '',
                map["AUTHORITY_NAME"]?.toString() ?? '',
                map["CUSTOMER_STATUS"]?.toString() ?? '',
                map["CUSTOMER_NAME"]?.toString() ?? '',
                map["CUSTOMER_PHONE"]?.toString() ?? '',
                map["CUSTOMER_CATEGORY"]?.toString() ?? '',
                dsrBottles.toString(),
                map["BUILDING_NAME"]?.toString() ?? '',
                map["BUILDING_NUMBER"]?.toString() ?? '',
                timestamp,
                bottleList,
                map["EMAIL"]?.toString() ?? '',
                map["BACHELOR"]?.toString() ?? '',
                map["EXISTING_CUSTOMER"]?.toString() ?? '',
                map["WHATSAPP_NUMBER"]?.toString() ?? '',
                map["REGION"]?.toString() ?? '',
                map["REGION_ID"]?.toString() ?? '',
                map["ROUTE_NUMBER"]?.toString() ?? '',
                map["STREET_NAME"]?.toString() ?? '',
                map["MAIN_ROAD"]?.toString() ?? '',
                map["LAND_MARK"]?.toString() ?? '',
                map["FLOOR"]?.toString() ?? '',
                map["ROOM_NUMBER"]?.toString() ?? '',
                map["DND_STATUS"]?.toString() ?? '',
                map["REMARKS"]?.toString() ?? '',
                map["DELIVERY_DAY"]?.toString() ?? '',
                map["LOCATION"]?.toString() ?? '',
                safeParseDouble(map["CUSTOMER_PRICE"]),
                safeParseDouble(map["TOTAL_AMOUNT"]),
                safeParseDouble(map["CURRENT_WEEKLY_CONSUMPTION"]),
                safeParseDouble(map["CURRENT_PRIZE"]),
                safeParseDouble(map["LATITUDE"]),
                safeParseDouble(map["LONGITUDE"]),
                map["BUILDING_LOCATION"]?.toString() ?? '',
                map["CURRENT_SUPPLIER"]?.toString() ?? '',
                followUpDate,
                totalAmount,
                map["CUSTOMER_ID"]?.toString() ?? '',
                map["PAYMENT_STATUS"]?.toString() ?? '',
                paymentUpdatedDate,
                map["PAYMENT_METHOD"]?.toString() ?? '',
                safeParseDouble(billsData['grandTotal']),
                safeParseInt(billsData['dsrBottles']),
                billsData['lastServiceDate'],
                billsData['dueDate'],
                map["REGION_ID"]?.toString() ?? '',
                map["PO_NUMBER"]?.toString() ?? '',
                map["PAYMENT_TERM"]?.toString() ?? '',
              ),
            );
          } catch (e) {
            print("Error parsing document ${element.id}: $e");
            continue;
          }
        }

        filteredCorporateCustomerList = corporatesCustomerModelList;
        filterByPaymentStatus(selectedPaymentFilter);
      } else {
        _hasMoreCorporateData = false;
        print("No corporate customers found in this date range.");
        if (!loadMore) filteredCorporateCustomerList.clear();
      }

      _isLoadinggg = false;
      isCorporateLoadingMore = false;
      corporatesCustomerLoader = false;
      print("✅ [FM Telemetry] fetchCorporateCustomer completed successfully");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] Error fetching data: $e");
      _isLoadinggg = false;
      isCorporateLoadingMore = false;
      corporatesCustomerLoader = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  void corporateRefresh() {
    corporatePageSize = 20;
    corporateCurrentPageIndex = -1;
    corporatePages.clear();
    corporateLastDocument = null;

    corporatesCustomerModelList.clear();
    filteredCorporateCustomerList.clear();

    notifyListeners();
  }

  Future<void> fetchInitialCorporateCustomers({String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchInitialCorporateCustomers',
    );
    print(
        "🔥 [FM Telemetry] fetchInitialCorporateCustomers started (regionId=$regionId)");
    isCorporateLoading = true;
    notifyListeners();

    try {
      selectedRegionCustId = regionId ?? '';

      /// 🔢 COUNT QUERY (THIS WAS MISSING)
      Query countQuery = db
          .collection("CUSTOMERS")
          .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES");

      if (selectedRegionCustId.isNotEmpty) {
        countQuery =
            countQuery.where("REGION_ID", isEqualTo: selectedRegionCustId);
      }

      final countSnapshot =
          await countQuery.count().get(source: AggregateSource.server);

      corporateDocCount = countSnapshot.count ?? 0;

      /// 📄 DATA QUERY
      Query query = db
          .collection("CUSTOMERS")
          .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES")
          .orderBy("ADDED_DATE", descending: true)
          .limit(corporatePageSize);

      if (selectedRegionCustId.isNotEmpty) {
        query = query.where("REGION_ID", isEqualTo: selectedRegionCustId);
      }

      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        corporatePages = [snapshot.docs];
        corporateCurrentPageIndex = 0;
        corporateLastDocument = snapshot.docs.last;

        await _processFetchedCorporateData(snapshot.docs);
      } else {
        corporatesCustomerModelList.clear();
        filteredCorporateCustomerList.clear();
      }
      print(
          "✅ [FM Telemetry] fetchInitialCorporateCustomers completed: ${filteredCorporateCustomerList.length} customers (docCount=$corporateDocCount)");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] fetchInitialCorporateCustomers error: $e");
    } finally {
      isCorporateLoading = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchCorporateCustomersAtPage(int pageIndex) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCorporateCustomersAtPage',
    );
    print(
        "🔥 [FM Telemetry] fetchCorporateCustomersAtPage started (pageIndex=$pageIndex)");
    if (pageIndex < 0) return;

    isCorporateLoading = true;
    notifyListeners();

    try {
      if (pageIndex < corporatePages.length) {
        corporateCurrentPageIndex = pageIndex;
        await _processFetchedCorporateData(corporatePages[pageIndex]);
        print(
            "✅ [FM Telemetry] fetchCorporateCustomersAtPage loaded page from memory (pageIndex=$pageIndex)");
      } else {
        for (int i = corporatePages.length; i <= pageIndex; i++) {
          await fetchNextCorporateCustomers();
        }

        if (pageIndex < corporatePages.length) {
          corporateCurrentPageIndex = pageIndex;
          await _processFetchedCorporateData(corporatePages[pageIndex]);
        }
        print(
            "✅ [FM Telemetry] fetchCorporateCustomersAtPage completed for page $pageIndex");
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] fetchCorporateCustomersAtPage error: $e");
    } finally {
      isCorporateLoading = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> fetchNextCorporateCustomers() async {
    if (corporateLastDocument == null && corporatePages.isNotEmpty) return;

    Query query = db
        .collection("CUSTOMERS")
        .where('APPROVED_CREDIT_CUSTOMER', isEqualTo: "YES")
        .orderBy("ADDED_DATE", descending: true)
        .limit(corporatePageSize);

    if (selectedRegionCustId.isNotEmpty) {
      query = query.where("REGION_ID", isEqualTo: selectedRegionCustId);
    }

    if (corporateLastDocument != null) {
      query = query.startAfterDocument(corporateLastDocument!);
    }

    try {
      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        corporatePages.add(snapshot.docs);
        corporateLastDocument = snapshot.docs.last;

        if (corporateCurrentPageIndex == corporatePages.length - 1) {
          await _processFetchedCorporateData(snapshot.docs);
        }
      }
    } catch (e) {
      print("❌ fetchNextCorporateCustomers error: $e");
    }

    notifyListeners();
  }

  Future<void> _processFetchedCorporateData(List<DocumentSnapshot> docs) async {
    corporatesCustomerModelList.clear();
    filteredCorporateCustomerList.clear();

    final customerIds = docs
        .map((e) => (e["CUSTOMER_ID"] ?? '').toString())
        .where((id) => id.isNotEmpty)
        .toList();

    final allBillsData = await fetchAmountDsrDate(customerIds);

    for (var element in docs) {
      final map = element.data() as Map<String, dynamic>;
      final customerId = map["CUSTOMER_ID"]?.toString() ?? '';

      final billsData = allBillsData[customerId] ??
          {
            'grandTotal': 0.0,
            'dsrBottles': 0,
            'lastServiceDate': null,
            'dueDate': 'No Due Date',
          };

      corporatesCustomerModelList.add(
        CorporateCustomerModel(
          element.id,
          map["EMAIL_ID"]?.toString() ?? '',
          map["ADDED_BY_ID"]?.toString() ?? '',
          map["ADDED_BY_NAME"]?.toString() ?? '',
          map["ADDED_BY_PHONE"]?.toString() ?? '',
          map["ADDED_BY_DATE"]?.toString() ?? '',
          map["ADDED_BY_ADMIN_TYPE"]?.toString() ?? '',
          map["DESIGNATION"]?.toString() ?? '',
          map["AUTHORITY_NAME"]?.toString() ?? '',
          map["CUSTOMER_STATUS"]?.toString() ?? '',
          map["CUSTOMER_NAME"]?.toString() ?? '',
          map["CUSTOMER_PHONE"]?.toString() ?? '',
          map["CUSTOMER_CATEGORY"]?.toString() ?? '',
          billsData['dsrBottles'].toString(),
          map["BUILDING_NAME"]?.toString() ?? '',
          map["BUILDING_NUMBER"]?.toString() ?? '',
          DateTime.now(),
          [],
          map["EMAIL"]?.toString() ?? '',
          map["BACHELOR"]?.toString() ?? '',
          map["EXISTING_CUSTOMER"]?.toString() ?? '',
          map["WHATSAPP_NUMBER"]?.toString() ?? '',
          map["REGION"]?.toString() ?? '',
          map["REGION_ID"]?.toString() ?? '',
          map["ROUTE_NUMBER"]?.toString() ?? '',
          map["STREET_NAME"]?.toString() ?? '',
          map["MAIN_ROAD"]?.toString() ?? '',
          map["LAND_MARK"]?.toString() ?? '',
          map["FLOOR"]?.toString() ?? '',
          map["ROOM_NUMBER"]?.toString() ?? '',
          map["DND_STATUS"]?.toString() ?? '',
          map["REMARKS"]?.toString() ?? '',
          map["DELIVERY_DAY"]?.toString() ?? '',
          map["LOCATION"]?.toString() ?? '',
          0,
          0,
          0,
          0,
          0,
          0,
          '',
          '',
          DateTime.now(),
          billsData['grandTotal'],
          customerId,
          map["PAYMENT_STATUS"]?.toString() ?? '',
          null,
          map["PAYMENT_METHOD"]?.toString() ?? '',
          billsData['grandTotal'],
          billsData['dsrBottles'],
          billsData['lastServiceDate'],
          billsData['dueDate'],
          map["REGION_ID"]?.toString() ?? '',
          map["PO_NUMBER"]?.toString() ?? '',
          map["PAYMENT_TERM"]?.toString() ?? '',
        ),
      );
    }

    filteredCorporateCustomerList = List.from(corporatesCustomerModelList);
    filterByPaymentStatus(selectedPaymentFilter);

    notifyListeners();
  }

  ///

  Future<Map<String, Map<String, dynamic>>> fetchAmountDsrDate(
      List<String> customerIds) async {
    try {
      Map<String, Map<String, dynamic>> result = {};

      if (customerIds.isEmpty) return result;
      const int batchSize = 10;

      for (int i = 0; i < customerIds.length; i += batchSize) {
        List<String> batch = customerIds.skip(i).take(batchSize).toList();

        QuerySnapshot billsSnapshot = await db
            .collection("BILLS")
            .where('CUSTOMER_ID', whereIn: batch)
            .get();

        Map<String, List<QueryDocumentSnapshot>> customerBillsMap = {};
        for (var doc in billsSnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          String customerId = data['CUSTOMER_ID']?.toString() ?? '';

          if (!customerBillsMap.containsKey(customerId)) {
            customerBillsMap[customerId] = [];
          }
          customerBillsMap[customerId]!.add(doc);
        }

        for (String customerId in batch) {
          List<QueryDocumentSnapshot> customerBills =
              customerBillsMap[customerId] ?? [];

          double totalGrandTotal = 0.0;
          double totalPaidAmount = 0.0;
          int totalDsrBottles = 0;
          DateTime? latestServiceDate;
          String dueDate = '';

          if (customerBills.isNotEmpty) {
            Map<String, dynamic> latestBill =
                customerBills.first.data() as Map<String, dynamic>;
            if (latestBill["LAST_SERVICE_DATE"] != null &&
                latestBill["LAST_SERVICE_DATE"] is Timestamp) {
              latestServiceDate =
                  (latestBill["LAST_SERVICE_DATE"] as Timestamp).toDate();
              DateTime calculatedDueDate =
                  latestServiceDate!.add(Duration(days: 28));
              dueDate = DateFormat('dd/MM/yy').format(calculatedDueDate);
            }

            for (QueryDocumentSnapshot doc in customerBills) {
              Map data = doc.data() as Map;

              if (data.containsKey('AMOUNT') &&
                  data['PAYMENT_STATUS'] == 'Paid') {
                double paidAmount = (data['AMOUNT'] ?? 0).toDouble();
                totalPaidAmount += paidAmount;
              } else if (data.containsKey('GRAND_TOTAL')) {
                double grandTotal = (data['GRAND_TOTAL'] ?? 0).toDouble();
                totalGrandTotal += grandTotal;
              }

              if (data["DSR_BOTTLES"] != null) {
                totalDsrBottles += int.parse(data["DSR_BOTTLES"].toString());
              }
            }
          }

          double finalGrandTotal = totalGrandTotal - totalPaidAmount;
          if (finalGrandTotal < 0) {
            finalGrandTotal = 0.0;
          }

          result[customerId] = {
            'grandTotal': finalGrandTotal,
            'dsrBottles': totalDsrBottles,
            'lastServiceDate': latestServiceDate,
            'dueDate': dueDate.isEmpty ? 'No Due Date' : dueDate,
          };
        }
      }

      return result;
    } catch (e) {
      print("Error fetching all bills: $e");
      return {};
    }
  }

  /// payment Status filtter .....

  Future<void> filterByPaymentStatus(String paymentStatus) async {
    selectedPaymentFilter = paymentStatus;

    if (paymentStatus == 'All') {
      filteredCorporateCustomerList = List.from(corporatesCustomerModelList);
    } else {
      try {
        List<String> customerIds = corporatesCustomerModelList
            .map((customer) => customer.customerId)
            .where((id) => id.isNotEmpty)
            .toList();

        if (customerIds.isEmpty) {
          filteredCorporateCustomerList = [];
          notifyListeners();
          return;
        }

        List<String> filteredCustomerIds = [];

        if (paymentStatus == 'Paid') {
          QuerySnapshot paidBills = await db
              .collection('BILLS')
              .where('CUSTOMER_ID', whereIn: customerIds)
              .where('PAYMENT_STATUS', isEqualTo: 'Paid')
              .get();

          filteredCustomerIds = paidBills.docs
              .map((doc) =>
                  (doc.data() as Map<String, dynamic>)['CUSTOMER_ID']
                      ?.toString() ??
                  '')
              .where((id) => id.isNotEmpty)
              .toSet()
              .toList();
        } else if (paymentStatus == 'Unpaid') {
          QuerySnapshot allBills = await db
              .collection('BILLS')
              .where('CUSTOMER_ID', whereIn: customerIds)
              .get();

          Map<String, List<String>> customerPaymentMap = {};

          for (var doc in allBills.docs) {
            var data = doc.data() as Map<String, dynamic>;
            String customerId = data['CUSTOMER_ID']?.toString() ?? '';
            String paymentStatus = data['PAYMENT_STATUS']?.toString() ?? '';

            if (customerId.isNotEmpty) {
              customerPaymentMap.putIfAbsent(customerId, () => []);
              customerPaymentMap[customerId]!.add(paymentStatus);
            }
          }

          List<String> unpaidCustomerIds = [];

          for (String customerId in customerIds) {
            if (!customerPaymentMap.containsKey(customerId)) {
              unpaidCustomerIds.add(customerId);
            } else {
              List<String> payments = customerPaymentMap[customerId]!;
              bool hasUnpaidBills = payments.any((status) => status != 'Paid');

              if (hasUnpaidBills) {
                unpaidCustomerIds.add(customerId);
              }
            }
          }

          filteredCustomerIds = unpaidCustomerIds;
        }

        filteredCorporateCustomerList = corporatesCustomerModelList
            .where(
                (customer) => filteredCustomerIds.contains(customer.customerId))
            .toList();
      } catch (e) {
        print('Error filtering by payment status: $e');
        filteredCorporateCustomerList = [];
      }
    }

    notifyListeners();
  }

  void clearFiltersForPaymentStatus() {
    selectedPaymentFilter = 'All';
    corporateSearchQuery = '';
    corporateSearchController.clear();
    filteredCorporateCustomerList = List.from(corporatesCustomerModelList);

    notifyListeners();
  }

  /// Search corporate customer .....

  String corporateSearchQuery = '';
  TextEditingController corporateSearchController = TextEditingController();

  void searchCorporateCustomers(String query) {
    corporateSearchQuery = query.toLowerCase();

    if (corporateSearchQuery.isEmpty) {
      filteredCorporateCustomerList = List.from(corporatesCustomerModelList);
    } else {
      filteredCorporateCustomerList =
          corporatesCustomerModelList.where((customer) {
        return customer.customerName
                .toLowerCase()
                .contains(corporateSearchQuery) ||
            customer.customerPhone
                .toLowerCase()
                .contains(corporateSearchQuery) ||
            customer.buildingName
                .toLowerCase()
                .contains(corporateSearchQuery) ||
            customer.authorityName
                .toLowerCase()
                .contains(corporateSearchQuery) ||
            customer.designation.toLowerCase().contains(corporateSearchQuery) ||
            customer.region.toLowerCase().contains(corporateSearchQuery) ||
            customer.streetName.toLowerCase().contains(corporateSearchQuery) ||
            customer.mainRoad.toLowerCase().contains(corporateSearchQuery) ||
            customer.landMark.toLowerCase().contains(corporateSearchQuery) ||
            customer.currentSupplier
                .toLowerCase()
                .contains(corporateSearchQuery) ||
            customer.whatsappNumber
                .toLowerCase()
                .contains(corporateSearchQuery);
      }).toList();
    }
    notifyListeners();
  }

  void clearCorporateCustomerSearch() {
    corporateSearchQuery = '';
    corporateSearchController.clear();
    filteredCorporateCustomerList = List.from(corporatesCustomerModelList);
    notifyListeners();
  }

  /// fetch corporate Customer grandTotal......

  double grandTotalForCorporateCustomer = 0.0;

  Future<double> getGrandTotal(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getGrandTotal',
    );
    print("🔥 [FM Telemetry] getGrandTotal started (customerId=$customerId)");
    try {
      session.trackQuery('BILLS', 'CUSTOMER_ID: $customerId');
      QuerySnapshot billsQuery = await db
          .collection('BILLS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .get();

      double totalGrandTotal = 0.0;
      double totalPaidAmount = 0.0;

      for (QueryDocumentSnapshot doc in billsQuery.docs) {
        Map data = doc.data() as Map;
        if (data.containsKey('AMOUNT') && data['PAYMENT_STATUS'] == 'Paid') {
          double paidAmount = (data['AMOUNT'] ?? 0).toDouble();
          totalPaidAmount += paidAmount;
        } else if (data.containsKey('GRAND_TOTAL')) {
          double grandTotal = (data['GRAND_TOTAL'] ?? 0).toDouble();
          totalGrandTotal += grandTotal;
        }
      }
      grandTotalForCorporateCustomer = totalGrandTotal - totalPaidAmount;

      print(
          "✅ [FM Telemetry] getGrandTotal completed: $grandTotalForCorporateCustomer (Paid: $totalPaidAmount, Total: $totalGrandTotal)");
      notifyListeners();
      return grandTotalForCorporateCustomer;
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] Error in getGrandTotal: $e");
      return 0.0;
    } finally {
      session.end();
    }
  }

  /// fetch payment History ........

  List<PaymentHistoryModel> paymentHistoryList = [];
  bool isLoadingPaymentHistory = false;
  Future<void> fetchPaymentHistory(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchPaymentHistory',
    );
    print(
        "🔥 [FM Telemetry] fetchPaymentHistory started (customerId=$customerId)");
    try {
      isLoadingPaymentHistory = true;
      notifyListeners();

      session.trackQuery('BILLS', 'CUSTOMER_ID: $customerId');
      QuerySnapshot paymentsQuery = await db
          .collection('BILLS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .orderBy('PAYMENT_UPDATED_DATE', descending: true)
          .get();

      paymentHistoryList.clear();

      for (QueryDocumentSnapshot doc in paymentsQuery.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        PaymentHistoryModel payment = PaymentHistoryModel.fromFirestore(data);
        paymentHistoryList.add(payment);
      }

      print(
          "✅ [FM Telemetry] fetchPaymentHistory completed: ${paymentHistoryList.length} records");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] Error fetching payment history: $e");
    } finally {
      isLoadingPaymentHistory = false;
      notifyListeners();
      session.end();
    }
  }

  /// dash board all counts..........

  bool isFetchingSalesReport = false;
  double totalSalesAmount = 0;
  int totalStaffCount = 0;
  int totalCompletedStaffCount = 0;
  double totalSalesByCardAmount = 0;
  int totalCountByCard = 0;
  double totalSalesByCashAmount = 0;
  int totalSalesByCashAmountCount = 0;
  double totalCouponBookSaleAmount = 0;
  int totalCouponBookSaleCount = 0;
  double totalSalesByCorporateCustomers = 0;
  int totalSalesByCorporateCustomersCount = 0;
  double totalPenalty = 0;
  int totalPenaltyCount = 0;
  double depositReturnedAmount = 0.0;
  int depositReturnedCount = 0;
  double shortageAmount = 0;
  int shortageCount = 0;
  double excessAmount = 0;
  int excessCount = 0;
  int totalSalesCouponCount = 0;
  double totalSalesCouponAmount = 0;
  double? salesByCreditInfo = 0.0;
  int? salesByCreditCountInfo = 0;
  int totalCouponsFromData = 0;
  double totalDepositReturnBottles = 0;
  double saleByCouponAmount = 0.0;
  double couponReceivedCash = 0.0;
  double cashToCardTransfer = 0.0;
  double cardToCashTransfer = 0.0;
  double returnTotal = 0;
  double lostBillsTotal = 0.0;
  List<double> cashierSalesReportAmountList = [];
  List<int> cashierSalesReportCountList = [];
  double totalLostAmount = 0;
  double totalSalesByOnlineAmount = 0;
  int totalCountByOnline = 0;

  /// normal function
  // Future<void> fetchAllSalesCountAndAmounts(DateTime startDate, DateTime endDate)
  // async {
  //   if (isFetchingSalesReport) {
  //     return;
  //   }
  //   print("staring.............finanacefetch$startDate $endDate ");
  //   try {
  //     cashierSalesReportAmountList.clear();
  //     cashierSalesReportCountList.clear();
  //     isFetchingSalesReport = true;
  //     totalSalesAmount = 0;
  //     depositReturnedAmount=0;
  //     totalSalesByCardAmount = 0;
  //     totalSalesByCashAmount = 0;
  //     totalSalesByCashAmountCount = 0;
  //     totalSalesByCorporateCustomers = 0;
  //     totalSalesByCorporateCustomersCount = 0;
  //     totalPenalty = 0;
  //     totalPenaltyCount = 0;
  //     totalStaffCount = 0;
  //     totalCompletedStaffCount = 0;
  //     shortageAmount=0;
  //     shortageCount=0;
  //     excessCount=0;
  //     excessAmount=0;
  //     salesByCreditInfo = 0.0;
  //     salesByCreditCount = 0;
  //     salesByCreditCountInfo = 0;
  //     totalSalesCouponAmount = 0;
  //     totalSalesCouponCount = 0;
  //     totalCouponBookSaleAmount = 0;
  //     totalCouponBookSaleCount = 0;
  //     totalDepositReturnBottles = 0;
  //     saleByCouponAmount = 0;
  //     couponReceivedCash = 0.0;
  //     cashToCardTransfer = 0.0;
  //     cardToCashTransfer = 0.0;
  //     returnTotal = 0.0;
  //     totalLostAmount = 0.0;
  //
  //     final startOfDay =
  //         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //     final endOfDay =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //     print("starting the sectoin....................");
  //     final results = await Future.wait([
  //       db
  //           .collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('SALES_AMOUNT_TOTAL_ONLY'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("PAYMENT_TYPE", arrayContains: "CARD")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('CARD'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("CARD", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('GRAND_TOTAL'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .count()
  //           .get(),
  //       db.collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('CASH'))
  //           .get(),
  //       db
  //           .collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("CASH", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //       db
  //           .collection("SERVICE_AGREEMENTS")
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('TOTAL_PRICE'))
  //           .get(),
  //       db.collection("SERVICE_AGREEMENTS")
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .count()
  //           .get(),
  //       db.collection("STAFF_DETAILS")
  //           .where("STAFF_JOB_ROLE", whereIn: ["Sales Executive","Salesman","Driver"])
  //           .count()
  //           .get(),
  //       db.collection("CASHIER_SETTLEMENT")
  //           .where("STAFF_JOB_ROLE", whereIn: ["Sales Executive","Salesman","Driver"])
  //           .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //           .count()
  //           .get(),
  //       db.collection("SERVICE_AGREEMENTS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
  //           .where("RETURN_AMOUNT", isLessThan: 0)
  //           .aggregate(sum('RETURN_AMOUNT'))
  //           .get(),
  //       db.collection("SERVICE_AGREEMENTS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
  //       // .where("RETURN_AMOUNT", isLessThan: 0)
  //       // .aggregate(sum('RETURN_AMOUNT'))
  //           .count()
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('CREDIT'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .count()
  //           .get(),
  //       db.collection("BILLS")
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('COUPON'))
  //           .get(),
  //       // Credit Payments Count
  //       db.collection("BILLS")
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("COUPON", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('COUPON_AMOUNT'))
  //           .get(),
  //       db.collection("BILLS")
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("COUPON_AMOUNT", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //
  //       db
  //           .collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("LOST_AMOUNT", isGreaterThan: 0)
  //           .aggregate(sum('LOST_AMOUNT'))
  //           .get(),
  //
  //       db
  //           .collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .aggregate(sum('RETURN_AMOUNT'))
  //           .get(),
  //
  //       db
  //           .collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "COUPON_RECEIVED")
  //           .aggregate(sum('CASH'))
  //           .get(),
  //
  //       db
  //           .collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
  //           .where("FROM_TYPE", isEqualTo: "CASH")
  //           .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver'])
  //           .aggregate(sum('TRANSFER_AMOUNT'))
  //           .get(),
  //
  //       db
  //           .collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
  //           .where("FROM_TYPE", isEqualTo: "CARD")
  //           .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver'])
  //           .aggregate(sum('TRANSFER_AMOUNT'))
  //           .get(),
  //
  //     ]);
  //     QuerySnapshot<Map<String, dynamic>> couponSaleBills = await db
  //         .collection("BILLS")
  //     // .where("ADDED_BY_ID", isEqualTo: userId)
  //         .where("PAYMENT_TYPE", arrayContains: "COUPON")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .get();
  //
  //     for (var doc in couponSaleBills.docs) {
  //       final data = doc.data();
  //       final couponCount = (data["COUPON_COUNT"] ?? 0).toDouble();
  //       final unitPrice = (data["COUPON_LEAF_PRICE"] ?? 0).toDouble();
  //
  //       if (couponCount > 0 && unitPrice > 0) {
  //         final couponSaleAmount = couponCount * unitPrice;
  //         saleByCouponAmount += couponSaleAmount;
  //         print("Bill ${doc.id}: $couponCount bottles × $unitPrice = $couponSaleAmount AED");
  //       }
  //     }
  //
  //
  //
  //     QuerySnapshot<Map<String, dynamic>> shortageSnapshot = await db
  //         .collection("SHORTAGE_OR_EXCESS")
  //         .where("TYPE", isEqualTo: "Shortage")
  //         .where("APPROVAL_STATUS", whereIn: ["PENDING", 'REJECT'])
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     for (var doc in shortageSnapshot.docs) {
  //       final data = doc.data();
  //       List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
  //
  //       for (var product in otherProducts) {
  //         int qty = product["quantity"] ?? 0;
  //         double price = (product["PRICE"] ?? 0.0).toDouble();
  //         shortageAmount += price * qty;
  //         shortageCount += qty;
  //       }
  //     }
  //
  //
  //     QuerySnapshot<Map<String, dynamic>> excessSnapshot = await db
  //         .collection("SHORTAGE_OR_EXCESS")
  //         .where("TYPE", isEqualTo: "Excess")
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     for (var doc in excessSnapshot.docs) {
  //       final data = doc.data();
  //       List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
  //
  //       for (var product in otherProducts) {
  //         int qty = product["quantity"] ?? 0;
  //         double price = (product["PRICE"] ?? 0.0).toDouble();
  //         excessAmount += price * qty;
  //         excessCount += qty;
  //       }
  //     }
  //     QuerySnapshot<Map<String, dynamic>> depositReturnSnapshot = await db
  //         .collection("SERVICE_AGREEMENTS")
  //     // .where("REGION_ID", isEqualTo: regionId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
  //     // .where("RETURN_AMOUNT", isLessThan: 0)
  //         .get();
  //     for (var doc in depositReturnSnapshot.docs) {
  //       final data = doc.data();
  //       print("routecaseeeeeeeeeeeeeeeeee: ${doc.id}");
  //       int bottleCount = 0;
  //
  //       if (data["FIVE_GALLON_BOTTLE"] != null &&
  //           data["FIVE_GALLON_BOTTLE"] is Map) {
  //         var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
  //         bottleCount = depositValue is int ? depositValue :
  //         (depositValue is double ? depositValue.toInt() :
  //         int.tryParse(depositValue.toString()) ?? 0);
  //       }
  //
  //
  //       totalDepositReturnBottles += 20.0 * bottleCount;
  //       print(totalDepositReturnBottles);
  //       print("routebasedddddddddddddddddddd");
  //     }
  //     final couponBookCountSnapshot = await db
  //         .collection("BILLS")
  //     // .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .count()
  //         .get();
  //     final couponBookListSnapshot = await db
  //         .collection("BILLS")
  //     // .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .get();
  //     final couponBookAmountSnapshot = await db
  //         .collection("BILLS")
  //     // .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .aggregate(sum('COUPON_AMOUNT'))
  //         .get();
  //     print(totalCouponBookSaleAmount);
  //     print(totalCouponBookSaleCount);
  //     totalCouponBookSaleCount = 0;
  //     totalCouponBookSaleAmount = 0;
  //     totalCouponsFromData = 0;
  //     totalCouponBookSaleCount = couponBookCountSnapshot.count ?? 0;
  //
  //     double totalAmountWithVat = 0.0;
  //     if (couponBookListSnapshot.docs.isNotEmpty) {
  //       for (var doc in couponBookListSnapshot.docs) {
  //         final report = SalesReportModelForSe.fromMap(doc.data());
  //         final data = doc.data();
  //         final couponData = data['COUPON_DATA'] as Map<String, dynamic>?;
  //         if (couponData != null && couponData.isNotEmpty) {
  //           totalCouponsFromData += couponData.length;
  //         }
  //         // Use couponAmountBook directly if available, otherwise calculate from couponData
  //         double itemAmount = report.couponAmountBook;
  //
  //         if (itemAmount == 0 && report.couponData.isNotEmpty) {
  //           // Fallback: calculate from couponData
  //           final couponMap = Map<String, dynamic>.from(report.couponData);
  //           double couponSubtotal = 0;
  //           for (final entry in couponMap.entries) {
  //             final couponData = Map<String, dynamic>.from(entry.value);
  //             final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
  //             final price = (couponData['PRICE'] ?? 0).toDouble();
  //             couponSubtotal += quantity * price;
  //           }
  //           itemAmount = couponSubtotal;
  //         }
  //
  //         final String taxCategory =
  //         (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
  //             .toUpperCase();
  //         final bool isExcluding = taxCategory == 'EXCLUDING';
  //         final double vatAmount = itemAmount * 0.05;
  //
  //         if (isExcluding && itemAmount > 0 && vatAmount > 0) {
  //           print("if section.");
  //           totalAmountWithVat += itemAmount + vatAmount;
  //           print(totalAmountWithVat);
  //         } else {
  //           print("else section section.");
  //           totalAmountWithVat += itemAmount;
  //         }
  //       }
  //     }
  //
  //     if (couponBookListSnapshot.docs.isNotEmpty && totalAmountWithVat > 0) {
  //       totalCouponBookSaleAmount = totalAmountWithVat;
  //       debugPrint("ifamount..... : $totalCouponBookSaleAmount");
  //     } else {
  //       totalCouponBookSaleAmount =
  //           couponBookAmountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
  //     }
  //
  //
  //
  //     totalSalesAmount = results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0;
  //     totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
  //     totalCountByCard = results[2].count ?? 0;
  //     totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
  //     totalSalesByCorporateCustomersCount = results[4].count ?? 0;
  //     totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
  //     totalSalesByCashAmountCount = results[6].count ?? 0;
  //     totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
  //     totalPenaltyCount = results[8].count ?? 0;
  //     totalStaffCount = results[9].count ?? 0;
  //     totalCompletedStaffCount = results[10].count ?? 0;
  //     depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
  //     depositReturnedCount  = results[12].count ?? 0;
  //     salesByCreditInfo = results[13].getSum('CREDIT') ?? 0;
  //     salesByCreditCountInfo = results[14].count ?? 0;
  //     totalSalesCouponAmount = results[15].getSum('COUPON') ?? 0;
  //     totalSalesCouponCount = results[16].count ?? 0;
  //     // totalCouponBookSaleAmount = results[17].getSum('COUPON_AMOUNT') ?? 0;
  //     totalCouponBookSaleCount = results[18].count ?? 0;
  //
  //     totalLostAmount = (results[19].getSum('LOST_AMOUNT') ?? 0).toDouble();
  //     returnTotal = (results[20].getSum('RETURN_AMOUNT') ?? 0).toDouble();
  //     couponReceivedCash = (results[21].getSum('CASH') ?? 0).toDouble();
  //     cashToCardTransfer = (results[22].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
  //     cardToCashTransfer = (results[23].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
  //     salesByCreditInfo = salesByCreditInfo!- totalLostAmount + (returnTotal);
  //     totalSalesByCashAmount = totalSalesByCashAmount + totalLostAmount;
  //     totalSalesByCashAmount = totalSalesByCashAmount - cashToCardTransfer + cardToCashTransfer;
  //     totalSalesByCardAmount = totalSalesByCardAmount + cashToCardTransfer - cardToCashTransfer;
  //
  //     double totalReceivedDebug = (totalSalesByCashAmount + totalSalesByCardAmount + shortageAmount) - depositReturnedAmount.abs();
  //
  //     debugPrint("==== DEBUG RECEIVED AMOUNT CALCULATION ====");
  //     debugPrint("totalSalesByCashAmount: $totalSalesAmount");
  //     debugPrint("totalSalesByCardAmount: $totalSalesByCardAmount");
  //     debugPrint("shortageAmount: $shortageAmount");
  //     debugPrint("depositReturnedAmount (abs): ${depositReturnedAmount.abs()}");
  //     debugPrint("------------------------------------------");
  //     debugPrint("FINAL COUPON AMOUNT : $totalCouponBookSaleAmount");
  //     debugPrint("==========================================");
  //
  //     notifyListeners();
  //   }catch(e){
  //     debugPrint("djjjjjjjjjjjj : "+e.toString());
  //   }
  //   finally {
  //
  //     isFetchingSalesReport = false;
  //   }
  // }
  /// backend function fetchAllSalesCountAndAmounts
  // Future<void> fetchAllSalesCountAndAmounts(
  //     DateTime startDate, DateTime endDate) async {
  //   if (isFetchingSalesReport) {
  //     return;
  //   }
  //
  //   try {
  //     isFetchingSalesReport = true;
  //     notifyListeners();
  //
  //     // Format dates to YYYY-MM-DD to avoid server-side timezone shifts
  //     final startDateStr =
  //         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
  //     final endDateStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     // TODO: Replace with your actual backend URL base
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/all-sales-count-and-amounts?startDate=$startDateStr&endDate=$endDateStr");
  //
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final jsonResponse = jsonDecode(response.body);
  //       if (jsonResponse['success'] == true) {
  //         final data = jsonResponse['data'];
  //
  //         // Assign response variables exactly matching original state values
  //         totalSalesAmount = (data['totalSalesAmount'] ?? 0).toDouble();
  //         depositReturnedAmount =
  //             (data['depositReturnedAmount'] ?? 0).toDouble();
  //         depositReturnedCount = (data['depositReturnedCount'] ?? 0).toInt();
  //         totalSalesByCardAmount =
  //             (data['totalSalesByCardAmount'] ?? 0).toDouble();
  //         totalSalesByCashAmount =
  //             (data['totalSalesByCashAmount'] ?? 0).toDouble();
  //         totalSalesByCashAmountCount =
  //             (data['totalSalesByCashAmountCount'] ?? 0).toInt();
  //         totalSalesByCorporateCustomers =
  //             (data['totalSalesByCorporateCustomers'] ?? 0).toDouble();
  //         totalSalesByCorporateCustomersCount =
  //             (data['totalSalesByCorporateCustomersCount'] ?? 0).toInt();
  //         totalPenalty = (data['totalPenalty'] ?? 0).toDouble();
  //         totalPenaltyCount = (data['totalPenaltyCount'] ?? 0).toInt();
  //         totalStaffCount = (data['totalStaffCount'] ?? 0).toInt();
  //         totalCompletedStaffCount =
  //             (data['totalCompletedStaffCount'] ?? 0).toInt();
  //         shortageAmount = (data['shortageAmount'] ?? 0).toDouble();
  //         shortageCount = (data['shortageCount'] ?? 0).toInt();
  //         excessCount = (data['excessCount'] ?? 0).toInt();
  //         excessAmount = (data['excessAmount'] ?? 0).toDouble();
  //         salesByCreditInfo = (data['salesByCreditInfo'] ?? 0).toDouble();
  //         salesByCreditCountInfo =
  //             (data['salesByCreditCountInfo'] ?? 0).toInt();
  //         totalSalesCouponAmount =
  //             (data['totalSalesCouponAmount'] ?? 0).toDouble();
  //         totalSalesCouponCount = (data['totalSalesCouponCount'] ?? 0).toInt();
  //         totalCouponBookSaleAmount =
  //             (data['totalCouponBookSaleAmount'] ?? 0).toDouble();
  //         totalCouponBookSaleCount =
  //             (data['totalCouponBookSaleCount'] ?? 0).toInt();
  //         totalDepositReturnBottles =
  //             (data['totalDepositReturnBottles'] ?? 0).toDouble();
  //         saleByCouponAmount = (data['saleByCouponAmount'] ?? 0).toDouble();
  //         couponReceivedCash = (data['couponReceivedCash'] ?? 0).toDouble();
  //         cashToCardTransfer = (data['cashToCardTransfer'] ?? 0).toDouble();
  //         cardToCashTransfer = (data['cardToCashTransfer'] ?? 0).toDouble();
  //         returnTotal = (data['returnTotal'] ?? 0).toDouble();
  //         totalLostAmount = (data['totalLostAmount'] ?? 0).toDouble();
  //         totalCouponsFromData = (data['totalCouponsFromData'] ?? 0).toInt();
  //         totalCountByCard = (data['totalCountByCard'] ?? 0).toInt();
  //         totalSalesByOnlineAmount =
  //             (data["totalSalesByOnlineAmount"] ?? 0).toDouble(); // ★ NEW
  //         totalCountByOnline = data["totalCountByOnline"] ?? 0;
  //       } else {
  //         throw Exception(
  //             jsonResponse['message'] ?? 'Failed to load report data');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //   } catch (e, stackTrace) {
  //     print("Exception while fetching sales report count and amounts: $e");
  //     print(stackTrace);
  //     // Add additional app exception logging / UI toast notification logic here
  //   } finally {
  //     isFetchingSalesReport = false;
  //     notifyListeners();
  //   }
  // }

  ///  big query function fetchAllSalesCountAndAmounts

  Future<void> fetchAllSalesCountAndAmounts(
      DateTime startDate, DateTime endDate) async {
    if (isFetchingSalesReport) {
      return;
    }
    try {
      isFetchingSalesReport = true;

      // Format dates to YYYY-MM-DD to avoid timezone shifts
      final startDateStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      final url = Uri.parse(
          "$backendUrl/api/finance-manager/all-sales-count-and-amounts-bq?startDate=$startDateStr&endDate=$endDateStr");

      // ✅ Added explicit web headers and 60s timeout to prevent browser drop
      final response = await http.get(
        url,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ).timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final data = jsonResponse['data'] as Map<String, dynamic>? ?? {};

          // Helper to safely parse numbers whether returned as int, double, or num
          double toDouble(dynamic v) => (v is num)
              ? v.toDouble()
              : (double.tryParse(v?.toString() ?? '') ?? 0.0);
          int toInt(dynamic v) =>
              (v is num) ? v.toInt() : (int.tryParse(v?.toString() ?? '') ?? 0);

          totalSalesAmount = toDouble(data['totalSalesAmount']);
          depositReturnedAmount = toDouble(data['depositReturnedAmount']);
          depositReturnedCount = toInt(data['depositReturnedCount']);
          totalSalesByCardAmount = toDouble(data['totalSalesByCardAmount']);
          totalSalesByCashAmount = toDouble(data['totalSalesByCashAmount']);
          totalSalesByCashAmountCount =
              toInt(data['totalSalesByCashAmountCount']);
          totalSalesByCorporateCustomers =
              toDouble(data['totalSalesByCorporateCustomers']);
          totalSalesByCorporateCustomersCount =
              toInt(data['totalSalesByCorporateCustomersCount']);
          totalPenalty = toDouble(data['totalPenalty']);
          totalPenaltyCount = toInt(data['totalPenaltyCount']);
          totalStaffCount = toInt(data['totalStaffCount']);
          totalCompletedStaffCount = toInt(data['totalCompletedStaffCount']);
          shortageAmount = toDouble(data['shortageAmount']);
          shortageCount = toInt(data['shortageCount']);
          excessCount = toInt(data['excessCount']);
          excessAmount = toDouble(data['excessAmount']);
          salesByCreditInfo = toDouble(data['salesByCreditInfo']);
          salesByCreditCountInfo = toInt(data['salesByCreditCountInfo']);
          totalSalesCouponAmount = toDouble(data['totalSalesCouponAmount']);
          totalSalesCouponCount = toInt(data['totalSalesCouponCount']);
          totalCouponBookSaleAmount =
              toDouble(data['totalCouponBookSaleAmount']);
          totalCouponBookSaleCount = toInt(data['totalCouponBookSaleCount']);
          totalDepositReturnBottles =
              toDouble(data['totalDepositReturnBottles']);
          saleByCouponAmount = toDouble(data['saleByCouponAmount']);
          couponReceivedCash = toDouble(data['couponReceivedCash']);
          cashToCardTransfer = toDouble(data['cashToCardTransfer']);
          cardToCashTransfer = toDouble(data['cardToCashTransfer']);
          returnTotal = toDouble(data['returnTotal']);
          totalLostAmount = toDouble(data['totalLostAmount']);
          totalCouponsFromData = toInt(data['totalCouponsFromData']);
          totalCountByCard = toInt(data['totalCountByCard']);
          totalSalesByOnlineAmount = toDouble(data['totalSalesByOnlineAmount']);
          totalCountByOnline = toInt(data['totalCountByOnline']);
          // couponLeafCount = toInt(data['couponLeafCount']);
        } else {
          throw Exception(
              jsonResponse['message'] ?? 'Failed to load report data');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      print("Exception while fetching sales report count and amounts: $e");
      print(stackTrace);
    } finally {
      isFetchingSalesReport = false;
      safeNotifyListeners();
    }
  }

  /// normal function
  // Future<void> fetchAllSalesCountAndAmountsRegionWise(DateTime startDate, DateTime endDate,String regionId)
  // async {
  //   if (isFetchingSalesReport) {
  //     return;
  //   }
  //   print("staring.............");
  //   try {
  //     cashierSalesReportAmountList.clear();
  //     cashierSalesReportCountList.clear();
  //     isFetchingSalesReport = true;
  //     totalSalesAmount = 0;
  //     depositReturnedAmount=0;
  //     totalSalesByCardAmount = 0;
  //     totalSalesByCashAmount = 0;
  //     totalSalesByCashAmountCount = 0;
  //     totalSalesByCorporateCustomers = 0;
  //     totalSalesByCorporateCustomersCount = 0;
  //     totalPenalty = 0;
  //     totalPenaltyCount = 0;
  //     totalStaffCount = 0;
  //     totalCompletedStaffCount = 0;
  //     shortageAmount=0;
  //     shortageCount=0;
  //     excessCount=0;
  //     excessAmount=0;
  //     salesByCreditInfo = 0.0;
  //     salesByCreditCount = 0;
  //     salesByCreditCountInfo = 0;
  //     totalSalesCouponAmount = 0;
  //     totalSalesCouponCount = 0;
  //     totalCouponsFromData = 0;
  //     saleByCouponAmount =0.0;
  //     totalDepositReturnBottles = 0;
  //     couponReceivedCash = 0.0;
  //     cashToCardTransfer = 0.0;
  //     cardToCashTransfer = 0.0;
  //     returnTotal = 0.0;
  //     totalLostAmount = 0.0;
  //
  //     final startOfDay =
  //         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //     final endOfDay =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //     final results = await Future.wait([
  //       db
  //           .collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .aggregate(sum('SALES_AMOUNT_TOTAL_ONLY'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("PAYMENT_TYPE", arrayContains: "CARD")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('CARD'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("CARD", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('GRAND_TOTAL'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .count()
  //           .get(),
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('CASH'))
  //           .get(),
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("CASH", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //       db
  //           .collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('TOTAL_PRICE'))
  //           .get(),
  //       db.collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .count()
  //           .get(),
  //       db.collection("STAFF_DETAILS")
  //           .where("STAFF_JOB_ROLE", whereIn: ["Sales Executive","Salesman","Driver"])
  //           .count()
  //           .get(),
  //       db.collection("CASHIER_SETTLEMENT")
  //           .where("STAFF_JOB_ROLE", whereIn: ["Sales Executive","Salesman","Driver"])
  //           .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //           .count()
  //           .get(),
  //       db.collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
  //           .where("RETURN_AMOUNT", isLessThan: 0)
  //           .aggregate(sum('RETURN_AMOUNT'))
  //           .get(),
  //       db.collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
  //           // .where("RETURN_AMOUNT", isLessThan: 0)
  //           // .aggregate(sum('RETURN_AMOUNT'))
  //           .count()
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('CREDIT'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .count()
  //           .get(),
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('COUPON'))
  //           .get(),
  //       // Credit Payments Count
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("COUPON", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("LOST_AMOUNT", isGreaterThan: 0)
  //           .aggregate(sum('LOST_AMOUNT'))
  //           .get(), // results[17]
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .aggregate(sum('RETURN_AMOUNT'))
  //           .get(), // results[18]
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "COUPON_RECEIVED")
  //           .aggregate(sum('CASH'))
  //           .get(), // results[19]
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
  //           .where("FROM_TYPE", isEqualTo: "CASH")
  //           .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver'])
  //           .aggregate(sum('TRANSFER_AMOUNT'))
  //           .get(), // results[20]
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
  //           .where("FROM_TYPE", isEqualTo: "CARD")
  //           .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver'])
  //           .aggregate(sum('TRANSFER_AMOUNT'))
  //           .get(), // results[21]
  //     ]);
  //     QuerySnapshot<Map<String, dynamic>> couponSaleBills = await db
  //         .collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("PAYMENT_TYPE", arrayContains: "COUPON")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .get();
  //
  //     for (var doc in couponSaleBills.docs) {
  //       final data = doc.data();
  //       final couponCount = (data["COUPON_COUNT"] ?? 0).toDouble();
  //       final unitPrice = (data["COUPON_LEAF_PRICE"] ?? 0).toDouble();
  //
  //       if (couponCount > 0 && unitPrice > 0) {
  //         final couponSaleAmount = couponCount * unitPrice;
  //         saleByCouponAmount += couponSaleAmount;
  //         print("Bill ${doc.id}: $couponCount bottles × $unitPrice = $couponSaleAmount AED");
  //       }
  //     }
  //
  //     QuerySnapshot<Map<String, dynamic>> shortageSnapshot = await db
  //         .collection("SHORTAGE_OR_EXCESS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("TYPE", isEqualTo: "Shortage")
  //         .where("APPROVAL_STATUS", whereIn: ["PENDING", 'REJECT'])
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     for (var doc in shortageSnapshot.docs) {
  //       final data = doc.data();
  //       List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
  //
  //       for (var product in otherProducts) {
  //         int qty = product["quantity"] ?? 0;
  //         double price = (product["PRICE"] ?? 0.0).toDouble();
  //         shortageAmount += price * qty;
  //         shortageCount += qty;
  //       }
  //     }
  //
  //
  //     QuerySnapshot<Map<String, dynamic>> excessSnapshot = await db
  //         .collection("SHORTAGE_OR_EXCESS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("TYPE", isEqualTo: "Excess")
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     for (var doc in excessSnapshot.docs) {
  //       final data = doc.data();
  //       List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
  //
  //       for (var product in otherProducts) {
  //         int qty = product["quantity"] ?? 0;
  //         double price = (product["PRICE"] ?? 0.0).toDouble();
  //         excessAmount += price * qty;
  //         excessCount += qty;
  //       }
  //     }
  //
  //     QuerySnapshot<Map<String, dynamic>> depositReturnSnapshot = await db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
  //         // .where("RETURN_AMOUNT", isLessThan: 0)
  //         .get();
  //     for (var doc in depositReturnSnapshot.docs) {
  //       final data = doc.data();
  //       print("ddaaaaaaaaaaaaaaad: ${doc.id}");
  //       int bottleCount = 0;
  //
  //       if (data["FIVE_GALLON_BOTTLE"] != null &&
  //           data["FIVE_GALLON_BOTTLE"] is Map) {
  //         var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
  //         bottleCount = depositValue is int ? depositValue :
  //         (depositValue is double ? depositValue.toInt() :
  //         int.tryParse(depositValue.toString()) ?? 0);
  //       }
  //
  //
  //       totalDepositReturnBottles += 20.0 * bottleCount;
  //       print(totalDepositReturnBottles);
  //       print("corectvaluessssssssssssssssssss");
  //     }
  //
  //     final couponBookCountSnapshot = await db
  //         .collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .count()
  //         .get();
  //     final couponBookListSnapshot = await db
  //         .collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .get();
  //     final couponBookAmountSnapshot = await db
  //         .collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .aggregate(sum('COUPON_AMOUNT'))
  //         .get();
  //     print(totalCouponBookSaleAmount);
  //     print(totalCouponBookSaleCount);
  //     totalCouponBookSaleCount = 0;
  //     totalCouponBookSaleAmount = 0;
  //     totalCouponsFromData = 0;
  //     totalCouponBookSaleCount = couponBookCountSnapshot.count ?? 0;
  //
  //     double totalAmountWithVat = 0.0;
  //     if (couponBookListSnapshot.docs.isNotEmpty) {
  //       for (var doc in couponBookListSnapshot.docs) {
  //         final report = SalesReportModelForSe.fromMap(doc.data());
  //         final data = doc.data();
  //         final couponData = data['COUPON_DATA'] as Map<String, dynamic>?;
  //         if (couponData != null && couponData.isNotEmpty) {
  //           totalCouponsFromData += couponData.length;
  //         }
  //         // Use couponAmountBook directly if available, otherwise calculate from couponData
  //         double itemAmount = report.couponAmountBook;
  //
  //         if (itemAmount == 0 && report.couponData.isNotEmpty) {
  //           // Fallback: calculate from couponData
  //           final couponMap = Map<String, dynamic>.from(report.couponData);
  //           double couponSubtotal = 0;
  //           for (final entry in couponMap.entries) {
  //             final couponData = Map<String, dynamic>.from(entry.value);
  //             final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
  //             final price = (couponData['PRICE'] ?? 0).toDouble();
  //             couponSubtotal += quantity * price;
  //           }
  //           itemAmount = couponSubtotal;
  //         }
  //
  //         final String taxCategory =
  //         (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
  //             .toUpperCase();
  //         final bool isExcluding = taxCategory == 'EXCLUDING';
  //         final double vatAmount = itemAmount * 0.05;
  //
  //         if (isExcluding && itemAmount > 0 && vatAmount > 0) {
  //           totalAmountWithVat += itemAmount + vatAmount;
  //         } else {
  //           totalAmountWithVat += itemAmount;
  //         }
  //       }
  //     }
  //
  //     if (couponBookListSnapshot.docs.isNotEmpty && totalAmountWithVat > 0) {
  //       totalCouponBookSaleAmount = totalAmountWithVat;
  //       debugPrint("ifamount .............. : $totalCouponBookSaleAmount");
  //     } else {
  //       totalCouponBookSaleAmount =
  //           couponBookAmountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
  //     }
  //
  //     totalSalesAmount = results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0;
  //     totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
  //     totalCountByCard = results[2].count ?? 0;
  //     totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
  //     totalSalesByCorporateCustomersCount = results[4].count ?? 0;
  //     totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
  //     totalSalesByCashAmountCount = results[6].count ?? 0;
  //     totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
  //     totalPenaltyCount = results[8].count ?? 0;
  //     totalStaffCount = results[9].count ?? 0;
  //     totalCompletedStaffCount = results[10].count ?? 0;
  //     depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
  //     depositReturnedCount  = results[12].count ?? 0;
  //     salesByCreditInfo = results[13].getSum('CREDIT') ?? 0;
  //     salesByCreditCountInfo = results[14].count ?? 0;
  //     totalSalesCouponAmount = results[15].getSum('COUPON') ?? 0;
  //     totalSalesCouponCount = results[16].count ?? 0;
  //
  //     totalLostAmount = (results[17].getSum('LOST_AMOUNT') ?? 0).toDouble();
  //     returnTotal = (results[18].getSum('RETURN_AMOUNT') ?? 0).toDouble();
  //     couponReceivedCash = (results[19].getSum('CASH') ?? 0).toDouble();
  //     cashToCardTransfer = (results[20].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
  //     cardToCashTransfer = (results[21].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
  //
  //
  //     salesByCreditInfo = salesByCreditInfo! - totalLostAmount + returnTotal;
  //     totalSalesByCashAmount = totalSalesByCashAmount + totalLostAmount;
  //     totalSalesByCashAmount = totalSalesByCashAmount - cashToCardTransfer + cardToCashTransfer;
  //     totalSalesByCardAmount = totalSalesByCardAmount + cashToCardTransfer - cardToCashTransfer;
  //
  //     double totalReceivedDebug = (totalSalesByCashAmount + totalSalesByCardAmount + shortageAmount) - depositReturnedAmount.abs();
  //
  //     debugPrint("==== DEBUG RECEIVED AMOUNT CALCULATION ====");
  //     debugPrint("totalSalesByCashAmount: $totalSalesAmount");
  //     debugPrint("totalSalesByCardAmount: $totalSalesByCardAmount");
  //     debugPrint("shortageAmount: $shortageAmount");
  //     debugPrint("depositReturnedAmount (abs): ${depositReturnedAmount.abs()}");
  //     debugPrint("------------------------------------------");
  //     debugPrint("FINAL COUPON AMOUNT : $totalCouponBookSaleAmount");
  //     debugPrint("==========================================");
  //
  //     notifyListeners();
  //   }catch(e){
  //     debugPrint("djjjjjjjjjjjj : "+e.toString());
  //   }
  //   finally {
  //
  //     isFetchingSalesReport = false;
  //   }
  // }
  /// backend function

  // Future<void> fetchAllSalesCountAndAmountsRegionWise(
  //     DateTime startDate, DateTime endDate, String regionId)
  // async {
  //   if (isFetchingSalesReport) {
  //     return;
  //   }
  //
  //   try {
  //     isFetchingSalesReport = true;
  //     notifyListeners();
  //
  //     // Format dates to YYYY-MM-DD to avoid server-side timezone shifts
  //     final startDateStr =
  //         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
  //     final endDateStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     // TODO: Replace with your actual backend URL base
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/region-wise-sales-count-and-amounts?startDate=$startDateStr&endDate=$endDateStr&regionId=$regionId");
  //
  //     // ADDED: Accept JSON headers
  //     final response = await http.get(url, headers: {
  //       'Accept': 'application/json',
  //     });
  //
  //     if (response.statusCode == 200) {
  //       final jsonResponse = jsonDecode(response.body);
  //       if (jsonResponse['success'] == true) {
  //         final data = jsonResponse['data'];
  //
  //         // Assign response variables exactly matching original state values
  //         totalSalesAmount = (data['totalSalesAmount'] ?? 0).toDouble();
  //         depositReturnedAmount = (data['depositReturnedAmount'] ?? 0).toDouble();
  //         depositReturnedCount = (data['depositReturnedCount'] ?? 0).toInt();
  //         totalSalesByCardAmount = (data['totalSalesByCardAmount'] ?? 0).toDouble();
  //         totalSalesByCashAmount = (data['totalSalesByCashAmount'] ?? 0).toDouble();
  //         totalSalesByCashAmountCount = (data['totalSalesByCashAmountCount'] ?? 0).toInt();
  //         totalSalesByCorporateCustomers = (data['totalSalesByCorporateCustomers'] ?? 0).toDouble();
  //         totalSalesByCorporateCustomersCount = (data['totalSalesByCorporateCustomersCount'] ?? 0).toInt();
  //         totalPenalty = (data['totalPenalty'] ?? 0).toDouble();
  //         totalPenaltyCount = (data['totalPenaltyCount'] ?? 0).toInt();
  //         totalStaffCount = (data['totalStaffCount'] ?? 0).toInt();
  //         totalCompletedStaffCount = (data['totalCompletedStaffCount'] ?? 0).toInt();
  //         shortageAmount = (data['shortageAmount'] ?? 0).toDouble();
  //         shortageCount = (data['shortageCount'] ?? 0).toInt();
  //         excessCount = (data['excessCount'] ?? 0).toInt();
  //         excessAmount = (data['excessAmount'] ?? 0).toDouble();
  //         salesByCreditInfo = (data['salesByCreditInfo'] ?? 0).toDouble();
  //         salesByCreditCountInfo = (data['salesByCreditCountInfo'] ?? 0).toInt();
  //         totalSalesCouponAmount = (data['totalSalesCouponAmount'] ?? 0).toDouble();
  //         totalSalesCouponCount = (data['totalSalesCouponCount'] ?? 0).toInt();
  //         totalCouponBookSaleAmount = (data['totalCouponBookSaleAmount'] ?? 0).toDouble();
  //         totalCouponBookSaleCount = (data['totalCouponBookSaleCount'] ?? 0).toInt();
  //         totalDepositReturnBottles = (data['totalDepositReturnBottles'] ?? 0).toDouble();
  //         saleByCouponAmount = (data['saleByCouponAmount'] ?? 0).toDouble();
  //         couponReceivedCash = (data['couponReceivedCash'] ?? 0).toDouble();
  //         cashToCardTransfer = (data['cashToCardTransfer'] ?? 0).toDouble();
  //         cardToCashTransfer = (data['cardToCashTransfer'] ?? 0).toDouble();
  //         returnTotal = (data['returnTotal'] ?? 0).toDouble();
  //         totalLostAmount = (data['totalLostAmount'] ?? 0).toDouble();
  //         totalCouponsFromData = (data['totalCouponsFromData'] ?? 0).toInt();
  //         totalCountByCard = (data['totalCountByCard'] ?? 0).toInt();
  //         totalSalesByOnlineAmount = (data['totalSalesByOnlineAmount'] ?? 0).toDouble();
  //         totalCountByOnline = (data['totalCountByOnline'] ?? 0).toInt();
  //
  //       } else {
  //         throw Exception(
  //             jsonResponse['message'] ?? 'Failed to load report data');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //   } on http.ClientException catch (e) {
  //     // ADDED: Explicitly catch network errors
  //     print("Network Error: Could not connect to the backend. Please check if the Node.js server is running on $backendUrl. Details: $e");
  //     // Add a Toast/Snackbar here to tell the user: "Backend server is offline"
  //   } catch (e, stackTrace) {
  //     print("Exception while fetching region-wise sales report: $e");
  //     print(stackTrace);
  //     // Add additional app exception logging / UI toast notification logic here
  //   } finally {
  //     isFetchingSalesReport = false;
  //     notifyListeners();
  //   }
  // }

  /// big query fetchAllSalesCountAndAmountsRegionWise
  Future<void> fetchAllSalesCountAndAmountsRegionWise(
      DateTime startDate, DateTime endDate, String regionId) async {
    if (isFetchingSalesReport) {
      return;
    }
    try {
      isFetchingSalesReport = true;

      // Format dates to YYYY-MM-DD to avoid server-side timezone shifts
      final startDateStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      final url = Uri.parse(
          "$backendUrl/api/finance-manager/region-wise-sales-count-and-amounts-bq?startDate=$startDateStr&endDate=$endDateStr&regionId=$regionId");

      final response = await http.get(
        url,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final data = jsonResponse['data'] as Map<String, dynamic>? ?? {};

          // Helper to safely parse numbers whether returned as int, double, or num
          double toDouble(dynamic v) => (v is num)
              ? v.toDouble()
              : (double.tryParse(v?.toString() ?? '') ?? 0.0);
          int toInt(dynamic v) =>
              (v is num) ? v.toInt() : (int.tryParse(v?.toString() ?? '') ?? 0);

          // Assign response variables exactly matching original state values
          totalSalesAmount = toDouble(data['totalSalesAmount']);
          totalSaleAmount = totalSalesAmount;
          depositReturnedAmount = toDouble(data['depositReturnedAmount']);
          depositReturnedCount = toInt(data['depositReturnedCount']);
          totalSalesByCardAmount = toDouble(data['totalSalesByCardAmount']);
          totalSalesByCashAmount = toDouble(data['totalSalesByCashAmount']);
          totalSalesByCashAmountCount =
              toInt(data['totalSalesByCashAmountCount']);
          totalSalesByCorporateCustomers =
              toDouble(data['totalSalesByCorporateCustomers']);
          totalSalesByCorporateCustomersCount =
              toInt(data['totalSalesByCorporateCustomersCount']);
          totalPenalty = toDouble(data['totalPenalty']);
          totalPenaltyCount = toInt(data['totalPenaltyCount']);
          totalStaffCount = toInt(data['totalStaffCount']);
          totalCompletedStaffCount = toInt(data['totalCompletedStaffCount']);
          shortageAmount = toDouble(data['shortageAmount']);
          shortageCount = toInt(data['shortageCount']);
          excessCount = toInt(data['excessCount']);
          excessAmount = toDouble(data['excessAmount']);
          salesByCreditInfo = toDouble(data['salesByCreditInfo']);
          salesByCreditCountInfo = toInt(data['salesByCreditCountInfo']);
          totalSalesCouponAmount = toDouble(data['totalSalesCouponAmount']);
          totalSalesCouponCount = toInt(data['totalSalesCouponCount']);
          totalCouponBookSaleAmount =
              toDouble(data['totalCouponBookSaleAmount']);
          totalCouponBookSaleCount = toInt(data['totalCouponBookSaleCount']);
          totalDepositReturnBottles =
              toDouble(data['totalDepositReturnBottles']);
          saleByCouponAmount = toDouble(data['saleByCouponAmount']);
          couponReceivedCash = toDouble(data['couponReceivedCash']);
          cashToCardTransfer = toDouble(data['cashToCardTransfer']);
          cardToCashTransfer = toDouble(data['cardToCashTransfer']);
          returnTotal = toDouble(data['returnTotal']);
          totalLostAmount = toDouble(data['totalLostAmount']);
          totalCouponsFromData = toInt(data['totalCouponsFromData']);
          totalCountByCard = toInt(data['totalCountByCard']);
          totalSalesByOnlineAmount = toDouble(data['totalSalesByOnlineAmount']);
          totalCountByOnline = toInt(data['totalCountByOnline']);
        } else {
          throw Exception(
              jsonResponse['message'] ?? 'Failed to load report data');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      print(
          "Network Error: Could not connect to the backend. Please check if the Node.js server is running on $backendUrl. Details: $e");
    } catch (e, stackTrace) {
      print("Exception while fetching region-wise sales report: $e");
      print(stackTrace);
    } finally {
      isFetchingSalesReport = false;
      safeNotifyListeners();
    }
  }

  /// For selected staff..........
  Future<void> fetchAllSalesCountAndAmountsForStaff(
      DateTime startDate, DateTime endDate, String staffId) async {
    print("staffid...." + staffId);
    if (isFetchingSalesReport) {
      return;
    }
    print("staring.............");
    try {
      cashierSalesReportAmountList.clear();
      cashierSalesReportCountList.clear();
      isFetchingSalesReport = true;
      totalSalesAmount = 0;
      depositReturnedAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;
      totalStaffCount = 0;
      totalCompletedStaffCount = 0;
      shortageAmount = 0;
      shortageCount = 0;
      excessCount = 0;
      excessAmount = 0;
      salesByCreditInfo = 0.0;
      salesByCreditCount = 0;
      salesByCreditCountInfo = 0;
      totalSalesCouponAmount = 0;
      totalSalesCouponCount = 0;
      totalCouponBookSaleAmount = 0;
      totalCouponBookSaleCount = 0;

      final startOfDay =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

      final endOfDay =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      final results = await Future.wait([
        db
            .collection("BILLS")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .aggregate(sum('TOTAL_SALES_AMOUNT'))
            .get(),

        db
            .collection("BILLS")
            .where("PAYMENT_TYPE", arrayContains: "CARD")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .aggregate(sum('CARD'))
            .get(),

        db
            .collection("BILLS")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("CARD", isGreaterThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),

        db
            .collection("BILLS")
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .count()
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .aggregate(sum('CASH'))
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .count()
            .get(),
        db
            .collection("STAFF_DETAILS")
            .where("STAFF_JOB_ROLE",
                whereIn: ["Sales Executive", "Salesman", "Driver"])
            .count()
            .get(),
        db
            .collection("CASHIER_SETTLEMENT")
            .where("STAFF_JOB_ROLE",
                whereIn: ["Sales Executive", "Salesman", "Driver"])
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
            .count()
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("RETURN_AMOUNT", isLessThan: 0)
            .aggregate(sum('RETURN_AMOUNT'))
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("RETURN_AMOUNT", isLessThan: 0)
            .aggregate(sum('RETURN_AMOUNT'))
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('CREDIT'))
            .get(),

        db
            .collection("BILLS")
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .count()
            .get(),
        db
            .collection("BILLS")
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('COUPON'))
            .get(),
        // Credit Payments Count
        db
            .collection("BILLS")
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("COUPON", isGreaterThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('COUPON_AMOUNT'))
            .get(),
        db
            .collection("BILLS")
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("COUPON_AMOUNT", isGreaterThan: 0)
            .count()
            .get(),
      ]);

      QuerySnapshot<Map<String, dynamic>> shortageSnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("TYPE", isEqualTo: "Shortage")
          .where("APPROVAL_STATUS", whereIn: ["PENDING", 'REJECT'])
          .where("ADDED_BY", isEqualTo: staffId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      for (var doc in shortageSnapshot.docs) {
        final data = doc.data();
        List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];

        for (var product in otherProducts) {
          int qty = product["quantity"] ?? 0;
          double price = (product["PRICE"] ?? 0.0).toDouble();
          shortageAmount += price * qty;
          shortageCount += qty;
        }
      }

      QuerySnapshot<Map<String, dynamic>> excessSnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("ADDED_BY", isEqualTo: staffId)
          .where("TYPE", isEqualTo: "Excess")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      for (var doc in excessSnapshot.docs) {
        final data = doc.data();
        List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];

        for (var product in otherProducts) {
          int qty = product["quantity"] ?? 0;
          double price = (product["PRICE"] ?? 0.0).toDouble();
          excessAmount += price * qty;
          excessCount += qty;
        }
      }

      totalSalesAmount = results[0].getSum('TOTAL_SALES_AMOUNT') ?? 0;
      totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
      totalSalesByCorporateCustomersCount = results[4].count ?? 0;
      totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
      totalSalesByCashAmountCount = results[6].count ?? 0;
      totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
      totalPenaltyCount = results[8].count ?? 0;
      totalStaffCount = results[9].count ?? 0;
      totalCompletedStaffCount = results[10].count ?? 0;
      depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
      depositReturnedCount = results[12].count ?? 0;
      salesByCreditInfo = results[13].getSum('CREDIT') ?? 0;
      salesByCreditCountInfo = results[14].count ?? 0;
      totalSalesCouponAmount = results[15].getSum('COUPON') ?? 0;
      totalSalesCouponCount = results[16].count ?? 0;
      totalCouponBookSaleAmount = results[17].getSum('COUPON_AMOUNT') ?? 0;
      totalCouponBookSaleCount = results[18].count ?? 0;

      double totalReceivedDebug =
          (totalSalesByCashAmount + totalSalesByCardAmount + shortageAmount) -
              depositReturnedAmount.abs();

      debugPrint("==== DEBUG RECEIVED AMOUNT CALCULATION ====");
      debugPrint("totalSalesByCashAmount: $totalSalesAmount");
      debugPrint("totalSalesByCardAmount: $totalSalesByCardAmount");
      debugPrint("shortageAmount: $shortageAmount");
      debugPrint("depositReturnedAmount (abs): ${depositReturnedAmount.abs()}");
      debugPrint("------------------------------------------");
      debugPrint("FINAL totalReceivedDebug: $totalReceivedDebug");
      debugPrint("==========================================");

      notifyListeners();
    } catch (e) {
      debugPrint("djjjjjjjjjjjj : " + e.toString());
    } finally {
      isFetchingSalesReport = false;
    }
  }

  /// Specific region

  // Future<void> fetchSalesCountAndAmountsByRegion(DateTime startDate, DateTime endDate, String regionId)
  // async {
  //   if (isFetchingSalesReport) {
  //     return;
  //   }
  //
  //   try {
  //     _clearAllSalesData();
  //     isFetchingSalesReport = true;
  //     final startOfDay =
  //         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //     final endOfDay =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //     final results = await Future.wait([
  //       db
  //           .collection("BILLS")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .aggregate(sum('SALES_AMOUNT_TOTAL_ONLY'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("PAYMENT_TYPE", arrayContains: "CARD")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('CARD'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("CARD", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('GRAND_TOTAL'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .count()
  //           .get(),
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('CASH'))
  //           .get(),
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("CASH", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //       db
  //           .collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('TOTAL_PRICE'))
  //           .get(),
  //       db.collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("AGREEMENT_TYPE", isEqualTo: "LOST")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .count()
  //           .get(),
  //       db.collection("STAFF_DETAILS")
  //           .where("STAFF_JOB_ROLE", whereIn: ["Sales Executive","Salesman","Driver"])
  //           .count()
  //           .get(),
  //       db.collection("CASHIER_SETTLEMENT")
  //           .where("STAFF_JOB_ROLE", whereIn: ["Sales Executive","Salesman","Driver"])
  //           .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //           .count()
  //           .get(),
  //       db.collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
  //           .where("RETURN_AMOUNT", isLessThan: 0)
  //           .aggregate(sum('RETURN_AMOUNT'))
  //           .get(),
  //       db.collection("SERVICE_AGREEMENTS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
  //       // .where("RETURN_AMOUNT", isLessThan: 0)
  //       // .aggregate(sum('RETURN_AMOUNT'))
  //           .count()
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('CREDIT'))
  //           .get(),
  //
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .count()
  //           .get(),
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .aggregate(sum('COUPON'))
  //           .get(),
  //       // Credit Payments Count
  //       db.collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("COUPON", isGreaterThan: 0)
  //           .count()
  //           .get(),
  //
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("LOST_AMOUNT", isGreaterThan: 0)
  //           .aggregate(sum('LOST_AMOUNT'))
  //           .get(), // results[17] → totalLostAmount
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //           .aggregate(sum('RETURN_AMOUNT'))
  //           .get(), // results[18] → returnTotal
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "COUPON_RECEIVED")
  //           .aggregate(sum('CASH'))
  //           .get(), // results[19] → couponReceivedCash
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
  //           .where("FROM_TYPE", isEqualTo: "CASH")
  //           .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver'])
  //           .aggregate(sum('TRANSFER_AMOUNT'))
  //           .get(), // results[20] → cashToCardTransfer
  //
  //       db
  //           .collection("BILLS")
  //           .where("REGION_ID", isEqualTo: regionId)
  //           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //           .where("TYPE", isEqualTo: "EXCESS_TRANSFER")
  //           .where("FROM_TYPE", isEqualTo: "CARD")
  //           .where('STAFF_JOB_ROLE', whereIn: ['Salesman', 'Driver'])
  //           .aggregate(sum('TRANSFER_AMOUNT'))
  //           .get(),
  //     ]);
  //
  //
  //     QuerySnapshot<Map<String, dynamic>> shortageSnapshot = await db
  //         .collection("SHORTAGE_OR_EXCESS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("APPROVAL_STATUS", whereIn: ["PENDING", 'REJECT'])
  //         .where("TYPE", isEqualTo: "Shortage")
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     for (var doc in shortageSnapshot.docs) {
  //       final data = doc.data();
  //       List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
  //
  //       for (var product in otherProducts) {
  //         int qty = product["quantity"] ?? 0;
  //         double price = (product["PRICE"] ?? 0.0).toDouble();
  //         shortageAmount += price * qty;
  //         shortageCount += qty;
  //       }
  //     }
  //
  //
  //     QuerySnapshot<Map<String, dynamic>> excessSnapshot = await db
  //         .collection("SHORTAGE_OR_EXCESS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("TYPE", isEqualTo: "Excess")
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     for (var doc in excessSnapshot.docs) {
  //       final data = doc.data();
  //       List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
  //
  //       for (var product in otherProducts) {
  //         int qty = product["quantity"] ?? 0;
  //         double price = (product["PRICE"] ?? 0.0).toDouble();
  //         excessAmount += price * qty;
  //         excessCount += qty;
  //       }
  //     }
  //     totalDepositReturnBottles = 0;
  //     QuerySnapshot<Map<String, dynamic>> depositReturnSnapshot = await db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
  //     // .where("RETURN_AMOUNT", isLessThan: 0)
  //         .get();
  //     for (var doc in depositReturnSnapshot.docs) {
  //       final data = doc.data();
  //       print("routecaseeeeeeeeeeeeeeeeee: ${doc.id}");
  //       int bottleCount = 0;
  //
  //       if (data["FIVE_GALLON_BOTTLE"] != null &&
  //           data["FIVE_GALLON_BOTTLE"] is Map) {
  //         var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
  //         bottleCount = depositValue is int ? depositValue :
  //         (depositValue is double ? depositValue.toInt() :
  //         int.tryParse(depositValue.toString()) ?? 0);
  //       }
  //
  //
  //       totalDepositReturnBottles += 20.0 * bottleCount;
  //       print(totalDepositReturnBottles);
  //       print("routebasedddddddddddddddddddd");
  //     }
  //
  //     final couponBookCountSnapshot = await db
  //         .collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .count()
  //         .get();
  //     final couponBookListSnapshot = await db
  //         .collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("COUPON_AMOUNT", isGreaterThan: 0)
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .get();
  //     final couponBookAmountSnapshot = await db
  //         .collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .aggregate(sum('COUPON_AMOUNT'))
  //         .get();
  //     print(totalCouponBookSaleAmount);
  //     print(totalCouponBookSaleCount);
  //     totalCouponBookSaleCount = 0;
  //     totalCouponBookSaleAmount = 0;
  //     totalCouponsFromData = 0;
  //     totalCouponBookSaleCount = couponBookCountSnapshot.count ?? 0;
  //
  //     double totalAmountWithVat = 0.0;
  //     if (couponBookListSnapshot.docs.isNotEmpty) {
  //       for (var doc in couponBookListSnapshot.docs) {
  //         final report = SalesReportModelForSe.fromMap(doc.data());
  //         final data = doc.data();
  //         final couponData = data['COUPON_DATA'] as Map<String, dynamic>?;
  //         if (couponData != null && couponData.isNotEmpty) {
  //           totalCouponsFromData += couponData.length;
  //         }
  //         // Use couponAmountBook directly if available, otherwise calculate from couponData
  //         double itemAmount = report.couponAmountBook;
  //
  //         if (itemAmount == 0 && report.couponData.isNotEmpty) {
  //           // Fallback: calculate from couponData
  //           final couponMap = Map<String, dynamic>.from(report.couponData);
  //           double couponSubtotal = 0;
  //           for (final entry in couponMap.entries) {
  //             final couponData = Map<String, dynamic>.from(entry.value);
  //             final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
  //             final price = (couponData['PRICE'] ?? 0).toDouble();
  //             couponSubtotal += quantity * price;
  //           }
  //           itemAmount = couponSubtotal;
  //         }
  //
  //         final String taxCategory =
  //         (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
  //             .toUpperCase();
  //         final bool isExcluding = taxCategory == 'EXCLUDING';
  //         final double vatAmount = report.vatAmount;
  //
  //         if (isExcluding && itemAmount > 0 && vatAmount > 0) {
  //           totalAmountWithVat += itemAmount + vatAmount;
  //         } else {
  //           totalAmountWithVat += itemAmount;
  //         }
  //       }
  //     }
  //
  //     if (couponBookListSnapshot.docs.isNotEmpty && totalAmountWithVat > 0) {
  //       totalCouponBookSaleAmount = totalAmountWithVat;
  //     } else {
  //       totalCouponBookSaleAmount =
  //           couponBookAmountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
  //     }
  //
  //     QuerySnapshot<Map<String, dynamic>> couponSaleBills = await db
  //         .collection("BILLS")
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("PAYMENT_TYPE", arrayContains: "COUPON")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .get();
  //
  //     for (var doc in couponSaleBills.docs) {
  //       final data = doc.data();
  //       final couponCount = (data["COUPON_COUNT"] ?? 0).toDouble();
  //       final unitPrice = (data["COUPON_LEAF_PRICE"] ?? 0).toDouble();
  //
  //       if (couponCount > 0 && unitPrice > 0) {
  //         final couponSaleAmount = couponCount * unitPrice;
  //         saleByCouponAmount += couponSaleAmount;
  //         print("Bill ${doc.id}: $couponCount bottles × $unitPrice = $couponSaleAmount AED");
  //       }
  //     }
  //
  //     totalSalesAmount = results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0;
  //     totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
  //     totalCountByCard = results[2].count ?? 0;
  //     totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
  //     totalSalesByCorporateCustomersCount = results[4].count ?? 0;
  //     totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
  //     totalSalesByCashAmountCount = results[6].count ?? 0;
  //     totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
  //     totalPenaltyCount = results[8].count ?? 0;
  //     totalStaffCount = results[9].count ?? 0;
  //     totalCompletedStaffCount = results[10].count ?? 0;
  //     depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
  //     depositReturnedCount  = results[12].count ?? 0;
  //     salesByCreditInfo = results[13].getSum('CREDIT') ?? 0;
  //     salesByCreditCountInfo = results[14].count ?? 0;
  //     totalSalesCouponAmount = results[15].getSum('COUPON') ?? 0;
  //     totalSalesCouponCount = results[16].count ?? 0;
  //
  //     totalLostAmount = (results[17].getSum('LOST_AMOUNT') ?? 0).toDouble();
  //     returnTotal = (results[18].getSum('RETURN_AMOUNT') ?? 0).toDouble();
  //     couponReceivedCash = (results[19].getSum('CASH') ?? 0).toDouble();
  //     cashToCardTransfer = (results[20].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
  //     cardToCashTransfer = (results[21].getSum('TRANSFER_AMOUNT') ?? 0).toDouble();
  //
  //     salesByCreditInfo = salesByCreditInfo! - totalLostAmount + returnTotal;
  //     totalSalesByCashAmount = totalSalesByCashAmount + totalLostAmount;
  //     totalSalesByCashAmount = totalSalesByCashAmount - cashToCardTransfer + cardToCashTransfer;
  //     totalSalesByCardAmount = totalSalesByCardAmount + cashToCardTransfer - cardToCashTransfer;
  //
  //     double totalReceivedDebug = (totalSalesByCashAmount + totalSalesByCardAmount) - depositReturnedAmount.abs();
  //
  //     debugPrint("==== DEBUG RECEIVED AMOUNT CALCULATION ====");
  //     debugPrint("totalSalesByCashAmount: $totalSalesByCashAmount");
  //     debugPrint("totalSalesByCardAmount: $totalSalesByCardAmount");
  //     debugPrint("depositReturnedAmount (abs): ${depositReturnedAmount.abs()}");
  //     debugPrint("FINAL totalReceivedDebug: $totalReceivedDebug");
  //     debugPrint("shortageAmount: $shortageAmount");
  //
  //     debugPrint("------------------------------------------");
  //
  //     debugPrint("==========================================");
  //
  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("Error fetching regional sales report: ${e.toString()}");
  //   } finally {
  //     isFetchingSalesReport = false;
  //   }
  // }

  /// backend function
  Future<void> fetchSalesCountAndAmountsByRegion(
      DateTime startDate, DateTime endDate, String regionId) async {
    if (isFetchingSalesReport) {
      return;
    }

    try {
      _clearAllSalesData();
      isFetchingSalesReport = true;
      notifyListeners();

      final startStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      final url = Uri.parse(
          "$backendUrl/api/branch-manager/sales-count-and-amounts-by-region?startDate=$startStr&endDate=$endStr&regionId=$regionId");

      print("Fetching region sales count and amounts from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final data = jsonResponse['data'] ?? {};

          totalSalesAmount = (data['totalSalesAmount'] ?? 0.0).toDouble();
          depositReturnedAmount =
              (data['depositReturnedAmount'] ?? 0.0).toDouble();
          depositReturnedCount = (data['depositReturnedCount'] ?? 0).toInt();
          totalSalesByCardAmount =
              (data['totalSalesByCardAmount'] ?? 0.0).toDouble();
          totalSalesByCashAmount =
              (data['totalSalesByCashAmount'] ?? 0.0).toDouble();
          totalSalesByCashAmountCount =
              (data['totalSalesByCashAmountCount'] ?? 0).toInt();
          totalSalesByCorporateCustomers =
              (data['totalSalesByCorporateCustomers'] ?? 0.0).toDouble();
          totalSalesByCorporateCustomersCount =
              (data['totalSalesByCorporateCustomersCount'] ?? 0).toInt();
          totalPenalty = (data['totalPenalty'] ?? 0.0).toDouble();
          totalPenaltyCount = (data['totalPenaltyCount'] ?? 0).toInt();
          totalStaffCount = (data['totalStaffCount'] ?? 0).toInt();
          totalCompletedStaffCount =
              (data['totalCompletedStaffCount'] ?? 0).toInt();
          shortageAmount = (data['shortageAmount'] ?? 0.0).toDouble();
          shortageCount = (data['shortageCount'] ?? 0).toInt();
          excessCount = (data['excessCount'] ?? 0).toInt();
          excessAmount = (data['excessAmount'] ?? 0.0).toDouble();
          salesByCreditInfo = (data['salesByCreditInfo'] ?? 0.0).toDouble();
          salesByCreditCountInfo =
              (data['salesByCreditCountInfo'] ?? 0).toInt();
          totalSalesCouponAmount =
              (data['totalSalesCouponAmount'] ?? 0.0).toDouble();
          totalSalesCouponCount = (data['totalSalesCouponCount'] ?? 0).toInt();
          totalCouponBookSaleAmount =
              (data['totalCouponBookSaleAmount'] ?? 0.0).toDouble();
          totalCouponBookSaleCount =
              (data['totalCouponBookSaleCount'] ?? 0).toInt();
          totalDepositReturnBottles =
              (data['totalDepositReturnBottles'] ?? 0.0).toDouble();
          saleByCouponAmount = (data['saleByCouponAmount'] ?? 0.0).toDouble();
          couponReceivedCash = (data['couponReceivedCash'] ?? 0.0).toDouble();
          cashToCardTransfer = (data['cashToCardTransfer'] ?? 0.0).toDouble();
          cardToCashTransfer = (data['cardToCashTransfer'] ?? 0.0).toDouble();
          returnTotal = (data['returnTotal'] ?? 0.0).toDouble();
          totalLostAmount = (data['totalLostAmount'] ?? 0.0).toDouble();
          totalCouponsFromData = (data['totalCouponsFromData'] ?? 0).toInt();
          totalCountByCard = (data['totalCountByCard'] ?? 0).toInt();
          totalSalesByOnlineAmount =
              (data['totalSalesByOnlineAmount'] ?? 0.0).toDouble();
          totalCountByOnline = (data['totalCountByOnline'] ?? 0).toInt();

          // In the backend API (/api/branch-manager/sales-count-and-amounts-by-region),
          // totalLostAmount is added to totalSalesByCashAmount. However, in BILLS,
          // bottle lost sales already have CASH populated with the paid amount,
          // causing the lost bottle price to be doubled (+20 becomes +40).
          // We adjust totalSalesByCashAmount and salesByCreditInfo back to their true values.
          if (totalLostAmount > 0) {
            totalSalesByCashAmount = totalSalesByCashAmount - totalLostAmount;
            if (salesByCreditInfo != null && salesByCreditInfo! < 0) {
              salesByCreditInfo = salesByCreditInfo! + totalLostAmount;
            }
          }
        } else {
          throw Exception(jsonResponse['message'] ??
              'Failed to fetch regional sales count and amounts');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching regional sales report: ${e.toString()}");
    } finally {
      isFetchingSalesReport = false;
    }
  }

  void _clearAllSalesData() {
    cashierSalesReportAmountList.clear();
    cashierSalesReportCountList.clear();
    totalSalesAmount = 0;
    depositReturnedAmount = 0;
    totalSalesByCardAmount = 0;
    totalSalesByCashAmount = 0;
    totalSalesByCashAmountCount = 0;
    totalSalesByCorporateCustomers = 0;
    totalSalesByCorporateCustomersCount = 0;
    totalPenalty = 0;
    totalPenaltyCount = 0;
    totalStaffCount = 0;
    totalCompletedStaffCount = 0;
    shortageAmount = 0;
    shortageCount = 0;
    excessCount = 0;
    excessAmount = 0;
    saleByCouponAmount = 0;
    salesByCreditInfo = 0.0;
    salesByCreditCount = 0;
    salesByCreditCountInfo = 0;
    totalSalesCouponAmount = 0;
    totalSalesCouponCount = 0;
    totalCountByCard = 0;
    depositReturnedCount = 0;

    couponReceivedCash = 0.0;
    cashToCardTransfer = 0.0;
    cardToCashTransfer = 0.0;
    returnTotal = 0.0;
    totalLostAmount = 0.0;
    totalSalesByOnlineAmount = 0;
    totalCountByOnline = 0;
  }

  void _assignResults(List<AggregateQuerySnapshot> results) {
    totalSalesAmount = results[0].getSum('TOTAL_SALES_AMOUNT') ?? 0;
    totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
    totalCountByCard = results[2].count ?? 0;
    totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
    totalSalesByCorporateCustomersCount = results[4].count ?? 0;
    totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
    totalSalesByCashAmountCount = results[6].count ?? 0;
    totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
    totalPenaltyCount = results[8].count ?? 0;
    totalStaffCount = results[9].count ?? 0;
    totalCompletedStaffCount = results[10].count ?? 0;
    depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
    depositReturnedCount = results[12].count ?? 0;
    salesByCreditInfo = results[13].getSum('CREDIT') ?? 0;
    salesByCreditCountInfo = results[14].count ?? 0;
    totalSalesCouponAmount = results[15].getSum('COUPON') ?? 0;
    totalSalesCouponCount = results[16].count ?? 0;

    cashierSalesReportAmountList = [
      totalSalesAmount,
      (totalSalesByCashAmount + totalSalesByCardAmount + shortageAmount) -
          depositReturnedAmount.abs(),
      totalSalesByCashAmount,
      totalSalesByCardAmount,
      totalPenalty,
      totalSalesByCorporateCustomers,
    ];

    cashierSalesReportCountList = [
      0,
      0,
      totalSalesByCashAmountCount,
      totalCountByCard,
      totalPenaltyCount,
      totalSalesByCorporateCustomersCount,
    ];
  }

  /// fetch total salesDetails page
  List<Map<String, dynamic>> totalSalesProductsHistory = [];
//   Future<void> fetchTotalProductsFromTotalSalesForHC(DateTime firstDate, DateTime endDate) async {
//     final Map<String, Map<String, dynamic>> productMap = {};
//     double totalDeposit = 0.0;
//     double totalDepositPrice = 0.0;
//     double totalFacility = 0.0;
//     double totalDsrBottles=0.0;
//     double totalDsrBottlesAmount=0.0;
//     double actualGrandTotal = 0.0; // Added this line
//     double totalFocBottles = 0.0;
//     double totalMfocBottles = 0.0;
//     totalSalesProductsHistory.clear();
//     final startOfDay =
//         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
//
//     final endOfDay =
//         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
//
//     QuerySnapshot<Map<String, dynamic>>  billsSnapshot= await db.collection('BILLS')
//         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay).get();
//
//     totalSalesProductsHistory.clear();
//     for (var doc in billsSnapshot.docs) {
//       final data = doc.data();
//       final billId = doc.id;
//
//       final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//       final coupon = (data["COUPON_COUNT"] ?? 0).toDouble();
//       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//       final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
//
//       final taxCategory = (data["TAX_CATEGORY"] ?? "").toString();
//       final vatAmount = (data["VAT_AMOUNT"] ?? 0).toDouble();
//       final netFilled = filled - coupon;
//       // if (filled == 0 && netFilled == 0) totalVatAmount += vatAmount;
//       if (filled == 0 && netFilled == 0 && (data['PRODUCTS'] == null || (data['PRODUCTS'] as Map).isEmpty)) {
//         totalVatAmount += vatAmount;
//       }
//       print("🔴 totalVatAmount: $totalVatAmount");
//       final waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//       // ----------------------------------------------------------
//       // WATER
//       // ----------------------------------------------------------
//       if (!productMap.containsKey("Water")) {
//         productMap["Water"] = {
//           'name': "Water",
//           'count': 0.0,
//           'totalAmount': 0.0,
//           'category': "Water",
//           'details': []
//         };
//       }
//
//       // double waterLineAmount = netFilled * waterPrice;
//       double fiveGallonVat =
//       (data["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
//       // double waterLineAmount = taxCategory == "EXCLUDING" && fiveGallonVat > 0
//       //     ? fiveGallonVat
//       //     : netFilled * waterPrice;
//       double waterLineAmount = 0;
//       if (netFilled > 0) {
//         waterLineAmount = taxCategory == "EXCLUDING" && fiveGallonVat > 0
//             ? fiveGallonVat
//             : netFilled * waterPrice;
//       }
//       print("🔵 WATER BILL: $billId");
//       print("🔵   filled: $filled, coupon: $coupon, netFilled: $netFilled");
//       print("🔵   waterPrice: $waterPrice, taxCategory: $taxCategory");
//       print("🔵   vatAmount: $vatAmount");
//       print("🔵   waterLineAmount: $waterLineAmount");
//       productMap["Water"]!['count'] += netFilled;
//       productMap["Water"]!['totalAmount'] += waterLineAmount;
//
//       // productMap["Water"]!['details'].add({
//       //   'billId': billId,
//       //   'date': data["ADDED_BY_DATE"],
//       //   'quantity': netFilled,
//       //   'unitPrice': waterPrice,
//       //   'amount': waterLineAmount,
//       // });
//       if (netFilled > 0) {
//         productMap["Water"]!['details'].add({
//           'billId': billId,
//           'date': data["ADDED_BY_DATE"],
//           'quantity': netFilled,
//           'unitPrice': waterPrice,
//           'amount': waterLineAmount,
//         });
//       }
//       // ----------------------------------------------------------
//       // FOC
//       // ----------------------------------------------------------
//       if (foc > 0) {
//         productMap.putIfAbsent(
//             "FOC Bottles",
//                 () => {
//               'name': "FOC Bottles",
//               'count': 0.0,
//               'totalAmount': 0.0,
//               'category': "FOC",
//               'details': []
//             });
//
//         productMap["FOC Bottles"]!['count'] += foc;
//         productMap["FOC Bottles"]!['details'].add({
//           'billId': billId,
//           'date': data["ADDED_BY_DATE"],
//           'quantity': foc,
//           'unitPrice': 0,
//           'amount': 0,
//         });
//       }
//
//       // ----------------------------------------------------------
//       // M-FOC
//       // ----------------------------------------------------------
//       if (mfoc > 0) {
//         productMap.putIfAbsent(
//             "M-FOC Bottles",
//                 () => {
//               'name': "M-FOC Bottles",
//               'count': 0.0,
//               'totalAmount': 0.0,
//               'category': "M-FOC",
//               'details': []
//             });
//
//         productMap["M-FOC Bottles"]!['count'] += mfoc;
//         productMap["M-FOC Bottles"]!['details'].add({
//           'billId': billId,
//           'date': data["ADDED_BY_DATE"],
//           'quantity': mfoc,
//           'unitPrice': 0,
//           'amount': 0,
//         });
//       }
//
//       // ----------------------------------------------------------
//       // COUPON REDEEMED (ADD TO WATER)
//       // ----------------------------------------------------------
//       // COUPON REDEEMED (ADD TO WATER)
// // ----------------------------------------------------------
//       // COUPON REDEEMED (ADD TO WATER)
//       // ----------------------------------------------------------
//       if (data["PAYMENT_TYPE"] != null &&
//           (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
//         final List<dynamic> couponDetailsList =
//             (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];
//
//         for (var couponEntry in couponDetailsList) {
//           final Map<String, dynamic> couponMap =
//           couponEntry as Map<String, dynamic>;
//
//           final int redeemedCount = (couponMap["redeemed_count"] ?? 0) as int;
//           final double unitPrice = (couponMap["leaf_price"] ?? 0).toDouble();
//           final double totalAmount =
//           (couponMap["total_amount"] ?? 0).toDouble();
//
//           // ✅ ADD THESE 2 LINES
//           String couponName =
//           (couponMap["coupon_name"] ?? "").toString().trim();
//           if (couponName.isEmpty) couponName = "Coupon";
//
//           if (redeemedCount <= 0) continue;
//
//           productMap["Water"]!['count'] += redeemedCount.toDouble();
//           productMap["Water"]!['totalAmount'] += totalAmount;
//
//           productMap["Water"]!['details'].add({
//             'billId': billId,
//             'date': data["ADDED_BY_DATE"],
//             'quantity': redeemedCount.toDouble(),
//             'unitPrice': unitPrice,
//             'amount': totalAmount,
//             'couponName': couponName, // ✅ ADD THIS
//           });
//         }
//       }
//       if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
//         final bottleData =
//         Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//         final agreementType = (data["AGREEMENT_TYPE"] ?? "").toString();
//
//         if (agreementType == "NEW" || agreementType == "EXTRA") {
//           double deposit = (bottleData["DEPOSIT"] ?? 0).toDouble();
//           double depositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();
//           final depositName = "Five Gallon Bottle Deposit";
//
//           if (!productMap.containsKey(depositName)) {
//             productMap[depositName] = {
//               'name': depositName,
//               'count': 0.0,
//               'totalAmount': 0.0,
//               'category': 'Five Gallon Deposit',
//               'details': []
//             };
//           }
//
//           productMap[depositName]!['count'] += deposit;
//           productMap[depositName]!['totalAmount'] += deposit * depositPrice;
//           productMap[depositName]!['details'].add({
//             'billId': billId,
//             'date': data["ADDED_BY_DATE"],
//             'deposit': deposit,
//             'unitPrice': depositPrice,
//             'amount': deposit * depositPrice,
//           });
//         }
//       }
//
//       // ----------------------------------------------------------
//       // COUPON BOOK SOLD (COUPON_DATA)  ← MOVED INSIDE THE LOOP
//       // ----------------------------------------------------------
//       if (data["COUPON_BOOK"] == "YES" && data["COUPON_DATA"] is Map) {
//         final couponDataMap =
//         Map<String, dynamic>.from(data["COUPON_DATA"] as Map);
//
//         for (var entry in couponDataMap.entries) {
//           final couponEntry = Map<String, dynamic>.from(entry.value as Map);
//
//           final String couponName =
//           (couponEntry["NAME"] ?? "Coupon Book").toString();
//           final int quantity = (couponEntry["QUANTITY"] ?? 0) as int;
//           final double price = (couponEntry["PRICE"] ?? 0).toDouble();
//           final double vatAmount =
//           (couponEntry["COUPON_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
//
//           if (quantity <= 0) continue;
//
//           final double lineAmount =
//           vatAmount > 0 ? vatAmount : price * quantity;
//
//           productMap.putIfAbsent(
//               couponName,
//                   () => {
//                 'name': couponName,
//                 'count': 0.0,
//                 'totalAmount': 0.0,
//                 'category': "Coupon",
//                 'details': []
//               });
//
//           productMap[couponName]!['count'] += quantity.toDouble();
//           productMap[couponName]!['totalAmount'] += lineAmount;
//
//           productMap[couponName]!['details'].add({
//             'billId': billId,
//             'date': data["ADDED_BY_DATE"],
//             'quantity': quantity.toDouble(),
//             'unitPrice': price,
//             'amount': lineAmount,
//           });
//         }
//       }
//
//       // ----------------------------------------------------------
//       // PRODUCTS
//       // ----------------------------------------------------------
//       if (data['PRODUCTS'] is Map<String, dynamic>) {
//         final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);
//
//         for (var entry in productsMap.entries) {
//           final productData = Map<String, dynamic>.from(entry.value);
//
//           final productStatus =
//           (productData["PRODUCT_STATUS"] ?? "").toString();
//           if (productStatus == "COUPON_PRODUCT") continue;
//
//           final name = (productData["NAME"] ?? "").toString();
//           final quantity = (productData["QUANTITY"] ?? 0).toDouble();
//           final price = (productData["PRICE"] ?? 0).toDouble();
//           final category = (productData["CATEGORY"] ?? "").toString();
//           final agreement = (productData["AGREEMENT_TYPE"] ?? "").toString();
//           final plan = (productData["PLAN"] ?? "").toString();
//           final vatAmount =
//           (productData["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
//
//           if (name.isEmpty) continue;
//           if (category == "Accessories" && plan == "Facility") continue;
//           if (agreement == "FOC") {
//             if (quantity > 0) {
//               if (!productMap.containsKey(name)) {
//                 productMap[name] = {
//                   'name': name,
//                   'count': 0.0,
//                   'totalAmount': 0.0,
//                   'category': category,
//                   'isFacility': false,
//                   'details': []
//                 };
//               }
//               double saleAmount = quantity * price;
//               print(
//                   "🔴 FOC SALE: name=$name, qty=$quantity, price=$price, saleAmount=$saleAmount");
//               productMap[name]!['count'] += quantity;
//               productMap[name]!['totalAmount'] += saleAmount;
//               productMap[name]!['details'].add({
//                 'billId': billId,
//                 'date': data["ADDED_BY_DATE"],
//                 'quantity': quantity,
//                 'unitPrice': price,
//                 'amount': saleAmount,
//               });
//             }
//             continue;
//           }
//           if (!(agreement == "NEW" ||
//               agreement == "EXTRA" ||
//               agreement == "NIL")) continue;
//
//           bool isFacility = category.toLowerCase() == "facility" ||
//               plan.toLowerCase() == "facility";
//
//           double lineAmount = isFacility ? 0 : vatAmount;
//
//           productMap.putIfAbsent(
//               name,
//                   () => {
//                 'name': name,
//                 'count': 0.0,
//                 'totalAmount': 0.0,
//                 'category': category,
//                 'details': []
//               });
//
//           productMap[name]!['count'] += quantity;
//           productMap[name]!['totalAmount'] += lineAmount;
//
//           productMap[name]!['details'].add({
//             'billId': billId,
//             'date': data["ADDED_BY_DATE"],
//             'quantity': quantity,
//             'unitPrice': price,
//             'amount': lineAmount,
//           });
//         }
//       }
//       // PET BOTTLES FOC (NEW LOGIC)
//       // ----------------------------------------------------------
//       if (data['PRODUCTS'] is Map<String, dynamic>) {
//         final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);
//
//         for (var entry in productsMap.entries) {
//           final productData = Map<String, dynamic>.from(entry.value);
//
//           final name = (productData["NAME"] ?? "").toString();
//           final category = (productData["CATEGORY"] ?? "").toString();
//           final foc = (productData["FOC"] ?? 0);
//           final focCount =
//           foc is int ? foc.toDouble() : (foc as num).toDouble();
//
//           // if (category != "Pet Bottles" || name.isEmpty || focCount <= 0) continue;
//           if (name.isEmpty || focCount <= 0) continue;
//
//           if (!(category == "Pet Bottles" || category == "Others")) {
//             continue;
//           }
//           final focKey = "$name FOC";
//
//           productMap.putIfAbsent(
//             focKey,
//                 () => {
//               'name': name,
//               'count': 0.0,
//               'totalAmount': 0.0,
//               'category': '$category FOC',
//               'details': [],
//               'isFocItem': true,
//             },
//           );
//
//           productMap[focKey]!['count'] += focCount;
//         }
//       }
//     }
//     print("🔴 totalVatAmount: $totalVatAmount");
//     // ----------------------------------------------------------
//     // AGGREGATE + RECALCULATE TOTALS (IMPORTANT)
//     // ----------------------------------------------------------
//     productMap.forEach((key, item) {
//       List details = item['details'] ?? [];
//       if (details.isEmpty) return;
//
//       final filteredDetails = aggregateDetailsByUnitPrice(details)
//           .where((d) => (d['quantity'] ?? d['deposit'] ?? 0) > 0)
//           .toList();
//
//       item['details'] = filteredDetails;
//       if (key == "Water") {
//         print("🟡 WATER AFTER AGGREGATE:");
//         for (var d in filteredDetails) {
//           print(
//               "🟡   qty: ${d['quantity']}, unitPrice: ${d['unitPrice']}, amount: ${d['amount']}");
//         }
//       }
//       item['totalAmount'] = filteredDetails.fold(
//         0.0,
//             (sum, d) => sum + ((d['amount'] ?? 0.0) as num).toDouble(),
//       );
//       if (key == "Water") {
//         print("🟢 WATER FINAL totalAmount: ${item['totalAmount']}");
//       }
//     });
//
//     // ----------------------------------------------------------
//     // CONVERT TO LIST
//     // ----------------------------------------------------------
//     totalSalesProductsHistory = productMap.values
//         .where((item) =>
//     (item['count'] ?? 0) > 0 || (item['totalAmount'] ?? 0) > 0)
//         .toList();
//
//     // ----------------------------------------------------------
//     // SUMMARY ROW
//     // ----------------------------------------------------------
//     print(
//         "🔴 fold total before vat: ${totalSalesProductsHistory.fold(0.0, (a, b) => a + (b['totalAmount'] ?? 0.0))}");
//     totalSalesProductsHistory.add({
//       'name': 'Total',
//       'count': totalSalesProductsHistory.fold(
//           0.0, (a, b) => a + (b['count'] ?? 0.0)),
//       // 'totalAmount': totalSalesProductsHistory.fold(
//       //     0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)),
//       'totalAmount': totalSalesProductsHistory.fold(
//           0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)) +
//           totalVatAmount,
//       'category': 'Total',
//       'details': []
//     });
//
//     notifyListeners();
//   }

  /// backend function fetchTotalProductsFromTotalSalesForHC

  // Future<void> fetchTotalProductsFromTotalSalesForHC(
  //     DateTime firstDate, DateTime endDate) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchTotalProductsFromTotalSalesForHC',
  //   );
  //   print("🔥 [FM Telemetry] fetchTotalProductsFromTotalSalesForHC started");
  //   try {
  //     print("regionId567");
  //
  //     totalSalesProductsHistory.clear();
  //     totalVatAmount = 0.0;
  //     notifyListeners();
  //
  //     // Format dates to YYYY-MM-DD
  //     final startDateStr =
  //         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
  //     final endDateStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     // TODO: Replace with your actual backend URL base
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/total-products-sales-history?startDate=$startDateStr&endDate=$endDateStr");
  //
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final jsonResponse = jsonDecode(response.body);
  //       if (jsonResponse['success'] == true) {
  //         final data = jsonResponse['data'];
  //
  //         // Assign results to variables
  //         totalVatAmount = (data['totalVatAmount'] ?? 0.0).toDouble();
  //         final List<dynamic> listData =
  //             data['totalSalesProductsHistory'] ?? [];
  //         totalSalesProductsHistory = List<Map<String, dynamic>>.from(
  //             listData.map((item) => Map<String, dynamic>.from(item)));
  //         print(
  //             "✅ [FM Telemetry] fetchTotalProductsFromTotalSalesForHC completed: ${totalSalesProductsHistory.length} items");
  //       } else {
  //         throw Exception(jsonResponse['message'] ??
  //             'Failed to load total product sales data');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     notifyListeners();
  //   } catch (e, stackTrace) {
  //     session.trackError(e.toString(), stackTrace);
  //     print(
  //         "❌ [FM Telemetry] Exception while fetching global products sales report: $e");
  //     print(stackTrace);
  //   } finally {
  //     session.end();
  //   }
  // }
  /// big query function fetchTotalProductsFromTotalSalesForHC
  Future<void> fetchTotalProductsFromTotalSalesForHC(
      DateTime firstDate, DateTime endDate) async {
    final session = FirestoreLogger.I
        .startSession(functionName: 'fetchTotalProductsFromTotalSalesForHC');
    print("🔥 [FM Telemetry] fetchTotalProductsFromTotalSalesForHC started");
    try {
      // Format dates to YYYY-MM-DD
      final startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      // URL updated to point to the new BigQuery endpoint
      final url = Uri.parse(
          "$backendUrl/api/finance-manager/total-products-sales-history-bigquery?startDate=$startDateStr&endDate=$endDateStr");

      final response = await http.get(url).timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final data = jsonResponse['data'] as Map<String, dynamic>? ?? {};

          // Safe assignment
          totalVatAmount =
              (num.tryParse(data['totalVatAmount']?.toString() ?? '0') ?? 0.0)
                  .toDouble();
          final List<dynamic> listData =
              data['totalSalesProductsHistory'] as List<dynamic>? ?? [];
          totalSalesProductsHistory = List<Map<String, dynamic>>.from(
              listData.map((item) => Map<String, dynamic>.from(item as Map)));
          print(
              "✅ [FM Telemetry] fetchTotalProductsFromTotalSalesForHC completed: ${totalSalesProductsHistory.length} items");
        } else {
          throw Exception(jsonResponse['message'] ??
              'Failed to load total product sales data');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print(
          "❌ [FM Telemetry] Exception while fetching global products sales report: $e");
      print(stackTrace);
    } finally {
      session.end();
      safeNotifyListeners();
    }
  }

  Future<void> fetchTotalProductsFromTotalSalesForHCStaff(
      DateTime firstDate, DateTime endDate, String staffId) async {
    print("Fetching data for date: $firstDate to $endDate");
    final Map<String, Map<String, dynamic>> productMap = {};
    double totalDeposit = 0.0;
    double totalDepositPrice = 0.0;
    double totalFacility = 0.0;
    double totalDsrBottles = 0.0;
    double totalDsrBottlesAmount = 0.0;
    double actualGrandTotal = 0.0; // Added this line
    double totalFocBottles = 0.0;
    double totalMfocBottles = 0.0;

    totalSalesProductsHistory.clear();
    QuerySnapshot<Map<String, dynamic>> billsSnapshot = await db
        .collection('BILLS')
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();

    totalSalesProductsHistory.clear();
    for (var doc in billsSnapshot.docs) {
      final data = doc.data();
      totalDsrBottles += (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
      totalDsrBottlesAmount +=
          (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble() *
              (data["CUSTOMER_PRICE"] ?? 0).toDouble();

      final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
      final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();

      totalFocBottles += foc;
      totalMfocBottles += mfoc;

      /// vat added............
      totalDsrBottlesAmount += (data["VAT_AMOUNT"] ?? 0).toDouble();
      if (data['PRODUCTS'] is Map<String, dynamic>) {
        final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);

        for (var entry in productsMap.entries) {
          final productData = Map<String, dynamic>.from(entry.value);
          final name = (productData["NAME"] ?? "").toString();
          final quantity = (productData["QUANTITY"] ?? 0).toDouble();
          final price = (productData["PRICE"] ?? 0).toDouble();
          final category = (productData["CATEGORY"] ?? "").toString();

          final productAgreementType =
              (productData["AGREEMENT_TYPE"] ?? "").toString();

          if (name.isNotEmpty &&
              (productAgreementType == "NEW" ||
                  productAgreementType == "EXTRA" ||
                  productAgreementType == "NIL")) {
            if (!productMap.containsKey(name)) {
              productMap[name] = {
                'name': name,
                'count': 0.0,
                'totalAmount': 0.0,
                'category': category,
              };
            }
            productMap[name]!['count'] += quantity;
            final plan = (productData["PLAN"] ?? "").toString();

            if (category.toLowerCase() == "facility" ||
                plan.toLowerCase() == "facility") {
              productMap[name]!['totalAmount'] += 0;
            } else {
              productMap[name]!['totalAmount'] += quantity * price;
            }
          }
        }
      }
      // --- FIVE_GALLON_BOTTLE ---
      if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
        final bottleData =
            Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);

        // totalDeposit += (bottleData["DEPOSIT"] ?? 0).toDouble();

        final agreementType = (data["AGREEMENT_TYPE"] ?? "").toString();
        if (agreementType == "NEW" || agreementType == "EXTRA") {
          totalDeposit += (bottleData["DEPOSIT"] ?? 0).toDouble();
          totalDepositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();
          totalFacility += (bottleData["FACILITY"] ?? 0).toDouble();
        }
      }
      if (data["COUPON_DATA"] is Map<String, dynamic>) {
        final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);

        for (var entry in couponMap.entries) {
          final couponData = Map<String, dynamic>.from(entry.value);
          final name = (couponData["NAME"] ?? "").toString();
          final quantity = (couponData["QUANTITY"] ?? 0).toDouble();
          final price = (couponData["PRICE"] ?? 0).toDouble();

          if (name.isNotEmpty) {
            if (!productMap.containsKey(name)) {
              productMap[name] = {
                'name': name,
                'count': 0.0,
                'totalAmount': 0.0,
                'category': 'Coupon',
              };
            }
            productMap[name]!['count'] += quantity;
            productMap[name]!['totalAmount'] += quantity * price;
          }
        }
      }
    }

    totalSalesProductsHistory = productMap.values.toList();

    totalSalesProductsHistory.add({
      'name': 'Water',
      'count': totalDsrBottles,
      'totalAmount': totalDsrBottlesAmount,
      'category': 'Water',
    });
    totalSalesProductsHistory.add({
      'name': 'Five Gallon Bottle Deposit',
      'count': totalDeposit,
      'totalAmount': totalDeposit * totalDepositPrice,
      'category': 'Five Gallon Deposit',
    });
    totalSalesProductsHistory.add({
      'name': 'Five Gallon Bottle Facility',
      'count': totalFacility,
      'totalAmount': 0,
      'category': 'Five Gallon Facility',
    });

    if (totalFocBottles > 0) {
      totalSalesProductsHistory.add({
        'name': 'FOC Bottles',
        'count': totalFocBottles,
        'totalAmount': 0,
        'category': 'FOC',
      });
    }

    if (totalMfocBottles > 0) {
      print("added mfoc");
      totalSalesProductsHistory.add({
        'name': 'M-FOC Bottles',
        'count': totalMfocBottles,
        'totalAmount': 0,
        'category': 'M-FOC',
      });
    }

    totalSalesProductsHistory.add({
      'name': 'Total',
      'count': totalSalesProductsHistory.fold(
          0.0, (price, item) => price + item['count'] ?? 0.0),
      'totalAmount': totalSalesProductsHistory.fold(
          0.0, (price, item) => price + item['totalAmount'] ?? 0.0),
      'category': 'Total',
    });
    List<String> customOrder = [
      "Water",
      "Five Gallon Deposit",
      "Five Gallon Facility",
      "FOC",
      "M-FOC",
      "Coupon",
      "Accessories",
      "Pet Bottles",
      'Others',
      "Total",
    ];
    totalSalesProductsHistory.sort((a, b) {
      int indexA = customOrder.indexOf(a['category']);
      int indexB = customOrder.indexOf(b['category']);
      indexA = indexA == -1 ? customOrder.length : indexA;
      indexB = indexB == -1 ? customOrder.length : indexB;

      return indexA.compareTo(indexB);
    });
    notifyListeners();
  }

  List<Map<String, dynamic>> aggregateDetailsByUnitPrice(List details) {
    final Map<String, Map<String, dynamic>> grouped = {};

    for (var d in details) {
      final String couponName = (d['couponName'] ?? "").toString();
      final priceKey = "${(d['unitPrice'] ?? 0).toString()}_$couponName";

      if (!grouped.containsKey(priceKey)) {
        grouped[priceKey] = {
          'unitPrice': d['unitPrice'],
          'quantity': 0.0,
          'amount': 0.0,
          'couponName': couponName,
        };
      }

      grouped[priceKey]!['quantity'] +=
          (d['quantity'] ?? d['deposit'] ?? 0).toDouble();
      grouped[priceKey]!['amount'] += (d['amount'] ?? 0).toDouble();
    }

    return grouped.values.toList();
  }

  double totalVatAmount = 0.0;
//   Future<void> fetchTotalProductsFromTotalSalesForBM(DateTime firstDate, DateTime endDate,String regionId) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     // String? regionId = prefs.getString('regionId');
//     final Map<String, Map<String, dynamic>> productMap = {};
//     double totalDeposit = 0.0;
//     double totalDepositPrice = 0.0;
//     double totalFacility = 0.0;
//     double totalDsrBottles=0.0;
//     double totalDsrBottlesAmount=0.0;
//     double actualGrandTotal = 0.0;
//     double totalFocBottles = 0.0;
//     double totalMfocBottles = 0.0;
//      totalVatAmount = 0.0;
//     totalSalesProductsHistory.clear();
//     print("dddddddddddddddddddddd $regionId");
//     final startOfDay =
//         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
//
//     final endOfDay =
//         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
//     QuerySnapshot<Map<String, dynamic>>  billsSnapshot= await db.collection('BILLS')
//         .where("REGION_ID", isEqualTo: regionId)
//         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay).get();
//
//     totalSalesProductsHistory.clear();
//     for (var doc in billsSnapshot.docs) {
//       final data = doc.data();
//       final billId = doc.id;
//
//       final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//       final coupon = (data["COUPON_COUNT"] ?? 0).toDouble();
//       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//       final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
//
//       final taxCategory = (data["TAX_CATEGORY"] ?? "").toString();
//       final vatAmount = (data["VAT_AMOUNT"] ?? 0).toDouble();
//       final netFilled = filled - coupon;
//       // if (filled == 0 && netFilled == 0) totalVatAmount += vatAmount;
//       if (filled == 0 && netFilled == 0 && (data['PRODUCTS'] == null || (data['PRODUCTS'] as Map).isEmpty)) {
//         totalVatAmount += vatAmount;
//       }
//       print("🔴 totalVatAmount: $totalVatAmount");
//       final waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//       // ----------------------------------------------------------
//       // WATER
//       // ----------------------------------------------------------
//       if (!productMap.containsKey("Water")) {
//         productMap["Water"] = {
//           'name': "Water",
//           'count': 0.0,
//           'totalAmount': 0.0,
//           'category': "Water",
//           'details': []
//         };
//       }
//
//       // double waterLineAmount = netFilled * waterPrice;
//       double fiveGallonVat =
//       (data["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
//       // double waterLineAmount = taxCategory == "EXCLUDING" && fiveGallonVat > 0
//       //     ? fiveGallonVat
//       //     : netFilled * waterPrice;
//       double waterLineAmount = 0;
//       if (netFilled > 0) {
//         waterLineAmount = taxCategory == "EXCLUDING" && fiveGallonVat > 0
//             ? fiveGallonVat
//             : netFilled * waterPrice;
//       }
//       print("🔵 WATER BILL: $billId");
//       print("🔵   filled: $filled, coupon: $coupon, netFilled: $netFilled");
//       print("🔵   waterPrice: $waterPrice, taxCategory: $taxCategory");
//       print("🔵   vatAmount: $vatAmount");
//       print("🔵   waterLineAmount: $waterLineAmount");
//       productMap["Water"]!['count'] += netFilled;
//       productMap["Water"]!['totalAmount'] += waterLineAmount;
//
//       // productMap["Water"]!['details'].add({
//       //   'billId': billId,
//       //   'date': data["ADDED_BY_DATE"],
//       //   'quantity': netFilled,
//       //   'unitPrice': waterPrice,
//       //   'amount': waterLineAmount,
//       // });
//       if (netFilled > 0) {
//         productMap["Water"]!['details'].add({
//           'billId': billId,
//           'date': data["ADDED_BY_DATE"],
//           'quantity': netFilled,
//           'unitPrice': waterPrice,
//           'amount': waterLineAmount,
//         });
//       }
//       // ----------------------------------------------------------
//       // FOC
//       // ----------------------------------------------------------
//       if (foc > 0) {
//         productMap.putIfAbsent(
//             "FOC Bottles",
//                 () => {
//               'name': "FOC Bottles",
//               'count': 0.0,
//               'totalAmount': 0.0,
//               'category': "FOC",
//               'details': []
//             });
//
//         productMap["FOC Bottles"]!['count'] += foc;
//         productMap["FOC Bottles"]!['details'].add({
//           'billId': billId,
//           'date': data["ADDED_BY_DATE"],
//           'quantity': foc,
//           'unitPrice': 0,
//           'amount': 0,
//         });
//       }
//
//       // ----------------------------------------------------------
//       // M-FOC
//       // ----------------------------------------------------------
//       if (mfoc > 0) {
//         productMap.putIfAbsent(
//             "M-FOC Bottles",
//                 () => {
//               'name': "M-FOC Bottles",
//               'count': 0.0,
//               'totalAmount': 0.0,
//               'category': "M-FOC",
//               'details': []
//             });
//
//         productMap["M-FOC Bottles"]!['count'] += mfoc;
//         productMap["M-FOC Bottles"]!['details'].add({
//           'billId': billId,
//           'date': data["ADDED_BY_DATE"],
//           'quantity': mfoc,
//           'unitPrice': 0,
//           'amount': 0,
//         });
//       }
//
//       // ----------------------------------------------------------
//       // COUPON REDEEMED (ADD TO WATER)
//       // ----------------------------------------------------------
//       // COUPON REDEEMED (ADD TO WATER)
// // ----------------------------------------------------------
//       // COUPON REDEEMED (ADD TO WATER)
//       // ----------------------------------------------------------
//       if (data["PAYMENT_TYPE"] != null &&
//           (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
//         final List<dynamic> couponDetailsList =
//             (data["COUPON_DETAILS"] as List<dynamic>?) ?? [];
//
//         for (var couponEntry in couponDetailsList) {
//           final Map<String, dynamic> couponMap =
//           couponEntry as Map<String, dynamic>;
//
//           final int redeemedCount = (couponMap["redeemed_count"] ?? 0) as int;
//           final double unitPrice = (couponMap["leaf_price"] ?? 0).toDouble();
//           final double totalAmount =
//           (couponMap["total_amount"] ?? 0).toDouble();
//
//           // ✅ ADD THESE 2 LINES
//           String couponName =
//           (couponMap["coupon_name"] ?? "").toString().trim();
//           if (couponName.isEmpty) couponName = "Coupon";
//
//           if (redeemedCount <= 0) continue;
//
//           productMap["Water"]!['count'] += redeemedCount.toDouble();
//           productMap["Water"]!['totalAmount'] += totalAmount;
//
//           productMap["Water"]!['details'].add({
//             'billId': billId,
//             'date': data["ADDED_BY_DATE"],
//             'quantity': redeemedCount.toDouble(),
//             'unitPrice': unitPrice,
//             'amount': totalAmount,
//             'couponName': couponName, // ✅ ADD THIS
//           });
//         }
//       }
//       if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
//         final bottleData =
//         Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//         final agreementType = (data["AGREEMENT_TYPE"] ?? "").toString();
//
//         if (agreementType == "NEW" || agreementType == "EXTRA") {
//           double deposit = (bottleData["DEPOSIT"] ?? 0).toDouble();
//           double depositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();
//           final depositName = "Five Gallon Bottle Deposit";
//
//           if (!productMap.containsKey(depositName)) {
//             productMap[depositName] = {
//               'name': depositName,
//               'count': 0.0,
//               'totalAmount': 0.0,
//               'category': 'Five Gallon Deposit',
//               'details': []
//             };
//           }
//
//           productMap[depositName]!['count'] += deposit;
//           productMap[depositName]!['totalAmount'] += deposit * depositPrice;
//           productMap[depositName]!['details'].add({
//             'billId': billId,
//             'date': data["ADDED_BY_DATE"],
//             'deposit': deposit,
//             'unitPrice': depositPrice,
//             'amount': deposit * depositPrice,
//           });
//         }
//       }
//
//       // ----------------------------------------------------------
//       // COUPON BOOK SOLD (COUPON_DATA)  ← MOVED INSIDE THE LOOP
//       // ----------------------------------------------------------
//       if (data["COUPON_BOOK"] == "YES" && data["COUPON_DATA"] is Map) {
//         final couponDataMap =
//         Map<String, dynamic>.from(data["COUPON_DATA"] as Map);
//
//         for (var entry in couponDataMap.entries) {
//           final couponEntry = Map<String, dynamic>.from(entry.value as Map);
//
//           final String couponName =
//           (couponEntry["NAME"] ?? "Coupon Book").toString();
//           final int quantity = (couponEntry["QUANTITY"] ?? 0) as int;
//           final double price = (couponEntry["PRICE"] ?? 0).toDouble();
//           final double vatAmount =
//           (couponEntry["COUPON_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
//
//           if (quantity <= 0) continue;
//
//           final double lineAmount =
//           vatAmount > 0 ? vatAmount : price * quantity;
//
//           productMap.putIfAbsent(
//               couponName,
//                   () => {
//                 'name': couponName,
//                 'count': 0.0,
//                 'totalAmount': 0.0,
//                 'category': "Coupon",
//                 'details': []
//               });
//
//           productMap[couponName]!['count'] += quantity.toDouble();
//           productMap[couponName]!['totalAmount'] += lineAmount;
//
//           productMap[couponName]!['details'].add({
//             'billId': billId,
//             'date': data["ADDED_BY_DATE"],
//             'quantity': quantity.toDouble(),
//             'unitPrice': price,
//             'amount': lineAmount,
//           });
//         }
//       }
//
//       // ----------------------------------------------------------
//       // PRODUCTS
//       // ----------------------------------------------------------
//       if (data['PRODUCTS'] is Map<String, dynamic>) {
//         final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);
//
//         for (var entry in productsMap.entries) {
//           final productData = Map<String, dynamic>.from(entry.value);
//
//           final productStatus =
//           (productData["PRODUCT_STATUS"] ?? "").toString();
//           if (productStatus == "COUPON_PRODUCT") continue;
//
//           final name = (productData["NAME"] ?? "").toString();
//           final quantity = (productData["QUANTITY"] ?? 0).toDouble();
//           final price = (productData["PRICE"] ?? 0).toDouble();
//           final category = (productData["CATEGORY"] ?? "").toString();
//           final agreement = (productData["AGREEMENT_TYPE"] ?? "").toString();
//           final plan = (productData["PLAN"] ?? "").toString();
//           final vatAmount =
//           (productData["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
//
//           if (name.isEmpty) continue;
//           if (category == "Accessories" && plan == "Facility") continue;
//           if (agreement == "FOC") {
//             if (quantity > 0) {
//               if (!productMap.containsKey(name)) {
//                 productMap[name] = {
//                   'name': name,
//                   'count': 0.0,
//                   'totalAmount': 0.0,
//                   'category': category,
//                   'isFacility': false,
//                   'details': []
//                 };
//               }
//               double saleAmount = quantity * price;
//               print(
//                   "🔴 FOC SALE: name=$name, qty=$quantity, price=$price, saleAmount=$saleAmount");
//               productMap[name]!['count'] += quantity;
//               productMap[name]!['totalAmount'] += saleAmount;
//               productMap[name]!['details'].add({
//                 'billId': billId,
//                 'date': data["ADDED_BY_DATE"],
//                 'quantity': quantity,
//                 'unitPrice': price,
//                 'amount': saleAmount,
//               });
//             }
//             continue;
//           }
//           if (!(agreement == "NEW" ||
//               agreement == "EXTRA" ||
//               agreement == "NIL")) continue;
//
//           bool isFacility = category.toLowerCase() == "facility" ||
//               plan.toLowerCase() == "facility";
//
//           double lineAmount = isFacility ? 0 : vatAmount;
//
//           productMap.putIfAbsent(
//               name,
//                   () => {
//                 'name': name,
//                 'count': 0.0,
//                 'totalAmount': 0.0,
//                 'category': category,
//                 'details': []
//               });
//
//           productMap[name]!['count'] += quantity;
//           productMap[name]!['totalAmount'] += lineAmount;
//
//           productMap[name]!['details'].add({
//             'billId': billId,
//             'date': data["ADDED_BY_DATE"],
//             'quantity': quantity,
//             'unitPrice': price,
//             'amount': lineAmount,
//           });
//         }
//       }
//       // PET BOTTLES FOC (NEW LOGIC)
//       // ----------------------------------------------------------
//       if (data['PRODUCTS'] is Map<String, dynamic>) {
//         final productsMap = Map<String, dynamic>.from(data['PRODUCTS']);
//
//         for (var entry in productsMap.entries) {
//           final productData = Map<String, dynamic>.from(entry.value);
//
//           final name = (productData["NAME"] ?? "").toString();
//           final category = (productData["CATEGORY"] ?? "").toString();
//           final foc = (productData["FOC"] ?? 0);
//           final focCount =
//           foc is int ? foc.toDouble() : (foc as num).toDouble();
//
//           // if (category != "Pet Bottles" || name.isEmpty || focCount <= 0) continue;
//           if (name.isEmpty || focCount <= 0) continue;
//
//           if (!(category == "Pet Bottles" || category == "Others")) {
//             continue;
//           }
//           final focKey = "$name FOC";
//
//           productMap.putIfAbsent(
//             focKey,
//                 () => {
//               'name': name,
//               'count': 0.0,
//               'totalAmount': 0.0,
//               'category': '$category FOC',
//               'details': [],
//               'isFocItem': true,
//             },
//           );
//
//           productMap[focKey]!['count'] += focCount;
//         }
//       }
//     }
//     print("🔴 totalVatAmount: $totalVatAmount");
//     // ----------------------------------------------------------
//     // AGGREGATE + RECALCULATE TOTALS (IMPORTANT)
//     // ----------------------------------------------------------
//     productMap.forEach((key, item) {
//       List details = item['details'] ?? [];
//       if (details.isEmpty) return;
//
//       final filteredDetails = aggregateDetailsByUnitPrice(details)
//           .where((d) => (d['quantity'] ?? d['deposit'] ?? 0) > 0)
//           .toList();
//
//       item['details'] = filteredDetails;
//       if (key == "Water") {
//         print("🟡 WATER AFTER AGGREGATE:");
//         for (var d in filteredDetails) {
//           print(
//               "🟡   qty: ${d['quantity']}, unitPrice: ${d['unitPrice']}, amount: ${d['amount']}");
//         }
//       }
//       item['totalAmount'] = filteredDetails.fold(
//         0.0,
//             (sum, d) => sum + ((d['amount'] ?? 0.0) as num).toDouble(),
//       );
//       if (key == "Water") {
//         print("🟢 WATER FINAL totalAmount: ${item['totalAmount']}");
//       }
//     });
//
//     // ----------------------------------------------------------
//     // CONVERT TO LIST
//     // ----------------------------------------------------------
//     totalSalesProductsHistory = productMap.values
//         .where((item) =>
//     (item['count'] ?? 0) > 0 || (item['totalAmount'] ?? 0) > 0)
//         .toList();
//
//     // ----------------------------------------------------------
//     // SUMMARY ROW
//     // ----------------------------------------------------------
//     print(
//         "🔴 fold total before vat: ${totalSalesProductsHistory.fold(0.0, (a, b) => a + (b['totalAmount'] ?? 0.0))}");
//     totalSalesProductsHistory.add({
//       'name': 'Total',
//       'count': totalSalesProductsHistory.fold(
//           0.0, (a, b) => a + (b['count'] ?? 0.0)),
//       // 'totalAmount': totalSalesProductsHistory.fold(
//       //     0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)),
//       'totalAmount': totalSalesProductsHistory.fold(
//           0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)) +
//           totalVatAmount,
//       'category': 'Total',
//       'details': []
//     });
//
//     notifyListeners();
//   }

  /// backend function
  //
  // Future<void> fetchTotalProductsFromTotalSalesForBM(
  //     DateTime firstDate, DateTime endDate, String regionId) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchTotalProductsFromTotalSalesForBM',
  //   );
  //   print(
  //       "🔥 [FM Telemetry] fetchTotalProductsFromTotalSalesForBM started (regionId=$regionId)");
  //   try {
  //     totalSalesProductsHistory.clear();
  //     totalVatAmount = 0.0;
  //     notifyListeners();
  //
  //     // Format dates to YYYY-MM-DD
  //     final startDateStr =
  //         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
  //     final endDateStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     // TODO: Replace with your actual backend URL base
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/region-wise-total-products-sales-history?startDate=$startDateStr&endDate=$endDateStr&regionId=$regionId");
  //
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final jsonResponse = jsonDecode(response.body);
  //       if (jsonResponse['success'] == true) {
  //         final data = jsonResponse['data'];
  //
  //         // Assign results to variables
  //         totalVatAmount = (data['totalVatAmount'] ?? 0.0).toDouble();
  //         final List<dynamic> listData =
  //             data['totalSalesProductsHistory'] ?? [];
  //         totalSalesProductsHistory = List<Map<String, dynamic>>.from(
  //             listData.map((item) => Map<String, dynamic>.from(item)));
  //         print(
  //             "✅ [FM Telemetry] fetchTotalProductsFromTotalSalesForBM completed: ${totalSalesProductsHistory.length} items");
  //       } else {
  //         throw Exception(jsonResponse['message'] ??
  //             'Failed to load region product sales data');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     notifyListeners();
  //   } catch (e, stackTrace) {
  //     session.trackError(e.toString(), stackTrace);
  //     print(
  //         "❌ [FM Telemetry] Exception while fetching region-wise products sales report: $e");
  //     print(stackTrace);
  //   } finally {
  //     session.end();
  //   }
  // }

  /// bigquery function fetchTotalProductsFromTotalSalesForBM
  Future<void> fetchTotalProductsFromTotalSalesForBM(
      DateTime firstDate, DateTime endDate, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTotalProductsFromTotalSalesForBM',
    );
    print("🔥 [FM Telemetry] fetchTotalProductsFromTotalSalesForBM started");
    try {
      // Format dates to YYYY-MM-DD
      final startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      // URL updated to point to the new BigQuery endpoint for Region-Wise
      final url = Uri.parse(
          "$backendUrl/api/finance-manager/region-wise-total-products-sales-history-bigquery?startDate=$startDateStr&endDate=$endDateStr&regionId=$regionId");

      final response = await http.get(url).timeout(const Duration(seconds: 60));

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final data = jsonResponse['data'] as Map<String, dynamic>? ?? {};

          // Assign results to variables safely
          totalVatAmount =
              (num.tryParse(data['totalVatAmount']?.toString() ?? '0') ?? 0.0)
                  .toDouble();
          final List<dynamic> listData =
              data['totalSalesProductsHistory'] as List<dynamic>? ?? [];
          totalSalesProductsHistory = List<Map<String, dynamic>>.from(
              listData.map((item) => Map<String, dynamic>.from(item as Map)));
          print(
              "✅ [FM Telemetry] fetchTotalProductsFromTotalSalesForBM completed: ${totalSalesProductsHistory.length} items");
        } else {
          throw Exception(jsonResponse['message'] ??
              'Failed to load total product sales data');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print(
          "❌ [FM Telemetry] Exception while fetching region-wise products sales report: $e");
      print(stackTrace);
    } finally {
      session.end();
      safeNotifyListeners();
    }
  }

  Future<void> fetchTotalProductsFromTotalSalesForBMCashier(
      DateTime firstDate, DateTime endDate, String cashierID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // String? regionId = prefs.getString('regionId');
    final Map<String, Map<String, dynamic>> productMap = {};
    double totalDeposit = 0.0;
    // totalSalesAmount = 0.0;
    double totalDepositPrice = 0.0;
    double totalFacility = 0.0;
    double totalDsrBottles = 0.0;
    double totalDsrBottlesAmount = 0.0;
    double actualGrandTotal = 0.0;
    double totalFocBottles = 0.0;
    totalSalesProductsHistory.clear();
    print("dddddddddddddddddddddd $cashierID");
    QuerySnapshot<Map<String, dynamic>> billsSnapshot = await db
        .collection('BILLS')
        .where("SETTLED_BY", isEqualTo: cashierID)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();

    totalSalesProductsHistory.clear();
    for (var doc in billsSnapshot.docs) {
      final data = doc.data();
      final billId = doc.id;
      final fiveGallonVatAmount =
          (data["FIVE_GALLON_BOTTLE_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
      final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
      final coupon = (data["COUPON_COUNT"] ?? 0).toDouble();
      final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
      final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
      final netFilled = filled - coupon;

      final waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
      final waterAmount = netFilled * waterPrice;

      totalDsrBottles += netFilled;
      // totalDsrBottlesAmount += waterAmount;
      totalDsrBottlesAmount += fiveGallonVatAmount;
      totalFocBottles += foc;
      // totalMfocBottles += mfoc;

      // ---- Ensure WATER exists ----
      if (!productMap.containsKey("Water")) {
        productMap["Water"] = {
          'name': "Water",
          'count': 0.0,
          'totalAmount': 0.0,
          'category': "Water",
          'details': []
        };
      }

      // ---- Add WATER details ----
      productMap["Water"]!['count'] += netFilled;
      // productMap["Water"]!['totalAmount'] += waterAmount;
      productMap["Water"]!['totalAmount'] += fiveGallonVatAmount;
      productMap["Water"]!['details'].add({
        'billId': billId,
        'date': data["ADDED_BY_DATE"],
        'quantity': netFilled,
        'unitPrice': waterPrice,
        'amount': fiveGallonVatAmount,
      });

      // ---- ADD FOC BOTTLES TRACKING ----
      if (foc > 0) {
        if (!productMap.containsKey("FOC Bottles")) {
          productMap["FOC Bottles"] = {
            'name': "FOC Bottles",
            'count': 0.0,
            'totalAmount': 0.0,
            'category': "FOC",
            'details': []
          };
        }

        productMap["FOC Bottles"]!['count'] += foc;
        productMap["FOC Bottles"]!['totalAmount'] += 0; // FOC = no amount
        productMap["FOC Bottles"]!['details'].add({
          'billId': billId,
          'date': data["ADDED_BY_DATE"],
          'quantity': foc,
          'unitPrice': 0,
          'amount': 0,
        });
      }

      // ---- ADD M-FOC BOTTLES TRACKING ----
      if (mfoc > 0) {
        if (!productMap.containsKey("M-FOC Bottles")) {
          productMap["M-FOC Bottles"] = {
            'name': "M-FOC Bottles",
            'count': 0.0,
            'totalAmount': 0.0,
            'category': "M-FOC",
            'details': []
          };
        }

        productMap["M-FOC Bottles"]!['count'] += mfoc;
        productMap["M-FOC Bottles"]!['totalAmount'] += 0; // M-FOC = no amount
        productMap["M-FOC Bottles"]!['details'].add({
          'billId': billId,
          'date': data["ADDED_BY_DATE"],
          'quantity': mfoc,
          'unitPrice': 0,
          'amount': 0,
        });
      }

      // ADDED MISSING COUPON LOGIC FOR BM CASHIER
      if (data["PAYMENT_TYPE"] != null &&
          (data["PAYMENT_TYPE"] as List).contains("COUPON")) {
        final couponCount = (data["COUPON_COUNT"] ?? 0).toDouble();
        final double unitPrice = (data["COUPON_LEAF_PRICE"] ?? 0).toDouble();

        String couponName = (data["COUPON_NAME"] ?? "").toString();
        if (couponName.isEmpty && couponCount > 0) {
          couponName = "Coupon";
        }

        if (couponCount > 0) {
          final couponWaterAmount = couponCount * unitPrice;

          productMap["Water"]!['count'] += couponCount;
          productMap["Water"]!['totalAmount'] += couponWaterAmount;

          productMap["Water"]!['details'].add({
            'billId': billId,
            'date': data["ADDED_BY_DATE"],
            'quantity': couponCount,
            'unitPrice': unitPrice,
            'amount': couponWaterAmount,
            'couponName': couponName,
          });
        }
      }

      // ----------------------------------------------------------
      // PRODUCTS
      // ----------------------------------------------------------
      if (data['PRODUCTS'] is Map<String, dynamic>) {
        final productsMapInDoc = Map<String, dynamic>.from(data['PRODUCTS']);

        for (var entry in productsMapInDoc.entries) {
          final productData = Map<String, dynamic>.from(entry.value);

          final name = (productData["NAME"] ?? "").toString();
          final quantity = (productData["QUANTITY"] ?? 0).toDouble();
          final price = (productData["PRICE"] ?? 0).toDouble();
          final category = (productData["CATEGORY"] ?? "").toString();
          final agreement = (productData["AGREEMENT_TYPE"] ?? "").toString();
          final plan = (productData["PLAN"] ?? "").toString();
          final productVatAmount =
              (productData["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
          if (name.isEmpty) continue;
          if (!(agreement == "NEW" ||
              agreement == "EXTRA" ||
              agreement == "NIL")) continue;

          if (!productMap.containsKey(name)) {
            productMap[name] = {
              'name': name,
              'count': 0.0,
              'totalAmount': 0.0,
              'category': category,
              'details': []
            };
          }

          double lineAmount = (category.toLowerCase() == "facility" ||
                  plan.toLowerCase() == "facility")
              ? 0
              // : quantity * price;
              : productVatAmount;
          productMap[name]!['count'] += quantity;
          productMap[name]!['totalAmount'] += lineAmount;

          productMap[name]!['details'].add({
            'billId': billId,
            'date': data["ADDED_BY_DATE"],
            'quantity': quantity,
            'unitPrice': price,
            'amount': lineAmount,
          });
        }
      }

      // ----------------------------------------------------------
      // FIVE GALLON BOTTLE (Deposit)
      // ----------------------------------------------------------
      if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
        final bottleData =
            Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);

        final agreementType = (data["AGREEMENT_TYPE"] ?? "").toString();
        if (agreementType == "NEW" || agreementType == "EXTRA") {
          double deposit = (bottleData["DEPOSIT"] ?? 0).toDouble();
          double depositPrice = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();

          final depositName = "Five Gallon Bottle Deposit";

          if (!productMap.containsKey(depositName)) {
            productMap[depositName] = {
              'name': depositName,
              'count': 0.0,
              'totalAmount': 0.0,
              'category': 'Five Gallon Deposit',
              'details': []
            };
          }

          productMap[depositName]!['count'] += deposit;
          productMap[depositName]!['totalAmount'] += deposit * depositPrice;

          productMap[depositName]!['details'].add({
            'billId': billId,
            'date': data["ADDED_BY_DATE"],
            'deposit': deposit,
            'unitPrice': depositPrice,
            'amount': deposit * depositPrice,
          });
        }
      }

      // ----------------------------------------------------------
      // COUPON DATA
      // ----------------------------------------------------------
      if (data["COUPON_DATA"] is Map<String, dynamic>) {
        final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);

        for (var entry in couponMap.entries) {
          final couponData = Map<String, dynamic>.from(entry.value);

          final name = (couponData["NAME"] ?? "").toString();
          final quantity = (couponData["QUANTITY"] ?? 0).toDouble();
          final price = (couponData["PRICE"] ?? 0).toDouble();
          final couponVatAmount =
              (couponData["COUPON_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
          if (name.isEmpty) continue;

          if (!productMap.containsKey(name)) {
            productMap[name] = {
              'name': name,
              'count': 0.0,
              'totalAmount': 0.0,
              'category': 'Coupon',
              'details': []
            };
          }

          productMap[name]!['count'] += quantity;
          // productMap[name]!['totalAmount'] += quantity * price;
          productMap[name]!['totalAmount'] += couponVatAmount;
          productMap[name]!['details'].add({
            'billId': billId,
            'date': data["ADDED_BY_DATE"],
            'quantity': quantity,
            'unitPrice': price,
            // 'amount': quantity * price,
            'amount': couponVatAmount,
          });
        }
      }
    }

    // Aggregate details by unit price for each product
    productMap.forEach((key, item) {
      List details = item['details'] ?? [];
      if (details.isEmpty) return;

      item['details'] = aggregateDetailsByUnitPrice(details);
    });

    // Convert map to list (hide zeros)
    totalSalesProductsHistory = productMap.values
        .where((item) =>
            (item['count'] ?? 0) > 0 || (item['totalAmount'] ?? 0) > 0)
        .toList();

    // Add summary row at the end
    totalSalesProductsHistory.add({
      'name': 'Total',
      'count': totalSalesProductsHistory.fold(
          0.0, (a, b) => a + (b['count'] ?? 0.0)),
      'totalAmount': totalSalesProductsHistory.fold(
          0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)),
      'category': 'Total',
      'details': []
    });

    notifyListeners();
  }

  /// fetch total recevied details page
  List<Map<String, dynamic>> customersByCashReceivedList = [];

  /// normal function fetchCustomersByCashReceivedForHC
  // Future<void> fetchCustomersByCashReceivedForHC(DateTime firstDate, DateTime endDate) async {
  //   customersByCashReceivedList.clear();
  //   final startOfDay =
  //       "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   final billsSnapshot = await db
  //       .collection('BILLS')
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay).get();
  //   final serviceSnapshot = await db
  //       .collection('SERVICE_AGREEMENTS')
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //       .get();
  //
  //   customersByCashReceivedList.clear();
  //
  //   for (var doc in billsSnapshot.docs) {
  //     final data = doc.data();
  //     if (data["CREDIT_CUSTOMER"] == "YES") {
  //       continue;
  //     }
  //     final grandTotal = (data["GRAND_TOTAL"] ?? 0).toDouble();
  //     final paymentTypeList = data["PAYMENT_TYPE"] as List<dynamic>? ?? [];
  //     final isCouponOnlySale = grandTotal == 0;
  //
  //     final List<dynamic> agreements = data["AGREEMENTS"] != null
  //         ? List<dynamic>.from(data["AGREEMENTS"])
  //         : [];
  //     bool isCancelled = agreements.contains("CANCELLED");
  //     bool isLost = agreements.contains("LOST");
  //
  //     final agreementType = data["AGREEMENT_TYPE"] ?? "";
  //     final billType = data["BILL_TYPE"] ?? "";
  //
  //     if (agreementType == "CANCEL") continue;
  //     if (agreementType != "NEW" &&
  //         agreementType != "EXTRA" &&
  //         billType != "SALE") {
  //       if ((isCouponOnlySale && agreementType != "RETURN") ||
  //           agreementType == "CANCEL" ||
  //           (isCancelled && isLost)) {
  //         continue;
  //       }
  //     }
  //
  //     final Map<String, dynamic> productsMap =
  //     (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //         ? Map<String, dynamic>.from(data["PRODUCTS"])
  //         : {};
  //
  //     List<Map<String, dynamic>> productsList = [];
  //
  //     // ---------------- FOC ----------------
  //     if (data.containsKey("FOC_BOTTLES")) {
  //       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
  //       if (foc > 0) {
  //         productsList.add({
  //           'productName': "FOC Bottle",
  //           'category': "FOC Bottle",
  //           'price': 0.0,
  //           'qty': foc,
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     }
  //
  //     // ---------------- M-FOC ----------------
  //     if (data.containsKey("M_FOC_BOTTLES")) {
  //       final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
  //       if (mfoc > 0) {
  //         productsList.add({
  //           'productName': "M-FOC Bottle",
  //           'category': "M-FOC Bottle",
  //           'price': 0.0,
  //           'qty': mfoc,
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     }
  //
  //     // ---------------- FIVE GALLON BOTTLE ----------------
  //     if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //       final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //
  //       final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //       final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //       final facilityCount = (fg["FACILITY"] ?? 0).toInt();
  //       final mainQty = totalQty - depositCount;
  //       double price = 0.0;
  //
  //       // ---------------- AGREEMENT TYPES ----------------
  //       if (agreementType == "LOST") {
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit(Lost)",
  //             'category': "Five Gallon Deposit(Lost)",
  //             'price': 0.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //         if (facilityCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Bottle(Lost)",
  //             'category': "Five Gallon Bottle(Lost)",
  //             'price': 20.0,
  //             'qty': facilityCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       } else if (agreementType == "NEW" || agreementType == "EXTRA") {
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit",
  //             'category': "Five Gallon Deposit",
  //             'price': 20.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       } else if (agreementType == "RETURN") {
  //         print("rfgf");
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit",
  //             'category': "Five Gallon Deposit",
  //             'price': -20.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       } else {
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit",
  //             'category': "Five Gallon Deposit",
  //             'price': 20.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       // ---------------- MAIN WATER PRODUCT ----------------
  //       // if (mainQty > 0 && agreementType == "LOST") {
  //       //   final name = "Five Gallon Bottle(Lost)";
  //       //   productsList.add({
  //       //     'productName': name,
  //       //     'category': name,
  //       //     'price': price,
  //       //     'qty': totalQty.toDouble(),
  //       //     'agreementType': agreementType,
  //       //     'plan': "",
  //       //     'productId': "",
  //       //     'returnProductId': "",
  //       //     'imageUrl': "",
  //       //   });
  //       // }
  //
  //       // ---------------- FILLED WATER ----------------
  //       final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //       if (filled > 0) {
  //         final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //         productsList.add({
  //           'productName': "Water",
  //           'category': "Water",
  //           'price': price,
  //           'qty': filled,
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     } else {
  //       final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //       if (filled > 0) {
  //         final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //         productsList.add({
  //           'productName': "Water",
  //           'category': "Water",
  //           'price': price,
  //           'qty': filled,
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     }
  //
  //     // ---------------- PRODUCTS MAP ----------------
  //     productsMap.forEach((key, value) {
  //       if (value is Map) {
  //         final product = Map<String, dynamic>.from(value);
  //         print(
  //             "PRODUCT: ${product['NAME']} QTY: ${product['QUANTITY']} FOC: ${product['FOC']}");
  //         final plan = product["PLAN"] ?? "";
  //         final category = product["CATEGORY"] ?? "";
  //
  //         if (category == "Accessories" && plan == "Facility") {
  //           return;
  //         }
  //         final String productStatus =
  //         (product["PRODUCT_STATUS"] ?? '').toString();
  //         if (productStatus == 'COUPON_PRODUCT') return;
  //         productsList.add({
  //           'productName': product["NAME"] ?? "",
  //           'category': product["CATEGORY"] ?? "",
  //           'price': data["AGREEMENT_TYPE"] == "LOST"
  //               ? (product["PLAN"] == "Deposit"
  //               ? 0.0
  //               : (product["PRICE"] ?? 0).toDouble())
  //               : (product["PLAN"] == "Facility"
  //               ? 0.0
  //               : (product["PRICE"] ?? 0).toDouble()),
  //           'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //           'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //           'plan': plan,
  //           'productId': product["PRODUCT_ID"] ?? "",
  //           'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //           'imageUrl': product["IMAGE_URL"] ?? "",
  //         });
  //         final int focCount = (product["FOC"] ?? 0) as int;
  //         if (focCount > 0) {
  //           productsList.add({
  //             'productName': "${product["NAME"] ?? ""}(FOC)",
  //             'category': product["CATEGORY"] ?? "",
  //             'price': 0.0,
  //             'qty': focCount.toDouble(),
  //             'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //             'plan': plan,
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       }
  //     });
  //
  //     // ---------------- COUPON_DATA (adds product rows) ----------------
  //     // Each entry in this map becomes a visible product row in the table.
  //     if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
  //       final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
  //       couponMap.forEach((key, value) {
  //         if (value is Map) {
  //           final coupon = Map<String, dynamic>.from(value);
  //           productsList.add({
  //             'productName': coupon["NAME"] ?? key,
  //             'category': "CouponBook", // ← FIX: UI will show 0.00 everywhere
  //             'price': (coupon["PRICE"] ?? 0).toDouble(),
  //             'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': "",
  //             'plan': "",
  //             'productId': coupon["COUPON_ID"] ?? "",
  //             'returnProductId': "",
  //             'imageUrl': coupon["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //     }
  //
  //     // ---------------- COUPON_DETAILS (NO product rows) ----------------
  //     // COUPON_DETAILS is an array of redeemed coupon leafs.
  //     // We do NOT add product rows for these — the amount is captured
  //     // in 'by coupon' below via data["COUPON"] and shown in the
  //     // Coupon column on the Water row in the UI.
  //     // (No code needed here — just don't process COUPON_DETAILS as rows.)
  //
  //     if (agreementType == "RETURN" &&
  //         (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0) {
  //       continue;
  //     }
  //     if (productsList.isEmpty &&
  //         (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0 &&
  //         (data["CASH"] ?? 0).toDouble() == 0 &&
  //         (data["CARD"] ?? 0).toDouble() == 0) {
  //       continue;
  //     }
  //
  //     customersByCashReceivedList.add({
  //       'customer name': data["CUSTOMER_NAME"] ?? "",
  //       'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //       'customer id': data["CUSTOMER_ID"] ?? "",
  //       'route': data["ROUTE_NUMBER"] ?? "",
  //       'by cash': (data["CASH"] ?? 0).toDouble(),
  //       'by card': (data["CARD"] ?? 0).toDouble(),
  //       // 'by coupon': (data["COUPON"] ?? 0).toDouble(),
  //       'by coupon': () {
  //         double couponTotal = 0.0;
  //         if (data["COUPON_DETAILS"] != null &&
  //             data["COUPON_DETAILS"] is List) {
  //           for (var entry in (data["COUPON_DETAILS"] as List)) {
  //             if (entry is Map) {
  //               couponTotal +=
  //                   ((entry["total_amount"] ?? 0) as num).toDouble();
  //             }
  //           }
  //         }
  //         return couponTotal;
  //       }(),
  //       'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //           (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //       'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //           (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //       'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //       'time': data["ADDED_BY_DATE"] != null
  //           ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
  //           : DateTime.now(),
  //       'products': productsList,
  //     });
  //   }
  //
  //   // ================================================================
  //   // SERVICE AGREEMENTS
  //   // ================================================================
  //   for (var doc in serviceSnapshot.docs) {
  //     final data = doc.data();
  //
  //     final List<dynamic> agreements = data["AGREEMENTS"] != null
  //         ? List<dynamic>.from(data["AGREEMENTS"])
  //         : [];
  //
  //     bool isCancelled = agreements.contains("CANCELLED");
  //     bool isLost = agreements.contains("LOST");
  //
  //     final agreementType = data["AGREEMENT_TYPE"] ?? "";
  //
  //     // ---- LOST + already has a bill entry → merge products into existing ----
  //     if (agreementType == "LOST" && isCancelled && isLost) {
  //       final customerId = data["CUSTOMER_ID"] ?? "";
  //       Map<String, dynamic>? existingCustomer;
  //       try {
  //         existingCustomer = customersByCashReceivedList.firstWhere(
  //               (item) => item['customer id'] == customerId,
  //         );
  //       } catch (e) {
  //         existingCustomer = null;
  //       }
  //
  //       if (existingCustomer != null) {
  //         List<Map<String, dynamic>> existingProducts =
  //         existingCustomer['products'];
  //
  //         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //           final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //           final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //
  //           if (depositCount > 0) {
  //             existingProducts.add({
  //               'productName': "Five Gallon Deposit(Lost)",
  //               'category': "Five Gallon Deposit(Lost)",
  //               'price': 0.0,
  //               'qty': depositCount.toDouble(),
  //               'agreementType': "LOST",
  //               'plan': "",
  //               'productId': "",
  //               'returnProductId': "",
  //               'imageUrl': "",
  //             });
  //           }
  //
  //           final mainQty = totalQty - depositCount;
  //           if (mainQty > 0) {
  //             existingProducts.add({
  //               'productName': "Five Gallon Bottle(Lost)",
  //               'category': "Five Gallon Bottle(Lost)",
  //               'price': 0.0,
  //               'qty': mainQty.toDouble(),
  //               'agreementType': "LOST",
  //               'plan': "",
  //               'productId': "",
  //               'returnProductId': "",
  //               'imageUrl': "",
  //             });
  //           }
  //         }
  //
  //         final productsMap =
  //         (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //             ? Map<String, dynamic>.from(data["PRODUCTS"])
  //             : {};
  //
  //         productsMap.forEach((key, value) {
  //           if (value is Map) {
  //             final product = Map<String, dynamic>.from(value);
  //             final plan = product["PLAN"] ?? "";
  //             final productName = product["NAME"] ?? "";
  //             final category = product["CATEGORY"] ?? "";
  //
  //             if (category == "Accessories" &&
  //                 plan == "Facility" &&
  //                 agreementType != "LOST") {
  //               return;
  //             }
  //             existingProducts.add({
  //               'productName': "$productName(Lost)",
  //               'category': product["CATEGORY"] ?? "",
  //               'price': plan == "Deposit"
  //                   ? 0.0
  //                   : (product["PRICE"] ?? 0).toDouble(),
  //               'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //               'agreementType': "LOST",
  //               'plan': plan,
  //               'productId': product["PRODUCT_ID"] ?? "",
  //               'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //               'imageUrl': product["IMAGE_URL"] ?? "",
  //             });
  //           }
  //         });
  //       }
  //
  //       continue;
  //     }
  //
  //     // ---- LOST + APPROVED credit customer ----
  //     if (agreementType == "LOST" &&
  //         data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
  //       List<Map<String, dynamic>> productsList = [];
  //
  //       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //         if (totalQty > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Bottle(Lost)",
  //             'category': "Five Gallon Bottle(Lost)",
  //             'price': 0.0,
  //             'qty': totalQty.toDouble(),
  //             'agreementType': "LOST",
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       final productsMap =
  //       (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //           ? Map<String, dynamic>.from(data["PRODUCTS"])
  //           : {};
  //
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           final productName = product["NAME"] ?? "";
  //           final plan = product["PLAN"] ?? "";
  //           final category = product["CATEGORY"] ?? "";
  //
  //           if (category == "Accessories" && plan == "Facility") {
  //             return;
  //           }
  //           productsList.add({
  //             'productName': "$productName(Lost)",
  //             'category': product["CATEGORY"] ?? "",
  //             'price': (product["PRICE"] ?? 0).toDouble(),
  //             'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': "LOST",
  //             'plan': product["PLAN"] ?? "",
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //
  //       customersByCashReceivedList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //         'by card': 0.0,
  //         'by coupon': 0.0,
  //         'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? data["ADDED_BY_DATE"].toDate()
  //             : DateTime.now(),
  //         'products': productsList,
  //       });
  //
  //       continue;
  //     }
  //
  //     // ---- LOST + NOT approved credit customer ----
  //     if (agreementType == "LOST" &&
  //         data["APPROVED_CREDIT_CUSTOMER"] != "APPROVED") {
  //       final customerId = data["CUSTOMER_ID"] ?? "";
  //       bool alreadyExists = customersByCashReceivedList
  //           .any((item) => item['customer id'] == customerId);
  //
  //       if (alreadyExists) {
  //         print("Duplicate removed: $customerId");
  //         continue;
  //       }
  //
  //       List<Map<String, dynamic>> productsList = [];
  //
  //       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //         if (totalQty > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Bottle(Lost)",
  //             'category': "Five Gallon Bottle(Lost)",
  //             'price': 0.0,
  //             'qty': totalQty.toDouble(),
  //             'agreementType': "LOST",
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       final productsMap =
  //       (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //           ? Map<String, dynamic>.from(data["PRODUCTS"])
  //           : {};
  //
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           final plan = product["PLAN"] ?? "";
  //           final category = product["CATEGORY"] ?? "";
  //
  //           if (category == "Accessories" && plan == "Facility") {
  //             return;
  //           }
  //           productsList.add({
  //             'productName': product["NAME"] ?? "",
  //             'category': product["CATEGORY"] ?? "",
  //             'price': 0.0,
  //             'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': "LOST",
  //             'plan': product["PLAN"] ?? "",
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //
  //       customersByCashReceivedList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //         'by card': 0.0,
  //         'by coupon': 0.0,
  //         'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? data["ADDED_BY_DATE"].toDate()
  //             : DateTime.now(),
  //         'products': productsList,
  //       });
  //
  //       continue;
  //     }
  //
  //     // ---- RETURN ----
  //     if (agreementType == "RETURN") {
  //       final customerId = data["CUSTOMER_ID"] ?? "";
  //       bool alreadyExists = customersByCashReceivedList
  //           .any((item) => item['customer id'] == customerId);
  //       if (alreadyExists) {
  //         print("RETURN skipped for duplicate customer: $customerId");
  //         continue;
  //       }
  //       if ((data["TOTAL_PRICE"] ?? 0).toDouble() == 0) {
  //         continue;
  //       }
  //       List<Map<String, dynamic>> productsList = [];
  //
  //       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit",
  //             'category': "Five Gallon Deposit",
  //             'price': -20.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': "RETURN",
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       final productsMap =
  //       (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //           ? Map<String, dynamic>.from(data["PRODUCTS"])
  //           : {};
  //
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           final plan = product["PLAN"] ?? "";
  //           final category = product["CATEGORY"] ?? "";
  //
  //           if (category == "Accessories" && plan == "Facility") {
  //             return;
  //           }
  //           productsList.add({
  //             'productName': product["NAME"] ?? "",
  //             'category': product["CATEGORY"] ?? "",
  //             'price': plan == "Deposit"
  //                 ? -20.0
  //                 : -(product["PRICE"] ?? 0).toDouble(),
  //             'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': "RETURN",
  //             'plan': plan,
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //
  //       final totalPrice = -(data["TOTAL_PRICE"] ?? 0).toDouble();
  //
  //       customersByCashReceivedList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'by cash': totalPrice,
  //         'by card': 0.0,
  //         'by coupon': 0.0,
  //         'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'totalAmount': totalPrice,
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? data["ADDED_BY_DATE"].toDate()
  //             : DateTime.now(),
  //         'products': productsList,
  //       });
  //
  //       continue;
  //     }
  //
  //     // ---- VALID SERVICE FILTER (CANCEL only at this point) ----
  //     bool isValidService = agreementType == "CANCEL" ||
  //         (agreementType == "LOST" && isCancelled && isLost);
  //     if (!isValidService) continue;
  //
  //     List<Map<String, dynamic>> productsList = [];
  //
  //     // ---------------- FOC ----------------
  //     if (data.containsKey("FOC_BOTTLES")) {
  //       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
  //       if (foc > 0) {
  //         productsList.add({
  //           'productName': "FOC Bottle",
  //           'category': "FOC Bottle",
  //           'price': 0.0,
  //           'qty': foc,
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     }
  //
  //     // ---------------- FIVE GALLON ----------------
  //     if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //       final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //
  //       final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //       final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //       final facilityCount = (fg["FACILITY"] ?? 0).toInt();
  //       final mainQty = totalQty - depositCount;
  //
  //       if (agreementType == "LOST") {
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit(Lost)",
  //             'category': "Five Gallon Deposit(Lost)",
  //             'price': 0.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //         if (mainQty > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Bottle(Lost)",
  //             'category': "Five Gallon Bottle(Lost)",
  //             'price': 0.0,
  //             'qty': totalQty.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       if (agreementType == "CANCEL") {
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit(cancel)",
  //             'category': "Five Gallon Deposit(cancel)",
  //             'price': -20.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //         if (facilityCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon(cancel)",
  //             'category': "Five Gallon(cancel)",
  //             'price': 0.0,
  //             'qty': facilityCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //         final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //         if (filled > 0) {
  //           productsList.add({
  //             'productName': "Water",
  //             'category': "Water",
  //             'price': price,
  //             'qty': filled,
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //     }
  //
  //     final productsMap =
  //     (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //         ? Map<String, dynamic>.from(data["PRODUCTS"])
  //         : {};
  //
  //     productsMap.forEach((key, value) {
  //       if (value is Map) {
  //         final product = Map<String, dynamic>.from(value);
  //         final plan = product["PLAN"] ?? "";
  //         final productName = product["NAME"] ?? "";
  //         final category = product["CATEGORY"] ?? "";
  //
  //         if (category == "Accessories" &&
  //             plan == "Facility" &&
  //             agreementType != "CANCEL") {
  //           return;
  //         }
  //         final displayName = agreementType == "CANCEL"
  //             ? "$productName(cancel)"
  //             : agreementType == "LOST"
  //             ? "$productName(Lost)"
  //             : productName;
  //
  //         final qty = (product["QUANTITY"] ?? 0).toDouble();
  //         if (agreementType == "CANCEL" && qty <= 0) return;
  //
  //         productsList.add({
  //           'productName': displayName,
  //           'category': product["CATEGORY"] ?? "",
  //           'price': agreementType == "LOST"
  //               ? (plan == "Deposit"
  //               ? 0.0
  //               : (product["PRICE"] ?? 0).toDouble())
  //               : (plan == "Facility"
  //               ? 0.0
  //               : (product["PRICE"] ?? 0).toDouble()),
  //           'qty': qty,
  //           'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //           'plan': plan,
  //           'productId': product["PRODUCT_ID"] ?? "",
  //           'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //           'imageUrl': product["IMAGE_URL"] ?? "",
  //         });
  //       }
  //     });
  //
  //     // ================= COUPON HANDLING =================
  //     double totalCouponAmount = 0;
  //     List<Map<String, dynamic>> couponDetails = [];
  //
  //     if (data["COUPON_DETAILS"] != null && data["COUPON_DETAILS"] is List) {
  //       final List<dynamic> couponList =
  //       List<dynamic>.from(data["COUPON_DETAILS"]);
  //
  //       for (var entry in couponList) {
  //         if (entry is! Map) continue;
  //
  //         final coupon = Map<String, dynamic>.from(entry);
  //
  //         final String couponName =
  //         (coupon["coupon_name"] ?? "").toString().trim();
  //
  //         final int redeemedCount = (coupon["redeemed_count"] ?? 0) as int;
  //
  //         final double leafPrice = (coupon["leaf_price"] ?? 0).toDouble();
  //
  //         final double totalAmount = (coupon["total_amount"] ?? 0).toDouble();
  //
  //         if (redeemedCount <= 0) continue;
  //
  //         totalCouponAmount += totalAmount;
  //
  //         couponDetails.add({
  //           "couponName": couponName,
  //           "quantity": redeemedCount.toDouble(),
  //           "unitPrice": leafPrice,
  //           "amount": totalAmount,
  //         });
  //       }
  //     }
  //
  //     // ================= ATTACH COUPON TO WATER =================
  //     for (var product in productsList) {
  //       if (product['productName'] == "Water") {
  //         product['couponAmount'] = totalCouponAmount;
  //         product['couponDetails'] = couponDetails;
  //         product['cashAmount'] = (data["CASH"] ?? 0).toDouble();
  //         product['cardAmount'] = (data["CARD"] ?? 0).toDouble();
  //       }
  //     }
  //
  //     // ================= ADD CUSTOMER =================
  //     customersByCashReceivedList.add({
  //       'customer name': data["CUSTOMER_NAME"] ?? "",
  //       'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //       'customer id': data["CUSTOMER_ID"] ?? "",
  //       'route': data["ROUTE_NUMBER"] ?? "",
  //       'by cash': (data["CASH"] ?? 0).toDouble(),
  //       'by card': (data["CARD"] ?? 0).toDouble(),
  //       'by coupon': 0.0,
  //       // 'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //       'totalAmount': agreementType == "CANCEL"
  //           ? 0.0
  //           : (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //       'time': data["ADDED_BY_DATE"] != null
  //           ? data["ADDED_BY_DATE"].toDate()
  //           : DateTime.now(),
  //       'products': productsList,
  //     });
  //   }
  //
  //   notifyListeners();
  // }
  /// backend function fetchCustomersByCashReceivedForHC

  // Future<void> fetchCustomersByCashReceivedForHC(
  //     DateTime firstDate, DateTime endDate) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchCustomersByCashReceivedForHC',
  //   );
  //   print("🔥 [FM Telemetry] fetchCustomersByCashReceivedForHC started");
  //   try {
  //     customersByCashReceivedList.clear();
  //     notifyListeners();
  //
  //     // Format dates to YYYY-MM-DD
  //     final startDateStr =
  //         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
  //     final endDateStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     // TODO: Replace with your actual backend URL base
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/customers-by-cash-received?startDate=$startDateStr&endDate=$endDateStr");
  //
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final jsonResponse = jsonDecode(response.body);
  //       if (jsonResponse['success'] == true) {
  //         final List<dynamic> listData = jsonResponse['data'] ?? [];
  //         customersByCashReceivedList = List<Map<String, dynamic>>.from(
  //             listData.map((item) => Map<String, dynamic>.from(item)));
  //         print(
  //             "✅ [FM Telemetry] fetchCustomersByCashReceivedForHC completed: ${customersByCashReceivedList.length} items");
  //       } else {
  //         throw Exception(jsonResponse['message'] ??
  //             'Failed to load customers by cash received report');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     notifyListeners();
  //   } catch (e, stackTrace) {
  //     session.trackError(e.toString(), stackTrace);
  //     print(
  //         "❌ [FM Telemetry] Exception while fetching global customers by cash received report: $e");
  //     print(stackTrace);
  //   } finally {
  //     session.end();
  //   }
  // }

  /// /// bigquery  function fetchCustomersByCashReceivedForHC

  Future<void> fetchCustomersByCashReceivedForHC(
      DateTime firstDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomersByCashReceivedForHC',
    );
    print("🔥 [FM Telemetry] fetchCustomersByCashReceivedForHC started");
    try {
      // Format dates to YYYY-MM-DD
      final startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      // TODO: Replace with your actual backend URL base
      final url = Uri.parse(
          "$backendUrl/api/finance-manager/customers-by-cash-received-bigquery?startDate=$startDateStr&endDate=$endDateStr");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final List<dynamic> listData = jsonResponse['data'] ?? [];
          customersByCashReceivedList = listData.map((item) {
            final m = item as Map<String, dynamic>;
            if (m['customer code'] == null || m['customer code'] == '') {
              m['customer code'] = m['CUSTOMER_CODE'] ?? '';
            }
            return m;
          }).toList();
          await _enrichCustomerCodes(customersByCashReceivedList);
          print(
              "✅ [FM Telemetry] fetchCustomersByCashReceivedForHC completed: ${customersByCashReceivedList.length} items");
        } else {
          throw Exception(jsonResponse['message'] ??
              'Failed to load customers by cash received report');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print(
          "❌ [FM Telemetry] Exception while fetching global customers by cash received report: $e");
      print(stackTrace);
    } finally {
      session.end();
    }
  }

  /// normal function fetchCustomersByCashReceivedForBM
  // Future<void> fetchCustomersByCashReceivedForBM(
  //     DateTime firstDate, DateTime endDate, String regionId) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   customersByCashReceivedList.clear();
  //
  //   final startOfDay =
  //       "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   final billsSnapshot = await db
  //       .collection('BILLS')
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay).get();
  //   final serviceSnapshot = await db
  //       .collection('SERVICE_AGREEMENTS')
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //       .get();
  //
  //   customersByCashReceivedList.clear();
  //
  //
  //   for (var doc in billsSnapshot.docs) {
  //     final data = doc.data();
  //     if (data["CREDIT_CUSTOMER"] == "YES") {
  //       continue;
  //     }
  //     final grandTotal = (data["GRAND_TOTAL"] ?? 0).toDouble();
  //     final paymentTypeList = data["PAYMENT_TYPE"] as List<dynamic>? ?? [];
  //     final isCouponOnlySale = grandTotal == 0;
  //
  //     final List<dynamic> agreements = data["AGREEMENTS"] != null
  //         ? List<dynamic>.from(data["AGREEMENTS"])
  //         : [];
  //     bool isCancelled = agreements.contains("CANCELLED");
  //     bool isLost = agreements.contains("LOST");
  //
  //     final agreementType = data["AGREEMENT_TYPE"] ?? "";
  //     final billType = data["BILL_TYPE"] ?? "";
  //
  //     if (agreementType == "CANCEL") continue;
  //     if (agreementType != "NEW" &&
  //         agreementType != "EXTRA" &&
  //         billType != "SALE") {
  //       if ((isCouponOnlySale && agreementType != "RETURN") ||
  //           agreementType == "CANCEL" ||
  //           (isCancelled && isLost)) {
  //         continue;
  //       }
  //     }
  //
  //     final Map<String, dynamic> productsMap =
  //     (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //         ? Map<String, dynamic>.from(data["PRODUCTS"])
  //         : {};
  //
  //     List<Map<String, dynamic>> productsList = [];
  //
  //     // ---------------- FOC ----------------
  //     if (data.containsKey("FOC_BOTTLES")) {
  //       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
  //       if (foc > 0) {
  //         productsList.add({
  //           'productName': "FOC Bottle",
  //           'category': "FOC Bottle",
  //           'price': 0.0,
  //           'qty': foc,
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     }
  //
  //     // ---------------- M-FOC ----------------
  //     if (data.containsKey("M_FOC_BOTTLES")) {
  //       final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
  //       if (mfoc > 0) {
  //         productsList.add({
  //           'productName': "M-FOC Bottle",
  //           'category': "M-FOC Bottle",
  //           'price': 0.0,
  //           'qty': mfoc,
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     }
  //
  //     // ---------------- FIVE GALLON BOTTLE ----------------
  //     if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //       final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //
  //       final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //       final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //       final facilityCount = (fg["FACILITY"] ?? 0).toInt();
  //       final mainQty = totalQty - depositCount;
  //       double price = 0.0;
  //
  //       // ---------------- AGREEMENT TYPES ----------------
  //       if (agreementType == "LOST") {
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit(Lost)",
  //             'category': "Five Gallon Deposit(Lost)",
  //             'price': 0.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //         if (facilityCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Bottle(Lost)",
  //             'category': "Five Gallon Bottle(Lost)",
  //             'price': 20.0,
  //             'qty': facilityCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       } else if (agreementType == "NEW" || agreementType == "EXTRA") {
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit",
  //             'category': "Five Gallon Deposit",
  //             'price': 20.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       } else if (agreementType == "RETURN") {
  //         print("rfgf");
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit",
  //             'category': "Five Gallon Deposit",
  //             'price': -20.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       } else {
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit",
  //             'category': "Five Gallon Deposit",
  //             'price': 20.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       // ---------------- MAIN WATER PRODUCT ----------------
  //       // if (mainQty > 0 && agreementType == "LOST") {
  //       //   final name = "Five Gallon Bottle(Lost)";
  //       //   productsList.add({
  //       //     'productName': name,
  //       //     'category': name,
  //       //     'price': price,
  //       //     'qty': totalQty.toDouble(),
  //       //     'agreementType': agreementType,
  //       //     'plan': "",
  //       //     'productId': "",
  //       //     'returnProductId': "",
  //       //     'imageUrl': "",
  //       //   });
  //       // }
  //
  //       // ---------------- FILLED WATER ----------------
  //       final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //       if (filled > 0) {
  //         final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //         productsList.add({
  //           'productName': "Water",
  //           'category': "Water",
  //           'price': price,
  //           'qty': filled,
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     } else {
  //       final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //       if (filled > 0) {
  //         final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //         productsList.add({
  //           'productName': "Water",
  //           'category': "Water",
  //           'price': price,
  //           'qty': filled,
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     }
  //
  //     // ---------------- PRODUCTS MAP ----------------
  //     productsMap.forEach((key, value) {
  //       if (value is Map) {
  //         final product = Map<String, dynamic>.from(value);
  //         print(
  //             "PRODUCT: ${product['NAME']} QTY: ${product['QUANTITY']} FOC: ${product['FOC']}");
  //         final plan = product["PLAN"] ?? "";
  //         final category = product["CATEGORY"] ?? "";
  //
  //         if (category == "Accessories" && plan == "Facility") {
  //           return;
  //         }
  //         final String productStatus =
  //         (product["PRODUCT_STATUS"] ?? '').toString();
  //         if (productStatus == 'COUPON_PRODUCT') return;
  //         productsList.add({
  //           'productName': product["NAME"] ?? "",
  //           'category': product["CATEGORY"] ?? "",
  //           'price': data["AGREEMENT_TYPE"] == "LOST"
  //               ? (product["PLAN"] == "Deposit"
  //               ? 0.0
  //               : (product["PRICE"] ?? 0).toDouble())
  //               : (product["PLAN"] == "Facility"
  //               ? 0.0
  //               : (product["PRICE"] ?? 0).toDouble()),
  //           'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //           'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //           'plan': plan,
  //           'productId': product["PRODUCT_ID"] ?? "",
  //           'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //           'imageUrl': product["IMAGE_URL"] ?? "",
  //         });
  //         final int focCount = (product["FOC"] ?? 0) as int;
  //         if (focCount > 0) {
  //           productsList.add({
  //             'productName': "${product["NAME"] ?? ""}(FOC)",
  //             'category': product["CATEGORY"] ?? "",
  //             'price': 0.0,
  //             'qty': focCount.toDouble(),
  //             'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //             'plan': plan,
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       }
  //     });
  //
  //     // ---------------- COUPON_DATA (adds product rows) ----------------
  //     // Each entry in this map becomes a visible product row in the table.
  //     if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
  //       final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
  //       couponMap.forEach((key, value) {
  //         if (value is Map) {
  //           final coupon = Map<String, dynamic>.from(value);
  //           productsList.add({
  //             'productName': coupon["NAME"] ?? key,
  //             'category': "CouponBook", // ← FIX: UI will show 0.00 everywhere
  //             'price': (coupon["PRICE"] ?? 0).toDouble(),
  //             'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': "",
  //             'plan': "",
  //             'productId': coupon["COUPON_ID"] ?? "",
  //             'returnProductId': "",
  //             'imageUrl': coupon["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //     }
  //
  //     // ---------------- COUPON_DETAILS (NO product rows) ----------------
  //     // COUPON_DETAILS is an array of redeemed coupon leafs.
  //     // We do NOT add product rows for these — the amount is captured
  //     // in 'by coupon' below via data["COUPON"] and shown in the
  //     // Coupon column on the Water row in the UI.
  //     // (No code needed here — just don't process COUPON_DETAILS as rows.)
  //
  //     if (agreementType == "RETURN" &&
  //         (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0) {
  //       continue;
  //     }
  //     if (productsList.isEmpty &&
  //         (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble() == 0 &&
  //         (data["CASH"] ?? 0).toDouble() == 0 &&
  //         (data["CARD"] ?? 0).toDouble() == 0) {
  //       continue;
  //     }
  //
  //     customersByCashReceivedList.add({
  //       'customer name': data["CUSTOMER_NAME"] ?? "",
  //       'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //       'customer id': data["CUSTOMER_ID"] ?? "",
  //       'route': data["ROUTE_NUMBER"] ?? "",
  //       'by cash': (data["CASH"] ?? 0).toDouble(),
  //       'by card': (data["CARD"] ?? 0).toDouble(),
  //       // 'by coupon': (data["COUPON"] ?? 0).toDouble(),
  //       'by coupon': () {
  //         double couponTotal = 0.0;
  //         if (data["COUPON_DETAILS"] != null &&
  //             data["COUPON_DETAILS"] is List) {
  //           for (var entry in (data["COUPON_DETAILS"] as List)) {
  //             if (entry is Map) {
  //               couponTotal +=
  //                   ((entry["total_amount"] ?? 0) as num).toDouble();
  //             }
  //           }
  //         }
  //         return couponTotal;
  //       }(),
  //       'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //           (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //       'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //           (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //       'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //       'time': data["ADDED_BY_DATE"] != null
  //           ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
  //           : DateTime.now(),
  //       'products': productsList,
  //     });
  //   }
  //
  //   // ================================================================
  //   // SERVICE AGREEMENTS
  //   // ================================================================
  //   for (var doc in serviceSnapshot.docs) {
  //     final data = doc.data();
  //
  //     final List<dynamic> agreements = data["AGREEMENTS"] != null
  //         ? List<dynamic>.from(data["AGREEMENTS"])
  //         : [];
  //
  //     bool isCancelled = agreements.contains("CANCELLED");
  //     bool isLost = agreements.contains("LOST");
  //
  //     final agreementType = data["AGREEMENT_TYPE"] ?? "";
  //
  //     // ---- LOST + already has a bill entry → merge products into existing ----
  //     if (agreementType == "LOST" && isCancelled && isLost) {
  //       final customerId = data["CUSTOMER_ID"] ?? "";
  //       Map<String, dynamic>? existingCustomer;
  //       try {
  //         existingCustomer = customersByCashReceivedList.firstWhere(
  //               (item) => item['customer id'] == customerId,
  //         );
  //       } catch (e) {
  //         existingCustomer = null;
  //       }
  //
  //       if (existingCustomer != null) {
  //         List<Map<String, dynamic>> existingProducts =
  //         existingCustomer['products'];
  //
  //         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //           final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //           final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //
  //           if (depositCount > 0) {
  //             existingProducts.add({
  //               'productName': "Five Gallon Deposit(Lost)",
  //               'category': "Five Gallon Deposit(Lost)",
  //               'price': 0.0,
  //               'qty': depositCount.toDouble(),
  //               'agreementType': "LOST",
  //               'plan': "",
  //               'productId': "",
  //               'returnProductId': "",
  //               'imageUrl': "",
  //             });
  //           }
  //
  //           final mainQty = totalQty - depositCount;
  //           if (mainQty > 0) {
  //             existingProducts.add({
  //               'productName': "Five Gallon Bottle(Lost)",
  //               'category': "Five Gallon Bottle(Lost)",
  //               'price': 0.0,
  //               'qty': mainQty.toDouble(),
  //               'agreementType': "LOST",
  //               'plan': "",
  //               'productId': "",
  //               'returnProductId': "",
  //               'imageUrl': "",
  //             });
  //           }
  //         }
  //
  //         final productsMap =
  //         (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //             ? Map<String, dynamic>.from(data["PRODUCTS"])
  //             : {};
  //
  //         productsMap.forEach((key, value) {
  //           if (value is Map) {
  //             final product = Map<String, dynamic>.from(value);
  //             final plan = product["PLAN"] ?? "";
  //             final productName = product["NAME"] ?? "";
  //             final category = product["CATEGORY"] ?? "";
  //
  //             if (category == "Accessories" &&
  //                 plan == "Facility" &&
  //                 agreementType != "LOST") {
  //               return;
  //             }
  //             existingProducts.add({
  //               'productName': "$productName(Lost)",
  //               'category': product["CATEGORY"] ?? "",
  //               'price': plan == "Deposit"
  //                   ? 0.0
  //                   : (product["PRICE"] ?? 0).toDouble(),
  //               'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //               'agreementType': "LOST",
  //               'plan': plan,
  //               'productId': product["PRODUCT_ID"] ?? "",
  //               'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //               'imageUrl': product["IMAGE_URL"] ?? "",
  //             });
  //           }
  //         });
  //       }
  //
  //       continue;
  //     }
  //
  //     // ---- LOST + APPROVED credit customer ----
  //     if (agreementType == "LOST" &&
  //         data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
  //       List<Map<String, dynamic>> productsList = [];
  //
  //       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //         if (totalQty > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Bottle(Lost)",
  //             'category': "Five Gallon Bottle(Lost)",
  //             'price': 0.0,
  //             'qty': totalQty.toDouble(),
  //             'agreementType': "LOST",
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       final productsMap =
  //       (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //           ? Map<String, dynamic>.from(data["PRODUCTS"])
  //           : {};
  //
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           final productName = product["NAME"] ?? "";
  //           final plan = product["PLAN"] ?? "";
  //           final category = product["CATEGORY"] ?? "";
  //
  //           if (category == "Accessories" && plan == "Facility") {
  //             return;
  //           }
  //           productsList.add({
  //             'productName': "$productName(Lost)",
  //             'category': product["CATEGORY"] ?? "",
  //             'price': (product["PRICE"] ?? 0).toDouble(),
  //             'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': "LOST",
  //             'plan': product["PLAN"] ?? "",
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //
  //       customersByCashReceivedList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //         'by card': 0.0,
  //         'by coupon': 0.0,
  //         'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? data["ADDED_BY_DATE"].toDate()
  //             : DateTime.now(),
  //         'products': productsList,
  //       });
  //
  //       continue;
  //     }
  //
  //     // ---- LOST + NOT approved credit customer ----
  //     if (agreementType == "LOST" &&
  //         data["APPROVED_CREDIT_CUSTOMER"] != "APPROVED") {
  //       final customerId = data["CUSTOMER_ID"] ?? "";
  //       bool alreadyExists = customersByCashReceivedList
  //           .any((item) => item['customer id'] == customerId);
  //
  //       if (alreadyExists) {
  //         print("Duplicate removed: $customerId");
  //         continue;
  //       }
  //
  //       List<Map<String, dynamic>> productsList = [];
  //
  //       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //         if (totalQty > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Bottle(Lost)",
  //             'category': "Five Gallon Bottle(Lost)",
  //             'price': 0.0,
  //             'qty': totalQty.toDouble(),
  //             'agreementType': "LOST",
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       final productsMap =
  //       (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //           ? Map<String, dynamic>.from(data["PRODUCTS"])
  //           : {};
  //
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           final plan = product["PLAN"] ?? "";
  //           final category = product["CATEGORY"] ?? "";
  //
  //           if (category == "Accessories" && plan == "Facility") {
  //             return;
  //           }
  //           productsList.add({
  //             'productName': product["NAME"] ?? "",
  //             'category': product["CATEGORY"] ?? "",
  //             'price': 0.0,
  //             'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': "LOST",
  //             'plan': product["PLAN"] ?? "",
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //
  //       customersByCashReceivedList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //         'by card': 0.0,
  //         'by coupon': 0.0,
  //         'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? data["ADDED_BY_DATE"].toDate()
  //             : DateTime.now(),
  //         'products': productsList,
  //       });
  //
  //       continue;
  //     }
  //
  //     // ---- RETURN ----
  //     if (agreementType == "RETURN") {
  //       final customerId = data["CUSTOMER_ID"] ?? "";
  //       bool alreadyExists = customersByCashReceivedList
  //           .any((item) => item['customer id'] == customerId);
  //       if (alreadyExists) {
  //         print("RETURN skipped for duplicate customer: $customerId");
  //         continue;
  //       }
  //       if ((data["TOTAL_PRICE"] ?? 0).toDouble() == 0) {
  //         continue;
  //       }
  //       List<Map<String, dynamic>> productsList = [];
  //
  //       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit",
  //             'category': "Five Gallon Deposit",
  //             'price': -20.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': "RETURN",
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       final productsMap =
  //       (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //           ? Map<String, dynamic>.from(data["PRODUCTS"])
  //           : {};
  //
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           final plan = product["PLAN"] ?? "";
  //           final category = product["CATEGORY"] ?? "";
  //
  //           if (category == "Accessories" && plan == "Facility") {
  //             return;
  //           }
  //           productsList.add({
  //             'productName': product["NAME"] ?? "",
  //             'category': product["CATEGORY"] ?? "",
  //             'price': plan == "Deposit"
  //                 ? -20.0
  //                 : -(product["PRICE"] ?? 0).toDouble(),
  //             'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': "RETURN",
  //             'plan': plan,
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //
  //       final totalPrice = -(data["TOTAL_PRICE"] ?? 0).toDouble();
  //
  //       customersByCashReceivedList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'by cash': totalPrice,
  //         'by card': 0.0,
  //         'by coupon': 0.0,
  //         'by foc': ((data["FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'by m-foc': ((data["M_FOC_BOTTLES"] ?? 0).toDouble() *
  //             (data["CUSTOMER_PRICE"] ?? 0).toDouble()),
  //         'totalAmount': totalPrice,
  //         'time': data["ADDED_BY_DATE"] != null
  //             ? data["ADDED_BY_DATE"].toDate()
  //             : DateTime.now(),
  //         'products': productsList,
  //       });
  //
  //       continue;
  //     }
  //
  //     // ---- VALID SERVICE FILTER (CANCEL only at this point) ----
  //     bool isValidService = agreementType == "CANCEL" ||
  //         (agreementType == "LOST" && isCancelled && isLost);
  //     if (!isValidService) continue;
  //
  //     List<Map<String, dynamic>> productsList = [];
  //
  //     // ---------------- FOC ----------------
  //     if (data.containsKey("FOC_BOTTLES")) {
  //       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
  //       if (foc > 0) {
  //         productsList.add({
  //           'productName': "FOC Bottle",
  //           'category': "FOC Bottle",
  //           'price': 0.0,
  //           'qty': foc,
  //           'agreementType': agreementType,
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     }
  //
  //     // ---------------- FIVE GALLON ----------------
  //     if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //       final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //
  //       final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
  //       final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //       final facilityCount = (fg["FACILITY"] ?? 0).toInt();
  //       final mainQty = totalQty - depositCount;
  //
  //       if (agreementType == "LOST") {
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit(Lost)",
  //             'category': "Five Gallon Deposit(Lost)",
  //             'price': 0.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //         if (mainQty > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Bottle(Lost)",
  //             'category': "Five Gallon Bottle(Lost)",
  //             'price': 0.0,
  //             'qty': totalQty.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //
  //       if (agreementType == "CANCEL") {
  //         if (depositCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon Deposit(cancel)",
  //             'category': "Five Gallon Deposit(cancel)",
  //             'price': -20.0,
  //             'qty': depositCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //         if (facilityCount > 0) {
  //           productsList.add({
  //             'productName': "Five Gallon(cancel)",
  //             'category': "Five Gallon(cancel)",
  //             'price': 0.0,
  //             'qty': facilityCount.toDouble(),
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
  //         final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
  //         if (filled > 0) {
  //           productsList.add({
  //             'productName': "Water",
  //             'category': "Water",
  //             'price': price,
  //             'qty': filled,
  //             'agreementType': agreementType,
  //             'plan': "",
  //             'productId': "",
  //             'returnProductId': "",
  //             'imageUrl': "",
  //           });
  //         }
  //       }
  //     }
  //
  //     final productsMap =
  //     (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
  //         ? Map<String, dynamic>.from(data["PRODUCTS"])
  //         : {};
  //
  //     productsMap.forEach((key, value) {
  //       if (value is Map) {
  //         final product = Map<String, dynamic>.from(value);
  //         final plan = product["PLAN"] ?? "";
  //         final productName = product["NAME"] ?? "";
  //         final category = product["CATEGORY"] ?? "";
  //
  //         if (category == "Accessories" &&
  //             plan == "Facility" &&
  //             agreementType != "CANCEL") {
  //           return;
  //         }
  //         final displayName = agreementType == "CANCEL"
  //             ? "$productName(cancel)"
  //             : agreementType == "LOST"
  //             ? "$productName(Lost)"
  //             : productName;
  //
  //         final qty = (product["QUANTITY"] ?? 0).toDouble();
  //         if (agreementType == "CANCEL" && qty <= 0) return;
  //
  //         productsList.add({
  //           'productName': displayName,
  //           'category': product["CATEGORY"] ?? "",
  //           'price': agreementType == "LOST"
  //               ? (plan == "Deposit"
  //               ? 0.0
  //               : (product["PRICE"] ?? 0).toDouble())
  //               : (plan == "Facility"
  //               ? 0.0
  //               : (product["PRICE"] ?? 0).toDouble()),
  //           'qty': qty,
  //           'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //           'plan': plan,
  //           'productId': product["PRODUCT_ID"] ?? "",
  //           'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //           'imageUrl': product["IMAGE_URL"] ?? "",
  //         });
  //       }
  //     });
  //
  //     // ================= COUPON HANDLING =================
  //     double totalCouponAmount = 0;
  //     List<Map<String, dynamic>> couponDetails = [];
  //
  //     if (data["COUPON_DETAILS"] != null && data["COUPON_DETAILS"] is List) {
  //       final List<dynamic> couponList =
  //       List<dynamic>.from(data["COUPON_DETAILS"]);
  //
  //       for (var entry in couponList) {
  //         if (entry is! Map) continue;
  //
  //         final coupon = Map<String, dynamic>.from(entry);
  //
  //         final String couponName =
  //         (coupon["coupon_name"] ?? "").toString().trim();
  //
  //         final int redeemedCount = (coupon["redeemed_count"] ?? 0) as int;
  //
  //         final double leafPrice = (coupon["leaf_price"] ?? 0).toDouble();
  //
  //         final double totalAmount = (coupon["total_amount"] ?? 0).toDouble();
  //
  //         if (redeemedCount <= 0) continue;
  //
  //         totalCouponAmount += totalAmount;
  //
  //         couponDetails.add({
  //           "couponName": couponName,
  //           "quantity": redeemedCount.toDouble(),
  //           "unitPrice": leafPrice,
  //           "amount": totalAmount,
  //         });
  //       }
  //     }
  //
  //     // ================= ATTACH COUPON TO WATER =================
  //     for (var product in productsList) {
  //       if (product['productName'] == "Water") {
  //         product['couponAmount'] = totalCouponAmount;
  //         product['couponDetails'] = couponDetails;
  //         product['cashAmount'] = (data["CASH"] ?? 0).toDouble();
  //         product['cardAmount'] = (data["CARD"] ?? 0).toDouble();
  //       }
  //     }
  //
  //     // ================= ADD CUSTOMER =================
  //     customersByCashReceivedList.add({
  //       'customer name': data["CUSTOMER_NAME"] ?? "",
  //       'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //       'customer id': data["CUSTOMER_ID"] ?? "",
  //       'route': data["ROUTE_NUMBER"] ?? "",
  //       'by cash': (data["CASH"] ?? 0).toDouble(),
  //       'by card': (data["CARD"] ?? 0).toDouble(),
  //       'by coupon': 0.0,
  //       // 'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //       'totalAmount': agreementType == "CANCEL"
  //           ? 0.0
  //           : (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
  //       'time': data["ADDED_BY_DATE"] != null
  //           ? data["ADDED_BY_DATE"].toDate()
  //           : DateTime.now(),
  //       'products': productsList,
  //     });
  //   }
  //
  //   notifyListeners();
  // }
  /// backend function fetchCustomersByCashReceivedForBM
  //  Future<void> fetchCustomersByCashReceivedForBM(
  //       DateTime firstDate, DateTime endDate, String regionId) async {
  //     final session = FirestoreLogger.I.startSession(
  //       functionName: 'fetchCustomersByCashReceivedForBM',
  //     );
  //     print(
  //         "🔥 [FM Telemetry] fetchCustomersByCashReceivedForBM started (regionId=$regionId)");
  //     try {
  //       customersByCashReceivedList.clear();
  //       notifyListeners();
  //
  //       // Format dates to YYYY-MM-DD
  //       final startDateStr =
  //           "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
  //       final endDateStr =
  //           "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //       // TODO: Replace with your actual backend URL base
  //       final url = Uri.parse(
  //           "$backendUrl/api/finance-manager/region-wise-customers-by-cash-received?startDate=$startDateStr&endDate=$endDateStr&regionId=$regionId");
  //
  //       print(
  //           "Fetching region-wise customers by cash received from Node API: $url");
  //       final response = await http.get(url);
  //
  //       if (response.statusCode == 200) {
  //         final jsonResponse = jsonDecode(response.body);
  //         if (jsonResponse['success'] == true) {
  //           final List<dynamic> listData = jsonResponse['data'] ?? [];
  //           customersByCashReceivedList = List<Map<String, dynamic>>.from(
  //               listData.map((item) => Map<String, dynamic>.from(item)));
  //           print(
  //               "✅ [FM Telemetry] fetchCustomersByCashReceivedForBM completed: ${customersByCashReceivedList.length} items");
  //         } else {
  //           throw Exception(jsonResponse['message'] ??
  //               'Failed to load region customers by cash received report');
  //         }
  //       } else {
  //         throw Exception('Server returned status code: ${response.statusCode}');
  //       }
  //
  //       notifyListeners();
  //     } catch (e, stackTrace) {
  //       session.trackError(e.toString(), stackTrace);
  //       print(
  //           "❌ [FM Telemetry] Exception while fetching region-wise customers by cash received report: $e");
  //       print(stackTrace);
  //     } finally {
  //       session.end();
  //     }
  //   }
  /// bigquery function fetchCustomersByCashReceivedForBM
  Future<void> fetchCustomersByCashReceivedForBM(
      DateTime firstDate, DateTime endDate, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomersByCashReceivedForBM',
    );
    print(
        "🔥 [FM Telemetry] fetchCustomersByCashReceivedForBM started (regionId=$regionId)");
    try {
      // Format dates to YYYY-MM-DD
      final startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      // TODO: Replace with your actual backend URL base
      final url = Uri.parse(
          "$backendUrl/api/finance-manager/region-wise-customers-by-cash-received-bigquery?startDate=$startDateStr&endDate=$endDateStr&regionId=$regionId");

      print(
          "Fetching region-wise customers by cash received from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final List<dynamic> listData = jsonResponse['data'] ?? [];
          customersByCashReceivedList = listData.map((item) {
            final m = item as Map<String, dynamic>;
            if (m['customer code'] == null || m['customer code'] == '') {
              m['customer code'] = m['CUSTOMER_CODE'] ?? '';
            }
            return m;
          }).toList();
          await _enrichCustomerCodes(customersByCashReceivedList);
          print(
              "✅ [FM Telemetry] fetchCustomersByCashReceivedForBM completed: ${customersByCashReceivedList.length} items");
        } else {
          throw Exception(jsonResponse['message'] ??
              'Failed to load region customers by cash received report');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print(
          "❌ [FM Telemetry] Exception while fetching region-wise customers by cash received report: $e");
      print(stackTrace);
    } finally {
      session.end();
    }
  }

  Future<void> fetchCustomersByCashReceivedForBMCash(
    DateTime firstDate,
    DateTime endDate,
    String cashierID,
  ) async {
    customersByCashReceivedList.clear();
    final startOfDay =
        "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";

    final endOfDay =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    try {
      final billsSnapshot = await db
          .collection('BILLS')
          .where("SETTLED_BY", isEqualTo: cashierID)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .get();
      final serviceSnapshot = await db
          .collection('SERVICE_AGREEMENTS')
          .where("SETTLED_BY", isEqualTo: cashierID)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .get();

      customersByCashReceivedList.clear();

      for (var doc in billsSnapshot.docs) {
        final data = doc.data();
        final grandTotal = (data["GRAND_TOTAL"] ?? 0).toDouble();
        final paymentTypeList = data["PAYMENT_TYPE"] as List<dynamic>? ?? [];
        final isCouponOnlySale = grandTotal == 0;

        final List<dynamic> agreements = data["AGREEMENTS"] != null
            ? List<dynamic>.from(data["AGREEMENTS"])
            : [];
        bool isCancelled = agreements.contains("CANCELLED");
        bool isLost = agreements.contains("LOST");

        final agreementType = data["AGREEMENT_TYPE"] ?? "";

        if (isCouponOnlySale ||
            agreementType == "CANCEL" ||
            (isCancelled && isLost)) {
          continue;
        }
        final Map<String, dynamic> productsMap =
            (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                ? Map<String, dynamic>.from(data["PRODUCTS"])
                : {};

        List<Map<String, dynamic>> productsList = [];

        if (data.containsKey("FOC_BOTTLES")) {
          final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();

          if (foc > 0) {
            productsList.add({
              'productName': "FOC Bottle",
              'category': "FOC Bottle",
              'price': 0.0,
              'qty': foc,
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        }

        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null &&
                  (fg["DEPOSIT_PRICE"] as num).toDouble() > 0)
              ? (fg["DEPOSIT_PRICE"] as num).toDouble()
              : 20.0;

          final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
          final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
          final facilityCount = (fg["FACILITY"] ?? 0).toInt();
          final mainQty = totalQty - depositCount;
          double price = 0.0;

          // ---------------- AGREEMENT TYPES ----------------
          if (agreementType == "LOST") {
            if (depositCount > 0) {
              productsList.add({
                'productName': "Five Gallon Deposit(Lost)",
                'category': "Five Gallon Deposit(Lost)",
                'price': 0.0,
                'qty': depositCount.toDouble(),
                'agreementType': agreementType,
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          } else if (agreementType == "NEW" || agreementType == "EXTRA") {
            if (depositCount > 0) {
              productsList.add({
                'productName': "Five Gallon Deposit",
                'category': "Five Gallon Deposit",
                'price': docDepositPrice,
                'qty': depositCount.toDouble(),
                'agreementType': agreementType,
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          } else if (agreementType == "RETURN") {
            print("rfgf");
            if (depositCount > 0) {
              productsList.add({
                'productName': "Five Gallon Deposit",
                'category': "Five Gallon Deposit",
                'price': -docDepositPrice,
                'qty': depositCount.toDouble(),
                'agreementType': agreementType,
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          } else {
            if (depositCount > 0) {
              productsList.add({
                'productName': "Five Gallon Deposit",
                'category': "Five Gallon Deposit",
                'price': docDepositPrice,
                'qty': depositCount.toDouble(),
                'agreementType': agreementType,
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          }

          // ---------------- MAIN WATER PRODUCT ----------------
          if (mainQty > 0 && agreementType == "LOST") {
            final name =
                agreementType == "LOST" ? "Five Gallon Bottle(Lost)" : "Water";

            productsList.add({
              'productName': name,
              'category': name,
              'price': price,
              'qty': totalQty.toDouble(),
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }

          // ---------------- EXTRA WATER PRODUCT ----------------
          final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();

          if (filled > 0) {
            final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();

            productsList.add({
              'productName': "Water",
              'category': "Water",
              'price': price,
              'qty': filled,
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        } else {
          final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();

          if (filled > 0) {
            final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();

            productsList.add({
              'productName': "Water",
              'category': "Water",
              'price': price,
              'qty': filled,
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        }

        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            final plan = product["PLAN"] ?? "";

            productsList.add({
              'productName': product["NAME"] ?? "",
              'category': product["CATEGORY"] ?? "",
              'price': data["AGREEMENT_TYPE"] == "LOST"
                  ? ((product["PLAN"] == "Deposit"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble()))
                  : (product["PLAN"] == "Facility"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble()),
              'qty': (product["QUANTITY"] ?? 0).toDouble(),
              'agreementType': product["AGREEMENT_TYPE"] ?? "",
              'plan': plan,
              'productId': product["PRODUCT_ID"] ?? "",
              'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
              'imageUrl': product["IMAGE_URL"] ?? "",
            });
          }
        });

        if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
          final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);

          couponMap.forEach((key, value) {
            if (value is Map) {
              final coupon = Map<String, dynamic>.from(value);

              productsList.add({
                'productName': coupon["NAME"] ?? key,
                'category': "Coupon",
                'price': (coupon["PRICE"] ?? 0).toDouble(),
                'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
                'agreementType': "",
                'plan': "",
                'productId': coupon["COUPON_ID"] ?? "",
                'returnProductId': "",
                'imageUrl': coupon["IMAGE_URL"] ?? "",
              });
            }
          });
        }

        customersByCashReceivedList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'customer code': data["CUSTOMER_CODE"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': data["ADDED_BY_DATE"] ?? '',
          'products': productsList,
        });
      }

      // cancelled with lost and cancel
      for (var doc in serviceSnapshot.docs) {
        final data = doc.data();

        final List<dynamic> agreements = data["AGREEMENTS"] != null
            ? List<dynamic>.from(data["AGREEMENTS"])
            : [];

        bool isCancelled = agreements.contains("CANCELLED");
        bool isLost = agreements.contains("LOST");

        final agreementType = data["AGREEMENT_TYPE"] ?? "";

        /// ---- VALID AGREEMENT FILTER ----
        bool isValidService = agreementType == "CANCEL" ||
            (agreementType == "LOST" && isCancelled && isLost);

        if (!isValidService) continue;

        List<Map<String, dynamic>> productsList = [];

        // ---------------- FOC ----------------
        if (data.containsKey("FOC_BOTTLES")) {
          final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();

          if (foc > 0) {
            productsList.add({
              'productName': "FOC Bottle",
              'category': "FOC Bottle",
              'price': 0.0,
              'qty': foc,
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        }

        // ---------------- FIVE GALLON ----------------
        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null &&
                  (fg["DEPOSIT_PRICE"] as num).toDouble() > 0)
              ? (fg["DEPOSIT_PRICE"] as num).toDouble()
              : 20.0;

          final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
          final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
          final facilityCount = (fg["FACILITY"] ?? 0).toInt();
          final mainQty = totalQty - depositCount;

          // LOST CASE
          if (agreementType == "LOST") {
            if (depositCount > 0) {
              productsList.add({
                'productName': "Five Gallon Deposit(Lost)",
                'category': "Five Gallon Deposit(Lost)",
                'price': 0.0,
                'qty': depositCount.toDouble(),
                'agreementType': agreementType,
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }

            if (mainQty > 0) {
              productsList.add({
                'productName': "Five Gallon Bottle(Lost)",
                'category': "Five Gallon Bottle(Lost)",
                'price': 0.0,
                'qty': totalQty.toDouble(),
                'agreementType': agreementType,
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          }

          // CANCEL CASE
          if (agreementType == "CANCEL") {
            if (depositCount > 0) {
              productsList.add({
                'productName': "Five Gallon Deposit(cancel)",
                'category': "Five Gallon Deposit(cancel)",
                'price': -docDepositPrice,
                'qty': depositCount.toDouble(),
                'agreementType': agreementType,
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }

            if (facilityCount > 0) {
              productsList.add({
                'productName': "Five Gallon(cancel)",
                'category': "Five Gallon(cancel)",
                'price': agreementType == "CANCEL" ? 0.0 : docDepositPrice,
                'qty': facilityCount.toDouble(),
                'agreementType': agreementType,
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }

            final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
            final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();

            if (filled > 0) {
              productsList.add({
                'productName': "Water",
                'category': "Water",
                'price': price,
                'qty': filled,
                'agreementType': agreementType,
                'plan': "",
                'productId': "",
                'returnProductId': "",
                'imageUrl': "",
              });
            }
          }
        }

        // ---------------- OTHER PRODUCTS ----------------
        final productsMap =
            (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
                ? Map<String, dynamic>.from(data["PRODUCTS"])
                : {};

        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            final plan = product["PLAN"] ?? "";

            productsList.add({
              'productName': product["NAME"] ?? "",
              'category': product["CATEGORY"] ?? "",
              'price': agreementType == "LOST"
                  ? (plan == "Deposit"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble())
                  : (plan == "Facility"
                      ? 0.0
                      : (product["PRICE"] ?? 0).toDouble()),
              'qty': (product["QUANTITY"] ?? 0).toDouble(),
              'agreementType': product["AGREEMENT_TYPE"] ?? "",
              'plan': plan,
              'productId': product["PRODUCT_ID"] ?? "",
              'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
              'imageUrl': product["IMAGE_URL"] ?? "",
            });
          }
        });

        customersByCashReceivedList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'customer code': data["CUSTOMER_CODE"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': data["ADDED_BY_DATE"] ?? '',
          'products': productsList,
        });
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching BM Cash Customers: $e");
    }
  }

  Future<void> fetchCustomersByCashReceivedForHCStaff(
      DateTime firstDate, DateTime endDate, String staffId) async {
    print("clikedddddddddddddd" + staffId);
    customersByCashReceivedList.clear();
    final billsSnapshot = await db
        .collection('BILLS')
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .get();

    customersByCashReceivedList.clear();

    for (var doc in billsSnapshot.docs) {
      final data = doc.data();
      final agreementType = data["AGREEMENT_TYPE"] ?? "";

      List<Map<String, dynamic>> productsList = [];

      if (data.containsKey("FOC_BOTTLES")) {
        final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
        if (foc > 0) {
          productsList.add({
            'productName': "FOC Bottle",
            'category': "FOC Bottle",
            'price': 0.0,
            'qty': foc,
            'agreementType': agreementType,
            'plan': "",
            'productId': "",
            'returnProductId': "",
            'imageUrl': "",
          });
        }
      }

      if (data.containsKey("M_FOC_BOTTLES")) {
        final mfoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
        if (mfoc > 0) {
          productsList.add({
            'productName': "M-FOC Bottle",
            'category': "M-FOC Bottle",
            'price': 0.0,
            'qty': mfoc,
            'agreementType': agreementType,
            'plan': "",
            'productId': "",
            'returnProductId': "",
            'imageUrl': "",
          });
        }
      }

      customersByCashReceivedList.add({
        'customer name': data["CUSTOMER_NAME"] ?? "",
        'customer phone': data["CUSTOMER_PHONE"] ?? "",
        'customer id': data["CUSTOMER_ID"] ?? "",
        'customer code': data["CUSTOMER_CODE"] ?? "",
        'by cash': data["CASH"] ?? 0,
        'by card': data["CARD"] ?? 0,
        'totalAmount': data["GRAND_TOTAL"] ?? 0,
        'time': data["ADDED_BY_DATE"].toDate(),
        'products': productsList,
      });
    }
    notifyListeners();
  }

  List<Map<String, dynamic>> customersByPaymentTypeList = [];

  /// normal function fetchCustomersByPaymentType
//   Future<void> fetchCustomersByPaymentType(DateTime firstDate, DateTime endDate,String fromWhere) async {
//
//     customersByPaymentTypeList.clear();
//     final startOfDay =
//         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
//
//     final endOfDay =
//         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
//
//     QuerySnapshot<Map<String, dynamic>>?  billsSnapshot;
//     switch (fromWhere) {
//       case "CASH":
//         billsSnapshot = await db
//             .collection('BILLS')
//             .where("CASH", isGreaterThan: 0)
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
//             .get();
//         break;
//
//       case "CARD":
//         billsSnapshot = await db
//             .collection('BILLS')
//             .where("CARD", isGreaterThan: 0)
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
//             .get();
//         break;
//
//       case "CREDIT":
//         billsSnapshot = await db
//             .collection('BILLS')
//             .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
//             .get();
//         break;
//
//       case "LOST":
//         billsSnapshot = await db
//             .collection("SERVICE_AGREEMENTS")
//             .where("AGREEMENT_TYPE", isEqualTo: "LOST")
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
//             .get();
//
//         break;
//
//       default:
//         break;
//     }
//     final serviceSnapshot = await db
//         .collection('SERVICE_AGREEMENTS')
//         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay).
//     get();
//
//     customersByPaymentTypeList.clear();
//
//     if (billsSnapshot == null) return;
//
//
//     for (var doc in billsSnapshot.docs) {
//       print('${doc.id} Document ID');
//
//       final data = doc.data();
//       final agreementType = data["AGREEMENT_TYPE"] ?? "";
//
//       final List<dynamic> agreements = data["AGREEMENTS"] != null
//           ? List<dynamic>.from(data["AGREEMENTS"])
//           : [];
//       bool isCancelled = agreements.contains("CANCELLED");
//       bool isLost = agreements.contains("LOST");
//
//       if (agreementType == "CANCEL" || (isCancelled && isLost)) {
//         continue;
//       }
//       double totalAmount = 0;
//
//       if (fromWhere == "LOST") {
//         totalAmount = (data["TOTAL_PRICE"] ?? 0).toDouble();
//       } else if (fromWhere == "CREDIT") {
//         totalAmount = (data["GRAND_TOTAL"] ?? 0).toDouble();
//       } else {
//         totalAmount = (data[fromWhere] ?? 0).toDouble();
//       }
//
//       List<Map<String, dynamic>> productsList = [];
//       if (data.containsKey("FOC_BOTTLES")) {
//         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//
//         if (foc > 0) {
//           productsList.add({
//             'productName': "FOC Bottle",
//             'category': "FOC Bottle",
//             'price': 0.0,
//             'qty': foc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
// // ---------------- M_FOC BOTTLES (Added) ----------------
//       if (data.containsKey("M_FOC_BOTTLES")) {
//         final mFoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
//         if (mFoc > 0) {
//           productsList.add({
//             'productName': "M FOC Bottle",
//             'category': "FOC Bottle", // Grouping under same category
//             'price': 0.0,
//             'qty': mFoc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//         final facilityCount = (fg["FACILITY"] ?? 0).toInt();
//         final mainQty = totalQty - depositCount;
//         double price = 0.0;
//
//         // ---------------- AGREEMENT TYPES ----------------
//         if (agreementType == "LOST") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit(Lost)",
//               'price': 0.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else if (agreementType == "NEW" || agreementType == "EXTRA") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit",
//               'category': "Five Gallon Deposit",
//               'price': 20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else if (agreementType == "RETURN") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit",
//               'price': -20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit",
//               'category': "Five Gallon Deposit",
//               'price': 20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // ---------------- MAIN WATER PRODUCT ----------------
//         if (mainQty > 0 && agreementType == "LOST") {
//           final name =
//           agreementType == "LOST" ? "Five Gallon Bottle(Lost)" : "Water";
//
//           productsList.add({
//             'productName': name,
//             'category': name,
//             'price': price,
//             'qty': totalQty.toDouble(),
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//
//         // ---------------- EXTRA WATER PRODUCT ----------------
//         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//
//         if (filled > 0) {
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           productsList.add({
//             'productName': "Water",
//             'category': "Water",
//             'price': price,
//             'qty': filled,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       } else {
//         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//
//         if (filled > 0) {
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           productsList.add({
//             'productName': "Water",
//             'category': "Water",
//             'price': price,
//             'qty': filled,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//
//       if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
//         final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
//
//         couponMap.forEach((key, value) {
//           if (value is Map) {
//             final coupon = Map<String, dynamic>.from(value);
//
//             productsList.add({
//               'productName': coupon["NAME"] ?? key,
//               'category': "Coupon",
//               'price': (coupon["PRICE"] ?? 0).toDouble(),
//               'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': "",
//               'plan': "",
//               'productId': coupon["COUPON_ID"] ?? "",
//               'returnProductId': "",
//               'imageUrl': coupon["IMAGE_URL"] ?? "",
//             });
//           }
//         });
//       }
//
//       if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
//         final Map<String, dynamic> productsMap =
//         Map<String, dynamic>.from(data["PRODUCTS"]);
//
//         productsMap.forEach((key, value) {
//           if (value is Map) {
//             final product = Map<String, dynamic>.from(value);
//             final plan = product["PLAN"] ?? "";
//             final category = product["CATEGORY"] ?? "";
//             final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//             ///  SKIP CONDITIONS
//             if ((category == "Accessories" && plan == "Facility") &&
//                 (agreementType == "NEW" || agreementType == "EXTRA")) {
//               return;
//             }
//             final String productStatus =
//             (product["PRODUCT_STATUS"] ?? '').toString();
//             if (productStatus == 'COUPON_PRODUCT') return;
//             // 🔹 Use different parsing rules for LOST (SERVICE_AGREEMENTS)
//             if (fromWhere == "LOST") {
//               final int focCount = (product["FOC"] ?? 0) as int;
//               final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
//               if (normalQty > 0) {
//                 productsList.add({
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'productName': product["NAME"] ?? "",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': data["AGREEMENT_TYPE"] == "LOST"
//                       ? ((product["PLAN"] == "Deposit"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()))
//                       : (product["PLAN"] == "Facility"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()),
//                   'originalPrice': (product["ORIGINAL_PRICE"] ?? 0).toDouble(),
//                   'qty': normalQty,
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'billId': product["BILL_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//               if (focCount > 0) {
//                 productsList.add({
//                   'productName': "${product["NAME"] ?? ""}(FOC)",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': 0.0,
//                   'qty': focCount.toDouble(),
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//             } else {
//               final int focCount = (product["FOC"] ?? 0) as int;
//               final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
//               if (normalQty > 0) {
//                 productsList.add({
//                   'productName': product["NAME"] ?? "",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': data["AGREEMENT_TYPE"] == "LOST"
//                       ? ((product["PLAN"] == "Deposit"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()))
//                       : (product["PLAN"] == "Facility"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()),
//                   'qty': normalQty,
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//
//               if (focCount > 0) {
//                 productsList.add({
//                   'productName': "${product["NAME"] ?? ""}(FOC)",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': 0.0,
//                   'qty': focCount.toDouble(),
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//             }
//           }
//         });
//       }
//
//       customersByPaymentTypeList.add({
//         'customer name': data["CUSTOMER_NAME"] ?? "",
//         'route': data["ROUTE_NUMBER"] ?? "",
//         'customer phone': data["CUSTOMER_PHONE"] ?? "",
//         'customer id': data["CUSTOMER_ID"] ?? "",
//         'totalAmount': totalAmount,
//         // 'time': data["ADDED_BY_DATE"] != null
//         //     ? data["ADDED_BY_DATE"].toDate()
//         //     : DateTime.now(),
//         'products': productsList,
//         'time': data["ADDED_BY_DATE"] != null
//             ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//             : DateTime.now(),
//       });
//     }
//     // cancelled with lost and cancel
//     for (var doc in serviceSnapshot.docs) {
//       final data = doc.data();
//
//       final List<dynamic> agreements = data["AGREEMENTS"] != null
//           ? List<dynamic>.from(data["AGREEMENTS"])
//           : [];
//
//       bool isCancelled = agreements.contains("CANCELLED");
//       bool isLost = agreements.contains("LOST");
//
//       final agreementType = data["AGREEMENT_TYPE"] ?? "";
//       if (agreementType == "LOST" &&
//           data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
//         List<Map<String, dynamic>> productsList = [];
//
//         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//           final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//
//           if (totalQty > 0) {
//             productsList.add({
//               'productName': "Five Gallon Bottle(Lost)",
//               'category': "Five Gallon Bottle(Lost)",
//               'price': 0.0,
//               'qty': totalQty.toDouble(),
//               'agreementType': "LOST",
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         final productsMap =
//         (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//             ? Map<String, dynamic>.from(data["PRODUCTS"])
//             : {};
//
//         productsMap.forEach((key, value) {
//           if (value is Map) {
//             final product = Map<String, dynamic>.from(value);
//             final productName = product["NAME"] ?? "";
//             final category = product["CATEGORY"] ?? "";
//             final plan = product["PLAN"] ?? "";
//             final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//             ///  SKIP CONDITIONS
//             if ((category == "Accessories" && plan == "Facility") &&
//                 (agreementType == "NEW" || agreementType == "EXTRA")) {
//               return;
//             }
//             final String productStatus =
//             (product["PRODUCT_STATUS"] ?? '').toString();
//             if (productStatus == 'COUPON_PRODUCT') return;
//             productsList.add({
//               'productName': "$productName(Lost)",
//               'category': product["CATEGORY"] ?? "",
//               'price': (product["PRICE"] ?? 0).toDouble(),
//               'qty': (product["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': "LOST",
//               'plan': product["PLAN"] ?? "",
//               'productId': product["PRODUCT_ID"] ?? "",
//               'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//               'imageUrl': product["IMAGE_URL"] ?? "",
//             });
//           }
//         });
//
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//           'by card': 0.0,
//           'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//               : DateTime.now(),
//           'products': productsList,
//         });
//
//         continue;
//       }
//
//       /// ---- VALID AGREEMENT FILTER ----
//       bool isValidService = agreementType == "CANCEL" ||
//           (agreementType == "LOST" && isCancelled && isLost);
//
//       if (!isValidService) continue;
//
//       List<Map<String, dynamic>> productsList = [];
//
//       // ---------------- FOC ----------------
//       if (data.containsKey("FOC_BOTTLES")) {
//         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//
//         if (foc > 0) {
//           productsList.add({
//             'productName': "FOC Bottle",
//             'category': "FOC Bottle",
//             'price': 0.0,
//             'qty': foc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//
//       // ---------------- FIVE GALLON ----------------
//       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//         final facilityCount = (fg["FACILITY"] ?? 0).toInt();
//         final mainQty = totalQty - depositCount;
//
//         // LOST CASE
//         if (agreementType == "LOST") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit(Lost)",
//               'price': 0.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           if (mainQty > 0) {
//             productsList.add({
//               'productName': "Five Gallon Bottle(Lost)",
//               'category': "Five Gallon Bottle(Lost)",
//               'price': 0.0,
//               'qty': totalQty.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // CANCEL CASE
//         if (agreementType == "CANCEL" && fromWhere != "LOST") {
//           print("wsdffffffffffffff");
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(cancel)",
//               'category': "Five Gallon Deposit(cancel)",
//               'price': -20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           if (facilityCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon(cancel)",
//               'category': "Five Gallon(cancel)",
//               'price': agreementType == "CANCEL" ? 0.0 : 20,
//               'qty': facilityCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           if (filled > 0) {
//             productsList.add({
//               'productName': "Water",
//               'category': "Water",
//               'price': price,
//               'qty': filled,
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//       }
//
//       // ---------------- OTHER PRODUCTS ----------------
//       final productsMap = (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//           ? Map<String, dynamic>.from(data["PRODUCTS"])
//           : {};
//
//       productsMap.forEach((key, value) {
//         if (value is Map) {
//           final product = Map<String, dynamic>.from(value);
//           final plan = product["PLAN"] ?? "";
//           final category = product["CATEGORY"] ?? "";
//           final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//           ///  SKIP CONDITIONS
//           if ((category == "Accessories" && plan == "Facility") &&
//               (agreementType == "NEW" || agreementType == "EXTRA")) {
//             return;
//           }
//           final String productStatus =
//           (product["PRODUCT_STATUS"] ?? '').toString();
//           if (productStatus == 'COUPON_PRODUCT') return;
//           productsList.add({
//             'productName': product["NAME"] ?? "",
//             'category': product["CATEGORY"] ?? "",
//             'price': agreementType == "LOST"
//                 ? (plan == "Deposit" ? 0.0 : (product["PRICE"] ?? 0).toDouble())
//                 : (plan == "Facility"
//                 ? 0.0
//                 : (product["PRICE"] ?? 0).toDouble()),
//             'qty': (product["QUANTITY"] ?? 0).toDouble(),
//             'agreementType': product["AGREEMENT_TYPE"] ?? "",
//             'plan': plan,
//             'productId': product["PRODUCT_ID"] ?? "",
//             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//             'imageUrl': product["IMAGE_URL"] ?? "",
//           });
//         }
//       });
//
//       if (agreementType == "CANCEL" && fromWhere != "LOST") {
//         print("eeeeeeeeeeeeeee");
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["CASH"] ?? 0).toDouble(),
//           'by card': (data["CARD"] ?? 0).toDouble(),
//           'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//               : DateTime.now(),
//           'products': productsList,
//         });
//       } else if (agreementType == "LOST") {
//         print("fffffffffffffffff");
//
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["CASH"] ?? 0).toDouble(),
//           'by card': (data["CARD"] ?? 0).toDouble(),
//           'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//               : DateTime.now(),
//           'products': productsList,
//         });
//       } else {
//         print("rggggggggggggggggg");
//
//         continue;
//       }
//     }
//
//     notifyListeners();
//   }
  /// backend function fetchCustomersByPaymentType

  // Future<void> fetchCustomersByPaymentType(
  //     DateTime firstDate, DateTime endDate, String fromWhere) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchCustomersByPaymentType',
  //   );
  //   print(
  //       "🔥 [FM Telemetry] fetchCustomersByPaymentType started (paymentType=$fromWhere)");
  //   try {
  //     customersByPaymentTypeList.clear();
  //     notifyListeners();
  //
  //     // Format dates to YYYY-MM-DD
  //     final startDateStr =
  //         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
  //     final endDateStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     // TODO: Replace with your actual backend URL base
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/customers-by-payment-type?startDate=$startDateStr&endDate=$endDateStr&fromWhere=$fromWhere");
  //
  //     print("Fetching customers by payment type from Node API: $url");
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final jsonResponse = jsonDecode(response.body);
  //       if (jsonResponse['success'] == true) {
  //         final List<dynamic> listData = jsonResponse['data'] ?? [];
  //         customersByPaymentTypeList = List<Map<String, dynamic>>.from(
  //             listData.map((item) => Map<String, dynamic>.from(item)));
  //         print(
  //             "✅ [FM Telemetry] fetchCustomersByPaymentType completed: ${customersByPaymentTypeList.length} items");
  //       } else {
  //         throw Exception(jsonResponse['message'] ??
  //             'Failed to load customers by payment type report');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     notifyListeners();
  //   } catch (e, stackTrace) {
  //     session.trackError(e.toString(), stackTrace);
  //     print(
  //         "❌ [FM Telemetry] Exception while fetching customers by payment type report: $e");
  //     print(stackTrace);
  //   } finally {
  //     session.end();
  //   }
  // }
  /// bigquery function fetchCustomersByPaymentType

  Future<void> fetchCustomersByPaymentType(
      DateTime firstDate, DateTime endDate, String fromWhere) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomersByPaymentType',
    );
    print(
        "🔥 [FM Telemetry] fetchCustomersByPaymentType started (paymentType=$fromWhere)");
    try {
      customersByPaymentTypeList.clear();
      // Do not notifyListeners() here to avoid premature dashboard rebuilding while dialog mounts

      // Format dates to YYYY-MM-DD
      final startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      // TODO: Replace with your actual backend URL base
      final url = Uri.parse(
          "$backendUrl/api/finance-manager/customers-by-payment-type-bigquery?startDate=$startDateStr&endDate=$endDateStr&fromWhere=$fromWhere");

      print("Fetching customers by payment type from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final List<dynamic> listData = jsonResponse['data'] ?? [];
          final List<Map<String, dynamic>> processed = [];
          for (var i = 0; i < listData.length; i++) {
            final raw = listData[i];
            final m = raw is Map<String, dynamic>
                ? raw
                : Map<String, dynamic>.from(raw as Map);
            m['customer code'] =
                m['customer code'] ?? m['CUSTOMER_CODE'] ?? '';
            m['REFERENCE_CODE'] = (m['REFERENCE_CODE'] ??
                    m['reference_code'] ??
                    m['referenceCode'] ??
                    m['PAYMENT_REFERENCE'] ??
                    m['REFERENCE_NO'] ??
                    m['REF_CODE'] ??
                    '')
                .toString()
                .trim();
            m['paymentStatus'] = (m['paymentStatus'] ??
                    m['PAYMENT_LINK_STATUS'] ??
                    m['BANK_TRANSFER_STATUS'] ??
                    m['PAYMENT_STATUS'] ??
                    m['status'] ??
                    '')
                .toString()
                .trim();
            m['PAYMENT_LINK_STATUS'] =
                (m['PAYMENT_LINK_STATUS'] ?? m['paymentLinkStatus'] ?? '')
                    .toString()
                    .trim();
            m['BANK_TRANSFER_STATUS'] =
                (m['BANK_TRANSFER_STATUS'] ?? m['bankTransferStatus'] ?? '')
                    .toString()
                    .trim();
            m['paymentMethod'] = (m['paymentMethod'] ??
                    m['payment_method'] ??
                    (m['BANK_TYPE'] is Map ? m['BANK_TYPE']['TYPE'] : null) ??
                    (m['CARD_TYPE'] is Map ? m['CARD_TYPE']['TYPE'] : null) ??
                    '')
                .toString()
                .trim();
            processed.add(m);
          }
          customersByPaymentTypeList = processed;
          await _enrichCustomerCodes(customersByPaymentTypeList);
          print(
              "✅ [FM Telemetry] fetchCustomersByPaymentType completed: ${customersByPaymentTypeList.length} items");
        } else {
          throw Exception(jsonResponse['message'] ??
              'Failed to load customers by payment type report');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print(
          "❌ [FM Telemetry] Exception while fetching customers by payment type report: $e");
      print(stackTrace);
    } finally {
      session.end();
    }
  }

  Future<void> fetchCustomersByPaymentTypeStaff(DateTime firstDate,
      DateTime endDate, String fromWhere, String staffId) async {
    print("clikedddddddddddddd" + staffId);
    customersByPaymentTypeList.clear();

    QuerySnapshot<Map<String, dynamic>>? billsSnapshot;
    switch (fromWhere) {
      case "CASH":
        billsSnapshot = await db
            .collection('BILLS')
            .where("CASH", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .get();
        break;
      case "CARD":
        billsSnapshot = await db
            .collection('BILLS')
            .where("CARD", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .get();
        break;
      case "CREDIT":
        // billsSnapshot = await db.collection('BILLS')
        //     .where("ADDED_BY_ID", isEqualTo: staffId)
        //     .where("CREDIT", isGreaterThan: 0)
        //     .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
        //     .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        //     .get();

        billsSnapshot = await db
            .collection('BILLS')
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .get();
        break;
      case "LOST":
        billsSnapshot = await db
            .collection("SERVICE_AGREEMENTS")
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
            .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
        break;
      default:
        break;
    }
    customersByPaymentTypeList.clear();
    if (billsSnapshot != null) {
      for (var doc in billsSnapshot.docs) {
        final data = doc.data();
        double totalAmount = 0;
        // if(fromWhere=="LOST" || fromWhere=="CREDIT"){
        //   totalAmount=data["GRAND_TOTAL"]??0;
        // }else{
        //   totalAmount=data[fromWhere]??0;
        // }
        if (fromWhere == "LOST") {
          totalAmount = data["TOTAL_PRICE"] ?? 0;
        } else if (fromWhere == "CREDIT") {
          totalAmount = data["GRAND_TOTAL"] ?? 0;
        } else {
          totalAmount = data[fromWhere] ?? 0;
        }
        // if(fromWhere=="LOST"){
        //   totalAmount=data["GRAND_TOTAL"]??0;
        // }else{
        //   totalAmount=data[fromWhere]??0;
        // }
        customersByPaymentTypeList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'customer code': data["CUSTOMER_CODE"] ?? "",
          'totalAmount': totalAmount,
          'time': data["ADDED_BY_DATE"].toDate(),
        });
      }
    }
    notifyListeners();
  }

  /// backend function fetchCustomersByPaymentTypeForBM
//   Future<void> fetchCustomersByPaymentTypeForBM(DateTime firstDate, DateTime endDate,String fromWhere,String regionId) async {
//
//     customersByPaymentTypeList.clear();
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     // String? regionId = prefs.getString('regionId');
//
//     final startOfDay =
//         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
//
//     final endOfDay =
//         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
//
//     QuerySnapshot<Map<String, dynamic>>?  billsSnapshot;
//     switch (fromWhere) {
//       case "CASH":
//         billsSnapshot = await db
//             .collection('BILLS')
//             .where("REGION_ID", isEqualTo: regionId)
//             .where("CASH", isGreaterThan: 0)
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
//             .get();
//         break;
//
//       case "CARD":
//         billsSnapshot = await db
//             .collection('BILLS')
//             .where("REGION_ID", isEqualTo: regionId)
//             .where("CARD", isGreaterThan: 0)
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
//             .get();
//         break;
//
//       case "CREDIT":
//         billsSnapshot = await db
//             .collection('BILLS')
//             .where("REGION_ID", isEqualTo: regionId)
//             .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
//             .get();
//         break;
//
//       case "LOST":
//         billsSnapshot = await db
//             .collection("SERVICE_AGREEMENTS")
//             .where("REGION_ID", isEqualTo: regionId)
//             .where("AGREEMENT_TYPE", isEqualTo: "LOST")
//             .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//             .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
//             .get();
//
//         break;
//
//       default:
//         break;
//     }
//     final serviceSnapshot = await db
//         .collection('SERVICE_AGREEMENTS')
//         .where("REGION_ID", isEqualTo: regionId)
//         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay).
//     get();
//
//     customersByPaymentTypeList.clear();
//
//     if (billsSnapshot == null) return;
//
//
//     for (var doc in billsSnapshot.docs) {
//       print('${doc.id} Document ID');
//
//       final data = doc.data();
//       final agreementType = data["AGREEMENT_TYPE"] ?? "";
//
//       final List<dynamic> agreements = data["AGREEMENTS"] != null
//           ? List<dynamic>.from(data["AGREEMENTS"])
//           : [];
//       bool isCancelled = agreements.contains("CANCELLED");
//       bool isLost = agreements.contains("LOST");
//
//       if (agreementType == "CANCEL" || (isCancelled && isLost)) {
//         continue;
//       }
//       double totalAmount = 0;
//
//       if (fromWhere == "LOST") {
//         totalAmount = (data["TOTAL_PRICE"] ?? 0).toDouble();
//       } else if (fromWhere == "CREDIT") {
//         totalAmount = (data["GRAND_TOTAL"] ?? 0).toDouble();
//       } else {
//         totalAmount = (data[fromWhere] ?? 0).toDouble();
//       }
//
//       List<Map<String, dynamic>> productsList = [];
//       if (data.containsKey("FOC_BOTTLES")) {
//         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//
//         if (foc > 0) {
//           productsList.add({
//             'productName': "FOC Bottle",
//             'category': "FOC Bottle",
//             'price': 0.0,
//             'qty': foc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
// // ---------------- M_FOC BOTTLES (Added) ----------------
//       if (data.containsKey("M_FOC_BOTTLES")) {
//         final mFoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
//         if (mFoc > 0) {
//           productsList.add({
//             'productName': "M FOC Bottle",
//             'category': "FOC Bottle", // Grouping under same category
//             'price': 0.0,
//             'qty': mFoc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//         final facilityCount = (fg["FACILITY"] ?? 0).toInt();
//         final mainQty = totalQty - depositCount;
//         double price = 0.0;
//
//         // ---------------- AGREEMENT TYPES ----------------
//         if (agreementType == "LOST") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit(Lost)",
//               'price': 0.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else if (agreementType == "NEW" || agreementType == "EXTRA") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit",
//               'category': "Five Gallon Deposit",
//               'price': 20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else if (agreementType == "RETURN") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit",
//               'price': -20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         } else {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit",
//               'category': "Five Gallon Deposit",
//               'price': 20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // ---------------- MAIN WATER PRODUCT ----------------
//         if (mainQty > 0 && agreementType == "LOST") {
//           final name =
//           agreementType == "LOST" ? "Five Gallon Bottle(Lost)" : "Water";
//
//           productsList.add({
//             'productName': name,
//             'category': name,
//             'price': price,
//             'qty': totalQty.toDouble(),
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//
//         // ---------------- EXTRA WATER PRODUCT ----------------
//         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//
//         if (filled > 0) {
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           productsList.add({
//             'productName': "Water",
//             'category': "Water",
//             'price': price,
//             'qty': filled,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       } else {
//         final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//
//         if (filled > 0) {
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           productsList.add({
//             'productName': "Water",
//             'category': "Water",
//             'price': price,
//             'qty': filled,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//
//       if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
//         final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
//
//         couponMap.forEach((key, value) {
//           if (value is Map) {
//             final coupon = Map<String, dynamic>.from(value);
//
//             productsList.add({
//               'productName': coupon["NAME"] ?? key,
//               'category': "Coupon",
//               'price': (coupon["PRICE"] ?? 0).toDouble(),
//               'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': "",
//               'plan': "",
//               'productId': coupon["COUPON_ID"] ?? "",
//               'returnProductId': "",
//               'imageUrl': coupon["IMAGE_URL"] ?? "",
//             });
//           }
//         });
//       }
//
//       if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
//         final Map<String, dynamic> productsMap =
//         Map<String, dynamic>.from(data["PRODUCTS"]);
//
//         productsMap.forEach((key, value) {
//           if (value is Map) {
//             final product = Map<String, dynamic>.from(value);
//             final plan = product["PLAN"] ?? "";
//             final category = product["CATEGORY"] ?? "";
//             final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//             ///  SKIP CONDITIONS
//             if ((category == "Accessories" && plan == "Facility") &&
//                 (agreementType == "NEW" || agreementType == "EXTRA")) {
//               return;
//             }
//             final String productStatus =
//             (product["PRODUCT_STATUS"] ?? '').toString();
//             if (productStatus == 'COUPON_PRODUCT') return;
//             // 🔹 Use different parsing rules for LOST (SERVICE_AGREEMENTS)
//             if (fromWhere == "LOST") {
//               final int focCount = (product["FOC"] ?? 0) as int;
//               final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
//               if (normalQty > 0) {
//                 productsList.add({
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'productName': product["NAME"] ?? "",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': data["AGREEMENT_TYPE"] == "LOST"
//                       ? ((product["PLAN"] == "Deposit"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()))
//                       : (product["PLAN"] == "Facility"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()),
//                   'originalPrice': (product["ORIGINAL_PRICE"] ?? 0).toDouble(),
//                   'qty': normalQty,
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'billId': product["BILL_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//               if (focCount > 0) {
//                 productsList.add({
//                   'productName': "${product["NAME"] ?? ""}(FOC)",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': 0.0,
//                   'qty': focCount.toDouble(),
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//             } else {
//               final int focCount = (product["FOC"] ?? 0) as int;
//               final double normalQty = (product["QUANTITY"] ?? 0).toDouble();
//               if (normalQty > 0) {
//                 productsList.add({
//                   'productName': product["NAME"] ?? "",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': data["AGREEMENT_TYPE"] == "LOST"
//                       ? ((product["PLAN"] == "Deposit"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()))
//                       : (product["PLAN"] == "Facility"
//                       ? 0.0
//                       : (product["PRICE"] ?? 0).toDouble()),
//                   'qty': normalQty,
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//
//               if (focCount > 0) {
//                 productsList.add({
//                   'productName': "${product["NAME"] ?? ""}(FOC)",
//                   'category': product["CATEGORY"] ?? "",
//                   'price': 0.0,
//                   'qty': focCount.toDouble(),
//                   'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                   'plan': product["PLAN"] ?? "",
//                   'productId': product["PRODUCT_ID"] ?? "",
//                   'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                   'imageUrl': product["IMAGE_URL"] ?? "",
//                 });
//               }
//             }
//           }
//         });
//       }
//
//       customersByPaymentTypeList.add({
//         'customer name': data["CUSTOMER_NAME"] ?? "",
//         'route': data["ROUTE_NUMBER"] ?? "",
//         'customer phone': data["CUSTOMER_PHONE"] ?? "",
//         'customer id': data["CUSTOMER_ID"] ?? "",
//         'totalAmount': totalAmount,
//         // 'time': data["ADDED_BY_DATE"] != null
//         //     ? data["ADDED_BY_DATE"].toDate()
//         //     : DateTime.now(),
//         'products': productsList,
//         'time': data["ADDED_BY_DATE"] != null
//             ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//             : DateTime.now(),
//       });
//     }
//     // cancelled with lost and cancel
//     for (var doc in serviceSnapshot.docs) {
//       final data = doc.data();
//
//       final List<dynamic> agreements = data["AGREEMENTS"] != null
//           ? List<dynamic>.from(data["AGREEMENTS"])
//           : [];
//
//       bool isCancelled = agreements.contains("CANCELLED");
//       bool isLost = agreements.contains("LOST");
//
//       final agreementType = data["AGREEMENT_TYPE"] ?? "";
//       if (agreementType == "LOST" &&
//           data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
//         List<Map<String, dynamic>> productsList = [];
//
//         if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//           final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//           final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//
//           if (totalQty > 0) {
//             productsList.add({
//               'productName': "Five Gallon Bottle(Lost)",
//               'category': "Five Gallon Bottle(Lost)",
//               'price': 0.0,
//               'qty': totalQty.toDouble(),
//               'agreementType': "LOST",
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         final productsMap =
//         (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//             ? Map<String, dynamic>.from(data["PRODUCTS"])
//             : {};
//
//         productsMap.forEach((key, value) {
//           if (value is Map) {
//             final product = Map<String, dynamic>.from(value);
//             final productName = product["NAME"] ?? "";
//             final category = product["CATEGORY"] ?? "";
//             final plan = product["PLAN"] ?? "";
//             final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//             ///  SKIP CONDITIONS
//             if ((category == "Accessories" && plan == "Facility") &&
//                 (agreementType == "NEW" || agreementType == "EXTRA")) {
//               return;
//             }
//             final String productStatus =
//             (product["PRODUCT_STATUS"] ?? '').toString();
//             if (productStatus == 'COUPON_PRODUCT') return;
//             productsList.add({
//               'productName': "$productName(Lost)",
//               'category': product["CATEGORY"] ?? "",
//               'price': (product["PRICE"] ?? 0).toDouble(),
//               'qty': (product["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': "LOST",
//               'plan': product["PLAN"] ?? "",
//               'productId': product["PRODUCT_ID"] ?? "",
//               'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//               'imageUrl': product["IMAGE_URL"] ?? "",
//             });
//           }
//         });
//
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//           'by card': 0.0,
//           'totalAmount': (data["TOTAL_PRICE"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//               : DateTime.now(),
//           'products': productsList,
//         });
//
//         continue;
//       }
//
//       /// ---- VALID AGREEMENT FILTER ----
//       bool isValidService = agreementType == "CANCEL" ||
//           (agreementType == "LOST" && isCancelled && isLost);
//
//       if (!isValidService) continue;
//
//       List<Map<String, dynamic>> productsList = [];
//
//       // ---------------- FOC ----------------
//       if (data.containsKey("FOC_BOTTLES")) {
//         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//
//         if (foc > 0) {
//           productsList.add({
//             'productName': "FOC Bottle",
//             'category': "FOC Bottle",
//             'price': 0.0,
//             'qty': foc,
//             'agreementType': agreementType,
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//
//       // ---------------- FIVE GALLON ----------------
//       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//
//         final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
//         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//         final facilityCount = (fg["FACILITY"] ?? 0).toInt();
//         final mainQty = totalQty - depositCount;
//
//         // LOST CASE
//         if (agreementType == "LOST") {
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(Lost)",
//               'category': "Five Gallon Deposit(Lost)",
//               'price': 0.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           if (mainQty > 0) {
//             productsList.add({
//               'productName': "Five Gallon Bottle(Lost)",
//               'category': "Five Gallon Bottle(Lost)",
//               'price': 0.0,
//               'qty': totalQty.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//
//         // CANCEL CASE
//         if (agreementType == "CANCEL" && fromWhere != "LOST") {
//           print("wsdffffffffffffff");
//           if (depositCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon Deposit(cancel)",
//               'category': "Five Gallon Deposit(cancel)",
//               'price': -20.0,
//               'qty': depositCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           if (facilityCount > 0) {
//             productsList.add({
//               'productName': "Five Gallon(cancel)",
//               'category': "Five Gallon(cancel)",
//               'price': agreementType == "CANCEL" ? 0.0 : 20,
//               'qty': facilityCount.toDouble(),
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//
//           final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
//           final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
//
//           if (filled > 0) {
//             productsList.add({
//               'productName': "Water",
//               'category': "Water",
//               'price': price,
//               'qty': filled,
//               'agreementType': agreementType,
//               'plan': "",
//               'productId': "",
//               'returnProductId': "",
//               'imageUrl': "",
//             });
//           }
//         }
//       }
//
//       // ---------------- OTHER PRODUCTS ----------------
//       final productsMap = (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
//           ? Map<String, dynamic>.from(data["PRODUCTS"])
//           : {};
//
//       productsMap.forEach((key, value) {
//         if (value is Map) {
//           final product = Map<String, dynamic>.from(value);
//           final plan = product["PLAN"] ?? "";
//           final category = product["CATEGORY"] ?? "";
//           final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//           ///  SKIP CONDITIONS
//           if ((category == "Accessories" && plan == "Facility") &&
//               (agreementType == "NEW" || agreementType == "EXTRA")) {
//             return;
//           }
//           final String productStatus =
//           (product["PRODUCT_STATUS"] ?? '').toString();
//           if (productStatus == 'COUPON_PRODUCT') return;
//           productsList.add({
//             'productName': product["NAME"] ?? "",
//             'category': product["CATEGORY"] ?? "",
//             'price': agreementType == "LOST"
//                 ? (plan == "Deposit" ? 0.0 : (product["PRICE"] ?? 0).toDouble())
//                 : (plan == "Facility"
//                 ? 0.0
//                 : (product["PRICE"] ?? 0).toDouble()),
//             'qty': (product["QUANTITY"] ?? 0).toDouble(),
//             'agreementType': product["AGREEMENT_TYPE"] ?? "",
//             'plan': plan,
//             'productId': product["PRODUCT_ID"] ?? "",
//             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//             'imageUrl': product["IMAGE_URL"] ?? "",
//           });
//         }
//       });
//
//       if (agreementType == "CANCEL" && fromWhere != "LOST") {
//         print("eeeeeeeeeeeeeee");
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["CASH"] ?? 0).toDouble(),
//           'by card': (data["CARD"] ?? 0).toDouble(),
//           'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//               : DateTime.now(),
//           'products': productsList,
//         });
//       } else if (agreementType == "LOST") {
//         print("fffffffffffffffff");
//
//         customersByPaymentTypeList.add({
//           'customer name': data["CUSTOMER_NAME"] ?? "",
//           'route': data["ROUTE_NUMBER"] ?? "",
//           'customer phone': data["CUSTOMER_PHONE"] ?? "",
//           'customer id': data["CUSTOMER_ID"] ?? "",
//           'by cash': (data["CASH"] ?? 0).toDouble(),
//           'by card': (data["CARD"] ?? 0).toDouble(),
//           'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
//           'time': data["ADDED_BY_DATE"] != null
//               ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//               : DateTime.now(),
//           'products': productsList,
//         });
//       } else {
//         print("rggggggggggggggggg");
//
//         continue;
//       }
//     }
//
//     notifyListeners();
//   }

  /// backend function fetchCustomersByPaymentTypeForBM

  // Future<void> fetchCustomersByPaymentTypeForBM(DateTime firstDate,
  //     DateTime endDate, String fromWhere, String regionId) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchCustomersByPaymentTypeForBM',
  //   );
  //   print(
  //       "🔥 [FM Telemetry] fetchCustomersByPaymentTypeForBM started (fromWhere=$fromWhere, regionId=$regionId)");
  //   try {
  //     customersByPaymentTypeList.clear();
  //     notifyListeners();
  //
  //     // Format dates to YYYY-MM-DD
  //     final startDateStr =
  //         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
  //     final endDateStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //     print(
  //         "DEBUG >>> fetchCustomersByPaymentTypeForBM called with regionId: $regionId");
  //     // TODO: Replace with your actual backend URL base
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/region-wise-customers-by-payment-type?startDate=$startDateStr&endDate=$endDateStr&fromWhere=$fromWhere&regionId=$regionId");
  //
  //     print(
  //         "Fetching region-wise customers by payment type from Node API: $url");
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final jsonResponse = jsonDecode(response.body);
  //       if (jsonResponse['success'] == true) {
  //         final List<dynamic> listData = jsonResponse['data'] ?? [];
  //         customersByPaymentTypeList = List<Map<String, dynamic>>.from(
  //             listData.map((item) => Map<String, dynamic>.from(item)));
  //         print(
  //             "✅ [FM Telemetry] fetchCustomersByPaymentTypeForBM completed: ${customersByPaymentTypeList.length} items");
  //       } else {
  //         throw Exception(jsonResponse['message'] ??
  //             'Failed to load region customers by payment type report');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     notifyListeners();
  //   } catch (e, stackTrace) {
  //     session.trackError(e.toString(), stackTrace);
  //     print(
  //         
  //"❌ [FM Telemetry] Exception while fetching region-wise customers by payment type report: $e");
  //     print(stackTrace);
  //   } finally {
  //     session.end();
  //   }
  // }
  /// big query function fetchCustomersByPaymentTypeForBM

  Future<void> fetchCustomersByPaymentTypeForBM(DateTime firstDate,
      DateTime endDate, String fromWhere, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomersByPaymentTypeForBM',
    );
    print(
        "🔥 [FM Telemetry] fetchCustomersByPaymentTypeForBM started (fromWhere=$fromWhere, regionId=$regionId)");
    try {
      customersByPaymentTypeList.clear();
      // Do not notifyListeners() here to avoid premature dashboard rebuilding while dialog mounts

      // Format dates to YYYY-MM-DD
      final startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
      print(
          "DEBUG >>> fetchCustomersByPaymentTypeForBM called with regionId: $regionId");
      // TODO: Replace with your actual backend URL base
      final url = Uri.parse(
          "$backendUrl/api/finance-manager/region-wise-customers-by-payment-type-bigquery?startDate=$startDateStr&endDate=$endDateStr&fromWhere=$fromWhere&regionId=$regionId");

      print(
          "Fetching region-wise customers by payment type from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final List<dynamic> listData = jsonResponse['data'] ?? [];
          final List<Map<String, dynamic>> processed = [];
          for (var i = 0; i < listData.length; i++) {
            final raw = listData[i];
            final m = raw is Map<String, dynamic>
                ? raw
                : Map<String, dynamic>.from(raw as Map);
            m['customer code'] =
                m['customer code'] ?? m['CUSTOMER_CODE'] ?? '';
            m['REFERENCE_CODE'] = (m['REFERENCE_CODE'] ??
                    m['reference_code'] ??
                    m['referenceCode'] ??
                    m['PAYMENT_REFERENCE'] ??
                    m['REFERENCE_NO'] ??
                    m['REF_CODE'] ??
                    '')
                .toString()
                .trim();
            m['paymentStatus'] = (m['paymentStatus'] ??
                    m['PAYMENT_LINK_STATUS'] ??
                    m['BANK_TRANSFER_STATUS'] ??
                    m['PAYMENT_STATUS'] ??
                    m['status'] ??
                    '')
                .toString()
                .trim();
            m['PAYMENT_LINK_STATUS'] =
                (m['PAYMENT_LINK_STATUS'] ?? m['paymentLinkStatus'] ?? '')
                    .toString()
                    .trim();
            m['BANK_TRANSFER_STATUS'] =
                (m['BANK_TRANSFER_STATUS'] ?? m['bankTransferStatus'] ?? '')
                    .toString()
                    .trim();
            m['paymentMethod'] = (m['paymentMethod'] ??
                    m['payment_method'] ??
                    (m['BANK_TYPE'] is Map ? m['BANK_TYPE']['TYPE'] : null) ??
                    (m['CARD_TYPE'] is Map ? m['CARD_TYPE']['TYPE'] : null) ??
                    '')
                .toString()
                .trim();
            processed.add(m);
          }
          customersByPaymentTypeList = processed;
          await _enrichCustomerCodes(customersByPaymentTypeList);
          print(
              "✅ [FM Telemetry] fetchCustomersByPaymentTypeForBM completed: ${customersByPaymentTypeList.length} items");
        } else {
          throw Exception(jsonResponse['message'] ??
              'Failed to load region customers by payment type report');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print(
          "❌ [FM Telemetry] Exception while fetching region-wise customers by payment type report: $e");
      print(stackTrace);
    } finally {
      session.end();
    }
  }

  Future<void> fetchCustomersByPaymentTypeForBMCash(DateTime firstDate,
      DateTime endDate, String fromWhere, String cashierID) async {
    customersByPaymentTypeList.clear();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // String? regionId = prefs.getString('regionId');

    QuerySnapshot<Map<String, dynamic>>? billsSnapshot;
    switch (fromWhere) {
      case "CASH":
        billsSnapshot = await db
            .collection('BILLS')
            .where("SETTLED_BY", isEqualTo: cashierID)
            .where("CASH", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
        break;

      case "CARD":
        billsSnapshot = await db
            .collection('BILLS')
            .where("SETTLED_BY", isEqualTo: cashierID)
            .where("CARD", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
        break;

      case "CREDIT":
        billsSnapshot = await db
            .collection('BILLS')
            .where("SETTLED_BY", isEqualTo: cashierID)
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
        break;

      case "LOST":
        billsSnapshot = await db
            .collection("SERVICE_AGREEMENTS")
            .where("SETTLED_BY", isEqualTo: cashierID)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();

        break;

      default:
        break;
    }
    final serviceSnapshot = await db
        .collection('SERVICE_AGREEMENTS')
        .where("SETTLED_BY", isEqualTo: cashierID)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: firstDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();

    customersByPaymentTypeList.clear();

    if (billsSnapshot == null) return;

    for (var doc in billsSnapshot.docs) {
      print('${doc.id} Document ID');

      final data = doc.data();
      final agreementType = data["AGREEMENT_TYPE"] ?? "";

      final List<dynamic> agreements = data["AGREEMENTS"] != null
          ? List<dynamic>.from(data["AGREEMENTS"])
          : [];
      bool isCancelled = agreements.contains("CANCELLED");
      bool isLost = agreements.contains("LOST");

      if (agreementType == "CANCEL" || (isCancelled && isLost)) {
        continue;
      }
      double totalAmount = 0;

      if (fromWhere == "LOST") {
        totalAmount = (data["TOTAL_PRICE"] ?? 0).toDouble();
      } else if (fromWhere == "CREDIT") {
        totalAmount = (data["GRAND_TOTAL"] ?? 0).toDouble();
      } else {
        totalAmount = (data[fromWhere] ?? 0).toDouble();
      }

      // ✅ Parse products
      // List<Map<String, dynamic>> productsList = [];
      // if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
      //   int fiveGallon = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      //   if (fiveGallon > 0) {
      //     productsList.add({
      //       'productName': 'Water',
      //       'category': 'Water',
      //       'price': data['CUSTOMER_PRICE'] ?? 6.5,
      //       'qty': fiveGallon.toDouble(),
      //       'agreementType': '',
      //       'plan': '',
      //       'productId': '',
      //       'returnProductId': '',
      //       'imageUrl': '',
      //     });
      //   }
      // }
      List<Map<String, dynamic>> productsList = [];

      if (data.containsKey("FOC_BOTTLES")) {
        final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();

        if (foc > 0) {
          productsList.add({
            'productName': "FOC Bottle",
            'category': "FOC Bottle",
            'price': 0.0,
            'qty': foc,
            'agreementType': agreementType,
            'plan': "",
            'productId': "",
            'returnProductId': "",
            'imageUrl': "",
          });
        }
      }
      if (data.containsKey("FIVE_GALLON_BOTTLE")) {
        final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
        final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null &&
                (fg["DEPOSIT_PRICE"] as num).toDouble() > 0)
            ? (fg["DEPOSIT_PRICE"] as num).toDouble()
            : 20.0;

        final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
        final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
        final facilityCount = (fg["FACILITY"] ?? 0).toInt();
        final mainQty = totalQty - depositCount;
        double price = 0.0;

        // ---------------- AGREEMENT TYPES ----------------
        if (agreementType == "LOST") {
          if (depositCount > 0) {
            productsList.add({
              'productName': "Five Gallon Deposit(Lost)",
              'category': "Five Gallon Deposit(Lost)",
              'price': 0.0,
              'qty': depositCount.toDouble(),
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        } else if (agreementType == "NEW" || agreementType == "EXTRA") {
          if (depositCount > 0) {
            productsList.add({
              'productName': "Five Gallon Deposit",
              'category': "Five Gallon Deposit",
              'price': docDepositPrice,
              'qty': depositCount.toDouble(),
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        } else if (agreementType == "RETURN") {
          if (depositCount > 0) {
            productsList.add({
              'productName': "Five Gallon Deposit(Lost)",
              'category': "Five Gallon Deposit",
              'price': -docDepositPrice,
              'qty': depositCount.toDouble(),
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        } else {
          if (depositCount > 0) {
            productsList.add({
              'productName': "Five Gallon Deposit",
              'category': "Five Gallon Deposit",
              'price': docDepositPrice,
              'qty': depositCount.toDouble(),
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        }

        // ---------------- MAIN WATER PRODUCT ----------------
        if (mainQty > 0 && agreementType == "LOST") {
          final name =
              agreementType == "LOST" ? "Five Gallon Bottle(Lost)" : "Water";

          productsList.add({
            'productName': name,
            'category': name,
            'price': price,
            'qty': totalQty.toDouble(),
            'agreementType': agreementType,
            'plan': "",
            'productId': "",
            'returnProductId': "",
            'imageUrl': "",
          });
        }

        // ---------------- EXTRA WATER PRODUCT ----------------
        final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();

        if (filled > 0) {
          final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();

          productsList.add({
            'productName': "Water",
            'category': "Water",
            'price': price,
            'qty': filled,
            'agreementType': agreementType,
            'plan': "",
            'productId': "",
            'returnProductId': "",
            'imageUrl': "",
          });
        }
      } else {
        final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();

        if (filled > 0) {
          final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();

          productsList.add({
            'productName': "Water",
            'category': "Water",
            'price': price,
            'qty': filled,
            'agreementType': agreementType,
            'plan': "",
            'productId': "",
            'returnProductId': "",
            'imageUrl': "",
          });
        }
      }

      // final filledBottles = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toInt();
      //
      // if (filledBottles > 0) {
      //   double waterPrice = 0.0;
      //   String productName = "Water";
      //
      //   if (data.containsKey("FIVE_GALLON_BOTTLE")) {
      //     final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
      //     final agreementType = data["AGREEMENT_TYPE"] ?? "";
      //
      //     if (agreementType == "LOST") {
      //       productName = "Five Gallon Bottle(Lost)";
      //       waterPrice = (fg["DEPOSIT_PRICE"] ?? 0).toDouble();
      //     } else {
      //       waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
      //     }
      //   } else {
      //     waterPrice = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
      //   }
      // //
      //   productsList.add({
      //     'productName': productName,
      //     'category': productName == "Water" ? "Water" : "Five Gallon Bottle(Lost)",
      //     'price': waterPrice,
      //     'qty': filledBottles.toDouble(),
      //     'agreementType': "",
      //     'plan': "",
      //     'productId': "",
      //     'returnProductId': "",
      //     'imageUrl': "",
      //   });
      // }
      //
      // if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
      //   final Map<String, dynamic> productsMap = Map<String, dynamic>.from(data["PRODUCTS"]);
      //
      //   productsMap.forEach((key, value) {
      //     if (value is Map) {
      //       final product = Map<String, dynamic>.from(value);
      //       final plan = product["PLAN"] ?? "";
      //
      //       productsList.add({
      //         'productName': product["NAME"] ?? "",
      //         'category': product["CATEGORY"] ?? "",
      //         'price': plan == "Facility" ? 0.0 : (product["PRICE"] ?? 0).toDouble(),
      //         'qty': (product["QUANTITY"] ?? 0).toDouble(),
      //         'agreementType': product["AGREEMENT_TYPE"] ?? "",
      //         'plan': plan,
      //         'productId': product["PRODUCT_ID"] ?? "",
      //         'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
      //         'imageUrl': product["IMAGE_URL"] ?? "",
      //       });
      //     }
      //   });
      // }

      if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
        final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);

        couponMap.forEach((key, value) {
          if (value is Map) {
            final coupon = Map<String, dynamic>.from(value);

            productsList.add({
              'productName': coupon["NAME"] ?? key,
              'category': "Coupon",
              'price': (coupon["PRICE"] ?? 0).toDouble(),
              'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
              'agreementType': "",
              'plan': "",
              'productId': coupon["COUPON_ID"] ?? "",
              'returnProductId': "",
              'imageUrl': coupon["IMAGE_URL"] ?? "",
            });
          }
        });
      }

      // if (data.containsKey("FIVE_GALLON_BOTTLE")) {
      //   final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
      //
      //   final qty = (fg["TOTAL_COUNT"] ?? 0).toDouble();
      //   final price =data["AGREEMENT_TYPE"]== "LOST"? (fg["DEPOSIT_PRICE"] ?? 0).toDouble(): (fg["FACILITY_PRICE"] ?? 0).toDouble();
      //
      //   if (qty > 0) {
      //     productsList.add({
      //       'productName': data["AGREEMENT_TYPE"]== "LOST"?"Five Gallon Bottle(Lost)":"Water",
      //       'category':data["AGREEMENT_TYPE"]==  "LOST"?"Five Gallon Bottle(Lost)":"Water",
      //       'price': price,
      //       'qty': qty,
      //       'agreementType': "",
      //       'plan': "",
      //       'returnProductId': "",
      //       'imageUrl': "",
      //     });
      //   }
      // }

      if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
        final Map<String, dynamic> productsMap =
            Map<String, dynamic>.from(data["PRODUCTS"]);

        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);

            // 🔹 Use different parsing rules for LOST (SERVICE_AGREEMENTS)
            if (fromWhere == "LOST") {
              productsList.add({
                'productId': product["PRODUCT_ID"] ?? "",
                'productName': product["NAME"] ?? "",
                'category': product["CATEGORY"] ?? "",
                'price': data["AGREEMENT_TYPE"] == "LOST"
                    ? ((product["PLAN"] == "Deposit"
                        ? 0.0
                        : (product["PRICE"] ?? 0).toDouble()))
                    : (product["PLAN"] == "Facility"
                        ? 0.0
                        : (product["PRICE"] ?? 0).toDouble()),
                'originalPrice': (product["ORIGINAL_PRICE"] ?? 0).toDouble(),
                'qty': (product["QUANTITY"] ?? 0).toDouble(),
                'agreementType': product["AGREEMENT_TYPE"] ?? "",
                'plan': product["PLAN"] ?? "",
                'billId': product["BILL_ID"] ?? "",
                'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                'imageUrl': product["IMAGE_URL"] ?? "",
              });
            } else {
              productsList.add({
                'productName': product["NAME"] ?? "",
                'category': product["CATEGORY"] ?? "",
                'price': data["AGREEMENT_TYPE"] == "LOST"
                    ? ((product["PLAN"] == "Deposit"
                        ? 0.0
                        : (product["PRICE"] ?? 0).toDouble()))
                    : (product["PLAN"] == "Facility"
                        ? 0.0
                        : (product["PRICE"] ?? 0).toDouble()),
                'qty': (product["QUANTITY"] ?? 0).toDouble(),
                'agreementType': product["AGREEMENT_TYPE"] ?? "",
                'plan': product["PLAN"] ?? "",
                'productId': product["PRODUCT_ID"] ?? "",
                'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
                'imageUrl': product["IMAGE_URL"] ?? "",
              });
            }
          }
        });
      }

      customersByPaymentTypeList.add({
        'customer name': data["CUSTOMER_NAME"] ?? "",
        'route': data["ROUTE_NUMBER"] ?? "",
        'customer phone': data["CUSTOMER_PHONE"] ?? "",
        'customer id': data["CUSTOMER_ID"] ?? "",
        'customer code': data["CUSTOMER_CODE"] ?? "",
        'totalAmount': totalAmount,
        'time': data["ADDED_BY_DATE"] != null
            ? data["ADDED_BY_DATE"].toDate()
            : DateTime.now(),
        'products': productsList,
        'cardType':
            (data["CARD_TYPE"] is Map) ? (data["CARD_TYPE"]["TYPE"] ?? "") : "",
        'CARD_TYPE': data["CARD_TYPE"],
      });
    }
    // cancelled with lost and cancel
    for (var doc in serviceSnapshot.docs) {
      final data = doc.data();

      final List<dynamic> agreements = data["AGREEMENTS"] != null
          ? List<dynamic>.from(data["AGREEMENTS"])
          : [];

      bool isCancelled = agreements.contains("CANCELLED");
      bool isLost = agreements.contains("LOST");

      final agreementType = data["AGREEMENT_TYPE"] ?? "";

      /// ---- VALID AGREEMENT FILTER ----
      bool isValidService = agreementType == "CANCEL" ||
          (agreementType == "LOST" && isCancelled && isLost);

      if (!isValidService) continue;

      List<Map<String, dynamic>> productsList = [];

      // ---------------- FOC ----------------
      if (data.containsKey("FOC_BOTTLES")) {
        final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();

        if (foc > 0) {
          productsList.add({
            'productName': "FOC Bottle",
            'category': "FOC Bottle",
            'price': 0.0,
            'qty': foc,
            'agreementType': agreementType,
            'plan': "",
            'productId': "",
            'returnProductId': "",
            'imageUrl': "",
          });
        }
      }

      // ---------------- FIVE GALLON ----------------
      if (data.containsKey("FIVE_GALLON_BOTTLE")) {
        final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
        final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null &&
                (fg["DEPOSIT_PRICE"] as num).toDouble() > 0)
            ? (fg["DEPOSIT_PRICE"] as num).toDouble()
            : 20.0;

        final totalQty = (fg["TOTAL_COUNT"] ?? 0).toInt();
        final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
        final facilityCount = (fg["FACILITY"] ?? 0).toInt();
        final mainQty = totalQty - depositCount;

        // LOST CASE
        if (agreementType == "LOST") {
          if (depositCount > 0) {
            productsList.add({
              'productName': "Five Gallon Deposit(Lost)",
              'category': "Five Gallon Deposit(Lost)",
              'price': 0.0,
              'qty': depositCount.toDouble(),
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }

          if (mainQty > 0) {
            productsList.add({
              'productName': "Five Gallon Bottle(Lost)",
              'category': "Five Gallon Bottle(Lost)",
              'price': 0.0,
              'qty': totalQty.toDouble(),
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        }

        // CANCEL CASE
        if (agreementType == "CANCEL" && fromWhere != "LOST") {
          if (depositCount > 0) {
            productsList.add({
              'productName': "Five Gallon Deposit(cancel)",
              'category': "Five Gallon Deposit(cancel)",
              'price': -docDepositPrice,
              'qty': depositCount.toDouble(),
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }

          if (facilityCount > 0) {
            productsList.add({
              'productName': "Five Gallon(cancel)",
              'category': "Five Gallon(cancel)",
              'price': agreementType == "CANCEL" ? 0.0 : docDepositPrice,
              'qty': facilityCount.toDouble(),
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }

          final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
          final price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();

          if (filled > 0) {
            productsList.add({
              'productName': "Water",
              'category': "Water",
              'price': price,
              'qty': filled,
              'agreementType': agreementType,
              'plan': "",
              'productId': "",
              'returnProductId': "",
              'imageUrl': "",
            });
          }
        }
      }

      // ---------------- OTHER PRODUCTS ----------------
      final productsMap = (data["PRODUCTS"] != null && data["PRODUCTS"] is Map)
          ? Map<String, dynamic>.from(data["PRODUCTS"])
          : {};

      productsMap.forEach((key, value) {
        if (value is Map) {
          final product = Map<String, dynamic>.from(value);
          final plan = product["PLAN"] ?? "";

          productsList.add({
            'productName': product["NAME"] ?? "",
            'category': product["CATEGORY"] ?? "",
            'price': agreementType == "LOST"
                ? (plan == "Deposit" ? 0.0 : (product["PRICE"] ?? 0).toDouble())
                : (plan == "Facility"
                    ? 0.0
                    : (product["PRICE"] ?? 0).toDouble()),
            'qty': (product["QUANTITY"] ?? 0).toDouble(),
            'agreementType': product["AGREEMENT_TYPE"] ?? "",
            'plan': plan,
            'productId': product["PRODUCT_ID"] ?? "",
            'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
            'imageUrl': product["IMAGE_URL"] ?? "",
          });
        }
      });

      if (agreementType == "CANCEL" && fromWhere != "LOST") {
        print("eeeeeeeeeeeeeee");
        customersByPaymentTypeList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'customer code': data["CUSTOMER_CODE"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': data["ADDED_BY_DATE"] != null
              ? data["ADDED_BY_DATE"].toDate()
              : DateTime.now(),
          'products': productsList,
        });
      } else if (agreementType == "LOST") {
        print("fffffffffffffffff");

        customersByPaymentTypeList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'route': data["ROUTE_NUMBER"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'customer code': data["CUSTOMER_CODE"] ?? "",
          'by cash': (data["CASH"] ?? 0).toDouble(),
          'by card': (data["CARD"] ?? 0).toDouble(),
          'totalAmount': (data["TOTAL_BILL_AMOUNT"] ?? 0).toDouble(),
          'time': data["ADDED_BY_DATE"] != null
              ? data["ADDED_BY_DATE"].toDate()
              : DateTime.now(),
          'products': productsList,
        });
      } else {
        print("rggggggggggggggggg");

        continue;
      }
    }
    notifyListeners();
  }

  /// normal function fetchShortageOrExcess
  // Future<void> fetchShortageOrExcess( DateTime firstDate, DateTime endDate,String type) async {
  //   print("clikedddddddddddddd");
  //   customersByPaymentTypeList.clear();
  //   DateTime day = DateTime.now();
  //   DateTime firstDate = DateTime(day.year, day.month, day.day);
  //   DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
  //   try {
  //     QuerySnapshot<Map<String, dynamic>> snapshot = await db.collection('SHORTAGE_OR_EXCESS')
  //         .where("TYPE", isEqualTo: type)
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     print("Total docs fetched: ${snapshot.docs.length}");
  //
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //       print("Processing docId: ${doc.id}, data: $data");
  //
  //       List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
  //       String routeNumbers =
  //           (data["ROUTE_NUMBER"] as List<dynamic>?)?.join(', ') ?? '';
  //
  //       print(
  //           "Route numbers: $routeNumbers, otherProducts count: ${otherProducts.length}");
  //
  //       for (var product in otherProducts) {
  //         int quantity = product["quantity"] ?? 0;
  //         double price = (product["PRICE"] ?? 0.0).toDouble();
  //
  //         print(
  //             "  ➝ Product: ${product["productName"]}, Qty: $quantity, Price: $price");
  //
  //         customersByPaymentTypeList.add({
  //           'route': routeNumbers,
  //           'product_name': product["productName"] ?? "",
  //           'quantity': quantity,
  //           'price': price,
  //         });
  //       }
  //     }
  //   } catch (e, st) {
  //     print("Error fetching $type data: $e");
  //     print("Stacktrace: $st");
  //   }
  //
  //   print("Final customersByPaymentTypeList length: ${customersByPaymentTypeList.length}");
  //   notifyListeners();
  // }
  /// backend function

  // Future<void> fetchShortageOrExcess(
  //     DateTime firstDate, DateTime endDate, String type) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchShortageOrExcess',
  //   );
  //   print("🔥 [FM Telemetry] fetchShortageOrExcess started (type=$type)");
  //   try {
  //     print("clicked shortage/excess");
  //     customersByPaymentTypeList.clear();
  //     notifyListeners();
  //
  //     // Format dates to YYYY-MM-DD
  //     final startDateStr =
  //         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
  //     final endDateStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     // TODO: Replace with your actual backend URL base
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/shortage-or-excess?startDate=$startDateStr&endDate=$endDateStr&type=$type");
  //
  //     print("Fetching shortage or excess from Node API: $url");
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final jsonResponse = jsonDecode(response.body);
  //       if (jsonResponse['success'] == true) {
  //         final List<dynamic> listData = jsonResponse['data'] ?? [];
  //         customersByPaymentTypeList = List<Map<String, dynamic>>.from(
  //             listData.map((item) => Map<String, dynamic>.from(item)));
  //         print(
  //             "✅ [FM Telemetry] fetchShortageOrExcess completed: ${customersByPaymentTypeList.length} items");
  //       } else {
  //         throw Exception(jsonResponse['message'] ??
  //             'Failed to load shortage/excess report');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     notifyListeners();
  //   } catch (e, stackTrace) {
  //     session.trackError(e.toString(), stackTrace);
  //     print(
  //         "❌ [FM Telemetry] Exception while fetching shortage or excess report: $e");
  //     print(stackTrace);
  //   } finally {
  //     session.end();
  //   }
  // }
  /// bigquery function fetchShortageOrExcess
  Future<void> fetchShortageOrExcess(
      DateTime firstDate, DateTime endDate, String type) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchShortageOrExcess',
    );
    print("🔥 [FM Telemetry] fetchShortageOrExcess started (type=$type)");
    try {
      print("clicked shortage/excess");
      customersByPaymentTypeList.clear();
      notifyListeners();

      // Format dates to YYYY-MM-DD
      final startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      // TODO: Replace with your actual backend URL base
      final url = Uri.parse(
          "$backendUrl/api/finance-manager/shortage-or-excess-bigquery?startDate=$startDateStr&endDate=$endDateStr&type=$type");

      print("Fetching shortage or excess from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final List<dynamic> listData = jsonResponse['data'] ?? [];
          customersByPaymentTypeList = List<Map<String, dynamic>>.from(
              listData.map((item) => Map<String, dynamic>.from(item)));
          print(
              "✅ [FM Telemetry] fetchShortageOrExcess completed: ${customersByPaymentTypeList.length} items");
        } else {
          throw Exception(jsonResponse['message'] ??
              'Failed to load shortage/excess report');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print(
          "❌ [FM Telemetry] Exception while fetching shortage or excess report: $e");
      print(stackTrace);
    } finally {
      session.end();
    }
  }

  Future<void> fetchShortageOrExcessStaff(
      DateTime firstDate, DateTime endDate, String type, String staffId) async {
    print("clikedddddddddddddd");
    customersByPaymentTypeList.clear();
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await db
          .collection('SHORTAGE_OR_EXCESS')
          .where("TYPE", isEqualTo: type)
          .where("ADDED_BY", isEqualTo: staffId)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      print("Total docs fetched: ${snapshot.docs.length}");

      for (var doc in snapshot.docs) {
        final data = doc.data();
        print("Processing docId: ${doc.id}, data: $data");

        List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
        String routeNumbers =
            (data["ROUTE_NUMBER"] as List<dynamic>?)?.join(', ') ?? '';

        print(
            "Route numbers: $routeNumbers, otherProducts count: ${otherProducts.length}");

        for (var product in otherProducts) {
          int quantity = product["quantity"] ?? 0;
          double price = (product["PRICE"] ?? 0.0).toDouble();

          print(
              "  ➝ Product: ${product["productName"]}, Qty: $quantity, Price: $price");

          customersByPaymentTypeList.add({
            'route': routeNumbers,
            'product_name': product["productName"] ?? "",
            'quantity': quantity,
            'price': price,
          });
        }
      }
    } catch (e, st) {
      print("Error fetching $type data: $e");
      print("Stacktrace: $st");
    }

    print(
        "Final customersByPaymentTypeList length: ${customersByPaymentTypeList.length}");
    notifyListeners();
  }

  /// normal function fetchShortageOrExcessForBM
  // Future<void> fetchShortageOrExcessForBM( DateTime firstDate, DateTime endDate,String type,String regionId) async {
  //   customersByPaymentTypeList.clear();
  //   DateTime day = DateTime.now();
  //   DateTime firstDate = DateTime(day.year, day.month, day.day);
  //   DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   // String? regionId = prefs.getString('regionId');
  //   try {
  //     QuerySnapshot<Map<String, dynamic>> snapshot = await db.collection('SHORTAGE_OR_EXCESS')
  //         .where("TYPE", isEqualTo: type)
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
  //         .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
  //         .get();
  //
  //     print("Total docs fetched: ${snapshot.docs.length}");
  //
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //       print("Processing docId: ${doc.id}, data: $data");
  //
  //       List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
  //       String routeNumbers =
  //           (data["ROUTE_NUMBER"] as List<dynamic>?)?.join(', ') ?? '';
  //
  //       print(
  //           "Route numbers: $routeNumbers, otherProducts count: ${otherProducts.length}");
  //
  //       for (var product in otherProducts) {
  //         int quantity = product["quantity"] ?? 0;
  //         double price = (product["PRICE"] ?? 0.0).toDouble();
  //
  //         print(
  //             "  ➝ Product: ${product["productName"]}, Qty: $quantity, Price: $price");
  //
  //         customersByPaymentTypeList.add({
  //           'route': routeNumbers,
  //           'product_name': product["productName"] ?? "",
  //           'quantity': quantity,
  //           'price': price,
  //         });
  //       }
  //     }
  //   } catch (e, st) {
  //     print("Error fetching $type data: $e");
  //     print("Stacktrace: $st");
  //   }
  //
  //   print("Final customersByPaymentTypeList length: ${customersByPaymentTypeList.length}");
  //   notifyListeners();
  // }

  /// backend function fetchShortageOrExcessForBM

  // Future<void> fetchShortageOrExcessForBM(DateTime firstDate, DateTime endDate,
  //     String type, String regionId) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchShortageOrExcessForBM',
  //   );
  //   print(
  //       "🔥 [FM Telemetry] fetchShortageOrExcessForBM started (type=$type, regionId=$regionId)");
  //   try {
  //     customersByPaymentTypeList.clear();
  //     notifyListeners();
  //
  //     // Format dates to YYYY-MM-DD
  //     final startDateStr =
  //         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
  //     final endDateStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     // TODO: Replace with your actual backend URL base
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/region-wise-shortage-or-excess?startDate=$startDateStr&endDate=$endDateStr&type=$type&regionId=$regionId");
  //
  //     print("Fetching region-wise shortage or excess from Node API: $url");
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final jsonResponse = jsonDecode(response.body);
  //       if (jsonResponse['success'] == true) {
  //         final List<dynamic> listData = jsonResponse['data'] ?? [];
  //         customersByPaymentTypeList = List<Map<String, dynamic>>.from(
  //             listData.map((item) => Map<String, dynamic>.from(item)));
  //         print(
  //             "✅ [FM Telemetry] fetchShortageOrExcessForBM completed: ${customersByPaymentTypeList.length} items");
  //       } else {
  //         throw Exception(jsonResponse['message'] ??
  //             'Failed to load shortage/excess report');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     notifyListeners();
  //   } catch (e, stackTrace) {
  //     session.trackError(e.toString(), stackTrace);
  //     print(
  //         "❌ [FM Telemetry] Exception while fetching shortage or excess report: $e");
  //     print(stackTrace);
  //   } finally {
  //     session.end();
  //   }
  // }
  /// bigquery function fetchShortageOrExcessForBM
  Future<void> fetchShortageOrExcessForBM(DateTime firstDate, DateTime endDate,
      String type, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchShortageOrExcessForBM',
    );
    print(
        "🔥 [FM Telemetry] fetchShortageOrExcessForBM started (type=$type, regionId=$regionId)");
    try {
      customersByPaymentTypeList.clear();
      notifyListeners();

      // Format dates to YYYY-MM-DD
      final startDateStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
      final endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      // TODO: Replace with your actual backend URL base
      final url = Uri.parse(
          "$backendUrl/api/finance-manager/region-wise-shortage-or-excess-bigquery?startDate=$startDateStr&endDate=$endDateStr&type=$type&regionId=$regionId");

      print("Fetching region-wise shortage or excess from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final List<dynamic> listData = jsonResponse['data'] ?? [];
          customersByPaymentTypeList = List<Map<String, dynamic>>.from(
              listData.map((item) => Map<String, dynamic>.from(item)));
          print(
              "✅ [FM Telemetry] fetchShortageOrExcessForBM completed: ${customersByPaymentTypeList.length} items");
        } else {
          throw Exception(jsonResponse['message'] ??
              'Failed to load shortage/excess report');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      notifyListeners();
    } catch (e, stackTrace) {
      session.trackError(e.toString(), stackTrace);
      print(
          "❌ [FM Telemetry] Exception while fetching shortage or excess report: $e");
      print(stackTrace);
    } finally {
      session.end();
    }
  }

  Future<void> fetchShortageOrExcessForBMCash(DateTime firstDate,
      DateTime endDate, String type, String cashierID) async {
    customersByPaymentTypeList.clear();
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // String? regionId = prefs.getString('regionId');
    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await db
          .collection('SHORTAGE_OR_EXCESS')
          .where("TYPE", isEqualTo: type)
          .where("SETTLED_BY", isEqualTo: cashierID)
          .where("ADDED_DATE", isGreaterThanOrEqualTo: firstDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      print("Total docs fetched: ${snapshot.docs.length}");

      for (var doc in snapshot.docs) {
        final data = doc.data();
        print("Processing docId: ${doc.id}, data: $data");

        List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];
        String routeNumbers =
            (data["ROUTE_NUMBER"] as List<dynamic>?)?.join(', ') ?? '';

        print(
            "Route numbers: $routeNumbers, otherProducts count: ${otherProducts.length}");

        for (var product in otherProducts) {
          int quantity = product["quantity"] ?? 0;
          double price = (product["PRICE"] ?? 0.0).toDouble();

          print(
              "  ➝ Product: ${product["productName"]}, Qty: $quantity, Price: $price");

          customersByPaymentTypeList.add({
            'route': routeNumbers,
            'product_name': product["productName"] ?? "",
            'quantity': quantity,
            'price': price,
          });
        }
      }
    } catch (e, st) {
      print("Error fetching $type data: $e");
      print("Stacktrace: $st");
    }

    print(
        "Final customersByPaymentTypeList length: ${customersByPaymentTypeList.length}");
    notifyListeners();
  }

  /// fetch coupons
  List<SalesReportModelForSe> couponReportList = [];
  // fetchCouponSales(DateTime startDate, DateTime endDate,) async {
  //   final snapshot = await db.collection("BILLS")
  //       .where("STATUS", isEqualTo: "COMPLETED")
  //       .where("COUPON", isGreaterThan: 0)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //       .get();
  //
  //   couponReportList.clear(); // clear old data
  //
  //
  //   if (snapshot.docs.isNotEmpty) {
  //     for (var element in snapshot.docs) {
  //       Map<String, dynamic> map = element.data();
  //       couponReportList.add(SalesReportModelForSe.fromMap(map));
  //     }
  //     notifyListeners();
  //     print("ekjfewdlks");
  //   } else {
  //     print("No coupons found in this range.");
  //   }
  //
  // }

  /// backend fucntion
  fetchCouponSales(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponSales',
    );
    print("🔥 [FM Telemetry] fetchCouponSales started");
    try {
      couponReportList.clear();
      notifyListeners();

      final startStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      final url = Uri.parse(
          "$backendUrl/api/general-manager/coupon-sales?startDate=$startStr&endDate=$endStr");

      print("Fetching global coupon sales from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final data = jsonResponse['data'] ?? {};
          final list = data['couponReportList'] as List? ?? [];
          couponReportList = List<SalesReportModelForSe>.from(list.map((e) =>
              SalesReportModelForSe.fromMap(Map<String, dynamic>.from(e))));
          await _enrichCouponReportCustomerCodes(couponReportList);
          print(
              "✅ [FM Telemetry] fetchCouponSales completed: ${couponReportList.length} items");
        } else {
          throw Exception(
              jsonResponse['message'] ?? 'Failed to fetch coupon sales');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] Error fetching global coupon sales: $e");
    } finally {
      session.end();
    }
  }

  fetchCouponSalesBook(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final snapshot = await db
        .collection("BILLS")
        .where("STATUS", isEqualTo: "COMPLETED")
        .where("COUPON_AMOUNT", isGreaterThan: 0)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();

    couponReportList.clear();

    if (snapshot.docs.isNotEmpty) {
      for (var element in snapshot.docs) {
        Map<String, dynamic> map = element.data();
        couponReportList.add(SalesReportModelForSe.fromMap(map));
      }
      notifyListeners();
      print("ekjfewdlks");
    } else {
      print("No coupons found in this range.");
    }
  }

  fetchCouponSalesBookStaff(
      DateTime startDate, DateTime endDate, String staffId) async {
    final snapshot = await db
        .collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("STATUS", isEqualTo: "COMPLETED")
        .where("COUPON_AMOUNT", isGreaterThan: 0)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();

    couponReportList.clear();

    if (snapshot.docs.isNotEmpty) {
      for (var element in snapshot.docs) {
        Map<String, dynamic> map = element.data();
        couponReportList.add(SalesReportModelForSe.fromMap(map));
      }
      notifyListeners();
      print("ekjfewdlks");
    } else {
      print("No coupons found in this range.");
    }
  }

  fetchCouponSalesStaff(
      DateTime startDate, DateTime endDate, String staffId) async {
    final snapshot = await db
        .collection("BILLS")
        .where("STATUS", isEqualTo: "COMPLETED")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("COUPON", isGreaterThan: 0)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();

    couponReportList.clear(); // clear old data

    if (snapshot.docs.isNotEmpty) {
      for (var element in snapshot.docs) {
        Map<String, dynamic> map = element.data();
        couponReportList.add(SalesReportModelForSe.fromMap(map));
      }
      notifyListeners();
      print("ekjfewdlks");
    } else {
      print("No coupons found in this range.");
    }
  }

  // List<SalesReportModelForSe> couponReportList = [];
  List<SalesReportModelForSe> couponBookSaleReportList = [];
  // fetchCouponSalesForBM(DateTime startDate, DateTime endDate,String regionId) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   print("regionId................."+regionId);
  //   final countSnapshot = await db
  //       .collection("BILLS")
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("STATUS", isEqualTo: "COMPLETED")
  //       .where("COUPON_AMOUNT", isGreaterThan: 0)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //       .count()
  //       .get();
  //
  //   final amountSnapshot = await db
  //       .collection("BILLS")
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("STATUS", isEqualTo: "COMPLETED")
  //       .where("COUPON_AMOUNT", isGreaterThan: 0)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //       .aggregate(sum('COUPON_AMOUNT'))
  //       .get();
  //
  //   final listSnapshot = await db
  //       .collection("BILLS")
  //       .where("REGION_ID", isEqualTo: regionId)
  //       .where("STATUS", isEqualTo: "COMPLETED")
  //       .where("COUPON_AMOUNT", isGreaterThan: 0)
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
  //       .get();
  //
  //   totalCouponBookSaleCount = countSnapshot.count ?? 0;
  //
  //   couponBookSaleReportList.clear();
  //   couponBookSaleReportList = listSnapshot.docs
  //       .map((doc) => SalesReportModelForSe.fromMap(doc.data()))
  //       .toList();
  //
  //   couponBookSaleReportList.sort((a, b) => b.saleDate.compareTo(a.saleDate));
  //
  //   // Calculate VAT-inclusive total amount
  //   double totalAmountWithVat = 0.0;
  //   if (couponBookSaleReportList.isNotEmpty) {
  //     for (final report in couponBookSaleReportList) {
  //       // Use couponAmountBook directly if available, otherwise calculate from couponData
  //       double itemAmount = report.couponAmountBook;
  //
  //       if (itemAmount == 0 && report.couponData.isNotEmpty) {
  //         // Fallback: calculate from couponData
  //         final couponMap = Map<String, dynamic>.from(report.couponData);
  //         double couponSubtotal = 0;
  //         for (final entry in couponMap.entries) {
  //           final couponData = Map<String, dynamic>.from(entry.value);
  //           final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
  //           final price = (couponData['PRICE'] ?? 0).toDouble();
  //           couponSubtotal += quantity * price;
  //         }
  //         itemAmount = couponSubtotal;
  //       }
  //
  //       final String taxCategory =
  //       (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
  //           .toUpperCase();
  //       final bool isExcluding = taxCategory == 'EXCLUDING';
  //       final double vatAmount = report.vatAmount;
  //
  //       if (isExcluding && itemAmount > 0 && vatAmount > 0) {
  //         totalAmountWithVat += itemAmount + vatAmount;
  //       } else {
  //         totalAmountWithVat += itemAmount;
  //       }
  //     }
  //   }
  //
  //   // Set totalCouponBookSaleAmount to VAT-inclusive total if list has data, otherwise use aggregate
  //   // Note: Aggregate doesn't include VAT, but it's better than 0 when list is empty
  //   if (couponBookSaleReportList.isNotEmpty && totalAmountWithVat > 0) {
  //     totalCouponBookSaleAmount = totalAmountWithVat;
  //   } else {
  //     // Fallback to aggregate (without VAT) when list is empty
  //     totalCouponBookSaleAmount = amountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
  //   }
  //   notifyListeners();
  //
  // }

  fetchCouponSalesForBM(
      DateTime startDate, DateTime endDate, String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponSalesForBM',
    );
    print(
        "🔥 [FM Telemetry] fetchCouponSalesForBM started (regionId=$regionId)");
    try {
      couponBookSaleReportList.clear();
      notifyListeners();

      final startStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      final url = Uri.parse(
          "$backendUrl/api/branch-manager/coupon-sales?startDate=$startStr&endDate=$endStr&regionId=$regionId");

      print("Fetching region coupon sales from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          final data = jsonResponse['data'] ?? {};
          totalCouponBookSaleCount =
              (data['totalCouponBookSaleCount'] ?? 0).toInt();
          totalCouponBookSaleAmount =
              (data['totalCouponBookSaleAmount'] ?? 0.0).toDouble();
          couponBookSaleReportList = List<SalesReportModelForSe>.from(
              (data['couponBookSaleReportList'] as List).map((e) =>
                  SalesReportModelForSe.fromMap(Map<String, dynamic>.from(e))));
          await _enrichCouponReportCustomerCodes(couponBookSaleReportList);
          print(
              "✅ [FM Telemetry] fetchCouponSalesForBM completed: ${couponBookSaleReportList.length} items");
        } else {
          throw Exception(
              jsonResponse['message'] ?? 'Failed to fetch coupon sales');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] Error fetching regional coupon sales: $e");
    } finally {
      session.end();
    }
  }

  fetchCouponSalesForBMCash(
      DateTime startDate, DateTime endDate, String cashierId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // String? regionId = prefs.getString('regionId');
    final snapshot = await db
        .collection("BILLS")
        .where("STATUS", isEqualTo: "COMPLETED")
        .where("SETTLED_BY", isEqualTo: cashierId)
        .where("COUPON", isGreaterThan: 0)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
        .get();

    couponReportList.clear(); // clear old data

    if (snapshot.docs.isNotEmpty) {
      for (var element in snapshot.docs) {
        Map<String, dynamic> map = element.data();
        couponReportList.add(SalesReportModelForSe.fromMap(map));
      }
      notifyListeners();
      print("ekjfewdlks");
    } else {
      print("No coupons found in this range.");
    }
  }

  List<Map<String, dynamic>> depositReturnList = [];
  double totalDepositReturnAmount = 0.0;
  int totalDepositReturnCount = 0;
  // Future<void> fetchDepositReturns(String fromWhere,DateTime firstDate, DateTime endDate,) async {
  //
  //   depositReturnList.clear();
  //   final startOfDay =
  //       "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   try {
  //     QuerySnapshot<Map<String, dynamic>> snapshot = await db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
  //         // .where("RETURN_AMOUNT", isLessThan: 0)
  //         .get();
  //
  //     // totalDepositReturnAmount = 0;
  //     totalDepositReturnCount = snapshot.docs.length;
  //
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //       int depositCount = 0;
  //       if (data["FIVE_GALLON_BOTTLE"] != null &&
  //           data["FIVE_GALLON_BOTTLE"] is Map) {
  //         var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
  //         depositCount = depositValue is int
  //             ? depositValue
  //             : (depositValue is double
  //             ? depositValue.toInt()
  //             : int.tryParse(depositValue.toString()) ?? 0);
  //       }
  //
  //       if (depositCount <= 0) continue;
  //       totalDepositReturnCount += 1;
  //       double amount = -((data["TOTAL_PRICE"] ?? 0).toDouble());
  //       // totalDepositReturnAmount += amount;
  //       int bottleCount = 0;
  //
  //       if (data["FIVE_GALLON_BOTTLE"] != null &&
  //           data["FIVE_GALLON_BOTTLE"] is Map) {
  //         bottleCount = (data["FIVE_GALLON_BOTTLE"]["DEPOSIT"] ?? 0) as int;
  //       } else {
  //         bottleCount = (data["DSR_BOTTLES"] ?? 0) as int;
  //       }
  //
  //       depositReturnList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'totalAmount': amount,
  //         // 'time': (data["ADDED_BY_DATE"] as Timestamp).toDate(),
  //         'time': data["ADDED_BY_DATE"] ??'',
  //         'payment_type': data["PAYMENT_TYPE"] ?? [],
  //         'product_count': bottleCount,
  //       });
  //     }
  //     notifyListeners();
  //     debugPrint("Listeners notified, function completed");
  //   } catch (e) {
  //     debugPrint("Error fetching deposit returns: $e");
  //   }
  // }
  /// backend function fetchDepositReturns
  // Future<void> fetchDepositReturns(
  //     String fromWhere, DateTime firstDate, DateTime endDate) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'fetchDepositReturns',
  //   );
  //   print("🔥 [FM Telemetry] fetchDepositReturns started");
  //   try {
  //     depositReturnList.clear();
  //     notifyListeners();
  //
  //     final startStr =
  //         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
  //     final endStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     final url = Uri.parse("$backendUrl/api/finance-manager/deposit-returns"
  //         "?startDate=$startStr&endDate=$endStr&fromWhere=$fromWhere");
  //
  //     print("Fetching deposit returns from Node API: $url");
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final json = jsonDecode(response.body);
  //       if (json['success'] == true) {
  //         final d = json['data'];
  //         totalDepositReturnCount = d['totalDepositReturnCount'] ?? 0;
  //         depositReturnList = List<Map<String, dynamic>>.from(
  //             (d['depositReturnList'] as List)
  //                 .map((e) => Map<String, dynamic>.from(e)));
  //         print(
  //             "✅ [FM Telemetry] fetchDepositReturns completed: ${depositReturnList.length} items");
  //       } else {
  //         throw Exception(json['message'] ?? 'Failed to load deposit returns');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     debugPrint("Listeners notified, function completed");
  //     notifyListeners();
  //   } catch (e, st) {
  //     session.trackError(e.toString(), st);
  //     debugPrint("❌ [FM Telemetry] Error fetching deposit returns: $e");
  //   } finally {
  //     session.end();
  //   }
  // }
  /// big query   function fetchDepositReturns
  Future<void> fetchDepositReturns(
      String fromWhere, DateTime firstDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDepositReturns',
    );
    print("🔥 [FM Telemetry] fetchDepositReturns started");
    try {
      depositReturnList.clear();
      notifyListeners();

      final startStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
      final endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      final url = Uri.parse("$backendUrl/api/finance-manager/deposit-returns"
          "?startDate=$startStr&endDate=$endStr&fromWhere=$fromWhere&useBigQuery=true");

      print("Fetching deposit returns from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['success'] == true) {
          final d = json['data'];
          totalDepositReturnCount = d['totalDepositReturnCount'] ?? 0;
          depositReturnList = List<Map<String, dynamic>>.from(
              (d['depositReturnList'] as List).map((e) {
            final m = Map<String, dynamic>.from(e);
            m['customer code'] = m['customer code'] ?? m['CUSTOMER_CODE'] ?? '';
            return m;
          }));
          await _enrichCustomerCodes(depositReturnList);
          print(
              "✅ [FM Telemetry] fetchDepositReturns completed: ${depositReturnList.length} items");
        } else {
          throw Exception(json['message'] ?? 'Failed to load deposit returns');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      debugPrint("Listeners notified, function completed");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      debugPrint("❌ [FM Telemetry] Error fetching deposit returns: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchDepositReturnsStaff(String fromWhere, DateTime firstDate,
      DateTime endDate, String staffId) async {
    depositReturnList.clear();
    final startOfDay =
        "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";

    final endOfDay =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await db
          .collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_ID", isEqualTo: staffId)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
          .where("RETURN_AMOUNT", isLessThan: 0)
          .get();

      totalDepositReturnAmount = 0;
      totalDepositReturnCount = snapshot.docs.length;

      for (var doc in snapshot.docs) {
        final data = doc.data();
        double amount = (data["RETURN_AMOUNT"] ?? 0).toDouble();
        totalDepositReturnAmount += amount;
        depositReturnList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'customer code': data["CUSTOMER_CODE"] ?? "",
          'totalAmount': amount,
          'time': data["ADDED_BY_DATE"],
          'payment_type': data["PAYMENT_TYPE"] ?? [],
        });
      }
      notifyListeners();
      debugPrint("Listeners notified, function completed");
    } catch (e) {
      debugPrint("Error fetching deposit returns: $e");
    }
  }

  // Future<void> fetchDepositReturnsForBM(DateTime firstDate, DateTime endDate,String regionId) async {
  //   depositReturnList.clear();
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   // String? regionId = prefs.getString('regionId');
  //   final startOfDay =
  //       "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   try {
  //     QuerySnapshot<Map<String, dynamic>> snapshot = await db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //         .where("REGION_ID", isEqualTo: regionId)
  //         .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
  //         // .where("RETURN_AMOUNT", isLessThan: 0)
  //         .get();
  //
  //     // totalDepositReturnAmount = 0;
  //     totalDepositReturnCount = snapshot.docs.length;
  //
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //       int depositCount = 0;
  //       if (data["FIVE_GALLON_BOTTLE"] != null &&
  //           data["FIVE_GALLON_BOTTLE"] is Map) {
  //         var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
  //         depositCount = depositValue is int
  //             ? depositValue
  //             : (depositValue is double
  //             ? depositValue.toInt()
  //             : int.tryParse(depositValue.toString()) ?? 0);
  //       }
  //
  //       if (depositCount <= 0) continue;
  //       totalDepositReturnCount += 1;
  //       double amount = -((data["TOTAL_PRICE"] ?? 0).toDouble());
  //       // totalDepositReturnAmount += amount;
  //       int bottleCount = 0;
  //
  //       if (data["FIVE_GALLON_BOTTLE"] != null &&
  //           data["FIVE_GALLON_BOTTLE"] is Map) {
  //         bottleCount = (data["FIVE_GALLON_BOTTLE"]["DEPOSIT"] ?? 0) as int;
  //       } else {
  //         bottleCount = (data["DSR_BOTTLES"] ?? 0) as int;
  //       }
  //
  //       depositReturnList.add({
  //         'customer name': data["CUSTOMER_NAME"] ?? "",
  //         'route': data["ROUTE_NUMBER"] ?? "",
  //         'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //         'customer id': data["CUSTOMER_ID"] ?? "",
  //         'totalAmount': amount,
  //         // 'time': (data["ADDED_BY_DATE"] as Timestamp).toDate(),
  //         'time': data["ADDED_BY_DATE"] ??'',
  //         'payment_type': data["PAYMENT_TYPE"] ?? [],
  //         'product_count': bottleCount,
  //       });
  //     }
  //     notifyListeners();
  //     debugPrint("Listeners notified, function completed");
  //   } catch (e) {
  //     debugPrint("Error fetching deposit returns: $e");
  //   }
  // }
  /// backend function
  // Future<void> fetchDepositReturnsForBM(
  //     DateTime firstDate, DateTime endDate, String regionId) async {
  //   try {
  //     depositReturnList.clear();
  //     notifyListeners();
  //
  //     final startStr =
  //         "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
  //     final endStr =
  //         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";
  //
  //     final url = Uri.parse(
  //         "$backendUrl/api/finance-manager/region-wise-deposit-returns"
  //             "?startDate=$startStr&endDate=$endStr&regionId=$regionId");
  //
  //     print("Fetching region-wise deposit returns from Node API: $url");
  //     final response = await http.get(url);
  //
  //     if (response.statusCode == 200) {
  //       final json = jsonDecode(response.body);
  //       if (json['success'] == true) {
  //         final d = json['data'];
  //         totalDepositReturnCount = d['totalDepositReturnCount'] ?? 0;
  //         depositReturnList = List<Map<String, dynamic>>.from(
  //             (d['depositReturnList'] as List)
  //                 .map((e) => Map<String, dynamic>.from(e)));
  //       } else {
  //         throw Exception(
  //             json['message'] ?? 'Failed to load region-wise deposit returns');
  //       }
  //     } else {
  //       throw Exception('Server returned status code: ${response.statusCode}');
  //     }
  //
  //     debugPrint("Listeners notified, function completed");
  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("Error fetching deposit returns: $e");
  //   }
  // }
  /// bigquery function  fetchDepositReturnsForBM
  Future<void> fetchDepositReturnsForBM(
      DateTime firstDate, DateTime endDate, String regionId) async {
    try {
      depositReturnList.clear();
      notifyListeners();

      final startStr =
          "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')}";
      final endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      final url = Uri.parse(
          "$backendUrl/api/finance-manager/region-wise-deposit-returns"
          "?startDate=$startStr&endDate=$endStr&regionId=$regionId&useBigQuery=true");

      print("Fetching region-wise deposit returns from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['success'] == true) {
          final d = json['data'];
          totalDepositReturnCount = d['totalDepositReturnCount'] ?? 0;
          depositReturnList = List<Map<String, dynamic>>.from(
              (d['depositReturnList'] as List).map((e) {
            final m = Map<String, dynamic>.from(e);
            m['customer code'] = m['customer code'] ?? m['CUSTOMER_CODE'] ?? '';
            return m;
          }));
          await _enrichCustomerCodes(depositReturnList);
        } else {
          throw Exception(
              json['message'] ?? 'Failed to load region-wise deposit returns');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      debugPrint("Listeners notified, function completed");
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching deposit returns: $e");
    }
  }

  Future<void> fetchDepositReturnsForBMCash(
      DateTime firstDate, DateTime endDate, String cashierId) async {
    depositReturnList.clear();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // String? regionId = prefs.getString('regionId');
    final startOfDay =
        "${firstDate.year}-${firstDate.month.toString().padLeft(2, '0')}-${firstDate.day.toString().padLeft(2, '0')} 00:00:00";

    final endOfDay =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    try {
      QuerySnapshot<Map<String, dynamic>> snapshot = await db
          .collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
          .where("RETURN_AMOUNT", isLessThan: 0)
          .get();

      totalDepositReturnAmount = 0;
      totalDepositReturnCount = snapshot.docs.length;

      for (var doc in snapshot.docs) {
        final data = doc.data();
        double amount = (data["RETURN_AMOUNT"] ?? 0).toDouble();
        totalDepositReturnAmount += amount;
        int bottleCount = 0;

        if (data["FIVE_GALLON_BOTTLE"] != null &&
            data["FIVE_GALLON_BOTTLE"] is Map) {
          bottleCount = (data["FIVE_GALLON_BOTTLE"]["DEPOSIT"] ?? 0) as int;
        } else {
          bottleCount = (data["DSR_BOTTLES"] ?? 0) as int;
        }

        depositReturnList.add({
          'customer name': data["CUSTOMER_NAME"] ?? "",
          'customer phone': data["CUSTOMER_PHONE"] ?? "",
          'customer id': data["CUSTOMER_ID"] ?? "",
          'customer code': data["CUSTOMER_CODE"] ?? "",
          'totalAmount': amount,
          'time': data["ADDED_BY_DATE"],
          'payment_type': data["PAYMENT_TYPE"] ?? [],
          'product_count': bottleCount,
        });
      }
      notifyListeners();
      debugPrint("Listeners notified, function completed");
    } catch (e) {
      debugPrint("Error fetching deposit returns: $e");
    }
  }

  double totalSalesByCreditAmount = 0;
  int totalCreditCount = 0;
  List<Map<String, dynamic>> customersCreditList = [];

  // Future<void> fetchCustomersCredit(DateTime startDate, DateTime endDate) async {
  //   customersCreditList.clear();
  //   totalSalesByCreditAmount = 0;
  //   totalCreditCount = 0;
  //
  //   final startOfDay =
  //       "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
  //
  //   final endOfDay =
  //       "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
  //
  //   final countSnapshot = await db
  //       .collection("BILLS")
  //       .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //       .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //       .count()
  //       .get();
  //
  //   totalCreditCount = countSnapshot.count ?? 0;
  //
  //   final billsSnapshot = await db
  //       .collection("BILLS")
  //       .where("CREDIT_CUSTOMER", isEqualTo: "YES")
  //       .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
  //       .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
  //       .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
  //       .orderBy('ADDED_BY_DATE', descending: true)
  //       .get();
  //
  //   for (var doc in billsSnapshot.docs) {
  //     final data = doc.data();
  //
  //     // ✅ Parse grand total safely
  //     double grandTotalAmount = 0;
  //     final grandTotal = data["CREDIT"];
  //     if (grandTotal is int) {
  //       grandTotalAmount = grandTotal.toDouble();
  //     } else if (grandTotal is double) {
  //       grandTotalAmount = grandTotal;
  //     } else if (grandTotal is String) {
  //       grandTotalAmount = double.tryParse(grandTotal) ?? 0.0;
  //     }
  //
  //     totalSalesByCreditAmount += grandTotalAmount;
  //
  //     // ✅ Parse product list
  //     List<Map<String, dynamic>> productsList = [];
  //     // Five Gallon Deposit
  //     if (data.containsKey("FIVE_GALLON_BOTTLE")) {
  //       final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
  //       final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
  //
  //       if (depositCount > 0) {
  //         productsList.add({
  //           'productName': "Five Gallon Deposit",
  //           'category': "Five Gallon Deposit",
  //           'price': 20.0,
  //           'qty': depositCount.toDouble(),
  //           'agreementType': '',
  //           'plan': '',
  //           'productId': '',
  //           'returnProductId': '',
  //           'imageUrl': '',
  //         });
  //       }
  //     }
  //     if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
  //       int fiveGallon = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
  //       if (fiveGallon > 0) {
  //         productsList.add({
  //           'productName': 'Water',
  //           'category': 'Water',
  //           'price': data['CUSTOMER_PRICE'] ?? 6.5,
  //           'qty': fiveGallon.toDouble(),
  //           'agreementType': '',
  //           'plan': '',
  //           'productId': '',
  //           'returnProductId': '',
  //           'imageUrl': '',
  //         });
  //       }
  //     }
  //     if (data.containsKey("FOC_BOTTLES")) {
  //       final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
  //
  //       if (foc > 0) {
  //         productsList.add({
  //           'productName': "FOC Bottle",
  //           'category': "FOC Bottle",
  //           'price': 0.0,
  //           'qty': foc,
  //           'agreementType': '',
  //           'plan': "",
  //           'productId': "",
  //           'returnProductId': "",
  //           'imageUrl': "",
  //         });
  //       }
  //     }
  //     if (data['M_FOC_BOTTLES'] != null) {
  //       int mfocCount = (data['M_FOC_BOTTLES'] is int)
  //           ? data['M_FOC_BOTTLES']
  //           : int.tryParse(data['M_FOC_BOTTLES'].toString()) ?? 0;
  //       if (mfocCount > 0) {
  //         productsList.add({
  //           'productName': 'M-FOC Bottle',
  //           'category': 'MFOC',
  //           'price': 0.0,
  //           'qty': mfocCount.toDouble(),
  //           'agreementType': '',
  //           'plan': '',
  //           'productId': '',
  //           'returnProductId': '',
  //           'imageUrl': '',
  //         });
  //       }
  //     }
  //
  //     if (data.containsKey("PRODUCTS") && data["PRODUCTS"] != null) {
  //       final Map<String, dynamic> productsMap =
  //       (data["PRODUCTS"] is Map<String, dynamic>)
  //           ? Map<String, dynamic>.from(data["PRODUCTS"])
  //           : {};
  //
  //       productsMap.forEach((key, value) {
  //         if (value is Map) {
  //           final product = Map<String, dynamic>.from(value);
  //           double productPrice = (product["PRICE"] ?? 0).toDouble();
  //           final plan = product["PLAN"] ?? "";
  //           final category = product["CATEGORY"] ?? "";
  //           final agreementType = product["AGREEMENT_TYPE"] ?? "";
  //
  //           ///  SKIP CONDITIONS
  //           if ((category == "Accessories" && plan == "Facility") &&
  //               (agreementType == "NEW" || agreementType == "EXTRA")) {
  //             return;
  //           }
  //           if (plan.toLowerCase() == "facility") {
  //             productPrice = 0.0;
  //           }
  //           productsList.add({
  //             'productName': product["NAME"] ?? "",
  //             'category': product["CATEGORY"] ?? "",
  //             'price': productPrice,
  //             'qty': (product["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //             'plan': product["PLAN"] ?? "",
  //             'productId': product["PRODUCT_ID"] ?? "",
  //             'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //             'imageUrl': product["IMAGE_URL"] ?? "",
  //           });
  //           final int focCount = (product["FOC"] ?? 0) as int;
  //           if (focCount > 0) {
  //             productsList.add({
  //               'productName': "${product["NAME"] ?? ""}(FOC)",
  //               'category': product["CATEGORY"] ?? "",
  //               'price': 0.0,
  //               'qty': focCount.toDouble(),
  //               'agreementType': product["AGREEMENT_TYPE"] ?? "",
  //               'plan': plan,
  //               'productId': product["PRODUCT_ID"] ?? "",
  //               'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
  //               'imageUrl': product["IMAGE_URL"] ?? "",
  //             });
  //           }
  //         }
  //       });
  //     }
  //
  //     if (data.containsKey("COUPON_DATA") && data["COUPON_DATA"] is Map) {
  //       final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
  //
  //       couponMap.forEach((key, value) {
  //         if (value is Map) {
  //           final coupon = Map<String, dynamic>.from(value);
  //
  //           productsList.add({
  //             'productName': coupon["NAME"] ?? key,
  //             'category': "Coupon",
  //             'price': (coupon["PRICE"] ?? 0).toDouble(),
  //             'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
  //             'agreementType': "",
  //             'plan': "",
  //             'productId': coupon["COUPON_ID"] ?? "",
  //             'returnProductId': "",
  //             'imageUrl': coupon["IMAGE_URL"] ?? "",
  //           });
  //         }
  //       });
  //     }
  //
  //     // ✅ Add to list
  //     customersCreditList.add({
  //       'customer name': data["CUSTOMER_NAME"] ?? "",
  //       'route': data["ROUTE_NUMBER"] ?? "",
  //       'customer phone': data["CUSTOMER_PHONE"] ?? "",
  //       'customer id': data["CUSTOMER_ID"] ?? "",
  //       'by cash': data["CASH"] ?? 0,
  //       'by card': data["CARD"] ?? 0,
  //       'totalAmount': grandTotalAmount,
  //       'time': data["ADDED_BY_DATE"] != null
  //           ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
  //           : DateTime.now(),
  //       'taxCategory': data['TAX_CATEGORY'] ?? 'INCLUDING',
  //       'products': productsList,
  //     });
  //   }
  //   notifyListeners();
  //   print("Total credit sales: $totalSalesByCreditAmount");
  // }
  /// backend function

  Future<void> fetchCustomersCredit(
      DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomersCredit',
    );
    print("🔥 [FM Telemetry] fetchCustomersCredit started");
    try {
      customersCreditList.clear();
      totalSalesByCreditAmount = 0;
      totalCreditCount = 0;
      notifyListeners();

      final startStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      final url = Uri.parse(
          "$backendUrl/api/finance-manager/customers-credit?startDate=$startStr&endDate=$endStr");

      print("Fetching customers credit from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['success'] == true) {
          final d = json['data'];
          totalSalesByCreditAmount =
              (d['totalSalesByCreditAmount'] ?? 0.0).toDouble();
          totalCreditCount = d['totalCreditCount'] ?? 0;
          customersCreditList = List<Map<String, dynamic>>.from(
              (d['customersCreditList'] as List).map((e) {
            final m = Map<String, dynamic>.from(e);
            m['customer code'] = m['customer code'] ?? m['CUSTOMER_CODE'] ?? '';
            return m;
          }));
          await _enrichCustomerCodes(customersCreditList);
          print(
              "✅ [FM Telemetry] fetchCustomersCredit completed: ${customersCreditList.length} items");
        } else {
          throw Exception(json['message'] ?? 'Failed to load credit customers');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      print("Total credit sales: $totalSalesByCreditAmount");
      notifyListeners();
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] FETCH CUSTOMERS CREDIT ERROR: $e");
    } finally {
      session.end();
    }
  }

  Future<void> fetchCustomersCreditStaff(
      DateTime startDate, DateTime endDate, String staffId) async {
    customersCreditList.clear();
    totalSalesByCreditAmount = 0;
    totalCreditCount = 0;

    final startOfDay =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

    final endOfDay =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    final countSnapshot = await db
        .collection("BILLS")
        .where("CREDIT_CUSTOMER", isEqualTo: "YES")
        .where("ADDED_BY_ID", isEqualTo: staffId)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
        .count()
        .get();

    totalCreditCount = countSnapshot.count ?? 0;

    final billsSnapshot = await db
        .collection("BILLS")
        .where("CREDIT_CUSTOMER", isEqualTo: "YES")
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
        .orderBy('ADDED_BY_DATE', descending: true)
        .get();

    for (var doc in billsSnapshot.docs) {
      final data = doc.data();

      final grandTotal = data["GRAND_TOTAL"];
      double grandTotalAmount = 0;
      if (grandTotal is int) {
        grandTotalAmount = grandTotal.toDouble();
      } else if (grandTotal is double) {
        grandTotalAmount = grandTotal;
      } else if (grandTotal is String) {
        grandTotalAmount = double.tryParse(grandTotal) ?? 0.0;
      }

      totalSalesByCreditAmount += grandTotalAmount;

      customersCreditList.add({
        'customer name': data["CUSTOMER_NAME"] ?? "",
        'customer phone': data["CUSTOMER_PHONE"] ?? "",
        'customer id': data["CUSTOMER_ID"] ?? "",
        'customer code': data["CUSTOMER_CODE"] ?? "",
        'by cash': data["CASH"] ?? 0,
        'by card': data["CARD"] ?? 0,
        'totalAmount': grandTotalAmount,
        'time': data["ADDED_BY_DATE"] ?? '',
      });
    }

    notifyListeners();
    print("Total credit sales: $totalSalesByCreditAmount");
  }

//   Future<void> fetchCustomersCreditForBM(DateTime startDate, DateTime endDate,String regionId) async {
//     customersCreditList.clear();
//     totalSalesByCreditAmount = 0;
//     totalCreditCount = 0;
//     final startOfDay =
//         "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
//
//     final endOfDay =
//         "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
//
// print("regionId................."+regionId);
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     // String? regionId = prefs.getString('regionId');
//     final countSnapshot = await db
//         .collection("BILLS")
//         .where("REGION_ID", isEqualTo: regionId)
//         .where("CREDIT_CUSTOMER", isEqualTo: "YES")
//         .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
//         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
//         .count()
//         .get();
//
//     totalCreditCount = countSnapshot.count ?? 0;
//
//     // 🔹 Fetch actual bills
//     final billsSnapshot = await db
//         .collection("BILLS")
//         .where("REGION_ID", isEqualTo: regionId)
//         .where("CREDIT_CUSTOMER", isEqualTo: "YES")
//         .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
//         .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
//         .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
//         .orderBy('ADDED_BY_DATE', descending: true)
//         .get();
//
//     for (var doc in billsSnapshot.docs) {
//       final data = doc.data();
//
//       // ✅ Parse grand total safely
//       double grandTotalAmount = 0;
//       final grandTotal = data["CREDIT"];
//       if (grandTotal is int) {
//         grandTotalAmount = grandTotal.toDouble();
//       } else if (grandTotal is double) {
//         grandTotalAmount = grandTotal;
//       } else if (grandTotal is String) {
//         grandTotalAmount = double.tryParse(grandTotal) ?? 0.0;
//       }
//
//       totalSalesByCreditAmount += grandTotalAmount;
//
//       // ✅ Parse product list
//       List<Map<String, dynamic>> productsList = [];
//       // Five Gallon Deposit
//       if (data.containsKey("FIVE_GALLON_BOTTLE")) {
//         final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
//         final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
//
//         if (depositCount > 0) {
//           productsList.add({
//             'productName': "Five Gallon Deposit",
//             'category': "Five Gallon Deposit",
//             'price': 20.0,
//             'qty': depositCount.toDouble(),
//             'agreementType': '',
//             'plan': '',
//             'productId': '',
//             'returnProductId': '',
//             'imageUrl': '',
//           });
//         }
//       }
//       if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
//         int fiveGallon = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
//         if (fiveGallon > 0) {
//           productsList.add({
//             'productName': 'Water',
//             'category': 'Water',
//             'price': data['CUSTOMER_PRICE'] ?? 6.5,
//             'qty': fiveGallon.toDouble(),
//             'agreementType': '',
//             'plan': '',
//             'productId': '',
//             'returnProductId': '',
//             'imageUrl': '',
//           });
//         }
//       }
//       if (data.containsKey("FOC_BOTTLES")) {
//         final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
//
//         if (foc > 0) {
//           productsList.add({
//             'productName': "FOC Bottle",
//             'category': "FOC Bottle",
//             'price': 0.0,
//             'qty': foc,
//             'agreementType': '',
//             'plan': "",
//             'productId': "",
//             'returnProductId': "",
//             'imageUrl': "",
//           });
//         }
//       }
//       if (data['M_FOC_BOTTLES'] != null) {
//         int mfocCount = (data['M_FOC_BOTTLES'] is int)
//             ? data['M_FOC_BOTTLES']
//             : int.tryParse(data['M_FOC_BOTTLES'].toString()) ?? 0;
//         if (mfocCount > 0) {
//           productsList.add({
//             'productName': 'M-FOC Bottle',
//             'category': 'MFOC',
//             'price': 0.0,
//             'qty': mfocCount.toDouble(),
//             'agreementType': '',
//             'plan': '',
//             'productId': '',
//             'returnProductId': '',
//             'imageUrl': '',
//           });
//         }
//       }
//
//       if (data.containsKey("PRODUCTS") && data["PRODUCTS"] != null) {
//         final Map<String, dynamic> productsMap =
//         (data["PRODUCTS"] is Map<String, dynamic>)
//             ? Map<String, dynamic>.from(data["PRODUCTS"])
//             : {};
//
//         productsMap.forEach((key, value) {
//           if (value is Map) {
//             final product = Map<String, dynamic>.from(value);
//             double productPrice = (product["PRICE"] ?? 0).toDouble();
//             final plan = product["PLAN"] ?? "";
//             final category = product["CATEGORY"] ?? "";
//             final agreementType = product["AGREEMENT_TYPE"] ?? "";
//
//             ///  SKIP CONDITIONS
//             if ((category == "Accessories" && plan == "Facility") &&
//                 (agreementType == "NEW" || agreementType == "EXTRA")) {
//               return;
//             }
//             if (plan.toLowerCase() == "facility") {
//               productPrice = 0.0;
//             }
//             productsList.add({
//               'productName': product["NAME"] ?? "",
//               'category': product["CATEGORY"] ?? "",
//               'price': productPrice,
//               'qty': (product["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': product["AGREEMENT_TYPE"] ?? "",
//               'plan': product["PLAN"] ?? "",
//               'productId': product["PRODUCT_ID"] ?? "",
//               'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//               'imageUrl': product["IMAGE_URL"] ?? "",
//             });
//             final int focCount = (product["FOC"] ?? 0) as int;
//             if (focCount > 0) {
//               productsList.add({
//                 'productName': "${product["NAME"] ?? ""}(FOC)",
//                 'category': product["CATEGORY"] ?? "",
//                 'price': 0.0,
//                 'qty': focCount.toDouble(),
//                 'agreementType': product["AGREEMENT_TYPE"] ?? "",
//                 'plan': plan,
//                 'productId': product["PRODUCT_ID"] ?? "",
//                 'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
//                 'imageUrl': product["IMAGE_URL"] ?? "",
//               });
//             }
//           }
//         });
//       }
//
//       if (data.containsKey("COUPON_DATA") && data["COUPON_DATA"] is Map) {
//         final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
//
//         couponMap.forEach((key, value) {
//           if (value is Map) {
//             final coupon = Map<String, dynamic>.from(value);
//
//             productsList.add({
//               'productName': coupon["NAME"] ?? key,
//               'category': "Coupon",
//               'price': (coupon["PRICE"] ?? 0).toDouble(),
//               'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
//               'agreementType': "",
//               'plan': "",
//               'productId': coupon["COUPON_ID"] ?? "",
//               'returnProductId': "",
//               'imageUrl': coupon["IMAGE_URL"] ?? "",
//             });
//           }
//         });
//       }
//
//       // ✅ Add to list
//       customersCreditList.add({
//         'customer name': data["CUSTOMER_NAME"] ?? "",
//         'route': data["ROUTE_NUMBER"] ?? "",
//         'customer phone': data["CUSTOMER_PHONE"] ?? "",
//         'customer id': data["CUSTOMER_ID"] ?? "",
//         'by cash': data["CASH"] ?? 0,
//         'by card': data["CARD"] ?? 0,
//         'totalAmount': grandTotalAmount,
//         'time': data["ADDED_BY_DATE"] != null
//             ? DateTime.tryParse(data["ADDED_BY_DATE"]) ?? DateTime.now()
//             : DateTime.now(),
//         'taxCategory': data['TAX_CATEGORY'] ?? 'INCLUDING',
//         'products': productsList,
//       });
//     }
//
//     notifyListeners();
//     print("Total credit sales: $totalSalesByCreditAmount");
//   }

  /// backend function

  Future<void> fetchCustomersCreditForBM(
      DateTime startDate, DateTime endDate, String regionId) async {
    try {
      customersCreditList.clear();
      totalSalesByCreditAmount = 0;
      totalCreditCount = 0;
      notifyListeners();

      print("regionId.................$regionId");

      final startStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}";
      final endStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}";

      final url = Uri.parse(
          "$backendUrl/api/finance-manager/region-wise-customers-credit"
          "?startDate=$startStr&endDate=$endStr&regionId=$regionId");

      print("Fetching region-wise customers credit from Node API: $url");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['success'] == true) {
          final d = json['data'];
          totalSalesByCreditAmount =
              (d['totalSalesByCreditAmount'] ?? 0.0).toDouble();
          totalCreditCount = d['totalCreditCount'] ?? 0;
          customersCreditList = List<Map<String, dynamic>>.from(
              (d['customersCreditList'] as List).map((e) {
            final m = Map<String, dynamic>.from(e);
            m['customer code'] = m['customer code'] ?? m['CUSTOMER_CODE'] ?? '';
            return m;
          }));
          await _enrichCustomerCodes(customersCreditList);
        } else {
          throw Exception(
              json['message'] ?? 'Failed to load region credit customers');
        }
      } else {
        throw Exception('Server returned status code: ${response.statusCode}');
      }

      print("Total credit sales: $totalSalesByCreditAmount");
      notifyListeners();
    } catch (e) {
      print("❌ FETCH CUSTOMERS CREDIT FOR BM ERROR: $e");
    }
  }

  Future<void> fetchCustomersCreditForBMCash(
      DateTime startDate, DateTime endDate, String cashierId) async {
    customersCreditList.clear();
    totalSalesByCreditAmount = 0;
    totalCreditCount = 0;
    final startOfDay =
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

    final endOfDay =
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

    final countSnapshot = await db
        .collection("BILLS")
        .where("SETTLED_BY", isEqualTo: cashierId)
        .where("CREDIT_CUSTOMER", isEqualTo: "YES")
        .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
        .count()
        .get();

    totalCreditCount = countSnapshot.count ?? 0;

    final billsSnapshot = await db
        .collection("BILLS")
        .where("SETTLED_BY", isEqualTo: cashierId)
        .where("CREDIT_CUSTOMER", isEqualTo: "YES")
        .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
        .orderBy('ADDED_BY_DATE', descending: true)
        .get();

    for (var doc in billsSnapshot.docs) {
      final data = doc.data();

      final grandTotal = data["GRAND_TOTAL"];
      double grandTotalAmount = 0;
      if (grandTotal is int) {
        grandTotalAmount = grandTotal.toDouble();
      } else if (grandTotal is double) {
        grandTotalAmount = grandTotal;
      } else if (grandTotal is String) {
        grandTotalAmount = double.tryParse(grandTotal) ?? 0.0;
      }

      totalSalesByCreditAmount += grandTotalAmount;

      List<Map<String, dynamic>> productsList = [];
      if (data['FILLED_FIVE_GALLON_BOTTLE'] != null) {
        int fiveGallon = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        if (fiveGallon > 0) {
          productsList.add({
            'productName': 'Water',
            'category': 'Water',
            'price': data['CUSTOMER_PRICE'] ?? 6.5,
            'qty': fiveGallon.toDouble(),
            'agreementType': '',
            'plan': '',
            'productId': '',
            'returnProductId': '',
            'imageUrl': '',
          });
        }
      }
      if (data.containsKey("FOC_BOTTLES")) {
        final foc = (data["FOC_BOTTLES"] ?? 0).toDouble();

        if (foc > 0) {
          productsList.add({
            'productName': "FOC Bottle",
            'category': "FOC Bottle",
            'price': 0.0,
            'qty': foc,
            'agreementType': '',
            'plan': "",
            'productId': "",
            'returnProductId': "",
            'imageUrl': "",
          });
        }
      }
      if (data.containsKey("PRODUCTS") && data["PRODUCTS"] != null) {
        final Map<String, dynamic> productsMap =
            (data["PRODUCTS"] is Map<String, dynamic>)
                ? Map<String, dynamic>.from(data["PRODUCTS"])
                : {};

        productsMap.forEach((key, value) {
          if (value is Map) {
            final product = Map<String, dynamic>.from(value);
            double productPrice = (product["PRICE"] ?? 0).toDouble();
            String plan = product["PLAN"] ?? "";

            if (plan.toLowerCase() == "facility") {
              productPrice = 0.0;
            }
            productsList.add({
              'productName': product["NAME"] ?? "",
              'category': product["CATEGORY"] ?? "",
              'price': productPrice,
              'qty': (product["QUANTITY"] ?? 0).toDouble(),
              'agreementType': product["AGREEMENT_TYPE"] ?? "",
              'plan': product["PLAN"] ?? "",
              'productId': product["PRODUCT_ID"] ?? "",
              'returnProductId': product["RETURN_PRODUCT_ID"] ?? "",
              'imageUrl': product["IMAGE_URL"] ?? "",
            });
          }
        });
      }

      if (data.containsKey("COUPON_DATA") && data["COUPON_DATA"] is Map) {
        final couponMap = Map<String, dynamic>.from(data["COUPON_DATA"]);

        couponMap.forEach((key, value) {
          if (value is Map) {
            final coupon = Map<String, dynamic>.from(value);

            productsList.add({
              'productName': coupon["NAME"] ?? key,
              'category': "Coupon",
              'price': (coupon["PRICE"] ?? 0).toDouble(),
              'qty': (coupon["QUANTITY"] ?? 0).toDouble(),
              'agreementType': "",
              'plan': "",
              'productId': coupon["COUPON_ID"] ?? "",
              'returnProductId': "",
              'imageUrl': coupon["IMAGE_URL"] ?? "",
            });
          }
        });
      }

      customersCreditList.add({
        'customer name': data["CUSTOMER_NAME"] ?? "",
        'customer phone': data["CUSTOMER_PHONE"] ?? "",
        'customer id': data["CUSTOMER_ID"] ?? "",
        'customer code': data["CUSTOMER_CODE"] ?? "",
        'by cash': data["CASH"] ?? 0,
        'by card': data["CARD"] ?? 0,
        'totalAmount': grandTotalAmount,
        'time': data["ADDED_BY_DATE"] ?? '',
        'products': productsList,
      });
    }

    notifyListeners();

    notifyListeners();
    print("Total credit sales: $totalSalesByCreditAmount");
  }

  /// for bm cashier select time fetcing code ..
  Future<void> fetchCashierSettlementDataForBmCash(
      String cashierId, DateTime startDate, DateTime endDate) async {
    print(
        "fetchSeOrRouteSalesReport called with cash id: $cashierId, startDate: $startDate, endDate: $endDate,");
    if (isFetchingSalesReport) {
      return;
    }
    try {
      cashierSalesReportAmountList.clear();
      cashierSalesReportCountList.clear();
      isFetchingSalesReport = true;
      totalSalesAmount = 0;
      depositReturnedAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;
      totalStaffCount = 0;
      totalCompletedStaffCount = 0;
      shortageAmount = 0;
      shortageCount = 0;
      excessCount = 0;
      excessAmount = 0;
      salesByCreditInfo = 0.0;
      salesByCreditCount = 0;
      salesByCreditCountInfo = 0;
      totalSalesCouponAmount = 0;
      totalSalesCouponCount = 0;
      totalCouponBookSaleAmount = 0;
      totalCouponBookSaleCount = 0;
      totalDepositReturnBottles = 0;
      final startOfDay =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";

      final endOfDay =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      final results = await Future.wait([
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('SALES_AMOUNT_TOTAL_ONLY'))
            .get(),

        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("PAYMENT_TYPE", arrayContains: "CARD")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('CARD'))
            .get(),

        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("CARD", isGreaterThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),

        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("CUSTOMER_CATEGORY", isEqualTo: "Corporate Customer")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .count()
            .get(),
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('CASH'))
            .get(),
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .count()
            .get(),
        db
            .collection("STAFF_DETAILS")
            .where("STAFF_JOB_ROLE",
                whereIn: ["Sales Executive", "Salesman", "Driver"])
            .count()
            .get(),
        db
            .collection("CASHIER_SETTLEMENT")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("STAFF_JOB_ROLE",
                whereIn: ["Sales Executive", "Salesman", "Driver"])
            .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
            .count()
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
            .where("RETURN_AMOUNT", isLessThan: 0)
            .aggregate(sum('RETURN_AMOUNT'))
            .get(),
        db
            .collection("SERVICE_AGREEMENTS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
            .where("RETURN_AMOUNT", isLessThan: 0)
            .aggregate(sum('RETURN_AMOUNT'))
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('CREDIT'))
            .get(),

        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .count()
            .get(),
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('COUPON'))
            .get(),
        // Credit Payments Count
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("COUPON", isGreaterThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .aggregate(sum('COUPON_AMOUNT'))
            .get(),
        db
            .collection("BILLS")
            .where("SETTLED_BY", isEqualTo: cashierId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
            .where("COUPON_AMOUNT", isGreaterThan: 0)
            .count()
            .get(),
      ]);

      QuerySnapshot<Map<String, dynamic>> shortageSnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("APPROVAL_STATUS", whereIn: ["PENDING", 'REJECT'])
          .where("TYPE", isEqualTo: "Shortage")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      for (var doc in shortageSnapshot.docs) {
        final data = doc.data();
        List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];

        for (var product in otherProducts) {
          int qty = product["quantity"] ?? 0;
          double price = (product["PRICE"] ?? 0.0).toDouble();
          shortageAmount += price * qty;
          shortageCount += qty;
        }
      }

      QuerySnapshot<Map<String, dynamic>> excessSnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("TYPE", isEqualTo: "Excess")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .get();

      for (var doc in excessSnapshot.docs) {
        final data = doc.data();
        List<dynamic> otherProducts = data["OTHER_PRODUCTS"] ?? [];

        for (var product in otherProducts) {
          int qty = product["quantity"] ?? 0;
          double price = (product["PRICE"] ?? 0.0).toDouble();
          excessAmount += price * qty;
          excessCount += qty;
        }
      }
      QuerySnapshot<Map<String, dynamic>> depositReturnSnapshot = await db
          .collection("SERVICE_AGREEMENTS")
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
          .where("RETURN_AMOUNT", isLessThan: 0)
          .get();
      for (var doc in depositReturnSnapshot.docs) {
        final data = doc.data();

        int bottleCount = 0;

        if (data["FIVE_GALLON_BOTTLE"] != null &&
            data["FIVE_GALLON_BOTTLE"] is Map) {
          var depositValue = data["FIVE_GALLON_BOTTLE"]["DEPOSIT"];
          bottleCount = depositValue is int
              ? depositValue
              : (depositValue is double
                  ? depositValue.toInt()
                  : int.tryParse(depositValue.toString()) ?? 0);
        } else {
          var dsrValue = data["DSR_BOTTLES"];
          bottleCount = dsrValue is int
              ? dsrValue
              : (dsrValue is double
                  ? dsrValue.toInt()
                  : int.tryParse(dsrValue.toString()) ?? 0);
        }

        double depositPrice = 20.0;
        if (data["FIVE_GALLON_BOTTLE"] != null &&
            data["FIVE_GALLON_BOTTLE"] is Map) {
          var priceVal = data["FIVE_GALLON_BOTTLE"]["DEPOSIT_PRICE"];
          if (priceVal != null) {
            double p = priceVal is num
                ? priceVal.toDouble()
                : (double.tryParse(priceVal.toString()) ?? 20.0);
            if (p > 0) {
              depositPrice = p;
            }
          }
        }
        totalDepositReturnBottles += depositPrice * bottleCount;
      }
      final couponBookCountSnapshot = await db
          .collection("BILLS")
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .count()
          .get();
      final couponBookListSnapshot = await db
          .collection("BILLS")
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .get();
      final couponBookAmountSnapshot = await db
          .collection("BILLS")
          .where("SETTLED_BY", isEqualTo: cashierId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startOfDay)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay)
          .aggregate(sum('COUPON_AMOUNT'))
          .get();
      print(totalCouponBookSaleAmount);
      print(totalCouponBookSaleCount);
      totalCouponBookSaleCount = 0;
      totalCouponBookSaleAmount = 0;
      totalCouponsFromData = 0;
      totalCouponBookSaleCount = couponBookCountSnapshot.count ?? 0;

      double totalAmountWithVat = 0.0;
      if (couponBookListSnapshot.docs.isNotEmpty) {
        for (var doc in couponBookListSnapshot.docs) {
          final report = SalesReportModelForSe.fromMap(doc.data());
          final data = doc.data();
          final couponData = data['COUPON_DATA'] as Map<String, dynamic>?;
          if (couponData != null && couponData.isNotEmpty) {
            totalCouponsFromData += couponData.length;
          }
          // Use couponAmountBook directly if available, otherwise calculate from couponData
          double itemAmount = report.couponAmountBook;

          if (itemAmount == 0 && report.couponData.isNotEmpty) {
            // Fallback: calculate from couponData
            final couponMap = Map<String, dynamic>.from(report.couponData);
            double couponSubtotal = 0;
            for (final entry in couponMap.entries) {
              final couponData = Map<String, dynamic>.from(entry.value);
              final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
              final price = (couponData['PRICE'] ?? 0).toDouble();
              couponSubtotal += quantity * price;
            }
            itemAmount = couponSubtotal;
          }

          final String taxCategory =
              (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
                  .toUpperCase();
          final bool isExcluding = taxCategory == 'EXCLUDING';
          final double vatAmount = report.vatAmount;

          if (isExcluding && itemAmount > 0 && vatAmount > 0) {
            totalAmountWithVat += itemAmount + vatAmount;
          } else {
            totalAmountWithVat += itemAmount;
          }
        }
      }

      if (couponBookListSnapshot.docs.isNotEmpty && totalAmountWithVat > 0) {
        totalCouponBookSaleAmount = totalAmountWithVat;
      } else {
        totalCouponBookSaleAmount =
            couponBookAmountSnapshot.getSum('COUPON_AMOUNT') ?? 0;
      }

      totalSalesAmount = results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0;
      totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCorporateCustomers = results[3].getSum('GRAND_TOTAL') ?? 0;
      totalSalesByCorporateCustomersCount = results[4].count ?? 0;
      totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
      totalSalesByCashAmountCount = results[6].count ?? 0;
      totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
      totalPenaltyCount = results[8].count ?? 0;
      totalStaffCount = results[9].count ?? 0;
      totalCompletedStaffCount = results[10].count ?? 0;
      depositReturnedAmount = results[11].getSum('RETURN_AMOUNT') ?? 0;
      depositReturnedCount = results[12].count ?? 0;
      salesByCreditInfo = results[13].getSum('CREDIT') ?? 0;
      salesByCreditCountInfo = results[14].count ?? 0;
      totalSalesCouponAmount = results[15].getSum('COUPON') ?? 0;
      totalSalesCouponCount = results[16].count ?? 0;
      totalCouponBookSaleAmount = results[17].getSum('COUPON_AMOUNT') ?? 0;
      totalCouponBookSaleCount = results[18].count ?? 0;

      double totalReceivedDebug =
          (totalSalesByCashAmount + totalSalesByCardAmount + shortageAmount) -
              depositReturnedAmount.abs();

      debugPrint("==== DEBUG RECEIVED AMOUNT CALCULATION ====");
      debugPrint("totalSalesByCashAmount: $totalSalesAmount");
      debugPrint("totalSalesByCardAmount: $totalSalesByCardAmount");
      debugPrint("shortageAmount: $shortageAmount");
      debugPrint("depositReturnedAmount (abs): ${depositReturnedAmount.abs()}");
      debugPrint("------------------------------------------");
      debugPrint("FINAL totalReceivedDebug: $totalReceivedDebug");
      debugPrint("==========================================");

      notifyListeners();
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      isFetchingSalesReport = false;
    }
  }

  /// pdf and excell downlode ...............

  Future<void> downloadSettlementExcel(BuildContext context) async {
    final bm = Provider.of<BranchManagerProvider>(context, listen: false);
    if (bm.selectedCashierId == null) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("Please select a Cashier"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              )
            ],
          );
        },
      );
      return;
    }

    final excel = Excel.createExcel();
    final sheet = excel['Settlement Report'];

    // Title
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
        'Cashier Settlement Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 16);

    // Date Info
    final dateValue = (bm.displayBMDate == null || bm.displayBMDate == "Today")
        ? DateFormat('dd-MM-yyyy').format(DateTime.now())
        : bm.displayBMDate;

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1)).value =
        'Date: $dateValue';

    // Cashier Info (Staff info removed)
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 2)).value =
        'Cashier Name: ${bm.selectedCashierName ?? ""}';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 3)).value =
        'Cashier ID: ${bm.selectedCashier?.staffEmployeeId ?? ""}';

    // Summary Section
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 5)).value =
        'SUMMARY';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 5))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 6)).value =
        'Total Sales Amount';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 6)).value =
        '${NumberFormat("#,##0.00").format(totalSalesAmount ?? 0)} AED';

    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 7)).value =
        'Total Cash Received';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 7)).value =
        '${NumberFormat("#,##0.00").format(totalSalesByCashAmount ?? 0)} AED';

    double pendingAmount =
        (totalSalesAmount ?? 0) - (totalSalesByCashAmount ?? 0);
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 8)).value =
        'Pending Amount';
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 8)).value =
        '${NumberFormat("#,##0.00").format(pendingAmount)} AED';

    // Detailed Breakdown Section
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 10)).value =
        'DETAILED BREAKDOWN';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 10))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    // Headers
    final headers = ['Payment Type', 'Count', 'Amount (AED)'];
    for (var i = 0; i < headers.length; i++) {
      final cell =
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 11));
      cell.value = headers[i];
      cell.cellStyle =
          CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    // Data rows
    int row = 12;

    // Sales By Cash
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Sales By Cash';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = totalSalesByCashAmountCount ?? 0;
    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value =
        '${NumberFormat("#,##0.00").format(totalSalesByCashAmount ?? 0)}';
    row++;

    // Sales By Credit
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Sales By Credit';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = salesByCreditCountInfo ?? 0;
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
        .value = '${NumberFormat("#,##0.00").format(salesByCreditInfo ?? 0)}';
    row++;

    // Sales By Coupon
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Sales By Coupon';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = totalSalesCouponCount ?? 0;
    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value =
        '${NumberFormat("#,##0.00").format(totalSalesCouponAmount ?? 0)}';
    row++;

    // Sales By Card
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Sales By Card';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = totalCountByCard ?? 0;
    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value =
        '${NumberFormat("#,##0.00").format(totalSalesByCardAmount ?? 0)}';
    row++;

    // Bottle Loss
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Bottle Loss';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = totalPenaltyCount ?? 0;
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
        .value = '${NumberFormat("#,##0.00").format(totalPenalty ?? 0)}';
    row++;

    // Corporate Customers
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Corporate Customers';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = totalSalesByCorporateCustomersCount ?? 0;
    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value =
        '${NumberFormat("#,##0.00").format(totalSalesByCorporateCustomers ?? 0)}';
    row++;

    // Shortage
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Shortage';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = shortageCount ?? 0;
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
        .value = '${NumberFormat("#,##0.00").format(shortageAmount ?? 0)}';
    row++;

    // Excess
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Excess';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = excessCount ?? 0;
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
        .value = '${NumberFormat("#,##0.00").format(excessAmount ?? 0)}';
    row++;

    // // Credit Customers
    // sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
    // 'Credit Customers';
    // sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
    //     salesByCreditCountInfo ?? 0;
    // sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
    // '${NumberFormat("#,##0.00").format(salesByCreditInfo ?? 0)}';
    // row++;

    // Deposit Returned
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
        .value = 'Deposit Returned';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
        .value = depositReturnedCount ?? 0;
    sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
            .value =
        '${NumberFormat("#,##0.00").format(depositReturnedAmount ?? 0)}';
    row++;

    // Auto column width
    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      // if (bytes != null) {
      //   final blob = html.Blob(
      //       [bytes],
      //       'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
      //   );
      //   final url = html.Url.createObjectUrlFromBlob(blob);
      //   final anchor = html.AnchorElement(href: url)
      //     ..setAttribute("download",
      //         "cashier_settlement_${bm.selectedCashierName}_${DateFormat('dd_MM_yyyy').format(bm.selectedBMDate ?? DateTime.now())}.xlsx")
      //     ..style.display = 'none';
      //   html.document.body?.children.add(anchor);
      //   anchor.click();
      //   html.document.body?.children.remove(anchor);
      //   html.Url.revokeObjectUrl(url);
      // }
    } catch (e) {
      print('Error downloading Excel: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating Excel file: $e"),
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> downloadSettlementPDF(BuildContext context) async {
    final bm = Provider.of<BranchManagerProvider>(context, listen: false);
    if (bm.selectedCashierId == null) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Attention"),
            content: Text("Please select a Cashier"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              )
            ],
          );
        },
      );
      return;
    }

    final pdf = pw.Document();
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            // Title
            pw.Header(
              level: 0,
              child: pw.Text(
                'Cashier Settlement Report',
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),

            // Date Info
            pw.Text(
                'Date: ${bm.displayBMDate == "Today" || bm.displayBMDate == null ? DateFormat('dd-MM-yyyy').format(DateTime.now()) : bm.displayBMDate}'),

            // Cashier Info (Staff info removed)
            pw.Text('Cashier Name: ${bm.selectedCashierName ?? ""}'),
            pw.Text('Cashier ID: ${bm.selectedCashier?.staffEmployeeId ?? ""}'),

            // Summary Section
            pw.SizedBox(height: 20),
            pw.Text(
              'SUMMARY',
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),

            // Summary Table
            pw.Table(
              border: pw.TableBorder.all(),
              columnWidths: {
                0: pw.FlexColumnWidth(3),
                1: pw.FlexColumnWidth(2),
              },
              children: [
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Total Sales Amount'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesAmount ?? 0)} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Total Cash Received'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesByCashAmount ?? 0)} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Pending Amount'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format((totalSalesAmount ?? 0) - (totalSalesByCashAmount ?? 0))} AED',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Detailed Breakdown Section
            pw.SizedBox(height: 20),
            pw.Text(
              'DETAILED BREAKDOWN',
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),

            // Breakdown Table
            pw.Table(
              border: pw.TableBorder.all(),
              columnWidths: {
                0: pw.FlexColumnWidth(4),
                1: pw.FlexColumnWidth(1),
                2: pw.FlexColumnWidth(2),
              },
              children: [
                // Header
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColors.grey300),
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Payment Type',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Count',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        'Amount (AED)',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Cash
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Cash'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalSalesByCashAmountCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesByCashAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Credit
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Credit'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${salesByCreditCountInfo ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(salesByCreditInfo ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Coupon
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Coupon'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalSalesCouponCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesCouponAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Sales By Card
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Sales By Card'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalCountByCard ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesByCardAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Bottle Loss
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Bottle Loss'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalPenaltyCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalPenalty ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Corporate Customers
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Corporate Customers'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${totalSalesByCorporateCustomersCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(totalSalesByCorporateCustomers ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Shortage
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Shortage'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${shortageCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(shortageAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // Excess
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Excess'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${excessCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(excessAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),

                // // Credit Customers
                // pw.TableRow(
                //   children: [
                //     pw.Padding(
                //       padding: pw.EdgeInsets.all(8),
                //       child: pw.Text('Credit Customers'),
                //     ),
                //     pw.Padding(
                //       padding: pw.EdgeInsets.all(8),
                //       child: pw.Text(
                //         '${totalCreditCustomerCount ?? 0}',
                //         textAlign: pw.TextAlign.center,
                //       ),
                //     ),
                //     pw.Padding(
                //       padding: pw.EdgeInsets.all(8),
                //       child: pw.Text(
                //         '${NumberFormat("#,##0.00").format(totalCreditCustomerAmount ?? 0)}',
                //         textAlign: pw.TextAlign.right,
                //       ),
                //     ),
                //   ],
                // ),

                // Deposit Returned
                pw.TableRow(
                  children: [
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text('Deposit Returned'),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${depositReturnedCount ?? 0}',
                        textAlign: pw.TextAlign.center,
                      ),
                    ),
                    pw.Padding(
                      padding: pw.EdgeInsets.all(8),
                      child: pw.Text(
                        '${NumberFormat("#,##0.00").format(depositReturnedAmount ?? 0)}',
                        textAlign: pw.TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ],
            )
          ];
        },
      ),
    );

    try {
      final bytes = await pdf.save();
      // final blob = html.Blob([bytes], 'application/pdf');
      // final url = html.Url.createObjectUrlFromBlob(blob);
      //
      // final anchor = html.AnchorElement(href: url)
      //   ..setAttribute("download",
      //       "cashier_settlement_${bm.selectedCashierName}_${DateFormat('dd_MM_yyyy').format(bm.selectedBMDate ?? DateTime.now())}.pdf")
      //   ..style.display = 'none';
      //
      // html.document.body?.children.add(anchor);
      // anchor.click();
      // html.document.body?.children.remove(anchor);
      // html.Url.revokeObjectUrl(url);
    } catch (e) {
      print('Error generating PDF: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error generating PDF: $e"),
          duration: Duration(seconds: 5),
        ),
      );
    }
  }

  void safeNotifyListeners() {
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    } catch (e) {
      notifyListeners();
    }
  }

  bool isExcelLoadingFM = false;
  bool isCashSheetExcelLoadingFM = false;
  List<Map<String, dynamic>> fmRegionSalesCashSheetSummaryRows = [];
  Map<String, double> fmRegionSalesCashSheetSummaryTotals = {};
  List<String> fmRegionSalesCashSheetExecutiveStaffNames = [];
  List<Map<String, dynamic>> fmRegionSalesCashSheetExecutiveStaffRows = [];

  Future<void> downloadFinanceManagerHomeDetailsExcel(
      BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadFinanceManagerHomeDetailsExcel',
    );
    print("🔥 [FM Telemetry] downloadFinanceManagerHomeDetailsExcel started");
    try {
      isExcelLoadingFM = true;
      safeNotifyListeners();

      final regionId = selectedRegionId;
      if (regionId == null || regionId.isEmpty || regionId == 'All') {
        isExcelLoadingFM = false;
        safeNotifyListeners();
        return;
      }

      final data =
          await _prepareFinanceManagerHomeDetailsData(context, regionId);

      if (data != null) {
        await HeadCashierHomeDetailsExcelService()
            .generateHeadCashierHomeDetailsExcel(
          dateText: data['dateText'],
          priceHeaders: data['priceHeaders'],
          couponHeaders: data['couponHeaders'],
          couponBookHeaders: data['couponBookHeaders'],
          focHeaders: data['focHeaders'],
          productHeaders: data['productHeaders'],
          dataRows: data['dataRows'],
          columnTotals: data['columnTotals'],
        );
        print(
            "✅ [FM Telemetry] downloadFinanceManagerHomeDetailsExcel completed");
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print(
          "❌ [FM Telemetry] Error downloading Finance Manager Home Details Excel: $e");
    } finally {
      isExcelLoadingFM = false;
      safeNotifyListeners();
      session.end();
    }
  }

  Future<void> downloadGeneralManagerHomeDetailsExcel(
      BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadGeneralManagerHomeDetailsExcel',
    );
    print("🔥 [FM Telemetry] downloadGeneralManagerHomeDetailsExcel started");
    try {
      isExcelLoadingFM = true;
      safeNotifyListeners();

      final regionId = selectedRegionId;
      if (regionId == null || regionId.isEmpty || regionId == 'All') {
        isExcelLoadingFM = false;
        safeNotifyListeners();
        return;
      }

      final data =
          await _prepareGeneralManagerHomeDetailsData(context, regionId);

      if (data != null) {
        final dashScreenPro =
            Provider.of<DashboardScreenProvider>(context, listen: false);
        final dateStr =
            DateFormat('dd-MM-yyyy').format(dashScreenPro.selectedDate);
        await HeadCashierHomeDetailsExcelService()
            .generateHeadCashierHomeDetailsExcel(
          dateText: data['dateText'],
          priceHeaders: data['priceHeaders'],
          couponHeaders: data['couponHeaders'],
          couponBookHeaders: data['couponBookHeaders'],
          focHeaders: data['focHeaders'],
          productHeaders: data['productHeaders'],
          dataRows: data['dataRows'],
          columnTotals: data['columnTotals'],
          customFileName: "General_Manager_Total_Sales_$dateStr.xlsx",
        );
        print(
            "✅ [FM Telemetry] downloadGeneralManagerHomeDetailsExcel completed");
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print(
          "❌ [FM Telemetry] Error downloading General Manager Home Details Excel: $e");
    } finally {
      isExcelLoadingFM = false;
      safeNotifyListeners();
      session.end();
    }
  }

  Future<Map<String, dynamic>?> _prepareFinanceManagerHomeDetailsData(
      BuildContext context, String regionId) async {
    final dashScreenPro =
        Provider.of<DashboardScreenProvider>(context, listen: false);
    DateTime start =
        dashScreenPro.startCreditHeadDate ?? dashScreenPro.selectedDate;
    DateTime end = dashScreenPro.endCreditHeadDate ?? start;
    return _prepareHomeDetailsDataInternal(context, regionId, start, end);
  }

  Future<Map<String, dynamic>?> _prepareGeneralManagerHomeDetailsData(
      BuildContext context, String regionId) async {
    final dashScreenPro =
        Provider.of<DashboardScreenProvider>(context, listen: false);
    DateTime start = dashScreenPro.selectedDate;
    DateTime end = start;
    return _prepareHomeDetailsDataInternal(context, regionId, start, end);
  }

  Future<Map<String, dynamic>?> _prepareHomeDetailsDataInternal(
      BuildContext context,
      String regionId,
      DateTime start,
      DateTime end) async {
    try {
      start = DateTime(start.year, start.month, start.day, 0, 0, 0);
      end = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);

      final dateText =
          "${DateFormat('dd/MM/yyyy').format(start)} - ${DateFormat('dd/MM/yyyy').format(end)}";

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      final startStr = formatter.format(start);
      final endStr = formatter.format(end);

      var billsQueryStr = db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr);

      var lostQueryStr = db
          .collection('SERVICE_AGREEMENTS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("AGREEMENT_TYPE", isEqualTo: "LOST")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr);

      var billsQueryTime = db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE",
              isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: Timestamp.fromDate(end));

      var lostQueryTime = db
          .collection('SERVICE_AGREEMENTS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("AGREEMENT_TYPE", isEqualTo: "LOST")
          .where("ADDED_BY_DATE",
              isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: Timestamp.fromDate(end));

      final results = await Future.wait([
        billsQueryStr.get(),
        billsQueryTime.get(),
        lostQueryStr.get(),
        lostQueryTime.get(),
      ]);

      final Map<String, QueryDocumentSnapshot<Map<String, dynamic>>>
          uniqueBills = {};
      for (var doc in results[0].docs) uniqueBills[doc.id] = doc;
      for (var doc in results[1].docs) uniqueBills[doc.id] = doc;

      final Map<String, QueryDocumentSnapshot<Map<String, dynamic>>>
          uniqueLost = {};
      for (var doc in results[2].docs) uniqueLost[doc.id] = doc;
      for (var doc in results[3].docs) uniqueLost[doc.id] = doc;

      final billsDocs = uniqueBills.values.toList();
      final lostDocs = uniqueLost.values.toList();

      final staffSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .get();

      Map<String, Map<String, String>> staffIdToInfo = {};
      Map<String, List<String>> staffIdToRoutes = {};
      Map<String, String> routeExecutiveMap = {};

      List<String> salesExecutives = [];

      for (var doc in staffSnapshot.docs) {
        final d = doc.data();
        final sid = d['STAFF_ID']?.toString() ?? '';
        final sname = d['STAFF_NAME']?.toString() ?? '';
        final role = d['STAFF_JOB_ROLE']?.toString() ?? '';
        final routes = (d['STAFF_ROUTE'] ?? []) as List;
        if (sid.isNotEmpty) {
          staffIdToInfo[sid] = {
            'name': sname,
            'role': role,
          };
          staffIdToRoutes[sid] = routes.map((e) => e.toString()).toList();
          if (role == 'Sales Executive') {
            for (var r in routes) {
              routeExecutiveMap[r.toString()] = sname;
            }
            if (sname.isNotEmpty) salesExecutives.add(sname);
          }
        }
      }

      Map<String, Map<String, dynamic>> routeData = {};
      Map<String, Map<String, dynamic>> staffData = {};
      Set<String> allPrices = {};
      Set<String> allCoupons = {};
      Set<String> allCouponBookHeaders = {};
      Set<String> allProducts = {};

      void ensureRoute(String route) {
        if (!routeData.containsKey(route)) {
          routeData[route] = {
            'name': route,
            'executiveName': routeExecutiveMap[route] ?? '',
            'prices': <String, double>{},
            'total': 0.0,
            'coupons': <String, Map<String, double>>{},
            'couponBooks': <String, Map<String, double>>{},
            'foc': <String, double>{'OTHER FOC': 0.0, 'M-FOC': 0.0},
            'products': <String, Map<String, double>>{},
            'depositQty': 0.0,
            'depositAmount': 0.0,
            'lossChargesQty': 0.0,
            'lossChargesAmnt': 0.0,
            'totalSalesAmount': 0.0,
            'drivers': <String>{},
            'salesmen': <String>{},
          };
        }
      }

      void ensureStaff(String staffName) {
        if (!staffData.containsKey(staffName)) {
          staffData[staffName] = {
            'name': staffName,
            'prices': <String, double>{},
            'total': 0.0,
            'coupons': <String, Map<String, double>>{},
            'couponBooks': <String, Map<String, double>>{},
            'foc': <String, double>{'OTHER FOC': 0.0, 'M-FOC': 0.0},
            'products': <String, Map<String, double>>{},
            'depositQty': 0.0,
            'depositAmount': 0.0,
            'lossChargesQty': 0.0,
            'lossChargesAmnt': 0.0,
            'totalSalesAmount': 0.0,
          };
        }
      }

      for (var execName in salesExecutives) {
        ensureStaff(execName);
      }

      String getStaffKey(Map<String, dynamic> docData) {
        final addedById = docData['ADDED_BY_ID']?.toString().trim() ?? '';
        if (addedById.isNotEmpty && staffIdToInfo.containsKey(addedById)) {
          final info = staffIdToInfo[addedById]!;
          final name = info['name'] ?? '';
          final role = info['role'] ?? '';
          if (role.isNotEmpty) {
            return '$name ($role)';
          }
          return name;
        }
        final addedByName = docData['ADDED_BY_NAME']?.toString().trim() ?? '';
        if (addedByName.isNotEmpty) {
          return addedByName;
        }
        final route = docData['ROUTE_NUMBER']?.toString().trim() ?? 'N/A';
        final staticExec = routeExecutiveMap[route] ?? '';
        if (staticExec.isNotEmpty) {
          return staticExec;
        }
        return 'Unknown Staff';
      }

      void accumulateLostDoc(
          Map<String, dynamic> entry, Map<String, dynamic> data) {
        final agreementType = data["AGREEMENT_TYPE"] ?? "";
        final List<dynamic> agreements = data["AGREEMENTS"] != null
            ? List<dynamic>.from(data["AGREEMENTS"])
            : [];
        bool isCancelled = agreements.contains("CANCELLED");
        bool isLost = agreements.contains("LOST");

        if (agreementType == "LOST" &&
            data["APPROVED_CREDIT_CUSTOMER"] == "APPROVED") {
          double totalQty = 0;
          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null &&
                    (fg["DEPOSIT_PRICE"] as num).toDouble() > 0)
                ? (fg["DEPOSIT_PRICE"] as num).toDouble()
                : 20.0;
            totalQty += (fg["TOTAL_COUNT"] ?? 0).toInt().toDouble();
          }
          if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
            final pm = Map<String, dynamic>.from(data["PRODUCTS"]);
            pm.forEach((k, v) {
              if (v is Map) totalQty += (v["QUANTITY"] ?? 0).toDouble();
            });
          }
          double amount = (data["TOTAL_PRICE"] ?? 0).toDouble();
          entry['lossChargesQty'] =
              (entry['lossChargesQty'] as double) + totalQty;
          entry['lossChargesAmnt'] =
              (entry['lossChargesAmnt'] as double) + amount;
          entry['totalSalesAmount'] =
              (entry['totalSalesAmount'] as double) + amount;
          return;
        }

        if (agreementType == "LOST" && isCancelled && isLost) {
          double totalQty = 0;
          if (data.containsKey("FOC_BOTTLES"))
            totalQty += (data["FOC_BOTTLES"] ?? 0).toDouble();
          if (data.containsKey("FIVE_GALLON_BOTTLE")) {
            final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
            final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null &&
                    (fg["DEPOSIT_PRICE"] as num).toDouble() > 0)
                ? (fg["DEPOSIT_PRICE"] as num).toDouble()
                : 20.0;
            final totalCount = (fg["TOTAL_COUNT"] ?? 0).toInt();
            final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
            final mainQty = totalCount - depositCount;
            if (depositCount > 0) totalQty += depositCount;
            if (mainQty > 0) totalQty += totalCount;
          }
          if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
            final pm = Map<String, dynamic>.from(data["PRODUCTS"]);
            pm.forEach((k, v) {
              if (v is Map) totalQty += (v["QUANTITY"] ?? 0).toDouble();
            });
          }
          double amount = (data["TOTAL_PRICE"] ?? 0).toDouble();
          entry['lossChargesQty'] =
              (entry['lossChargesQty'] as double) + totalQty;
          entry['lossChargesAmnt'] =
              (entry['lossChargesAmnt'] as double) + amount;
          entry['totalSalesAmount'] =
              (entry['totalSalesAmount'] as double) + amount;
          return;
        }

        if (agreementType == "CANCEL" || (isCancelled && isLost)) return;

        double totalQty = 0;
        if (data.containsKey("FOC_BOTTLES"))
          totalQty += (data["FOC_BOTTLES"] ?? 0).toDouble();
        if (data.containsKey("M_FOC_BOTTLES"))
          totalQty += (data["M_FOC_BOTTLES"] ?? 0).toDouble();
        if (data.containsKey("FIVE_GALLON_BOTTLE")) {
          final fg = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final double docDepositPrice = (fg["DEPOSIT_PRICE"] != null &&
                  (fg["DEPOSIT_PRICE"] as num).toDouble() > 0)
              ? (fg["DEPOSIT_PRICE"] as num).toDouble()
              : 20.0;
          final totalCount = (fg["TOTAL_COUNT"] ?? 0).toInt();
          final depositCount = (fg["DEPOSIT"] ?? 0).toInt();
          final mainQty = totalCount - depositCount;
          final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
          if (depositCount > 0) totalQty += depositCount;
          if (mainQty > 0 && agreementType == "LOST") totalQty += totalCount;
          if (filled > 0) totalQty += filled;
        } else {
          final filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
          if (filled > 0) totalQty += filled;
        }
        if (data.containsKey("PRODUCTS") && data["PRODUCTS"] is Map) {
          final pm = Map<String, dynamic>.from(data["PRODUCTS"]);
          pm.forEach((k, v) {
            if (v is Map) {
              final prod = Map<String, dynamic>.from(v);
              final plan = prod["PLAN"] ?? "";
              final category = prod["CATEGORY"] ?? "";
              final pAg = prod["AGREEMENT_TYPE"] ?? "";
              if (!((category == "Accessories" && plan == "Facility") &&
                  (pAg == "NEW" || pAg == "EXTRA"))) {
                totalQty += (prod["QUANTITY"] ?? 0).toDouble();
              }
            }
          });
        }
        if (data["COUPON_DATA"] != null && data["COUPON_DATA"] is Map) {
          final cm = Map<String, dynamic>.from(data["COUPON_DATA"]);
          cm.forEach((k, v) {
            if (v is Map) totalQty += (v["QUANTITY"] ?? 0).toDouble();
          });
        }
        double amount = (data["TOTAL_PRICE"] ?? 0).toDouble();
        entry['lossChargesQty'] =
            (entry['lossChargesQty'] as double) + totalQty;
        entry['lossChargesAmnt'] =
            (entry['lossChargesAmnt'] as double) + amount;
        entry['totalSalesAmount'] =
            (entry['totalSalesAmount'] as double) + amount;
      }

      void accumulateBillDoc(
          Map<String, dynamic> entry, Map<String, dynamic> data) {
        double filled = (data["FILLED_FIVE_GALLON_BOTTLE"] ?? 0).toDouble();
        double couponCount = (data["COUPON_COUNT"] ?? 0).toDouble();
        double netFilled = filled - couponCount;
        if (netFilled > 0) {
          final double price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
          String priceKey =
              price % 1 == 0 ? price.toInt().toString() : price.toString();
          allPrices.add(priceKey);
          var prices = entry['prices'] as Map<String, double>;
          prices[priceKey] = (prices[priceKey] ?? 0) + netFilled;
          entry['total'] = (entry['total'] as double) + netFilled;
          entry['totalSalesAmount'] =
              (entry['totalSalesAmount'] as double) + (netFilled * price);
        }

        if (data.containsKey("COUPON_DETAILS") &&
            data["COUPON_DETAILS"] is List) {
          final List details = data["COUPON_DETAILS"];
          for (var cDoc in details) {
            if (cDoc is! Map) continue;
            final cData = Map<String, dynamic>.from(cDoc);
            final couponName = (cData["coupon_name"] ?? "").toString().trim();
            final int qty = (cData["redeemed_count"] ?? 0);
            if (couponName.isNotEmpty && qty > 0) {
              allCoupons.add(couponName);
              var coupons =
                  entry['coupons'] as Map<String, Map<String, double>>;
              coupons.putIfAbsent(couponName, () => {'QTY': 0.0, 'AMT': 0.0});
              double leafPrice =
                  double.tryParse(cData["leaf_price"]?.toString() ?? "0") ??
                      0.0;
              double totalAmt =
                  double.tryParse(cData["total_amount"]?.toString() ?? "0") ??
                      (leafPrice * qty);
              coupons[couponName]!['QTY'] = coupons[couponName]!['QTY']! + qty;
              coupons[couponName]!['AMT'] =
                  coupons[couponName]!['AMT']! + totalAmt;
            }
          }
        } else if (data.containsKey("COUPON_DATA") &&
            data["COUPON_DATA"] is Map) {
          final cMap = Map<String, dynamic>.from(data["COUPON_DATA"]);
          for (var cEntry in cMap.entries) {
            final cData = Map<String, dynamic>.from(cEntry.value);
            final couponName = (cData["NAME"] ?? "").toString().trim();
            final double qty = (cData["QUANTITY"] ?? 0).toDouble();
            if (couponName.isNotEmpty && qty > 0) {
              allCoupons.add(couponName);
              var coupons =
                  entry['coupons'] as Map<String, Map<String, double>>;
              coupons.putIfAbsent(couponName, () => {'QTY': 0.0, 'AMT': 0.0});
              double price =
                  double.tryParse(cData["PRICE"]?.toString() ?? "0") ?? 0.0;
              double totalAmt = double.tryParse(
                      cData["COUPON_VAT_AMOUNT_TOTAL"]?.toString() ?? "0") ??
                  (price * qty);
              coupons[couponName]!['QTY'] = coupons[couponName]!['QTY']! + qty;
              coupons[couponName]!['AMT'] =
                  coupons[couponName]!['AMT']! + totalAmt;
            }
          }
        } else if (couponCount > 0) {
          String couponName = (data["COUPON_NAME"] ?? "").toString().trim();
          if (couponName.isEmpty) couponName = "Coupon";
          allCoupons.add(couponName);
          var coupons = entry['coupons'] as Map<String, Map<String, double>>;
          coupons.putIfAbsent(couponName, () => {'QTY': 0.0, 'AMT': 0.0});
          double price = (data["CUSTOMER_PRICE"] ?? 0).toDouble();
          coupons[couponName]!['QTY'] =
              coupons[couponName]!['QTY']! + couponCount;
          coupons[couponName]!['AMT'] =
              coupons[couponName]!['AMT']! + (couponCount * price);
        }

        if (data['COUPON_DATA'] != null && data['COUPON_DATA'] is Map) {
          final cbMap = data['COUPON_DATA'] as Map<String, dynamic>;
          for (var cbEntry in cbMap.entries) {
            final cbItem = cbEntry.value;
            if (cbItem is Map<String, dynamic>) {
              String name = (cbItem['NAME'] ?? "").toString().trim();
              double price = double.tryParse(((cbItem['PRICE'] ??
                          cbItem['OFFER_PRICE'] ??
                          cbItem['OFFER'] ??
                          0))
                      .toString()) ??
                  0.0;
              if (name.isNotEmpty && price > 0) {
                String header = "${name[0].toUpperCase()} - ${price.toInt()}";
                allCouponBookHeaders.add(header);
                var couponBooks =
                    entry['couponBooks'] as Map<String, Map<String, double>>;
                couponBooks.putIfAbsent(header, () => {'QTY': 0.0, 'AMT': 0.0});
                double qty = (cbItem['QUANTITY'] ?? 1).toDouble();
                couponBooks[header]!['QTY'] =
                    couponBooks[header]!['QTY']! + qty;
                couponBooks[header]!['AMT'] =
                    couponBooks[header]!['AMT']! + (qty * price);
              }
            }
          }
        }

        double foc = (data["FOC_BOTTLES"] ?? 0).toDouble();
        double mFoc = (data["M_FOC_BOTTLES"] ?? 0).toDouble();
        if (foc > 0 || mFoc > 0) {
          var focMap = entry['foc'] as Map<String, double>;
          focMap['OTHER FOC'] = (focMap['OTHER FOC'] ?? 0) + foc;
          focMap['M-FOC'] = (focMap['M-FOC'] ?? 0) + mFoc;
        }

        if (data["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
          final bData = Map<String, dynamic>.from(data["FIVE_GALLON_BOTTLE"]);
          final agType = (data["AGREEMENT_TYPE"] ?? "").toString();
          if (agType == "NEW" || agType == "EXTRA") {
            double dep = (bData["DEPOSIT"] ?? 0).toDouble();
            double dPrice = (bData["DEPOSIT_PRICE"] ?? 0).toDouble();
            if (dep > 0) {
              entry['depositQty'] = (entry['depositQty'] as double) + dep;
              entry['depositAmount'] =
                  (entry['depositAmount'] as double) + (dep * dPrice);
            }
          }
        }

        if (data.containsKey("PRODUCTS") && data['PRODUCTS'] is Map) {
          final pMap = Map<String, dynamic>.from(data['PRODUCTS']);
          pMap.forEach((k, v) {
            if (v is Map) {
              final prod = Map<String, dynamic>.from(v);
              final agreement = (prod["AGREEMENT_TYPE"] ?? "").toString();
              if (agreement == "NEW" ||
                  agreement == "EXTRA" ||
                  agreement == "NIL") {
                final name =
                    (prod["NAME"] ?? "").toString().trim().toUpperCase();
                double qty = (prod["QUANTITY"] ?? 0).toDouble();
                double vatAmount =
                    (prod["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0).toDouble();
                entry['totalSalesAmount'] =
                    (entry['totalSalesAmount'] as double) + vatAmount;
                if (name.isNotEmpty && qty > 0) {
                  allProducts.add(name);
                  var prods =
                      entry['products'] as Map<String, Map<String, double>>;
                  prods.putIfAbsent(name, () => {'QTY': 0.0, 'AMT': 0.0});
                  prods[name]!['QTY'] = prods[name]!['QTY']! + qty;
                  prods[name]!['AMT'] = prods[name]!['AMT']! + vatAmount;
                }
              }
            }
          });
        }
      }

      final routesSnapshot = await db
          .collection("ROUTES")
          .where("REGION_ID", isEqualTo: regionId)
          .get();
      final routeList = routesSnapshot.docs
          .map((doc) => doc.data()["ROUTE_NO"]?.toString().trim() ?? '')
          .where((r) => r.isNotEmpty)
          .toList();

      for (var route in routeList) {
        ensureRoute(route);
      }

      for (var doc in lostDocs) {
        final data = doc.data();
        final String route = data['ROUTE_NUMBER']?.toString() ?? 'N/A';
        final addedById = data['ADDED_BY_ID']?.toString().trim() ?? '';

        bool isSalesExecutive = false;
        String name = '';
        if (addedById.isNotEmpty && staffIdToInfo.containsKey(addedById)) {
          final info = staffIdToInfo[addedById]!;
          final role = info['role'] ?? '';
          name = info['name'] ?? '';
          if (role == 'Sales Executive') {
            isSalesExecutive = true;
          }
        }

        if (isSalesExecutive) {
          ensureStaff(name);
          accumulateLostDoc(staffData[name]!, data);
        } else {
          ensureRoute(route);
          accumulateLostDoc(routeData[route]!, data);
          if (addedById.isNotEmpty && staffIdToInfo.containsKey(addedById)) {
            final info = staffIdToInfo[addedById]!;
            final role = info['role'] ?? '';
            if (role == 'Driver') {
              (routeData[route]!['drivers'] as Set<String>).add(name);
            } else if (role == 'Salesman') {
              (routeData[route]!['salesmen'] as Set<String>).add(name);
            }
          }
        }
      }

      for (var doc in billsDocs) {
        final data = doc.data();
        final String route = data['ROUTE_NUMBER']?.toString() ?? 'N/A';
        final addedById = data['ADDED_BY_ID']?.toString().trim() ?? '';

        bool isSalesExecutive = false;
        String name = '';
        if (addedById.isNotEmpty && staffIdToInfo.containsKey(addedById)) {
          final info = staffIdToInfo[addedById]!;
          final role = info['role'] ?? '';
          name = info['name'] ?? '';
          if (role == 'Sales Executive') {
            isSalesExecutive = true;
          }
        }

        if (isSalesExecutive) {
          ensureStaff(name);
          accumulateBillDoc(staffData[name]!, data);
        } else {
          ensureRoute(route);
          accumulateBillDoc(routeData[route]!, data);
          if (addedById.isNotEmpty && staffIdToInfo.containsKey(addedById)) {
            final info = staffIdToInfo[addedById]!;
            final role = info['role'] ?? '';
            if (role == 'Driver') {
              (routeData[route]!['drivers'] as Set<String>).add(name);
            } else if (role == 'Salesman') {
              (routeData[route]!['salesmen'] as Set<String>).add(name);
            }
          }
        }
      }

      // ---- Sort headers ----
      List<String> sortedPrices = allPrices.toList()
        ..sort((a, b) => double.parse(b).compareTo(double.parse(a)));
      List<String> sortedCoupons = allCoupons.toList()..sort();
      List<String> sortedCouponBookHeaders = allCouponBookHeaders.toList()
        ..sort();
      List<String> sortedProductHeaders = allProducts.toList()..sort();
      List<String> focHeaders = ['OTHER FOC', 'M-FOC'];

      // ---- Column totals ----
      Map<String, double> colTotals = {
        'total': 0,
        'DEPOSIT_QTY': 0,
        'DEPOSIT_AMNT': 0,
        'LOSS_QTY': 0,
        'LOSS_AMNT': 0,
        'TOTAL_SALES': 0,
      };
      for (var p in sortedPrices) {
        colTotals['${p}_QTY'] = 0;
        colTotals['${p}_AMT'] = 0;
      }
      for (var c in sortedCoupons) {
        colTotals['${c}_QTY'] = 0;
        colTotals['${c}_AMT'] = 0;
      }
      for (var cb in sortedCouponBookHeaders) {
        colTotals['${cb}_QTY'] = 0;
        colTotals['${cb}_AMT'] = 0;
      }
      for (var f in focHeaders) colTotals[f] = 0;
      for (var prod in sortedProductHeaders) {
        colTotals['${prod}_QTY'] = 0;
        colTotals['${prod}_AMT'] = 0;
      }

      // ---- Build data rows (sorted by route first, then staff name) ----
      List<Map<String, dynamic>> finalRows = [];
      List<String> sortedRoutes = routeData.keys.toList()..sort();

      for (var route in sortedRoutes) {
        var entry = routeData[route]!;

        String displayName = route;

        Map<String, dynamic> row = {
          'name': displayName,
          'total': entry['total'],
        };
        colTotals['total'] = colTotals['total']! + (entry['total'] as double);

        // 5 Gallon prices
        Map<String, double> prices = entry['prices'] as Map<String, double>;
        double total5GallonAmt = 0.0;
        for (var p in sortedPrices) {
          double qty = prices[p] ?? 0;
          double numPrice = double.tryParse(p) ?? 0.0;
          double amt = qty * numPrice;
          row['${p}_QTY'] = qty;
          row['${p}_AMT'] = amt;
          colTotals['${p}_QTY'] = colTotals['${p}_QTY']! + qty;
          colTotals['${p}_AMT'] = colTotals['${p}_AMT']! + amt;
          total5GallonAmt += amt;
        }

        // Coupons
        Map<String, Map<String, double>> coupons =
            (entry['coupons'] as Map<String, Map<String, double>>?) ?? {};
        for (var c in sortedCoupons) {
          double qty = coupons[c]?['QTY'] ?? 0;
          double amt = coupons[c]?['AMT'] ?? 0;
          row['${c}_QTY'] = qty;
          row['${c}_AMT'] = amt;
          colTotals['${c}_QTY'] = colTotals['${c}_QTY']! + qty;
          colTotals['${c}_AMT'] = colTotals['${c}_AMT']! + amt;
        }

        // Coupon Books
        Map<String, Map<String, double>> couponBooks =
            (entry['couponBooks'] as Map<String, Map<String, double>>?) ?? {};
        double totalCBAmt = 0.0;
        for (var cb in sortedCouponBookHeaders) {
          double qty = couponBooks[cb]?['QTY'] ?? 0;
          double amt = couponBooks[cb]?['AMT'] ?? 0;
          row['${cb}_QTY'] = qty;
          row['${cb}_AMT'] = amt;
          colTotals['${cb}_QTY'] = colTotals['${cb}_QTY']! + qty;
          colTotals['${cb}_AMT'] = colTotals['${cb}_AMT']! + amt;
          totalCBAmt += amt;
        }

        // FOC
        Map<String, double> focs = (entry['foc'] as Map<String, double>?) ?? {};
        for (var f in focHeaders) {
          double val = focs[f] ?? 0;
          row[f] = val;
          colTotals[f] = colTotals[f]! + val;
        }

        // Products
        Map<String, Map<String, double>> prods =
            (entry['products'] as Map<String, Map<String, double>>?) ?? {};
        double totalProductsAmt = 0.0;
        for (var prod in sortedProductHeaders) {
          double qty = prods[prod]?['QTY'] ?? 0;
          double amt = prods[prod]?['AMT'] ?? 0;
          row['${prod}_QTY'] = qty;
          row['${prod}_AMT'] = amt;
          colTotals['${prod}_QTY'] = colTotals['${prod}_QTY']! + qty;
          colTotals['${prod}_AMT'] = colTotals['${prod}_AMT']! + amt;
          totalProductsAmt += amt;
        }

        // Deposit
        double depQty = (entry['depositQty'] as double?) ?? 0;
        double depAmt = (entry['depositAmount'] as double?) ?? 0;
        row['DEPOSIT_QTY'] = depQty;
        row['DEPOSIT_AMNT'] = depAmt;
        colTotals['DEPOSIT_QTY'] = colTotals['DEPOSIT_QTY']! + depQty;
        colTotals['DEPOSIT_AMNT'] = colTotals['DEPOSIT_AMNT']! + depAmt;

        // Loss Charges
        double lossQty = (entry['lossChargesQty'] as double?) ?? 0;
        double lossAmt = (entry['lossChargesAmnt'] as double?) ?? 0;
        row['LOSS_QTY'] = lossQty;
        row['LOSS_AMNT'] = lossAmt;
        colTotals['LOSS_QTY'] = colTotals['LOSS_QTY']! + lossQty;
        colTotals['LOSS_AMNT'] = colTotals['LOSS_AMNT']! + lossAmt;

        // Total Sales
        double finalTotal =
            total5GallonAmt + totalCBAmt + depAmt + lossAmt + totalProductsAmt;
        row['TOTAL_SALES'] = finalTotal;
        colTotals['TOTAL_SALES'] = colTotals['TOTAL_SALES']! + finalTotal;

        finalRows.add(row);
      }

      List<String> sortedStaff = staffData.keys.toList()..sort();
      for (var staff in sortedStaff) {
        var sa = staffData[staff]!;
        Map<String, dynamic> row = {
          'name': sa['name'],
          'isBold': true,
          'total': sa['total'],
        };
        colTotals['total'] = colTotals['total']! + (sa['total'] as double);

        // 5 Gallon prices
        Map<String, double> prices = sa['prices'] as Map<String, double>;
        double total5GallonAmt = 0.0;
        for (var p in sortedPrices) {
          double qty = prices[p] ?? 0;
          double numPrice = double.tryParse(p) ?? 0.0;
          double amt = qty * numPrice;
          row['${p}_QTY'] = qty;
          row['${p}_AMT'] = amt;
          colTotals['${p}_QTY'] = colTotals['${p}_QTY']! + qty;
          colTotals['${p}_AMT'] = colTotals['${p}_AMT']! + amt;
          total5GallonAmt += amt;
        }

        // Coupons
        Map<String, Map<String, double>> coupons =
            (sa['coupons'] as Map<String, Map<String, double>>?) ?? {};
        for (var c in sortedCoupons) {
          double qty = coupons[c]?['QTY'] ?? 0;
          double amt = coupons[c]?['AMT'] ?? 0;
          row['${c}_QTY'] = qty;
          row['${c}_AMT'] = amt;
          colTotals['${c}_QTY'] = colTotals['${c}_QTY']! + qty;
          colTotals['${c}_AMT'] = colTotals['${c}_AMT']! + amt;
        }

        // Coupon Books
        Map<String, Map<String, double>> couponBooks =
            (sa['couponBooks'] as Map<String, Map<String, double>>?) ?? {};
        double totalCBAmt = 0.0;
        for (var cb in sortedCouponBookHeaders) {
          double qty = couponBooks[cb]?['QTY'] ?? 0;
          double amt = couponBooks[cb]?['AMT'] ?? 0;
          row['${cb}_QTY'] = qty;
          row['${cb}_AMT'] = amt;
          colTotals['${cb}_QTY'] = colTotals['${cb}_QTY']! + qty;
          colTotals['${cb}_AMT'] = colTotals['${cb}_AMT']! + amt;
          totalCBAmt += amt;
        }

        // FOC
        Map<String, double> focs = (sa['foc'] as Map<String, double>?) ?? {};
        for (var f in focHeaders) {
          double val = focs[f] ?? 0;
          row[f] = val;
          colTotals[f] = colTotals[f]! + val;
        }

        // Products
        Map<String, Map<String, double>> prods =
            (sa['products'] as Map<String, Map<String, double>>?) ?? {};
        double totalProductsAmt = 0.0;
        for (var prod in sortedProductHeaders) {
          double qty = prods[prod]?['QTY'] ?? 0;
          double amt = prods[prod]?['AMT'] ?? 0;
          row['${prod}_QTY'] = qty;
          row['${prod}_AMT'] = amt;
          colTotals['${prod}_QTY'] = colTotals['${prod}_QTY']! + qty;
          colTotals['${prod}_AMT'] = colTotals['${prod}_AMT']! + amt;
          totalProductsAmt += amt;
        }

        // Deposit
        double depQty = (sa['depositQty'] as double?) ?? 0;
        double depAmt = (sa['depositAmount'] as double?) ?? 0;
        row['DEPOSIT_QTY'] = depQty;
        row['DEPOSIT_AMNT'] = depAmt;
        colTotals['DEPOSIT_QTY'] = colTotals['DEPOSIT_QTY']! + depQty;
        colTotals['DEPOSIT_AMNT'] = colTotals['DEPOSIT_AMNT']! + depAmt;

        // Loss Charges
        double lossQty = (sa['lossChargesQty'] as double?) ?? 0;
        double lossAmt = (sa['lossChargesAmnt'] as double?) ?? 0;
        row['LOSS_QTY'] = lossQty;
        row['LOSS_AMNT'] = lossAmt;
        colTotals['LOSS_QTY'] = colTotals['LOSS_QTY']! + lossQty;
        colTotals['LOSS_AMNT'] = colTotals['LOSS_AMNT']! + lossAmt;

        // Total Sales
        double finalTotal =
            total5GallonAmt + totalCBAmt + depAmt + lossAmt + totalProductsAmt;
        row['TOTAL_SALES'] = finalTotal;
        colTotals['TOTAL_SALES'] = colTotals['TOTAL_SALES']! + finalTotal;

        finalRows.add(row);
      }

      return {
        'dateText': dateText,
        'priceHeaders': sortedPrices,
        'couponHeaders': sortedCoupons,
        'couponBookHeaders': sortedCouponBookHeaders,
        'focHeaders': focHeaders,
        'productHeaders': sortedProductHeaders,
        'dataRows': finalRows,
        'columnTotals': colTotals,
      };
    } catch (e) {
      print("Error preparing Finance Manager Home Details Excel: $e");
      return null;
    }
  }

  Future<void> downloadFinanceManagerSaleByCashSheetExcel(
      BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadFinanceManagerSaleByCashSheetExcel',
    );
    print(
        "🔥 [FM Telemetry] downloadFinanceManagerSaleByCashSheetExcel started");
    try {
      isCashSheetExcelLoadingFM = true;
      safeNotifyListeners();

      final regionId = selectedRegionId;
      if (regionId == null || regionId.isEmpty || regionId == 'All') {
        isCashSheetExcelLoadingFM = false;
        safeNotifyListeners();
        return;
      }

      await _prepareFinanceManagerSalesCashSheetSummaryData(context, regionId);

      if (fmRegionSalesCashSheetSummaryRows.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("No data found to export Excel")));
        return;
      }

      final dashScreenPro =
          Provider.of<DashboardScreenProvider>(context, listen: false);
      DateTime start =
          dashScreenPro.startCreditHeadDate ?? dashScreenPro.selectedDate;
      DateTime end = dashScreenPro.endCreditHeadDate ?? start;
      String dateText =
          "${DateFormat('dd/MM/yyyy').format(start)} - ${DateFormat('dd/MM/yyyy').format(end)}";

      final service = SaleByCashSheetExcelService();
      await service.generateSaleByCashSheetExcel(
        dateText: dateText,
        dataRows: fmRegionSalesCashSheetSummaryRows,
        columnTotals: fmRegionSalesCashSheetSummaryTotals,
        executiveStaffRows: fmRegionSalesCashSheetExecutiveStaffRows,
      );
      print(
          "✅ [FM Telemetry] downloadFinanceManagerSaleByCashSheetExcel completed");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print(
          "❌ [FM Telemetry] Error downloading Finance Manager Sale By Cash Sheet Excel: $e");
    } finally {
      isCashSheetExcelLoadingFM = false;
      safeNotifyListeners();
      session.end();
    }
  }

  Future<void> downloadGeneralManagerSaleByCashSheetExcel(
      BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadGeneralManagerSaleByCashSheetExcel',
    );
    print(
        "🔥 [FM Telemetry] downloadGeneralManagerSaleByCashSheetExcel started");
    try {
      isCashSheetExcelLoadingFM = true;
      safeNotifyListeners();

      final regionId = selectedRegionId;
      if (regionId == null || regionId.isEmpty || regionId == 'All') {
        isCashSheetExcelLoadingFM = false;
        safeNotifyListeners();
        return;
      }

      await _prepareGeneralManagerSalesCashSheetSummaryData(context, regionId);

      if (fmRegionSalesCashSheetSummaryRows.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("No data found to export Excel")));
        return;
      }

      final dashScreenPro =
          Provider.of<DashboardScreenProvider>(context, listen: false);
      DateTime selectedDate = dashScreenPro.selectedDate;
      String dateText =
          "${DateFormat('dd/MM/yyyy').format(selectedDate)} - ${DateFormat('dd/MM/yyyy').format(selectedDate)}";

      final dateStr = DateFormat('dd-MM-yyyy').format(selectedDate);
      final service = SaleByCashSheetExcelService();
      await service.generateSaleByCashSheetExcel(
        dateText: dateText,
        dataRows: fmRegionSalesCashSheetSummaryRows,
        columnTotals: fmRegionSalesCashSheetSummaryTotals,
        executiveStaffRows: fmRegionSalesCashSheetExecutiveStaffRows,
        customFileName: "General_Manager_Sale_By_Cash_Sheet_$dateStr.xlsx",
      );
      print(
          "✅ [FM Telemetry] downloadGeneralManagerSaleByCashSheetExcel completed");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print(
          "❌ [FM Telemetry] Error downloading General Manager Sale By Cash Sheet Excel: $e");
    } finally {
      isCashSheetExcelLoadingFM = false;
      safeNotifyListeners();
      session.end();
    }
  }

  Future<void> _prepareFinanceManagerSalesCashSheetSummaryData(
      BuildContext context, String regionId) async {
    final dashScreenPro =
        Provider.of<DashboardScreenProvider>(context, listen: false);
    DateTime start =
        dashScreenPro.startCreditHeadDate ?? dashScreenPro.selectedDate;
    DateTime end = dashScreenPro.endCreditHeadDate ?? start;
    await _prepareSalesCashSheetSummaryDataInternal(
        context, regionId, start, end);
  }

  Future<void> _prepareGeneralManagerSalesCashSheetSummaryData(
      BuildContext context, String regionId) async {
    final dashScreenPro =
        Provider.of<DashboardScreenProvider>(context, listen: false);
    DateTime start = dashScreenPro.selectedDate;
    DateTime end = start;
    await _prepareSalesCashSheetSummaryDataInternal(
        context, regionId, start, end);
  }

  Future<void> _prepareSalesCashSheetSummaryDataInternal(BuildContext context,
      String regionId, DateTime start, DateTime end) async {
    try {
      start = DateTime(start.year, start.month, start.day, 0, 0, 0);
      end = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);

      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
      final startStr = formatter.format(start);
      final endStr = formatter.format(end);

      var billsQueryStr = db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr);

      var lostQueryStr = db
          .collection('SERVICE_AGREEMENTS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("AGREEMENT_TYPE", isEqualTo: "LOST")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endStr);

      var billsQueryTime = db
          .collection('BILLS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE",
              isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: Timestamp.fromDate(end));

      var lostQueryTime = db
          .collection('SERVICE_AGREEMENTS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("AGREEMENT_TYPE", isEqualTo: "LOST")
          .where("ADDED_BY_DATE",
              isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: Timestamp.fromDate(end));

      final results = await Future.wait([
        billsQueryStr.get(),
        billsQueryTime.get(),
        lostQueryStr.get(),
        lostQueryTime.get(),
      ]);

      final Map<String, QueryDocumentSnapshot<Map<String, dynamic>>>
          uniqueBills = {};
      for (var doc in results[0].docs) {
        uniqueBills[doc.id] = doc;
      }
      for (var doc in results[1].docs) {
        uniqueBills[doc.id] = doc;
      }

      final Map<String, QueryDocumentSnapshot<Map<String, dynamic>>>
          uniqueLost = {};
      for (var doc in results[2].docs) {
        uniqueLost[doc.id] = doc;
      }
      for (var doc in results[3].docs) {
        uniqueLost[doc.id] = doc;
      }

      final List<QueryDocumentSnapshot<Map<String, dynamic>>>
          billsSnapshotDocs = uniqueBills.values.toList();
      final List<QueryDocumentSnapshot<Map<String, dynamic>>> lostSnapshotDocs =
          uniqueLost.values.toList();

      final Map<String, Map<String, dynamic>> salesmanGroups = {};
      final Map<String, Map<String, dynamic>> staffIdToInfo = {};
      final Map<String, List<String>> staffIdToRoutes = {};

      void updateSalesmanData(
          String id, String name, String route, String field, double value,
          {bool isSalesExec = false}) {
        String uniqueId = isSalesExec ? "staff-$name" : "$route-$id";

        if (!salesmanGroups.containsKey(uniqueId)) {
          salesmanGroups[uniqueId] = {
            'sl': salesmanGroups.length + 1,
            'name': name,
            'route': route,
            'isSalesExec': isSalesExec,
            'CASH_SALE_QTY': 0.0,
            'CASH_SALE_AMT': 0.0,
            'CARD_SALE_QTY': 0.0,
            'CARD_SALE_AMT': 0.0,
            'CR_SALE_QTY': 0.0,
            'CR_SALE_AMT': 0.0,
            'FREE_QTY': 0.0,
            'FREE_AMT': 0.0,
            'M_FOC_QTY': 0.0,
            'M_FOC_AMT': 0.0,
            'COUPON_FOC_QTY': 0.0,
            'COUPON_FOC_AMT': 0.0,
            'COUPON_LEAF_QTY': 0.0,
            'COUPON_LEAF_AMT': 0.0,
            'TOTAL_BOTTLE': 0.0,
            'TOTAL_5GLN_CASH': 0.0,
            'BOTTLE_DEPOSIT': 0.0,
            'LOSS_CHARGE': 0.0,
            'COOLER_SALE': 0.0,
            'PUMP_AMNT': 0.0,
            'DISPENSER_AMNT': 0.0,
            'COUPON_BOOK_SALE': 0.0,
            'PET_TISSUE_AMNT': 0.0,
            'TOTAL_CASH_NO_VAT': 0.0,
            'VAT_COLLECTED': 0.0,
            'CARD_SALES': 0.0,
            'TOTAL_CASH': 0.0,
            'ROUND_OFF': 0.0,
            'EXCESS_SHORT': 0.0,
            'EXCESS': 0.0,
            'SHORTAGE': 0.0,
            'LIQUID_CASH': 0.0,
          };
        }
        salesmanGroups[uniqueId]![field] =
            (salesmanGroups[uniqueId]![field] ?? 0.0) + value;
      }

      Map<String, String> executiveNames = {};
      Map<String, String> executiveIds = {};
      List<Map<String, dynamic>> allExecutiveStaff = [];
      List<String> allRegionRoutes = [];

      try {
        final routesSnapshot = await db
            .collection("ROUTES")
            .where("REGION_ID", isEqualTo: regionId)
            .get();
        allRegionRoutes = routesSnapshot.docs
            .map((doc) => doc.data()["ROUTE_NO"]?.toString().trim() ?? '')
            .where((r) => r.isNotEmpty)
            .toList();

        final staffSnapshot = await db
            .collection('STAFF_DETAILS')
            .where('STAFF_REGION_ID', isEqualTo: regionId)
            .where('STATUS', isEqualTo: 'ACTIVE')
            .get();

        for (var doc in staffSnapshot.docs) {
          final d = doc.data();
          final sid = d['STAFF_ID']?.toString() ?? '';
          final sname = d['STAFF_NAME']?.toString() ?? '';
          final role = d['STAFF_JOB_ROLE']?.toString() ?? '';
          final routes = (d['STAFF_ROUTE'] ?? []) as List;
          if (sid.isNotEmpty) {
            staffIdToInfo[sid] = {
              'name': sname,
              'role': role,
            };
            staffIdToRoutes[sid] = routes.map((e) => e.toString()).toList();
            if (role == 'Sales Executive') {
              allExecutiveStaff.add({
                'id': sid,
                'name': sname,
                'routes': routes.map((r) => r.toString().trim()).toList(),
              });
              for (var r in routes) {
                executiveNames[r.toString().trim()] = sname;
                executiveIds[r.toString().trim()] = sid;
              }
            }
          }
        }
      } catch (e) {
        print("Error fetching executives or routes for region: $e");
      }

      for (var doc in billsSnapshotDocs) {
        final billData = doc.data();
        final String sroute =
            (billData['ROUTE_NUMBER'] ?? '').toString().trim();

        final String originalId =
            (billData['ADDED_BY_ID'] ?? 'Unknown').toString().trim();
        final String originalName =
            (billData['ADDED_BY_NAME'] ?? billData['STAFF_NAME'] ?? 'Unknown')
                .toString()
                .trim();

        bool isSalesExecutive = false;
        String sname = originalName;
        String sid = originalId;
        if (originalId.isNotEmpty && staffIdToInfo.containsKey(originalId)) {
          final info = staffIdToInfo[originalId]!;
          final role = info['role'] ?? '';
          sname = info['name'] ?? originalName;
          if (role == 'Sales Executive') {
            isSalesExecutive = true;
          }
        }

        final dynamic paymentRaw = billData['PAYMENT_TYPE'];
        final List<dynamic> paymentList = paymentRaw is List
            ? paymentRaw
            : (paymentRaw != null ? [paymentRaw] : []);

        final List<dynamic> couponDetailsList =
            (billData['COUPON_DETAILS'] as List<dynamic>?) ?? [];

        bool isCash =
            paymentList.any((p) => p.toString().toUpperCase() == 'CASH');
        bool isCredit =
            paymentList.any((p) => p.toString().toUpperCase() == 'CREDIT');
        bool isCard =
            paymentList.any((p) => p.toString().toUpperCase() == 'CARD');

        double filled = (billData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toDouble();
        double couponCount = couponDetailsList.fold(
            0.0,
            (sum, entry) =>
                sum +
                ((entry is Map ? (entry['redeemed_count'] ?? 0) : 0) as num)
                    .toDouble());
        double foc = (billData['FOC_BOTTLES'] ?? 0).toDouble();
        double mfoc = (billData['M_FOC_BOTTLES'] ?? 0).toDouble();

        double customerPrice = (billData['CUSTOMER_PRICE'] ?? 0).toDouble();
        double unitPrice = (billData['UNIT_PRICE'] ?? customerPrice).toDouble();
        double qty = filled - couponCount;

        if (isCash) {
          updateSalesmanData(sid, sname, sroute, 'CASH_SALE_QTY', qty,
              isSalesExec: isSalesExecutive);
          updateSalesmanData(
              sid, sname, sroute, 'CASH_SALE_AMT', qty * unitPrice,
              isSalesExec: isSalesExecutive);
        }
        if (isCard) {
          updateSalesmanData(sid, sname, sroute, 'CARD_SALE_QTY', qty,
              isSalesExec: isSalesExecutive);
          updateSalesmanData(
              sid, sname, sroute, 'CARD_SALE_AMT', qty * unitPrice,
              isSalesExec: isSalesExecutive);
        }
        if (isCredit) {
          updateSalesmanData(sid, sname, sroute, 'CR_SALE_QTY', qty,
              isSalesExec: isSalesExecutive);
          updateSalesmanData(sid, sname, sroute, 'CR_SALE_AMT', qty * unitPrice,
              isSalesExec: isSalesExecutive);
        }

        updateSalesmanData(sid, sname, sroute, 'FREE_QTY', foc,
            isSalesExec: isSalesExecutive);
        updateSalesmanData(sid, sname, sroute, 'FREE_AMT', 0.0,
            isSalesExec: isSalesExecutive);

        updateSalesmanData(sid, sname, sroute, 'M_FOC_QTY', mfoc,
            isSalesExec: isSalesExecutive);
        updateSalesmanData(sid, sname, sroute, 'M_FOC_AMT', 0.0,
            isSalesExec: isSalesExecutive);

        updateSalesmanData(sid, sname, sroute, 'COUPON_LEAF_QTY', couponCount,
            isSalesExec: isSalesExecutive);

        double couponAmt = 0.0;
        for (var entry in couponDetailsList) {
          if (entry is Map) {
            double leafPrice =
                double.tryParse(entry['leaf_price']?.toString() ?? "0") ?? 0.0;
            int redeemedCount = (entry['redeemed_count'] ?? 0) as int;
            double totalAmount =
                double.tryParse(entry['total_amount']?.toString() ?? "0") ??
                    (leafPrice * redeemedCount);
            couponAmt += totalAmount;
          }
        }
        updateSalesmanData(sid, sname, sroute, 'COUPON_LEAF_AMT', couponAmt,
            isSalesExec: isSalesExecutive);

        double vat = (customerPrice - unitPrice) * qty;
        updateSalesmanData(sid, sname, sroute, 'VAT_COLLECTED', vat,
            isSalesExec: isSalesExecutive);

        updateSalesmanData(
            sid, sname, sroute, 'TOTAL_CASH_NO_VAT', unitPrice * qty,
            isSalesExec: isSalesExecutive);

        double cashFromBill = (billData['CASH'] ?? 0).toDouble();
        if (cashFromBill > 0) {
          updateSalesmanData(sid, sname, sroute, 'TOTAL_CASH', cashFromBill,
              isSalesExec: isSalesExecutive);
        }

        if (isCash) {
          updateSalesmanData(
              sid, sname, sroute, 'TOTAL_5GLN_CASH', qty * unitPrice,
              isSalesExec: isSalesExecutive);
        }

        if (isCard)
          updateSalesmanData(sid, sname, sroute, 'CARD_SALES', qty,
              isSalesExec: isSalesExecutive);

        if (billData['PRODUCTS'] is Map) {
          (billData['PRODUCTS'] as Map).forEach((key, product) {
            if (product is Map) {
              String name = (product['NAME'] ?? '').toString().toUpperCase();
              double qty = (product['QUANTITY'] ?? 0).toDouble();
              double vatAmount =
                  (product['PRODUCT_VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
              final agreement = (product["AGREEMENT_TYPE"] ?? "").toString();
              final plan = (product["PLAN"] ?? "").toString();
              final category =
                  (product["CATEGORY"] ?? "").toString().toUpperCase();

              if (!(agreement == "NEW" ||
                  agreement == "EXTRA" ||
                  agreement == "NIL")) return;

              bool isFacility = category.toLowerCase() == "facility" ||
                  plan.toLowerCase() == "facility";

              double netAmount = isFacility ? 0 : vatAmount;

              if (name.contains('MANUAL PUMP')) {
                updateSalesmanData(sid, sname, sroute, 'PUMP_AMNT', netAmount,
                    isSalesExec: isSalesExecutive);
              } else if (name.contains('HOT & COOL DISPENSER')) {
                updateSalesmanData(sid, sname, sroute, 'COOLER_SALE', netAmount,
                    isSalesExec: isSalesExecutive);
              } else if (name.contains('MINI WATER DISPENSER')) {
                updateSalesmanData(
                    sid, sname, sroute, 'DISPENSER_AMNT', netAmount,
                    isSalesExec: isSalesExecutive);
              } else if (name.contains('COUPON BOOK')) {
                double price = (product['PRICE'] ?? 0).toDouble();
                double lineAmount = vatAmount > 0 ? vatAmount : price * qty;
                updateSalesmanData(
                    sid, sname, sroute, 'COUPON_BOOK_SALE', lineAmount,
                    isSalesExec: isSalesExecutive);
              } else if (category.contains('PET BOTTLE') ||
                  category.contains('TISSUE') ||
                  name.contains('330ML')) {
                updateSalesmanData(
                    sid, sname, sroute, 'PET_TISSUE_AMNT', netAmount,
                    isSalesExec: isSalesExecutive);
              }
            }
          });
        }

        if (billData['COUPON_DATA'] != null && billData['COUPON_DATA'] is Map) {
          final couponDataMap = billData['COUPON_DATA'] as Map<String, dynamic>;
          couponDataMap.forEach((key, value) {
            if (value is Map) {
              final price = (value['PRICE'] ?? 0).toDouble();
              final qty = (value['QUANTITY'] ?? 0).toDouble();
              final vatAmount =
                  (value['COUPON_VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
              final double lineAmount = vatAmount > 0 ? vatAmount : price * qty;
              updateSalesmanData(
                  sid, sname, sroute, 'COUPON_BOOK_SALE', lineAmount,
                  isSalesExec: isSalesExecutive);
            }
          });
        }

        if (billData['FIVE_GALLON_BOTTLE'] != null &&
            billData['FIVE_GALLON_BOTTLE'] is Map) {
          final agreementType = (billData['AGREEMENT_TYPE'] ?? "").toString();
          if (agreementType == "NEW" || agreementType == "EXTRA") {
            double depQty =
                (billData['FIVE_GALLON_BOTTLE']['DEPOSIT'] ?? 0).toDouble();
            double depPrice =
                (billData['FIVE_GALLON_BOTTLE']['DEPOSIT_PRICE'] ?? 0)
                    .toDouble();
            updateSalesmanData(
                sid, sname, sroute, 'BOTTLE_DEPOSIT', depQty * depPrice,
                isSalesExec: isSalesExecutive);
          }
        }
      }

      for (var doc in lostSnapshotDocs) {
        final data = doc.data();
        final String sroute = (data['ROUTE_NUMBER'] ?? '').toString().trim();

        final String originalId =
            (data['ADDED_BY_ID'] ?? 'Unknown').toString().trim();
        final String originalName =
            (data['ADDED_BY_NAME'] ?? 'Unknown').toString().trim();

        bool isSalesExecutive = false;
        String sname = originalName;
        String sid = originalId;
        if (originalId.isNotEmpty && staffIdToInfo.containsKey(originalId)) {
          final info = staffIdToInfo[originalId]!;
          final role = info['role'] ?? '';
          sname = info['name'] ?? originalName;
          if (role == 'Sales Executive') {
            isSalesExecutive = true;
          }
        }

        updateSalesmanData(sid, sname, sroute, 'LOSS_CHARGE',
            (data['QUANTITY'] ?? 0).toDouble(),
            isSalesExec: isSalesExecutive);
      }

      for (var staff in allExecutiveStaff) {
        String sid = staff['id'];
        String sname = staff['name'];
        List<String> sroutes = staff['routes'];

        for (var r in sroutes) {
          String trimmedR = r.trim();
          bool hasRoute = salesmanGroups.keys.any((key) =>
              key.startsWith("staff-$sname") || key.startsWith("$trimmedR-"));
          if (!hasRoute) {
            updateSalesmanData(sid, sname, trimmedR, 'CASH_SALE_QTY', 0,
                isSalesExec: true);
          }
        }
      }

      for (var r in allRegionRoutes) {
        String trimmedR = r.trim();
        bool hasRoute =
            salesmanGroups.keys.any((key) => key.startsWith("$trimmedR-"));
        if (!hasRoute) {
          updateSalesmanData('', '', trimmedR, 'CASH_SALE_QTY', 0,
              isSalesExec: false);
        }
      }

      fmRegionSalesCashSheetSummaryRows = [];
      fmRegionSalesCashSheetSummaryTotals = {
        'CASH_SALE_QTY': 0.0,
        'CASH_SALE_AMT': 0.0,
        'CARD_SALE_QTY': 0.0,
        'CARD_SALE_AMT': 0.0,
        'CR_SALE_QTY': 0.0,
        'CR_SALE_AMT': 0.0,
        'FREE_QTY': 0.0,
        'FREE_AMT': 0.0,
        'M_FOC_QTY': 0.0,
        'M_FOC_AMT': 0.0,
        'COUPON_FOC_QTY': 0.0,
        'COUPON_FOC_AMT': 0.0,
        'COUPON_LEAF_QTY': 0.0,
        'COUPON_LEAF_AMT': 0.0,
        'TOTAL_BOTTLE': 0.0,
        'TOTAL_5GLN_CASH': 0.0,
        'BOTTLE_DEPOSIT': 0.0,
        'LOSS_CHARGE': 0.0,
        'COOLER_SALE': 0.0,
        'PUMP_AMNT': 0.0,
        'DISPENSER_AMNT': 0.0,
        'COUPON_BOOK_SALE': 0.0,
        'PET_TISSUE_AMNT': 0.0,
        'TOTAL_CASH_NO_VAT': 0.0,
        'VAT_COLLECTED': 0.0,
        'CARD_SALES': 0.0,
        'TOTAL_CASH': 0.0,
        'LIQUID_CASH': 0.0,
        'ROUND_OFF': 0.0,
        'EXCESS': 0.0,
        'SHORTAGE': 0.0,
      };

      // Aggregate salesmanGroups BY ROUTE or BY STAFF
      final Map<String, Map<String, dynamic>> routeAggregates = {};
      final Map<String, Map<String, dynamic>> staffAggregates = {};
      final Map<String, Set<String>> routeToStaffNames = {};

      const List<String> numericKeys = [
        'CASH_SALE_QTY',
        'CASH_SALE_AMT',
        'CARD_SALE_QTY',
        'CARD_SALE_AMT',
        'CR_SALE_QTY',
        'CR_SALE_AMT',
        'FREE_QTY',
        'FREE_AMT',
        'M_FOC_QTY',
        'M_FOC_AMT',
        'COUPON_FOC_QTY',
        'COUPON_FOC_AMT',
        'COUPON_LEAF_QTY',
        'COUPON_LEAF_AMT',
        'TOTAL_5GLN_CASH',
        'BOTTLE_DEPOSIT',
        'LOSS_CHARGE',
        'COOLER_SALE',
        'PUMP_AMNT',
        'DISPENSER_AMNT',
        'COUPON_BOOK_SALE',
        'PET_TISSUE_AMNT',
        'TOTAL_CASH_NO_VAT',
        'VAT_COLLECTED',
        'CARD_SALES',
        'TOTAL_CASH',
        'LIQUID_CASH',
        'ROUND_OFF',
        'EXCESS',
        'SHORTAGE',
      ];

      salesmanGroups.forEach((uid, data) {
        // Compute derived fields per staff-route entry
        final double cashQty = (data['CASH_SALE_QTY'] ?? 0.0) as double;
        final double crQty = (data['CR_SALE_QTY'] ?? 0.0) as double;
        final double freeQty = (data['FREE_QTY'] ?? 0.0) as double;
        final double mfocQty = (data['M_FOC_QTY'] ?? 0.0) as double;
        final double cfocQty = (data['COUPON_FOC_QTY'] ?? 0.0) as double;
        final double cleafQty = (data['COUPON_LEAF_QTY'] ?? 0.0) as double;
        data['TOTAL_BOTTLE'] =
            cashQty + crQty + freeQty + mfocQty + cfocQty + cleafQty;
        data['LIQUID_CASH'] = data['TOTAL_CASH'] ?? 0.0;

        final double excessShort = (data['EXCESS_SHORT'] ?? 0.0) as double;
        data['EXCESS'] = excessShort > 0 ? excessShort : 0.0;
        data['SHORTAGE'] = excessShort < 0 ? -excessShort : 0.0;

        final bool isSalesExec = data['isSalesExec'] == true;
        final String route = (data['route'] ?? '').toString().trim();
        final String staffName = (data['name'] ?? '').toString().trim();

        if (isSalesExec) {
          if (staffName.isNotEmpty && staffName != 'Unknown') {
            if (!staffAggregates.containsKey(staffName)) {
              staffAggregates[staffName] = {'name': staffName, 'route': ''};
              for (final k in numericKeys) {
                staffAggregates[staffName]![k] = 0.0;
              }
              staffAggregates[staffName]!['TOTAL_BOTTLE'] = 0.0;
            }
            for (final k in numericKeys) {
              staffAggregates[staffName]![k] =
                  ((staffAggregates[staffName]![k] ?? 0.0) as double) +
                      ((data[k] ?? 0.0) as double);
            }
            staffAggregates[staffName]!['TOTAL_BOTTLE'] =
                ((staffAggregates[staffName]!['TOTAL_BOTTLE'] ?? 0.0)
                        as double) +
                    ((data['TOTAL_BOTTLE'] ?? 0.0) as double);
          }
        } else {
          // Track staff per route for the signature section
          if (route.isNotEmpty && staffName.isNotEmpty) {
            routeToStaffNames.putIfAbsent(route, () => <String>{});
            routeToStaffNames[route]!.add(staffName);
          }

          // Aggregate into route-level row
          if (!routeAggregates.containsKey(route)) {
            routeAggregates[route] = {'route': route};
            for (final k in numericKeys) {
              routeAggregates[route]![k] = 0.0;
            }
            routeAggregates[route]!['TOTAL_BOTTLE'] = 0.0;
          }
          for (final k in numericKeys) {
            routeAggregates[route]![k] =
                ((routeAggregates[route]![k] ?? 0.0) as double) +
                    ((data[k] ?? 0.0) as double);
          }
          routeAggregates[route]!['TOTAL_BOTTLE'] =
              ((routeAggregates[route]!['TOTAL_BOTTLE'] ?? 0.0) as double) +
                  ((data['TOTAL_BOTTLE'] ?? 0.0) as double);
        }
      });

      // Sort routes and build final route-level summary rows
      final List<String> sortedRoutes = routeAggregates.keys.toList()..sort();
      int slNo = 1;
      for (final route in sortedRoutes) {
        routeAggregates[route]!['sl'] = slNo++;
        fmRegionSalesCashSheetSummaryRows.add(routeAggregates[route]!);
        fmRegionSalesCashSheetSummaryTotals.forEach((key, value) {
          fmRegionSalesCashSheetSummaryTotals[key] = (value as double) +
              ((routeAggregates[route]![key] ?? 0.0) as double);
        });
      }

      // Sort staff aggregates and build final staff-level summary rows
      final List<String> sortedStaffNames = staffAggregates.keys.toList()
        ..sort();
      fmRegionSalesCashSheetExecutiveStaffRows = [];
      for (final name in sortedStaffNames) {
        final row = staffAggregates[name]!;
        row['sl'] = slNo++;
        fmRegionSalesCashSheetExecutiveStaffRows.add(row);
        fmRegionSalesCashSheetSummaryTotals.forEach((key, value) {
          fmRegionSalesCashSheetSummaryTotals[key] =
              (value as double) + ((row[key] ?? 0.0) as double);
        });
      }

      // Build unique staff signature rows (only list each unique staff member once)
      final Set<String> uniqueStaffNames = {};
      for (final route in sortedRoutes) {
        final staffSet = routeToStaffNames[route] ?? {};
        for (final name in staffSet) {
          final trimmedName = name.trim();
          if (trimmedName.isNotEmpty && trimmedName != 'Unknown') {
            uniqueStaffNames.add(trimmedName);
          }
        }
      }
      for (final staff in allExecutiveStaff) {
        final name = (staff['name'] ?? '').toString().trim();
        if (name.isNotEmpty && name != 'Unknown') {
          uniqueStaffNames.add(name);
        }
      }
      final List<String> staffSignatureRows = uniqueStaffNames.toList()..sort();

      fmRegionSalesCashSheetExecutiveStaffNames = staffSignatureRows;
    } catch (e) {
      print("Error preparing Finance Manager Sales Cash Sheet summary: $e");
    }
  }
}
