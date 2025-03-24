import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../Sales Executive/models/salesReportModelForSe.dart';

class SaleReportScreenProvider with ChangeNotifier {
  String _selectedCategory = "Dashboard"; // Default value
  final FirebaseFirestore db = FirebaseFirestore.instance;

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify the UI of the change
  }

  String currentItem = "Creditors";
  void creditReportScreenTabString(String item) {
    currentItem = item;
    notifyListeners();
  }

  List<bool> _isExpandedList = List.filled(10, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];

  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  TextEditingController dateController = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  void resetToToday() {
    dateController =  TextEditingController(
      text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);
    notifyListeners();
  }
  double totalSalesAmount=0;
  double totalSalesByCardAmount=0;
  int totalCountByCard=0;
  double totalSalesByCashAmount=0;
  int totalCountByCash=0;
  double totalCouponBookSaleAmount=0;
  int totalCouponBookSaleCount=0;

  bool isFetchingSalesReport = false;

  Future<void> fetchDashboardReportForSalesman(String userId,var startDate,var endDate) async {
    // Prevent multiple simultaneous executions
    if (isFetchingSalesReport) {
      return;
    }
    try {
      isFetchingSalesReport = true;
      // Initialize variables
      totalSalesAmount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalCouponBookSaleAmount = 0;
      totalCountByCard = 0;
      totalCountByCash = 0;
      totalCouponBookSaleCount = 0;

      // Use Future.wait to run queries in parallel
      final results = await Future.wait([
        // Get total sales amount
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "ACTIVE")
            .where("ADDED_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('TOTAL_AMOUNT'))
            .get(),

        // Get total sales by card
        db.collection("ENQUIRIES")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ENQUIRY_STATUS", isEqualTo: "SALE")
            .where("PAYMENT_TYPE", isEqualTo: "Card")
            .where("SALE_DATE",isGreaterThanOrEqualTo:startDate)
            .where("SALE_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('TOTAL_AMOUNT'))
            .get(),

        // Get count of card payments
        db.collection("ENQUIRIES")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ENQUIRY_STATUS", isEqualTo: "SALE")
            .where("PAYMENT_TYPE", isEqualTo: "Card")
            .where("SALE_DATE",isGreaterThanOrEqualTo:startDate)
            .where("SALE_DATE",isLessThanOrEqualTo:endDate)
            .count()
            .get(),

        // Get total sales by cash
        db.collection("ENQUIRIES")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ENQUIRY_STATUS", isEqualTo: "SALE")
            .where("PAYMENT_TYPE", isEqualTo: "Cash")
            .where("SALE_DATE",isGreaterThanOrEqualTo:startDate)
            .where("SALE_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('TOTAL_AMOUNT'))
            .get(),

        // Get count of cash payments
        db.collection("ENQUIRIES")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ENQUIRY_STATUS", isEqualTo: "SALE")
            .where("PAYMENT_TYPE", isEqualTo: "Cash")
            .where("SALE_DATE",isGreaterThanOrEqualTo:startDate)
            .where("SALE_DATE",isLessThanOrEqualTo:endDate)
            .count()
            .get(),

        // Get coupon book sales amount
        db.collection("ENQUIRIES")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ENQUIRY_STATUS", isEqualTo: "SALE")
            .where("SALE_DATE",isGreaterThanOrEqualTo:startDate)
            .where("SALE_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('COUPON_AMOUNT'))
            .get(),

        // Get coupon book count
        db.collection("ENQUIRIES")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ENQUIRY_STATUS", isEqualTo: "SALE")
            .where("SALE_DATE",isGreaterThanOrEqualTo:startDate)
            .where("SALE_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('COUPON_COUNT'))
            .get(),
      ]);

      // Process results
      totalSalesAmount = results[0].getSum('TOTAL_AMOUNT') ?? 0;
      totalSalesByCardAmount = results[1].getSum('TOTAL_AMOUNT') ?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCashAmount = results[3].getSum('TOTAL_AMOUNT') ?? 0;
      totalCountByCash = results[4].count ?? 0;
      totalCouponBookSaleAmount = results[5].getSum('COUPON_AMOUNT') ?? 0;
      totalCouponBookSaleCount = (results[6].getSum('COUPON_COUNT') ?? 0).toInt();

      notifyListeners();
    } finally {
      isFetchingSalesReport = false;
    }
  }
  loadSalesReport(bool value){
    isLoadSalesReport=value;
    notifyListeners();
  }
  List<SalesReportModelForSe>salesReportListForSalesman=[];
  List<SalesReportModelForSe>filterSalesReportListForSalesman=[];
  bool isLoadSalesReport=false;
  fetchSalesReportForSalesman(String userId,var startDate,var endDate) {
    loadSalesReport(true);
    if (!isLoadSalesReport) {
      return;
    }
    filterSalesReportListForSalesman.clear();
    salesReportListForSalesman.clear();
    db.collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("STATUS", isEqualTo: "ACTIVE").where("ADDED_DATE",isGreaterThanOrEqualTo:startDate)
        .where("ADDED_DATE",isLessThanOrEqualTo:endDate).orderBy('ADDED_DATE',descending: true)
        .get().then((value) {
      if (value.docs.isNotEmpty) {
        filterSalesReportListForSalesman.clear();
        salesReportListForSalesman.clear();
        for (var element in value.docs) {
          Map<dynamic, dynamic> map = element.data();
          DateTime saleDate = DateTime.now();
          if (map['ADDED_DATE'] != null) {
            Timestamp timestamp = map['ADDED_DATE'];
            saleDate = timestamp.toDate();
          }

          salesReportListForSalesman.add(SalesReportModelForSe(
              map["CUSTOMER_ID"] ?? "",
              map["CUSTOMER_NAME"] ?? "",
              map["CUSTOMER_CATEGORY"] ?? "",
              map["BUILDING_NAME"] ?? "",
              map["INVOICE_NUMBER"] ?? "",
              map["CUSTOMER_PHONE"] ?? "",
              map["FLOOR"] ?? "",
              map["ROOM_NUMBER"] ?? "",
              map["DSR_BOTTLES"] ?? 0,
              map["PAYMENT_TYPE"] ?? "",
              saleDate,
              (map["TOTAL_AMOUNT"] ?? 0).toDouble(),
              0,
              false,[]
          ));
        }
        filterSalesReportListForSalesman=salesReportListForSalesman;
        loadSalesReport(false);
        notifyListeners();
      }
      else{
        loadSalesReport(false);
      }
    });
  }
  searchSaleReport(String query){
    filterSalesReportListForSalesman = salesReportListForSalesman.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }
  salesReportListExpand(int index){
    filterSalesReportListForSalesman[index].isExpandedList=!filterSalesReportListForSalesman[index].isExpandedList;
    notifyListeners();
  }

  bool isLoadCreditSalesReport=false;
  loadCreditSalesReport(bool value){
    isLoadCreditSalesReport=value;
    notifyListeners();
  }

  List<SalesReportModelForSe>salesCreditReportListForSalesman=[];
  List<SalesReportModelForSe>filterSalesCreditReportListForSalesman=[];

  Future<void> fetchCreditReportForSalesman(String userId, DateTime startDate, DateTime endDate) async {
    if (!isLoadCreditSalesReport) {
      return;
    }
    loadCreditSalesReport(true);
    salesCreditReportListForSalesman.clear();
    filterSalesCreditReportListForSalesman.clear();
    try {
      QuerySnapshot value = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("PAYMENT_TYPE", isEqualTo: "Credit")
          .where("ADDED_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_DATE", isLessThanOrEqualTo: endDate)
          .orderBy("ADDED_DATE", descending: true)  // Ensure index exists
          .get();

      if (value.docs.isNotEmpty) {
        salesCreditReportListForSalesman.clear();
        filterSalesCreditReportListForSalesman.clear();

        for (var element in value.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          DateTime saleDate = DateTime.now();
          if (map['ADDED_DATE'] != null) {
            saleDate = (map['ADDED_DATE'] as Timestamp).toDate();
          }

          salesCreditReportListForSalesman.add(SalesReportModelForSe(
              map["CUSTOMER_ID"] ?? "",
              map["CUSTOMER_NAME"] ?? "",
              map["CUSTOMER_CATEGORY"] ?? "",
              map["BUILDING_NAME"] ?? "",
              map["INVOICE_NUMBER"] ?? "",
              map["CUSTOMER_PHONE"] ?? "",
              map["FLOOR"] ?? "",
              map["ROOM_NUMBER"] ?? "",
              map["DSR_BOTTLES"] ?? 0,
              map["PAYMENT_TYPE"] ?? "",
              saleDate,
              (map["TOTAL_AMOUNT"] ?? 0).toDouble(),
              0,
              false,
              []
          ));
        }
        filterSalesCreditReportListForSalesman = List.from(salesCreditReportListForSalesman);
      }
    } catch (e) {
      print("Error fetching credit report: $e");
    } finally {
      loadCreditSalesReport(false);
      notifyListeners();
    }
  }


}
