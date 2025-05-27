import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Admin(web)/models/adminModels.dart';
import '../../Head Cashier/model/modelClass.dart';
import '../model/modelClass.dart';

class FinanaceManagerMainProvider with ChangeNotifier {

  final FirebaseFirestore db = FirebaseFirestore.instance;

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
    try {
      isLoading = true;
      notifyListeners();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedRegionId = prefs.getString('staffRegionId');
      print("regionid..........."+savedRegionId!);
      DateTime day = DateTime.now();
      // await  getHeadCashierSettlementData();
     await getHeadCashiers("All");
     await  getHeadCashierSettlementData(savedRegionId!);
     await  fetchSettlementForCashier(savedRegionId!);


      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      print("Error loading head cashier data: $e");
      notifyListeners();
    }
  }

  /// fetch regions .....

  List<RegionModelForFc> regionsListForFM = [];
  bool isRegionsLoading = false;
  Future<void> fetchRegions() async {
    try {
      isRegionsLoading = true;
      notifyListeners();

      QuerySnapshot snapshot = await FirebaseFirestore.instance.collection('REGIONS').get();
      regionsListForFM = snapshot.docs.map((doc) => RegionModelForFc.fromMap(doc.data() as Map<String, dynamic>)).toList();
      isRegionsLoading = false;
      notifyListeners();
    } catch (e) {
      isRegionsLoading = false;
      print('Error fetching regions: $e');
      notifyListeners();
    }
  }


 /// fetch headCash .....

  List<CashierData> cashierDataList = [];
  bool isCashierDataLoading = false;
  String cashierDataErrorMessage = '';
  double totalCashAmount = 0.0;

  /// Total closed amount.....
  Future<void> fetchSettlementForCashier(String cashierId,) async {
    try {

      DateTime now = DateTime.now();
      DateTime firstDate = DateTime(now.year, now.month, now.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      final QuerySnapshot settlementDocs = await FirebaseFirestore.instance
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: cashierId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .get();

      double totalCashForCashier = 0.0;
      List<Map<String, dynamic>> transactions = [];
      for (var doc in settlementDocs.docs) {
        Map<String, dynamic> settlementData = doc.data() as Map<String, dynamic>;
        double cashReceived = 0.0;
        if (settlementData['CASH_RECEIVED'] != null) {
          cashReceived = (settlementData['CASH_RECEIVED'] is int)
              ? (settlementData['CASH_RECEIVED'] as int).toDouble()
              : (settlementData['CASH_RECEIVED'] as double);
        }

        // Add to cashier's total
        totalCashForCashier += cashReceived;

        // Store transaction details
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

      cashierDataList.add(cashier);

    } catch (e) {
      print("Error fetching settlement data for cashier $cashierId: $e");
    }
  }




  Future<void> getHeadCashiers(String regionId) async {
    try {
      isHeadCashiersLoading = true;
      notifyListeners();

      headCashiersList.clear();
      filteredHeadCashiersList.clear();

      Query query = FirebaseFirestore.instance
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
        }String addedDate = '';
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
      notifyListeners();
    } catch (e) {
      isHeadCashiersLoading = false;
      print(' Error fetching head cashiers: $e');
      notifyListeners();
    }
  }
  List<StaffDetailsClass> headCashiersList = [];
  List<StaffDetailsClass> filteredHeadCashiersList = [];
  bool isHeadCashiersLoading = false;

  /// Search head cash Function ....

  void filterHeadCashiers() {
    if (searchQuery.isEmpty) {
      filteredHeadCashiersList = List.from(headCashiersList);
    } else {
      filteredHeadCashiersList = headCashiersList.where((staff) {
        return staff.staffName.toLowerCase().contains(searchQuery.toLowerCase()) ||
            staff.staffId.toLowerCase().contains(searchQuery.toLowerCase()) ||
            staff.staffEmployeeId.toLowerCase().contains(searchQuery.toLowerCase()) ||
            staff.staffPhoneNumber.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }
  void clearSearch() {
    searchController.clear();
    searchQuery = '';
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

  Future<void> getHeadCashierSettlementData(String regionId,{DateTime? pickedDate}) async {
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
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      // print("Staff ID: $staffId, Cashier ID: $cashierId, Search Type: $searchType");
      final snapshot = await FirebaseFirestore.instance
          .collection('CASHIER_SETTLEMENT')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo:endDate)
          .get();

      if (snapshot.docs.isNotEmpty) {
        Map<String, dynamic> data = snapshot.docs.first.data() as Map<String, dynamic>;


        salesByCash = (data['SALES_BY_CASH'] as num?)?.toDouble();
        salesByCashCount = (data['SALES_BY_CASH_COUNT'] as num?)?.toInt();
        salesByCard = (data['SALES_BY_CARD'] as num?)?.toDouble();
        salesByCardCount = (data['SALES_BY_CARD_COUNT'] as num?)?.toInt();
        salesByCredit = (data['SALES_BY_CREDIT'] as num?)?.toDouble();
        salesByCreditCount = (data['SALES_BY_CREDIT_COUNT'] as num?)?.toInt();
        salesByOfflineCoupon = (data['SALES_BY_OFFLINE_COUPON'] as num?)?.toDouble();
        salesByOfflineCouponCount = (data['SALES_BY_OFFLINE_COUPON_COUNT'] as num?)?.toInt();
        salesByOnlineCoupon = (data['SALES_BY_ONLINE_COUPON'] as num?)?.toDouble();
        totalSaleAmount = (data['TOTAL_SALES_AMOUNT'] as num?)?.toDouble();
        salesByOnlineCouponCount = (data['SALES_BY_ONLINE_COUPON_COUNT'] as num?)?.toInt();
        penalty = (data['PENALTY'] as num?)?.toDouble();
        penaltyCount = (data['PENALTY_COUNT'] as num?)?.toInt();
        companyAdjustment = (data['COMPANY_ADJUSTMENT'] as num?)?.toDouble();
        companyAdjustmentCount = (data['COMPANY_ADJUSTMENT_COUNT'] as num?)?.toInt();
        corporateCustomerAmount = (data['CORPORATE_CUSTOMER_AMOUNT'] as num?)?.toDouble();
        corporateCustomerCount = (data['CORPORATE_CUSTOMER_COUNT'] as num?)?.toInt();
        maintenanceChargeAmount = (data['MAINTENANCE_CHARGE_AMOUNT'] as num?)?.toDouble();
        maintenanceChargeCount = (data['MAINTENANCE_CHARGE_COUNT'] as num?)?.toInt();
        couponBookSaleAmount = (data['COUPON_BOOK_SALE_AMOUNT'] as num?)?.toDouble();
        couponBookSaleCount = (data['COUPON_BOOK_SALE_COUNT'] as num?)?.toInt();
        cashReceived = (data['CASH_RECEIVED'] as num?)?.toDouble();
        pendingAmount = (data['PENDING_AMOUNT'] as num?)?.toDouble();
        cashier = data['CASHIER']?.toString();
        cashierPhone = data['CASHIER_PHONE']?.toString();
        date = data['DATE']?.toString();
      }

      // Print all variables after fetching data
      print("=============== CASHIER SETTLEMENT DATA ===============");
      print("salesByCash: $salesByCash");
      print("salesByCashCount: $salesByCashCount");
      print("salesByCard: $salesByCard");
      print("salesByCardCount: $salesByCardCount");
      print("salesByCredit: $salesByCredit");
      print("salesByCreditCount: $salesByCreditCount");
      print("salesByOfflineCoupon: $salesByOfflineCoupon");
      print("salesByOfflineCouponCount: $salesByOfflineCouponCount");
      print("salesByOnlineCoupon: $salesByOnlineCoupon");
      print("salesByOnlineCouponCount: $salesByOnlineCouponCount");
      print("penalty: $penalty");
      print("penaltyCount: $penaltyCount");
      print("companyAdjustment: $companyAdjustment");
      print("companyAdjustmentCount: $companyAdjustmentCount");
      print("corporateCustomerAmount: $corporateCustomerAmount");
      print("corporateCustomerCount: $corporateCustomerCount");
      print("maintenanceChargeAmount: $maintenanceChargeAmount");
      print("maintenanceChargeCount: $maintenanceChargeCount");
      print("couponBookSaleAmount: $couponBookSaleAmount");
      print("couponBookSaleCount: $couponBookSaleCount");
      print("cashReceived: $cashReceived");
      print("pendingAmount: $pendingAmount");
      print("totalSalseAmount: $totalSaleAmount");
      print("cashier: $cashier");
      print("cashierPhone: $cashierPhone");
      print("date: $date");
      print("===================================================");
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


}