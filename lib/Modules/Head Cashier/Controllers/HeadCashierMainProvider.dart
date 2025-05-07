import 'dart:io';

import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
// import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Admin(web)/models/adminModels.dart';

import '../model/CorporateRequestModelClass.dart';
import '../model/CorpurateCustomerListModel.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'dart:typed_data';                    // For Uint8List
import 'package:universal_html/html.dart' as html; // For Blob, AnchorElement, and Url
import 'package:intl/intl.dart';            // For date formatting
import 'package:excel/excel.dart';

// import 'dart:html' as html;


class HeadCashierMainProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;


  /// lode Details............
  Future<void> loadCurrentUserHeadCashierData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedRegionId = prefs.getString('staffRegionId');

      if (savedRegionId != null && savedRegionId.isNotEmpty) {
        await getCashiers(savedRegionId);
      }
    } catch (e) {
      print("Error loading head cashier data: $e");
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Head cashier fetch function ........

  List<StaffDetailsClass> headCashierList = [];
  List<StaffDetailsClass> filteredList = [];

  String searchText = '';
  bool isLoading = false;
  String errorMessage = 'Error fetching head cashier';

  void searchHeadCashier(String text, {bool executeSearch = false}) {
    if (executeSearch) {
      searchText = text.toLowerCase();

      if (searchText.isEmpty) {
        filteredList = List.from(headCashierList);
      } else {
        filteredList = headCashierList.where((staff) =>
        staff.staffName.toLowerCase().contains(searchText) ||
            staff.staffEmployeeId.toLowerCase().contains(searchText) ||
            staff.staffPhoneNumber.toLowerCase().contains(searchText)
        ).toList();
      }

      notifyListeners();

    }
  }

  Future<void> getCashiers(String regionId) async {
    try {
      isLoading = true;
      notifyListeners();

      headCashierList.clear();
      filteredList.clear();

      final QuerySnapshot staffSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Head Cashier")
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();

      print("Found ${staffSnapshot.docs.length} head cashiers");

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String addedDate = "";
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            Timestamp timestamp = data['ADDED_TIME'] as Timestamp;
            addedDate = timestamp.toDate().toString();
          } else {
            addedDate = data['ADDED_TIME'].toString();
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
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE'] ?? '',
          data['STAFF_LONGITUDE'] ?? '',
          (data['STAFF_ROUTE'] ?? []).cast<String>(),
          (data['STAFF_ROUTE_ID'] ?? []).cast<String>(),
          data['ACTIVE_CUSTOMER'] ?? '',
          '',
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] ?? false,
          data['CREDIT_LIMIT'] ?? 0,
        );


        headCashierList.add(staff);
      }

      filteredList = List.from(headCashierList);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      print("Error fetching head cashiers: $e");
      notifyListeners();
    }
  }

  /// cashiers details page search ...........
  bool _hasSearched = false;
  bool get hasSearched => _hasSearched;

