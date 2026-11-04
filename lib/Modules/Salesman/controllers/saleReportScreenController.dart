import 'dart:convert';

import 'package:riviere/Services/firestore_logger.dart';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/my_functions.dart';
import '../../../utils/api_urls.dart';
import '../../Driver/Dialogs/model/modelClass.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../Sales Executive/models/salesReportModelForSe.dart';
import '../../SalesManager/modalClass/coupenModel.dart';
import '../models/salesDetailsModel.dart';
import 'salesManProvider.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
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
  DateTime? selectedDashboardDate;

  void setSelectedDashboardDate(DateTime date) {
    selectedDashboardDate = date;
    notifyListeners();
  }
  paymentByCardListExpand(int index){
    filterSalesByCardList[index].isExpandedList=!filterSalesByCardList[index].isExpandedList;
    notifyListeners();
  }
  paymentByCardListCollapse(){
for(var element in filterSalesByCardList){
  element.isExpandedList=false;
}    notifyListeners();
  }

  TextEditingController salesByCardDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  setSalesByCardDefault(DateTime date){
    salesByCardDateCt.text=DateFormat('dd-MM-yyyy').format(date);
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
  double saleByCouponAmount=0;
  double depositReturnedAmount=0;
  int depositReturnedCount=0;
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
  double totalSalesCoupon=0;
  int totalSalesCouponCount=0;
  double totalReturnSalesAmount=0;
  double totalCancelledSalesAmount=0;
  double totalPetBottleAmount = 0;
  int totalPetBottleCount = 0;
  bool isFetchingSalesReport = false;
  int creditCustomerCountNew = 0;
  double creditAmount = 0;
  int totalFocBottlesCount = 0;
  int totalMFocBottlesCount = 0;
  int totalPetBottleFocCount = 0;
  double totalSalesByOnlineAmount = 0;
  int totalCountByOnline = 0;

  double totalOnlinePayments = 0;
  int totalOnlinePaymentsCount = 0;

  List<SalesReportModelForSe> salesByOnlineList = [];
  List<SalesReportModelForSe> filterSalesByOnlineList = [];
  List<Map<String, dynamic>> aggregatedOnlineProductsList = [];
  bool isLoadingOnlinePayments = false;
  TextEditingController salesByOnlineDateCt = TextEditingController();
  List<SalesReportModelForSe> petBottleSalesList = [];
  List<SalesReportModelForSe> filterPetBottleSalesList = [];
  List<Map<String, dynamic>> aggregatedPetBottleProductsList = [];
  bool isLoadingPetBottleSales = false;
  bool showPetBottleProductsList = false;

  TextEditingController dashboardDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);

  setSalesDashboardDateDefault(){
    dashboardDateCt = TextEditingController(
      text: DateFormat('dd-MM-yyyy').format(DateTime.now()),);
    notifyListeners();
  }
  setDashboardDate(DateTime date){
    dashboardDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    reportDateController.text=DateFormat('dd-MM-yyyy').format(date);
    salesByCashDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    salesByCardDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    couponBookSaleDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    salesCorporateDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    salesPenaltyDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    salesByFocDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  Future<void> fetchDashboardReportForSalesman(
      String userId, DateTime startDate, DateTime endDate)
  async {

    if (isFetchingSalesReport) return;

    try {
      isFetchingSalesReport = true;

      /// 🔄 RESET VALUES
      totalSalesAmount = 0;
      saleByCouponAmount = 0;
      depositReturnedAmount = 0;
      depositReturnedCount = 0;
      totalSalesByCardAmount = 0;
      totalSalesByCashAmount = 0;
      totalSalesByCashAmountCount = 0;
      totalSalesByCorporateCustomers = 0;
      totalSalesByCorporateCustomersCount = 0;
      totalPenalty = 0;
      totalPenaltyCount = 0;
      totalSalesCoupon = 0;
      totalSalesCouponCount = 0;
      totalReturnSalesAmount = 0;
      totalCancelledSalesAmount = 0;
      creditCustomerCountNew = 0;
      creditAmount = 0;
      totalCouponBookSaleAmount = 0;
      totalCouponBookSaleCount = 0;
      totalPetBottleAmount = 0;
      totalPetBottleCount = 0;
      totalFocBottlesCount = 0;
      totalMFocBottlesCount = 0;
      totalPetBottleFocCount = 0;
      totalSalesByOnlineAmount = 0;
      totalCountByOnline = 0;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> routeIdList = prefs.getStringList('routeId') ?? [];
      String routeId = routeIdList.isNotEmpty ? routeIdList.first : '';
      final response = await http.post(
        Uri.parse("$backendUrl/api/fetch-sales-report"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "userId": userId,
          "startDate": startDate.toIso8601String(),
          "endDate": endDate.toIso8601String(),
          "routeId": routeId,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception("Server error ${response.statusCode}: ${response.body}");
      }

      final data = jsonDecode(response.body);

      totalSalesAmount = (data['totalSalesAmount'] ?? 0).toDouble();
      saleByCouponAmount = (data['saleByCouponAmount'] ?? 0).toDouble();
      depositReturnedAmount = (data['depositReturnedAmount'] ?? 0).toDouble();
      depositReturnedCount = data['depositReturnedCount'] ?? 0;
      totalSalesByCardAmount = (data['totalSalesByCardAmount'] ?? 0).toDouble();
      totalSalesByCashAmount = (data['totalSalesByCashAmount'] ?? 0).toDouble();
      totalSalesByCashAmountCount = data['totalSalesByCashAmountCount'] ?? 0;
      totalSalesByCorporateCustomers = (data['totalSalesByCorporateCustomers'] ?? 0).toDouble();
      totalSalesByCorporateCustomersCount = data['totalSalesByCorporateCustomersCount'] ?? 0;
      totalPenalty = (data['totalPenalty'] ?? 0).toDouble();
      totalPenaltyCount = data['totalPenaltyCount'] ?? 0;
      totalSalesCoupon = (data['totalSalesCoupon'] ?? 0).toDouble();
      totalSalesCouponCount = data['totalSalesCouponCount'] ?? 0;
      totalReturnSalesAmount = (data['totalReturnSalesAmount'] ?? 0).toDouble();
      totalCancelledSalesAmount = (data['totalCancelledSalesAmount'] ?? 0).toDouble();
      creditCustomerCountNew = data['creditCustomerCountNew'] ?? 0;
      creditAmount = (data['creditAmount'] ?? 0).toDouble();
      totalCouponBookSaleAmount = (data['totalCouponBookSaleAmount'] ?? 0).toDouble();
      totalCouponBookSaleCount = data['totalCouponBookSaleCount'] ?? 0;
      totalPetBottleAmount = (data['totalPetBottleAmount'] ?? 0).toDouble();
      totalPetBottleCount = data['totalPetBottleCount'] ?? 0;
      totalFocBottlesCount = (data['totalFocBottlesCount'] ?? 0).toInt();
      totalMFocBottlesCount = (data['totalMFocBottlesCount'] ?? 0).toInt();
      totalPetBottleFocCount = (data['totalPetBottleFocCount'] ?? 0).toInt();
      totalSalesByOnlineAmount = (data['totalSalesByOnlineAmount'] ?? 0).toDouble();
      totalCountByOnline = data['totalCountByOnline'] ?? 0;
      totalCountByCard = data['totalCountByCard'] ?? 0;

      log("totalPetBottleCount = $totalPetBottleCount");
      log("totalFocBottlesCount = $totalFocBottlesCount");
      log("totalMFocBottlesCount = $totalMFocBottlesCount");
      log("totalPetBottleFocCount = $totalPetBottleFocCount");
      //
      // await getShortageExcessAmountsForCashPayable();

      notifyListeners();

    } catch (e, stack) {
      debugPrint('Error fetching sales report: $e');
      debugPrint('Stack: $stack');
      showToast("Failed to load sales report: $e");
    } finally {
      isFetchingSalesReport = false;
    }
  }
//   Future<void> fetchDashboardReportForSalesman(
//       String userId, DateTime startDate, DateTime endDate)
//   async {
//
//     if (isFetchingSalesReport) return;
//
//     try {
//       isFetchingSalesReport = true;
//
//       /// 🔄 RESET VALUES
//       totalSalesAmount = 0;
//       saleByCouponAmount = 0;
//       depositReturnedAmount = 0;
//       depositReturnedCount = 0;
//       totalSalesByCardAmount = 0;
//       totalSalesByCashAmount = 0;
//       totalSalesByCashAmountCount = 0;
//       totalSalesByCorporateCustomers = 0;
//       totalSalesByCorporateCustomersCount = 0;
//       totalPenalty = 0;
//       totalPenaltyCount = 0;
//       totalSalesCoupon = 0;
//       totalSalesCouponCount = 0;
//       totalReturnSalesAmount = 0;
//       totalCancelledSalesAmount = 0;
//       creditCustomerCountNew = 0;
//       creditAmount = 0;
//       totalCouponBookSaleAmount = 0;
//       totalCouponBookSaleCount = 0;
//       totalPetBottleAmount = 0;
//       totalPetBottleCount = 0;
//       totalFocBottlesCount = 0;
//       totalMFocBottlesCount = 0;
//       totalPetBottleFocCount = 0;
//       totalSalesByOnlineAmount = 0;
//       totalCountByOnline = 0;
//       String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
//       String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
//       /// 🔎 BASE QUERY
//       final billsBaseQuery = db.collection("BILLS")
//           .where("ADDED_BY_ID", isEqualTo: userId)
//           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
//           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr);
//
//       final serviceAgreementsBaseQuery = db.collection("SERVICE_AGREEMENTS")
//           .where("ADDED_BY_ID", isEqualTo: userId)
//           .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
//           .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr);
// print("dsssssssssssssssssssssssssss");
//       /// 🚀 PARALLEL AGGREGATIONS
//       final results = await Future.wait([
//
//         /// ---- BILLS SUMS ----
//         billsBaseQuery.aggregate(sum('SALES_AMOUNT_TOTAL_ONLY')).get(),
//         billsBaseQuery.aggregate(sum('CARD')).get(),
//         billsBaseQuery.aggregate(sum('CREDIT')).get(),
//         billsBaseQuery.aggregate(sum('CASH')).get(),
//         billsBaseQuery.aggregate(sum('COUPON')).get(),
//
//         /// ---- COUNTS ----
//         billsBaseQuery.where("CARD", isGreaterThan: 0).count().get(),
//         billsBaseQuery.where("GRAND_TOTAL", isNotEqualTo: 0)
//             .where("CUSTOMER_CATEGORY", isEqualTo: 'Corporate Customer')
//             .count().get(),
//         billsBaseQuery.where("CASH", isGreaterThan: 0).count().get(),
//         billsBaseQuery.where("COUPON", isGreaterThan: 0).count().get(),
//
//         /// ---- SERVICE AGREEMENTS ----
//         serviceAgreementsBaseQuery
//             .where("AGREEMENT_TYPE", isEqualTo: "LOST")
//             .aggregate(sum('TOTAL_PRICE')).get(),
//
//         serviceAgreementsBaseQuery
//             .where("AGREEMENT_TYPE", isEqualTo: "LOST")
//             .count().get(),
//
//         serviceAgreementsBaseQuery
//             .where("AGREEMENT_TYPE", isEqualTo: "RETURN")
//             .aggregate(sum('TOTAL_PRICE')).get(),
//
//         serviceAgreementsBaseQuery
//             .where("AGREEMENT_TYPE", isEqualTo: "CANCEL")
//             .aggregate(sum('TOTAL_PRICE')).get(),
//
//         billsBaseQuery
//             .where("CUSTOMER_CATEGORY", isEqualTo: 'Corporate Customer')
//             .aggregate(sum('GRAND_TOTAL')).get(),
//
//         serviceAgreementsBaseQuery
//             .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
//             .where("RETURN_AMOUNT", isLessThan: 0)
//             .aggregate(sum('RETURN_AMOUNT')).get(),
//
//         billsBaseQuery
//             .where("CREDIT_CUSTOMER", isEqualTo: "YES")
//             .count().get(),
//
//         billsBaseQuery
//             .where("CREDIT_CUSTOMER", isEqualTo: "YES")
//             .aggregate(sum('CREDIT')).get(),
//
//         serviceAgreementsBaseQuery
//             .where("AGREEMENT_TYPE", whereIn: ["RETURN", "CANCEL"])
//             .where("RETURN_AMOUNT", isLessThan: 0)
//             .count().get(),
//
//         billsBaseQuery.aggregate(sum('COUPON_AMOUNT')).get(),
//         billsBaseQuery.where("COUPON_AMOUNT", isGreaterThan: 0).count().get(),
//         billsBaseQuery.aggregate(sum('PETBOTTLE_TOTAL_AMOUNT')).get(),
//         billsBaseQuery.where("PETBOTTLE_TOTAL_AMOUNT", isGreaterThan: 0).count().get(),
//         billsBaseQuery
//             .where("APPROVED_CREDIT_CUSTOMER", isEqualTo: "YES")
//             .aggregate(sum('SALES_AMOUNT_TOTAL_ONLY')).get(),
//
//         billsBaseQuery.aggregate(sum('FOC_BOTTLES')).get(),
//         billsBaseQuery.aggregate(sum('M_FOC_BOTTLES')).get(),
//         billsBaseQuery.aggregate(sum('PET_BOTTLE_FOC_COUNT')).get(),
//         billsBaseQuery.aggregate(sum('BANK_AMOUNT')).get(),
//         billsBaseQuery.where("BANK_AMOUNT", isGreaterThan: 0).count().get(),
//       ]);
//
//       /// 🎟 COUPON REDEEM CALCULATION
//       final couponSaleBills = await billsBaseQuery
//           .where("PAYMENT_TYPE", arrayContains: "COUPON")
//           .get();
//
//       for (var doc in couponSaleBills.docs) {
//         final data = doc.data();
//
//         if (data["COUPON_DETAILS"] is List) {
//           for (var coupon in data["COUPON_DETAILS"]) {
//             final redeemed = (coupon["redeemed_count"] ?? 0).toDouble();
//             final leafPrice = (coupon["leaf_price"] ?? 0).toDouble();
//
//             if (redeemed > 0) {
//               saleByCouponAmount += redeemed * leafPrice;
//             }
//           }
//         }
//       }
//       print('$saleByCouponAmount KFRFMKRFMRF ');
//
//       /// ✅ ASSIGN VALUES (SAFE CASTING)
//       final totalBillAmount = (results[0].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0).toDouble();
//       final approvedCreditSalesAmount = (results[22].getSum('SALES_AMOUNT_TOTAL_ONLY') ?? 0).toDouble();
//       // totalSalesAmount = totalBillAmount - saleByCouponAmount ;
//       totalSalesAmount = totalBillAmount - saleByCouponAmount - approvedCreditSalesAmount;
//
//       totalSalesByCardAmount =
//           (results[1].getSum('CARD') ?? 0).toDouble();
//
//       creditAmount =
//           (results[2].getSum('CREDIT') ?? 0).toDouble();
//
//       totalSalesByCashAmount =
//           (results[3].getSum('CASH') ?? 0).toDouble();
//
//       totalSalesCoupon =
//           (results[4].getSum('COUPON') ?? 0).toDouble();
//
//       print('$totalSalesCoupon ORKFMRKOMFR ');
//
//       totalCountByCard = results[5].count ?? 0;
//       totalSalesByCorporateCustomersCount = results[6].count ?? 0;
//       totalSalesByCashAmountCount = results[7].count ?? 0;
//       totalSalesCouponCount = results[8].count ?? 0;
//
//       totalPenalty =
//           (results[9].getSum('TOTAL_PRICE') ?? 0).toDouble();
//
//       totalPenaltyCount = results[10].count ?? 0;
//
//       totalReturnSalesAmount =
//           (results[11].getSum('TOTAL_PRICE') ?? 0).toDouble();
//
//       totalCancelledSalesAmount =
//           (results[12].getSum('TOTAL_PRICE') ?? 0).toDouble();
//
//       totalSalesByCorporateCustomers =
//           (results[13].getSum('GRAND_TOTAL') ?? 0).toDouble();
//
//       /// 🔴 Make Deposit Positive
//       depositReturnedAmount =
//           ((results[14].getSum('RETURN_AMOUNT') ?? 0).toDouble()).abs();
//
//       creditCustomerCountNew = results[15].count ?? 0;
//
//       depositReturnedCount = results[17].count ?? 0;
//
//       totalCouponBookSaleAmount =
//           (results[18].getSum('COUPON_AMOUNT') ?? 0).toDouble();
//
//       totalCouponBookSaleCount = results[19].count ?? 0;
//
//       totalPetBottleAmount =
//           (results[20].getSum('PETBOTTLE_TOTAL_AMOUNT') ?? 0).toDouble();
//       totalPetBottleCount = results[21].count ?? 0;
//
//       totalFocBottlesCount = (results[23].getSum('FOC_BOTTLES') ?? 0).toInt();
//       totalMFocBottlesCount =
//           (results[24].getSum('M_FOC_BOTTLES') ?? 0).toInt();
//       totalPetBottleFocCount =
//           (results[25].getSum('PET_BOTTLE_FOC_COUNT') ?? 0).toInt();
//       totalSalesByOnlineAmount =
//           (results[26].getSum('BANK_AMOUNT') ?? 0).toDouble();
//       totalCountByOnline = results[27].count ?? 0;
//       log("totalPetBottleCount = $totalPetBottleCount");
//       log("totalFocBottlesCount = $totalFocBottlesCount");
//       log("totalMFocBottlesCount = $totalMFocBottlesCount");
//       log("totalPetBottleFocCount = $totalPetBottleFocCount");
//
//       await getShortageExcessAmountsForCashPayable();
//
//       notifyListeners();
//
//     } catch (e, stack) {
//       debugPrint('Error fetching sales report: $e');
//     } finally {
//       isFetchingSalesReport = false;
//     }
//   }


  /// shortage and excess calculation (total payable).......
  List<ShortageExcessAmountModel> shortageAmountItems = [];
  double totalShortageAmount = 0.0;
  double totalExcessAmount = 0.0;
  double adjustedPayableAmount = 0.0;
  bool isLoadingAmounts = false;

  Future<void> getShortageExcessAmountsForCashPayable() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getShortageExcessAmountsForCashPayable',
    );
    try {
      isLoadingAmounts = true;
      notifyListeners();

      shortageAmountItems.clear();
      totalShortageAmount = 0.0;
      totalExcessAmount = 0.0;

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(Duration(hours: 23, minutes: 59, seconds: 59));

      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> routeIdList = prefs.getStringList('routeId') ?? [];
      String? staffId = prefs.getString('staffId');
      String routeId = routeIdList.first;
      final db = FirebaseFirestore.instance;

      QuerySnapshot querySnapshot = await db
          .collection("SHORTAGE_OR_EXCESS")
          .where("ADDED_BY_TYPE", isEqualTo: "Driver")
          .where("ADDED_BY", isEqualTo: staffId)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("ROUTE_ID", arrayContains: routeId)
          .get();
      session.trackRead('SHORTAGE_OR_EXCESS', 'query', querySnapshot.docs.length);

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String type = data['TYPE'] ?? "EXCESS";
        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];

        for (var product in otherProducts) {
          ShortageExcessAmountModel item = ShortageExcessAmountModel.fromMap(product, type);
          shortageAmountItems.add(item);

          if (type == "Shortage") {
            totalShortageAmount += item.totalAmount;
          } else if (type == "Excess") {
            totalExcessAmount += item.totalAmount;
          }
        }
      }

      adjustedPayableAmount = totalSalesByCashAmount + totalShortageAmount;
    print("Adjusted payable amount: $adjustedPayableAmount");
      isLoadingAmounts = false;
      notifyListeners();
    } catch (error) {
      print("Error fetching shortage/excess amounts: $error");
      isLoadingAmounts = false;
      notifyListeners();
    }finally {
      session.end();
    }
  }



  String amountFormat(double totalCollection) {
    return NumberFormat('#,##,###.##').format(totalCollection);
  }
  loadSalesReport(bool value){
    isLoadSalesReport=value;
    notifyListeners();
  }
  List<SalesReportModelForSe>salesReportListForSalesman=[];
  List<SalesReportModelForSe>filterSalesReportListForSalesman=[];
  bool isLoadSalesReport=false;
  fetchSalesReportForSalesman(String userId, DateTime startDate, DateTime endDate) {
    loadSalesReport(true);

    if (!isLoadSalesReport) {
      return;
    }

    filterSalesReportListForSalesman.clear();
    salesReportListForSalesman.clear();
    String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
    String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
    db.collection("BILLS")
        .where("ADDED_BY_ID", isEqualTo: userId)
        .where("STATUS", isEqualTo: 'COMPLETED')
        .orderBy("ADDED_BY_DATE", descending: true)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
        .get()
        .then((value) {
      loadSalesReport(false);

      if (value.docs.isNotEmpty) {
        filterSalesReportListForSalesman.clear();
        salesReportListForSalesman.clear();
        for (var element in value.docs) {
          Map<String, dynamic> map = element.data();
          salesReportListForSalesman.add(SalesReportModelForSe.fromMap(map));
        }

        filterSalesReportListForSalesman = [...salesReportListForSalesman];
        notifyListeners();
      }
    }).catchError((error) {
      loadSalesReport(false);
      print("Error fetching sales report: $error");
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
    filterSalesReportListForSalesman.where((e)=>e.agreementType!="CANCEL").toList()[index].isExpandedList=!filterSalesReportListForSalesman.where((e)=>e.agreementType!="CANCEL").toList()[index].isExpandedList;
    notifyListeners();
  }

  bool isLoadCreditSalesReport=false;
  loadCreditSalesReport(bool value){
    isLoadCreditSalesReport=value;
    notifyListeners();
  }

  List<SalesReportModelForSe>salesCreditReportListForSalesman=[];
  List<SalesReportModelForSe>filterSalesCreditReportListForSalesman=[];

  salesReportListExpandSalesman(int index,List<SalesReportModelForSe>items){
    items[index].isExpandedList=!items[index].isExpandedList;
    notifyListeners();
  }

  Future<void> fetchCreditReportForSalesman(String userId, DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditReportForSalesman',
    );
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
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .orderBy("ADDED_BY_DATE", descending: true)  // Ensure index exists
          .get();
      session.trackRead('BILLS', 'query', value.docs.length);

      if (value.docs.isNotEmpty) {
        salesCreditReportListForSalesman.clear();
        filterSalesCreditReportListForSalesman.clear();
        for (var element in value.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;
          salesCreditReportListForSalesman.add(SalesReportModelForSe.fromMap(map));
        }
        filterSalesCreditReportListForSalesman = List.from(salesCreditReportListForSalesman);
      }
    } catch (e) {
      print("Error fetching credit report: $e");
    } finally {
      loadCreditSalesReport(false);
      notifyListeners();
      session.end();
    }
  }

  int fiveGallonBottleCount = 0;
  int focBottlesCount = 0;
  int mfocBottlesCount = 0;
  List<ProductDetail> productReportPetBottles = [];
  List<ProductDetail> productReportAccessories = [];
  List<ProductDetail> productReportOthers = [];
  bool productReportIsLoading = false;
  String? errorMessage;

  Future<void> fetchProductCounts({
    required String userId,
    required String routeId,
    required DateTime startDate,
    required DateTime endDate,
  })
  async {
    try {
      print(" ");
      print(routeId);
      print("routeId1111111111111");
      print(userId);
      print("userId111");
      productReportIsLoading = true;
      productReportPetBottles.clear();
      productReportAccessories.clear();
      productReportOthers.clear();
      fiveGallonBottleCount = 0;
      focBottlesCount = 0;
      mfocBottlesCount = 0;
      totalCouponBookSaleCountDetails = 0;
      totalCouponBookSaleDetails = 0;
      couponSalesQuantityMap={};
      notifyListeners();
      print(routeId);
      print("routeId");
      String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
      String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";

      final fiveGallonQuery = await db.collection("STOCKS").doc(routeId).collection("STOCK_TRANSFER")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get();
      fiveGallonBottleCount = fiveGallonQuery.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      print("Five gallon count: $fiveGallonBottleCount");
      notifyListeners();
print(1111111111111);
      final focBottlesQuery = await db.collection("STOCKS").doc(routeId).collection("STOCK_TRANSFER")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('FOC_BOTTLES'))
          .get();
      print(22222222222);

      final mfocBottlesQuery = await db.collection("STOCKS").doc(routeId).collection("STOCK_TRANSFER")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('M_FOC_BOTTLES'))
          .get();
      print(3333333333333);

      print(3333333333333);

      focBottlesCount = focBottlesQuery.getSum('FOC_BOTTLES')?.toInt() ?? 0;
      mfocBottlesCount = mfocBottlesQuery.getSum('M_FOC_BOTTLES')?.toInt() ?? 0;
      print("FOC bottles count: $focBottlesCount");
      print("C $mfocBottlesCount");

      notifyListeners();



      QuerySnapshot productCategories = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", whereIn: ['Pet Bottles','Accessories','Others'])
          .get();
      // DEBUG: check duplicates
      final ids = productCategories.docs.map((d) => d['PRODUCT_ID']).toList();
      final dupes = ids.where((id) => ids.where((x) => x == id).length > 1).toSet();
      print("🚨 Duplicate PRODUCT_IDs in catalog: $dupes");
      print("📦 Products fetched: ${productCategories.docs.length}");
      Map<String, List<Map<String, dynamic>>> productsByCategory = {
        'Pet Bottles': [],
        'Accessories': [],
        'Others': []
      };

      // Initialize maps with all products set to count 0
      Map<String, ProductDetail> petBottlesMap = {};
      Map<String, ProductDetail> accessoriesMap = {};
      Map<String, ProductDetail> othersMap = {};

      // Populate products with initial count of 0
      for (var doc in productCategories.docs) {
        print("  - ${doc['PRODUCT_NAME']} (${doc['PRODUCT_ID']})");
        String categoryName = doc['PRODUCT_CATEGORY_NAME'];
        var productDetail = ProductDetail(
          productName: doc['PRODUCT_NAME'],
          productId: doc['PRODUCT_ID'],
          imageUrl: doc['PRODUCT_IMAGE'] ?? '',
          count: 0, productTotal: 0,
        );

        if (categoryName == 'Pet Bottles') {
          petBottlesMap[doc['PRODUCT_ID']] = productDetail;
        }
        else if (categoryName == 'Accessories') {
          accessoriesMap[doc['PRODUCT_ID']] = productDetail;
        }
        else if (categoryName == 'Others') {
          othersMap[doc['PRODUCT_ID']] = productDetail;
        }

        productsByCategory[categoryName]?.add({
          'productName': doc['PRODUCT_NAME'],
          'productId': doc['PRODUCT_ID'],
          'imageUrl': doc['PRODUCT_IMAGE'] ?? '',
        });
      }

      // Fetch bills
      QuerySnapshot billSnapshot = await db.collection("STOCKS").doc(routeId).collection("STOCK_TRANSFER")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      // Process bills if they exist
      if (billSnapshot.docs.isNotEmpty) {
        for (var billDoc in billSnapshot.docs) {
          Map<String, dynamic> billData = billDoc.data() as Map<String, dynamic>;
          if (billData.containsKey("PRODUCTS")) {
            Map<String, dynamic> productsData = billData["PRODUCTS"];
            Map<String, dynamic>? couponData = billData["COUPON_DATA"];
            for (var product in productsByCategory['Pet Bottles']??[]) {
              final productName = product['productName'];
              final productId = product['productId'];
              final imageUrl = product['imageUrl'];

              int totalProductCount = 0;
              double totalProductAmount = 0.0;

              for (var entry in productsData.entries) {
                print("🔍 Processing: ${entry.key}");
                print("eentered tooooooooooooooooooo petbottles");
                final productInfo = entry.value;
                print("   PRODUCT_ID from bill: ${productInfo['PRODUCT_ID']}");
                print("   Looking for productId: $productId");
                if (productInfo['PRODUCT_ID'] == productId) {
                  print("   ✅ MATCH FOUND!");
                  final int productCount = (productInfo['QUANTITY'] ?? 0).toInt();
                  final int focCount = (productInfo['FOC'] ?? 0).toInt();
                  final int totalCount = productCount + focCount;
                  print("   Quantity: $productCount");
                  final String productSaleType = productInfo['PLAN'] ?? '';
                  final double unitPrice = (productInfo['PRICE'] ?? 0).toDouble();

                  totalProductCount += totalCount;
                  totalProductAmount += productCount * unitPrice;
                }
              }

              if (totalProductCount > 0) {
                final existing = petBottlesMap[productId]!;
                petBottlesMap[productId] = existing.copyWith(
                  productId: productId,
                  productName: productName,
                  imageUrl: imageUrl,
                  count: existing.count + totalProductCount,
                  productTotal: existing.productTotal + totalProductAmount,
                );
              }
            }

            for (var product in productsByCategory['Accessories']??[]) {
              final productName = product['productName'];
              final productId = product['productId'];
              final imageUrl = product['imageUrl'];

              int totalProductCount = 0;
              double totalProductAmount = 0.0;

              for (var entry in productsData.entries) {
                final productInfo = entry.value;

                if (productInfo['PRODUCT_ID'] == productId) {
                  final int productCount = (productInfo['QUANTITY'] ?? 0).toInt();
                  final String productSaleType = productInfo['PLAN'] ?? '';
                  final String agreementType = productInfo['AGREEMENT_TYPE'] ?? '';
                  final double unitPrice = (productInfo['PRICE'] ?? 0).toDouble();
                  if(agreementType=="NEW"||agreementType=="EXTRA"||agreementType=="NIL"){
                  // if(agreementType=="NEW"||agreementType=="EXTRA"){
                    totalProductCount += productCount;
                  }
                  if (productSaleType == "Sale") {
                    totalProductAmount += productCount * unitPrice;
                  }
                }
              }


              if (totalProductCount > 0) {
                final existing = accessoriesMap[productId]!;
                accessoriesMap[productId] = existing.copyWith(
                  productId: productId,
                  productName: productName,
                  imageUrl: imageUrl,
                  count: existing.count + totalProductCount,
                  productTotal: existing.productTotal + totalProductAmount,
                );
              }
            }



            for (var product in productsByCategory['Others']??[]) {
              final productName = product['productName'];
              final productId = product['productId'];
              final imageUrl = product['imageUrl'];

              int totalProductCount = 0;
              double totalProductAmount = 0.0;

              for (var entry in productsData.entries) {
                final productInfo = entry.value;

                if (productInfo['PRODUCT_ID'] == productId) {
                  final int productCount = (productInfo['QUANTITY'] ?? 0).toInt();
                  final int focCount = (productInfo['FOC'] ?? 0).toInt();
                  final int totalCount = productCount + focCount;
                  final String productSaleType = productInfo['PLAN'] ?? '';
                  final double unitPrice = (productInfo['PRICE'] ?? 0).toDouble();

                  totalProductCount += totalCount;
                  if (productSaleType == "Sale") {
                    totalProductAmount += productCount * unitPrice;
                  }
                }
              }

              if (totalProductCount > 0) {
                final existing = othersMap[productId]!;
                othersMap[productId] = existing.copyWith(
                  productId: productId,
                  productName: productName,
                  imageUrl: imageUrl,
                  count: existing.count + totalProductCount,
                  productTotal: existing.productTotal + totalProductAmount,
                );
              }
            }
          }
          totalCouponBookSaleCountDetails++;
          totalCouponBookSaleDetails += (billData["COUPON_AMOUNT"] ?? 0);
          if (billData.containsKey("COUPON_DATA")) {
            Map<String, dynamic> couponData = billData["COUPON_DATA"];

            couponData.forEach((key, value) {
              if (value is Map) {
                String couponId = value["COUPON_ID"] ?? "";
                int quantity = value["QUANTITY"] ?? 0;

                if (couponId.isNotEmpty) {
                  couponSalesQuantityMap[couponId] =
                      (couponSalesQuantityMap[couponId] ?? 0) + quantity;
                }
              }
            });
          }
        }
      }

      // Add all products to the result lists, even those with zero counts
      productReportPetBottles.addAll(petBottlesMap.values);
      productReportAccessories.addAll(accessoriesMap.values);
      productReportOthers.addAll(othersMap.values);

      productReportIsLoading = false;
      errorMessage = null;
      notifyListeners();
    } catch (e, s) {
      productReportIsLoading = false;
      debugPrint("🔥 Firestore error: $e");
      debugPrintStack(stackTrace: s);
      notifyListeners();
    }
  }

  /// for salesManger product wise report
  Future<void> fetchProductCountsForSalesManager({
    required String regionId,
    required DateTime startDate,
    required DateTime endDate,
  })
  async {
    try {
      productReportIsLoading = true;
      productReportPetBottles.clear();
      productReportAccessories.clear();
      productReportOthers.clear();
      fiveGallonBottleCount = 0;
      totalCouponBookSaleCountDetails = 0;
      totalCouponBookSaleDetails = 0;
      couponSalesQuantityMap={};
      notifyListeners();


      final fiveGallonQuery = await db.collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get();
      fiveGallonBottleCount = fiveGallonQuery.getSum('FILLED_FIVE_GALLON_BOTTLE')?.toInt() ?? 0;
      print("Five gallon count: $fiveGallonBottleCount");
      notifyListeners();


      QuerySnapshot productCategories = await db
          .collection("PRODUCTS")
          .where("PRODUCT_CATEGORY_NAME", whereIn: ['Pet Bottles','Accessories','Others'])
          .get();

      Map<String, List<Map<String, dynamic>>> productsByCategory = {
        'Pet Bottles': [],
        'Accessories': [],
        'Others': []
      };

      // Initialize maps with all products set to count 0
      Map<String, ProductDetail> petBottlesMap = {};
      Map<String, ProductDetail> accessoriesMap = {};
      Map<String, ProductDetail> othersMap = {};

      // Populate products with initial count of 0
      for (var doc in productCategories.docs) {

        String categoryName = doc['PRODUCT_CATEGORY_NAME'];
        var productDetail = ProductDetail(
          productName: doc['PRODUCT_NAME'],
          productId: doc['PRODUCT_ID'],
          imageUrl: doc['PRODUCT_IMAGE'] ?? '',
          count: 0, productTotal: 0,
        );

        if (categoryName == 'Pet Bottles') {
          petBottlesMap[doc['PRODUCT_ID']] = productDetail;
        }
        else if (categoryName == 'Accessories') {
          accessoriesMap[doc['PRODUCT_ID']] = productDetail;
        }
        else if (categoryName == 'Others') {
          othersMap[doc['PRODUCT_ID']] = productDetail;
        }

        productsByCategory[categoryName]?.add({
          'productName': doc['PRODUCT_NAME'],
          'productId': doc['PRODUCT_ID'],
          'imageUrl': doc['PRODUCT_IMAGE'] ?? '',
        });
      }

      final billSnapshot = await db.collection("BILLS")
          .where("REGION_ID", isEqualTo: regionId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDate)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDate)
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      // Process bills if they exist
      if (billSnapshot.docs.isNotEmpty) {
        for (var billDoc in billSnapshot.docs) {
          Map<String, dynamic> billData = billDoc.data() as Map<String, dynamic>;
          if (billData.containsKey("PRODUCTS")) {
            Map<String, dynamic> productsData = billData["PRODUCTS"];
            Map<String, dynamic>? couponData = billData["COUPON_DATA"];
            for (var product in productsByCategory['Pet Bottles']??[]) {
              final productName = product['productName'];
              final productId = product['productId'];
              final imageUrl = product['imageUrl'];

              int totalProductCount = 0;
              double totalProductAmount = 0.0;

              for (var entry in productsData.entries) {
                print("eentered tooooooooooooooooooo petbottles");
                final productInfo = entry.value;

                if (productInfo['PRODUCT_ID'] == productId) {
                  final int productCount = (productInfo['QUANTITY'] ?? 0).toInt();
                  final String productSaleType = productInfo['PLAN'] ?? '';
                  final double unitPrice = (productInfo['PRICE'] ?? 0).toDouble();

                  totalProductCount += productCount;
                  totalProductAmount += productCount * unitPrice;
                }
              }

              if (totalProductCount > 0) {
                final existing = petBottlesMap[productId]!;
                petBottlesMap[productId] = existing.copyWith(
                  productId: productId,
                  productName: productName,
                  imageUrl: imageUrl,
                  count: existing.count + totalProductCount,
                  productTotal: existing.productTotal + totalProductAmount,
                );
              }
            }


            // Update Accessories counts
            // for (var product in productsByCategory['Accessories']!) {
            //   final productName = product['productName'];
            //   final productId = product['productId'];
            //   final imageUrl = product['imageUrl'];
            //
            //   for (var entry in productsData.entries) {
            //     final productInfo = entry.value;
            //
            //
            //     if (productInfo['PRODUCT_ID'] == productId) {
            //       final int productCount = (productInfo['QUANTITY'] ?? 0).toInt();
            //       final String productSaleType = productInfo['PLAN'] ?? '';
            //       final double unitPrice = (productInfo['PRICE'] ?? 0).toDouble();
            //
            //       if (productCount > 0) {
            //         final existing = accessoriesMap[productId]!;
            //         final double additionalTotal = productSaleType == "Sale"
            //             ? productCount * unitPrice
            //             : 0.0;
            //
            //         accessoriesMap[productId] = existing.copyWith(
            //           productId: productId,
            //           productName: productName,
            //           imageUrl: imageUrl,
            //           count:existing.count + productCount,
            //           productTotal: existing.productTotal + additionalTotal,
            //         );
            //       }
            //     }
            //   }
            // }


            for (var product in productsByCategory['Accessories']??[]) {
              final productName = product['productName'];
              final productId = product['productId'];
              final imageUrl = product['imageUrl'];

              int totalProductCount = 0;
              double totalProductAmount = 0.0;

              for (var entry in productsData.entries) {
                final productInfo = entry.value;

                if (productInfo['PRODUCT_ID'] == productId) {
                  final int productCount = (productInfo['QUANTITY'] ?? 0).toInt();
                  final String productSaleType = productInfo['PLAN'] ?? '';
                  final String agreementType = productInfo['AGREEMENT_TYPE'] ?? '';
                  final double unitPrice = (productInfo['PRICE'] ?? 0).toDouble();
                  if(agreementType=="NEW"||agreementType=="EXTRA"||agreementType=="NIL"){
                    // if(agreementType=="NEW"||agreementType=="EXTRA"){
                    totalProductCount += productCount;
                  }
                  if (productSaleType == "Sale") {
                    totalProductAmount += productCount * unitPrice;
                  }
                }
              }



              if (totalProductCount > 0) {
                final existing = accessoriesMap[productId]!;
                accessoriesMap[productId] = existing.copyWith(
                  productId: productId,
                  productName: productName,
                  imageUrl: imageUrl,
                  count: existing.count + totalProductCount,
                  productTotal: existing.productTotal + totalProductAmount,
                );
              }
            }



            for (var product in productsByCategory['Others']??[]) {
              final productName = product['productName'];
              final productId = product['productId'];
              final imageUrl = product['imageUrl'];

              int totalProductCount = 0;
              double totalProductAmount = 0.0;

              for (var entry in productsData.entries) {
                final productInfo = entry.value;

                if (productInfo['PRODUCT_ID'] == productId) {
                  final int productCount = (productInfo['QUANTITY'] ?? 0).toInt();
                  final String productSaleType = productInfo['PLAN'] ?? '';
                  final double unitPrice = (productInfo['PRICE'] ?? 0).toDouble();

                  totalProductCount += productCount;
                  if (productSaleType == "Sale") {
                    totalProductAmount += productCount * unitPrice;
                  }
                }
              }

              if (totalProductCount > 0) {
                final existing = othersMap[productId]!;
                othersMap[productId] = existing.copyWith(
                  productId: productId,
                  productName: productName,
                  imageUrl: imageUrl,
                  count: existing.count + totalProductCount,
                  productTotal: existing.productTotal + totalProductAmount,
                );
              }
            }
          }
          totalCouponBookSaleCountDetails++;
          totalCouponBookSaleDetails += (billData["COUPON_AMOUNT"] ?? 0);
          if (billData.containsKey("COUPON_DATA")) {
            Map<String, dynamic> couponData = billData["COUPON_DATA"];

            couponData.forEach((key, value) {
              if (value is Map) {
                String couponId = value["COUPON_ID"] ?? "";
                int quantity = value["QUANTITY"] ?? 0;

                if (couponId.isNotEmpty) {
                  couponSalesQuantityMap[couponId] =
                      (couponSalesQuantityMap[couponId] ?? 0) + quantity;
                }
              }
            });
          }
        }
      }

      // Add all products to the result lists, even those with zero counts
      productReportPetBottles.addAll(petBottlesMap.values);
      productReportAccessories.addAll(accessoriesMap.values);
      productReportOthers.addAll(othersMap.values);

      productReportIsLoading = false;
      errorMessage = null;
      notifyListeners();
    } catch (e) {
      productReportIsLoading = false;
      notifyListeners();
    }
  }

  paymentByCashListExpand(int index){
    filterSalesByCashList[index].isExpandedList=!filterSalesByCashList[index].isExpandedList;
    notifyListeners();
  }
  paymentByCashListCollapse(){
    for(var element in filterSalesByCashList){
      element.isExpandedList=false;
    }    notifyListeners();
  }

  TextEditingController salesByCashDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  setSalesByCashDefault(DateTime date){
    salesByCashDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  setDepositReturnDateDefault(DateTime date){
    reportDateController.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  double totalCashPayments=0;
  int totalCashPaymentsCount=0;

  List<SalesReportModelForSe>filterSalesByCashList=[];
  List<SalesReportModelForSe>salesByCashList=[];
  bool isLoadingCashPayments=false;
  notifyCashPaymentsLoader(bool value){
    isLoadingCashPayments=value;
    notifyListeners();
  }
  Future<void> fetchSalesByCashForSalesman(
      String userId,
      DateTime startDate,
      DateTime endDate
      )
  async {
    try {
      // Start loading state
      print("useris...........$userId");
      notifyCashPaymentsLoader(true);
      // Clear lists at beginning of function
      filterSalesByCashList.clear();
      aggregatedProductsList.clear();
      salesByCashList.clear();
      totalCashPayments = 0;
      totalCashPaymentsCount = 0;
      String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
      String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";

      // Get total card payment amount
      final salesAmount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('CASH'))
          .get();

      totalCashPayments = salesAmount.getSum('CASH') ?? 0;

      // Get total card payment count
      final salesCount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("CASH", isGreaterThan: 0)
          .count()
          .get();

      totalCashPaymentsCount = salesCount.count ?? 0;
      notifyListeners();

      // Get detailed card payment data
      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("CASH", isGreaterThan: 0)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {

          Map<String, dynamic> map = element.data();
          salesByCashList.add(SalesReportModelForSe.fromMap(map));
        }

        filterSalesByCashList = List.from(salesByCashList);

        aggregateProductsFromSalesByCash();
      }
    } catch (e) {
      print("Error fetching cash sales: $e");
    } finally {
      notifyCashPaymentsLoader(false);
      notifyListeners();
    }
  }

  TextEditingController salesByFocDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  setSalesByFocDefault(DateTime date){
    salesByFocDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  List<SalesReportModelForSe> filterSalesByFocList = [];
  List<SalesReportModelForSe> salesByFocList = [];
  bool isLoadingFocPayments = false;
  notifyFocPaymentsLoader(bool value){
    isLoadingFocPayments = value;
    notifyListeners();
  }

  Future<void> fetchSalesByFocForSalesman(
      String userId,
      DateTime startDate,
      DateTime endDate
      )
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesByFocForSalesman',
    );
    try {
      notifyFocPaymentsLoader(true);
      filterSalesByFocList.clear();
      salesByFocList.clear();
      totalFocBottlesCount = 0;
      totalMFocBottlesCount = 0;
      totalPetBottleFocCount = 0;

      String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
      String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";

      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();
      session.trackRead('BILLS', 'query', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data();
          final focBottles = (map["FOC_BOTTLES"] is num) 
              ? (map["FOC_BOTTLES"] as num).toInt() 
              : (int.tryParse(map["FOC_BOTTLES"]?.toString() ?? '') ?? 0);
          final mfocBottles = (map["M_FOC_BOTTLES"] is num) 
              ? (map["M_FOC_BOTTLES"] as num).toInt() 
              : (int.tryParse(map["M_FOC_BOTTLES"]?.toString() ?? '') ?? 0);
          final petFoc = (map["PET_BOTTLE_FOC_COUNT"] is num) 
              ? (map["PET_BOTTLE_FOC_COUNT"] as num).toInt() 
              : (int.tryParse(map["PET_BOTTLE_FOC_COUNT"]?.toString() ?? '') ?? 0);

          totalFocBottlesCount += focBottles;
          totalMFocBottlesCount += mfocBottles;
          totalPetBottleFocCount += petFoc;

          if (focBottles > 0 || mfocBottles > 0 || petFoc > 0) {
            salesByFocList.add(SalesReportModelForSe.fromMap(map));
          }
        }
        filterSalesByFocList = List.from(salesByFocList);
      }
    } catch (e) {
      print("Error fetching FOC sales: $e");
    } finally {
      notifyFocPaymentsLoader(false);
      notifyListeners();
      session.end();
    }
  }

  void searchByFocReport(String text) {
    if (text.isEmpty) {
      filterSalesByFocList = List.from(salesByFocList);
    } else {
      filterSalesByFocList = salesByFocList.where((element) =>
          element.customerName.toLowerCase().contains(text.toLowerCase()) ||
          element.phone.toLowerCase().contains(text.toLowerCase())
      ).toList();
    }
    notifyListeners();
  }

  paymentByFocListExpand(int index){
    filterSalesByFocList[index].isExpandedList=!filterSalesByFocList[index].isExpandedList;
    notifyListeners();
  }
  paymentByFocListCollapse(){
    for(var element in filterSalesByFocList){
      element.isExpandedList=false;
    }
    notifyListeners();
  }

  Future<void> fetchPetBottleSalesForSalesman(
      String userId, DateTime startDate, DateTime endDate) async {
        final session = FirestoreLogger.I.startSession(
          functionName: 'fetchPetBottleSalesForSalesman',
        );
    try {
      print(userId);
      print("userIduserId");
      isLoadingPetBottleSales = true;
      notifyListeners();

      filterPetBottleSalesList.clear();
      petBottleSalesList.clear();
      aggregatedPetBottleProductsList.clear();
      totalPetBottleAmount = 0;
      totalPetBottleCount = 0;

      String startDateStr =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDateStr =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      final salesAmount = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('PETBOTTLE_TOTAL_AMOUNT'))
          .get();
          session.trackRead('BILLS', 'query', 1);

      totalPetBottleAmount =
          (salesAmount.getSum('PETBOTTLE_TOTAL_AMOUNT') ?? 0).toDouble();

      final salesCount = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("PETBOTTLE_TOTAL_AMOUNT", isGreaterThan: 0)
          .count()
          .get();
          session.trackRead('BILLS', 'query', 1);

      totalPetBottleCount = salesCount.count ?? 0;

      final snapshot = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("PETBOTTLE_TOTAL_AMOUNT", isGreaterThan: 0)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();
          session.trackRead('BILLS', 'query', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data();
          petBottleSalesList.add(SalesReportModelForSe.fromMap(map));
        }
        filterPetBottleSalesList = List.from(petBottleSalesList);
        aggregateProductsFromPetBottleSales();
      }
    } catch (e) {
      print("Error fetching pet bottle sales report: $e");
    } finally {
      isLoadingPetBottleSales = false;
      notifyListeners();
      session.end();
    }
  }

  void searchPetBottleReport(String query) {
    filterPetBottleSalesList = petBottleSalesList
        .where((element) =>
            element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
            element.customerType.toLowerCase().contains(query.toLowerCase()) ||
            element.customerName.toLowerCase().contains(query.toLowerCase()) ||
            element.phone.toString().contains(query.toString()) ||
            element.roomNumber.toString().contains(query) ||
            element.floorNumber.toString().contains(query))
        .toList();
    notifyListeners();
  }

  paymentByPetBottleListExpand(int index) {
    filterPetBottleSalesList[index].isExpandedList =
        !filterPetBottleSalesList[index].isExpandedList;
    notifyListeners();
  }

  paymentByPetBottleListCollapse() {
    for (var element in filterPetBottleSalesList) {
      element.isExpandedList = false;
    }
    notifyListeners();
  }

  void aggregateProductsFromPetBottleSales() {
    aggregatedPetBottleProductsList.clear();
    Map<String, Map<String, dynamic>> productMap = {};

    for (var sale in petBottleSalesList) {
      // ---- REGULAR PRODUCTS ----
      for (var product in sale.productsList) {
        final name = product['productName'] ?? '';
        final category = product['category'] ?? '';

        // Only include Pet Bottles or Accessories that are part of the pet bottle total
        if (category == 'Pet Bottles' || category == 'Accessories') {
          if (!productMap.containsKey(name)) {
            productMap[name] = {
              'name': name,
              'count': 0.0,
              'totalAmount': 0.0,
              'category': category,
              'details': [],
            };
          }

          final double qty = (product['qty'] ?? 0).toDouble();
          final double unitPrice = (product['price'] ?? 0).toDouble();
          var vatTotal = product['productVatTotal'];
          double amount = 0;
          if (vatTotal != null && vatTotal != "" && vatTotal != 0) {
            amount = (vatTotal is String)
                ? (double.tryParse(vatTotal) ?? 0)
                : (vatTotal is num ? vatTotal.toDouble() : 0);
          } else {
            amount = qty * unitPrice;
          }

          productMap[name]!['count'] += qty;
          productMap[name]!['totalAmount'] += amount;
          productMap[name]!['details'].add({
            'quantity': qty,
            'unitPrice': unitPrice,
            'amount': amount,
          });
        }
      }

      // ---- COUPON DATA ----
      if (sale.couponData.isNotEmpty) {
        sale.couponData.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            final name = value['NAME'] ?? '';
            final category = value['CATEGORY'] ?? '';

            if (category == 'Pet Bottles' || category == 'Accessories') {
              if (!productMap.containsKey(name)) {
                productMap[name] = {
                  'name': name,
                  'count': 0.0,
                  'totalAmount': 0.0,
                  'category': category,
                  'details': [],
                };
              }

              final double qty = (value['QUANTITY'] ?? 0).toDouble();
              final double unitPrice = (value['PRICE'] ?? 0).toDouble();
              final double couponVat = (value['COUPON_VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
              final double amount = couponVat > 0 ? couponVat : qty * unitPrice;

              productMap[name]!['count'] += qty;
              productMap[name]!['totalAmount'] += amount;
              productMap[name]!['details'].add({
                'quantity': qty,
                'unitPrice': unitPrice,
                'amount': amount,
              });
            }
          }
        });
      }
    }

    // Aggregate details by unit price
    productMap.forEach((key, item) {
      List details = item['details'] ?? [];
      item['details'] = aggregateDetailsByUnitPrice(details);
    });

    aggregatedPetBottleProductsList = productMap.values.toList();

    // Sort: Pet Bottles first, then Accessories
    aggregatedPetBottleProductsList.sort((a, b) {
      if (a['category'] == 'Pet Bottles' && b['category'] != 'Pet Bottles') {
        return -1;
      }
      if (a['category'] != 'Pet Bottles' && b['category'] == 'Pet Bottles') {
        return 1;
      }
      return (a['name'] ?? '').compareTo(b['name'] ?? '');
    });

    // Add Total row
    if (aggregatedPetBottleProductsList.isNotEmpty) {
      double grandTotalAmount = aggregatedPetBottleProductsList.fold(
          0.0, (sum, item) => sum + (item['totalAmount'] ?? 0.0));
      double grandTotalCount = aggregatedPetBottleProductsList.fold(
          0.0, (sum, item) => sum + (item['count'] ?? 0.0));

      aggregatedPetBottleProductsList.add({
        'name': 'Total',
        'count': grandTotalCount,
        'totalAmount': grandTotalAmount,
        'category': 'Total',
        'details': [],
      });
    }

    notifyListeners();
  }

  final Set<int> expandedReportsItems = {};

  void toggleExpandedReports(int index) {
    if (expandedReportsItems.contains(index)) {
      expandedReportsItems.remove(index);
    } else {
      expandedReportsItems.add(index);
    }
    notifyListeners();
  }

  bool isExpandedReports(int index) {
    return expandedReportsItems.contains(index);
  }

  void clearExpandedReports(){
    expandedReportsItems.clear();
    notifyListeners();
  }

  List<Map<String, dynamic>> aggregatedProductsList = [];


  void aggregateProductsFromSalesByCash() {
    aggregatedProductsList.clear();
    notifyListeners();

    final Map<String, Map<String, dynamic>> productMap = {};

    for (var sale in filterSalesByCashList) {
      for (var product in sale.productsList) {
        final String name = product['productName'] ?? '';
        if (name.isEmpty) continue;

        final double qty = (product['qty'] ?? 0).toDouble();
        final double price = (product['price'] ?? 0).toDouble();
        final String category = product['category'] ?? '';
        final String agreement = product['agreementType'] ?? '';
        final String plan = product['plan'] ?? '';
        final double productVatTotal = (product['productVatTotal'] ?? 0) is double
            ? product['productVatTotal'] ?? 0.0
            : (product['productVatTotal'] ?? 0).toDouble();
        final double fiveGallonVatTotal = (product['totalVatAmount'] ?? 0) is double
            ? product['totalVatAmount'] ?? 0.0
            : (product['totalVatAmount'] ?? 0).toDouble();

        // Skip facility accessories
        if (category == "Accessories" && plan == "Facility") continue;
        // For non-water products, apply agreement filter
        if (name != "Water" &&
            !(agreement == "NEW" || agreement == "EXTRA" || agreement == "NIL" || agreement == '')) continue;

        double lineAmount = (category.toLowerCase() == "facility" || plan.toLowerCase() == "facility")
            ? 0
            : (name == "Water" ? qty * price : productVatTotal);

        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': category,
            'details': [],
          };
        }
        // final double redeemedCount = name == "Water"
        //     ? sale.couponDetails.fold(0.0, (sum, c) => sum + (c['redeemedCount'] ?? 0).toDouble())
        //     : 0.0;
        //
        // final double actualQty = qty - redeemedCount;
        // final double actualAmount = actualQty * price;

         double actualAmount =  name == "Water" ? fiveGallonVatTotal : productVatTotal > 0 ? productVatTotal :(qty * price);

        productMap[name]!['count'] += qty;
        productMap[name]!['totalAmount'] += actualAmount;
        productMap[name]!['details'].add({
          'quantity': qty,
          'unitPrice': price,
          'amount': actualAmount,
        });
        // productMap[name]!['count'] += qty;
        // productMap[name]!['totalAmount'] += lineAmount;
        // productMap[name]!['details'].add({
        //   'quantity': qty,
        //   'unitPrice': price,
        //   'amount': lineAmount,
        // });
      }

      // ---- COUPON DATA ----
      if (sale.couponData.isNotEmpty) {
        sale.couponData.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            final String name = value['NAME'] ?? '';
            if (name.isEmpty) return;

            final double qty = (value['QUANTITY'] ?? 0).toDouble();
            final double price = (value['PRICE'] ?? 0).toDouble();
            final double couponVat = (value['COUPON_VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
            final double amount = couponVat > 0 ? couponVat : qty * price;

            if (!productMap.containsKey(name)) {
              productMap[name] = {
                'name': name,
                'count': 0.0,
                'totalAmount': 0.0,
                'category': 'Coupon',
                'details': [],
              };
            }

            productMap[name]!['count'] += qty;
            productMap[name]!['totalAmount'] += amount;
            productMap[name]!['details'].add({
              'quantity': qty,
              'unitPrice': price,
              'amount': amount,
            });
          }
        });
      }

      // ---- FOC BOTTLES ----
      if (sale.focBottles > 0) {
        const name = "FOC Bottles";
        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': 'FOC',
            'details': [],
          };
        }
        productMap[name]!['count'] += sale.focBottles.toDouble();
        productMap[name]!['details'].add({
          'quantity': sale.focBottles.toDouble(),
          'unitPrice': 0.0,
          'amount': 0.0,
        });
      }

      // ---- M-FOC BOTTLES ----
      if (sale.mfocBottles > 0) {
        const name = "M-FOC Bottles";
        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': 'M-FOC',
            'details': [],
          };
        }
        productMap[name]!['count'] += sale.mfocBottles.toDouble();
        productMap[name]!['details'].add({
          'quantity': sale.mfocBottles.toDouble(),
          'unitPrice': 0.0,
          'amount': 0.0,
        });
      }

      // ---- FIVE GALLON BOTTLE DEPOSIT ----
      final bottle = sale.fiveGallonBottle;
      if ((sale.agreementType == "NEW" || sale.agreementType == "EXTRA") && bottle.deposit > 0) {
        const name = "Five Gallon Bottle Deposit";
        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': 'Five Gallon Deposit',
            'details': [],
          };
        }
        final double depositAmt = bottle.deposit * bottle.depositPrice;
        productMap[name]!['count'] += bottle.deposit;
        productMap[name]!['totalAmount'] += depositAmt;
        productMap[name]!['details'].add({
          'deposit': bottle.deposit,
          'unitPrice': bottle.depositPrice,
          'amount': depositAmt,
        });
      }
    }

    // Aggregate details by unit price
    productMap.forEach((key, item) {
      List details = item['details'] ?? [];
      if (details.isNotEmpty) {
        item['details'] = aggregateDetailsByUnitPrice(details);
      }
    });

    // Filter out zeros and build list
    aggregatedProductsList = productMap.values
        .where((item) => (item['count'] ?? 0) > 0 || (item['totalAmount'] ?? 0) > 0)
        .toList();

    // Add Total row
    aggregatedProductsList.add({
      'name': 'Total',
      'count': aggregatedProductsList.fold(0.0, (a, b) => a + (b['count'] ?? 0.0)),
      'totalAmount': aggregatedProductsList.fold(0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)),
      'category': 'Total',
      'details': [],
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

  Map<String, Map<String, dynamic>> aggregateProducts(List<SalesReportModelForSe> salesList) {
    Map<String, Map<String, dynamic>> aggregatedProducts = {};

    for (var sale in salesList) {
      for (var product in sale.productsList) {
        String productName = product['productName'] ?? '';

        if (aggregatedProducts.containsKey(productName)) {
          aggregatedProducts[productName]!['qty'] += product['qty'];
        } else {
          aggregatedProducts[productName] = {
            'productName': productName,
            'qty': product['qty'] ?? 0.0,
          };
        }
      }
    }

    return aggregatedProducts;
  }

  Map<String, Map<String, dynamic>> aggregateCouponsForCash(List<SalesReportModelForSe> salesList) {
    Map<String, Map<String, dynamic>> aggregatedCoupons = {};

    for (var sale in salesList) {
      if (sale.couponData.isNotEmpty) {
        sale.couponData.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            String couponName = value['NAME'] ?? '';

            if (aggregatedCoupons.containsKey(couponName)) {
              aggregatedCoupons[couponName]!['qty'] += (value['QUANTITY'] ?? 0).toDouble();
              aggregatedCoupons[couponName]!['totalAmount'] += (value['TOTAL_AMOUNT'] ?? 0).toDouble();
            } else {
              aggregatedCoupons[couponName] = {
                'productName': couponName,
                'qty': (value['QUANTITY'] ?? 0).toDouble(),
                'totalAmount': (value['TOTAL_AMOUNT'] ?? 0).toDouble(),
                'price': (value['PRICE'] ?? 0).toDouble(),
                'type': 'coupon',
              };
            }
          }
        });
      }
    }

    return aggregatedCoupons;
  }

  bool showSalesByCashProductList = false;

  void toggleSalesByCashProductsList() {
    showSalesByCashProductList = !showSalesByCashProductList;
    notifyListeners();
  }


  searchByCashReport(String query){
    filterSalesByCashList = salesByCashList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }


