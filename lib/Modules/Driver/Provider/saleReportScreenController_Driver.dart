import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SaleReportScreenProviderForDriver with ChangeNotifier {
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

  double totalSalesAmount=0;
  double totalSalesByCardAmount=0;
  int totalCountByCard=0;
  double totalSalesByCashAmount=0;
  int totalSalesByCashAmountCount=0;
  double totalCouponBookSaleAmount=0;
  int totalCouponBookSaleCount=0;
  double totalSalesByCorporateCustomers=0;
  int totalSalesByCorporateCustomersCount=0;
  double totalPenalty=0;
  int totalPenaltyCount=0;
  bool isFetchingSalesReport = false;

  TextEditingController dashboardDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);

  setSalesDashboardDateDefault(){
    dashboardDateCt = TextEditingController(
      text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);
    notifyListeners();
  }
  setDashboardDate(DateTime date){
    dashboardDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  Future<void> fetchDashboardReportForDriver(String userId,DateTime startDate,DateTime endDate) async {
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
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;

      print("user id $userId");
      // Use Future.wait to run queries in parallel
      final results = await Future.wait([
        // Get total sales amount
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('GRAND_TOTAL'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('CARD'))
            .get(),

        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .where("CARD", isGreaterThan: 0)
            .count()
            .get(),

        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('CREDIT'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .where("CREDIT", isGreaterThan: 0)
            .count()
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('CASH'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .where("CASH", isGreaterThan: 0)
            .count()
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("AGREEMENT_TYPE",isEqualTo:"LOST")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .aggregate(sum('TOTAL_PRICE'))
            .get(),
        db.collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("AGREEMENT_TYPE",isEqualTo:"LOST")
            .where("ADDED_BY_DATE",isGreaterThanOrEqualTo:startDate)
            .where("ADDED_BY_DATE",isLessThanOrEqualTo:endDate)
            .count()
            .get(),

      ]);

      // Process results
      totalSalesAmount = results[0].getSum('GRAND_TOTAL')?? 0;
      totalSalesByCardAmount = results[1].getSum('CARD')?? 0;
      totalCountByCard = results[2].count ?? 0;
      totalSalesByCorporateCustomers = results[3].getSum('CREDIT') ?? 0;
      totalSalesByCorporateCustomersCount = results[4].count ?? 0;
      totalSalesByCashAmount = results[5].getSum('CASH') ?? 0;
      totalSalesByCashAmountCount = results[6].count ?? 0;
      totalPenalty = results[7].getSum('TOTAL_PRICE') ?? 0;
      totalPenaltyCount = results[8].count ?? 0;

      notifyListeners();
    } finally {
      isFetchingSalesReport = false;
    }
  }


}
