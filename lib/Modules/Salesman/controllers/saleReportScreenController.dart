import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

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


  double totalSalesAmount=0;
  double totalSalesByCardAmount=0;
  int totalCountByCard=0;
  double totalSalesByCashAmount=0;
  int totalCountByCash=0;
  double totalCouponBookSaleAmount=0;
  int totalCouponBookSaleCount=0;

  bool isFetchingSalesReport = false;

  Future<void> fetchSalesReportForSalesman(String userId,var startDate,var endDate) async {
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
        db.collection("ENQUIRIES")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("ENQUIRY_STATUS", isEqualTo: "SALE")
            .where("SALE_DATE",isGreaterThanOrEqualTo:startDate)
            .where("SALE_DATE",isLessThanOrEqualTo:endDate)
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

}