double totalCardPayments=0;
int totalCardPaymentsCount=0;
  List<SalesReportModelForSe>filterSalesByCardList=[];
  List<SalesReportModelForSe>salesByCardList=[];
  bool isLoadingCardPayments=false;
  notifyCardPaymentsLoader(bool value){
    isLoadingCardPayments=value;
    notifyListeners();
  }
  Future<void> fetchSalesByCardForSalesman(
      String userId,
      DateTime startDate,
      DateTime endDate
      ) async {
        final session = FirestoreLogger.I.startSession(
          functionName: 'fetchSalesByCardForSalesman',
        );
    try {
      // Start loading state
      aggregatedProductsList.clear();
      notifyCardPaymentsLoader(true);

      // Clear lists at beginning of function
      filterSalesByCardList.clear();
      salesByCardList.clear();
      totalCardPayments = 0;
      totalCardPaymentsCount = 0;
      // Get total card payment amount
      String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
      String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
      final salesAmount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('CARD'))
          .get();
          session.trackRead('BILLS', 'query', 1);

      totalCardPayments = salesAmount.getSum('CARD') ?? 0;

      // Get total card payment count
      final salesCount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("CARD", isGreaterThan: 0)
          .count()
          .get();
          session.trackRead('BILLS', 'query', 1);

      totalCardPaymentsCount = salesCount.count ?? 0;
      notifyListeners();

      // Get detailed card payment data
      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("CARD", isGreaterThan: 0)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();
          session.trackRead('BILLS', 'query', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;
          salesByCardList.add(SalesReportModelForSe.fromMap(map));
        }

        filterSalesByCardList = List.from(salesByCardList);
        aggregateProductsFromSalesByCard();
      }
    } catch (e) {
      print("Error fetching card sales: $e");
    } finally {
      notifyCardPaymentsLoader(false);
      notifyListeners();
      session.end();
    }
  }

  void aggregateProductsFromSalesByCard() {
    aggregatedProductsList.clear();
    notifyListeners();
    final Map<String, Map<String, dynamic>> productMap = {};

    for (var sale in filterSalesByCardList) {
      // ---- PRODUCTS (including Water) ----
      for (var product in sale.productsList) {
        final String name = product['productName'] ?? '';
        if (name.isEmpty) continue;

        final double qty = (product['qty'] ?? 0).toDouble();
        final double price = (product['price'] ?? 0).toDouble();
        final String category = product['category'] ?? '';
        final String agreement = product['agreementType'] ?? '';
        final String plan = product['plan'] ?? '';
        final double productVatTotal = (product['productVatTotal'] ?? 0) is double
            ? product['productVatTotal'] ?? 0.0
            : (product['productVatTotal'] ?? 0).toDouble();

        final double fiveGallonVatTotal = (product['totalVatAmount'] ?? 0) is double
            ? product['totalVatAmount'] ?? 0.0
            : (product['totalVatAmount'] ?? 0).toDouble();

        // Skip facility accessories
        if (category == "Accessories" && plan == "Facility") continue;
        // For non-water products, apply agreement filter
        if (name != "Water" &&
            !(agreement == "NEW" || agreement == "EXTRA" || agreement == "NIL" || agreement == '')) continue;

        double lineAmount = (category.toLowerCase() == "facility" || plan.toLowerCase() == "facility")
            ? 0
            : (name == "Water" ? fiveGallonVatTotal : productVatTotal);

        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': category,
            'details': [],
          };
        }

        productMap[name]!['count'] += qty;
        productMap[name]!['totalAmount'] += lineAmount;
        productMap[name]!['details'].add({
          'quantity': qty,
          'unitPrice': price,
          'amount': lineAmount,
        });
      }

      // ---- COUPON DATA ----
      if (sale.couponData.isNotEmpty) {
        sale.couponData.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            final String name = value['NAME'] ?? '';
            if (name.isEmpty) return;

            final double qty = (value['QUANTITY'] ?? 0).toDouble();
            final double price = (value['PRICE'] ?? 0).toDouble();
            final double couponVat = (value['COUPON_VAT_AMOUNT_TOTAL'] ?? 0).toDouble();
            final double amount = couponVat > 0 ? couponVat : qty * price;

            if (!productMap.containsKey(name)) {
              productMap[name] = {
                'name': name,
                'count': 0.0,
                'totalAmount': 0.0,
                'category': 'Coupon',
                'details': [],
              };
            }

            productMap[name]!['count'] += qty;
            productMap[name]!['totalAmount'] += amount;
            productMap[name]!['details'].add({
              'quantity': qty,
              'unitPrice': price,
              'amount': amount,
            });
          }
        });
      }

      // ---- FOC BOTTLES ----
      if (sale.focBottles > 0) {
        const name = "FOC Bottles";
        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': 'FOC',
            'details': [],
          };
        }
        productMap[name]!['count'] += sale.focBottles.toDouble();
        productMap[name]!['details'].add({
          'quantity': sale.focBottles.toDouble(),
          'unitPrice': 0.0,
          'amount': 0.0,
        });
      }

      // ---- M-FOC BOTTLES ----
      if (sale.mfocBottles > 0) {
        const name = "M-FOC Bottles";
        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': 'M-FOC',
            'details': [],
          };
        }
        productMap[name]!['count'] += sale.mfocBottles.toDouble();
        productMap[name]!['details'].add({
          'quantity': sale.mfocBottles.toDouble(),
          'unitPrice': 0.0,
          'amount': 0.0,
        });
      }

      // ---- FIVE GALLON BOTTLE DEPOSIT ----
      final bottle = sale.fiveGallonBottle;
      if ((sale.agreementType == "NEW" || sale.agreementType == "EXTRA") && bottle.deposit > 0) {
        const name = "Five Gallon Bottle Deposit";
        if (!productMap.containsKey(name)) {
          productMap[name] = {
            'name': name,
            'count': 0.0,
            'totalAmount': 0.0,
            'category': 'Five Gallon Deposit',
            'details': [],
          };
        }
        final double depositAmt = bottle.deposit * bottle.depositPrice;
        productMap[name]!['count'] += bottle.deposit;
        productMap[name]!['totalAmount'] += depositAmt;
        productMap[name]!['details'].add({
          'deposit': bottle.deposit,
          'unitPrice': bottle.depositPrice,
          'amount': depositAmt,
        });
      }
    }

    // Aggregate details by unit price
    productMap.forEach((key, item) {
      List details = item['details'] ?? [];
      if (details.isNotEmpty) {
        item['details'] = aggregateDetailsByUnitPrice(details);
      }
    });

    // Filter out zeros and build list
    aggregatedProductsList = productMap.values
        .where((item) => (item['count'] ?? 0) > 0 || (item['totalAmount'] ?? 0) > 0)
        .toList();

    // Add Total row
    aggregatedProductsList.add({
      'name': 'Total',
      'count': aggregatedProductsList.fold(0.0, (a, b) => a + (b['count'] ?? 0.0)),
      'totalAmount': aggregatedProductsList.fold(0.0, (a, b) => a + (b['totalAmount'] ?? 0.0)),
      'category': 'Total',
      'details': [],
    });

    notifyListeners();
  }

  searchByCardReport(String query){
    filterSalesByCardList = salesByCardList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }

  double totalPenaltyPayments=0;
  int totalTotalPaymentsCount=0;
  List<SalesReportModelForSe>filterPenaltyReportList=[];
  List<SalesReportModelForSe>penaltyReportList=[];
  bool isLoadingPenaltyPayments=false;
  notifyPenaltyPaymentsLoader(bool value){
    isLoadingPenaltyPayments=value;
    notifyListeners();
  }
  TextEditingController salesPenaltyDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  setSalesPenaltyDateDefault(DateTime date){
    salesPenaltyDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  paymentPenaltyExpand(int index){
    filterPenaltyReportList[index].isExpandedList=!filterPenaltyReportList[index].isExpandedList;
    notifyListeners();
  }
  paymentPenaltyCollapse(){
    for(var item in filterPenaltyReportList){
      item.isExpandedList=false;
    }
    notifyListeners();
  }
  Future<void> fetchPenaltyReportForSalesman(
      String userId,
      DateTime startDate,
      DateTime endDate
      ) async {
        final session = FirestoreLogger.I.startSession(
          functionName: 'fetchPenaltyReportForSalesman',
        );
    try {
      // Start loading state
      notifyPenaltyPaymentsLoader(true);

      // Clear lists at beginning of function
      filterPenaltyReportList.clear();
      penaltyReportList.clear();
      totalPenaltyPayments = 0;
      totalTotalPaymentsCount = 0;
      String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
      String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
      // Get total card payment amount
      final salesAmount = await  db.collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("AGREEMENT_TYPE",isEqualTo:"LOST")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('TOTAL_PRICE'))
          .get();
          session.trackRead('SERVICE_AGREEMENTS', 'query', 1);
      totalPenaltyPayments = salesAmount.getSum('TOTAL_PRICE') ?? 0;

      // Get total card payment count
      final salesCount = await db.collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("AGREEMENT_TYPE",isEqualTo:"LOST")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .count()
          .get();
          session.trackRead('SERVICE_AGREEMENTS', 'query', 1);

      totalTotalPaymentsCount = salesCount.count ?? 0;
      notifyListeners();

      // Get detailed card payment data
      final snapshot = await db.collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("AGREEMENT_TYPE",isEqualTo:"LOST")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();
      session.trackRead('SERVICE_AGREEMENTS', 'query', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data();
          penaltyReportList.add(SalesReportModelForSe.fromMap(map));
        }

        filterPenaltyReportList = List.from(penaltyReportList);
      }
    } catch (e) {
      print("Error fetching card sales: $e");
    } finally {
      notifyPenaltyPaymentsLoader(false);
      notifyListeners();
      session.end();
    }
  }

  searchPenaltyReport(String query){
    filterPenaltyReportList = penaltyReportList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }

  double totalCorporatePayments=0;
  int totalTotalCorporatePaymentsCount=0;
  List<SalesReportModelForSe>filterCorporateReportList=[];
  List<SalesReportModelForSe>corporateReportList=[];
  bool isLoadingCorporatePayments=false;
  notifyCorporatePaymentsLoader(bool value){
    isLoadingPenaltyPayments=value;
    notifyListeners();
  }
  TextEditingController salesCorporateDateCt = TextEditingController(
    text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
  );
  setSalesCorporateDateDefault(DateTime date){
    salesCorporateDateCt.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
  paymentCorporateExpand(int index){
    filterCorporateReportList[index].isExpandedList=!filterCorporateReportList[index].isExpandedList;
    notifyListeners();
  }
  paymentCorporateCollapse(){
for(var item in filterCorporateReportList){
  item.isExpandedList=false;
}
    notifyListeners();
  }

  Future<void> fetchCorporateReportForSalesman(
      String userId,
      DateTime startDate,
      DateTime endDate
      )
  async {
    try {
      // Start loading state
      notifyCorporatePaymentsLoader(true);
      String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
      String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
      // Clear lists at beginning of function
      filterCorporateReportList.clear();
      corporateReportList.clear();
      totalCorporatePayments = 0;
      totalTotalCorporatePaymentsCount = 0;

      // Get total card payment amount
      final salesAmount = await  db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("CUSTOMER_CATEGORY", isEqualTo: 'Corporate Customer')
          .aggregate(sum('GRAND_TOTAL'))
          .get();
      totalCorporatePayments = salesAmount.getSum('GRAND_TOTAL') ?? 0;

      // Get total card payment count
      final salesCount = await db.collection("BILLS")
          .where("GRAND_TOTAL", isNotEqualTo: 0)
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("CUSTOMER_CATEGORY", isEqualTo: 'Corporate Customer')
          .count()
          .get();

      totalTotalCorporatePaymentsCount = salesCount.count ?? 0;
      notifyListeners();

      // Get detailed card payment data
      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("CUSTOMER_CATEGORY", isEqualTo: 'Corporate Customer')
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data();
          corporateReportList.add(SalesReportModelForSe.fromMap(map));
        }

        filterCorporateReportList = List.from(corporateReportList);
      }
    } catch (e) {
      print("Error fetching card sales: $e");
    } finally {
      notifyCorporatePaymentsLoader(false);
      notifyListeners();
    }
  }

  searchCorporateReport(String query){
    filterCorporateReportList = corporateReportList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }
    searchCouponReport(String query){
    filterCouponReportList = couponReportList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }


  List<SalesReportModelForSe>filterCouponReportList=[];
  List<SalesReportModelForSe>couponReportList=[];
  double totalSalesCouponDetails=0;
  int totalSalesCouponCountDetails=0;
  couponExpand(int index){
    filterCouponReportList[index].isExpandedList=!filterCouponReportList[index].isExpandedList;
    notifyListeners();
  }
  Future<void> fetchCouponsData(
      String userId,
      DateTime startDate,
      DateTime endDate,
      )
  async {
    aggregatedCouponsList.clear();
    notifyListeners();
    try {
      String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
      String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
      final results = await Future.wait([
      db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON",isGreaterThan:0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .count()
          .get(),
      db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('COUPON'))
          .get()
      ]);

      totalSalesCouponCountDetails = results[0].count ?? 0;
      totalSalesCouponDetails = results[1].getSum('COUPON') ?? 0;





    final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON", isGreaterThan: 0)
        .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
        .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();

      couponReportList.clear(); // clear old data
      filterCouponReportList.clear();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;
          couponReportList.add(SalesReportModelForSe.fromMap(map));
        }

        // By default copy full list to filtered list
        filterCouponReportList.addAll(couponReportList);
        aggregateCouponsFromSales();

      } else {
        print("No coupons found in this range.");
      }
    } catch (e) {
      print("Error fetching coupon data: $e");
    }finally{
      notifyListeners();
    }
  }

  // Map<String, Map<String, dynamic>> aggregateCoupons(
  //     List<SalesReportModelForSe> salesList) {
  //
  //   Map<String, Map<String, dynamic>> aggregatedCoupons = {};
  //
  //   for (var sale in salesList) {
  //
  //     for (var detail in sale.couponDetails) {
  //
  //       String couponName = detail['couponName'] ?? '';
  //       int redeemedQty = (detail['redeemedCount'] ?? 0).toInt();
  //       double leafPrice = (detail['leafPrice'] ?? 0).toDouble();
  //       double totalAmount = (detail['totalAmount'] ?? 0).toDouble();
  //       String couponId = detail['couponId'] ?? '';
  //
  //       if (couponName.isEmpty) continue;
  //
  //       if (aggregatedCoupons.containsKey(couponName)) {
  //         aggregatedCoupons[couponName]!['qty'] += redeemedQty;
  //         aggregatedCoupons[couponName]!['totalAmount'] += totalAmount;
  //       } else {
  //         aggregatedCoupons[couponName] = {
  //           'couponId': couponId,
  //           'name': couponName,
  //           'price': leafPrice,
  //           'qty': redeemedQty,
  //           'totalAmount': totalAmount,
  //         };
  //       }
  //     }
  //   }
  //
  //   return aggregatedCoupons;
  // }

  Map<String, Map<String, dynamic>> aggregateCoupons(
      List<SalesReportModelForSe> salesList) {

    Map<String, Map<String, dynamic>> aggregatedCoupons = {};

    for (var sale in salesList) {

      final String customerName = sale.customerName ?? 'Unknown';
      final String customerPhone = sale.phone ?? '';
      final DateTime saleDate = sale.saleDate ?? DateTime.now();

      for (var detail in sale.couponDetails) {

        final String couponName = (detail['couponName'] ?? '').toString().trim();
        final int redeemedQty = (detail['redeemedCount'] ?? 0).toInt();
        final double leafPrice = (detail['leafPrice'] ?? 0).toDouble();
        final double totalAmount = (detail['totalAmount'] ?? 0).toDouble();
        final String couponId = detail['couponId'] ?? '';

        if (couponName.isEmpty || redeemedQty == 0) continue;

        final Map<String, dynamic> detailEntry = {
          'customerName': customerName,
          'customerPhone': customerPhone,
          'quantity': redeemedQty,
          'amount': totalAmount,
          'unitPrice': leafPrice,
          'date': saleDate,
        };

        if (aggregatedCoupons.containsKey(couponName)) {
          aggregatedCoupons[couponName]!['qty'] += redeemedQty;
          aggregatedCoupons[couponName]!['totalAmount'] += totalAmount;
          (aggregatedCoupons[couponName]!['details'] as List).add(detailEntry);
        } else {
          aggregatedCoupons[couponName] = {
            'couponId': couponId,
            'name': couponName,
            'price': leafPrice,
            'qty': redeemedQty,
            'totalAmount': totalAmount,
            'details': [detailEntry], // ✅ list of per-bill entries
          };
        }
      }
    }

    return aggregatedCoupons;
  }

  final Set<int> expandedCouponItems = {};

  void toggleCouponExpanded(int index) {
    if (expandedCouponItems.contains(index)) {
      expandedCouponItems.remove(index);
    } else {
      expandedCouponItems.add(index);
    }
    notifyListeners();
  }

  bool isCouponExpanded(int index) {
    return expandedCouponItems.contains(index);
  }
  void clearExpandedCouponItems(){
    expandedCouponItems.clear();
    notifyListeners();
  }

  List<Map<String, dynamic>> aggregatedCouponsList = [];
  bool showCouponsList = false;

  void aggregateCouponsFromSales() {
    aggregatedCouponsList.clear();
    notifyListeners();

    Map<String, Map<String, dynamic>> aggregated =
    aggregateCoupons(filterCouponReportList);

    aggregatedCouponsList = aggregated.values.toList();

    // ✅ Sort by qty descending
    aggregatedCouponsList.sort((a, b) => b['qty'].compareTo(a['qty']));

    notifyListeners();
  }

  // List<Map<String, dynamic>> aggregatedCouponsList = [];
  // bool showCouponsList = false;
  //
  // void aggregateCouponsFromSales() {
  //   aggregatedCouponsList.clear();
  //   notifyListeners();
  //   Map<String, Map<String, dynamic>> aggregated = aggregateCoupons(filterCouponReportList);
  //   aggregatedCouponsList = aggregated.values.toList();
  //
  //   aggregatedCouponsList.sort((a, b) => b['qty'].compareTo(a['qty']));
  //
  //   notifyListeners();
  // }

  void toggleCouponsList() {
    showCouponsList = !showCouponsList;
    notifyListeners();
  }

  List<SalesReportModelForSe>creditCustomerList=[];
  List<SalesReportModelForSe>filterCreditCustomerList=[];
  bool isLoadCreditReport=false;
  loadCreditCustomerReport(bool value){
    isLoadCreditReport=value;
    notifyListeners();
  }
  double creditCustomerTotalAmount=0;
  int creditCustomerCount=0;
  TextEditingController reportDateController=TextEditingController();
  var outputDateFormat = DateFormat('dd-MM-yyyy');
  setReportDate(DateTime selectDate){
    reportDateController.text=outputDateFormat.format(selectDate);
    notifyListeners();
  }