// Add this new boolean state
  bool _isSearchingDriver = false;
  bool get isSearchingDriver => _isSearchingDriver;

  bool _isSearchingExecutive = true;
  bool get isSearchingExecutive => _isSearchingExecutive;

  String sectionASalesmanName = '';
  String sectionBSalesmanName = '';
  String selectedSalesmanSection = "Section A";

  List<StaffDetailsClass> _staffList = [];
  List<StaffDetailsClass> get staffList => _staffList;

  String? _selectedStaffName;
  String? get selectedStaffName => _selectedStaffName;

  String _errorMessage = '';
  String get errorMessageForD => _errorMessage;
  bool _loadingDetails = false;
  bool get loadingDetails => _loadingDetails;
  String? selectedStaffId;
  void clearDropdownData() {
    _hasSearched = false;
    _isSearchingDriver = false;
    _isSearchingExecutive = false;
    _staffList = [];
    _selectedStaffName = null;
    selectedStaffId = null;
    _errorMessage = '';
    _loadingDetails = false;
    notifyListeners();
  }

  void setSearchMode(dynamic searchType, TextEditingController? controller) {
    if (searchType is String) {

      switch (searchType) {
        case "Executive":
          _isSearchingExecutive = true;
          _isSearchingDriver = false;
          break;
        case "Driver":
          _isSearchingExecutive = false;
          _isSearchingDriver = true;
          break;
        case "Salesman":
          _isSearchingExecutive = false;
          _isSearchingDriver = false;
          break;
      }
    } else if (searchType is bool) {
      _isSearchingExecutive = searchType;
      _isSearchingDriver = false;
    }

    _selectedStaffName = null;
    _staffList.clear();
    notifyListeners();
  }


  void setHasSearched(bool value) {
    _hasSearched = value;
    notifyListeners();
  }
  void setLoadingState(bool isLoading) {
    _loadingDetails = isLoading;
    notifyListeners();
  }


  void setSelectedStaff(String name, String id) {
    _selectedStaffName = name;
    selectedStaffId = id;
    notifyListeners();
  }



  Future<void> getStaff(String cashierId, String from) async {
    try {
      if (cashierId.isEmpty) {
        _errorMessage = "Cashier ID is empty";
        notifyListeners();
        return;
      }

      _loadingDetails = true;
      _staffList.clear();
      _selectedStaffName = null;
      notifyListeners();

      String searchType;
      if (from == "Executive") {
        searchType = "Sales Executive";
      } else if (from == "Driver") {
        searchType = "Driver";
      } else {
        searchType = "Salesman";
      }


      // print("Fetching $searchType for cashier ID: $cashierId");

      final QuerySnapshot staffSnapshot = await FirebaseFirestore.instance
          .collection('CREDIT_SETTLEMENT')
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('SEARCH_TYPE', isEqualTo: searchType)
          .get();

      // print("Found ${staffSnapshot.docs.length} $searchType");

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String addedDate = "";
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            Timestamp timestamp = data['ADDED_TIME'] as Timestamp;
            addedDate = timestamp.toDate().toString();
          } else {
            addedDate = data['ADDED_TIME'].toString();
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
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          (data['STAFF_ROUTE'] ?? []).cast<String>(),
          (data['STAFF_ROUTE_ID'] ?? []).cast<String>(),
          data['ACTIVE_CUSTOMER'] ?? '',
          "",
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] ?? false,  data['CREDIT_LIMIT'] ?? 0,
        );

        _staffList.add(staff);
      }

      _loadingDetails = false;
      notifyListeners();
    } catch (e) {
      _loadingDetails = false;
      _errorMessage = e.toString();
      print("Error fetching $from: $e");
      notifyListeners();
    }
  }

  /// get salesMen........

  Future<void> getSalesmen(String routeId) async {
    try {
      _staffList.clear();
      sectionASalesmanName = '';
      sectionBSalesmanName = '';
      selectedSalesmanSection = "Section A";

      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .where('STAFF_ROUTE_ID', arrayContains: routeId)
          .get();


      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        String section = (data['SECTION'] ?? '').toString().trim();
        String name = data['STAFF_NAME'] ?? '';


        // Only add staff with valid sections
        if (section.isNotEmpty) {
          StaffDetailsClass staff = StaffDetailsClass(
            data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
            section,
            data['TRANSFER_TO_ROUTE_ID'] ?? '',
            data['STAFF_JOB_ROLE'] ?? '',
            data['STAFF_ID'] ?? '',
            data['STAFF_REGION'] ?? '',
            data['STAFF_REGION_ID'] ?? [],
            data['STAFF_EMPLOYEE_ID'] ?? '',
            data['STAFF_EMIRATES_ID'] ?? '',
            name,
            data['STAFF_IMAGE'] ?? '',
            data['STAFF_PHONE_NUMBER'] ?? '',
            data['STAFF_WHATSAPP_NUMBER'] ?? '',
            data['STAFF_LATITUDE']?.toString() ?? '',
            data['STAFF_LONGITUDE']?.toString() ?? '',
            (data['STAFF_ROUTE'] ?? []).cast<String>(),
            (data['STAFF_ROUTE_ID'] ?? []).cast<String>(),
            data['ACTIVE_CUSTOMER'] ?? '',
            "",
            '',
            '',
            '',
            isDeactivated: data['IS_DEACTIVATED'] ?? false,  data['CREDIT_LIMIT'] ?? 0,
          );

          _staffList.add(staff);

          // Case-insensitive section comparison
          if (section.toLowerCase() == 'section a'.toLowerCase() && sectionASalesmanName.isEmpty) {
            sectionASalesmanName = name;
            // print("Set Section A: $name");
          } else if (section.toLowerCase() == 'section b'.toLowerCase() && sectionBSalesmanName.isEmpty) {
            sectionBSalesmanName = name;
            // print("Set Section B: $name");
          }
        }
      }

      print("FINAL Section A: '$sectionASalesmanName'");
      print("FINAL Section B: '$sectionBSalesmanName'");

      notifyListeners();
    } catch (e) {
      print('Error fetching salesman names: $e');
      print('Stack trace: ${StackTrace.current}');
    }
  }

  void switchSalesmanSection() {
    if (sectionASalesmanName.isNotEmpty && sectionBSalesmanName.isNotEmpty) {
      selectedSalesmanSection =
      selectedSalesmanSection == "Section A" ? "Section B" : "Section A";
      notifyListeners();
    }
  }

  /// get cashier settlement data .................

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

  Future<void> getCashierSettlementData(String staffId,String cashierId, String from) async {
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

      String searchType = from == "Executive" ? "Sales Executive" :
      (from == "Driver" ? "Driver" : "Salesman");
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      final snapshot = await FirebaseFirestore.instance
          .collection('CASHIER_SETTLEMENT')
          .where('STAFF_ID', isEqualTo: staffId)
          .where('CASHIER_ID', isEqualTo: cashierId)
          .where('SEARCH_TYPE', isEqualTo: searchType)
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
        totalSaleAmount = (data['TOTAL_SALE_AMOUNT'] as num?)?.toDouble();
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
        cashierId = data['CASHIER_ID']!.toString();
        cashier = data['CASHIER']?.toString();
        cashierPhone = data['CASHIER_PHONE']?.toString();
        date = data['DATE']?.toString();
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
      // print("cashierId: $cashierId");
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




















  /// fetch corpurate customer list

  List<CorporateCustomerModel> corporatesCustomerModelList = [];
  List<CorporateCustomerModel> filteredCorporateCustomerList = [];
  bool corporatesCustomerLoader=false;

  void fetchCorporateCustomer(DateTime startDate, DateTime endDate) async {
    // Adjust the range to include the entire endDate
    DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
    DateTime end =
    DateTime(endDate.year, endDate.month, endDate.day).add(Duration(days: 1));

    print("Querying from $start to $end");

    try {
      corporatesCustomerModelList.clear();
      filteredCorporateCustomerList.clear();
      corporatesCustomerLoader = true;
      notifyListeners();

      final snapshot = await db
          .collection("CUSTOMERS")
          .where('CUSTOMER_CATEGORY', isEqualTo: "Corporate Customer")
          .where('timestamp', isGreaterThanOrEqualTo: start)
          .where('timestamp', isLessThan: end)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          List<FiveGallonBottleModel> bottleList = [];

          // ✅ Correct handling when FIVE_GALLON_BOTTLE is a Map
          if (map["FIVE_GALLON_BOTTLE"] is Map) {
            var item = map["FIVE_GALLON_BOTTLE"] as Map;

            double parseToDouble(dynamic value) {
              if (value == null) return 0.0;
              if (value is double) return value;
              if (value is int) return value.toDouble();
              if (value is String) return double.tryParse(value) ?? 0.0;
              return 0.0;
            }

            bottleList.add(
              FiveGallonBottleModel(
                parseToDouble(item["DEPOSIT_COUNT"]),
                parseToDouble(item["DEPOSIT_PRICE"]),
                parseToDouble(item["FACILITY_COUNT"]),
                parseToDouble(item["FACILITY_PRICE"]),
                parseToDouble(item["TOTAL_COUNT"]),
                parseToDouble(item["TOTAL_PRICE"]),
              ),
            );
          }

          corporatesCustomerModelList.add(
            CorporateCustomerModel(
              element.id,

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
              map["BUILDING_NAME"]?.toString() ?? '',
              map["BUILDING_NUMBER"]?.toString() ?? '',
              (map["timestamp"] as Timestamp).toDate(),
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
              map["CUSTOMER_PRICE"] != null
                  ? double.parse(map["CUSTOMER_PRICE"].toString())
                  : 0.0,
              map["CURRENT_WEEKLY_CONSUMPTION"] != null
                  ? double.parse(map["CURRENT_WEEKLY_CONSUMPTION"].toString())
                  : 0.0,
              map["CURRENT_PRIZE"] != null
                  ? double.parse(map["CURRENT_PRIZE"].toString())
                  : 0.0,
              map["LATITUDE"] != null
                  ? double.parse(map["LATITUDE"].toString())
                  : 0.0,
              map["LONGITUDE"] != null
                  ? double.parse(map["LONGITUDE"].toString())
                  : 0.0,
              map["BUILDING_LOCATION"]?.toString() ?? '',
              map["CURRENT_SUPPLIER"]?.toString() ?? '',
              map["FOLLOW_UP_DATE"] != null
                  ? (map["FOLLOW_UP_DATE"] as Timestamp).toDate()
                  : DateTime.now(),
            ),
          );
        }
        filteredCorporateCustomerList = corporatesCustomerModelList;
        notifyListeners();
      } else {
        print("No corporate customers found in this date range.");
      }
    } catch (e) {
      print("Error fetching data: $e");
    }
    corporatesCustomerLoader=false;
    notifyListeners();
  }

  /// search  corporate customers

  TextEditingController searchCorporateCustomerCT = TextEditingController();
  void searchCorporateCustomer(String query) {
    filteredCorporateCustomerList = corporatesCustomerModelList.where((customer) {
      final name = customer.buildingName.toLowerCase();
      final cusname = customer.customerName.toLowerCase();
      final phone = customer.customerPhone.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) || phone.contains(input)||cusname.contains(input);
    }).toList();
    notifyListeners();
  }
  /// pdf  corporate customers
  Future<void> downloadCorporateCustomerPDF() async {
    final pdf = pw.Document();

    // Add title and date range
    pdf.addPage(pw.Page(
      build: (context) {
        return pw.Column(children: [
          pw.Text(
            'Corporate Customer Report',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 20),
          // Table
          pw.Table(
            border: pw.TableBorder.all(),
            children: [
              // Header row
              pw.TableRow(
                children: [
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Name', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Phone', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building Name', style:
                      pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building No', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Bottle Count', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Amount', style: pw.TextStyle(fontSize: 10))),
                ],
              ),
              // Data rows
              ...filteredCorporateCustomerList.map((customer) => pw.TableRow(
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.customerName),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text("+"+customer.customerPhone),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.buildingName),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.fiveGallonBottle.isNotEmpty
                        ? '${customer.fiveGallonBottle.first.totalCount}'
                        : '0'),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:    pw.Text(customer.fiveGallonBottle.isNotEmpty
                        ? '${NumberFormat("#,##0.00").format(customer.fiveGallonBottle.first.totalPrice)} AED'
                        : '0 AED'),),
                ],
              )),
            ],
          ),
        ]);
      },
    ));

    // final bytes = await pdf.save();
    // final blob = html.Blob([bytes], 'application/pdf');
    // final url = html.Url.createObjectUrlFromBlob(blob);
    // final anchor = html.AnchorElement(href: url)
    //   ..setAttribute("download",
    //       "corporate_customers_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf")
    //   ..click();
    // html.Url.revokeObjectUrl(url);
  }

  /// excel  corporate customers
  Future<void> downloadCorporateCustomerExcel() async {
    final excel = Excel.createExcel();
    final sheet = excel['Corporate Customers'];

    // Title
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Corporate Customer Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    // Headers
    final headers = [
      'Customer Name',
      'Customer Phone',
      'Building Name',
      'Building No',
      'Bottle Count',
      'Amount'
    ];

    for (var i = 0; i < headers.length; i++) {
      final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 2));
      cell.value = headers[i];
      cell.cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    // Data Rows
    int row = 3;
    for (var customer in filteredCorporateCustomerList) {
      final bottle = customer.fiveGallonBottle.isNotEmpty
          ? customer.fiveGallonBottle.first
          : null;

      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
          customer.customerName;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
      '+${customer.customerPhone}';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
          customer.buildingName;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row)).value =
          customer.buildingNumber ?? '';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row)).value =
      bottle != null ? bottle.totalCount.toString() : '0';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row)).value =
      bottle != null
          ? '${NumberFormat("#,##0.00").format(bottle.totalPrice)} AED'
          : '0 AED';

      row++;
    }

    // Auto column width (approximation)
    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      if (bytes != null) {
        // final blob = html.Blob(
        //     [bytes],
        //     'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download",
        //       "corporate_customers_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx")
        //   ..style.display = 'none';
        // html.document.body?.children.add(anchor);
        // anchor.click();
        // html.document.body?.children.remove(anchor);
        // html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error downloading Excel: $e');
    }
  }

  /// fetch corporate customer requests


  List<CustomerEnquiry> corporateCustomerRequestDetails = [];
  List<CustomerEnquiry> filterCorporateCustomerRequestDetails = [];
  bool requestLoader=false;


  Future<List<CustomerEnquiry>> fetchCorporateCustomersDateWiseRequests(DateTime startDate, DateTime endDate) async {
    DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
    DateTime end =
    DateTime(endDate.year, endDate.month, endDate.day).add(Duration(days: 1));

    print("Querying from $start to $end");
    try {
      corporateCustomerRequestDetails.clear();
      filterCorporateCustomerRequestDetails.clear();
      requestLoader = true;
      notifyListeners(); // Notify UI to show loader



      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('ENQUIRIES')
          .where('CUSTOMER_CATEGORY', isEqualTo: 'Corporate Customer')
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: start)
          .where('ADDED_BY_DATE', isLessThan: end)
          .get();

      for (var doc in snapshot.docs) {
        corporateCustomerRequestDetails
            .add(CustomerEnquiry.fromMap(doc.data() as Map<String, dynamic>));
      }

      filterCorporateCustomerRequestDetails
          .addAll(corporateCustomerRequestDetails);

      return corporateCustomerRequestDetails;
    } catch (e) {
      print('Error fetching corporate customers: $e');
      return [];
    } finally {
      requestLoader = false;
      notifyListeners(); // Notify UI to hide loader
    }
  }

  /// search  corporate customers

  void searchCorporateCustomerRequests(String query) {
    filterCorporateCustomerRequestDetails = corporateCustomerRequestDetails.where((customer) {
      final name = customer.buildingName.toLowerCase();
      final cusname = customer.customerName.toLowerCase();
      final phone = customer.customerPhone.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) || phone.contains(input)||cusname.contains(input);
    }).toList();
    notifyListeners();
  }
  /// pdf  corporate customers request
  Future<void> downloadCorporateCustomerRequestPDF() async {
    final pdf = pw.Document();

    // Add title and date range
    pdf.addPage(pw.Page(
      build: (context) {
        return pw.Column(children: [
          pw.Text(
            'Corporate Customer  Request Report',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 20),
          // Table
          pw.Table(
            border: pw.TableBorder.all(),
            children: [
              // Header row
              pw.TableRow(
                children: [
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Name', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Phone', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building Name', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building No', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Bottle Count', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Prize', style: pw.TextStyle(fontSize: 10))),
                ],
              ),
              // Data rows
              ...filterCorporateCustomerRequestDetails.map((customer) => pw.TableRow(
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.customerName),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text("+"+customer.customerPhone),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.buildingName),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.buildingNumber),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.requiredBottles!=''
                        ? '${customer.requiredBottles}'
                        : '0'),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:    pw.Text(customer.currentPrize!=''
                        ? '${NumberFormat("#,##0.00").format(customer.currentPrize)} AED'
                        : '0 AED'),),
                ],
              )),
            ],
          ),
        ]);
      },
    ));
    //
    // final bytes = await pdf.save();
    // final blob = html.Blob([bytes], 'application/pdf');
    // final url = html.Url.createObjectUrlFromBlob(blob);
    // final anchor = html.AnchorElement(href: url)
    //   ..setAttribute("download",
    //       "corporate_customers_Request${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf")
    //   ..click();
    // html.Url.revokeObjectUrl(url);
  }

  /// excel  corporate customers request
  Future<void> downloadCorporateCustomerRequestExcel() async {
    final excel = Excel.createExcel();
    final sheet = excel['Corporate Customer  Request Report'];

    // Title
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Corporate Customer  Request Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    // Headers
    final headers = [
      'Customer Name',
      'Customer Phone',
      'Building Name',
      'Building No',
      'Bottle Count',
      'Customer Prize'
    ];

    for (var i = 0; i < headers.length; i++) {
      final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 2));
      cell.value = headers[i];
      cell.cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    // Data Rows
    int row = 3;
    for (var customer in filterCorporateCustomerRequestDetails) {


      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
          customer.customerName;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
      '+${customer.customerPhone}';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
          customer.buildingName;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row)).value =
          customer.buildingNumber ?? '';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row)).value =
      customer.requiredBottles != '' ?customer.requiredBottles : '0';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row)).value =
      customer.currentPrize != ''
          ? '${NumberFormat("#,##0.00").format( customer.currentPrize)} AED'
          : '0 AED';

      row++;
    }

    // Auto column width (approximation)
    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      if (bytes != null) {
        // final blob = html.Blob(
        //     [bytes],
        //     'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download",
        //       "corporate_customers_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx")
        //   ..style.display = 'none';
        // html.document.body?.children.add(anchor);
        // anchor.click();
        // html.document.body?.children.remove(anchor);
        // html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error downloading Excel:$e');
    }
    }


    /// Fetch payment details for a customer
    List<Map<String, dynamic>> paymentDetails = [];
    List<Map<String, dynamic>> filterpaymentDetails = [];
    bool paymentLoader = false;

  String? selectedCustomerId;

  void setSelectedCustomerId(String? customerId) {
    selectedCustomerId = customerId;
    notifyListeners();
  }

    Future<void> getCustomerPaymentDetails(String customerId) async {
      try {
        paymentLoader = true;
        notifyListeners();

        paymentDetails.clear();
        filterpaymentDetails.clear();

        final QuerySnapshot paymentSnapshot = await db
            .collection('BILLS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        print("Found ${paymentSnapshot.docs.length} payment records for customer $customerId");

        for (var doc in paymentSnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          DateTime parsedDate;
          if (data['ADDED_DATE'] is Timestamp) {
            parsedDate = (data['ADDED_DATE'] as Timestamp).toDate();
          } else if (data['ADDED_DATE'] is String) {
            parsedDate = DateTime.parse(data['ADDED_DATE']);
          } else {
            parsedDate = DateTime.now();
          }

          paymentDetails.add({
            'billId': doc.id,
            'amount': data['TOTAL_PRICE'] ?? 0.0,
            'date': parsedDate,
            // 'date': data['ADDED_DATE'] != null
            //     ? (data['ADDED_DATE'] as Timestamp).toDate()
            //     : DateTime.now(),
            'paymentMethod': (data['PAYMENT_TYPE'] is String)
                ? data['PAYMENT_TYPE']
                : (data['PAYMENT_TYPE'] is List && data['PAYMENT_TYPE'].isNotEmpty)
                ? data['PAYMENT_TYPE'].join(', ')
                : 'Unknown',
            
            // 'paymentMethod': data['PAYMENT_TYPE'] ?? 'Unknown',
          });

        }

        setSelectedCustomerId(customerId);

        paymentLoader = false;
        filterpaymentDetails=paymentDetails;
        notifyListeners();
      } catch (e) {
        paymentLoader = false;
        print("Error fetching payment details: $e");
        notifyListeners();
      }
    }

// Fetch and filter payment details by date range directly from Firestore
// Fetch and filter payment details by date range for a specific customer
  Future<void> getPaymentDetailsByDate(DateTime startDate, DateTime endDate, {String? customerId}) async {
    try {
      paymentLoader = true;
      notifyListeners();

      // Clear the filtered list
      filterpaymentDetails.clear();

      // Format dates to ensure consistent comparison (removing time part)
      final DateTime formattedStartDate = DateTime(startDate.year, startDate.month, startDate.day);
      final Timestamp startTimestamp = Timestamp.fromDate(formattedStartDate);

      final DateTime formattedEndDate = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59);
      final Timestamp endTimestamp = Timestamp.fromDate(formattedEndDate);

      print("Filtering payments between $formattedStartDate and $formattedEndDate${customerId != null ? ' for customer $customerId' : ''}");

      // Start building the query
      Query query = db.collection('BILLS');

      // Add date range conditions
      query = query.where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
          .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);

      // Add customer ID condition if provided
      if (customerId != null && customerId.isNotEmpty) {
        query = query.where('CUSTOMER_ID', isEqualTo: customerId);
      }

      // Execute the query
      final QuerySnapshot paymentSnapshot = await query.get();

      print("Found ${paymentSnapshot.docs.length} payment records within date range${customerId != null ? ' for customer $customerId' : ''}");

      // Process the returned documents
      for (var doc in paymentSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        DateTime parsedDate;
        if (data['ADDED_DATE'] is Timestamp) {
          parsedDate = (data['ADDED_DATE'] as Timestamp).toDate();
        } else if (data['ADDED_DATE'] is String) {
          parsedDate = DateTime.parse(data['ADDED_DATE']);
        } else {
          parsedDate = DateTime.now();
        }

        filterpaymentDetails.add({
          'billId': doc.id,
          'amount': data['TOTAL_PRICE'] ?? 0.0,
          'date': parsedDate,
          'customerId': data['CUSTOMER_ID'] ?? '',
          'paymentMethod': (data['PAYMENT_TYPE'] is String)
              ? data['PAYMENT_TYPE']
              : (data['PAYMENT_TYPE'] is List && data['PAYMENT_TYPE'].isNotEmpty)
              ? data['PAYMENT_TYPE'].join(', ')
              : 'Unknown',
        });
      }
      setSelectedCustomerId(customerId);

      // Update main payment details list if we're fetching for a specific customer
      if (customerId != null) {
        paymentDetails = List.from(filterpaymentDetails);
      }

      paymentLoader = false;
      notifyListeners();
    } catch (e) {
      paymentLoader = false;
      print("Error fetching payment details by date: $e");
      notifyListeners();
    }
  }
  Future<void> testPath() async {
    Directory? dir = await getExternalStorageDirectory();
    print("Path: ${dir?.path}");
  }

  Future<void> exportPaymentsToPDF() async {
    final pdf = pw.Document();
    final dateFormatter = DateFormat('dd/MM/yyyy');

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start, // Left-align the column
            children: [
              pw.Text(
                "Customer Payment Details",
                style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
                textAlign: pw.TextAlign.center, // Only center this title text
              ),
              pw.SizedBox(height: 20),
              pw.Table.fromTextArray(
                headers: ['Bill ID', 'Amount', 'Date', 'Payment Method'],
                data: paymentDetails.map((payment) {
                  return [
                    payment['billId'],
                    '${(payment['amount'])} AED',
                    payment['date'] != null
                        ? dateFormatter.format(payment['date'])
                        : '',
                    payment['paymentMethod']
                  ];
                }).toList(),
                cellAlignment: pw.Alignment.center,        // center text in each cell
                headerAlignment: pw.Alignment.center,      // center header text
                headerStyle: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
                cellStyle: pw.TextStyle(fontSize: 10),
              ),
            ],
          );
        },
      ),
    );

    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: 'customer_payments.pdf',
    );
  }

  Future<void> exportPaymentsToExcel() async {
    try {
      final excel = Excel.createExcel();
      final sheet = excel['Payments'];

      // Styles
      final headerStyle = CellStyle(
        bold: true,
        fontFamily: getFontFamily(FontFamily.Calibri),
      );

      final titleStyle = CellStyle(
        bold: true,
        fontSize: 16,
        fontFamily: getFontFamily(FontFamily.Calibri),
        horizontalAlign: HorizontalAlign.Center,
      );

      // Set title in row 0, merged across A-D (0–3)
      final titleCell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0));
      titleCell.value = 'Customer Payment Report';
      titleCell.cellStyle = titleStyle;
      sheet.merge(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: 0));

      // Header row (on row index 1 now)
      List<String> headers = ['Bill ID', 'Amount ', 'Date', 'Payment Method'];
      for (int col = 0; col < headers.length; col++) {
        final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: col, rowIndex: 1));
        cell.value = headers[col];
        cell.cellStyle = headerStyle;
      }

      // Set column widths
      sheet.setColWidth(0, 25); // A
      sheet.setColWidth(1, 15); // B
      sheet.setColWidth(2, 15); // C
      sheet.setColWidth(3, 20); // D

      // Data rows start at index 2
      int rowIndex = 2;
      for (int i = 0; i < paymentDetails.length; i++) {

        final dateFormatter = DateFormat('dd/MM/yyyy');

        final payment = paymentDetails[i];
        List<String> row = [
          payment['billId'],
          '${(payment['amount'])} AED',
          payment['date'] is DateTime
              ? dateFormatter.format(payment['date'])
              : '',
          payment['paymentMethod'],
        ];

        for (int col = 0; col < row.length; col++) {
          sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: col, rowIndex: rowIndex))
              .value = row[col];
        }

        rowIndex += 2; // Add space after each row
      }

      final bytes = Uint8List.fromList(excel.encode()!);
      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute('download', 'customer_payments.xlsx')
        ..click();
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      print("Error exporting to Excel (Web): $e");
    }
  }

  bool isFetchingSalesReport = false;
  double totalSalesAmount = 0;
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

  List<double> cashierSalesReportAmountList = [];
  List<int> cashierSalesReportCountList = [];

  Future<void> fetchSeOrRouteSalesReportForHeadCashier(
       DateTime startDate, DateTime endDate) async {
    // Prevent multiple simultaneous executions
    if (isFetchingSalesReport) {
      return;
    }
    try {
      cashierSalesReportAmountList.clear();
      cashierSalesReportCountList.clear();
      isFetchingSalesReport = true;
      // Initialize variables
      totalSalesAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;
      // Use Future.wait to run queries in parallel
      final results = await Future.wait([
        // Get total sales amount
        db
            .collection("BILLS")
            // .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),
        db.collection("BILLS")
            // .where("ADDED_BY_ID", isEqualTo: userId)
            .where("PAYMENT_TYPE", arrayContains: "CARD")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('CARD'))
            .get(),

        db.collection("BILLS")
            // .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("CARD", isGreaterThan: 0)
            .count()
            .get(),

        db
            .collection("BILLS")
            // .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('CREDIT'))
            .get(),
        db
            .collection("BILLS")
            // .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("CREDIT", isGreaterThan: 0)
            .count()
            .get(),
        db
            .collection("BILLS")
            // .where("ADDED_BY_ID", isEqualTo: userId)
            .where("PAYMENT_TYPE", arrayContains: "CASH")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('CASH'))
            .get(),
        db
            .collection("BILLS")
            // .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),
        db
            .collection("BILLS")
            // .where("ADDED_BY_ID", isEqualTo: userId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),
        db
            .collection("BILLS")
            // .where("ADDED_BY_ID", isEqualTo: userId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .count()
            .get(),
      ]);

      // Process results
      totalSalesAmount = results[0].getSum('GRAND_TOTAL') ?? 0;
      totalSalesByCardAmount = results[1].getSum('CARD') ?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCorporateCustomers = results[3].getSum('CREDIT') ?? 0;
      totalSalesByCorporateCustomersCount = results[4].count ?? 0;
      totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
      totalSalesByCashAmountCount = results[6].count ?? 0;
      totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
      totalPenaltyCount = results[8].count ?? 0;
      cashierSalesReportAmountList = [
        totalSalesAmount,
        totalSalesByCashAmount + totalSalesByCardAmount,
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
      notifyListeners();
    }catch(e){
      debugPrint("djjjjjjjjjjjj : "+e.toString());
    }
    finally {

      isFetchingSalesReport = false;
    }
  }

  // String selectedCashierDate = '';
  // DateTime selectedCashierDateTime=DateTime.now();
  // void selectCashierDate(DateTime date) {
  //   selectedCashierDate = DateFormat('dd/MM/yyyy').format(date);
  //   selectedCashierDateTime=date;
  //   notifyListeners();
  // }


  List<Map<String, dynamic>> customersByPaymentTypeList = [];

  Future<void> fetchCustomersByPaymentTypeForHeadCashier(String fromWhere,DateTime startDate,DateTime endDate) async {

    customersByPaymentTypeList.clear();
    // DateTime startDate = DateTime(selectedCashierDateTime.year, selectedCashierDateTime.month, selectedCashierDateTime.day);
    // DateTime endDate = DateTime(selectedCashierDateTime.year, selectedCashierDateTime.month, selectedCashierDateTime.day, 23, 59, 59, 999);
    QuerySnapshot<Map<String, dynamic>>?  billsSnapshot;
    switch(fromWhere){
      case "CASH":
        billsSnapshot= await db.collection('BILLS')
            // .where("ADDED_BY_ID",isEqualTo: staffId)
            .where("CASH", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
        break;
      case "CARD":
        billsSnapshot= await db.collection('BILLS')
            // .where("ADDED_BY_ID",isEqualTo: staffId)
            .where("CARD", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
        break;
      case "CREDIT":
        billsSnapshot= await db.collection('BILLS')
            // .where("ADDED_BY_ID",isEqualTo: staffId)
            .where("CREDIT", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
            .get();
        break;
      case "LOST":
        billsSnapshot=await db.collection("BILLS")
            // .where("ADDED_BY_ID", isEqualTo: staffId)
            .where("AGREEMENT_TYPE", isEqualTo: "LOST")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate).get();
        break;
      default:
        break;
    }
    customersByPaymentTypeList.clear();
    if(billsSnapshot!=null){
      for (var doc in billsSnapshot.docs) {
        final data = doc.data();
        double totalAmount=0;
        if(fromWhere=="LOST"){
          totalAmount=data["GRAND_TOTAL"]??0;
        }else{
          totalAmount=data[fromWhere]??0;
        }
        customersByPaymentTypeList.add({
          'customer name': data["CUSTOMER_NAME"]??"",
          'customer phone': data["CUSTOMER_PHONE"]??"",
          'customer id': data["CUSTOMER_ID"]??"",
          'totalAmount': totalAmount,
          'time': data["ADDED_BY_DATE"].toDate(),
        });
      }
    }
    notifyListeners();
  }




}