/// deposit returned customers
  List<SalesReportModelForSe>depositReturnedList=[];
  List<SalesReportModelForSe>filterDepositReturnedList=[];
  int depositReturned=0;
  double depositReturnedTotalAmount=0;
  bool isLoadDepositReturnedReport=false;
  loadDepositReturnedReport(bool value){
    isLoadDepositReturnedReport=value;
    notifyListeners();
  }
  Future<void> fetchDepositCustomers(String userId, DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDepositCustomers',
    );
    loadDepositReturnedReport(true);
    depositReturnedTotalAmount = 0;
    depositReturned = 0;
    filterDepositReturnedList.clear();
    depositReturnedList.clear();
    String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
    String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";

    try {
      // Get count of credit customers
      final queryCount = await db.collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
          .where("RETURN_AMOUNT", isLessThan: 0)
          .count()
          .get();
          session.trackRead('SERVICE_AGREEMENTS', 'query', 1);
      depositReturned = queryCount.count ?? 0;

      // Get total credit amount
      final queryAmount = await db.collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
          .where("RETURN_AMOUNT", isLessThan: 0)
          .aggregate(sum('RETURN_AMOUNT'))
          .get();
          session.trackRead('SERVICE_AGREEMENTS', 'query', 1);
      depositReturnedTotalAmount = queryAmount.getSum('RETURN_AMOUNT') ?? 0;
      print("$depositReturnedTotalAmount dfgdhh");

      // Fetch report details
      final snapshot = await db.collection("SERVICE_AGREEMENTS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("AGREEMENT_TYPE", whereIn:["RETURN","CANCEL"])
          .where("RETURN_AMOUNT", isLessThan: 0)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();
          session.trackRead('SERVICE_AGREEMENTS', 'query', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        filterDepositReturnedList.clear();
        depositReturnedList.clear();

        for (var doc in snapshot.docs) {
          print("qqqqqqqqeeeeeeeeeee : ${doc.id}");
          Map<String, dynamic> map = doc.data();
          depositReturnedList.add(SalesReportModelForSe.fromMap(map));
        }

        filterDepositReturnedList = List.from(depositReturnedList);
      }

      loadDepositReturnedReport(false);
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching credit customer report: $e");
      loadDepositReturnedReport(false);
    }finally {
      session.end();
    }
  }

  searchDepositCustomer(String query,){
    filterDepositReturnedList = depositReturnedList.where((element) =>
    // filterList = originalList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }
  paymentByDepositCollapse(){
    for(var element in filterDepositReturnedList){
      element.isExpandedList=false;
    }    notifyListeners();
  }

  Future<void> fetchCreditCustomerReportForSalesman(String userId, DateTime startDate, DateTime endDate) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditCustomerReportForSalesman',
    );
    loadCreditCustomerReport(true);
    creditCustomerTotalAmount = 0;
    creditCustomerCount = 0;
    filterCreditCustomerList.clear();
    creditCustomerList.clear();

    try {
      String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
      String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
      // Get count of credit customers
      final queryCount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .count()
          .get();
          session.trackRead('BILLS', 'query', 1);
      creditCustomerCount = queryCount.count ?? 0;

      // Get total credit amount
      final queryAmount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .aggregate(sum('CREDIT'))
          .get();
          session.trackRead('BILLS', 'query', 1);
      creditCustomerTotalAmount = queryAmount.getSum('CREDIT') ?? 0;
      print(creditCustomerTotalAmount.toString()+"uhiukhkjhnjkhn");

      // Fetch report details
      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("CREDIT_CUSTOMER", isEqualTo: "YES")
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();
          session.trackRead('BILLS', 'query', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        filterCreditCustomerList.clear();
        creditCustomerList.clear();

        for (var doc in snapshot.docs) {
          Map<String, dynamic> map = doc.data();
          creditCustomerList.add(SalesReportModelForSe.fromMap(map));
        }

        filterCreditCustomerList = List.from(creditCustomerList);
      }

      loadCreditCustomerReport(false);
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching credit customer report: $e");
      loadCreditCustomerReport(false);
    } finally {
      session.end();
    }
  }

  searchCreditCustomerReportSalesman(String query,){
    filterCreditCustomerList = creditCustomerList.where((element) =>
    // filterList = originalList.where((element) =>
    element.buildingName.toLowerCase().contains(query.toLowerCase()) ||
        element.customerType.toLowerCase().contains(query.toLowerCase()) ||
        element.customerName.toLowerCase().contains(query.toLowerCase()) ||
        element.phone.toString().contains(query.toString()) ||
        element.roomNumber.toString().contains(query) ||
        element.floorNumber.toString().contains(query)).toList();
    notifyListeners();
  }


  /// fetch coupon book sale ...........
  double totalCouponBookSaleDetails = 0;
  int totalCouponBookSaleCountDetails = 0;
  List<SalesReportModelForSe> couponBookSaleReportList = [];
  List<SalesReportModelForSe> filterCouponBookSaleReportList = [];
  TextEditingController couponBookSaleDateCt = TextEditingController();
  void setCouponBookSaleDefault(DateTime date) {
    selectedDashboardDate = date;
    couponBookSaleDateCt.text = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  void searchCouponBookSaleReport(String query) {
    if (query.isEmpty) {
      filterCouponBookSaleReportList.clear();
      filterCouponBookSaleReportList.addAll(couponBookSaleReportList);
    } else {
      filterCouponBookSaleReportList = couponBookSaleReportList.where((item) {
        return item.customerName.toLowerCase().contains(query.toLowerCase()) ||
            item.buildingName.toLowerCase().contains(query.toLowerCase()) ||
            item.phone.contains(query);
      }).toList();
    }
    notifyListeners();
  }


  void couponBookSaleExpand(int index) {
    filterCouponBookSaleReportList[index].isExpandedList =
    !filterCouponBookSaleReportList[index].isExpandedList;
    notifyListeners();
  }


  Map<String, int> couponSalesQuantityMap = {};
  Future<void> fetchCouponBookSalesData(
      String userId, DateTime startDate, DateTime endDate)
  async {
    try {
      String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2,'0')}-${startDate.day.toString().padLeft(2,'0')} 00:00:00";
      String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2,'0')}-${endDate.day.toString().padLeft(2,'0')} 23:59:59";
      final results = await Future.wait([
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("COUPON_AMOUNT", isGreaterThan: 0)
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .count()
            .get(),
        db
            .collection("BILLS")
            .where("ADDED_BY_ID", isEqualTo: userId)
            .where("STATUS", isEqualTo: "COMPLETED")
            .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
            .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
            .aggregate(sum('COUPON_AMOUNT'))
            .get(),
      ]);

      totalCouponBookSaleCountDetails = results[0].count ?? 0;
      totalCouponBookSaleDetails = results[1].getSum('COUPON_AMOUNT') ?? 0;

      final snapshot = await db
          .collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("COUPON_AMOUNT", isGreaterThan: 0)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .get();

      couponBookSaleReportList.clear();
      filterCouponBookSaleReportList.clear();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;
          couponBookSaleReportList.add(SalesReportModelForSe.fromMap(map));
        }

        filterCouponBookSaleReportList.addAll(couponBookSaleReportList);
        print("Coupon Book Sale List Length: ${filterCouponBookSaleReportList.length}");
      } else {
        // print("No coupon book sales found in this range.");
      }
    } catch (e) {
      print("Error fetching coupon book sale data: $e");
    } finally {
      notifyListeners();
    }
  }


  int getCouponSoldQuantity(String couponId) {
    return couponSalesQuantityMap[couponId] ?? 0;
  }


  void setSalesByOnlineDefault(DateTime date) {
    salesByOnlineDateCt.text = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  void paymentByOnlineListCollapse() {
    for (var element in filterSalesByOnlineList) {
      element.isExpandedList = false;
    }
    notifyListeners();
  }

  Future<void> fetchSalesByOnlineForSalesman(
      String userId,
      DateTime startDate,
      DateTime endDate,
      )
  async {
    try {
      aggregatedOnlineProductsList.clear();
      isLoadingOnlinePayments = true;
      notifyListeners();

      filterSalesByOnlineList.clear();
      salesByOnlineList.clear();
      totalOnlinePayments = 0;
      totalOnlinePaymentsCount = 0;

      String startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
      String endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";

      final salesAmount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .aggregate(sum('BANK_AMOUNT'))
          .get();

      totalOnlinePayments = salesAmount.getSum('BANK_AMOUNT') ?? 0;

      final salesCount = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("BANK_AMOUNT", isGreaterThan: 0)
          .count()
          .get();

      totalOnlinePaymentsCount = salesCount.count ?? 0;
      notifyListeners();

      final snapshot = await db.collection("BILLS")
          .where("ADDED_BY_ID", isEqualTo: userId)
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: startDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: endDateStr)
          .where("BANK_AMOUNT", isGreaterThan: 0)
          .orderBy('ADDED_BY_DATE', descending: true)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;
          salesByOnlineList.add(SalesReportModelForSe.fromMap(map));
        }
        filterSalesByOnlineList = List.from(salesByOnlineList);
      }
    } catch (e) {
      print("Error fetching online sales: $e");
    } finally {
      isLoadingOnlinePayments = false;
      notifyListeners();
    }
  }


  // ================= SALESMAN ITEMS REPORT =================
  List<Map<String, dynamic>> salesmanItemRows = [];
  DateTime? _salesmanRangeStart;
  DateTime? _salesmanRangeEnd;

  Future<void> fetchSalesmanItemRows(String staffID, DateTime startOfDay, DateTime endOfDay)
  async {
    _salesmanRangeStart = startOfDay;
    _salesmanRangeEnd = endOfDay;
    try {
      final formatter = DateFormat('yyyy-MM-dd HH:mm:ss');

      final QuerySnapshot snapshot = await db
          .collection('BILLS')
          .where('ADDED_BY_ID', isEqualTo: staffID)
          .where('ADDED_BY_DATE',
          isGreaterThanOrEqualTo: formatter.format(startOfDay))
          .where('ADDED_BY_DATE', isLessThan: formatter.format(endOfDay))
          .get();

      final List<Map<String, dynamic>> bills = [];
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        if (data['AGREEMENT_TYPE'] != 'CANCEL') bills.add(data);
      }

      salesmanItemRows = _buildSalesmanRows(bills);
    } catch (e) {
      salesmanItemRows = [];
      print("Error fetching salesman items: $e");
    }
    notifyListeners();
  }


  double _n(dynamic v) => (v is num) ? v.toDouble() : 0.0;

  List<Map<String, dynamic>> _buildSalesmanRows(
      List<Map<String, dynamic>> bills) {
    // display name only (no underscore). DB keys below stay unchanged.
    const gal = 'FIVE GALLON BOTTLE';
    final Map<String, Map<String, dynamic>> g = {};

    void add(String item, String mode, double qty, double net) {
      final r = g.putIfAbsent('$item|$mode',
              () => {'item': item, 'mode': mode, 'qty': 0.0, 'net': 0.0});
      r['qty'] = (r['qty'] as double) + qty;
      r['net'] = (r['net'] as double) + net;
    }

    double calcNet(double qty, double price, String cat) =>
        cat == 'INCLUDING' ? qty * price : qty * price * 1.05;

    String firstMode(List payments) {
      for (var p in payments) {
        String m = p.toString().toUpperCase();
        if (m == 'CARD') m = 'CASH';
        if (m != 'COUPON') return m;
      }
      return 'UNKNOWN';
    }

    for (final b in bills) {
      // ---------- FOC / M_FOC (before payment gate) ----------
      final double foc = _n(b['FOC_BOTTLES']);
      if (foc > 0) add(gal, 'FOC', foc, 0);
      final double mFoc = _n(b['M_FOC_BOTTLES']);
      if (mFoc > 0) add(gal, 'M_FOC', mFoc, 0);

      List<dynamic> payments = List<dynamic>.from(b['PAYMENT_TYPE'] ?? []);
      if (payments.isEmpty) payments = ['CASH'];

      final List<dynamic> agreements =
      List<dynamic>.from(b['AGREEMENTS'] ?? []);
      final bool isReturn = agreements.contains('RETURN');
      final bool isLost = agreements.contains('LOST');
      final String billCat = (b['TAX_CATEGORY'] ?? 'EXCLUDING').toString();

      final List<dynamic> coupons =
          (b['COUPON_DETAILS'] as List<dynamic>?) ?? [];
      final double couponCount = coupons.fold(
          0.0, (s, e) => s + (e is Map ? _n(e['redeemed_count']) : 0.0));

      final bool hasCoupon =
      payments.any((p) => p.toString().toUpperCase() == 'COUPON');
      final bool hasCredit =
      payments.any((p) => p.toString().toUpperCase() == 'CREDIT');
      final bool hasOnline =
      payments.any((p) => p.toString().toUpperCase() == 'ONLINE');
      final bool hasCashOrCard = payments.any((p) {
        final m = p.toString().toUpperCase();
        return m == 'CASH' || m == 'CARD';
      });

      // ---------- FIVE GALLON (filled bottles) ----------
      final double totalQty = _n(b['FILLED_FIVE_GALLON_BOTTLE']);
      final double customerPrice = _n(b['CUSTOMER_PRICE']);

      if (totalQty > 0) {
        // coupon redemptions -> own row per coupon name
        if (hasCoupon) {
          for (var c in coupons) {
            if (c is! Map) continue;
            final double cnt = _n(c['redeemed_count']);
            if (cnt <= 0) continue;
            final String name = (c['coupon_name'] ?? '').toString().trim();
            add(name.isNotEmpty ? '$gal ($name)' : '$gal (COUPON)', 'COUPON',
                cnt, 0);
          }
        }

        final double qty = totalQty - couponCount;
        if (qty > 0 && customerPrice > 0) {
          final double net = calcNet(qty, customerPrice, billCat);
          if (hasCredit) add(gal, 'CREDIT', qty, net);
          if (hasCashOrCard) {
            final double bank = hasOnline ? _n(b['BANK_AMOUNT']) : 0.0;
            add(gal, 'CASH', qty, net - bank);
          }
          if (hasOnline) add(gal, 'ONLINE', qty, net);
        }
      }

      // ---------- DEPOSIT / LOST (same as cashier) ----------
      // DB key MUST keep underscore: FIVE_GALLON_BOTTLE
      if (b['FIVE_GALLON_BOTTLE'] is Map) {
        final fm = Map<String, dynamic>.from(b['FIVE_GALLON_BOTTLE']);
        final double depQty = _n(fm['DEPOSIT']);
        final double depPrice =
        _n(fm['DEPOSIT_PRICE']) > 0 ? _n(fm['DEPOSIT_PRICE']) : 20.0;
        final double facQty = _n(fm['FACILITY']);
        final String mode = firstMode(payments);

        // DEPOSIT row: qty + amount
        if (depQty > 0 && depPrice > 0 && !isReturn && mode != 'UNKNOWN') {
          add('$gal (DEPOSIT)', mode, depQty, depQty * depPrice);
        }

        // normal FACILITY row: hidden (same as cashier)

        // LOST agreement inside bill
        if (isLost) {
          if (facQty > 0) {
            add('$gal (FACILITY) - LOST', 'CASH', facQty, facQty * 20);
          }
          if (depQty > 0) {
            add('$gal (DEPOSIT) - LOST', 'CASH', depQty, 0);
          }
        }
      }

      // ---------- PRODUCTS ----------
      if (b['PRODUCTS'] is Map) {
        final pm = Map<String, dynamic>.from(b['PRODUCTS']);
        for (var e in pm.values) {
          if (e is! Map || e['NAME'] == null) continue;
          final String name = e['NAME'].toString();
          final double qty = _n(e['QUANTITY']);
          final double price = _n(e['PRICE']);
          final String plan = (e['PLAN'] ?? '').toString().toUpperCase();
          final String cat = (e['PRODUCT_VAT_CATEGORY'] ?? billCat).toString();
          final String category =
          (e['CATEGORY'] ?? '').toString().toLowerCase();

          if (plan == 'FACILITY' && (isReturn || isLost)) continue;
          if (e['AGREEMENT_TYPE']?.toString() == 'LOST') continue;

          final double pFoc = _n(e['FOC']);
          if (pFoc > 0 &&
              (category == 'pet bottles' || category == 'others')) {
            add(name, 'FOC', pFoc, 0);
          }

          if (qty <= 0) continue;
          if ((e['PRODUCT_STATUS'] ?? '').toString() == 'COUPON_PRODUCT') {
            continue;
          }

          String mode = firstMode(payments);
          if (mode == 'UNKNOWN') continue;

          double net = 0;
          if (plan == 'FACILITY') {
            mode = 'FACILITY';
          } else {
            net = cat == 'INCLUDING' ? qty * price : price;
          }
          add(name, mode, qty, net);
        }
      }

      // ---------- LOST PRODUCTS (inside bill) ----------
      if (isLost && b['PRODUCTS'] is Map) {
        final pm = Map<String, dynamic>.from(b['PRODUCTS']);
        for (var e in pm.values) {
          if (e is! Map || e['NAME'] == null) continue;
          if (e['AGREEMENT_TYPE'] != 'LOST') continue;
          final double qty = _n(e['QUANTITY']);
          final double price = _n(e['PRICE']);
          if (qty > 0 && price > 0) {
            add('${e['NAME']} - LOST', 'CASH', qty, qty * price);
          }
        }
      }

      // ---------- COUPON BOOK SALE ----------
      if (b['COUPON_DATA'] is Map) {
        final mode = firstMode(payments);
        if (mode != 'UNKNOWN') {
          final cd = Map<String, dynamic>.from(b['COUPON_DATA']);
          cd.forEach((key, c) {
            if (c is! Map) return;
            final String name = (c['NAME'] ?? key).toString().trim();
            final double qty = _n(c['QUANTITY']);
            final double price = _n(c['PRICE']);
            if (qty <= 0 || price <= 0) return;
            add('COUPON SALE: $name', mode, qty, calcNet(qty, price, billCat));
          });
        }
      }
    }

    // ---------- SORT ----------
    int catOrder(String i) {
      if (i.startsWith('$gal (DEPOSIT)') || i.startsWith('$gal (FACILITY)')) {
        return 1;
      }
      if (i == gal) return 2;
      if (i.startsWith('$gal (')) return 3;
      if (i.startsWith('COUPON SALE')) return 4;
      return 5;
    }

    const modeList = [
      'CASH',
      'ONLINE',
      'COUPON',
      'CREDIT',
      'FOC',
      'M_FOC',
      'FACILITY'
    ];
    int modeOrder(String m) {
      final i = modeList.indexOf(m.toUpperCase());
      return i == -1 ? 99 : i;
    }

    final rows = g.values.toList();
    rows.sort((a, b) {
      final c = catOrder(a['item']).compareTo(catOrder(b['item']));
      if (c != 0) return c;
      final n = (a['item'] as String).compareTo(b['item'] as String);
      if (n != 0) return n;
      return modeOrder(a['mode']).compareTo(modeOrder(b['mode']));
    });
    return rows;
  }

}
